# zensical-theme

The Cadoles theme for [Zensical](https://zensical.org/) documentation sites:
Cadoles navy and blue, Bebas Neue headings, Roboto text, Cadoles logo and
favicon. It is the default theme of the documentation sites of the Cadoles
organization, and it remains optional.

![License: GPL-3.0-or-later](https://img.shields.io/badge/license-GPL--3.0--or--later-blue)

## Getting started

Install the theme next to Zensical:

```sh
pip install "zensical-theme-cadoles @ git+https://github.com/Cadoles/zensical-theme@v0.1.0"
```

Then select it in `zensical.toml`:

```toml
[project.theme]
name = "cadoles"
```

That single line sets the logo, the favicon, the fonts, the light and dark
palettes and the Cadoles stylesheet.

## Usage

### Overriding a setting

The theme only provides defaults. Any key set in the project's
`[project.theme]` table takes precedence, for example a different logo:

```toml
[project.theme]
name = "cadoles"
logo = "assets/my-project-logo.svg"
```

Defining `[[project.theme.palette]]` entries replaces the Cadoles palettes
entirely. The stylesheet stays active as long as the theme is selected.

### Not using the theme

Remove the `name = "cadoles"` line: the site falls back to the default
Zensical theme. No exception is needed (DOC-009 of the Cadoles standards).

### Fonts

Roboto and JetBrains Mono are loaded by Zensical from Google Fonts, and Bebas
Neue by the stylesheet, also from Google Fonts.

### Developing the theme

```sh
pip install -e .
make test    # builds tests/site with the theme and checks the output
make serve   # previews tests/site with live reload
```

`make help` lists all targets.

## Contributing

Contributions follow the [Cadoles contributing guide](https://github.com/Cadoles/.github/blob/main/CONTRIBUTING.md).

## License

[GPL-3.0-or-later](LICENSE). The Cadoles name and logo are trademarks of
Cadoles and are only meant to identify Cadoles projects.
