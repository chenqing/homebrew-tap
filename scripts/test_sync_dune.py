import hashlib
import unittest

from sync_dune import BASE, update


def digest(blob):
    return hashlib.sha256(blob).hexdigest()


class SyncTests(unittest.TestCase):
    def setUp(self):
        self.pkg = "DUNE-2.10.0-universal.dmg"
        self.check = self.pkg + ".sha256"
        self.files = {self.pkg: b"fixture DMG"}
        self.sha = digest(self.files[self.pkg])
        self.files[self.check] = f"{self.sha}  {self.pkg}\n".encode()
        self.release = dict(tag_name="v2.10.0", draft=False, prerelease=False,
                            assets=[dict(name=name, state="uploaded", digest="sha256:" + digest(data))
                                    for name, data in self.files.items()])
        self.old = ('cask "dune" do\n  version "2.9.0"\n  sha256 "' + "a"*64 + '"\n\n'
                    '  url "' + BASE + '/v#{version}/DUNE-#{version}-universal.dmg"\nend\n')
        self.current = self.old.replace("2.9.0", "2.10.0").replace("a"*64, self.sha)
        self.calls = []

    def fetch(self, url, path):
        self.assertEqual(url, f"{BASE}/v2.10.0/{path.name}")
        self.calls.append(path.name)
        path.write_bytes(self.files[path.name])

    def test_numeric_upgrade_only_changes_two_fields(self):
        self.assertEqual(update(self.old, self.release, self.fetch), self.current)
        self.assertEqual(self.calls, [self.check, self.pkg])

    def test_no_op_and_explicit_reverification(self):
        self.assertEqual(update(self.current, self.release, self.fetch), self.current)
        self.assertFalse(self.calls)
        self.assertEqual(update(self.current, self.release, self.fetch, True), self.current)
        self.assertEqual(self.calls, [self.check, self.pkg])

    def test_reject_unstable_or_invalid_releases(self):
        for change in (dict(draft=True), dict(prerelease=True), dict(tag_name="v2.11.0-rc1"),
                       dict(tag_name="v2.11.0/other"), dict(assets=[])):
            with self.subTest(change=change), self.assertRaises(ValueError):
                update(self.old, {**self.release, **change}, self.fetch)
        self.assertFalse(self.calls)

    def test_reject_downgrade_mutation_and_url_drift(self):
        for cask in (self.current.replace("2.10.0", "3.0.0"),
                     self.old.replace("2.9.0", "2.10.0"), self.old.replace("DUNE-", "Other-")):
            with self.assertRaises(ValueError):
                update(cask, self.release, self.fetch)
        self.assertFalse(self.calls)

    def test_reject_corrupt_download(self):
        self.files[self.pkg] = b"changed"
        with self.assertRaisesRegex(ValueError, "digest mismatch"):
            update(self.old, self.release, self.fetch)

    def test_reject_wrong_checksum_filename(self):
        self.files[self.check] = f"{self.sha}  other.dmg\n".encode()
        self.release["assets"][1]["digest"] = "sha256:" + digest(self.files[self.check])
        with self.assertRaisesRegex(ValueError, "Published checksum"):
            update(self.old, self.release, self.fetch)
        self.assertEqual(self.calls, [self.check])

    def test_reject_missing_hash(self):
        self.release["assets"][0]["digest"] = None
        with self.assertRaises(ValueError):
            update(self.old, self.release, self.fetch)
