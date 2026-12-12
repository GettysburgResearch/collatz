import Translate

/-! A concrete cylinder, with the full universal rational statement
for this cylinder. -/
namespace TernaryLanding
open AffinePair

theorem eight_prefix (x : Int) (hl : 0 ≤ x) (hh : x ≤ 8) :
    run (x+614408) 20 = 3845 ∧ odds (x+614408) 20 = 8 := by
  rcases (by omega : x=0 ∨ x=1 ∨ x=2 ∨ x=3 ∨ x=4 ∨ x=5 ∨ x=6 ∨ x=7 ∨ x=8)
    with h|h|h|h|h|h|h|h|h <;> subst x <;> decide +kernel

theorem eight (P : Nat) (hp : 1280 ≤ P) :
    ∃ s : Nat, s ≤ 2*P ∧ ∀ (n U V : Int),
      1 ≤ n → n ≤ 8 → 0 < V → -V ≤ U → U ≤ V →
      ∃ q : Int, q%3 ≠ 0 ∧ OddAt q 3 ∧
        0 < V*q-3^P*U ∧ 2^((P+3)/4)*(V*q-3^P*U) < 3^P*V ∧
        ∀ x : Int, 0 ≤ x → x ≤ 8 →
          let start := (3^P*x+q,P)
          trace start 3 = trace (x,0) 3 ∧
          orbit start 20 = orbit (q,P) 20 ∧
          orbit start s = (n,0) ∧ First start s n := by
  have h0 := eight_prefix 0 (by decide) (by decide)
  have h1 := eight_prefix 1 (by decide) (by decide)
  rw [Int.zero_add] at h0
  obtain ⟨s,hs,t⟩ := translate 20 3 8 P 614408 3845 (by omega) hp
    (by decide) ⟨38400,by decide⟩ h0.1 h0.2 h1.1 h1.2
  refine ⟨s,hs,?_⟩
  intro n U V hn hn' hv hu hu'
  obtain ⟨q,u,v,w,y,p⟩ := t n U V hn hn' hv hu hu'
  refine ⟨q,u,v,w,y,?_⟩
  intro x hx hx'
  have e := eight_prefix x hx hx'
  exact p x e.1 e.2

#print axioms eight
end TernaryLanding
