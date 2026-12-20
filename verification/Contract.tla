---- MODULE Contract ----
\* sync: 0d9a833f4a12d4f41f0de128ae23fb85512ef371
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@0d9a833
\* anchor accepted: verification/model.k:5@0d9a833
\* anchor post: verification/model.k:5@0d9a833
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,12,14}
Observed == {4,12,14}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@0d9a833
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
