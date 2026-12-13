import Std

/-! Finite kernels from RANK_BINS.md. The hypotheses on the cycle,
the analytic estimates and their asymptotic use are written arguments. -/
namespace RankBins

/-- For an integer k, the dyadic band and fractional rank of k^p
give an exact split. The same statement at k^p determines the bin. -/
theorem split (k p : Nat) (hk : k ≠ 0) (hp : p ≠ 0) :
    let d := k.log2
    let u := (k^p).log2
    let m := u - p*d
    m < p ∧ u = p*d+m ∧
      (2^d)^p * 2^m ≤ k^p ∧ k^p < (2^d)^p * 2^(m+1) ∧
      m = u % p := by
  dsimp
  have hn : k^p ≠ 0 := Nat.ne_of_gt (Nat.pow_pos (Nat.pos_of_ne_zero hk))
  have h1 := Nat.pow_le_pow_left (Nat.log2_self_le hk) p
  have h2 := Nat.pow_lt_pow_left (Nat.lt_log2_self (n := k)) hp
  rw [← Nat.pow_mul, Nat.mul_comm k.log2] at h1
  rw [← Nat.pow_mul, Nat.mul_comm _ p, Nat.mul_add, Nat.mul_one] at h2
  have h3 : p * k.log2 ≤ (k^p).log2 := by
    apply Nat.le_of_not_gt
    intro e
    exact (Nat.not_lt_of_ge h1) ((Nat.log2_lt hn).mp e)
  have h4 := (Nat.log2_lt hn).mpr h2
  refine ⟨by omega, by omega, ?_, ?_, ?_⟩
  · rw [← Nat.pow_mul, Nat.mul_comm k.log2, ← Nat.pow_add,
      Nat.add_sub_of_le h3]
    exact Nat.log2_self_le hn
  · rw [← Nat.pow_mul, Nat.mul_comm k.log2, ← Nat.pow_add, ← Nat.add_assoc,
      Nat.add_sub_of_le h3]
    exact Nat.lt_log2_self
  · have hr : (k^p).log2 - p*k.log2 < p := by omega
    conv => rhs; lhs; rw [← Nat.sub_add_cancel h3]
    rw [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hr]

/-- All bounds use only integer powers. After dividing by the middle
scale (2^u)^p, b gives the cell for the p-th power of k^p/2^u. -/
theorem cell (k p : Nat) (hk : k ≠ 0) (hp : p ≠ 0) :
    let u := (k^p).log2
    let b := (k^(p*p)).log2 % p
    b < p ∧ (2^u)^p * 2^b ≤ (k^p)^p ∧ (k^p)^p < (2^u)^p * 2^(b+1) := by
  have hn : k^p ≠ 0 := Nat.ne_of_gt (Nat.pow_pos (Nat.pos_of_ne_zero hk))
  have ⟨ht, _, hl, hu, he⟩ := split (k^p) p hn hp
  dsimp
  rw [Nat.pow_mul, ← he]
  exact ⟨ht, hl, hu⟩

/-- The one-list summation by parts identity over integer components.
Apply to four component products for Gaussian integer inputs. -/
def total : List (Int × Int) → Int
  | [] => 0
  | (x,y) :: tail => x*y + total tail

def byParts (acc v : Int) : List (Int × Int) → Int
  | [] => acc*v
  | (x,y) :: tail => acc*(v-y) + byParts (acc+x) y tail

theorem abel (l : List (Int × Int)) (acc v : Int) :
    byParts acc v l = acc*v + total l := by
  induction l generalizing acc v with
  | nil => simp [byParts, total]
  | cons a tail ih =>
    rcases a with ⟨x,y⟩
    rw [byParts, ih, total]
    grind

def squares : List Int → Int
  | [] => 0
  | x :: xs => x^2 + squares xs

private theorem variance (l : List Int) (x : Int) :
    0 ≤ (l.length : Int)*x^2 - 2*x*l.sum + squares l := by
  induction l with
  | nil => simp [squares]
  | cons y tail ih =>
    have h := Int.sq_nonneg (x-y)
    simp only [squares, List.length_cons, Int.natCast_add, Int.natCast_one,
      List.sum_cons]
    grind

private theorem meanSq (l : List Int) :
    l.sum^2 ≤ (l.length : Int)*squares l := by
  induction l with
  | nil => simp [squares]
  | cons y tail ih =>
    have h := variance tail y
    simp only [squares, List.length_cons, Int.natCast_add, Int.natCast_one,
      List.sum_cons]
    grind

/-- The permutation comparison after clearing denominators.
The sum over distinct ordered indices is sum^2 minus the diagonal.
Its mean does not exceed the squared population mean. -/
theorem pair (l : List Int) :
    (l.length : Int)*(l.sum^2 - squares l) ≤ ((l.length : Int)-1)*l.sum^2 := by
  have h := meanSq l
  grind

/-- Exponent arithmetic for a ≤ .52225, lambda ≤ .2284, beta = 2.14
or 2.90, with scaled natural-number parameters. -/
theorem margins (a L scale : Nat) (hs : 0 < scale)
    (ha : 100000*a ≤ 52225*scale) (hl : 10000*L ≤ 2284*scale) :
    1000*scale + 2140*a + 22*scale < 2140*scale ∧
    4280*L + 22*scale < 1000*scale ∧
    1000*scale + 2900*a + 385*scale < 2900*scale ∧
    1000*scale + 2900*a + 15*scale < 2530*scale := by
  omega

#print axioms split
#print axioms cell
#print axioms abel
#print axioms pair
#print axioms margins
end RankBins
