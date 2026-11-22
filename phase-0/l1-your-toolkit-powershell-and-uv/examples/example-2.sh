uv python install 3.13      # install Python 3.13 (once per computer)
uv init text-tools          # create a project folder with pyproject.toml and main.py
cd text-tools
uv run main.py             # run a file using the project's Python
uv add --dev pytest         # add a tool only needed for development
