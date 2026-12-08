# AGENTS.md

## Project

The Cadoles theme for Zensical, packaged as a Python distribution
(`zensical-theme-cadoles`) that registers the `cadoles` theme through the
`mkdocs.themes` entry point. It extends the built-in Zensical theme.

## Layout

- `src/zensical_theme_cadoles/mkdocs_theme.yml`: theme defaults (logo,
  favicon, fonts, palettes). Projects override any of them.
- `src/zensical_theme_cadoles/main.html`: adds the Cadoles stylesheet.
- `src/zensical_theme_cadoles/assets/cadoles/`: stylesheet, logo, favicon.
- `tests/site/`: smoke-test site; `tests/check_site.py` checks its output.

## Commands

Install with `pip install -e .`, then:

- `make test`: build the smoke-test site and check it.
- `make lint`: check that the configuration files parse.
- `make build`: build the wheel.
- `make serve`: preview the smoke-test site.

## Conventions

- Everything is written in English.
- Defaults only: never force a setting a project might want to override.
- Keep colors in the CSS variables at the top of `cadoles.css`, for both
  the `default` and `slate` schemes.
- Bump `version` in `pyproject.toml` for every release; projects install the
  theme from a Git tag.

## Do not

- Commit the built site (`tests/site/site/`) or `dist/`.
- Change the Cadoles logo files: they come from the Cadoles brand assets.
