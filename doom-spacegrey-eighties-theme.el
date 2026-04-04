;;; doom-spacegrey-eighties-theme.el --- Base16 Eighties Dark for Doom Emacs -*- lexical-binding: t; no-byte-compile: t; -*-
;;
;; Author: jeb
;; Source: https://github.com/chriskempson/base16-schemes
;;
;;; Commentary:
;;; Code:

(require 'doom-themes)


;;
;;; Variables

(defgroup doom-spacegrey-eighties-theme nil
  "Options for the `doom-spacegrey-eighties' theme."
  :group 'doom-themes)

(defcustom doom-spacegrey-eighties-brighter-modeline nil
  "If non-nil, more vivid colors will be used to style the mode-line."
  :group 'doom-spacegrey-eighties-theme
  :type 'boolean)

(defcustom doom-spacegrey-eighties-brighter-comments nil
  "If non-nil, comments will be highlighted in more vivid colors."
  :group 'doom-spacegrey-eighties-theme
  :type 'boolean)

(defcustom doom-spacegrey-eighties-padded-modeline 2
  "If non-nil, adds padding to the mode-line. Can be an integer to
determine the exact padding."
  :group 'doom-spacegrey-eighties-theme
  :type '(choice integer boolean))


;;
;;; Theme definition

(def-doom-theme doom-spacegrey-eighties
  "A dark theme based on the Base16 Eighties Dark palette."

  ;; name        default   256       16
  ((bg         '("#2D2D2D" nil       nil            ))
   (bg-alt     '("#262626" nil       nil            ))
   (base0      '("#1E1E1E" "black"   "black"        ))
   (base1      '("#262626" "#262626" "brightblack"  ))
   (base2      '("#2D2D2D" "#2D2D2D" "brightblack"  ))
   (base3      '("#393939" "#393939" "brightblack"  ))
   (base4      '("#515151" "#515151" "brightblack"  ))
   (base5      '("#747369" "#747369" "brightblack"  ))
   (base6      '("#A09F93" "#A09F93" "brightblack"  ))
   (base7      '("#D3D0C8" "#D3D0C8" "brightblack"  ))
   (base8      '("#E8E6DF" "#E8E6DF" "white"        ))
   (fg         '("#D3D0C8" "#D3D0C8" "brightwhite"  ))
   (fg-alt     '("#A09F93" "#A09F93" "white"        ))

   (grey       base4)
   (red        '("#F2777A" "#F2777A" "red"          ))
   (orange     '("#F99157" "#F99157" "brightred"    ))
   (green      '("#99CC99" "#99CC99" "green"        ))
   (blue       '("#6699CC" "#6699CC" "brightblue"   ))
   (violet     '("#CC99CC" "#CC99CC" "brightmagenta"))
   (teal       '("#66CCCC" "#66CCCC" "brightgreen"  ))
   (yellow     '("#FFCC66" "#FFCC66" "yellow"       ))
   (dark-blue  '("#6699CC" "#6699CC" "blue"         ))
   (magenta    '("#CC99CC" "#CC99CC" "magenta"      ))
   (cyan       '("#66CCCC" "#66CCCC" "brightcyan"   ))
   (dark-cyan  '("#66CCCC" "#66CCCC" "cyan"         ))

   ;; face categories -- required for all themes
   (highlight      yellow)
   (vertical-bar   base4)
   (selection      base3)
   (builtin        orange)
   (comments       (if doom-spacegrey-eighties-brighter-comments cyan base5))
   (doc-comments   (doom-lighten (if doom-spacegrey-eighties-brighter-comments cyan base5) 0.25))
   (constants      orange)
   (functions      blue)
   (keywords       violet)
   (methods        blue)
   (operators      fg)
   (type           yellow)
   (strings        green)
   (variables      red)
   (numbers        orange)
   (region         selection)
   (error          red)
   (warning        yellow)
   (success        green)
   (vc-modified    orange)
   (vc-added       green)
   (vc-deleted     red)

   ;; custom categories
   (hidden     `(,(car bg-alt) "black" "black"))
   (-modeline-bright doom-spacegrey-eighties-brighter-modeline)
   (-modeline-pad
    (when doom-spacegrey-eighties-padded-modeline
      (if (integerp doom-spacegrey-eighties-padded-modeline) doom-spacegrey-eighties-padded-modeline 4)))

   (modeline-fg     'unspecified)
   (modeline-fg-alt (doom-blend violet base4 (if -modeline-bright 0.5 0.2)))
   (modeline-bg
    (if -modeline-bright
        (doom-darken base3 0.1)
      base1))
   (modeline-bg-l
    (if -modeline-bright
        (doom-darken base3 0.05)
      base1))
   (modeline-bg-inactive   `(,(doom-darken (car bg-alt) 0.05) ,@(cdr base1)))
   (modeline-bg-inactive-l (doom-darken bg 0.1)))


  ;;;; Base theme face overrides
  (((font-lock-comment-face &override)
    :background (if doom-spacegrey-eighties-brighter-comments (doom-lighten bg 0.05) 'unspecified))
   ((font-lock-keyword-face &override) :foreground violet)
   ((font-lock-string-face &override) :foreground green)
   ((font-lock-type-face &override) :foreground yellow)
   ((font-lock-constant-face &override) :foreground orange)
   ((font-lock-function-name-face &override) :foreground blue)
   ((font-lock-variable-name-face &override) :foreground red)
   ((font-lock-builtin-face &override) :foreground orange)
   ((font-lock-doc-face &override) :foreground (doom-lighten (if doom-spacegrey-eighties-brighter-comments cyan base5) 0.25))
   ((font-lock-number-face &override) :foreground orange)
   ((font-lock-warning-face &override) :foreground yellow :slant 'italic)
   ((font-lock-operator-face &override) :foreground fg)
   ((font-lock-preprocessor-face &override) :foreground orange)
   ((font-lock-regexp-face &override) :foreground green)
   ((font-lock-string-delimiter-face &override) :foreground green)

   (highlight       :background (doom-blend yellow bg 0.3) :foreground fg)
   (vertical-border :foreground base4)
   (minibuffer-prompt :foreground cyan)
   (region          :background base3)
   (secondary-selection :background base2)
   (hl-line         :background base1)
   ((line-number &override) :foreground base5 :background base1)
   ((line-number-current-line &override) :foreground fg-alt :background base2)

   (mode-line
    :background modeline-bg :foreground modeline-fg
    :box (if -modeline-pad `(:line-width ,-modeline-pad :color ,modeline-bg)))
   (mode-line-inactive
    :background modeline-bg-inactive :foreground modeline-fg-alt
    :box (if -modeline-pad `(:line-width ,-modeline-pad :color ,modeline-bg-inactive)))
   (mode-line-emphasis :foreground (if -modeline-bright base8 highlight))

   ;;;; css-mode <built-in> / scss-mode
   (css-proprietary-property :foreground orange)
   (css-property             :foreground fg)
   (css-selector             :foreground red)
   ;;;; doom-modeline
   (doom-modeline-bar :background (if -modeline-bright modeline-bg highlight))
   ;;;; elscreen
   (elscreen-tab-other-screen-face :background "#353a42" :foreground "#1e2022")
   ;;;; markdown-mode
   (markdown-markup-face :foreground base5)
   (markdown-header-face :inherit 'bold :foreground red)
   ((markdown-code-face &override) :background (doom-darken bg 0.1))
   ;;;; outline <built-in>
   ((outline-1 &override) :foreground fg :weight 'ultra-bold)
   ((outline-2 &override) :foreground (doom-blend fg blue 0.35))
   ((outline-3 &override) :foreground (doom-blend fg blue 0.7))
   ((outline-4 &override) :foreground blue)
   ((outline-5 &override) :foreground (doom-blend magenta blue 0.2))
   ((outline-6 &override) :foreground (doom-blend magenta blue 0.4))
   ((outline-7 &override) :foreground (doom-blend magenta blue 0.6))
   ((outline-8 &override) :foreground fg)
   ;;;; org <built-in>
   (org-block            :background (doom-darken bg-alt 0.04))
   (org-block-begin-line :foreground base4 :slant 'italic :background (doom-darken bg 0.04))
   (org-ellipsis         :underline nil :background bg    :foreground red)
   ((org-quote &override) :background base1)
   (org-hide :foreground bg)
   ;;;; solaire-mode
   (solaire-mode-line-face
    :inherit 'mode-line
    :background modeline-bg-l
    :box (if -modeline-pad `(:line-width ,-modeline-pad :color ,modeline-bg-l)))
   (solaire-mode-line-inactive-face
    :inherit 'mode-line-inactive
    :background modeline-bg-inactive-l
    :box (if -modeline-pad `(:line-width ,-modeline-pad :color ,modeline-bg-inactive-l))))

  ;;;; Base theme variable overrides
  ())

;;;###autoload
(add-to-list 'custom-theme-load-path
             (file-name-as-directory (file-name-directory load-file-name)))

(provide-theme 'doom-spacegrey-eighties)

;;; doom-spacegrey-eighties-theme.el ends here
