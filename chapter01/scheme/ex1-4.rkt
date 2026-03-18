#lang sicp 

;; if b is positive: + a b -> a + b 
;; if b is negative: - a -b -> a - (-b) -> a + b
(define (a-plus-abs-b a b )
  ((if (> b 0) + -) a b))

(a-plus-abs-b 3 3)
