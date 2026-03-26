# Load pytest plugins if available to avoid import errors when optional
# dev packages are missing. CI installs requirements_test.txt; full dev
# installs requirements_dev.txt (see README Development section).
pytest_plugins = []

try:
	import pytest_asyncio  # type: ignore

	pytest_plugins.append("pytest_asyncio")
except Exception:
	# pytest_asyncio not installed; skip adding it so pytest won't error
	# when importing plugins listed in `pytest_plugins`.
	pass

pytest_plugins.append("pytest_homeassistant_custom_component")