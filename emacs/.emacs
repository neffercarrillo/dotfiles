;;-*-mode:elisp-byte-code-*-


;; Added by Package.el.  This must come before configurations of
;; installed packages.  Don't delete this line.  If you don't want it,
;; just comment it out by adding a semicolon to the start of the line.
;; You may delete these explanatory comments.
(package-initialize)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;
;; package manager config
;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(require 'package)
(add-to-list 'package-archives
             '("melpa" . "http://melpa.org/packages/") t)

(require 'project)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;
;; theme
;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(load-theme 'wombat t)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;
;; vars
;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(setq *my-custom-home-dir-windows* "c:/workspace")
(setq *my-custom-home-dir-linux* "~/workspace")
(setq *my-custom-home-dir* "")
(defun my/set-custom-home-dir()
    (if (eq system-type 'windows-nt)
	(setq *my-custom-home-dir* *my-custom-home-dir-windows*)
        (setq *my-custom-home-dir* *my-custom-home-dir-linux*)))
(my/set-custom-home-dir)
(setq *my-repos-dir* (concat *my-custom-home-dir* "/repos"))
(setq *my-notes-dir* (concat *my-repos-dir* "/local/notes"))
(setq *my-lists-dir* (concat *my-repos-dir* "/local/lists"))
(setq *my-bin-dir* (concat *my-repos-dir* "/local/bin"))
(setq *my-work-files-dir* (concat *my-custom-home-dir* "/docs"))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;
;; load local configuration
;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(load (expand-file-name "local.el" user-emacs-directory) t)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;
;; misc
;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(cua-mode t)                                                                    ;; enable copy-paste via "usual" commands
(setq inhibit-startup-message t)                                                ;; no startup message
(setq make-backup-files nil)                                                    ;; disable backup files
(setq auto-save-default nil)                                                    ;; disable auto save
(setq debug-on-error t)                                                         ;; debug messages on
(setq-default indent-tabs-mode nil)                                             ;; don't use tabs
(setq-default tab-always-indent 'complete)                                      ;; make tab key do indent first then completion.
(setq initial-frame-alist '((fullscreen . maximized)))                          ;; maximize screen on start
(setq column-number-mode t)                                                     ;; show column numbers
(display-battery-mode)                                                          ;; show battery percentage
(setq confirm-nonexistent-file-or-buffer nil)                                   ;; turn off confirmation of new buffer/file
(if (eq system-type 'windows-nt)
  (setq explicit-shell-file-name "C:/Program Files/Git/bin/bash.exe")
  (setq explicit-shell-file-name "/bin/bash"))                                  ;; set default shell
(menu-bar-mode -1)                                                              ;; disable toolbar at the top of buffers
(normal-erase-is-backspace-mode 1)                                              ;; fix backspace issue
(global-visual-line-mode t)                                                     ;; set word wrapping for all buffers w/ global-visual-line-mode
(scroll-bar-mode -1)
;;(windmove-default-keybindings)                                                  ;; use shift + arrow to move across panes
(tool-bar-mode -1)
(tab-bar-mode -1)
;; (setq tab-bar-tab-hints t)                                                      ;; Show the tab number before each name, so you can press M-1 ... M-9 style numbers (or C-x t t and the number) to jump quickly.
;; (setq tab-bar-show 1)                                                           ;; Hide the bar when there's only one tab.
;; (setq tab-bar-new-tab-choice "*scratch*")                                       ;; Give new tabs a name based on the current buffer instead of "Tab 2".
(display-time-mode 1)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;
;; packages
;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; org-mode
(add-hook 'org-mode-hook
          (lambda ()
            (org-indent-mode t)) t)
(setq org-adapt-indentation nil)
(org-babel-do-load-languages
 'org-babel-load-languages
 '((emacs-lisp .t)
   (shell . t)
   (python . t)
   (perl . t)))
(setq org-confirm-babel-evaluate nil)
(setq org-log-done 'time)
(setq org-agenda-custom-commands
      '(("w" "Weekly Accomplishments"
         tags
         "TODO=\"DONE\"&CLOSED>=\"<-7d>\"")))
(defun my/org-add-basic-header ()
  "Add a basic Org header to the current file if one does not already exist."
  (interactive)
  (when (and (derived-mode-p 'org-mode)
             (not (save-excursion
                    (goto-char (point-min))
                    (re-search-forward "^#\\+TITLE:" nil t))))
    (save-excursion
      (goto-char (point-min))
      (insert
       (format "#+TITLE: %s\n"
               (file-name-base (or (buffer-file-name)
                                   (buffer-name))))
       "#+FILETAGS:\n"
       "#+STARTUP: overview\n\n"))
    (message "Org header added.")))

(setq org-todo-keywords
      '((sequence "TODO(t)" "IN-PROGRESS(i)" "WAITING-FOR(w)" "|" "DONE(d)" "CANCELED(c)")))

;; dired
(setq dired-listing-switches "-la --group-directories-first")

;; edif
(setq ediff-window-setup-function 'ediff-setup-windows-plain)
(setq ediff-split-window-function 'split-window-horizontally)

;; electric-pair-mode
(electric-pair-mode t)

;; hi-lock-mode
(global-hi-lock-mode 1)

;; ido-mode
(ido-mode t)
(setq ido-use-virtual-buffers t)
(setq ido-enable-flex-matching t)
(setq ido-everywhere t)
(setq ido-create-new-buffer 'always)
;; Display ido results vertically, rather than horizontally
(setq ido-decorations (quote ("\n-> " "" "\n   " "\n   ..." "[" "]" " [No match]" " [Matched]" " [Not readable]" " [Too big]" " [Confirm]")))
(defun ido-disable-line-truncation () (set (make-local-variable 'truncate-lines) nil))
(add-hook 'ido-minibuffer-setup-hook 'ido-disable-line-truncation)
(defun ido-define-keys () ;; C-n/p is more intuitive in vertical layout
  (define-key ido-completion-map (kbd "C-n") 'ido-next-match)
  (define-key ido-completion-map (kbd "C-p") 'ido-prev-match))
(add-hook 'ido-setup-hook 'ido-define-keys)

;; show-paren-mode
(show-paren-mode 1)                         ;; highlight matching parens
(setq show-paren-style 'parenthesis)

;; vc-mode
(setq vc-follow-symlinks t)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;
;; functions
;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defun /gh ()
  (interactive)
  (dired (concat *my-repos-dir* "/github/neffercarrillo")))

(defun /l ()
  (interactive)
  (dired *my-lists-dir*))

(defun /n ()
  (interactive)
  (dired *my-notes-dir*))

(defun /dev ()
  (interactive)
  (my/goto-bin))

(defun create-md-file-with-timestamp ()
  "Create a new md file with the current date and time in the filename, in ISO format without spaces or colons, and switch to the new buffer."
  (interactive)
  (let* ((current-time (format-time-string "%Y-%m-%dT%H-%M-%S"))
         (filename (concat current-time ".md"))
         (filepath (concat *my-notes-dir* "/" filename)))
    (find-file filepath) ;; Open or create the new file and switch to it
    (insert "# "))) ;; Insert the title and stay in the new bufferx

(defun nn ()
  (interactive)
  (create-md-file-with-timestamp))

(defun cb()
  (interactive)
  (insert "#+name: \n#+begin_src\n\n\n#+end_src"))

(defun ee()
  (interactive)
  (find-file "~/.emacs"))

(defun eb()
  (interactive)
  (find-file "~/.bashrc"))
  
(defun my/reload-dot-emacs()
  (interactive)
  (load-file "~/.emacs"))

(defun my/templates/date/today-short()
  "Insert string for today's date formatted in ISO standard format."
  (interactive)                 
  (insert (format-time-string "%Y-%m-%d")))

(defun my/templates/date/today-long()
  "Insert string for today's date including day of the week."
  (interactive)                 
  (insert (format-time-string "%A, %B %d, %Y")))

;;(defun my/goto-dir(dir)
;; (dired dir))

(defun my/goto-repos()
  (interactive)
  (dired *my-repos-dir*))

(defun my/goto-home()
  (interactive)
  (dired (my/get-user-root-dir)))

(defun my/goto-bin()
  (interactive)
  (dired *my-bin-dir*))

(defun new-note()
  (find-file (concat *my-notes-dir* "/" (format-time-string "%Y-%m-%d_%H-%M-%S") ".org")))

(defun new-info()
  (interactive)
  (new-note)
  (insert "* {{TITLE HERE}} :info:"))

(defun new-howto()
  (interactive)
  (new-note)
  (insert "* {{TITLE HERE}} :howto: \n** Steps\n\n** References\n\n** Notes\n\n"))

(defun my/get-markdown-h1-slug ()
  "Extracts a slug from the first line of the buffer if it's a Markdown H1.
Returns nil if the line is empty, just a '#', or not an H1."
  (save-excursion
    (goto-char (point-min))
    (let ((first-line (string-trim (buffer-substring-no-properties (line-beginning-position) (line-end-position)))))
      (if (string-match "^#\\s-+\\(.+\\)$" first-line)
          (let ((title (match-string 1 first-line)))
            ;; Downcase, replace spaces/underscores with hyphens, and remove non-alphanumeric/non-hyphen chars
            (let* ((slug (downcase title))
                   (slug (replace-regexp-in-string "[ _]+" "-" slug))
                   (slug (replace-regexp-in-string "[^a-z0-9-]" "" slug)))
              (if (string-empty-p slug) nil slug)))
        nil))))

(defun my/save-as (&optional topic)
  "Rename the current buffer and file using a timestamp and a TOPIC slug.
The result is formatted as YYYYMMDDHHMM--topic.ext.
Attempts to grab the slug from the first line's Markdown H1 header. Fallbacks to prompting
the user if the line is empty, invalid, or just '#'."
  (interactive)
  (let* ((default-notes-dir "~/workspace/repos/local/notes/")
         (current-path (buffer-file-name))
         (timestamp (format-time-string "%Y%m%d%H%M"))
         ;; 1. Try to get slug from H1 header
         (detected-slug (my/get-markdown-h1-slug))
         ;; 2. Fallback to user input if no valid slug was found
         (final-topic (or detected-slug 
                          (let ((input (read-string "Enter Note Topic: ")))
                            ;; Sanitize the manual input just in case
                            (let* ((clean (downcase input))
                                   (clean (replace-regexp-in-string "[ _:]+" "-" clean)))
                              (replace-regexp-in-string "[^a-z0-9-]" "" clean)))))
         (extension (if current-path (file-name-extension current-path) "md"))
         (new-name (format "%s--%s.%s" timestamp final-topic extension))
         (new-path (expand-file-name new-name 
                                     (if current-path 
                                         (file-name-directory current-path) 
                                       default-notes-dir))))
    
    ;; Example logic to actually write/rename the file (retained from typical save-as behavior)
    (if current-path
        (progn
          (rename-file current-path new-path 1)
          (set-visited-file-name new-path)
          (set-buffer-modified-p nil)
          (message "File renamed to: %s" new-name))
      (progn
        (write-file new-path)
        (message "File saved to: %s" new-path)))))

(defun my/new-note ()
  "Create a new note with a timestamp name and basic template."
  (interactive)
  (let* ((timestamp (format-time-string "%Y%m%d%H%M"))
         (filename (concat timestamp ".md"))
         (full-path (expand-file-name filename *my-notes-dir*)))
    
    ;; Create directory if it doesn't exist
    (unless (file-exists-p *my-notes-dir*)
      (make-directory *my-notes-dir* t))
    
    ;; Open the file
    (find-file full-path)
    
    (when (= (buffer-size) 0)
      (insert "# ") 
      (goto-char (point-max)))
    
    (message "Started new note: %s" filename)))

(defun my/templates/meeting-notes ()
  (interactive)
  (insert "# {{MEETING NAME}} \n\n")
  (insert "## Attendees \n\n\n")
  (insert "## Questions \n\n\n")
  (insert "## Notes \n\n\n")
  (insert "## My Action Items \n\n\n")
  (insert "## Team Action Items \n\n\n"))

(defun my/templates/daily-agenda ()
  (interactive)
  (insert "# Daily Agenda - YYYY-MM-DD \n\n")
  (insert "## Top 3 \n\n")
  (insert "- [] TODO \n")
  (insert "- [] TODO \n")
  (insert "- [] TODO \n\n")
  (insert "## Meetings \n\n")
  (insert "- [] Meeting Name \n"))

(defun my/ddg ()
  (interactive)
  (eww "https://duckduckgo.com"))

(defun my/create-docs-dir ()
  "Create a timestamped topic folder and insert its full path as an Org link.
In Org mode, use the current heading, excluding Org timestamps."
  (interactive)
  (require 'org)
  (unless (and (boundp '*my-work-files-dir*)
               (stringp *my-work-files-dir*)
               (file-directory-p *my-work-files-dir*))
    (user-error "Set *my-work-files-dir* to an existing directory in local.el"))
  (let* ((heading-topic
          (when (derived-mode-p 'org-mode)
            (save-excursion
              (condition-case nil
                  (progn
                    (org-back-to-heading t)
                    (org-get-heading t t t t))
                (error nil)))))
         (topic (if (and heading-topic (not (string-empty-p heading-topic)))
                    (string-trim
                     (replace-regexp-in-string
                      "[[:space:]]+" " "
                      (replace-regexp-in-string
                       org-ts-regexp-both "" heading-topic)))
                  (read-string "Topic: ")))
         (safe-topic (downcase topic))
         (safe-topic (replace-regexp-in-string
                      "[[:space:][:cntrl:]<>:\"/\\\\|?*]" "_" safe-topic))
         (safe-topic (string-trim safe-topic)))
    (when (string-empty-p safe-topic)
      (user-error "Topic must contain at least one filename-safe character"))
    (let* ((now (current-time))
           (year (format-time-string "%Y" now))
           (timestamp (format-time-string "%Y%m%d%H%M%S" now))
           (year-directory
            (expand-file-name year *my-work-files-dir*))
           (path
            (expand-file-name
             (format "%s--%s" timestamp safe-topic)
             year-directory)))
      (make-directory year-directory t)
      (unless (file-directory-p path)
        (make-directory path))
      (dolist (subfolder '("archive" "outputs" "reference"))
        (let ((subpath (expand-file-name subfolder path)))
          (unless (file-directory-p subpath)
            (make-directory subpath))))
      (insert (org-link-make-string
               (concat "file:" (expand-file-name path))
               (expand-file-name path)))
      (message "Created: %s" path))))

(defun my/compile-by-language ()
  "Compile the current file using a command chosen from its major mode."
  (interactive)
  (let* ((file (buffer-file-name))
         (base (and file (shell-quote-argument (file-name-nondirectory file))))
         (exe  (and file (shell-quote-argument (file-name-sans-extension
                                                (file-name-nondirectory file)))))
         (cmd
          (pcase major-mode
            ((or 'python-mode 'python-ts-mode) (format "python3 %s" base))
            ((or 'c-mode 'c-ts-mode)           (format "gcc -Wall -g -o %s %s" exe base))
            ((or 'c++-mode 'c++-ts-mode)       (format "g++ -Wall -g -o %s %s" exe base))
            ((or 'sh-mode 'bash-ts-mode)       (format "bash %s" base))
            ('go-mode                          "go run .")
            ('rust-mode                        "cargo run")
            ('java-mode                        (format "javac %s" base))
            (_ nil))))
    (if cmd
        (compile cmd)
      ;; No known mapping: fall back to the normal prompt.
      (call-interactively #'compile))))

(global-set-key (kbd "<f5>") #'my/compile-by-language)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;
;; keybindings
;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;(define-key key-translation-map (kbd "ESC") (kbd "C-g"))                        ;; use escape instead of C-g
(global-set-key (kbd "C-S-l") 'my/today-long)
(global-set-key (kbd "C-S-k") 'my/today-short)
(global-set-key (kbd "C-c t") 'my/get-todo-file)
(global-set-key (kbd "C-S-i") 'new-info)                                        ;; create a new info note
(global-set-key (kbd "C-S-h") 'new-howto)                                       ;; create a new howto note
(global-set-key (kbd "C-c n") 'my/new-note)
(global-set-key (kbd "C-c s") 'my/save-as)
(global-set-key (kbd "C-c m") 'my/templates/meeting-notes)
(global-set-key (kbd "C-c d") 'my/templates/daily-agenda)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;
;; open start.org
;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(find-file (concat *my-notes-dir* "/start.org"))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;
;; custom set variables - added by Custom.
;; Do not edit by hand bellow this section.
;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("a1289424bbc0e9f9877aa2c9a03c7dfd2835ea51d8781a0bf9e2415101f70a7e"
     default))
 '(org-agenda-files
   '("~/workspace/repos/local/notes/journal.org.gpg"
     "/home/ncd/workspace/repos/local/notes/reference.org"
     "/home/ncd/workspace/repos/local/notes/org-mode.org"))
 '(package-selected-packages '(dockerfile-mode markdown-mode yaml-mode)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
