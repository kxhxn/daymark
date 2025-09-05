(defsystem "daymark"
  :version "0.0.1"
  :author ""
  :license ""
  :depends-on ()
  :components ((:module "src"
                :components
                ((:file "main"))))
  :description ""
  :in-order-to ((test-op (test-op "daymark/tests"))))

(defsystem "daymark/tests"
  :author ""
  :license ""
  :depends-on ("daymark"
               "rove")
  :components ((:module "tests"
                :components
                ((:file "main"))))
  :description "Test system for daymark"
  :perform (test-op (op c) (symbol-call :rove :run c)))
