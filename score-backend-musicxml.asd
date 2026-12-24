(defsystem "score-backend-musicxml"
  :version "0.1.2"
  :description "MusicXML 4.0 (.musicxml, .mxl) reader and writer for score-protocol"
  :author "Nikolai Matiushev"
  :license "MIT"
  :depends-on ((:version "score-protocol" "0.1.0") (:version "music-theory" "0.5.1")
               "fset" "xml-protocol" "xml-backend-native" "serdes-protocol"
               "compression-protocol" "compression-backend-chipz")
  :pathname "src"
  :serial t
  :components ((:file "package")
               (:file "tables")
               (:file "support")
               (:file "harmony")
               (:file "reader")
               (:file "voices")
               (:file "writer")
               (:file "mxl")
               (:file "serdes"))
  :in-order-to ((test-op (test-op "score-backend-musicxml/tests"))))

(defsystem "score-backend-musicxml/tests"
  :depends-on ("score-backend-musicxml" (:version "rove" "0.15.1")
               (:version "rove-fixtures" "0.1.2") "process-backend-uiop")
  :pathname "tests"
  :serial t
  :components ((:file "package")
               (:file "sc2-harmony-test")
               (:file "sc2-reader-test")
               (:file "sc2-ids-test")
               (:file "sc2-unsupported-test")
               (:file "sc2-writer-test")
               (:file "sc2-roundtrip-test")
               (:file "sc2-voices-test")
               (:file "sc2-mxl-test")
               (:file "sc2-serdes-test")
               (:file "sc2-xsd-test")
               (:file "sc21-regression-test"))
  :perform (test-op (o c)
             (unless (symbol-call :rove :run c)
               (error "tests failed for ~A" (component-name c)))))
