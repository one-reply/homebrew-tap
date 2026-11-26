import unittest

from update import newer_stable


class StableReleases(unittest.TestCase):
    def test_catches_up_in_version_order_and_ignores_previews(self):
        def release(tag, *, draft=False, prerelease=False):
            return {"tag_name": tag, "draft": draft, "prerelease": prerelease}

        releases = [release("v1.0.11"), release("v1.0.9"), release("v1.0.14", draft=True),
                    release("v1.0.10"), release("v1.0.12", prerelease=True), release("vnext")]
        self.assertEqual([r["tag_name"] for r in newer_stable(releases, "1.0.9")],
                         ["v1.0.10", "v1.0.11"])
