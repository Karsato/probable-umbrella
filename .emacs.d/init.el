;;; init.el --- Configuración Minimalista y Moderna 2026

;; 1. CONFIGURACIÓN DE PAQUETES (ELPA/MELPA)
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

;; Instalar use-package si no está presente
(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))
(eval-when-compile (require 'use-package))
(setq use-package-always-ensure t)

;; 2. ESTÉTICA Y UI (Adiós a lo viejo)
(setq inhibit-startup-message t)
(tool-bar-mode -1)          ; Quitar barra de herramientas
(menu-bar-mode -1)          ; Quitar barra de menú
(scroll-bar-mode -1)        ; Quitar barra de desplazamiento
(set-fringe-mode 10)        ; Un poco de aire en los bordes
(load-theme 'modus-vivendi t) ; Tema oscuro de alta accesibilidad (nativo)

;; 3. EL CORAZÓN MODERNO (Vertico + Consult)
(use-package vertico
  :init
  (vertico-mode))

(use-package marginalia
  :init
  (marginalia-mode))

(use-package orderless
  :custom
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles basic partial-completion)))))

(use-package consult
  :bind (("C-s" . consult-line)     ; Búsqueda mejorada
         ("C-x b" . consult-buffer) ; Cambio de buffer con preview
         ("M-y" . consult-yank-pop)))

;; 4. PROGRAMACIÓN Y HERRAMIENTAS
(use-package magit)         ; El imprescindible

(use-package just-mode)     ; Resaltado para tus Justfiles

(use-package justl          ; Interfaz tipo Magit para Just
  :bind ("C-c j" . justl))

;; Configurar 'just' como comando de compilación rápido
(global-set-key (kbd "<f5>") (lambda () (interactive) (compile "just ")))

;; 5. ORG-MODE Y LITERATE PROGRAMMING
(use-package org
  :config
  (setq org-log-done 'time)
  (setq org-edit-src-content-indentation 0)
  ;; Permitir ejecución de lenguajes comunes en bloques de código
  (org-babel-do-load-languages
  'org-babel-load-languages
  '((emacs-lisp . t)
     (shell . t)
     (python . t))))

;; 6. CALIDAD DE VIDA
(setq make-backup-files nil) ; No más archivos terminados en ~
(setq auto-save-default nil)
(electric-pair-mode 1)       ; Autocerrar paréntesis/llaves
(global-display-line-numbers-mode t) ; Números de línea

;; 7. PERSONALIZACIONES (Guardar en archivo aparte para no ensuciar init.el)
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(when (file-exists-p custom-file)
  (load custom-file))


;; ----------- Añadidos --------------

;; Exportar a Markdown
(with-eval-after-load 'ox (require 'ox-md))

;; Edición multilinea
(use-package multiple-cursors
  :bind (("C-S-c C-S-c" . mc/edit-lines) ; Editar todas las líneas de la región
         ("C->"         . mc/mark-next-like-this) ; Seleccionar siguiente coincidencia
         ("C-<"         . mc/mark-previous-like-this)))



;;; init.el ends here
