(define (f n acc)
  (if (< n 1)
      acc
      (f (sub1 n)
        (+ (+ acc (- n 2))
           (- n 2)))))

(f 30000 0)