import Std

/-!
A binary-source estimate for the rare-event calculation in §2.
An early event is periodic on s bits. The smaller event may depend on
the whole sample, including the latter l steps being tested.
We control the centered block count at either x or x+1 without
a logarithmic loss for a large block.
-/

namespace Pointwise63.Rigidity

def rows (n : Nat) (f : Nat → Nat) : Nat :=
  match n with
  | 0 => 0
  | i+1 => rows i f + f i

theorem rows_add (n : Nat) (f g : Nat → Nat) :
    rows n (fun i => f i + g i) = rows n f + rows n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [rows,ih]; omega

theorem rows_mul (n k : Nat) (f : Nat → Nat) :
    rows n (fun i => k * f i) = k * rows n f := by
  induction n with
  | zero => simp [rows]
  | succ n ih => simp [rows,ih,Nat.mul_add]

theorem rows_le (n : Nat) (f g : Nat → Nat) (h : ∀ i, f i ≤ g i) :
    rows n f ≤ rows n g := by
  induction n with
  | zero => exact Nat.le_refl _
  | succ n ih => exact Nat.add_le_add ih (h n)

theorem rows_eq (n : Nat) {f g : Nat → Nat} (h : ∀ i, f i = g i) :
    rows n f = rows n g := by rw [funext h]

theorem rows_shift (n m : Nat) (f : Nat → Nat) :
    rows (n+m) f = rows n f + rows m (fun i => f (n+i)) := by
  induction m with
  | zero => simp [rows]
  | succ m ih => rw [← Nat.add_assoc,rows,ih]; simp [rows,Nat.add_assoc]

theorem rows_halves (k : Nat) (f : Nat → Nat) :
    rows (2^(k+1)) f = rows (2^k) (fun i => f i + f (2^k+i)) := by
  rw [Nat.pow_succ, Nat.mul_two, rows_shift, rows_add]

theorem doubled_product (x y : Nat) : 2*x*y ≤ x*x + y*y := by
  rcases Nat.le_total x y with h | h
  · obtain ⟨u,rfl⟩ := Nat.exists_eq_add_of_le h
    grind
  · obtain ⟨u,rfl⟩ := Nat.exists_eq_add_of_le h
    grind

theorem weighted_cauchy (n : Nat) (a b d : Nat → Nat)
    (sub : ∀ i, a i ≤ b i) :
    (rows n (fun i => a i * d i))^2 ≤
    rows n a * rows n (fun i => b i * (d i * d i)) := by
  let S := rows n (fun i => a i * d i)
  let U := rows n a
  let V := rows n (fun i => b i * (d i * d i))
  have base (x : Nat) : 2*x*S ≤ x*x*U + V := by
    have p := rows_le n
      (fun i => 2*x*(a i*d i))
      (fun i => x*x*a i + b i*(d i*d i))
      (fun i => by
        have r := Nat.mul_le_mul_left (a i) (doubled_product x (d i))
        have q := Nat.mul_le_mul_right (d i*d i) (sub i)
        grind)
    rw [rows_mul,rows_add,rows_mul] at p
    exact p
  have p := rows_le n
    (fun i => 2*S*(a i * d i))
    (fun i => U*(b i*(d i*d i)) + V*a i)
    (fun i => by
      have r := Nat.mul_le_mul_left (a i) (base (d i))
      have q := Nat.mul_le_mul_left U (Nat.mul_le_mul_right (d i*d i) (sub i))
      grind)
  rw [rows_mul,rows_add,rows_mul,rows_mul] at p
  change 2*S*S ≤ U*V + V*U at p
  change S^2 ≤ U*V
  grind

def T (x : Nat) := if x%2 = 0 then x/2 else (3*x+1)/2
def Y (n x : Nat) : Nat := match n with
  | 0 => x
  | i+1 => T (Y i x)

theorem T_lift (x k : Nat) :
    T (x+2*k) = T x + (if x%2 = 0 then k else 3*k) := by
  unfold T
  split <;> split <;> omega

theorem lift (n x k : Nat) :
    ∃ b, b%2 = k%2 ∧ Y n (x+2^n*k) = Y n x + b := by
  induction n generalizing x k with
  | zero => exact ⟨k,rfl,by simp [Y]⟩
  | succ n ih =>
    have commute (i z : Nat) : Y i (T z) = T (Y i z) := by
      induction i with
      | zero => rfl
      | succ i ind => simp [Y,ind]
    have h : T (x+2^(n+1)*k) =
        T x + 2^n*(if x%2 = 0 then k else 3*k) := by
      rw [Nat.pow_succ',Nat.mul_assoc,T_lift]
      split <;> grind
    change ∃ b, b%2 = k%2 ∧ T (Y n (x+2^(n+1)*k)) = T (Y n x) + b
    rw [← commute,← commute,h]
    obtain ⟨b, hb, eq⟩ := ih (T x) (if x%2 = 0 then k else 3*k)
    exact ⟨b,by split at hb <;> omega,eq⟩


def bit (i x : Nat) : Int := if Y i x % 2 = 0 then -1 else 1

theorem bit_stable (i n x : Nat) (h : i < n) :
    bit i (x+2^n) = bit i x := by
  obtain ⟨u,hu⟩ := Nat.exists_eq_add_of_le h
  rw [show n = i+(u+1) by omega, Nat.pow_add]
  obtain ⟨b,hb,e⟩ := lift i x (2^(u+1))
  rw [Nat.pow_succ] at hb
  simp only [bit,e]
  split <;> split <;> omega

theorem bit_change (n x : Nat) :
    bit n (x+2^n) = -bit n x := by
  obtain ⟨b,hb,e⟩ := lift n x 1
  rw [Nat.mul_one] at e
  simp only [bit,e]
  split <;> split <;> omega

def Z (s l x : Nat) : Int := match l with
  | 0 => 0
  | i+1 => Z s i x + bit (s+i) x

theorem Z_stable (s l n x : Nat) (h : s+l ≤ n) :
    Z s l (x+2^n) = Z s l x := by
  induction l with
  | zero => rfl
  | succ l ih =>
    rw [Z,Z,ih (by omega),bit_stable _ n x (by omega)]

def sq (z : Int) : Nat := z.natAbs*z.natAbs

theorem signed_increment (z b : Int) (h : b=1 ∨ b= -1) :
    sq (z+b) + sq (z + -b) = 2*sq z + 2 := by
  suffices e : (↑(sq (z+b) + sq (z + -b)) : Int) = ↑(2*sq z + 2) by omega
  simp only [Int.natCast_add,Int.natCast_mul,sq,Int.natAbs_mul_self']
  rcases h with h | h <;> rw [h] <;> grind

theorem Z_pair (s l x : Nat) :
    sq (Z s (l+1) x) + sq (Z s (l+1) (x+2^(s+l))) =
      2*sq (Z s l x) + 2 := by
  rw [Z,Z,Z_stable s l (s+l) x (by omega),bit_change]
  exact signed_increment _ _ (by unfold bit; split <;> omega)

def Prefix (s : Nat) (b : Nat → Nat) :=
  ∀ i x, s ≤ i → b (x+2^i) = b x

theorem rows_twice (k : Nat) (f : Nat → Nat)
    (p : ∀ i, f (i+2^k) = f i) :
    rows (2^(k+1)) f = 2 * rows (2^k) f := by
  rw [rows_halves,← rows_mul]
  apply rows_eq
  intro i
  rw [Nat.add_comm (2^k),p,Nat.two_mul]

theorem variance (s l h : Nat) (b : Nat → Nat) (p : Prefix s b) :
    rows (2^(s+l)) (fun i => b i * sq (Z s l (i+h))) =
        l * rows (2^(s+l)) b := by
  induction l with
  | zero =>
    simp only [Z,sq,Int.natAbs_zero,Nat.zero_mul,Nat.mul_zero]
    have e := rows_mul (2^(s+0)) 0 b
    simpa using e
  | succ l ih =>
    rw [← Nat.add_assoc,rows_twice (s+l) b (fun i => p _ i (by omega)),rows_halves]
    let u := fun i => b i * sq (Z s l (i+h))
    have e (i : Nat) :
        b i * sq (Z s (l+1) (i+h)) +
        b (2^(s+l)+i) * sq (Z s (l+1) (2^(s+l)+i+h)) =
        2 * u i + 2*b i := by
      rw [show 2^(s+l)+i+h = i+h+2^(s+l) by omega,
          Nat.add_comm (2^(s+l)) i,p _ i (by omega),← Nat.mul_add,Z_pair]
      dsimp [u]
      grind
    rw [rows_eq _ e,rows_add,rows_mul,rows_mul]
    dsimp [u]
    rw [ih]
    grind

theorem rare_prefix (s l t h : Nat) (a b : Nat → Nat)
    (sub : ∀ i, a i ≤ b i) (p : Prefix s b) (ht : s+l ≤ t) :
    (rows (2^t) (fun i => a i * (Z s l (i+h)).natAbs))^2 ≤
      rows (2^t) a * (l * rows (2^t) b) := by
  let g := fun i => b i * sq (Z s l (i+h))
  have e : rows (2^t) g = l * rows (2^t) b := by
    induction t with
    | zero =>
      rw [show 0=s+l by omega]
      exact variance s l h b p
    | succ t ih =>
      by_cases eq : s+l=t+1
      · rw [← eq]
        exact variance s l h b p
      have pg (i : Nat) : g (i+2^t) = g i := by
        dsimp [g]
        rw [p _ i (by omega),show i+2^t+h=i+h+2^t by omega,
            Z_stable _ _ _ _ (by omega)]
      rw [rows_twice t g pg,rows_twice t b (fun i => p _ i (by omega)),ih (by omega)]
      grind
  rw [← e]
  exact weighted_cauchy (2^t) a b (fun i => (Z s l (i+h)).natAbs) sub


def Q (n x : Nat) : Nat := match n with
  | 0 => 0
  | i+1 => Q i x + Y i x % 2

theorem count_lift (n x k : Nat) :
    Q n (x+2^n*k) = Q n x ∧
    Y n (x+2^n*k) = Y n x + 3^(Q n x)*k := by
  induction n generalizing k with
  | zero => simp [Q,Y]
  | succ n ih =>
    rw [Nat.pow_succ, Nat.mul_assoc]
    obtain ⟨q,e⟩ := ih (2*k)
    rw [Q,Q,Y,Y,q,e,show 3^(Q n x)*(2*k)=2*(3^(Q n x)*k) by grind,T_lift,
        Nat.add_mul_mod_self_left, Nat.pow_add]
    refine ⟨rfl,?_⟩
    split
    · next h => rw [h]; simp
    · next h =>
        rw [show Y n x%2=1 by omega,Nat.pow_one]
        grind

def bad (n x : Nat) : Nat :=
  if Q n x = Q n (x+1) ∧ Y n x = Y n (x+1) then 0 else 1

theorem bad_period (s : Nat) : Prefix s (bad s) := by
  intro i x h
  obtain ⟨u,rfl⟩ := Nat.exists_eq_add_of_le h
  rw [Nat.pow_add]
  obtain ⟨q,e⟩ := count_lift s x (2^u)
  obtain ⟨q',e'⟩ := count_lift s (x+1) (2^u)
  unfold bad
  rw [show x+2^s*2^u+1=x+1+2^s*2^u by omega,q,q',e,e']
  by_cases eq : Q s x = Q s (x+1)
  · simp [eq]
  · simp [eq]

theorem bad_nested (s t x : Nat) (h : s ≤ t) : bad t x ≤ bad s x := by
  induction t with
  | zero => rw [show s=0 by omega]; exact Nat.le_refl _
  | succ t ih =>
    by_cases eq : s=t+1
    · rw [eq]; exact Nat.le_refl _
    apply Nat.le_trans _ (ih (by omega))
    by_cases eq : Q t x = Q t (x+1) ∧ Y t x = Y t (x+1)
    · unfold bad
      rw [Q,Q,Y,Y,eq.1,eq.2]
      simp
    · unfold bad
      simp [eq]
      split <;> omega

/-- The finite second moment estimate behind (10), for either translated
    trajectory. This uses the actual failed state-and-count agreement. -/
theorem failed_merger_block (s l t h : Nat) (ht : s+l ≤ t) :
    (rows (2^t) (fun i => bad t i * (Z s l (i+h)).natAbs))^2 ≤
      rows (2^t) (bad t) * (l * rows (2^t) (bad s)) :=
  rare_prefix s l t h (bad t) (bad s)
    (fun i => bad_nested _ _ i (by omega)) (bad_period s) ht

end Pointwise63.Rigidity

#print axioms Pointwise63.Rigidity.count_lift
#print axioms Pointwise63.Rigidity.variance
#print axioms Pointwise63.Rigidity.rare_prefix
#print axioms Pointwise63.Rigidity.failed_merger_block
