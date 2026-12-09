;; A try region that ended must not catch a later throw, also when another try
;; region was nested in it. Both regions fall out of their ends, so both have
;; retired their handlers. The throw that follows passes the native frames of
;; both on its way out. Returns 1 only if the outer region wrongly caught it;
;; correct is an escape.
(module
  (tag $e)
  (func (export "to_test") (result i32)
    (block $caught
      (try_table (catch $e $caught)
        (try_table (catch $e $caught)
          (nop)))
      (throw $e))
    (i32.const 1)))
