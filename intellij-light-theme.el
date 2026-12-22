;;; intellij-light-theme.el --- IntelliJ IDEA Light color theme -*- lexical-binding: t; -*-

;; Author: maulik
;; Version: 0.1.0
;; Package-Requires: ((emacs "27.1"))
;; Keywords: faces, theme, light
;; URL: https://github.com/MaulikBariya/intellij-light-theme-emacs
;; SPDX-License-Identifier: MIT

;;; Commentary:
;; Colors taken from the IntelliJ IDEA "IntelliJ Light" editor scheme.
;; The mode line is a deep blue (#335EA8) with bright accents for
;; doom-modeline segments so they stay readable.
;;
;; Usage:
;;   (load-theme 'intellij-light t)

;;; Code:

(deftheme intellij-light "IntelliJ IDEA Light editor scheme.")

(let ((bg        "#FFFFFF")
      (fg        "#080808")
      (bg-alt    "#F7F8FA")   ; tool windows / popups
      (hl-line   "#F5F8FE")   ; caret row
      (region    "#A6D2FF")
      (border    "#EBECF0")
      (ln        "#AEB3C2")
      (ln-cur    "#767A8A")
      (keyword   "#0033B3")
      (string    "#067D17")
      (number    "#1750EB")
      (comment   "#8C8C8C")
      (func      "#00627A")
      (field     "#871094")
      (annot     "#9E880D")
      (doc-tag   "#3D3D3D")
      (escape    "#0037A6")
      (link      "#2A58FF")
      (error     "#F50000")
      (warning   "#E5A000")
      (success   "#067D17")
      (search    "#F6D57A")
      (search-2  "#FCEFC4")
      (ident     "#EDEBFC")   ; identifier under caret
      (paren     "#93D9D9")
      (popup-sel "#D4E2FF")
      (diff-add  "#E6F5E3") (diff-add-hi "#C3E8BC")
      (diff-del  "#FDE7E9") (diff-del-hi "#F7C3C9")
      (diff-chg  "#E8EEFC")
      ;; difftastic.el matches these faces by foreground, so they must have one
      (diff-add-fg "#22863A") (diff-del-fg "#B31D28")
      ;; mode line: unchanged blue from current setup
      (ml-bg "#335EA8") (ml-fg "#85CEEB") (ml-box "#1A2F54")
      (mli-bg "#9B9C97") (mli-fg "#F0F0EF") (mli-box "#4E4E4C"))

  (custom-theme-set-faces
   'intellij-light

   ;; base
   `(default ((t (:background ,bg :foreground ,fg))))
   `(cursor ((t (:background ,fg))))
   `(fringe ((t (:background ,bg :foreground ,ln))))
   `(region ((t (:background ,region :extend t))))
   `(secondary-selection ((t (:background ,ident :extend t))))
   `(hl-line ((t (:background ,hl-line :extend t))))
   `(highlight ((t (:background ,popup-sel))))
   `(vertical-border ((t (:foreground ,border))))
   `(window-divider ((t (:foreground ,border))))
   `(window-divider-first-pixel ((t (:foreground ,border))))
   `(window-divider-last-pixel ((t (:foreground ,border))))
   `(minibuffer-prompt ((t (:foreground ,keyword :weight bold))))
   `(link ((t (:foreground ,link :underline t))))
   `(link-visited ((t (:foreground ,field :underline t))))
   `(shadow ((t (:foreground ,comment))))
   `(error ((t (:foreground ,error :weight bold))))
   `(warning ((t (:foreground ,warning :weight bold))))
   `(success ((t (:foreground ,success :weight bold))))
   `(escape-glyph ((t (:foreground ,escape))))
   `(trailing-whitespace ((t (:background "#FFD5CC"))))
   `(whitespace-space ((t (:foreground "#D3D5DB"))))
   `(whitespace-tab ((t (:foreground "#D3D5DB"))))
   `(whitespace-newline ((t (:foreground "#D3D5DB"))))
   `(fill-column-indicator ((t (:foreground ,border))))
   `(header-line ((t (:background ,bg-alt :foreground ,fg))))
   `(tooltip ((t (:background ,bg-alt :foreground ,fg))))

   ;; line numbers
   `(line-number ((t (:background ,bg :foreground ,ln))))
   `(line-number-current-line ((t (:background ,hl-line :foreground ,ln-cur))))

   ;; mode line (kept blue)
   `(mode-line ((t (:background ,ml-bg :foreground ,ml-fg :box (:line-width 1 :color ,ml-box)))))
   `(mode-line-inactive ((t (:background ,mli-bg :foreground ,mli-fg :box (:line-width 1 :color ,mli-box)))))
   `(mode-line-buffer-id ((t (:foreground "#FFFFFF" :weight bold))))
   `(mode-line-emphasis ((t (:foreground "#FFFFFF" :weight bold))))
   `(mode-line-highlight ((t (:foreground "#FFFFFF" :box (:line-width 1 :color "#FFFFFF")))))

   ;; search
   `(isearch ((t (:background ,search :foreground ,fg :weight bold))))
   `(lazy-highlight ((t (:background ,search-2 :foreground ,fg))))
   `(isearch-fail ((t (:background "#FFD5CC"))))
   `(match ((t (:background ,search-2))))
   `(show-paren-match ((t (:background ,paren :weight bold))))
   `(show-paren-mismatch ((t (:background ,error :foreground "#FFFFFF"))))

   ;; syntax
   `(font-lock-keyword-face ((t (:foreground ,keyword))))
   `(font-lock-builtin-face ((t (:foreground ,keyword))))
   `(font-lock-string-face ((t (:foreground ,string))))
   `(font-lock-doc-face ((t (:foreground ,comment :slant italic))))
   `(font-lock-doc-markup-face ((t (:foreground ,doc-tag :slant italic :weight bold))))
   `(font-lock-comment-face ((t (:foreground ,comment :slant italic))))
   `(font-lock-comment-delimiter-face ((t (:foreground ,comment :slant italic))))
   `(font-lock-function-name-face ((t (:foreground ,func))))
   `(font-lock-function-call-face ((t (:foreground ,fg))))
   `(font-lock-variable-name-face ((t (:foreground ,fg))))
   `(font-lock-variable-use-face ((t (:foreground ,fg))))
   `(font-lock-property-name-face ((t (:foreground ,field))))
   `(font-lock-property-use-face ((t (:foreground ,field))))
   `(font-lock-type-face ((t (:foreground ,fg))))
   `(font-lock-constant-face ((t (:foreground ,field :slant italic))))
   `(font-lock-number-face ((t (:foreground ,number))))
   `(font-lock-escape-face ((t (:foreground ,escape))))
   `(font-lock-preprocessor-face ((t (:foreground ,annot))))
   `(font-lock-negation-char-face ((t (:foreground ,keyword))))
   `(font-lock-operator-face ((t (:foreground ,fg))))
   `(font-lock-bracket-face ((t (:foreground ,fg))))
   `(font-lock-delimiter-face ((t (:foreground ,fg))))
   `(font-lock-punctuation-face ((t (:foreground ,fg))))
   `(font-lock-regexp-grouping-backslash ((t (:foreground ,escape))))
   `(font-lock-regexp-grouping-construct ((t (:foreground ,escape))))
   `(font-lock-warning-face ((t (:foreground ,warning :weight bold))))
   `(highlight-numbers-number ((t (:foreground ,number))))
   `(highlight-quoted-symbol ((t (:foreground ,field))))

   ;; diagnostics (wavy underlines like IntelliJ)
   `(flycheck-error ((t (:underline (:style wave :color ,error)))))
   `(flycheck-warning ((t (:underline (:style wave :color ,warning)))))
   `(flycheck-info ((t (:underline (:style wave :color ,string)))))
   `(flymake-error ((t (:underline (:style wave :color ,error)))))
   `(flymake-warning ((t (:underline (:style wave :color ,warning)))))
   `(flymake-note ((t (:underline (:style wave :color ,string)))))
   `(lsp-face-highlight-textual ((t (:background ,ident))))
   `(lsp-face-highlight-read ((t (:background ,ident))))
   `(lsp-face-highlight-write ((t (:background "#FCE8F4"))))
   `(eglot-highlight-symbol-face ((t (:background ,ident))))

   ;; completion popups / minibuffer
   `(vertico-current ((t (:background ,popup-sel :extend t))))
   `(completions-common-part ((t (:foreground ,keyword :weight bold))))
   `(orderless-match-face-0 ((t (:foreground ,keyword :weight bold))))
   `(orderless-match-face-1 ((t (:foreground ,field :weight bold))))
   `(orderless-match-face-2 ((t (:foreground ,string :weight bold))))
   `(orderless-match-face-3 ((t (:foreground ,func :weight bold))))
   `(marginalia-documentation ((t (:foreground ,comment :slant italic))))
   `(corfu-default ((t (:background ,bg-alt :foreground ,fg))))
   `(corfu-current ((t (:background ,popup-sel))))
   `(corfu-border ((t (:background ,border))))
   `(company-tooltip ((t (:background ,bg-alt :foreground ,fg))))
   `(company-tooltip-selection ((t (:background ,popup-sel))))
   `(company-tooltip-common ((t (:foreground ,keyword :weight bold))))
   `(company-tooltip-annotation ((t (:foreground ,comment))))
   `(company-scrollbar-bg ((t (:background ,border))))
   `(company-scrollbar-fg ((t (:background ,ln))))

   ;; diff / magit / git gutter
   `(diff-added ((t (:background ,diff-add :extend t))))
   `(diff-removed ((t (:background ,diff-del :extend t))))
   `(diff-changed ((t (:background ,diff-chg :extend t))))
   `(diff-refine-added ((t (:background ,diff-add-hi))))
   `(diff-refine-removed ((t (:background ,diff-del-hi))))
   `(diff-header ((t (:background ,bg-alt))))
   `(diff-file-header ((t (:background ,bg-alt :weight bold))))
   `(magit-diff-added ((t (:background ,diff-add :foreground ,diff-add-fg :extend t))))
   `(magit-diff-added-highlight ((t (:background ,diff-add-hi :foreground ,diff-add-fg :extend t))))
   `(magit-diff-removed ((t (:background ,diff-del :foreground ,diff-del-fg :extend t))))
   `(magit-diff-removed-highlight ((t (:background ,diff-del-hi :foreground ,diff-del-fg :extend t))))
   `(magit-diff-context-highlight ((t (:background ,bg-alt :extend t))))
   `(magit-diff-hunk-heading ((t (:background ,border :foreground ,ln-cur :extend t))))
   `(magit-diff-hunk-heading-highlight ((t (:background ,popup-sel :foreground ,fg :extend t))))
   `(magit-section-highlight ((t (:background ,hl-line :extend t))))
   `(magit-branch-local ((t (:foreground ,keyword))))
   `(magit-branch-remote ((t (:foreground ,string))))
   `(magit-hash ((t (:foreground ,comment))))
   `(diff-hl-insert ((t (:foreground "#AADEAA" :background "#AADEAA"))))
   `(diff-hl-delete ((t (:foreground "#C8C8C8" :background "#C8C8C8"))))
   `(diff-hl-change ((t (:foreground "#BCCFF9" :background "#BCCFF9"))))
   `(git-gutter-fr:added ((t (:foreground "#AADEAA"))))
   `(git-gutter-fr:deleted ((t (:foreground "#C8C8C8"))))
   `(git-gutter-fr:modified ((t (:foreground "#BCCFF9"))))

   ;; org / markdown
   `(org-level-1 ((t (:foreground ,keyword :weight bold :height 1.2))))
   `(org-level-2 ((t (:foreground ,func :weight bold :height 1.1))))
   `(org-level-3 ((t (:foreground ,field :weight bold))))
   `(org-level-4 ((t (:foreground ,string :weight bold))))
   `(org-level-5 ((t (:foreground ,annot :weight bold))))
   `(org-level-6 ((t (:foreground ,number :weight bold))))
   `(org-block ((t (:background ,bg-alt :extend t))))
   `(org-block-begin-line ((t (:background ,bg-alt :foreground ,comment :slant italic :extend t))))
   `(org-block-end-line ((t (:background ,bg-alt :foreground ,comment :slant italic :extend t))))
   `(org-code ((t (:foreground ,string))))
   `(org-verbatim ((t (:foreground ,field))))
   `(org-todo ((t (:foreground ,error :weight bold))))
   `(org-done ((t (:foreground ,success :weight bold))))
   `(org-date ((t (:foreground ,number :underline t))))
   `(org-link ((t (:foreground ,link :underline t))))
   `(org-document-title ((t (:foreground ,keyword :weight bold :height 1.3))))
   `(org-meta-line ((t (:foreground ,comment))))
   `(org-tag ((t (:foreground ,annot))))
   `(markdown-header-face ((t (:foreground ,keyword :weight bold))))
   `(markdown-code-face ((t (:background ,bg-alt :extend t))))
   `(markdown-inline-code-face ((t (:foreground ,string))))

   ;; treemacs / dired
   `(treemacs-root-face ((t (:foreground ,fg :weight bold))))
   `(treemacs-directory-face ((t (:foreground ,fg))))
   `(treemacs-file-face ((t (:foreground ,fg))))
   `(treemacs-git-modified-face ((t (:foreground "#0032A0"))))
   `(treemacs-git-added-face ((t (:foreground ,string))))
   `(treemacs-git-untracked-face ((t (:foreground "#A53D3D"))))
   `(dired-directory ((t (:foreground ,keyword :weight bold))))
   `(dired-symlink ((t (:foreground ,func))))

   ;; misc
   `(rainbow-delimiters-depth-1-face ((t (:foreground ,fg))))
   `(rainbow-delimiters-depth-2-face ((t (:foreground ,keyword))))
   `(rainbow-delimiters-depth-3-face ((t (:foreground ,string))))
   `(rainbow-delimiters-depth-4-face ((t (:foreground ,field))))
   `(rainbow-delimiters-depth-5-face ((t (:foreground ,func))))
   `(rainbow-delimiters-depth-6-face ((t (:foreground ,annot))))
   `(rainbow-delimiters-unmatched-face ((t (:foreground ,error :weight bold))))
   `(hl-todo ((t (:foreground ,annot :weight bold :slant italic))))

   ;; ANSI colors (difftastic, compilation, shell, eshell, vterm via inherit).
   ;; Defaults like yellow3 are unreadable on white; these are >=4.5:1.
   `(ansi-color-black ((t (:foreground ,fg :background ,fg))))
   `(ansi-color-red ((t (:foreground "#C4161C" :background "#C4161C"))))
   `(ansi-color-green ((t (:foreground ,string :background ,string))))
   `(ansi-color-yellow ((t (:foreground "#8A6100" :background "#8A6100"))))
   `(ansi-color-blue ((t (:foreground ,keyword :background ,keyword))))
   `(ansi-color-magenta ((t (:foreground ,field :background ,field))))
   `(ansi-color-cyan ((t (:foreground ,func :background ,func))))
   `(ansi-color-white ((t (:foreground ,ln-cur :background ,border))))
   `(ansi-color-bright-black ((t (:foreground ,comment :background ,comment))))
   `(ansi-color-bright-red ((t (:foreground "#E0301E" :background "#E0301E"))))
   `(ansi-color-bright-green ((t (:foreground "#2E8B2E" :background "#2E8B2E"))))
   `(ansi-color-bright-yellow ((t (:foreground "#A66F00" :background "#A66F00"))))
   `(ansi-color-bright-blue ((t (:foreground ,number :background ,number))))
   `(ansi-color-bright-magenta ((t (:foreground "#A626A4" :background "#A626A4"))))
   `(ansi-color-bright-cyan ((t (:foreground "#00808A" :background "#00808A"))))
   `(ansi-color-bright-white ((t (:foreground ,comment :background ,bg-alt))))
   `(doom-modeline-bar ((t (:background ,ml-fg))))
   ;; bright accents readable on the blue mode line (~5:1 contrast)
   `(doom-modeline-info ((t (:foreground "#9CF59C" :weight bold))))
   `(doom-modeline-lsp-success ((t (:foreground "#9CF59C" :weight bold))))
   `(doom-modeline-battery-normal ((t (:foreground "#9CF59C" :weight bold))))
   `(doom-modeline-battery-charging ((t (:foreground "#9CF59C" :weight bold))))
   `(doom-modeline-battery-full ((t (:foreground "#9CF59C" :weight bold))))
   `(doom-modeline-warning ((t (:foreground "#FFD75F" :weight bold))))
   `(doom-modeline-lsp-warning ((t (:foreground "#FFD75F" :weight bold))))
   `(doom-modeline-battery-warning ((t (:foreground "#FFD75F" :weight bold))))
   `(doom-modeline-buffer-modified ((t (:foreground "#FFD75F" :weight bold))))
   `(doom-modeline-urgent ((t (:foreground "#FFB3B3" :weight bold))))
   `(doom-modeline-lsp-error ((t (:foreground "#FFB3B3" :weight bold))))
   `(doom-modeline-battery-critical ((t (:foreground "#FFB3B3" :weight bold))))
   `(doom-modeline-battery-error ((t (:foreground "#FFB3B3" :weight bold))))
   `(solaire-default-face ((t (:background ,bg-alt))))
   `(solaire-fringe-face ((t (:background ,bg-alt))))
   `(solaire-hl-line-face ((t (:background ,hl-line))))))

;;;###autoload
(when load-file-name
  (add-to-list 'custom-theme-load-path
               (file-name-as-directory (file-name-directory load-file-name))))

(provide-theme 'intellij-light)
;;; intellij-light-theme.el ends here
