---- MODULE Contract ----
\* sync: 0af3d6f5b9c7ac5ba96d06363c4c5cbc9cc4fae1
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@0af3d6f
\* anchor accepted: verification/model.k:5@0af3d6f
\* anchor post: verification/model.k:5@0af3d6f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,4,6}
Observed == {1,2,3,4,6}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@0af3d6f
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
