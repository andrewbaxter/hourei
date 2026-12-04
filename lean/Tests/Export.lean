import Law
import Tests.Banking
import Tests.Agents

/-!
# Corpus-wide checks and export

Runs after every test module so the export sees all vectors. Keep this the
last module in the `Tests` library.
-/

#check_axioms
#check_decidable
#export_corpus ".lake/build/corpus.json"
