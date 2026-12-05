import Law
import Tests.Banking
import Tests.Agents

/-!
# Corpus-wide checks and export

Runs after every test module so the export sees all vectors, and so
`#build_views` can finish every view over the whole corpus. Keep this the
last module in the `Tests` library.
-/

#build_views
#check_axioms
#check_decidable
#export_corpus ".lake/build/corpus.json"
