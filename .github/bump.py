#!/usr/bin/env python3
"""bump.py VERSION SHA256SUMS.txt: point the cask at that release's Mac builds.

A release can be out before its Mac builds are: then the cask stays as it is.
With an Intel build too, the cask is for both kinds of Mac.
"""
import re
import sys

CASK = 'Casks/nexchat.rb'
version, sums_file = sys.argv[1:]
sums = {}
for line in open(sums_file):
    digest, name = line.split()
    sums[name.removeprefix('./')] = digest
arm = sums.get(f'nexchat-{version}-macos-arm64.dmg')
intel = sums.get(f'nexchat-{version}-macos-x86_64.dmg')
if not arm:
    sys.exit(print(f'{version} has no Mac build yet'))

cask = open(CASK).read()
# first back to Apple Silicon only, then Intel if there is one
cask = re.sub(r'^  arch .*\n\n', '', cask, flags=re.M)
cask = cask.replace('#{version}-macos-#{arch}.dmg', '#{version}-macos-arm64.dmg')
if 'depends_on arch:' not in cask:
    cask = cask.replace('  depends_on :macos\n', '  depends_on arch: :arm64\n  depends_on :macos\n')
sha = f'"{arm}"'
if intel:
    cask = cask.replace('  version ', '  arch arm: "arm64", intel: "x86_64"\n\n  version ', 1)
    cask = cask.replace('#{version}-macos-arm64.dmg', '#{version}-macos-#{arch}.dmg')
    cask = cask.replace('  depends_on arch: :arm64\n', '')
    sha = f'arm:   "{arm}",\n         intel: "{intel}"'
cask = re.sub(r'^  version ".*"', f'  version "{version}"', cask, flags=re.M)
cask = re.sub(r'^  sha256 (.*,\n)?.*', lambda _: f'  sha256 {sha}', cask, flags=re.M)
open(CASK, 'w').write(cask)
