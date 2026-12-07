import Mathlib

def wishpool_target_prop : Prop := (
∀ (V : Type) [Finite V] (G : SimpleGraph V),
  (∀ v : V, (G.neighborSet v).ncard ≤ 3) →
  (∀ (v : V) (w : G.Walk v v), w.IsCycle → Odd w.length → 7 ≤ w.length) →
  ∃ L R : Set V, Disjoint L R ∧ L ∪ R = Set.univ ∧ G.IsIndepSet L ∧
    (∀ C : (G.induce R).ConnectedComponent, Nat.card C.supp ≤ 5)
)
