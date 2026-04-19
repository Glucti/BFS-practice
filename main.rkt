#lang racket

(define init-state '(left left left left))
(define goal-state '(right right right right))
; (farmer goat wolf cabbage)

(define farmer 0)
(define goat 1)
(define wolf 2)
(define cabbage 3)

(define (side-of state thing)
  (list-ref state thing))

(define (same-side? state a b)
  (eq? (side-of state a) (side-of state b)))

(define (unsafe? state)
  (or (and (same-side? state goat wolf)    (not (same-side? state farmer goat)))
      (and (same-side? state goat cabbage) (not (same-side? state farmer goat)))))

(define (cross side)
  (cond 
    [(eq? side 'left) 'right]
    [else 'left]))


(define (move state entity)
  (list
    (cross (side-of state farmer))   ; farmer always flips
    (if (= entity goat)    (cross (side-of state goat))    (side-of state goat))
    (if (= entity wolf)    (cross (side-of state wolf))    (side-of state wolf))
    (if (= entity cabbage) (cross (side-of state cabbage)) (side-of state cabbage))))

(define (valid-move? state entity)
  (or (= entity farmer)
      (same-side? state farmer entity)))

(define (apply-move state entity)
  (let ([new-state (move state entity)])
    (if (and (valid-move? state entity)
	     (not (unsafe? new-state)))
	new-state
	#f)))

(define all-moves (list farmer goat wolf cabbage))

(define (next-paths path current visited)
  (filter (lambda (p) p)
	  (map (lambda (entity)
		 (let ([new-state (apply-move current entity)])
		   (if (and new-state (not (member new-state visited)))
		       (append path (list new-state))
		       #f)))
	       all-moves)))

(define (bfs queue visited)
  (let* ([path (first queue)]
	 [current (last path)])
    (cond
      [(equal? current goal-state) path]
      [else 
	(bfs (append (rest queue) (next-paths path current visited))
	     (cons current visited))])))

(define (solve)
  (bfs (list (list init-state)) '()))

(solve)



