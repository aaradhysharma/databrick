from tools.versioning import read_version, render_badge_html


def show_version_badge() -> None:
    version = read_version()
    # Try IPython (Jupyter)
    try:
        from IPython.display import HTML, display  # type: ignore
        display(HTML(render_badge_html(version)))
        return
    except Exception:
        pass
    # Try Databricks displayHTML
    try:
        displayHTML(render_badge_html(version))  # type: ignore # noqa: F821
        return
    except Exception:
        pass
    # Fallback
    print(f"Version: {version}")
