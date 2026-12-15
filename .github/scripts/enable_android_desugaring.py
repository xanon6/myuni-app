import re
from pathlib import Path


def insert_after_opening_block(content: str, block_name: str, insertion: str) -> str:
    match = re.search(rf"\b{re.escape(block_name)}\b\s*\{{", content)
    if match is None:
        return content

    return content[: match.end()] + "\n" + insertion + content[match.end() :]


def configure_groovy(path: Path) -> None:
    content = path.read_text()

    if "coreLibraryDesugaringEnabled" not in content:
        if re.search(r"\bcompileOptions\b\s*\{", content):
            content = insert_after_opening_block(
                content,
                "compileOptions",
                "        coreLibraryDesugaringEnabled true",
            )
        else:
            updated = insert_after_opening_block(
                content,
                "android",
                "    compileOptions {\n"
                "        coreLibraryDesugaringEnabled true\n"
                "    }",
            )
            if updated == content:
                raise RuntimeError(f"Could not find the android block in {path}")
            content = updated

    if "desugar_jdk_libs" not in content:
        updated = insert_after_opening_block(
            content,
            "dependencies",
            "    coreLibraryDesugaring 'com.android.tools:desugar_jdk_libs:2.1.4'",
        )
        if updated == content:
            updated = content.rstrip() + (
                "\n\ndependencies {\n"
                "    coreLibraryDesugaring 'com.android.tools:desugar_jdk_libs:2.1.4'\n"
                "}\n"
            )
        content = updated

    if "desugar_jdk_libs" not in content:
        raise RuntimeError(f"Could not add the desugaring dependency to {path}")

    path.write_text(content)


def configure_kotlin(path: Path) -> None:
    content = path.read_text()

    if "isCoreLibraryDesugaringEnabled" not in content:
        if re.search(r"\bcompileOptions\b\s*\{", content):
            content = insert_after_opening_block(
                content,
                "compileOptions",
                "        isCoreLibraryDesugaringEnabled = true",
            )
        else:
            updated = insert_after_opening_block(
                content,
                "android",
                "    compileOptions {\n"
                "        isCoreLibraryDesugaringEnabled = true\n"
                "    }",
            )
            if updated == content:
                raise RuntimeError(f"Could not find the android block in {path}")
            content = updated

    if "desugar_jdk_libs" not in content:
        updated = insert_after_opening_block(
            content,
            "dependencies",
            '    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")',
        )
        if updated == content:
            updated = content.rstrip() + (
                "\n\ndependencies {\n"
                '    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")\n'
                "}\n"
            )
        content = updated

    if "desugar_jdk_libs" not in content:
        raise RuntimeError(f"Could not add the desugaring dependency to {path}")

    path.write_text(content)


def main() -> None:
    configured = False
    for gradle_file in (
        Path("android/app/build.gradle"),
        Path("android/app/build.gradle.kts"),
    ):
        if gradle_file.exists():
            configured = True
            if gradle_file.suffix == ".kts":
                configure_kotlin(gradle_file)
            else:
                configure_groovy(gradle_file)

    if not configured:
        raise FileNotFoundError("Generated Android app Gradle file not found")


if __name__ == "__main__":
    main()
