
{} (:schema-version |1)
  :modules $ {}
    |Respo/reel.calcit $ {} (:commit |cec1a5a9b25c05ab76a67d297de5a81acd9cf7f7)
      :ref-kind :tag
      :reference |0.11.32
      :repository |Respo/reel.calcit
      :dependencies $ {} (|Respo/respo.calcit |0.20.24)
        |calcit-lang/js-ffi |0.2.54
    |Respo/respo-router.calcit $ {} (:commit |3083e13697abbaa383ffd971efc714a6cd346215)
      :ref-kind :tag
      :reference |0.12.38
      :repository |Respo/respo-router.calcit
      :dependencies $ {} $ |Respo/respo.calcit |0.20.21
    |Respo/respo-ui.calcit $ {} (:commit |2f0314292fc958010528d20b6c03e33a6d953746)
      :ref-kind :tag
      :reference |0.16.24
      :repository |Respo/respo-ui.calcit
      :dependencies $ {} (|Respo/respo-router.calcit |0.12.38)
        |Respo/respo.calcit |0.20.21
        |calcit-lang/js-ffi |0.2.52
    |Respo/respo.calcit $ {} (:commit |7a4ba2a815fae739e18231e95d570211ca31343f)
      :ref-kind :tag
      :reference |0.20.24
      :repository |Respo/respo.calcit
      :dependencies $ {} $ |calcit-lang/js-ffi |0.2.54
    |calcit-lang/bisection-key $ {} (:commit |7133d2f40db38b78f59b5fe5541d50dfc30fc783)
      :ref-kind :tag
      :reference |0.0.74
      :repository |calcit-lang/bisection-key
      :dependencies $ {}
    |calcit-lang/js-ffi $ {} (:commit |1923a2f853579ddaeb87caa48cbf71a2c8406b3f)
      :ref-kind :tag
      :reference |0.2.55
      :repository |calcit-lang/js-ffi
      :dependencies $ {}
