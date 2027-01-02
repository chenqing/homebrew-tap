"""Update only the version and SHA-256 of the stable DUNE cask."""

import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import tempfile

CASK = Path(__file__).resolve().parents[1] / "Casks/dune.rb"
REPO = "chenqing/DUNE"
BASE = f"https://github.com/{REPO}/releases/download"
VERSION = r"(?:0|[1-9][0-9]*)(?:\.(?:0|[1-9][0-9]*)){2}"
FIELDS = re.compile(rf'^  version "({VERSION})"\n  sha256 "([0-9a-f]{{64}})"$', re.M)


def latest():
    return json.loads(subprocess.check_output(["gh", "api", f"repos/{REPO}/releases/latest"]))


def download(url, target):
    subprocess.run(["curl", "--proto", "=https", "--fail", "--location", "--silent",
                    "--show-error", "--retry", "3", "--max-time", "300",
                    "--output", str(target), url], check=True)


def sha256(path):
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def version_key(value):
    return tuple(map(int, value.split(".")))


def update(text, release, fetch=download, verify_current=False):
    tag = release["tag_name"]
    if release["draft"] or release["prerelease"] or not re.fullmatch("v" + VERSION, tag):
        raise ValueError("Expected a stable vX.Y.Z release")
    version = tag[1:]
    expected_url = BASE + '/v#{version}/DUNE-#{version}-universal.dmg'
    if text.count(f'  url "{expected_url}"\n') != 1 or len(FIELDS.findall(text)) != 1:
        raise ValueError("Unexpected DUNE cask format or download URL")
    old, old_hash = FIELDS.findall(text)[0]
    if version_key(version) < version_key(old):
        raise ValueError(f"Refusing downgrade from {old} to {version}")

    dmg = f"DUNE-{version}-universal.dmg"
    checksum = dmg + ".sha256"
    hashes = {}
    for name in (dmg, checksum):
        matches = [a for a in release["assets"] if a["name"] == name]
        if len(matches) != 1 or matches[0]["state"] != "uploaded":
            raise ValueError(f"Missing or incomplete asset: {name}")
        digest = matches[0].get("digest") or ""
        if not re.fullmatch(r"sha256:[a-f0-9]{64}", digest):
            raise ValueError(f"Missing SHA-256 for {name}")
        hashes[name] = digest.split(":")[1]

    if version == old:
        if hashes[dmg] != old_hash:
            raise ValueError("Existing version has a different SHA-256. Publish a new version.")
        if not verify_current:
            return text

    with tempfile.TemporaryDirectory() as directory:
        for name in (checksum, dmg):
            path = Path(directory) / name
            fetch(f"{BASE}/{tag}/{name}", path)
            if sha256(path) != hashes[name]:
                raise ValueError(f"GitHub digest mismatch for {name}")
            if name == checksum and path.read_text().split() != [hashes[dmg], dmg]:
                raise ValueError("Published checksum must match the universal DMG")

    return FIELDS.sub(f'  version "{version}"\n  sha256 "{hashes[dmg]}"', text)


if __name__ == "__main__":
    original = CASK.read_text()
    release = latest()
    updated = update(original, release, verify_current=os.getenv("GITHUB_EVENT_NAME") == "workflow_dispatch")
    if updated != original:
        if latest()["id"] != release["id"]:
            raise RuntimeError("Latest release changed during verification. Retry the sync.")
        CASK.write_text(updated)
    print(f"DUNE {release['tag_name']}: {'updated' if updated != original else 'up to date'}")
