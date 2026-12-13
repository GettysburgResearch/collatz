import Grid

/-!
For d dividing 2^n-3^k, lift the n-step return on the grid of
numerators to an integer column and a natural-number row.
-/
namespace TraceGrid

structure Columns (d : ℕ) where
  u : ℤ → ℕ
  lt : ∀ i, u i < d
  next : ∀ i, u (i + 1) ≡ 3 * u i [MOD d]

variable {d n k : ℕ}

theorem Columns.shift (c : Columns d) (i : ℤ) (a : ℕ) :
    c.u (i + a) ≡ 3^a * c.u i [MOD d] := by
  induction a with
  | zero => simp [Nat.ModEq]
  | succ a ih =>
    rw [show i + ((a+1 : ℕ) : ℤ) = i + a + 1 by omega, pow_succ', mul_assoc]
    exact (c.next _).trans (ih.mul_left _)

def value (c : Columns d) (p : ℤ × ℕ) := c.u p.1 + d*p.2

def lift (c : Columns d) (n k : ℕ) (p : ℤ × ℕ) : ℤ × ℕ :=
  (p.1 + grade d (value c p) n - k, pos d (value c p) n / d)

theorem rep (c : Columns d) (p : ℤ × ℕ) : value c p ≡ c.u p.1 [MOD d] := by
  simp [value, Nat.ModEq]

theorem liftColumn (c : Columns d) (p : ℤ × ℕ)
    (hd : d % 2 = 1) (h3 : Nat.Coprime d 3)
    (hdet : 2^n ≡ 3^k [MOD d]) :
    pos d (value c p) n ≡ c.u (lift c n k p).1 [MOD d] := by
  let x := value c p
  let j := (lift c n k p).1
  have h : j + (k : ℤ) = p.1 + grade d x n := by
    unfold j lift x
    exact sub_add_cancel _ _
  apply Nat.ModEq.cancel_left_of_coprime (h3.pow_right k)
  apply (hdet.symm.mul_right _).trans
  apply (residue d x n hd).trans
  apply ((rep c p).mul_left _).trans
  apply (c.shift p.1 (grade d x n)).symm.trans
  rw [← h]
  exact c.shift j k

theorem liftExact (c : Columns d) (p : ℤ × ℕ)
    (hd : d % 2 = 1) (h3 : Nat.Coprime d 3)
    (hdet : 2^n ≡ 3^k [MOD d]) :
    value c (lift c n k p) = pos d (value c p) n := by
  have h := liftColumn c p hd h3 hdet
  unfold Nat.ModEq at h
  rw [Nat.mod_eq_of_lt (c.lt _)] at h
  change c.u (lift c n k p).1 + d * (pos d (value c p) n / d) = _
  rw [← h]
  exact Nat.mod_add_div _ _

theorem liftFixed (c : Columns d) (p : ℤ × ℕ)
    (hd : d % 2 = 1) (h3 : Nat.Coprime d 3)
    (hdet : 2^n ≡ 3^k [MOD d]) :
    lift c n k p = p ↔ pos d (value c p) n = value c p ∧ grade d (value c p) n = k := by
  have he := liftExact c p hd h3 hdet
  constructor
  · intro h
    rw [h] at he
    refine ⟨he.symm, ?_⟩
    have hi := congrArg Prod.fst h
    simp only [lift] at hi
    omega
  · rintro ⟨hv, hg⟩
    have hi : (lift c n k p).1 = p.1 := by simp [lift, hg]
    rw [hv] at he
    unfold value at he
    rw [hi] at he
    have hp : d > 0 := by omega
    exact Prod.ext hi (Nat.eq_of_mul_eq_mul_left hp (Nat.add_left_cancel he))

#print axioms liftColumn
#print axioms liftExact
#print axioms liftFixed
end TraceGrid
