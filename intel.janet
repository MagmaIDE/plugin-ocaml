# Pure-Janet JetBrains-style language intelligence for ocaml.

(def- ocaml-keywords ["and" "as" "assert" "begin" "class" "constraint" "do" "done" "downto" "else" "end" "exception" "external" "false" "for" "fun" "function" "functor" "if" "in" "include" "inherit" "initializer" "lazy" "let" "match" "method" "module" "mutable" "new" "nonrec" "object" "of" "open" "or" "private" "rec" "sig" "struct" "then" "to" "true" "try" "type" "val" "virtual" "when" "while" "with"])
(def- ocaml-stdlib ["List.map" "List.filter" "List.fold_left" "Option.map" "Result.bind" "Printf.printf" "print_endline"])
(def- ocaml-symbol-rules [["let " "function"] ["let rec " "function"] ["type " "struct"] ["module " "module"] ["exception " "class"]])
(def- ocaml-import-prefixes ["open " "include "])

(lang-intel/define "ocaml"
  {:keywords ocaml-keywords
    :completions (janet-intel/context-completions "ocaml" ocaml-stdlib)
    :formatter (fn [text &] (janet-format/clean text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "ocaml" buf path text ocaml-symbol-rules ocaml-import-prefixes))
    :hover (janet-intel/hover-with-ast "ocaml")
    :inspections [(janet-intel/todo-inspection "ocaml")
                  (janet-intel/trailing-ws-inspection "ocaml")]
    :intentions [(janet-intel/flip-eq-intention "ocaml")
                 (janet-intel/doc-comment-intention "ocaml" "(*")]})
