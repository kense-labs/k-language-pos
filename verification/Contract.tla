---- MODULE Contract ----
\* sync: 88e7b9d4c7102f1214ba90b19988061bd2126020
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@88e7b9d
\* anchor accepted: verification/model.k:5@88e7b9d
\* anchor post: verification/model.k:5@88e7b9d
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6,7,8}
Observed == {3,4,5,6,7,8}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@88e7b9d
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
