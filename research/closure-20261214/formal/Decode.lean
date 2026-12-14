import Bins

/-!
The residue test has a deterministic decoder. For odd endpoints it is enough
to run fewer than g possible sources at a tight scale, or fewer than 3g in
the coarser four-bin test. No enumeration of compositions is needed.
-/
namespace Collatz.Gaps

def strip (x : Nat) : Nat × Nat :=
  if 0 < x ∧ x % 2 = 0 then
    let p := strip (x/2)
    (p.1 + 1, p.2)
  else (0,x)
termination_by x
decreasing_by omega

theorem strip_odd {D : Nat} (hD : D%2 = 1) (a : Nat) :
    strip (2^a*D) = (a,D) := by
  induction a with
  | zero =>
    rw [Nat.pow_zero, Nat.one_mul, strip]
    simp [hD]
  | succ a ih =>
    have hp : 0 < 2^a*D := Nat.mul_pos (Nat.pow_pos (by decide)) (by omega)
    rw [Nat.pow_succ, Nat.mul_comm (2^a), Nat.mul_assoc, strip,
      ite_eq_left (by omega), Nat.mul_div_cancel_left _ (by decide), ih]

/-- Reversed list of exact valuations and the corresponding odd endpoint. -/
def run (x : Nat) : Nat → List Nat × Nat
  | 0 => ([],x)
  | g+1 =>
    let p := run x g
    let q := strip (3*p.2+1)
    (q.1::p.1, q.2)

private theorem div3 {s x : Nat} (h : (2^s*x)%3=0) : x%3=0 := by
  induction s with
  | zero => simpa using h
  | succ s ih =>
    rw [Nat.pow_succ, Nat.mul_comm (2^s), Nat.mul_assoc] at h
    exact ih (by omega)

private theorem unroll {g a s D N : Nat} (ha : 0 < a) (hD : 0 < D)
    (h : (2^(a+s)*D)%3^(g+1) = (2^s+3*N)%3^(g+1)) :
    ∃ E : Nat, E%2 = 1 ∧ 2^a*D = 3*E+1 ∧ (2^s*E)%3^g = N%3^g := by
  let b := 2^a*D
  have hb : 2 ≤ b := by
    calc
      _ ≤ 2^a := Nat.pow_le_pow_right (by decide : 0 < 2) (show 1 ≤ a by omega)
      _ ≤ _ := Nat.le_mul_of_pos_right _ hD
  have hb2 : b%2=0 := by
    obtain ⟨j,hj⟩ := Nat.exists_eq_add_of_le (show 1 ≤ a by omega)
    unfold b
    rw [hj, Nat.pow_add, Nat.mul_assoc]
    omega
  rw [Nat.add_comm a, Nat.pow_add, Nat.mul_assoc] at h
  change (2^s*b)%3^(g+1) = (2^s+3*N)%3^(g+1) at h
  let p := (2^s+3*N)/3^(g+1)
  let q := 2^s*b/3^(g+1)
  have he : 2^s*b + 3^(g+1)*p = (2^s+3*N) + 3^(g+1)*q := by
    have hp := Nat.mod_add_div (2^s+3*N) (3^(g+1))
    have hq := Nat.mod_add_div (2^s*b) (3^(g+1))
    unfold p q
    omega
  rw [Nat.pow_succ, Nat.mul_comm (3^g) 3, Nat.mul_assoc 3, Nat.mul_assoc 3] at he
  have hd : (b-1)%3 = 0 := by
    apply div3 (s := s)
    have ha1 : 2^s*b = 2^s*(b-1)+2^s := by
      rw [← Nat.mul_succ]
      congr
      omega
    omega
  let E := (b-1)/3
  have hE : b = 3*E+1 := by unfold E; omega
  refine ⟨E,by omega,hE,?_⟩
  have hmul : 2^s*b = 3*(2^s*E)+2^s := by rw [hE]; grind
  have hq : 2^s*E + 3^g*p = N + 3^g*q := by omega
  have hmod := congrArg (fun x => x%3^g) hq
  simpa only [Nat.add_mul_mod_self_left] using hmod

/-- Decoding is valid for arbitrary positive odd representatives, regardless of
the trit band. Each congruence yields a positive odd inverse source. -/
theorem decode {w : List Nat} {D : Nat} (hw : ∀ a ∈ w, 0 < a)
    (hD : D%2=1) (h : (2^w.sum*D)%3^w.length = offset w%3^w.length) :
    ∃ x, x%2=1 ∧ run x w.length = (w,D) ∧ 2^w.sum*D = offset w + 3^w.length*x := by
  induction w generalizing D with
  | nil => exact ⟨D,hD,rfl,by simp [offset]⟩
  | cons a w ih =>
    rw [List.sum_cons, List.length_cons, offset] at h
    obtain ⟨E,hE,ha,he⟩ := unroll (hw a (by simp)) (by omega : 0 < D) h
    obtain ⟨x,hx,hr,hh⟩ := ih (fun i hi => hw i (by simp [hi])) hE he
    refine ⟨x,hx,?_,?_⟩
    · rw [List.length_cons, run, hr]
      simp only [← ha, strip_odd hD a]
    · rw [List.sum_cons, Nat.add_comm a, Nat.pow_add, Nat.mul_assoc, ha,
        offset, List.length_cons, Nat.pow_succ 3]
      calc
        _ = 2^w.sum + 3*(2^w.sum*E) := by grind
        _ = _ := by rw [hh]; grind

theorem Address.decode {g k D : Nat} {w : List Nat} (h : Address g k w D) :
    ∃ x, x%2=1 ∧ run x g = (w,D) ∧ 2^w.sum*D = offset w + 3^g*x := by
  obtain ⟨rfl,hw,hD,_,_,_,he⟩ := h
  exact Collatz.Gaps.decode hw hD he

theorem Address.decode_tight {g k D : Nat} {w : List Nat} (h : Address g k w D)
    (ht : Tight g D w.sum) : ∃ x, x < g ∧ x%2=1 ∧ run x g = (w,D) := by
  obtain ⟨x,hx,hr,he⟩ := h.decode
  refine ⟨x,?_,hx,hr⟩
  apply Nat.lt_of_mul_lt_mul_right (a := 3^g)
  rw [Nat.mul_comm x]
  exact Nat.lt_of_le_of_lt (by rw [he]; omega) ht.1

theorem Address.decode_bin {g k D : Nat} {w : List Nat} (h : Address g k w D)
    (ht : Bin g k w.sum) : ∃ x, x < 3*g ∧ x%2=1 ∧ run x g = (w,D) := by
  obtain ⟨x,hx,hr,he⟩ := h.decode
  refine ⟨x,?_,hx,hr⟩
  apply Nat.lt_of_mul_lt_mul_right (a := 3^g)
  calc
    _ ≤ 2^w.sum * D := by rw [he, Nat.mul_comm x]; omega
    _ ≤ 2^w.sum * (3*3^k) := Nat.mul_le_mul_left _ (Nat.le_of_lt h.2.2.2.2.1)
    _ = 3*(2^w.sum * 3^k) := by ac_rfl
    _ < 3*(g*3^g) := Nat.mul_lt_mul_of_pos_left ht.1 (by decide)
    _ = _ := by ac_rfl

end Collatz.Gaps
