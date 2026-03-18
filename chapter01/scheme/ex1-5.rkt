#lang sicp 

(define (p) (p))
(define (test x y)
  (if (= x 0) 0 y))

(test 0 (p))

;; normal-oder evaluation:
;; (if (= 0 0) 0 (p))
;; this will return 0 since it will never get to evaluate (p) when x = 0


;; applicative-order evaluation:
;; 
;; this will try to evaluate (p) first and over and over again since the
;; procedure is defined by itself and will never go further than that
;; 
