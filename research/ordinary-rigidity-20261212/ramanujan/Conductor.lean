import Std
/-!
Exact orthogonality on a common subdivision of the two periodic step functions
in CONDUCTORS.md. Only integer coefficients are needed after clearing the
finite averages for an indicator. The hypotheses allow different tests.

Averages, the small adjacent-variation bound, and passage to the asymptotic
estimate are in the written proof.
-/

namespace OrdinaryConductor

def rows (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n + 1 => rows f n + f n

def Period (f : Nat → Int) (n : Nat) := ∀ x, f (x+n) = f x

theorem rows_add (f g : Nat → Int) (n : Nat) :
    rows (fun i => f i + g i) n = rows f n + rows g n := by
  induction n with
  | zero => simp [rows]
  | succ n ih => simp only [rows, ih]; omega

theorem rows_mul (f : Nat → Int) (n : Nat) (c : Int) :
    rows (fun i => f i * c) n = rows f n * c := by
  induction n with
  | zero => simp [rows]
  | succ n ih => simp only [rows, ih, Int.add_mul]

theorem rows_const (c : Int) (n : Nat) :
    rows (fun _ => c) n = (n : Int) * c := by
  induction n with
  | zero => simp [rows]
  | succ n ih => rw [rows, ih]; simp [Int.add_mul]

theorem rows_exchange (f : Nat → Nat → Int) (n m : Nat) :
    rows (fun i => rows (f i) m) n =
      rows (fun j => rows (fun i => f i j) n) m := by
  induction n with
  | zero => simp [rows, rows_const]
  | succ n ih =>
    rw [rows, ih]
    simp only [rows, rows_add]

theorem Period.repeat {f : Nat → Int} {n : Nat} (hf : Period f n) (k : Nat) :
    Period f (n*k) := by
  intro x
  induction k with
  | zero => simp
  | succ k ih => rw [Nat.mul_succ, ← Nat.add_assoc, hf, ih]

theorem Period.gcd {f : Nat → Int} {m n : Nat} (hm : Period f m) (hn : Period f n) :
    Period f (Nat.gcd m n) := by
  induction m, n using Nat.gcd.induction with
  | H0 n => simpa using hn
  | H1 m n _ ih =>
    rw [Nat.gcd_rec]
    apply ih _ hm
    intro x
    rw [← hm.repeat (n / m) (x + n % m), Nat.add_assoc, Nat.mod_add_div, hn]

theorem Period.shift {f : Nat → Int} {n : Nat} (hf : Period f n) (k : Nat) :
    rows (fun i => f (i+k)) n = rows f n := by
  have telescope (m s : Nat) :
      rows (fun i => f (i+(s+1))) m + f s =
        rows (fun i => f (i+s)) m + f (s+m) := by
    induction m with
    | zero => simp [rows]
    | succ m ih =>
      simp only [rows]
      rw [show m+s = s+m by omega,
          show m+(s+1) = s+(m+1) by omega]
      omega
  induction k with
  | zero => simp
  | succ k ih =>
    have eq := telescope n k
    rw [hf, ih] at eq
    omega

/-- A shift of the summation variable by one short block fixes the second
factor. It rotates the first by a unit. The Euclidean algorithm recovers
a one-block period of the correlation, without any choice of inverse. -/
theorem orthogonal {d u a b : Nat} {f g : Nat → Int}
    (hd : 0 < d) (hda : d ∣ a) (hb : Nat.Coprime b d)
    (hf : Period f (d*u)) (hg : Period g (d*u))
    (hz : ∀ x, rows (fun j => f (x+j*u)) d = 0) :
    rows (fun i => f (b*i) * g (a*i)) (d*u) = 0 := by
  let c (j : Nat) := rows (fun i => f (b*i+j*u) * g (a*i)) (d*u)
  have per (j : Nat) : Period (fun i => f (b*i+j*u) * g (a*i)) (d*u) := by
    intro i
    simp only [Nat.mul_add]
    rw [Nat.add_right_comm, Nat.mul_comm b (d*u), hf.repeat b,
        Nat.mul_comm a (d*u), hg.repeat a]
  have cd : Period c d := by
    intro j
    unfold c
    simp only [Nat.add_mul, ← Nat.add_assoc, hf _]
  have cb : Period c b := by
    intro j
    unfold c
    rw [← (per j).shift u]
    obtain ⟨v, hv⟩ := hda
    have gu (i : Nat) : g (a*(i+u)) = g (a*i) := by
      rw [Nat.mul_add, show a*u = (d*u)*v by rw [hv, Nat.mul_right_comm],
          hg.repeat v]
    simp only [gu]
    congr 1
    funext i
    rw [Nat.mul_add, Nat.add_mul, ← Nat.add_assoc, Nat.add_right_comm (b*i)]
  have co : Period c 1 := by
    have h := cb.gcd cd
    rw [show Nat.gcd b d = 1 from hb] at h
    exact h
  have ck (j : Nat) : c j = c 0 := by
    simpa using (co.repeat j) 0
  have total : rows c d = 0 := by
    unfold c
    rw [rows_exchange (fun j i => f (b*i+j*u) * g (a*i))]
    simp only [rows_mul, hz, Int.zero_mul, rows_const, Int.mul_zero]
  rw [show c = fun _ => c 0 from funext ck, rows_const, Int.mul_eq_zero] at total
  rcases total with h|h
  · omega
  · simpa [c] using h


/-- A fine integer-grid displacement of a coarse cell is exact. -/
theorem fine_period {q : Nat} {f : Nat → Int} (hf : Period f q)
    {c : Nat} (hc : 0 < c) : Period (fun i => f (i/c)) (q*c) := by
  intro i
  dsimp only
  rw [Nat.add_mul_div_right i q hc, hf]

theorem fine_zero {d u : Nat} {f : Nat → Int}
    (hz : ∀ x, rows (fun j => f (x+j*u)) d = 0)
    {c : Nat} (hc : 0 < c) :
    ∀ x, rows (fun j => f ((x+j*(u*c))/c)) d = 0 := by
  intro x
  simp only [← Nat.mul_assoc, Nat.add_mul_div_right _ _ hc, hz]

/-- After t = n/B, the values of f(floor t) and g(floor (At/B))
on a complete period of length qB are sampled on qB² cells. -/
theorem ternary_grid (i j h u : Nat) (hi : h ≤ i) {f g : Nat → Int}
    (hf : Period f (3^h*u)) (hg : Period g (3^h*u))
    (hz : ∀ x, rows (fun r => f (x+r*u)) (3^h) = 0) :
    let A := 3^i
    let B := 2^j
    let C := B*B
    rows (fun n => f (B*n/C) * g (A*n/C)) ((3^h*u)*C) = 0 := by
  dsimp only
  have hc : 0 < 2^j * 2^j := Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide))
  have hco : Nat.Coprime (2^j) (3^h) := Nat.Coprime.pow j h (by decide)
  have hf' := fine_period hf hc
  have hg' := fine_period hg hc
  rw [Nat.mul_assoc (3^h)] at hf' hg' ⊢
  exact orthogonal (Nat.pow_pos (by decide)) (Nat.pow_dvd_pow 3 hi) hco
    hf' hg' (fine_zero hz hc)

theorem binary_grid (i j h u : Nat) (hj : h ≤ j) {f g : Nat → Int}
    (hf : Period f (2^h*u)) (hg : Period g (2^h*u))
    (hz : ∀ x, rows (fun r => g (x+r*u)) (2^h) = 0) :
    let A := 3^i
    let B := 2^j
    let C := B*B
    rows (fun n => f (B*n/C) * g (A*n/C)) ((2^h*u)*C) = 0 := by
  dsimp only
  have hc : 0 < 2^j * 2^j := Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide))
  have hco : Nat.Coprime (3^i) (2^h) := Nat.Coprime.pow i h (by decide)
  have hf' := fine_period hf hc
  have hg' := fine_period hg hc
  rw [Nat.mul_assoc (2^h)] at hf' hg' ⊢
  simp only [Int.mul_comm (f _) (g _)]
  exact orthogonal (Nat.pow_pos (by decide)) (Nat.pow_dvd_pow 2 hj) hco
    hg' hf' (fine_zero hz hc)

def coarse (f : Nat → Int) (d u x : Nat) : Int :=
  rows (fun i => f (x+i*u)) d

def centered (f : Nat → Int) (d u x : Nat) : Int :=
  f x * (d : Int) - coarse f d u x

theorem coarse_period {f : Nat → Int} {d u : Nat} (hf : Period f (d*u)) :
    Period (coarse f d u) u := by
  intro x
  have gp : Period (fun i => f (x+i*u)) d := by
    intro i
    simp only [Nat.add_mul, ← Nat.add_assoc, hf _]
  unfold coarse
  rw [← gp.shift 1]
  congr 1
  funext i
  rw [Nat.add_mul, Nat.one_mul, ← Nat.add_assoc, Nat.add_right_comm]

theorem centered_period {f : Nat → Int} {d u : Nat} (hf : Period f (d*u)) :
    Period (centered f d u) (d*u) := by
  intro x
  have e := (coarse_period hf).repeat d x
  rw [Nat.mul_comm u d] at e
  unfold centered
  rw [hf, e]

theorem centered_zero {f : Nat → Int} {d u : Nat} (hf : Period f (d*u)) (x : Nat) :
    rows (fun i => centered f d u (x+i*u)) d = 0 := by
  have e (i : Nat) : coarse f d u (x+i*u) = coarse f d u x := by
    rw [Nat.mul_comm i u, (coarse_period hf).repeat i]
  simp only [centered, e, Int.sub_eq_add_neg, rows_add, rows_mul, rows_const]
  unfold coarse
  rw [Int.mul_neg, Int.mul_comm (d : Int)]
  omega

#print axioms ternary_grid
#print axioms binary_grid
#print axioms centered_period
#print axioms centered_zero

end OrdinaryConductor
