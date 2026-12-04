import pathlib
import sys
import tomllib
import unittest

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "scripts"))
import tap  # noqa: E402


def release(tag, *names):
    return {"tag_name": tag, "assets": [
        {"name": n, "digest": "sha256:" + "a" * 64,
         "browser_download_url": f"https://github.com/o/r/releases/download/{tag}/{n}"}
        for n in names]}


def template(kind, name="my-tool"):
    text = (ROOT / "templates" / f"{kind}.toml").read_text()
    return tomllib.loads(text.replace("__NAME__", name).replace("__REPO__", "o/r"))


class TapTest(unittest.TestCase):
    def test_formula_has_every_platform(self):
        names = [f"my-tool-1.2.3-{p}.tar.gz" for p in tap.PLATFORMS]
        path, text = tap.build("my-tool", template("formula"), release("v1.2.3", *names))
        self.assertEqual(path, "Formula/my-tool.rb")
        self.assertIn("class MyTool < Formula", text)
        for name in names:
            self.assertIn(name, text)

    def test_cask_for_one_arch_requires_it(self):
        package = template("cask")
        del package["assets"]["macos-x86_64"]
        _, text = tap.build("my-tool", package, release("v1.0.0", "my-tool-1.0.0-arm64.dmg"))
        self.assertIn("depends_on arch: :arm64", text)
        self.assertNotIn("on_intel", text)

    def test_missing_asset_fails(self):
        with self.assertRaises(tap.TapError):
            tap.build("my-tool", template("formula"), release("v1.0.0"))

    def test_hostile_tag_is_rejected(self):
        with self.assertRaises(tap.TapError):
            tap.build("my-tool", template("formula"), release('v1.0.0"; system("x'))

    def test_manifest_text_cannot_interpolate(self):
        self.assertEqual(tap.ruby("#{x}"), '"\\#{x}"')

    def test_committed_manifests_parse(self):
        for manifest in (ROOT / "packages").glob("*.toml"):
            self.assertIn("repo", tomllib.loads(manifest.read_text()), manifest.name)


if __name__ == "__main__":
    unittest.main()
