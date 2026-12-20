---- MODULE Contract ----
\* sync: 299ce11e8d378b47dd119f9d606f5bfca890d32a
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@299ce11
\* anchor accepted: verification/model.k:5@299ce11
\* anchor post: verification/model.k:5@299ce11
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6,7,8,9,10}
Observed == {3,4,5,6,7,8,9,10}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@299ce11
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
