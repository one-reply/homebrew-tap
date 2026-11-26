"""Apply published Hive releases in version order, checking GitHub's ZIP digest."""

import hashlib
import json
import re
import subprocess
import tempfile
from pathlib import Path

CASK = Path("Casks/hive-workspace.rb")
UPSTREAM = "one-reply/hive"
VERSION = r"(?:0|[1-9][0-9]*)\.(?:0|[1-9][0-9]*)\.(?:0|[1-9][0-9]*)"


def version_key(version):
    return tuple(map(int, version.split(".")))


def newer_stable(releases, installed):
    candidates = []
    for release in releases:
        tag = release["tag_name"]
        if release["draft"] or release["prerelease"] or not re.fullmatch("v" + VERSION, tag):
            continue
        if version_key(tag[1:]) > version_key(installed):
            candidates.append(release)
    return sorted(candidates, key=lambda release: version_key(release["tag_name"][1:]))


def update(release):
    tag = release["tag_name"]
    version = tag[1:]
    archive = f"Hive-{version}-macos-arm64.zip"
    assets = {asset["name"]: asset for asset in release["assets"] if asset["state"] == "uploaded"}
    digest = assets[archive]["digest"].removeprefix("sha256:")
    with tempfile.TemporaryDirectory() as directory:
        subprocess.run(["gh", "release", "download", tag, "--repo", UPSTREAM, "--dir", directory,
                        "--pattern", archive, "--pattern", archive + ".sha256"], check=True)
        with (Path(directory) / archive).open("rb") as stream:
            actual = hashlib.file_digest(stream, "sha256").hexdigest()
        checksum = (Path(directory) / (archive + ".sha256")).read_text().split()
        if digest != actual or checksum != [actual, archive]:
            raise ValueError(f"SHA-256 mismatch for {archive}")
    content = CASK.read_text()
    for field, pattern, value in [("version", VERSION, version), ("sha256", "[a-f0-9]{64}", digest)]:
        content, count = re.subn(rf'^  {field} "{pattern}"$', f'  {field} "{value}"', content, flags=re.M)
        if count != 1:
            raise ValueError(f"Expected one {field} in {CASK}")
    CASK.write_text(content)
    subprocess.run(["ruby", "-c", CASK], check=True)
    subprocess.run(["git", "commit", "-m", f"Hive {version}", "--", CASK], check=True)


if __name__ == "__main__":
    current = re.search(rf'^  version "({VERSION})"$', CASK.read_text(), re.M)[1]
    pages = json.loads(subprocess.check_output(
        ["gh", "api", "--paginate", "--slurp", f"repos/{UPSTREAM}/releases?per_page=100"]))
    for release in newer_stable((release for page in pages for release in page), current):
        update(release)
