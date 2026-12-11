#!/usr/bin/env python3
"""Push the CTD hub without touching the REST API.

api.github.com is unreachable from this shell (SSL EOF / timeout), but git has
its own TLS path and works, so: copy, commit, push over HTTPS with the vault
token in the URL, then verify the ref with `git ls-remote`.
"""

import hashlib
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)

from push import vault_token, sync_sources, FILE  # noqa: E402

OWNER = "BlackSoougy"
REPO = "cameraman-td-hub"
BRANCH = "main"
MESSAGE = "nightmare: deck strictly from owned units, drop purchase advice"


def main():
    sync_sources()
    local = os.path.join(HERE, FILE)
    local_bytes = open(local, "rb").read()
    local_md5 = hashlib.md5(local_bytes).hexdigest()
    print(f"local  {local_md5}  {len(local_bytes)/1024:.0f} KB")

    git = ["git", "-C", HERE, "-c", "core.autocrlf=false", "-c", "core.safecrlf=false"]
    subprocess.run(git + ["add", "-A"], check=True)
    subprocess.run(
        git + ["-c", "user.name=" + OWNER,
               "-c", "user.email=" + OWNER + "@users.noreply.github.com",
               "commit", "-m", MESSAGE],
        stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
    )

    token = vault_token()
    remote = f"https://x-access-token:{token}@github.com/{OWNER}/{REPO}.git"
    print("pushing...")
    r = subprocess.run(git + ["push", remote, f"HEAD:refs/heads/{BRANCH}"],
                       capture_output=True, text=True)
    if r.returncode != 0:
        print("push failed:\n" + (r.stderr or r.stdout))
        sys.exit(1)

    head = subprocess.run(git + ["rev-parse", "HEAD"], capture_output=True, text=True).stdout.strip()
    ls = subprocess.run(["git", "ls-remote", f"https://github.com/{OWNER}/{REPO}.git",
                         f"refs/heads/{BRANCH}"], capture_output=True, text=True).stdout.strip()
    print("  local HEAD", head)
    print("  remote ref", ls.split("\t")[0] if ls else "?")
    if not ls.startswith(head):
        print("MISMATCH: the remote ref is not the commit just pushed")
        sys.exit(1)

    blob = subprocess.run(git + ["rev-parse", f"HEAD:{FILE}"], capture_output=True, text=True).stdout.strip()
    print("  blob    ", blob)
    print("OK")


if __name__ == "__main__":
    main()
