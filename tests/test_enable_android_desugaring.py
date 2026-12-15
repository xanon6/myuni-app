import importlib.util
import tempfile
import unittest
from pathlib import Path


SCRIPT = (
    Path(__file__).resolve().parents[1]
    / ".github"
    / "scripts"
    / "enable_android_desugaring.py"
)
SPEC = importlib.util.spec_from_file_location("enable_android_desugaring", SCRIPT)
MODULE = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(MODULE)


class EnableAndroidDesugaringTests(unittest.TestCase):
    def test_groovy_with_empty_dependencies_block(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "build.gradle"
            path.write_text(
                "android {\n"
                "    compileOptions {\n"
                "        sourceCompatibility JavaVersion.VERSION_11\n"
                "    }\n"
                "}\n"
                "dependencies {\n"
                "}\n"
            )

            MODULE.configure_groovy(path)
            result = path.read_text()

            self.assertIn("coreLibraryDesugaringEnabled true", result)
            self.assertIn(
                "coreLibraryDesugaring 'com.android.tools:desugar_jdk_libs:2.1.4'",
                result,
            )

            MODULE.configure_groovy(path)
            self.assertEqual(result, path.read_text())

    def test_kotlin_adds_missing_blocks(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "build.gradle.kts"
            path.write_text('plugins {\n    id("com.android.application")\n}\nandroid {\n}\n')

            MODULE.configure_kotlin(path)
            result = path.read_text()

            self.assertIn("isCoreLibraryDesugaringEnabled = true", result)
            self.assertIn(
                'coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")',
                result,
            )


if __name__ == "__main__":
    unittest.main()
