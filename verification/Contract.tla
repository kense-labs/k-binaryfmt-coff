---- MODULE Contract ----
\* sync: 0ba872d59f7114bb06f0e505f7a5f31c168e82dc
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@0ba872d
\* anchor accepted: verification/model.k:5@0ba872d
\* anchor post: verification/model.k:5@0ba872d
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {10,11,12,13,14,16}
Observed == {10,11,12,13,14,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@0ba872d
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
