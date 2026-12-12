import Std

/-!
A compressed record for a cyclic parity word after cancelling a divisor.
No restriction is placed on the size of the divisor. The proof chooses
a rotation with all suffix densities at most the overall density.
-/

namespace Cancel
abbrev Word := List Bool

def wt : Word → Nat
  | [] => 0
  | b :: w => b.toNat + wt w

def C : Word → Nat
  | [] => 0
  | b :: w => b.toNat * 3 ^ wt w + 2 * C w

theorem wt_add (u v : Word) : wt (u ++ v) = wt u + wt v := by
  induction u with
  | nil => simp [wt]
  | cons b u ih => simp only [List.cons_append, wt, ih, Nat.add_assoc]

theorem C_add (u v : Word) :
    C (u ++ v) = 3 ^ wt v * C u + 2 ^ u.length * C v := by
  induction u with
  | nil => simp [C]
  | cons b u ih =>
    simp only [List.cons_append, C, wt_add, Nat.pow_add, List.length_cons, Nat.pow_succ, ih]
    grind

theorem odd_three (k : Nat) : ∃ j, 3 ^ k = 2*j+1 := by
  induction k with
  | zero => exact ⟨0,rfl⟩
  | succ k ih =>
    obtain ⟨j, hj⟩ := ih
    exact ⟨3*j+1, by rw [Nat.pow_succ,hj]; omega⟩

theorem inject (u v : Word) (len : u.length = v.length) (count : wt u = wt v) (eq : C u = C v) :
    u = v := by
  induction u generalizing v with
  | nil => simpa using len.symm
  | cons b u ih =>
    cases v with
    | nil => simp at len
    | cons a v =>
      obtain ⟨i,hi⟩ := odd_three (wt u)
      obtain ⟨j,hj⟩ := odd_three (wt v)
      simp only [List.length_cons] at len
      simp only [C] at eq
      have bit : b = a := by
        cases b <;> cases a <;> simp_all only [Bool.toNat_false, Bool.toNat_true,
          Nat.zero_mul, Nat.one_mul] <;> omega
      subst a
      simp only [wt, Nat.add_left_cancel_iff] at count
      rw [count] at eq
      rw [ih v (by omega) count (by omega)]

def cost (n h : Nat) (w : Word) : Int := (wt w : Int)*n - (w.length : Int)*h

theorem cost_add (n h : Nat) (u v : Word) :
    cost n h (u ++ v) = cost n h u + cost n h v := by
  simp only [cost, wt_add, List.length_append, Int.natCast_add, Int.add_mul]
  omega

def Low (n h : Nat) (w : Word) := ∀ a b : Word, w = a ++ b → cost n h b ≤ 0

theorem max_tail (n h : Nat) (w : Word) :
    ∃ u v, w = u ++ v ∧ ∀ a b : Word, w = a ++ b → cost n h b ≤ cost n h v := by
  induction w with
  | nil =>
    refine ⟨[],[],rfl,?_⟩
    intro a b eq
    simp at eq
    simp [eq.2]
  | cons t w ih =>
    obtain ⟨u,v,uv,bound⟩ := ih
    by_cases H : cost n h v ≤ cost n h (t::w)
    · refine ⟨[], t::w, rfl, ?_⟩
      intro a b eq
      cases a with
      | nil => simp at eq; simp [eq]
      | cons c a =>
        simp at eq
        exact Int.le_trans (bound a b eq.2) H
    · refine ⟨t::u,v, by simp [uv], ?_⟩
      intro a b eq
      cases a with
      | nil => simp at eq; subst b; omega
      | cons c a =>
        simp at eq
        exact bound a b eq.2

theorem low_cut (n h : Nat) (w : Word) (zero : cost n h w = 0) :
    ∃ u v, w = u ++ v ∧ Low n h (v ++ u) := by
  obtain ⟨u,v,eq,bound⟩ := max_tail n h w
  rw [eq, cost_add] at zero
  refine ⟨u,v,eq,?_⟩
  intro a b ab
  rcases List.append_eq_append_iff.mp ab with ⟨s,_,hs⟩|⟨s,hs,hb⟩
  · have x := bound s (b++v) (by rw [eq,hs,List.append_assoc])
    rw [cost_add] at x
    omega
  · have x := bound (u++a) s (by rw [eq,hs,List.append_assoc])
    rw [hb,cost_add]
    omega

theorem low_tail {n h : Nat} {u v : Word} (H : Low n h (u++v)) : Low n h v := by
  intro a b ha
  exact H (u++a) b (by simp [ha])

theorem density {n h : Nat} {v : Word} (H : Low n h v) : n * wt v ≤ h * v.length := by
  have x := H [] v rfl
  simp only [cost] at x
  rw [Nat.mul_comm, Nat.mul_comm h]
  exact Int.ofNat_le.mp (by simp only [Int.natCast_mul]; omega)

theorem slope {n h : Nat} (hn : 0 < n) (step : 3^h ≤ 2^n)
    (v : Word) (H : Low n h v) : 3 ^ wt v ≤ 2 ^ v.length := by
  apply Decidable.byContradiction
  intro hlt
  have bad := Nat.pow_lt_pow_left (Nat.lt_of_not_le hlt) (Nat.ne_of_gt hn)
  have c := Nat.pow_le_pow_right (by decide : 0 < 3) (density H)
  rw [Nat.mul_comm n, Nat.pow_mul, Nat.pow_mul] at c
  have d := Nat.pow_le_pow_left step v.length
  rw [← Nat.pow_mul 2, Nat.mul_comm n, Nat.pow_mul 2] at d
  omega

theorem size {n h : Nat} (hn : 0 < n) (step : 3^h ≤ 2^n)
    (v : Word) (H : Low n h v) : C v ≤ v.length * 2 ^ v.length := by
  induction v with
  | nil => simp [C]
  | cons b v ih =>
    have H' := low_tail (u := [b]) (v := v) H
    have tail := ih H'
    have s := slope hn step v H'
    simp only [C, List.length_cons, Nat.pow_succ, Nat.add_mul, Nat.one_mul, ← Nat.mul_assoc]
    cases b <;> simp only [Bool.toNat_false, Bool.toNat_true, Nat.zero_mul, Nat.one_mul] <;> omega

theorem rotate {d : Nat} {u v : Word} (co : Nat.Coprime d 2)
    (step : 3^wt (u++v) ≤ 2^(u++v).length)
    (det : d ∣ 2^(u++v).length - 3^wt (u++v)) (hit : d ∣ C (u++v)) : d ∣ C (v++u) := by
  have id : 2 ^ u.length * C (v++u) =
      3 ^ wt u * C (u++v) + (2^(u++v).length - 3^wt (u++v)) * C u := by
    have xx := Nat.sub_add_cancel step
    generalize he : 2^(u++v).length - 3^wt (u++v) = e at xx ⊢
    simp only [C_add, List.length_append, wt_add, Nat.pow_add] at xx ⊢
    have yy := congrArg (· * C u) xx
    grind
  apply (co.pow_right u.length).dvd_of_dvd_mul_left
  rw [id]
  exact Nat.dvd_add (Nat.dvd_mul_left_of_dvd hit _) (Nat.dvd_mul_right_of_dvd det _)

/-- At most one omitted block for a given prefix, weight and small quotient. -/
theorem decode {d : Nat} (hd : 0 < d) (co : Nat.Coprime d 2)
    (p u v : Word) (len : u.length = v.length) (count : wt (p++u) = wt (p++v))
    (left : d ∣ C (p++u)) (right : d ∣ C (p++v))
    (same : C u / d = C v / d) : u = v := by
  rw [wt_add, wt_add] at count
  have cv : wt u = wt v := Nat.add_left_cancel count
  rw [C_add,cv] at left
  rw [C_add] at right
  have dv : ∀ (a b : Nat), d ∣ 3 ^ wt v * C p + 2 ^ p.length * a →
      d ∣ 3 ^ wt v * C p + 2 ^ p.length * b → a / d = b / d → a ≤ b := by
    intro a b da db div
    have h := Nat.dvd_sub da db
    rw [Nat.add_sub_add_left, ← Nat.mul_sub] at h
    have z := (co.pow_right p.length).dvd_of_dvd_mul_left h
    have a1 := Nat.div_add_mod a d
    have b1 := Nat.div_add_mod b d
    rw [div] at a1
    have small := Nat.mod_lt a hd
    have z0 := Nat.dvd_iff_mod_eq_zero.mp z
    rw [Nat.mod_eq_of_lt (by omega : a-b < d)] at z0
    omega
  exact inject u v len cv (Nat.le_antisymm (dv _ _ left right same) (dv _ _ right left same.symm))

/-- The recorded prefix has density at least the overall density. -/
theorem encode (w : Word) (n h d t : Nat)
    (len : w.length = n) (count : wt w = h) (hn : 0 < n)
    (step : 3^h ≤ 2^n) (det : d ∣ 2^n - 3^h) (hit : d ∣ C w)
    (co : Nat.Coprime d 2) (ht : t ≤ n) (bits : 2^t ≤ d) :
    ∃ u v p z : Word, w = u++v ∧ v++u = p++z ∧
      p.length = n-t ∧ z.length = t ∧ h * p.length ≤ n * wt p ∧
      C z / d ≤ t ∧ wt (p++z) = h ∧ d ∣ C (p++z) := by
  have zero : cost n h w = 0 := by simp [cost,count,len, Int.mul_comm]
  obtain ⟨u,v,eq,H⟩ := low_cut n h w zero
  have dv : d ∣ C (v++u) := by
    subst w
    rw [← len, ← count] at step det
    exact rotate co step det hit
  have l : (v++u).length = n := by
    rw [eq, List.length_append] at len
    rw [List.length_append, Nat.add_comm, len]
  have c : wt (v++u) = h := by
    rw [eq,wt_add] at count
    rw [wt_add, Nat.add_comm,count]
  let p := (v++u).take (n-t)
  let z := (v++u).drop (n-t)
  have split : v++u = p++z := (List.take_append_drop ..).symm
  have pl : p.length = n-t := by simp [p,l]
  have zl : z.length = t := by simp [z,l]; omega
  rw [split] at dv c H l
  have S := low_tail H
  refine ⟨u,v,p,z,eq,split,pl,zl,?_,?_,c,dv⟩
  · have h1 := density S
    rw [wt_add] at c
    rw [List.length_append] at l
    have hh : n * (wt p + wt z) = h * (p.length + z.length) := by rw [c,l,Nat.mul_comm]
    rw [Nat.mul_add, Nat.mul_add] at hh
    omega
  · apply Nat.div_le_of_le_mul
    have h1 := size hn step z S
    rw [zl] at h1
    rw [Nat.mul_comm d]
    exact Nat.le_trans h1 (Nat.mul_le_mul_left _ bits)

#print axioms encode
#print axioms decode
end Cancel
