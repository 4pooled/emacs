(defun krab-should-continue (first-count second-count)
  (if (or (> first-count 0) (> second-count 0))
      (> first-count second-count)
    t))

(defun krab-forward ()
  (interactive)
  (let ((open-count 0)
	(closed-count 0)
	(end-pos 0))

    (save-excursion
      (while (and (not (eobp))
		  (krab-should-continue open-count closed-count))

	(unless (thing-at-point 'string)
	  (cond ((string= (string (following-char)) "(")
		 (setq open-count (+ open-count 1)))

		((string= (string (following-char)) ")")
		 (setq closed-count (+ closed-count 1)))))

	(forward-char 1)
	(setq end-pos (point))))

    (when (> closed-count 0)
      (when (or (> open-count 0) (> closed-count 0))
	(goto-char end-pos)))))

(defun krab-backward ()
  (interactive)
  (let ((open-count 0)
	(closed-count 0)
	(end-pos 0))

    (while (and (> (point) 0)
		(krab-should-continue closed-count open-count))

      (unless (thing-at-point 'string)
	(cond ((string= (string (preceding-char)) "(")
	       (setq open-count (+ open-count 1)))

	      ((string= (string (preceding-char)) ")")
	       (setq closed-count (+ closed-count 1)))))

      (backward-char 1)
      (setq end-pos (point)))

    (when (or (> open-count 0) (> closed-count 0))
      (goto-char end-pos))))
