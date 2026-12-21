---- MODULE Contract ----
\* sync: d0a1f7e0fa00471513a9f23a70d93e8e22d4f2b2
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@d0a1f7e
\* anchor accepted: verification/model.k:5@d0a1f7e
\* anchor post: verification/model.k:5@d0a1f7e
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,4,6}
Observed == {1,2,3,4,6}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@d0a1f7e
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
