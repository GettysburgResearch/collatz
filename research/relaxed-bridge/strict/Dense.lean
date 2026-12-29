import Std

namespace CapThree

-- Collapse equal-width boxes on the normalized mantissa of each power of 3.
private theorem collide (n : Nat) (f : Nat → Nat) (hf : ∀ i, f i < n) :
    ∃ i j : Nat, i < j ∧ f i = f j := by
  induction n generalizing f with
  | zero => exact False.elim (Nat.not_lt_zero _ (hf 0))
  | succ n ih =>
    by_cases e : ∃ i, f (i+1) = f 0
    · obtain ⟨i, h⟩ := e
      exact ⟨0, i+1, Nat.succ_pos i, h.symm⟩
    have hn (i : Nat) : f (i+1) ≠ f 0 := fun h => e ⟨i,h⟩
    let g := fun i => if f (i+1) = n then f 0 else f (i+1)
    have hg (i : Nat) : g i < n := by
      have := hf 0
      have := hf (i+1)
      have := hn i
      unfold g
      split <;> omega
    obtain ⟨i,j,hij,he⟩ := ih g hg
    refine ⟨i+1,j+1,Nat.succ_lt_succ hij,?_⟩
    have := hn i
    have := hn j
    unfold g at he
    split at he <;> split at he <;> omega

private theorem sameBox {l h x y z w : Nat}
    (hlh : l < h) (hy : 0 < y) (hw : 0 < w) (hwz : w ≤ z)
    (eq : l*x/y = l*z/w) : l * (x*w) < h * (z*y) := by
  have bound : (l*x/y + 1)*w ≤ h*z := by
    rw [eq, Nat.succ_mul]
    calc
      _ ≤ l*z + z := Nat.add_le_add (Nat.div_mul_le_self _ _) hwz
      _ = (l+1)*z := (Nat.succ_mul _ _).symm
      _ ≤ h*z := Nat.mul_le_mul_right _ hlh
  calc
    _ = (l*x)*w := by rw [Nat.mul_assoc]
    _ < (y*(l*x/y+1))*w := Nat.mul_lt_mul_of_pos_right (Nat.lt_mul_div_succ _ hy) hw
    _ = ((l*x/y+1)*w)*y := by ac_rfl
    _ ≤ (h*z)*y := Nat.mul_le_mul_right _ bound
    _ = _ := by ac_rfl

private theorem close (l h : Nat) (hl : 0 < l) (hlh : l < h) :
    ∃ s r : Nat, 3^s ≠ 2^r ∧ l*3^s < h*2^r ∧ l*2^r < h*3^s := by
  let m := fun i : Nat => (3^i).log2
  let f := fun i => l * 3^i / 2^(m i)
  have p (i : Nat) : 0 < 3^i := Nat.pow_pos (by decide)
  have q (i : Nat) : 0 < 2^(m i) := Nat.pow_pos (by decide)
  have lo (i : Nat) : 2^(m i) ≤ 3^i := Nat.log2_self_le (Nat.ne_of_gt (p i))
  have hf (i : Nat) : f i < 2*l := by
    apply (Nat.div_lt_iff_lt_mul (q i)).mpr
    have upper : 3^i < 2^(m i + 1) := Nat.lt_log2_self
    calc
      _ < l * 2^(m i + 1) := Nat.mul_lt_mul_of_pos_left upper hl
      _ = _ := by rw [Nat.pow_succ]; ac_rfl
  obtain ⟨i,j,hij,e⟩ := collide (2*l) f hf
  have hmi : m i ≤ m j :=
    (Nat.le_log2 (Nat.ne_of_gt (p j))).mpr
      (Nat.le_trans (lo i) (Nat.pow_le_pow_right (by decide) (Nat.le_of_lt hij)))
  let s := j-i
  let r := m j - m i
  have eq3 : 3^j = 3^i * 3^s := by
    rw [← Nat.pow_add, Nat.add_sub_of_le (Nat.le_of_lt hij)]
  have eq2 : 2^(m j) = 2^(m i) * 2^r := by
    rw [← Nat.pow_add, Nat.add_sub_of_le hmi]
  have ab : (3^i*2^(m i))*(l*3^s) < (3^i*2^(m i))*(h*2^r) := by
    have t := sameBox hlh (q j) (q i) (lo i) e.symm
    rw [eq3,eq2] at t
    simpa only [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc] using t
  have ba : (3^i*2^(m i))*(l*2^r) < (3^i*2^(m i))*(h*3^s) := by
    have t := sameBox hlh (q i) (q j) (lo j) e
    rw [eq3,eq2] at t
    simpa only [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc] using t
  refine ⟨s,r,?_,Nat.lt_of_mul_lt_mul_left ab,Nat.lt_of_mul_lt_mul_left ba⟩
  have hs : 0 < s := Nat.sub_pos_of_lt hij
  intro H
  rcases Nat.eq_zero_or_pos r with hr | hr
  · rw [hr, Nat.pow_zero] at H
    have := Nat.le_self_pow (Nat.ne_of_gt hs) 3
    omega
  · have t := congrArg (· % 2) H
    change 3^s % 2 = 2^r % 2 at t
    rw [Nat.pow_mod 3, Nat.pow_mod 2] at t
    simp [Nat.zero_pow hr] at t

-- Bernoulli's inequality in integer form.
private theorem boost (a b n : Nat) (hab : a < b) :
    (a+n)*a^n ≤ a*b^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have lo := Nat.pow_le_pow_left (Nat.le_of_lt hab) n
    calc
      _ = ((a+n)*a^n + a^n)*a := by
        rw [Nat.pow_succ, ← Nat.mul_assoc, ← Nat.add_assoc, Nat.succ_mul]
      _ ≤ (a*b^n + b^n)*a := Nat.mul_le_mul_right a (Nat.add_le_add ih lo)
      _ = (a+1) * b^n * a := by rw [Nat.succ_mul]
      _ ≤ b * b^n * a := Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ hab)
      _ = _ := by rw [Nat.pow_succ]; ac_rfl

private theorem crossing {a b d n : Nat}
    (ha : 0 < a) (hab : a < b) (hd : 0 < d) (hdn : d ≤ n) :
    ∃ k : Nat, d*b^k ≤ n*a^k ∧ n*a^(k+1) < d*b^(k+1) := by
  apply Classical.byContradiction
  intro bad
  have all (k : Nat) : d*b^k ≤ n*a^k := by
    induction k with
    | zero => simpa using hdn
    | succ k ih =>
      exact Nat.le_of_not_lt (fun h => bad ⟨k,ih,h⟩)
  let k := a*n
  have upper : b^k ≤ n*a^k := by
    have t : 1*b^k ≤ d*b^k := Nat.mul_le_mul_right _ hd
    rw [Nat.one_mul] at t
    exact Nat.le_trans t (all k)
  have t := Nat.le_trans (boost a b k hab) (Nat.mul_le_mul_left a upper)
  rw [← Nat.mul_assoc] at t
  have z := Nat.le_of_mul_le_mul_right t (Nat.pow_pos ha)
  unfold k at z
  omega

theorem dense (l h d : Nat) (hl : 0 < l) (hlh : l < h) (hd : 0 < d) :
    ∃ a b : Nat, l * 3^a < d * 2^b ∧ d * 2^b < h * 3^a := by
  obtain ⟨s,r,ne,small3,small2⟩ := close l h hl hlh
  have p (i : Nat) : 0 < 3^i := Nat.pow_pos (by decide)
  have q (i : Nat) : 0 < 2^i := Nat.pow_pos (by decide)
  rcases Nat.lt_or_ge (3^s) (2^r) with lt | ge
  · have lo : d ≤ l*3^d := by
      have v := Nat.le_trans (Nat.le_of_lt (Nat.lt_two_pow_self (n := d)))
        (Nat.pow_le_pow_left (show 2 ≤ 3 by decide) d)
      simpa using (Nat.mul_le_mul hl v : 1*d ≤ l*3^d)
    obtain ⟨k,hk,hk'⟩ := crossing (p s) lt hd lo
    refine ⟨d+s*(k+1),r*(k+1),?_,?_⟩
    · rw [Nat.pow_add, Nat.pow_mul, Nat.pow_mul 2, ← Nat.mul_assoc]
      exact hk'
    · calc
        _ = d*(2^r)^k*2^r := by rw [Nat.pow_mul, Nat.pow_succ, Nat.mul_assoc]
        _ ≤ l*3^d*(3^s)^k*2^r := Nat.mul_le_mul_right _ hk
        _ = (3^d*(3^s)^k)*(l*2^r) := by ac_rfl
        _ < (3^d*(3^s)^k)*(h*3^s) :=
          Nat.mul_lt_mul_of_pos_left small2 (Nat.mul_pos (p d) (Nat.pow_pos (p s)))
        _ = _ := by rw [Nat.pow_add, Nat.pow_mul, Nat.pow_succ]; ac_rfl
  · have gt : 2^r < 3^s := Nat.lt_of_le_of_ne ge (Ne.symm ne)
    have hh : 0 < h := Nat.lt_trans hl hlh
    have hi : h ≤ d*2^h := by
      simpa using (Nat.mul_le_mul hd (Nat.le_of_lt (Nat.lt_two_pow_self (n := h))) :
        1*h ≤ d*2^h)
    obtain ⟨k,hk,hk'⟩ := crossing (q r) gt hh hi
    refine ⟨s*(k+1),h+r*(k+1),?_,?_⟩
    · calc
        _ = (3^s)^k*(l*3^s) := by rw [Nat.pow_mul, Nat.pow_succ]; ac_rfl
        _ < (3^s)^k*(h*2^r) := Nat.mul_lt_mul_of_pos_left small3 (Nat.pow_pos (p s))
        _ = h*(3^s)^k*2^r := by ac_rfl
        _ ≤ d*2^h*(2^r)^k*2^r := Nat.mul_le_mul_right _ hk
        _ = _ := by rw [Nat.pow_add, Nat.pow_mul, Nat.pow_succ]; ac_rfl
    · rw [Nat.pow_add, Nat.pow_mul 2, Nat.pow_mul 3, ← Nat.mul_assoc]
      exact hk'

#print axioms CapThree.dense
end CapThree
