(defvar thrasher-projects)
(defvar thrasher-current-project)

(defun thrasher-default ()
  (interactive)
  (thrasher-thrash (car thrasher-projects)))

(defun thrasher-get-next ()
  (let ((project-pos (cl-position thrasher-current-project thrasher-projects)))
    (if (eq (1+ project-pos) (length thrasher-projects))
	(car thrasher-projects)
      (nth (1+ project-pos) thrasher-projects))))

(defun thrasher-next-ivy ()
  (interactive)
  (ivy-exit-with-action #'thrasher-cycle-project))

(defun thrasher-cycle-project (&optional p)
  (interactive)
  (setq thrasher-current-project (thrasher-get-next))
  (thrasher-thrash thrasher-current-project))

(defun thrasher-match-project ()
  (catch 'path
    (dolist (element thrasher-projects)
      (when (string-prefix-p (expand-file-name (car element)) (buffer-file-name))
	(throw 'path element)))))

(defun thrasher-set-project (project-match)
  (if (and (buffer-file-name) project-match)
      project-match
    (car thrasher-projects)))

(defun thrasher-thrash (project)
  (let* ((path (car project))
	 (ext (nth 1 project))
	 (ignored (nth 2 project))
	 (files (directory-files-recursively path
					     ext
					     nil
					     #'(lambda (x) (or (not (file-directory-p x))
							  (not (member (file-name-nondirectory x) ignored)))))))

    (ivy-read
     (format "%s: " (file-name-nondirectory (directory-file-name path)))
     (mapcar (lambda (x) (cons (string-remove-prefix path x) x)) files)
     :require-match t
     :action (lambda (x) (find-file (cdr x))))))

(defun thrasher-go ()
  (interactive)
  (setq thrasher-current-project (thrasher-set-project (thrasher-match-project)))
  (thrasher-thrash thrasher-current-project))

(provide 'thrasher)
