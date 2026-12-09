import Mathlib

universe u v

/-- Every selection of distinct columns contains every tuple exactly once. With
`|R| = |X|^s`, this is the source's strength-`s` orthogonal array with `D^s` rows. -/
def PozsgayWanlessTarget.IsIndexOneOA {r : Type v} {x : Type u} [Fintype r] [Fintype x] {c : ℕ}
    (rows : r → Fin c → x) (s : ℕ) : Prop :=
  ∀ cols : Fin s → Fin c, Function.Injective cols →
    Function.Bijective (fun t => fun i => rows t (cols i))

/-- The four columns are the two input and two output symbols of the gate. -/
def PozsgayWanlessTarget.gateGraph {x : Type u} (f : x × x → x × x) (t : x × x) : Fin 4 → x :=
  ![t.1, t.2, (f t).1, (f t).2]

/-- Apply the gates on wires `(1,2)`, `(1,3)`, and `(2,3)`, respectively. -/
def PozsgayWanlessTarget.circuit {x : Type u} (a b c : x × x → x × x) (t : x × x × x) : x × x × x :=
  let ab := a (t.1, t.2.1)
  let pc := b (ab.1, t.2.2)
  let qr := c (ab.2, pc.2)
  (pc.1, qr.1, qr.2)

/-- The graph has columns `(x,y,z,p,q,r)` in the source's wire convention. -/
def PozsgayWanlessTarget.circuitGraph {x : Type u} (a b c : x × x → x × x)
    (t : x × x × x) : Fin 6 → x :=
  ![t.1, t.2.1, t.2.2, (PozsgayWanlessTarget.circuit a b c t).1,
    (PozsgayWanlessTarget.circuit a b c t).2.1, (PozsgayWanlessTarget.circuit a b c t).2.2]

/-- The positive assertion in §5 for the classical circuit of equation (4.2). -/
def wishpool_target_prop : Prop :=
  ∀ (x : Type u) [Fintype x] (a b c : x × x → x × x),
    2 ≤ Fintype.card x →
    PozsgayWanlessTarget.IsIndexOneOA (PozsgayWanlessTarget.circuitGraph a b c) 3 →
      PozsgayWanlessTarget.IsIndexOneOA (PozsgayWanlessTarget.gateGraph a) 2 ∧
      PozsgayWanlessTarget.IsIndexOneOA (PozsgayWanlessTarget.gateGraph b) 2 ∧
      PozsgayWanlessTarget.IsIndexOneOA (PozsgayWanlessTarget.gateGraph c) 2
