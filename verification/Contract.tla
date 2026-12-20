---- MODULE Contract ----
\* sync: a7448730cecad6c71a56bd7166e870910ba3d9ea
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@a744873
\* anchor accepted: verification/model.k:5@a744873
\* anchor post: verification/model.k:5@a744873
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,4,7,9,10,13,14,16,19,20,21}
Observed == {2,3,4,7,9,10,13,14,16,19,20,21}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@a744873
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
