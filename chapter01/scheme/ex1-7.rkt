#lang debug racket

;; the good-enough? might be inadequate for number below the comparison value
;; since it the difference is too big relative to the value
;;
;; take 0.001 for example
;; the solution would be 0.03162...
;; but our program will output 
;; 0.04124542607499115 which is too big of a difference

(define (abs x)
  (if (> x 0) x (- x)))

(define (square x)
  (* x x))

(define (good-enough? guess x)
  (< (abs (- (square guess) x)) 0.001))

(define (average x y)
  (/ (+ x y) 2))

(define (improve guess x)
  (average guess (/ x guess)))

(define (sqrt-iter guess x)
  (if (good-enough? guess x)
      guess
      (sqrt-iter (improve guess x) x)))

(define (sqrt x)
  (sqrt-iter 1.0 x)) 

(sqrt 0.001)

;;  (good-enough? 1 0.001)
;;  (< (abs (- (square 1) 0.001)) 0.001)
;;  (< (abs (- 1 0.001) 0.001))
;;  (< (abs 0.999) 0.001)
;;  (< 0.999 0.001)
;;  #f

;; (improve 1 0.001)
;; (average 1 (/ 0.001 1))
;; (average 1 (0.001))
;; (/ (+ 1 0.001) 2)
;; (/ (+ 1.001) 2)
;; (0.5005)
;;
;; ...
;;
;;  (good-enough? 0.04124542607499115 0.001)
;;  (< (abs (- (square 0.04124542607499115) 0.001)) 0.001)
;;  (< (abs (- 0.0017011851721075596 0.001) 0.001))
;;  (< (abs 0.0007011851721075596) 0.001)
;;  (< 0.0007011851721075596 0.001)
;;  #t
;; 
;;
;; Since bigger numbers lose precision the 0.001 comparison
;; the number wont be able to compare against it anymore
