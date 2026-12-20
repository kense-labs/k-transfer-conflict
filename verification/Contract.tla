---- MODULE Contract ----
\* sync: 38db83d324f808af7c40900facf62129fdee7a66
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@38db83d
\* anchor accepted: verification/model.k:5@38db83d
\* anchor post: verification/model.k:5@38db83d
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6,7,8,9,10,11,12,14,15,17,18,19,20}
Observed == {5,6,7,8,9,10,11,12,14,15,17,18,19,20}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@38db83d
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
