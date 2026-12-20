---- MODULE Contract ----
\* sync: 3f898fcfdd98fa8cca5540763579e5867b741c52
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@3f898fc
\* anchor accepted: verification/model.k:5@3f898fc
\* anchor post: verification/model.k:5@3f898fc
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {9,10,11,12,13,14}
Observed == {9,10,11,12,13,14}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@3f898fc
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
