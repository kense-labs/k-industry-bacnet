---- MODULE Contract ----
\* sync: 7da250f7bbd3cce19e1b99e89d5f0c1f0c0fb8de
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@7da250f
\* anchor accepted: verification/model.k:5@7da250f
\* anchor post: verification/model.k:5@7da250f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2}
Observed == {1,2}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@7da250f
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
