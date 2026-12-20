---- MODULE Contract ----
\* sync: 5e57ef6ebb1a0e6f5a1f10963ec94c3bce9398f3
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@5e57ef6
\* anchor accepted: verification/model.k:5@5e57ef6
\* anchor post: verification/model.k:5@5e57ef6
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,4,6}
Observed == {1,2,3,4,6}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@5e57ef6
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
