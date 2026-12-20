---- MODULE Contract ----
\* sync: aab427483d5c823adc73b7c5bb43a57b54c89c26
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@aab4274
\* anchor accepted: verification/model.k:5@aab4274
\* anchor post: verification/model.k:5@aab4274
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4}
Observed == {4}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@aab4274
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
