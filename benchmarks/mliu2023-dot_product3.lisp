(define (mult x y)
  (if 
    (0 < x)
    (if
      (0 < y)
      (pos_mult x y)
      (- 0 (mult x (0 - y))))
    (- 0 (mult (- 0 x) y))))
(define (pos_mult x y)
  (if 
    (zero? x)
    0
    (pos_mult (- x 1) y)))

(print (+ (mult 2 3) (+ (mult -4 -5) (mult (read-num) 2))))