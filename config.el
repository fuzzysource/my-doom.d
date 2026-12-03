;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!


;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets. It is optional.
;; (setq user-full-name "John Doe"
;;       user-mail-address "john@doe.com")

;; Doom exposes five (optional) variables for controlling fonts in Doom:
;;
;; - `doom-font' -- the primary font to use
;; - `doom-variable-pitch-font' -- a non-monospace font (where applicable)
;; - `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;; - `doom-symbol-font' -- for symbols
;; - `doom-serif-font' -- for the `fixed-pitch-serif' face
;;
;; See 'C-h v doom-font' for documentation and more examples of what they
;; accept. For example:
;;
;;(setq doom-font (font-spec :family "Fira Code" :size 12 :weight 'semi-light)
;;      doom-variable-pitch-font (font-spec :family "Fira Sans" :size 13))
;;
;; If you or Emacs can't find your font, use 'M-x describe-font' to look them
;; up, `M-x eval-region' to execute elisp code, and 'M-x doom/reload-font' to
;; refresh your font settings. If Emacs still can't find your font, it likely
;; wasn't installed correctly. Font issues are rarely Doom issues!

;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. This is the default:
;; (setq doom-theme 'doom-one)

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type t)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/org/")


;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `after!' block, otherwise Doom's defaults may override your settings. E.g.
;;
;;   (after! PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look up their documentation).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `use-package!' for configuring packages
;; - `after!' for running code after a package has loaded
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;; Alternatively, use `C-h o' to look up a symbol (functions, variables, faces,
;; etc).
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.


(setq doom-font (font-spec :family "Monaspace Argon Frozen"
                           :size 15
                           ;;:weight 'regular
                           ))

(setq doom-theme 'doom-feather-light)

(use-package! yaml-mode
  :hook
  (yaml-mode . (lambda () (apheleia-mode -1)))
  )

(use-package! projectile
  :init
  (setq projectile-indexing-method 'alien)
  (setq projectile-enable-caching nil)
  )

(use-package! move-text
  :init
  (move-text-default-bindings)
  )

;; (use-package! format-all
;;   :commands format-all-mode
;;   :hook (prog-mode . format-all-mode)
;;   :init
;;   (map! "<f10>" 'format-all-buffer)
;;   :config
;;   (setq-default format-all-formatters
;;                 '(("C"     (astyle "--mode=c"))
;;                   ("Shell" (shfmt "-i" "4" "-ci"))
;;                   ("Clojure" (zprint))
;;                   ("Typescript" (prettier))
;;                   ("TSX" (prettier))
;;                   ("JSX" (prettier))
;;                   ("JSON" (prettier))
;;                   ("YAML" (prettier))
;;                   ("Markdown" (prettier))
;;                   ("CSS" (prettier))
;;                   ("JavaScript" (prettier))
;;                   ("Python" (yapf))
;;                   ("Go" (gofmt))
;;                   ("Java" (google-java-format))
;;                   )))
(use-package! apheleia
  :bind ([f10] . 'apheleia-format-buffer)
  :init 
  (apheleia-global-mode +1)
  :config
  (setq apheleia-remote-algorithm 'remote)
  (setf (alist-get 'caddy-fmt apheleia-formatters)
        '("caddy" "fmt" "-"))
  (setf (alist-get 'caddyfile-mode apheleia-mode-alist)
        'caddy-fmt)
  )

(use-package! json-mode
  :init
  (setq js-indent-level 2)
  )

(use-package! web-mode
  :init
  (setq web-mode-markup-indent-offset 2)
  (setq web-mode-code-indent-offset 2)
  (setq web-mode-css-indent-offset 2)
  )

(use-package! pipenv
  :hook (python-mode . pipenv-mode)
  :init
  (setq
   pipenv-projectile-after-switch-function
   #'pipenv-projectile-after-switch-extended))

(use-package! imenu-list
  :bind
  (([f6] . imenu-list)))

(use-package! ibuffer
  :bind
  (([f3] . switch-to-buffer))
  )

(use-package! treemacs
  :bind
  (([f8] . treemacs)))

(setq tramp-default-method "ssh")

;; Display the indicator fill column guideline at column 120
(setq-default fill-column 120)
(global-display-fill-column-indicator-mode 1)


(use-package! caddyfile-mode
  )

;; Prevent dire mode creating new buffer per navigation.
(setq dired-kill-when-opening-new-dired-buffer t)

(use-package! lsp-mode
  :config
  (setq lsp-enable-dap-auto-configure nil)
  (add-to-list 'lsp-disabled-clients 'semgrep-ls)
  (add-to-list 'lsp-language-id-configuration '(php-mode . "php"))
  (lsp-register-client (make-lsp-client
                        :new-connection (lsp-stdio-connection "phpantom_lsp")
                        :activation-fn (lsp-activate-on "php")
                        :server-id 'phpantom_lsp))
  )

(use-package! treesit-langs
  :config
  (treesit-langs-major-mode-setup))

;; (custom-set-faces!
;;   ;; corfu
;;   '(corfu-current :background "#2a5db0" :foreground "white")
;;   ;; company
;;   '(company-tooltip-selection :background "#2a5db0" :foreground "white")
;;   '(company-tooltip-common-selection :foreground "#ffe08a" :weight bold))

(use-package! treesit-fold
  :init
  (global-treesit-fold-mode)
  (global-treesit-fold-indicators-mode))
