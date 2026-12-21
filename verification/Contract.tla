---- MODULE Contract ----
\* sync: bd6ea3fec0f61d1360b8ff59838c3cb5ca3cb93b
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@bd6ea3f
\* anchor accepted: verification/model.k:5@bd6ea3f
\* anchor post: verification/model.k:5@bd6ea3f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6,7,8,9,10}
Observed == {3,4,5,6,7,8,9,10}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@bd6ea3f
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
