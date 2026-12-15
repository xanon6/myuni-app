from pathlib import Path


def insert_after_opening_block(content: str, block_name: str, insertion: str) -> str:
    marker = f"{block_name} {{"
    start = content.find(marker)
    if start == -1:
        return content

    opening = start + len(marker)
    return content[:opening] + "\n" + insertion + content[opening:]


def configure_groovy(path: Path) -> None:
    content = path.read_text()

    if "coreLibraryDesugaringEnabled" not in content:
        if "compileOptions {" in content:
            content = insert_after_opening_block(
                content,
                "compileOptions",
                "        coreLibraryDesugaringEnabled true",
            )
        else:
            content = insert_after_opening_block(
                content,
                "android",
                "    compileOptions {\n"
                "        coreLibraryDesugaringEnabled true\n"
                "    }",
            )

    if "desugar_jdk_libs" not in content:
        content = insert_after_opening_block(
            content,
            "dependencies",
            "    coreLibraryDesugaring 'com.android.tools:desugar_jdk_libs:2.1.4'",
        )

    path.write_text(content)


def configure_kotlin(path: Path) -> None:
    content = path.read_text()

    if "isCoreLibraryDesugaringEnabled" not in content:
        if "compileOptions {" in content:
            content = insert_after_opening_block(
                content,
                "compileOptions",
                "        isCoreLibraryDesugaringEnabled = true",
            )
        else:
            content = insert_after_opening_block(
                content,
                "android",
                "    compileOptions {\n"
                "        isCoreLibraryDesugaringEnabled = true\n"
                "    }",
            )

    if "desugar_jdk_libs" not in content:
        content = insert_after_opening_block(
            content,
            "dependencies",
            '    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")',
        )

    path.write_text(content)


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
