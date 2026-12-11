#!/usr/bin/env python3
"""
Publish SD_Hub.luau to GitHub and verify the blob a loadstring will actually get.

    python push.py                    # token from the Windows vault
    GITHUB_TOKEN=ghp_xxx python push.py

Order matters: the token is proved first, the repo is created only if it is
missing, and the push is verified against the contents API (the repo object)
rather than raw.githubusercontent, which is a CDN with a 300s cache and will
happily serve the previous build for five minutes after a good push.
"""

import argparse
import ctypes
import hashlib
import json
import os
import subprocess
import sys
import urllib.error
import urllib.request
from ctypes import wintypes

HERE = os.path.dirname(os.path.abspath(__file__))
API = "https://api.github.com"
FILE = "CTD_Hub.luau"
REPO = "cameraman-td-hub"
DESC = "Cameraman TD - hub with market values, price badges and a trade calculator"


def die(msg):
    print("ERROR: " + msg)
    sys.exit(1)


def api(path, token, method="GET", payload=None):
    data = json.dumps(payload).encode() if payload is not None else None
    req = urllib.request.Request(API + path, data=data, method=method)
    req.add_header("Authorization", "Bearer " + token)
    req.add_header("Accept", "application/vnd.github+json")
    req.add_header("User-Agent", "ctd-hub-publisher")
    if data:
        req.add_header("Content-Type", "application/json")
    try:
        with urllib.request.urlopen(req, timeout=30) as r:
            return r.status, json.loads(r.read().decode() or "{}")
    except urllib.error.HTTPError as e:
        body = e.read().decode()
        try:
            body = json.loads(body)
        except Exception:
            pass
        return e.code, body


def http_get(url, token=None, accept=None):
    req = urllib.request.Request(url)
    req.add_header("User-Agent", "ctd-hub-publisher")
    if accept:
        req.add_header("Accept", accept)
    if token:
        req.add_header("Authorization", "Bearer " + token)
    try:
        with urllib.request.urlopen(req, timeout=60) as r:
            return r.status, r.read()
    except urllib.error.HTTPError as e:
        return e.code, e.read()


def vault_token(target="git:https://github.com"):
    """Read the stored GitHub credential without launching the git helper.

    git-credential-manager tries to draw a window; in a non-interactive shell
    that fails with a modal error on the desktop. Talking to advapi32 directly
    gets the same secret with nothing to click.
    """
    if os.name != "nt":
        return None

    class CREDENTIAL(ctypes.Structure):
        _fields_ = [
            ("Flags", wintypes.DWORD),
            ("Type", wintypes.DWORD),
            ("TargetName", wintypes.LPWSTR),
            ("Comment", wintypes.LPWSTR),
            ("LastWritten", wintypes.FILETIME),
            ("CredentialBlobSize", wintypes.DWORD),
            ("CredentialBlob", ctypes.POINTER(ctypes.c_byte)),
            ("Persist", wintypes.DWORD),
            ("AttributeCount", wintypes.DWORD),
            ("Attributes", ctypes.c_void_p),
            ("TargetAlias", wintypes.LPWSTR),
            ("UserName", wintypes.LPWSTR),
        ]

    advapi = ctypes.WinDLL("advapi32", use_last_error=True)
    advapi.CredReadW.argtypes = [
        wintypes.LPCWSTR, wintypes.DWORD, wintypes.DWORD,
        ctypes.POINTER(ctypes.POINTER(CREDENTIAL)),
    ]
    advapi.CredReadW.restype = wintypes.BOOL
    advapi.CredFree.argtypes = [ctypes.c_void_p]

    ptr = ctypes.POINTER(CREDENTIAL)()
    if not advapi.CredReadW(target, 1, 0, ctypes.byref(ptr)):  # 1 = generic
        return None
    try:
        cred = ptr.contents
        raw = ctypes.string_at(cred.CredentialBlob, cred.CredentialBlobSize)
        try:
            return raw.decode("utf-16-le").rstrip("\x00")
        except UnicodeDecodeError:
            return raw.decode("utf-8", "ignore").rstrip("\x00")
    finally:
        advapi.CredFree(ptr)



SRC_DIR = os.path.join(os.path.dirname(HERE), "ctd_hub")
PUBLISH = ("CTD_Hub.luau", "CTD_Values.luau", "CTD_Observer.luau", "MACRO_HARD_2X.md", "NIGHTMARE_FAST.md")


def sync_sources():
    """Copy the working files into this folder before staging.

    Only what is listed in PUBLISH goes out; probes and tooling stay local.
    """
    for name in PUBLISH:
        src = os.path.join(SRC_DIR, name)
        if not os.path.isfile(src):
            die(f"missing source: {src}")
        open(os.path.join(HERE, name), "wb").write(open(src, "rb").read())
        print(f"synced {name} from ctd_hub/")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--token", default=None)
    ap.add_argument("--repo", default=REPO)
    ap.add_argument("--file", default=FILE,
                    help="which .luau in this folder to verify after the push")
    ap.add_argument("--branch", default="main")
    ap.add_argument("--message", default="hub build")
    ap.add_argument("--dry-run", action="store_true",
                    help="stage and commit locally, skip every network call")
    args = ap.parse_args()

    sync_sources()
    hub = os.path.join(HERE, args.file)
    if not os.path.isfile(hub):
        die(f"{args.file} is not in {HERE}")
    local_bytes = open(hub, "rb").read()
    local_md5 = hashlib.md5(local_bytes).hexdigest()
    print(f"staged: {args.file}  {len(local_bytes)/1024:.0f} KB  {local_md5}")

    if args.dry_run:
        print("dry run - stopping before any network call")
        return

    token = args.token or os.environ.get("GITHUB_TOKEN") or vault_token()
    if not token:
        die("no token: pass --token, set GITHUB_TOKEN, or store a "
            "git:https://github.com credential in the Windows vault")

    status, me = api("/user", token)
    if status != 200:
        die(f"the token was rejected ({status}): {me}")
    owner = me["login"]
    print(f"token belongs to: {owner}")

    status, body = api(f"/repos/{owner}/{args.repo}", token)
    if status == 200:
        print(f"repo exists: {body['full_name']} "
              f"({'private' if body['private'] else 'public'})")
    elif status == 404:
        status, body = api("/user/repos", token, "POST", {
            "name": args.repo,
            "description": DESC,
            "private": False,
            "has_issues": False,
            "has_wiki": False,
        })
        if status not in (200, 201):
            die(f"could not create the repo ({status}): {body}")
        print(f"repo created: {body['full_name']}")
    else:
        die(f"could not look up the repo ({status}): {body}")

    # -c core.autocrlf=false is not optional: the machine's global config has it
    # on, and it would rewrite every newline in the file before it is hashed,
    # so the blob in the repo would not be the blob on disk
    git = ["git", "-C", HERE, "-c", "core.autocrlf=false", "-c", "core.safecrlf=false"]
    if not os.path.isdir(os.path.join(HERE, ".git")):
        subprocess.run(git + ["init", "-b", args.branch], check=True,
                       stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    subprocess.run(git + ["add", "-A"], check=True)
    subprocess.run(git + ["-c", "user.name=" + owner,
                          "-c", "user.email=" + owner + "@users.noreply.github.com",
                          "commit", "-m", args.message],
                   stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)

    print("pushing...")
    remote = f"https://x-access-token:{token}@github.com/{owner}/{args.repo}.git"
    try:
        r = subprocess.run(git + ["push", "--force", remote,
                                  f"HEAD:refs/heads/{args.branch}"],
                           capture_output=True, text=True)
        failed = r.returncode != 0
        err = (r.stderr or r.stdout) if failed else ""
    finally:
        # the token must not survive in .git/config, whatever happened above
        subprocess.run(git + ["remote", "remove", "origin"],
                       stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        subprocess.run(git + ["remote", "add", "origin",
                              f"https://github.com/{owner}/{args.repo}.git"],
                       stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    if failed:
        die("push failed:\n" + err)

    print("verifying the repo object...")
    status, data = http_get(
        f"{API}/repos/{owner}/{args.repo}/contents/{args.file}?ref={args.branch}",
        token=token, accept="application/vnd.github.raw")
    if status != 200:
        die(f"the contents API answered {status} - the push did not land")
    object_md5 = hashlib.md5(data).hexdigest()
    print(f"  local  {local_md5}  {len(local_bytes)/1024:.0f} KB")
    print(f"  repo   {object_md5}  {len(data)/1024:.0f} KB")
    if object_md5 != local_md5:
        die("the blob in the repo is not the file on disk")

    raw = (f"https://raw.githubusercontent.com/{owner}/{args.repo}/"
           f"{args.branch}/{args.file}")
    print("checking the raw URL...")
    status, data = http_get(raw)
    if status != 200:
        die(f"the raw URL answered {status} - the repo is probably private, and "
            f"raw.githubusercontent will not serve it to a loadstring")
    if hashlib.md5(data).hexdigest() == local_md5:
        print("  raw    same build, a client joining now gets this one")
    else:
        print("  raw    still the previous build (CDN max-age=300, clears itself)")

    print()
    print("=" * 72)
    print("LOADSTRING:")
    print(f'loadstring(game:HttpGet("{raw}"))()')
    print()
    print(f"repo: {raw.rsplit('/', 1)[0]}")
    print("=" * 72)


if __name__ == "__main__":
    main()
