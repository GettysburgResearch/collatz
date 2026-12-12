import Translate
import Fuse

/-!
Unconditional common translations for every fixed finite set.
No uniform linear bound on the threshold in K is claimed in this file.
-/
namespace TernaryLanding
open AffinePair

theorem lift (x z : Int) (j : Nat) :
    run (x+2^j*z) j = 3^odds x j*z+run x j ∧ odds (x+2^j*z) j = odds x j := by
  induction j generalizing x z with
  | zero => simp [run,odds,Int.add_comm]
  | succ j ih =>
    have hb : bit (x+2^(j+1)*z) = bit x := by
      rw [Int.pow_succ,Int.mul_right_comm]; unfold bit;omega
    have hs : step (x+2^(j+1)*z) = step x+2^j*(3^bit x*z) := by
      have s := step_eq (x+2^(j+1)*z)
      have t := step_eq x
      rw [hb,Int.pow_succ] at s
      rw [Int.pow_succ]
      grind
    obtain ⟨h1,h2⟩ := ih (step x) (3^bit x*z)
    rw [run,run,odds,odds,hb,hs,h1,h2,Int.pow_add,Int.mul_assoc]
    exact ⟨rfl,rfl⟩

def End (a : Nat) (b z : Int) (n k : Nat) (c : Int) : Prop :=
  run (3^a*z+b) n = c ∧ odds (3^a*z+b) n + a = k

theorem ordered_end (a g : Nat) (b d : Int) :
    ∃ (z : Int) (n k : Nat) (c : Int), End a b z n k c ∧ End (a+g) d z n k c := by
  obtain ⟨n,h,_⟩ := pair_bound g (d-3^g*b)
  obtain ⟨z,k,c,_,_,p⟩ := h a b
  have q := p 0
  simp only [Int.mul_zero,Int.add_zero,Int.zero_add] at q
  have e : (3:Int)^g*(3^a*z+b)+(d-3^g*b) = 3^(a+g)*z+d := by
    rw [Int.pow_add]
    grind
  rw [e,Nat.add_assoc] at q
  exact ⟨z,n,k,c,⟨q.1,q.2.1⟩,q.2.2⟩

theorem same_end (a a' : Nat) (b d : Int) :
    ∃ (z : Int) (n k : Nat) (c : Int), End a b z n k c ∧ End a' d z n k c := by
  by_cases h : a ≤ a'
  · simpa [Nat.add_sub_of_le h] using ordered_end a (a'-a) b d
  · obtain ⟨z,n,k,c,e,f⟩ := ordered_end a' (a-a') d b
    rw [Nat.add_sub_of_le (by omega : a' ≤ a)] at f
    exact ⟨z,n,k,c,f,e⟩

theorem end_join {j a n k : Nat} {r z b c x : Int}
    (hp : run (x+r) j = b) (hq : odds (x+r) j = a) (h : End a b z n k c) :
    run (x+(r+2^j*z)) (j+n) = c ∧ odds (x+(r+2^j*z)) (j+n) = k := by
  have ht := lift (x+r) z j
  rw [hp,hq] at ht
  rw [←Int.add_assoc,run_add,odds_add,ht.1,ht.2,Nat.add_comm a]
  exact h

theorem synchronize (K : Nat) (L : List Int) :
    ∃ (J Q : Nat) (r B : Int), K < J ∧ OddAt r K ∧
      ∀ x ∈ L, run (x+r) J = B ∧ odds (x+r) J = Q := by
  induction L with
  | nil =>
    exact ⟨K+1,0,2^K,0,by omega,⟨0,by simp⟩,by simp⟩
  | cons x L ih =>
    obtain ⟨j,a,r,b,hj,hr,hL⟩ := ih
    obtain ⟨z,n,k,c,e,f⟩ := same_end a (odds (x+r) j) b (run (x+r) j)
    refine ⟨j+n,k,r+2^j*z,c,by omega,?_,?_⟩
    · simpa using preserve_order j 0 K r z hj hr
    · intro y hy
      rcases List.mem_cons.mp hy with h|h
      · subst y
        exact end_join rfl rfl f
      · exact end_join (hL y h).1 (hL y h).2 e

/-- A fixed signed list has arbitrarily deep common translations,
simultaneously for all approximation centers and all target choices.
The shift may depend on these two choices. -/
theorem finite (K : Nat) (L : List Int) :
    ∃ J : Nat, K < J ∧ ∀ P : Nat, 512 ≤ P → 64*J ≤ P →
    ∃ s : Nat, s ≤ 2*P ∧ ∀ (n U V : Int),
      1 ≤ n → n ≤ 2^K → 0 < V → -V ≤ U → U ≤ V →
      ∃ q : Int, q%3 ≠ 0 ∧ OddAt q K ∧
        0 < V*q-3^P*U ∧ 2^((P+3)/4)*(V*q-3^P*U) < 3^P*V ∧
        ∀ x ∈ L, let start := (3^P*x+q,P)
                 trace start K = trace (x,0) K ∧
                 orbit start J = orbit (q,P) J ∧
                 orbit start s = (n,0) ∧ First start s n := by
  obtain ⟨J,Q,r,B,hK,hr,h⟩ := synchronize K (0::1::L)
  refine ⟨J,hK,?_⟩
  intro P hbig hJ
  have h0 := h 0 (by simp)
  have h1 := h 1 (by simp)
  rw [Int.zero_add] at h0
  obtain ⟨s,hs,t⟩ := translate J K Q P r B hbig hJ hK hr h0.1 h0.2 h1.1 h1.2
  refine ⟨s,hs,?_⟩
  intro n U V hn hn' hv hu hu'
  obtain ⟨q,u,v,w,y,p⟩ := t n U V hn hn' hv hu hu'
  refine ⟨q,u,v,w,y,?_⟩
  intro x hx
  have e := h x (by simp [hx])
  exact p x e.1 e.2

#print axioms finite
end TernaryLanding
