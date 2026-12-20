---- MODULE Contract ----
\* sync: 06ce536bcf712fa632a67305a7a9576e1c02b83f
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@06ce536
\* anchor accepted: verification/model.k:5@06ce536
\* anchor post: verification/model.k:5@06ce536
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,4,5,6,7,8,9}
Observed == {1,2,3,4,5,6,7,8,9}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@06ce536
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
