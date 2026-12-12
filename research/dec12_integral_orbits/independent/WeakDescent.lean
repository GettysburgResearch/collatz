import Std

/-!
Weak record times for U = odd minus even. The state is distance above
the running minimum paired with the number of weak contacts. A nonzero
initial distance tests the lower cutoff appearing in WEAK_DESCENT.md.
-/

namespace IntegralOrbits.WeakDescent

abbrev Word := List Bool
abbrev State := Nat × Nat

def step (s : State) (b : Bool) : State :=
  if b then (s.1+1,s.2)
  else (s.1-1,s.2 + if s.1 ≤ 1 then 1 else 0)

def run (d : Nat) (w : Word) := w.foldl step (d,0)

theorem snocRec {motive : Word → Prop} (w : Word) (nil : motive [])
    (append_singleton : ∀ w b, motive w → motive (w++[b])) : motive w := by
  rw [← List.reverse_reverse w]
  generalize w.reverse = v
  induction v with
  | nil => exact nil
  | cons b v ih =>
    rw [List.reverse_cons]
    exact append_singleton _ b ih

def bump (c : Nat) (s : State) : State := (s.1,c+s.2)

theorem bump_step (c : Nat) (s : State) (b : Bool) :
    step (bump c s) b = bump c (step s b) := by
  cases b <;> simp [step,bump,Nat.add_assoc]
  rfl

theorem bump_fold (w : Word) (s : State) (c : Nat) :
    w.foldl step (bump c s) = bump c (w.foldl step s) := by
  induction w generalizing s with
  | nil => rfl
  | cons b w ih =>
    rw [List.foldl_cons, List.foldl_cons, bump_step]
    exact ih _

theorem add_contacts (w : Word) (d c : Nat) :
    w.foldl step (d,c) = ((run d w).1, c + (run d w).2) :=
  bump_fold w (d,0) c

theorem concatenate (d : Nat) (p q : Word) :
    run d (p++q) =
       ((run (run d p).1 q).1, (run d p).2 + (run (run d p).1 q).2) := by
  unfold run
  rw [List.foldl_append]
  exact add_contacts q _ _

theorem guarded_swap (p q : Word) (d : Nat) :
    run d (p ++ [true,true,false,true,true] ++ q) =
    run d (p ++ [true,true,true,false,true] ++ q) := by
  simp only [run, List.foldl_append]
  congr 1

theorem bare_swap_fails :
    run 0 [true,true,false] ≠ run 0 [true,false,true] := by decide

theorem final_contact {w : Word} {d : Nat}
    (hw : w ≠ []) (he : (run d w).1 = 0) : 0 < (run d w).2 := by
  induction w using snocRec with
  | nil => contradiction
  | append_singleton w b =>
    cases b
    · simp [run, step] at he ⊢
      split <;> omega
    · simp [run, step] at he

def First (d : Nat) (w : Word) : Prop :=
  w ≠ [] ∧ (run d w).1 = 0 ∧
   ∀ p q : Word, p ++ q = w → q ≠ [] → (run d p).2 = 0

theorem first_iff (w : Word) (d : Nat) : First d w ↔ run d w = (0,1) := by
  constructor
  · rintro ⟨hw,he,h⟩
    induction w using snocRec with
    | nil => contradiction
    | append_singleton w b =>
      have hh := h w [b] rfl (by simp)
      cases b
      · simp [run, step] at he hh ⊢
        split <;> omega
      · simp [run, step] at he
  · intro h
    refine ⟨?_,by rw [h],?_⟩
    · rintro rfl
      simp [run] at h
    · rintro p q rfl hq
      rw [concatenate] at h
      have he := congrArg Prod.fst h
      have hc := congrArg Prod.snd h
      have := final_contact hq he
      simp only at hc
      omega

theorem cut {w : Word} {d j : Nat} (h : run d w = (0,j+1)) :
    ∃ p q, p ++ q = w ∧ First d p ∧ run 0 q = (0,j) := by
  induction w generalizing d with
  | nil => simp [run] at h
  | cons b w ih =>
    rw [show b::w = [b]++w from rfl, concatenate] at h
    by_cases he : (run d [b]).1 = 0
    · have hf : First d [b] := by
        refine ⟨by simp,he,?_⟩
        rintro (_|⟨a,p⟩) q e hq
        · rfl
        · simp at e
          exact False.elim (hq e.2.2)
      have hl := (first_iff _ _).mp hf
      rw [hl] at h
      simp only [Prod.mk.injEq] at h
      refine ⟨[b], w, rfl, hf, Prod.ext h.1 ?_⟩
      simp only
      omega
    · have hc : (run d [b]).2 = 0 := by
        cases b <;> simp [run,step] at he ⊢
        omega
      rw [hc,Nat.zero_add,Prod.eta] at h
      rcases ih h with ⟨p,q,rfl,hp,hq⟩
      refine ⟨[b]++p,q,rfl,(first_iff _ _).mpr ?_,hq⟩
      rw [concatenate,(first_iff _ _).mp hp,hc]
      rfl

theorem unique {p q a b : Word} {d : Nat}
    (hp : First d p) (ha : First d a) (e : p++q = a++b) : p=a ∧ q=b := by
  rcases List.append_eq_append_iff.mp e with ⟨z,hz,hz'⟩|⟨z,hz,hz'⟩
  · by_cases h : z = []
    · simp [h] at hz hz'
      exact ⟨hz.symm,hz'⟩
    have := ha.2.2 _ _ hz.symm h
    rw [(first_iff _ _).mp hp] at this
    contradiction
  · by_cases h : z = []
    · simp [h] at hz hz'
      exact ⟨hz,hz'.symm⟩
    have := hp.2.2 _ _ hz.symm h
    rw [(first_iff _ _).mp ha] at this
    contradiction

/-- Every nonempty legal cut into weak descents is determined by the mark. -/
inductive Blocks : Nat → Word → Prop
  | empty : Blocks 0 []
  | cons {j p q} : First 0 p → Blocks j q → Blocks (j+1) (p++q)

theorem blocks_iff (j : Nat) (w : Word) : Blocks j w ↔ run 0 w = (0,j) := by
  constructor
  · intro h
    induction h with
    | empty => rfl
    | cons hf _ ih =>
      rw [concatenate,(first_iff _ _).mp hf]
      simp [ih,Nat.add_comm]
  · induction j generalizing w with
    | zero =>
      intro h
      by_cases hw : w = []
      · exact hw.symm ▸ Blocks.empty
      have := final_contact hw (show (run 0 w).1 = 0 by rw [h])
      rw [h] at this
      contradiction
    | succ j ih =>
      intro h
      rcases cut h with ⟨p,q,rfl,hp,hq⟩
      exact Blocks.cons hp (ih _ hq)

#print axioms guarded_swap
#print axioms unique
#print axioms blocks_iff

end IntegralOrbits.WeakDescent
