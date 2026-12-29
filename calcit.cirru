
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:init-fn 'app.main/main!) (:reload-fn 'app.main/reload!) (:target :browser)
      :modules $ []
      :type-slots $ {} $ :dispatch-op 'app.schema/Op
  :files $ {}
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'comp-container $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-container (reel on-control)
            let
                store $ :store reel
                states $ bind-states-value-op (:states store)
                  fn (cursor next-state)
                    schema/Op :states cursor $ match next-state
                      (String s) s
                      _ |
              div
                {}
                  :class-name $ str-spaced css/global css/fullscreen
                  :style $ .merge $ {} (:background-position "|left top") (:overflow :auto) (:padding "|160px 200px")
                comp-todolist (:tasks store) (:pointer store) (:dragging-id store) (:dropping-id store)
                div
                  {} $ :style $ {} (:position :fixed) (:bottom 0) (:left 16)
                  a $ {} (:inner-text |Ease)
                    :class-name $ str-spaced css/link css/font-fancy
                    :on-click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn schema/Op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      d! $ schema/Op :task/relax
                      , &unit
                  space-x 8
                  a $ {} (:inner-text |Review)
                    :class-name $ str-spaced css/link css/font-fancy
                    :on-click $ fn (e d!) (open-reviewer! store)
                comp-transparent
                if config/dev?
                  Some $ comp-inspect |Store store $ {}
                  , None
                if config/dev?
                  Some $ comp-typed-reel states reel ({}) on-control
                  , None
          :schema $ quote $ Fn (reel.typed/State schema/Op schema/Store)
            Fn reel.typed/Control (-> Unit) (:features :io :state)
            -> respo.schema/Component
            :features :io :js-ffi :state
        'comp-transparent $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-transparent ()
            span $ {} (:class-name |transparent)
              :style $ {} (:width 1) (:height 1) (:background-color |red) (:display :inline-block)
          :schema $ quote $ Fn (-> respo.schema/Component)
        'open-reviewer! $ %{} 'CodeEntry
          :code $ quote $ defn open-reviewer! (store)
            let
                url $ if config/dev? |http://localhost:3000 $ str
                  :origin $ browser/location-snapshot
                  , |/Memkits/pudica-schedule-viewer/
              browser/storage-set! |pudica-schedule-viewer $ format-cirru-edn store
              browser/window-open url
              , &unit
          :schema $ quote $ Fn schema/Store (-> Unit) (:features :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.container $ :require
          respo-ui.core :refer $ hsl
          respo-ui.core :as ui
          respo-ui.css :as css
          respo.core :refer $ defcomp action-> <> div span button a
          respo.comp.space :refer $ space-x
          js-ffi.browser :as browser
          app.comp.todolist :refer $ comp-todolist
          respo.comp.inspect :refer $ comp-inspect
          app.style :as style
          app.config :as config
          reel.comp.reel :refer $ comp-typed-reel
          app.schema :as schema
          respo.hooks :refer $ bind-states-value-op
    'app.comp.task $ %{} 'FileEntry
      :defs $ {}
        'AnimatedElementHost $ %{} 'CodeEntry
          :code $ quote $ deftrait AnimatedElementHost
            .animate $ Fn app.comp.task/AnimatedElementHost JsObject JsObject $ -> app.comp.task/AnimationHost
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'AnimationHost $ %{} 'CodeEntry
          :code $ quote $ deftrait AnimationHost
            :onfinish $ Fn JsObject $ -> Unit
            :oncancel $ Fn JsObject $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :oncancel :onfinish
          :schema $ quote Trait
        'DataTransferHost $ %{} 'CodeEntry
          :code $ quote $ deftrait DataTransferHost
            .set-data! $ Fn app.comp.task/DataTransferHost String String $ -> Unit
            .set-drag-image! $ Fn app.comp.task/DataTransferHost js-ffi.browser/DomElementHost Number Number $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} (:set-data! |setData) (:set-drag-image! |setDragImage)
          :schema $ quote Trait
        'DragEventHost $ %{} 'CodeEntry
          :code $ quote $ deftrait DragEventHost
            :data-transfer $ JsNullish JsObject
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'InteractionEventHost $ %{} 'CodeEntry
          :code $ quote $ deftrait InteractionEventHost
            .prevent-default! $ Fn app.comp.task/InteractionEventHost $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :prevent-default! |preventDefault
          :schema $ quote Trait
        'KeyInfo $ %{} 'CodeEntry
          :code $ quote $ defstruct KeyInfo (:shift? Bool) (:ctrl? Bool) (:meta? Bool)
          :schema $ quote StructDef
        'KeyboardModifiersHost $ %{} 'CodeEntry
          :code $ quote $ deftrait KeyboardModifiersHost (:shift-key? 'Bool) (:ctrl-key? 'Bool) (:meta-key? 'Bool)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} (:ctrl-key? |ctrlKey) (:meta-key? |metaKey) (:shift-key? |shiftKey)
          :schema $ quote Trait
        'StyleHost $ %{} 'CodeEntry
          :code $ quote $ deftrait StyleHost (:opacity 'String)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'animate-enter! $ %{} 'CodeEntry
          :doc "|Fade from transparent to the current underlying task opacity. Omit the final opacity and fill so completion or drag styles remain authoritative after animation."
          :code $ quote $ defn animate-enter! (element)
            let
                host $ js-cast element 'app.comp.task/AnimatedElementHost
              .animate host
                calcit.js/js-array
                  js-object (:opacity 0) (:transform "|translateX(8px)")
                  js-object $ :transform "|translateX(0px)"
                js-object (:duration 300) (:easing |ease)
            , &unit
          :schema $ quote $ Fn respo.dom/DomElement (-> Unit) (:features :js-ffi)
        'animate-exit! $ %{} 'CodeEntry
          :doc "|Animate an inert clone in a body-level overlay, outside Respo keyed children. Preserve the visible position and opacity; remove the overlay on finish or cancellation."
          :code $ quote $ defn animate-exit! (element)
            let
                source $ browser/element-host element
                rect $ browser/element-bounding-rect source
                computed $ js-cast (js/getComputedStyle source) 'app.comp.task/StyleHost
                layer $ browser/create-element |div
                ghost $ browser/element-clone source true
              browser/element-set-attribute! layer |data-task-exit |
              browser/element-set-attribute! layer |aria-hidden |true
              browser/element-set-attribute! layer |inert |
              set-animation-styles! layer $ {} (|position |fixed) (|pointerEvents |none) (|zIndex |1000)
                |left $ str (:x rect) |px
                |top $ str (:y rect) |px
                |width $ str (:width rect) |px
                |height $ str (:height rect) |px
              strip-ghost-identifiers! ghost
              set-animation-styles! ghost $ {} (|position |absolute) (|left |0px) (|top |0px) (|right |auto) (|bottom |auto) (|boxSizing |border-box) (|margin |0px) (|transform |none) (|transition |none) (|pointerEvents |none)
                |width $ str (:width rect) |px
                |height $ str (:height rect) |px
                |opacity $ .-opacity computed
              browser/append-child! layer ghost
              browser/document-append-body! layer
              let
                  host $ js-cast layer 'app.comp.task/AnimatedElementHost
                  animation $ .animate host
                    calcit.js/js-array
                      js-object (:opacity 1) (:transform "|translateX(0px)")
                      js-object (:opacity 0) (:transform "|translateX(8px)")
                    js-object (:duration 300) (:easing |ease) (:fill |forwards)
                  cleanup $ fn (_event)
                    fn-type $ Fn JsObject $ -> Unit
                    browser/element-remove! layer
                bind-animation-cleanup! animation cleanup
            , &unit
          :schema $ quote $ Fn respo.dom/DomElement (-> Unit) (:features :js-ffi)
        'begin-drag! $ %{} 'CodeEntry
          :code $ quote $ defn begin-drag! (e task-id)
            let
                event $ js-cast (:original-event e) 'app.comp.task/DragEventHost
                raw-transfer $ .-data-transfer event
              when (js-present? raw-transfer)
                let
                    data-transfer $ js-cast raw-transfer 'app.comp.task/DataTransferHost
                  data-transfer .set-data! |text task-id
                  set-transparent-drag-image! data-transfer
              , &unit
          :schema $ quote $ Fn respo.schema/RespoEvent String (-> Unit) (:features :js-ffi)
        'bind-animation-cleanup! $ %{} 'CodeEntry
          :code $ quote $ defn bind-animation-cleanup! (animation cleanup)
            calcit.js/set! (.-onfinish animation) cleanup
            calcit.js/set! (.-oncancel animation) cleanup
            , &unit
          :schema $ quote $ Fn AnimationHost
            Fn JsObject $ -> Unit
            -> Unit
            :features :js-ffi
        'comp-task $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-task (task idx focused? dragging-id dropping-id)
            []
              effect-in $ :done? task
              div
                {}
                  :class-name $ str-spaced css/row css-task
                  :style $ .merge
                    assert-type
                      {} $ :top $ str (* idx 49) |px
                      Map Tag respo.schema/CssValue
                    assert-type
                      if (:done? task)
                        {} $ :opacity 0.5
                        {}
                      Map Tag respo.schema/CssValue
                    assert-type
                      if
                        = dropping-id $ :id task
                        {} (:opacity 0.8) (:transform "|translate(2px,4px)") (:z-index 900)
                          :outline $ str "|2px solid " $ hsl 0 0 86
                        {}
                      Map Tag respo.schema/CssValue
                    assert-type
                      if
                        = dragging-id $ :id task
                        {} (:z-index 999) (:opacity 0.5) (:transform "|translate(-2px,-4px)")
                        {}
                      Map Tag respo.schema/CssValue
                  :draggable true
                  :on $ {}
                    :dragstart $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn schema/Op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      begin-drag! e $ :id task
                      d! $ schema/Op :mark/dragging $ :id task
                      , &unit
                    :dragend $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn schema/Op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      d! $ schema/Op :mark/dragging |
                      d! $ schema/Op :mark/dropping |
                      , &unit
                    :dragenter $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn schema/Op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      d! $ schema/Op :mark/dropping $ :id task
                      , &unit
                    :dragover $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn schema/Op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      prevent-default! e
                      , &unit
                    :drop $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn schema/Op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      if
                        not= dragging-id $ :id task
                        d! $ schema/Op :task/move dragging-id $ :id task
                      , &unit
                div $ {} (:class-name css-done)
                  :style $ if (:done? task)
                    {} $ :transform "|scale(0.7)"
                    {}
                  :on-click $ fn (e d!)
                    fn-type $ Fn respo.schema/RespoEvent
                      Fn schema/Op (-> Unit) (:features :io :state)
                      -> Unit
                      :features :io :state
                    d! $ schema/Op :task/toggle $ :id task
                    , &unit
                space-x 8
                input $ {}
                  :value $ :text task
                  :placeholder |task...
                  :id $ str |input- idx
                  :spellcheck false
                  :class-name $ str-spaced css/input css-text
                  :style $ let
                      text-width $ get-width (:text task) |Hind 16
                    {} $ :width $ + 16 text-width
                  :on-input $ fn (e d!)
                    fn-type $ Fn respo.schema/RespoEvent
                      Fn schema/Op (-> Unit) (:features :io :state)
                      -> Unit
                      :features :io :state
                    d! $ schema/Op :task/edit (:id task) (respo.core/event-value e)
                    , &unit
                  :on-keydown $ on-keydown (:id task) (:text task) idx
                  :on-click $ fn (e d!)
                    fn-type $ Fn respo.schema/RespoEvent
                      Fn schema/Op (-> Unit) (:features :io :state)
                      -> Unit
                      :features :io :state
                    d! $ schema/Op :pointer/touch idx
                    , &unit
                <> (:sort-id task)
                  .merge
                    assert-type
                      {} $ :color $ hsl 0 0 40 (Some 0.1)
                      Map Tag respo.schema/CssValue
                    assert-type
                      if demo?
                        {}
                          :color $ hsl 0 0 0 $ Some 0.4
                          :font-size 16
                          :font-family ui/font-code
                        {}
                      Map Tag respo.schema/CssValue
          :schema $ quote $ Fn schema/Task Number Bool String String (-> respo.schema/Component) (:features :state)
        'css-done $ %{} 'CodeEntry
          :code $ quote $ defstyle css-done
            {} $ |$0 $ {} (:width 20) (:height 20)
              :background-color $ hsl 240 90 88 $ Some 0.3
              :cursor :pointer
              :transition-duration |300ms
              :border-radius |50%
          :schema $ quote String
        'css-task $ %{} 'CodeEntry
          :code $ quote $ defstyle css-task
            {}
              |$0 $ {} (:position :absolute) (:padding "|0 16px") (:transition-duration |300ms) (:transition-property |top,transform,outline,opacity,box-shadow) (:align-items :center) (:transform-origin "|8% 50%")
                :background-color $ hsl 0 0 100
                :min-width 720
                :cursor :move
                :border-radius |2px
                :box-shadow $ str "|0 0 2px " $ hsl 0 0 80 (Some 0.1)
                :cursor :move
              |$0:hover $ {}
                :box-shadow $ str "|2px 2px 8px " $ hsl 0 0 40 (Some 0.2)
                :z-index 999
          :schema $ quote String
        'css-text $ %{} 'CodeEntry
          :code $ quote $ defstyle css-text
            {}
              |$0 $ {} (:width 600) (:background-color :transparent)
                :color $ hsl 0 0 20
                :font-size 16
                :font-family |Hind
                :font-weight 300
                :padding "|0 4px"
                :line-height |48px
                :height 48
                :min-width 48
                :border :none
              |$0:focus $ {} (:box-shadow :none) (:border :none)
          :schema $ quote String
        'effect-in $ %{} 'CodeEntry
          :code $ quote $ defeffect effect-in (done?) (action el at-place?)
            match action
              :mount $ animate-enter! el
              :unmount $ animate-exit! el
              _ &unit
          :schema $ quote $ Fn Bool (-> respo.schema/Effect) (:features :js-ffi)
        'event-host $ %{} 'CodeEntry
          :code $ quote $ defn event-host (e)
            js-cast (:original-event e) 'app.comp.task/InteractionEventHost
          :schema $ quote $ Fn respo.schema/RespoEvent (-> InteractionEventHost) (:features :js-ffi)
        'event-key-info $ %{} 'CodeEntry
          :code $ quote $ defn event-key-info (e)
            let
                event $ js-cast (:original-event e) 'app.comp.task/KeyboardModifiersHost
              KeyInfo :shift? (.-shift-key? event) :ctrl? (.-ctrl-key? event) :meta? $ .-meta-key? event
          :schema $ quote $ Fn respo.schema/RespoEvent (-> KeyInfo) (:features :js-ffi)
        'on-keydown $ %{} 'CodeEntry
          :code $ quote $ defn on-keydown (task-id text idx)
            fn (e dispatch!)
              fn-type $ Fn respo.schema/RespoEvent
                Fn schema/Op $ -> Unit
                -> Unit
              let
                  key-info $ event-key-info e
                  shift? $ :shift? key-info
                  ctrl? $ :ctrl? key-info
                  meta? $ :meta? key-info
                  code $ decode-map-as (:key-code e) 'Number
                cond
                    and shift? $ = 13 code
                    if
                      not $ blank? text
                      dispatch! $ schema/Op :task/add-before task-id
                  (and (blank? text) (and (or shift? meta?) (= 8 code)))
                    dispatch! $ schema/Op :task/delete task-id idx
                  (and (not shift?) (= 13 code))
                    if
                      not $ blank? text
                      dispatch! $ schema/Op :task/add-after task-id
                  (and meta? ctrl? (= 38 code))
                    do
                      dispatch! $ schema/Op :task/move-up task-id
                      prevent-default! e
                  (and (= 38 code))
                    do
                      dispatch! $ schema/Op :pointer/before
                      prevent-default! e
                  (and meta? ctrl? (= 40 code))
                    do
                      dispatch! $ schema/Op :task/move-down task-id
                      prevent-default! e
                  (and (= 40 code))
                    do
                      dispatch! $ schema/Op :pointer/after
                      prevent-default! e
                  (and shift? (= 9 code))
                    do (prevent-default! e)
                      dispatch! $ schema/Op :pointer/before
                  (and (not shift?) (= 9 code))
                    do (prevent-default! e)
                      dispatch! $ schema/Op :pointer/after
                  true &unit
              , &unit
          :schema $ quote $ Fn String String Number
            -> $ Fn respo.schema/RespoEvent
              Fn schema/Op $ -> Unit
              -> Unit
              :features :js-ffi
            :features :js-ffi
        'prevent-default! $ %{} 'CodeEntry
          :code $ quote $ defn prevent-default! (e)
            let
                event $ event-host e
              event .prevent-default!
              , &unit
          :schema $ quote $ Fn respo.schema/RespoEvent (-> Unit) (:features :js-ffi)
        'set-animation-styles! $ %{} 'CodeEntry
          :code $ quote $ defn set-animation-styles! (element styles)
            &doseq
              entry $ .to-list styles
              browser/element-set-style! element (&list:nth entry 0) (&list:nth entry 1)
            , &unit
          :schema $ quote $ Fn browser/DomElementHost (Map String String) (-> Unit) (:features :js-ffi)
        'set-transparent-drag-image! $ %{} 'CodeEntry
          :code $ quote $ defn set-transparent-drag-image! (data-transfer)
            match (browser/query-selector |.transparent)
              (:none) &unit
              (:some transparent) (data-transfer .set-drag-image! transparent 0 0)
          :schema $ quote $ Fn DataTransferHost (-> Unit) (:features :js-ffi)
        'strip-ghost-identifiers! $ %{} 'CodeEntry
          :code $ quote $ defn strip-ghost-identifiers! (element) (browser/element-remove-attribute! element |id) (browser/element-remove-attribute! element |data-comp)
            let
                children $ .-children element
                child-count $ .-child-element-count element
              &doseq
                idx $ range child-count
                match (browser/child-element-at children idx)
                  (:none) &unit
                  (:some child) (strip-ghost-identifiers! child)
            , &unit
          :schema $ quote $ Fn browser/DomElementHost (-> Unit) (:features :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.task $ :require
          respo-ui.core :refer $ hsl
          respo-ui.core :as ui
          respo-ui.css :as css
          respo.core :refer $ defcomp div span input <> defeffect
          respo.css :refer $ defstyle
          respo.comp.space :refer $ space-x
          js-ffi.browser :as browser
          app.util.dom :refer $ get-width
          app.config :refer $ demo?
          app.schema :as schema
    'app.comp.todolist $ %{} 'FileEntry
      :defs $ {}
        'comp-todolist $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-todolist (tasks pointer dragging-id dropping-id)
            div
              {} $ :style $ {} (:position :relative)
                :height $ * 40 $ .len tasks
              div
                {} $ :style $ {} (:position :relative)
                  :height $ str
                    + 8 $ * 40 $ .len tasks
                    , |px
                keyed-> ({})
                  -> tasks (distinct-values) (.to-list)
                    sort $ fn (a b)
                      &compare (:sort-id a) (:sort-id b)
                    map-indexed $ fn (idx task)
                      keyed-component (:id task)
                        comp-task task idx (= pointer idx) dragging-id dropping-id
                    sort $ fn (a b) (&compare a.:key b.:key)
                div $ {} (:class-name css-cursor)
                  :style $ {} $ :top
                    str
                      + 2 $ * 49 pointer
                      , |px
          :schema $ quote $ Fn (Map String app.schema/Task) Number String String (-> respo.schema/Component) (:features :state)
        'css-cursor $ %{} 'CodeEntry
          :code $ quote $ defstyle css-cursor
            {} $ |$0 $ {} (:left -20) (:width 8) (:height 40)
              :background-color $ hsl 30 90 80
              :position :absolute
              :transition |600ms
              :border-radius |4px
          :schema $ quote String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.todolist $ :require
          respo-ui.core :refer $ hsl
          respo-ui.core :as ui
          respo.core :refer $ defcomp div button keyed-> keyed-component
          respo.css :refer $ defstyle
          respo.comp.space :refer $ =<
          app.comp.task :refer $ comp-task
          clojure.string :as string
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'demo? $ %{} 'CodeEntry
          :code $ quote $ def demo?
            = |true $ .unwrap-or (get-env |demo) |false
          :schema $ quote Bool
        'dev? $ %{} 'CodeEntry
          :code $ quote $ def dev?
            = |dev $ .unwrap-or (get-env |mode) |release
          :schema $ quote Bool
        'site $ %{} 'CodeEntry
          :code $ quote $ def site
            {} (:title |Pudica) (:icon |https://cdn.tiye.me/logo/pudica.png) (:storage-key |pudica-schedule)
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.config
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*reel $ %{} 'CodeEntry
          :code $ quote $ defref *reel (reel/new-reel schema/store)
          :schema $ quote $ Ref (reel/State schema/Op schema/Store)
        '*storage-failed? $ %{} 'CodeEntry
          :code $ quote $ defref *storage-failed? false
          :schema $ quote $ Ref Bool
        'adjust-focus! $ %{} 'CodeEntry
          :code $ quote $ defn adjust-focus! ()
            browser/set-timeout!
              fn () $ adjust-focus-now!
              , 0
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi :state)
        'adjust-focus-now! $ %{} 'CodeEntry
          :code $ quote $ defn adjust-focus-now! ()
            let
                store $ :store @*reel
                pointer $ :pointer store
              match
                browser/query-selector $ str |#input- pointer
                (:none) &unit
                (:some input) (browser/element-focus! input)
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi :state)
        'dispatch! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch! (op)
            when config/dev? $ println |Dispatch: op
            reset! *reel $ reel/record-op updater @*reel op (generate-id!) (host/now-ms)
            render-app!
            adjust-focus!
            , &unit
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :js-ffi :state)
        'dispatch-control! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch-control! (control)
            reset! *reel $ reel/apply-control updater @*reel control
            , &unit
          :schema $ quote $ Fn reel/Control (-> Unit) (:features :io :state)
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! ()
            if config/dev? $ calcit.js/load-console-formatter!
            println "|Running mode:" $ if config/dev? |dev |release
            render-app!
            listen-devtools! |k dispatch-control!
            browser/set-before-unload! $ fn (e) (persist-on-unload! e)
            browser/set-interval! persist-storage! 60000
            browser/add-event-listener! |visibilitychange $ fn (e) (persist-when-hidden! e)
            match
              browser/storage-get $ .unwrap-or (get config/site :storage-key) |pudica-schedule
              (:none) &unit
              (:some raw) (restore-storage! raw)
            println "|App started."
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry
          :code $ quote $ def mount-target (query-mount-target)
          :schema $ quote $ JsNullish respo.dom/DomElement
        'parse-store $ %{} 'CodeEntry
          :code $ quote $ defn parse-store (raw) (storage/parse-store raw)
          :schema $ quote $ Fn String (-> schema/Store) (:features :js-ffi)
        'persist-on-unload! $ %{} 'CodeEntry
          :code $ quote $ defn persist-on-unload! (_event) (persist-storage!)
          :schema $ quote $ Fn browser/EventHost (-> Unit) (:features :state)
        'persist-storage! $ %{} 'CodeEntry
          :code $ quote $ defn persist-storage! ()
            when-not @*storage-failed? $ browser/storage-set!
              .unwrap-or (get config/site :storage-key) |pudica-schedule
              format-cirru-edn $ :store @*reel
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi :state)
        'persist-when-hidden! $ %{} 'CodeEntry
          :code $ quote $ defn persist-when-hidden! (_event)
            match (browser/visibility-state)
              (:visible) &unit
              _ $ persist-storage!
          :schema $ quote $ Fn browser/EventHost (-> Unit) (:features :js-ffi :state)
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (clear-cache!)
                reset! *reel $ reel/refresh updater @*reel schema/store
                render-app!
                adjust-focus!
                let
                    hud-str! $ js-cast hud! $ Fn String String (-> Unit) (:features :io :js-ffi)
                  hud-str! |ok~ |Ok
              let
                  hud-val! $ js-cast hud! $ Fn String JsObject (-> Unit) (:features :io :js-ffi)
                hud-val! |error build-errors
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry
          :code $ quote $ defn render-app! ()
            render-with! mount-target
              fn () $ comp-container @*reel dispatch-control!
              , dispatch!
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
        'restore-storage! $ %{} 'CodeEntry
          :code $ quote $ defn restore-storage! (raw)
            match (app.storage/try-parse-store raw)
              (:ok store)
                do
                  reset! *reel $ reel/record-op updater @*reel (schema/Op :hydrate-storage store) (generate-id!) (host/now-ms)
                  reset! *storage-failed? false
                  , &unit
              (:err message)
                do (reset! *storage-failed? true)
                  let
                      hud-str! $ js-cast hud! $ Fn String String (-> Unit) (:features :io :js-ffi)
                    hud-str! |error $ str "|存档加载失败，已暂停自动保存以保留原数据：" message
                  , &unit
          :schema $ quote $ Fn String (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.main $ :require
          respo.core :refer $ render-with! clear-cache! realize-ssr!
          respo.main :refer $ query-mount-target
          js-ffi.browser :as browser
          app.comp.container :refer $ comp-container
          app.updater :refer $ updater
          app.schema :as schema
          reel.util :refer $ listen-devtools!
          app.config :as config
          |./calcit.build-errors :default build-errors
          |bottom-tip :default hud!
          app.storage :as storage
          reel.typed :as reel
          js-ffi.shared :as host
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'Op $ %{} 'CodeEntry
          :code $ quote $ defenum Op
            :states (List respo.schema/CoordKey) String
            :task/add-before String
            :task/add-after String
            :task/edit String String
            :task/toggle String
            :task/relax
            :task/delete String Number
            :task/move String String
            :task/move-up String
            :task/move-down String
            :task/swap String String Number
            :pointer/touch Number
            :pointer/before
            :pointer/after
            :mark/dragging String
            :mark/dropping String
            :hydrate-storage app.schema/Store
          :schema $ quote EnumDef
        'Store $ %{} 'CodeEntry
          :code $ quote $ defstruct Store
            :tasks $ Map String app.schema/Task
            :pointer Number
            :dragging-id String
            :dropping-id String
            :states $ Map respo.schema/CoordKey respo.schema/StateValue
            :archives $ Map String app.schema/Task
          :schema $ quote StructDef
        'Task $ %{} 'CodeEntry
          :code $ quote $ defstruct Task (:id String) (:text String) (:done? Bool) (:sort-id String) (:created-time Number)
            :done-time $ Option Number
            :archived-time $ Option Number
          :schema $ quote StructDef
        'store $ %{} 'CodeEntry
          :code $ quote $ def store
            Store :tasks
              {} $ |root $ -> task (assoc :id |root) (assoc :sort-id mid-id)
              , :pointer 0 :dragging-id | :dropping-id | :states ({}) :archives $ {}
          :schema $ quote Store
        'task $ %{} 'CodeEntry
          :code $ quote $ def task
            Task :id | :text | :done? false :sort-id mid-id :created-time 0 :done-time None :archived-time None
          :schema $ quote Task
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.schema $ :require
          bisection-key.core :refer $ mid-id
    'app.storage $ %{} 'FileEntry
      :defs $ {}
        'Store $ %{} 'CodeEntry
          :code $ quote $ defstruct Store
            :tasks $ Map String schema/Task
            :pointer Number
            :dragging-id String
            :dropping-id String
            :states $ Map respo.schema/CoordKey EdnValue
            :archives $ Map String schema/Task
          :schema $ quote StructDef
        'decode-task-edn-res $ %{} 'CodeEntry
          :code $ quote $ defn decode-task-edn-res (raw)
            match raw
              (:map entries)
                let?
                    id $ match
                      get entries $ EdnValue :tag |id
                      (:some v)
                        match v
                          (:string s) (Result :ok s)
                          _ $ Result :err "|Expected string :id"
                      (:none) (Result :err "|Missing :id")
                    text $ match
                      get entries $ EdnValue :tag |text
                      (:some v)
                        match v
                          (:string s) (Result :ok s)
                          _ $ Result :err "|Expected string :text"
                      (:none) (Result :err "|Missing :text")
                    done? $ match
                      get entries $ EdnValue :tag |done?
                      (:some v)
                        match v
                          (:bool b) (Result :ok b)
                          _ $ Result :err "|Expected bool :done?"
                      (:none) (Result :err "|Missing :done?")
                    sort-id $ match
                      get entries $ EdnValue :tag |sort-id
                      (:some v)
                        match v
                          (:string s) (Result :ok s)
                          _ $ Result :err "|Expected string :sort-id"
                      (:none) (Result :err "|Missing :sort-id")
                    created-time $ match
                      get entries $ EdnValue :tag |created-time
                      (:none) (Result :ok 0)
                      (:some v)
                        match v
                          (:nil) (Result :ok 0)
                          (:number n) (Result :ok n)
                          _ $ Result :err "|Expected number or nil :created-time"
                    done-time $ match
                      get entries $ EdnValue :tag |done-time
                      (:none) (Result :ok None)
                      (:some v)
                        match v
                          (:nil) (Result :ok None)
                          (:number n)
                            Result :ok $ Some n
                          _ $ Result :err "|Expected number or nil :done-time"
                    archived-time $ match
                      get entries $ EdnValue :tag |archived-time
                      (:none) (Result :ok None)
                      (:some v)
                        match v
                          (:nil) (Result :ok None)
                          (:number n)
                            Result :ok $ Some n
                          _ $ Result :err "|Expected number or nil :archived-time"
                  Result :ok $ schema/Task :id id :text text :done? done? :sort-id sort-id :created-time created-time :done-time done-time :archived-time archived-time
              _ $ Result :err "|Expected EDN map for Task"
          :schema $ quote $ Fn EdnValue
            -> $ Result schema/Task String
        'decode-task-map-edn-res $ %{} 'CodeEntry
          :code $ quote $ defn decode-task-map-edn-res (raw)
            match raw
              (:map entries)
                let
                    init $ assert-type
                      Result :ok $ assert-type ({}) (Map String schema/Task)
                      Result (Map String schema/Task) String
                  foldl (to-pairs entries) init $ fn (acc pair)
                    match acc
                      (:err msg) (Result :err msg)
                      (:ok m)
                        match (nth pair 0)
                          (:string task-id)
                            match
                              decode-task-edn-res $ nth pair 1
                              (:ok task)
                                Result :ok $ .assoc m task-id task
                              (:err msg) (Result :err msg)
                          _ $ Result :err "|Expected string task key"
              _ $ Result :err "|Expected EDN map for tasks"
          :schema $ quote $ Fn EdnValue
            -> $ Result (Map String schema/Task) String
        'parse-store $ %{} 'CodeEntry
          :code $ quote $ defn parse-store (raw)
            match (try-parse-store raw)
              (:ok s) s
              (:err msg) (raise msg)
          :schema $ quote $ Fn String (-> schema/Store)
        'try-parse-store $ %{} 'CodeEntry
          :code $ quote $ defn try-parse-store (raw)
            match (try-parse-cirru-edn-as raw Store)
              (:ok ps)
                Result :ok $ schema/Store :tasks (:tasks ps) :pointer (:pointer ps) :dragging-id (:dragging-id ps) :dropping-id (:dropping-id ps) :states ({}) :archives $ :archives ps
              (:err _)
                match (edn:parse raw)
                  (:ok edn)
                    match edn
                      (:map entries)
                        let?
                            tasks $ match
                              get entries $ EdnValue :tag |tasks
                              (:some v) (decode-task-map-edn-res v)
                              (:none) (Result :err "|Missing :tasks")
                            archives $ match
                              get entries $ EdnValue :tag |archives
                              (:some v) (decode-task-map-edn-res v)
                              (:none) (Result :err "|Missing :archives")
                            pointer $ match
                              get entries $ EdnValue :tag |pointer
                              (:some v)
                                match v
                                  (:number n) (Result :ok n)
                                  _ $ Result :err "|Expected number :pointer"
                              (:none) (Result :err "|Missing :pointer")
                            dragging-id $ match
                              get entries $ EdnValue :tag |dragging-id
                              (:some v)
                                match v
                                  (:string s) (Result :ok s)
                                  _ $ Result :err "|Expected string :dragging-id"
                              (:none) (Result :err "|Missing :dragging-id")
                            dropping-id $ match
                              get entries $ EdnValue :tag |dropping-id
                              (:some v)
                                match v
                                  (:string s) (Result :ok s)
                                  _ $ Result :err "|Expected string :dropping-id"
                              (:none) (Result :err "|Missing :dropping-id")
                          Result :ok $ schema/Store :tasks tasks :pointer pointer :dragging-id dragging-id :dropping-id dropping-id :states ({}) :archives archives
                      _ $ Result :err "|Expected EDN map for Store"
                  (:err msg) (Result :err msg)
          :schema $ quote $ Fn String
            -> $ Result schema/Store String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.storage $ :require (app.schema :as schema)
    'app.updater $ %{} 'FileEntry
      :defs $ {}
        'add-after $ %{} 'CodeEntry
          :code $ quote $ defn add-after (store task-id op-id op-time)
            let
                tasks $ :tasks store
              match (get tasks task-id)
                (:none) store
                (:some base-task)
                  let
                      base-sort-id $ :sort-id base-task
                      all-sort-ids $ -> tasks (distinct-values) (.to-list)
                        map $ fn (task)
                          :sort-id $ assert-type task schema/Task
                        sort &compare
                      sort-id-after $ .unwrap-or
                        first $ filter all-sort-ids $ fn (x)
                          > (&compare x base-sort-id) 0
                        , max-id
                      new-sort-id $ bisect base-sort-id sort-id-after
                      new-task $ -> schema/task (assoc :id op-id) (assoc :sort-id new-sort-id) (assoc :created-time op-time)
                      next-tasks $ assoc tasks op-id new-task
                    -> store (assoc :tasks next-tasks)
                      assoc :pointer $ inc $ :pointer store
          :schema $ quote $ Fn schema/Store String String Number (-> schema/Store)
        'add-before $ %{} 'CodeEntry
          :code $ quote $ defn add-before (store task-id op-id op-time)
            let
                tasks $ :tasks store
              match (get tasks task-id)
                (:none) store
                (:some base-task)
                  let
                      base-sort-id $ :sort-id base-task
                      all-sort-ids $ -> tasks (distinct-values) (.to-list)
                        map $ fn (task)
                          :sort-id $ assert-type task schema/Task
                        sort &compare
                      sort-id-before $ .unwrap-or
                        last $ filter all-sort-ids $ fn (x)
                          < (&compare x base-sort-id) 0
                        , min-id
                      new-sort-id $ bisect sort-id-before base-sort-id
                      new-task $ -> schema/task (assoc :id op-id) (assoc :sort-id new-sort-id) (assoc :created-time op-time)
                      next-tasks $ assoc tasks op-id new-task
                    assoc store :tasks next-tasks
          :schema $ quote $ Fn schema/Store String String Number (-> schema/Store)
        'delete-task $ %{} 'CodeEntry
          :code $ quote $ defn delete-task (store task-id idx)
            if
              = 1 $ .len $ :tasks store
              , store $ let
                  next-pointer $ if (= 0 idx) 0 $ dec (:pointer store)
                  next-tasks $ dissoc (:tasks store) task-id
                -> store (assoc :tasks next-tasks) (assoc :pointer next-pointer)
          :schema $ quote $ Fn schema/Store String Number (-> schema/Store)
        'move-task $ %{} 'CodeEntry
          :code $ quote $ defn move-task (store from-id to-id)
            let
                tasks $ :tasks store
              match (get tasks from-id)
                (:none) store
                (:some from-task)
                  match (get tasks to-id)
                    (:none) store
                    (:some to-task)
                      let
                          from-sort-id $ :sort-id from-task
                          base-sort-id $ :sort-id to-task
                          before? $ > (&compare from-sort-id base-sort-id) 0
                          all-sort-ids $ -> tasks (distinct-values) (.to-list)
                            map $ fn (task)
                              :sort-id $ assert-type task schema/Task
                          smaller-sort-ids $ -> all-sort-ids
                            filter $ fn (x)
                              < (&compare x base-sort-id) 0
                            sort &compare
                          greater-sort-ids $ -> all-sort-ids
                            filter $ fn (x)
                              > (&compare x base-sort-id) 0
                            sort &compare
                          new-sort-id $ if before?
                            bisect
                              .unwrap-or (last smaller-sort-ids) min-id
                              , base-sort-id
                            bisect base-sort-id $ .unwrap-or (first greater-sort-ids) max-id
                          new-pointer $ .unwrap-or
                            index-of
                              -> all-sort-ids
                                filter $ fn (x) (not= x from-sort-id)
                                conj new-sort-id
                                sort &compare
                              , new-sort-id
                            :pointer store
                          next-task $ assoc from-task :sort-id new-sort-id
                          next-tasks $ assoc tasks from-id next-task
                        -> store (assoc :tasks next-tasks) (assoc :pointer new-pointer)
          :schema $ quote $ Fn schema/Store String String (-> schema/Store)
        'move-task-down $ %{} 'CodeEntry
          :code $ quote $ defn move-task-down (store from-id)
            let
                tasks $ :tasks store
                sorted $ sorted-tasks tasks
                current-index $ :pointer store
              if
                = (inc current-index) (.len tasks)
                , store $ match (get tasks from-id)
                  (:none) store
                  (:some from-task)
                    match
                      nth sorted $ inc current-index
                      (:none) store
                      (:some target)
                        let
                            new-sort-id $ :sort-id target
                            target-id $ :id target
                          match (get tasks target-id)
                            (:none) store
                            (:some target-task)
                              let
                                  next-tasks $ -> tasks
                                    assoc from-id $ assoc from-task :sort-id new-sort-id
                                    assoc target-id $ assoc target-task :sort-id $ :sort-id from-task
                                -> store (assoc :tasks next-tasks)
                                  assoc :pointer $ inc current-index
          :schema $ quote $ Fn schema/Store String (-> schema/Store)
        'move-task-up $ %{} 'CodeEntry
          :code $ quote $ defn move-task-up (store from-id)
            let
                tasks $ :tasks store
                sorted $ sorted-tasks tasks
                current-index $ :pointer store
              if (= 0 current-index) store $ match (get tasks from-id)
                (:none) store
                (:some from-task)
                  match
                    nth sorted $ dec current-index
                    (:none) store
                    (:some target)
                      let
                          new-sort-id $ :sort-id target
                          target-id $ :id target
                        match (get tasks target-id)
                          (:none) store
                          (:some target-task)
                            let
                                next-tasks $ -> tasks
                                  assoc from-id $ assoc from-task :sort-id new-sort-id
                                  assoc target-id $ assoc target-task :sort-id $ :sort-id from-task
                              -> store (assoc :tasks next-tasks)
                                assoc :pointer $ dec current-index
          :schema $ quote $ Fn schema/Store String (-> schema/Store)
        'relax-tasks $ %{} 'CodeEntry
          :code $ quote $ defn relax-tasks (store op-id op-time)
            let
                tasks $ :tasks store
                done-tasks $ filter-map-kv tasks $ fn (id task)
                  if
                    and (:done? task)
                      not $ blank? $ :text task
                    MapEntryDecision :keep id $ assoc task :archived-time $ Some op-time
                    MapEntryDecision :drop
                next-tasks $ filter-map-kv tasks $ fn (id task)
                  if (:done? task) (MapEntryDecision :drop) (MapEntryDecision :keep id task)
                ensured-tasks $ if (empty? next-tasks)
                  {} $ op-id $ -> schema/task (assoc :id op-id) (assoc :created-time op-time) (assoc :sort-id mid-id)
                  , next-tasks
              -> store (assoc :tasks ensured-tasks)
                assoc :archives $ .merge (:archives store) done-tasks
                assoc :pointer 0
          :schema $ quote $ Fn schema/Store String Number (-> schema/Store)
        'sorted-tasks $ %{} 'CodeEntry
          :code $ quote $ defn sorted-tasks (tasks)
            sort
              .to-list $ distinct-values tasks
              fn (a b)
                &compare (:sort-id a) (:sort-id b)
          :schema $ quote $ Fn (Map String schema/Task)
            -> $ List schema/Task
        'swap-tasks $ %{} 'CodeEntry
          :code $ quote $ defn swap-tasks (store from-id to-id new-pointer)
            let
                tasks $ :tasks store
              match (get tasks from-id)
                (:none) store
                (:some from-task)
                  match (get tasks to-id)
                    (:none) store
                    (:some to-task)
                      let
                          next-tasks $ -> tasks
                            assoc from-id $ assoc from-task :sort-id $ :sort-id to-task
                            assoc to-id $ assoc to-task :sort-id $ :sort-id from-task
                        -> store (assoc :tasks next-tasks) (assoc :pointer new-pointer)
          :schema $ quote $ Fn schema/Store String String Number (-> schema/Store)
        'updater $ %{} 'CodeEntry
          :code $ quote $ defn updater (store op op-id op-time)
            match op
              (:states cursor s)
                assoc store :states $ cursor/update-state-map (:states store) cursor s
              (:task/add-before data) (add-before store data op-id op-time)
              (:task/add-after data) (add-after store data op-id op-time)
              (:task/edit task-id text)
                let
                    tasks $ :tasks store
                  match (get tasks task-id)
                    (:none) store
                    (:some task)
                      assoc store :tasks $ assoc tasks task-id $ assoc task :text text
              (:task/toggle task-id)
                let
                    tasks $ :tasks store
                  match (get tasks task-id)
                    (:none) store
                    (:some task)
                      let
                          next-task $ if (:done? task) (assoc task :done? false)
                            schema/Task :id (:id task) :text (:text task) :done? true :sort-id (:sort-id task) :created-time (:created-time task) :done-time (Some op-time) :archived-time $ :archived-time task
                        assoc store :tasks $ assoc tasks task-id next-task
              (:task/relax) (relax-tasks store op-id op-time)
              (:task/delete task-id idx) (delete-task store task-id idx)
              (:task/move from-id to-id) (move-task store from-id to-id)
              (:task/move-up id) (move-task-up store id)
              (:task/move-down id) (move-task-down store id)
              (:task/swap from-id to-id new-pointer) (swap-tasks store from-id to-id new-pointer)
              (:pointer/touch id) (assoc store :pointer id)
              (:pointer/before)
                if
                  = 0 $ :pointer store
                  , store $ assoc store :pointer $ dec (:pointer store)
              (:pointer/after)
                if
                  = (:pointer store)
                    dec $ .len $ :tasks store
                  , store $ assoc store :pointer $ inc (:pointer store)
              (:mark/dragging data) (assoc store :dragging-id data)
              (:mark/dropping data) (assoc store :dropping-id data)
              (:hydrate-storage data) data
              _ store
          :schema $ quote $ Fn schema/Store schema/Op String Number (-> schema/Store)
          :tests $ [] $ %{} 'TestEntry (:name |state-update-preserves-paths)
            :code $ quote $ let
                states $ assert-type
                  {} (:keep |value)
                    :panel $ {}
                  Map respo.schema/CoordKey respo.schema/StateValue
                store $ assoc schema/store :states states
              assert=
                {} (:keep |value)
                  :panel $ {}
                  :data |draft
                :states $ updater store
                  schema/Op :states ([]) |draft
                  , |test 0
              assert=
                {} (:keep |value)
                  :panel $ {} $ :data |draft
                :states $ updater store
                  schema/Op :states ([] :panel) |draft
                  , |test 0
              assert=
                {} (:keep |value)
                  :panel $ {} $ 7
                    {} $ :data |draft
                :states $ updater store
                  schema/Op :states
                    assert-type ([] :panel 7) (List respo.schema/CoordKey)
                    , |draft
                  , |test 0
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.updater $ :require (app.schema :as schema) (respo.cursor :as cursor)
          bisection-key.core :refer $ bisect max-id min-id mid-id
    'app.util.dom $ %{} 'FileEntry
      :defs $ {}
        '*canvas-element $ %{} 'CodeEntry
          :code $ quote $ defref *canvas-element (create-canvas)
          :schema $ quote $ Ref (Option CanvasHost)
        'CanvasContextHost $ %{} 'CodeEntry
          :code $ quote $ deftrait CanvasContextHost (:font 'String)
            .measure-text $ Fn app.util.dom/CanvasContextHost String $ -> app.util.dom/TextMetricsHost
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :measure-text |measureText
            :writable $ #{} :font
          :schema $ quote Trait
        'CanvasHost $ %{} 'CodeEntry
          :code $ quote $ deftrait CanvasHost
            .get-context $ Fn app.util.dom/CanvasHost String $ -> (JsNullish JsObject)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :get-context |getContext
          :schema $ quote Trait
        'TextMetricsHost $ %{} 'CodeEntry
          :code $ quote $ deftrait TextMetricsHost (:width 'Number)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'create-canvas $ %{} 'CodeEntry
          :code $ quote $ defn create-canvas ()
            if (browser/document-available?)
              Some $ js-cast (browser/create-element |canvas) 'app.util.dom/CanvasHost
              , None
          :schema $ quote $ Fn
            -> $ Option CanvasHost
            :features :js-ffi
        'get-width $ %{} 'CodeEntry
          :code $ quote $ defn get-width (text font-family font-size)
            match @*canvas-element
              (:none) 0
              (:some canvas)
                let
                    raw-context $ canvas .get-context |2d
                  if (js-nullish? raw-context) 0 $ let
                      ctx $ js-cast raw-context 'app.util.dom/CanvasContextHost
                    calcit.js/set! (.-font ctx) (str font-size "|px " font-family)
                    text-metrics-width $ ctx .measure-text text
          :schema $ quote $ Fn String String Number (-> Number) (:features :js-ffi :state)
        'text-metrics-width $ %{} 'CodeEntry
          :code $ quote $ defn text-metrics-width (metrics) (.-width metrics)
          :schema $ quote $ Fn TextMetricsHost (-> Number) (:features :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.util.dom $ :require (js-ffi.browser :as browser)
