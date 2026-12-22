;;; common-lisp-config.el --- Handles everything needed for Common Lisp development -*- lexical-binding: t -*-
;;; Commentary:
;;
;;
;;; Code:

(require 'magit-config)
(require 'snippets-config)
(require 'lispy-config)

(setq inferior-lisp-program "sbcl")

(use-package sly
  :ensure t
  :defer t)

(provide 'common-lisp-config)
;;; common-lisp-config.el ends here
