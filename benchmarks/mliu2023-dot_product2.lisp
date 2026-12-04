(define (zip l1 l2)
  (if 
    (= l1 ()) 
    () 
    (if 
      (= l2 ()) 
      () 
      (pair 
        (pair (left l1) (left l2)) 
        (zip (right l1) (right l2))))))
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

(define (dot_helper z)
  (if 
    (= z ())
    0
    (let ((p (left z)))
      (+ (mult (left p) (right p)) (dot_helper (right z))))))

(define (dot l1 l2) (dot_helper (zip l1 l2)))

(let (
  (a (pair (read-num) (pair (read-num) (pair 2 ())))) 
  (b (pair (read-num) (pair (read-num) (pair 2 ()))))
  )
  (print (dot a b)))