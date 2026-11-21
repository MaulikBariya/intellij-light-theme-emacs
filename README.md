# IntelliJ Light Theme for Emacs

An Emacs color theme that mirrors the **IntelliJ Light** editor scheme from
JetBrains IntelliJ IDEA — white background, blue keywords, green strings,
purple fields — paired with a deep blue mode line.

## Palette

| Element            | Color     |
|--------------------|-----------|
| Background         | `#FFFFFF` |
| Foreground         | `#080808` |
| Keywords / builtins| `#0033B3` |
| Strings            | `#067D17` |
| Numbers            | `#1750EB` |
| Comments (italic)  | `#8C8C8C` |
| Function names     | `#00627A` |
| Fields / properties| `#871094` |
| Constants (italic) | `#871094` |
| Annotations        | `#9E880D` |
| Selection          | `#A6D2FF` |
| Current line       | `#F5F8FE` |
| Mode line          | `#335EA8` / `#85CEEB` |

Mode line accents (doom-modeline) use bright colors for readability on blue:
green `#9CF59C`, yellow `#FFD75F`, red `#FFB3B3`.

## Supported packages

Built-in faces (font-lock incl. tree-sitter faces, line numbers, isearch,
show-paren, diff, whitespace), org, markdown, magit, diff-hl, git-gutter,
flycheck, flymake, lsp-mode, eglot, vertico, orderless, marginalia, corfu,
company, treemacs, dired, rainbow-delimiters, hl-todo, doom-modeline,
solaire-mode.

## Requirements

- **Emacs 27.1+** (tested on 30.1). On 27/28 the tree-sitter-era faces
  (numbers, properties, operators) are skipped; everything else works.
- Best in GUI Emacs or a truecolor terminal (`COLORTERM=truecolor`).
  256-color terminals get approximations; wavy error underlines need GUI.
- Package faces (magit, corfu, …) apply only when that package is installed.

## Installation

### Manual

```sh
git clone https://github.com/MaulikBariya/intellij-light-theme-emacs ~/.emacs.d/themes/intellij-light
```

```elisp
(add-to-list 'custom-theme-load-path "~/.emacs.d/themes/intellij-light/")
(load-theme 'intellij-light t)
```

### use-package (Emacs 30+ `:vc`)

```elisp
(use-package intellij-light-theme
  :vc (:url "https://github.com/MaulikBariya/intellij-light-theme-emacs")
  :config (load-theme 'intellij-light t))
```

### straight.el

```elisp
(straight-use-package
 '(intellij-light-theme :host github :repo "MaulikBariya/intellij-light-theme-emacs"))
(load-theme 'intellij-light t)
```

### Doom Emacs

`packages.el`:

```elisp
(package! intellij-light-theme
  :recipe (:host github :repo "MaulikBariya/intellij-light-theme-emacs"))
```

`config.el`:

```elisp
(setq doom-theme 'intellij-light)
```

Or drop `intellij-light-theme.el` into `~/.config/doom/themes/`.

## Customizing

Override any face after loading:

```elisp
(custom-theme-set-faces
 'intellij-light
 '(mode-line ((t (:background "#2B5797")))))
```

Tip: solaire-mode tints non-file buffers `#F7F8FA`. Disable solaire-mode for
pure white everywhere.

## License

MIT — see [LICENSE](LICENSE). Not affiliated with JetBrains.
