["(" ")" "[" "]" "{" "}"] @punctuation.bracket
["@startuml" "@enduml" "include"] @keyword
"," @punctuation.delimiter
"=" @operator

(identifier) @constant
(procedure_identifier) @function
[(string) (single_quote_string) (unqouted_string)] @string
(comment) @comment
(link) @string.special

; The grammar has no nodes for UML keywords, so match them by name.
([(identifier) (procedure_identifier)] @keyword
  (#match? @keyword "^(abstract|activate|actor|alt|artifact|as|boundary|class|cloud|component|control|database|deactivate|else|elseif|end|endif|endwhile|entity|enum|extends|fork|group|if|implements|interface|loop|namespace|node|note|object|opt|package|par|participant|queue|rectangle|repeat|skinparam|start|state|stop|then|title|usecase|while)$"))
