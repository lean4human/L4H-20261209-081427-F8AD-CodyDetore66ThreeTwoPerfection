import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Combinatorics.SimpleGraph.Metric

universe u

/-- A shortest walk of length at most two in the graph containing it. -/
def CodyDetoreQuestion66.Geodesic {V : Type*} {G : SimpleGraph V} {a b : V}
    (p : G.Walk a b) : Prop :=
  p.length = G.dist a b ∧ p.length ≤ 2

/-- Sizes of vertex sets whose every triple lies on a bounded geodesic. -/
def CodyDetoreQuestion66.CliqueSize {V : Type*} (G : SimpleGraph V) : Set ℕ :=
  {n | ∃ S : Finset V,
    (∀ U : Finset V, U ⊆ S → U.card = 3 →
      ∃ (a b : V) (p : G.Walk a b), CodyDetoreQuestion66.Geodesic p ∧
        ∀ x ∈ U, x ∈ p.support) ∧ S.card = n}

open scoped Classical in
/-- A positive palette admitting a coloring with fewer than three vertices of
each color on every bounded geodesic. -/
def CodyDetoreQuestion66.HasColoring {V : Type*} (G : SimpleGraph V) (c : ℕ) : Prop :=
  0 < c ∧ ∃ f : V → Fin c,
    ∀ (a b : V) (p : G.Walk a b), CodyDetoreQuestion66.Geodesic p → ∀ i : Fin c,
      (p.support.toFinset.filter fun x => f x = i).card < 3

/-- Equality of the least palette size and the ceiling of half the greatest
clique size. The optional zero palette is available on an empty graph. -/
def CodyDetoreQuestion66.PerfectionEquality {V : Type*} (G : SimpleGraph V)
    (allowZero : Bool) : Prop :=
  ∃ ω χ : ℕ, IsGreatest (CodyDetoreQuestion66.CliqueSize G) ω ∧
    IsLeast {c | CodyDetoreQuestion66.HasColoring G c ∨
      (allowZero = true ∧ IsEmpty V ∧ c = 0)} χ ∧ χ = (ω + 1) / 2

/-- A two-subcoloring. Each color induces a graph whose connected components
are cliques. Either label may be unused. -/
def CodyDetoreQuestion66.ClusterBicolorable {V : Type*} (G : SimpleGraph V) : Prop :=
  ∃ f : V → Fin 2, ∀ i : Fin 2,
    ∀ C : (G.induce {v | f v = i}).ConnectedComponent,
      (G.induce {v | f v = i}).IsClique C.supp

/-- The classification in Question 6.6 under the three empty-graph conventions. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type u) (G : SimpleGraph V),
    ((∀ s : Set V, s.Nonempty → CodyDetoreQuestion66.PerfectionEquality (G.induce s) false) ↔
      CodyDetoreQuestion66.ClusterBicolorable G) ∧
    ((∀ s : Set V, CodyDetoreQuestion66.PerfectionEquality (G.induce s) true) ↔
      CodyDetoreQuestion66.ClusterBicolorable G) ∧
    ¬ (∀ s : Set V, CodyDetoreQuestion66.PerfectionEquality (G.induce s) false)
