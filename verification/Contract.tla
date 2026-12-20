---- MODULE Contract ----
\* sync: 5ce53eac0f9162ddda0976aea8e07509ed84722d
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@5ce53ea
\* anchor accepted: verification/model.k:5@5ce53ea
\* anchor post: verification/model.k:5@5ce53ea
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {10,11,12,13,14,16}
Observed == {10,11,12,13,14,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@5ce53ea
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
