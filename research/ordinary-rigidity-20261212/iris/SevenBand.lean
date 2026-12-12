import Std

/-!
One-step positive bounded functions for the odd Collatz map,
under the exclusion of adjacent ones in a window of seven bits.
The finite tables are integers with little-endian bytes.
-/

namespace SevenBand

set_option maxRecDepth 4096
set_option maxHeartbeats 10000000

/-- No adjacent ones in the seven high bits of the given nine-bit slice. -/
def Clear (i : Nat) : Prop :=
  i/4%4 ≠ 3 ∧ i/8%4 ≠ 3 ∧ i/16%4 ≠ 3 ∧ i/32%4 ≠ 3 ∧
  i/64%4 ≠ 3 ∧ i/128%4 ≠ 3

instance (i : Nat) : Decidable (Clear i) := by unfold Clear; infer_instance

/-- Byte i holds the truncation cap for a clear slice i. -/
def cap (i : Nat) : Nat :=
  (0x50302030b080804000000000302061e1e1a1713100c09090000000000000000000000000000000000000000030206040516020f0f0c08050000000000000000050302030b083838000000002626211d1d1814140f0b0b06000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000030206040516020f0f0c08050000000000000000050302030b083b3b000000002d2d2620202018181212120b00000000000000000000000000000000000000000000000000000000000000000000000000000000050302030b080804000000000302061e1e1a1713100c09090000000000000000000000000000000000000000030206040516020f0f0c08050000000000000000050302030b083838000000002626211d1d1814140f0b0b06 >>> (8*i)) % 256

/-- For a = 2,4,...,64 and r < 512/a this bounds below all caps
    with clear index congruent to r mod 512/a. -/
def low (a r : Nat) : Nat :=
  (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff030206040516020f0f0c0805ffffffffffffffff050302030b083b3bffffffff2d2d2620202018181212120bffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff050302030b080804ffffffff0302061e1e1a1713100c0909ffffffffffffffffffffffffffffffffffffffff030206040516020f0f0c0805ffffffffffffffff050302030b083838ffffffff2626211d1d1814140f0b0b06ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff050302030b080804ffffffff0302061e1e1a1713100c0909ffffffffffffffffffffffffffffffffffffffff030206040516020f0f0c0805ffffffffffffffff050302030b083838ffffffff2626211d1d1814140f0b0b06ffffffffffffffffffffffffffffffffffffffff030206040516020f0f0c0805ffffffffffffffff050302030b080804ffffffff0302061d1d1814130f0b0906ffffffffffffffff050302030b080804ffffffff030206040516020f0f0b0805ffffffff03020604050302030b0808040503020303020604ffffffffffffffff >>> (8*(512/a+r))) % 256

def digit (i : Nat) : Nat := 3*i%512

def ceiling (i : Nat) : Nat := min (digit i + 3) (cap i)

def Guard (i : Nat) : Prop :=
  3*digit i+9 ≤ 512 ∨
  (3*digit i+9 ≤ 1024 ∧ 512+3*cap i ≤ 3*digit i) ∨
  1024+3*cap i ≤ 3*digit i

instance (i : Nat) : Decidable (Guard i) := by unfold Guard; infer_instance

def Transfer (i a : Nat) : Prop :=
  low a ((a*i%512)/a) ≤ cap i ∧
  (∀ c : Fin 3, 3 * ceiling i + 3 ≤ a * low a (((3*i + c.val)%512)/a))

instance (i a : Nat) : Decidable (Transfer i a) := by unfold Transfer; infer_instance

theorem checked : ∀ i : Fin 512, Clear i.val →
    2 ≤ cap i.val ∧ cap i.val ≤ 59 ∧ Guard i.val ∧
    (∀ e : Fin 6, Transfer i.val (2^(e.val+1))) := by decide +kernel

/-- x lives in slice i modulo 512 S. -/
def index (S x : Nat) : Nat := x / S % 512

def residue (S x : Nat) : Nat := (3*x) % (S*512)

def shadow (S x : Nat) : Nat := min (residue S x) (cap (index S x) * S)

theorem row {S x : Nat} (h : Clear (index S x)) :
    2 ≤ cap (index S x) ∧ cap (index S x) ≤ 59 ∧ Guard (index S x) ∧
    (∀ e : Fin 6, Transfer (index S x) (2^(e.val+1))) :=
  checked ⟨_, Nat.mod_lt _ (by decide)⟩ h

theorem residue_pos {S x : Nat} (hx : x % 2 = 1) : 0 < residue S x := by
  have he : residue S x % 2 = 1 := by
    unfold residue
    rw [Nat.mod_mod_of_dvd _ (by exact ⟨S * 256, by omega⟩ : 2 ∣ S*512)]
    omega
  omega

theorem shadow_bounds {S x : Nat} (hs : S > 0) (hx : x % 2 = 1)
    (h : Clear (index S x)) :
    0 < shadow S x ∧ shadow S x ≤ 59*S := by
  have hr := residue_pos (S:=S) hx
  have lowb := Nat.mul_le_mul_right S (row h).1
  have highb := Nat.mul_le_mul_right S (row h).2.1
  unfold shadow
  omega

theorem slice_bounds {S x : Nat} (hs : S > 0) :
    residue S x < 3*S ∨
    (digit (index S x) * S ≤ residue S x ∧
     residue S x < (digit (index S x)+3) * S) := by
  let d := residue S x
  let u := digit (index S x)
  have h : d / S = (u + 3*(x%S)/S) % 512 := by
    have he : 3*x = 3*(x%S) + S*(3*(x/S)) := by
      rw [Nat.mul_left_comm S 3]
      have hk := Nat.div_add_mod x S
      omega
    dsimp [d,residue,u,digit,index]
    rw [Nat.mod_mul_right_div_self, he, Nat.add_mul_div_left _ _ hs,
      Nat.mul_mod_mod, Nat.mod_add_mod, Nat.add_comm]
  have hsmall : 3 * (x%S) / S < 3 := by
    rw [Nat.div_lt_iff_lt_mul hs]
    have := Nat.mod_lt x hs
    omega
  have hu : u < 512 := Nat.mod_lt _ (by decide)
  have hc := Nat.zero_le (3*(x%S)/S)
  have hd : d / S < 3 ∨ (u ≤ d / S ∧ d / S < u+3) := by omega
  rcases hd with h1 | ⟨h2,h3⟩
  · exact .inl ((Nat.div_lt_iff_lt_mul hs).mp h1)
  · exact .inr ⟨(Nat.le_div_iff_mul_le hs).mp h2,(Nat.div_lt_iff_lt_mul hs).mp h3⟩

theorem ceiling_upper {S x : Nat} (hs : S > 0) :
    shadow S x ≤ ceiling (index S x) * S := by
  unfold ceiling shadow
  rw [← Nat.mul_min_mul_right]
  have hh := slice_bounds (x:=x) hs
  have hv := Nat.mul_le_mul_right S (Nat.le_add_left 3 (digit (index S x)))
  omega

theorem wrap {M z w k : Nat} (hz : 0 < z) (h : z % M = w % M)
    (hup : w ≤ k*M+M) : w ≤ z+k*M := by
  by_cases hw : w ≤ k*M
  · omega
  have he : w = (w-k*M)+k*M := by omega
  have hq : z%M = (w-k*M)%M := by
    calc
      _ = w%M := h
      _ = ((w-k*M)+k*M)%M := congrArg (· % M) he
      _ = _ := Nat.add_mul_mod_self_right _ _ _
  by_cases hh : z ≥ M
  · omega
  rw [Nat.mod_eq_of_lt (by omega : z<M)] at hq
  by_cases hh2 : w-k*M = M
  · rw [hh2, Nat.mod_self] at hq
    omega
  rw [Nat.mod_eq_of_lt (by omega : w-k*M < M)] at hq
  omega

theorem residue_gain {S x y a : Nat} (hs : S > 0) (hy : y % 2 = 1)
    (ha : 0 < a) (step : a*y = 3*x+1) (hc : Clear (index S x)) :
    3 * shadow S x + 3 ≤ a * residue S y := by
  have hp : 0 < a * residue S y := Nat.mul_pos ha (residue_pos hy)
  have hm : (a * residue S y) % (S*512) = (3*residue S x + 3) % (S*512) := by
    unfold residue
    rw [Nat.mul_mod_mod, Nat.mul_left_comm a 3, step,
      ← Nat.mod_add_mod (3 * ((3*x) % (S*512))) _ 3,
      Nat.mul_mod_mod, Nat.mod_add_mod, Nat.mul_add, Nat.mul_one]
  have hb : residue S x < S*512 := Nat.mod_lt _ (Nat.mul_pos hs (by decide))
  have hs1 := Nat.min_le_left (residue S x) (cap (index S x) * S)
  have hs2 := Nat.min_le_right (residue S x) (cap (index S x) * S)
  unfold shadow
  rcases slice_bounds (x:=x) hs with h | ⟨h,h'⟩
  · have hw := wrap (k:=0) hp hm (by omega)
    omega
  · have gu := (row hc).2.2.1
    unfold Guard at gu
    rw [Nat.add_mul] at h'
    rcases gu with g | ⟨g,g'⟩ | g
    · have hu := Nat.mul_le_mul_right S g
      rw [Nat.add_mul, Nat.mul_assoc 3] at hu
      have hw := wrap (k:=0) hp hm (by omega)
      omega
    · have hu := Nat.mul_le_mul_right S g
      have hl := Nat.mul_le_mul_right S g'
      rw [Nat.add_mul, Nat.mul_assoc 3] at hu hl
      rw [Nat.mul_assoc 3] at hl
      have hw := wrap (k:=1) hp hm (by omega)
      omega
    · have hl := Nat.mul_le_mul_right S g
      rw [Nat.add_mul, Nat.mul_assoc 3, Nat.mul_assoc 3] at hl
      have hw := wrap (k:=2) hp hm (by omega)
      omega

theorem same_cell {a d j : Nat} (ha : 0 < a) (hd : d<a) (hw : a ∣ 512) :
    (a*j+d)%512/a = (a*j%512)/a := by
  obtain ⟨n,hn⟩ := hw
  rw [hn,Nat.mod_mul_right_div_self,Nat.mod_mul_right_div_self,
     Nat.mul_add_div ha, Nat.div_eq_of_lt hd,Nat.add_zero,Nat.mul_div_cancel_left _ ha]

theorem cell {S x y a : Nat} (hs : S>0) (ha : a>0) (hw : a ∣ 512)
    (step : a*y = 3*x+1) :
    ∃ c : Fin 3, ((3*index S x + c.val)%512)/a =
      (a*index S y%512)/a := by
  let c := (3*(x%S)+1)/S
  let d := (a*(y%S))/S
  have hc : c<3 := by
    unfold c
    rw [Nat.div_lt_iff_lt_mul hs]
    have := Nat.mod_lt x hs
    omega
  have hd : d<a := by
    unfold d
    rw [Nat.div_lt_iff_lt_mul hs]
    exact Nat.mul_lt_mul_of_pos_left (Nat.mod_lt y hs) ha
  have hxy : 3*(x/S)+c = a*(y/S)+d := by
    have h₁ : 3*x+1 = S*(3*(x/S)) + (3*(x%S)+1) := by
      rw [Nat.mul_left_comm S 3]
      have := Nat.div_add_mod x S
      omega
    have h₂ : a*y = S*(a*(y/S)) + a*(y%S) := by
      rw [Nat.mul_left_comm S a,← Nat.mul_add,Nat.div_add_mod]
    rw [h₁,h₂] at step
    have hdiv := congrArg (· / S) step
    rw [Nat.mul_add_div hs,Nat.mul_add_div hs] at hdiv
    exact hdiv.symm
  refine ⟨⟨c,hc⟩,?_⟩
  rw [← same_cell (j:=index S y) ha hd hw]
  unfold index
  have leg (u v w : Nat) : (u*(v%512)+w)%512 = (u*v+w)%512 := by
    rw [← Nat.mod_add_mod, Nat.mul_mod_mod, Nat.mod_add_mod]
  rw [leg,leg]
  exact congrArg (fun z => (z%512)/a) hxy

theorem cap_gain {S x y e : Nat} (hs : S > 0) (he : e > 0)
    (step : 2^e*y = 3*x+1) (hc : Clear (index S x)) (hd : Clear (index S y)) :
    3 * shadow S x + 3 ≤ 2^e * (cap (index S y)*S) := by
  have hb := ceiling_upper (x:=x) hs
  have hx := (row hc).2.1
  have hy := (row hd).1
  have h : 3*ceiling (index S x)+3 ≤ 2^e * cap (index S y) := by
    by_cases h7 : 7 ≤ e
    · have hp : 128 ≤ 2^e := Nat.pow_le_pow_right (n:=2) (by decide) h7
      have hh := Nat.mul_le_mul hp hy
      unfold ceiling
      omega
    · have hw : 2^e ∣ 512 := Nat.pow_dvd_pow 2 (show e ≤ 9 by omega)
      obtain ⟨c,hec⟩ := cell hs (Nat.two_pow_pos e) hw step
      have tt {z : Nat} (hz : Clear (index S z)) : Transfer (index S z) (2^e) := by
        have ht := (row hz).2.2.2 ⟨e-1,by omega⟩
        change Transfer _ (2^(e-1+1)) at ht
        rwa [Nat.sub_add_cancel he] at ht
      have hn := (tt hc).2 c
      rw [hec] at hn
      exact Nat.le_trans hn (Nat.mul_le_mul_left _ (tt hd).1)
  have hz := Nat.mul_le_mul_right S h
  rw [Nat.add_mul,Nat.mul_assoc 3, Nat.mul_assoc (2^e)] at hz
  omega

/-- The core local assertion has no upper bound on the halving count e. -/
theorem one_step {S x y e : Nat} (hs : S > 0) (hy : y%2=1) (he : e > 0)
    (step : 2^e*y = 3*x+1) (hc : Clear (index S x)) (hd : Clear (index S y)) :
    3 * shadow S x + 3 ≤ 2^e * shadow S y := by
  have h := residue_gain hs hy (Nat.two_pow_pos e) step hc
  have h' := cap_gain hs he step hc hd
  change _ ≤ 2^e * min (residue S y) (cap (index S y) * S)
  rw [← Nat.mul_min_mul_left]
  exact Nat.le_min.mpr ⟨h,h'⟩

#print axioms one_step

/-- The first arm tests the pair in bits 0,1. The second tests the
four-bit band 1,...,4. All remaining arms test a seven-bit band. -/
def Quiet (A x : Nat) : Prop :=
  match A with
  | 0 => x % 4 ≠ 3
  | 1 => x/2%4 ≠ 3 ∧ x/4%4 ≠ 3 ∧ x/8%4 ≠ 3
  | n+2 => Clear (index (2^n) x)

instance (A x : Nat) : Decidable (Quiet A x) := by
  cases A with
  | zero => unfold Quiet; infer_instance
  | succ n => cases n <;> unfold Quiet <;> infer_instance

def shortValue (x : Nat) : Nat := if x%4 = 3 then 1 else 3

def value (A x : Nat) : Nat :=
  match A with
  | 0 => shortValue x
  | 1 => shortValue x
  | n+2 => if Clear (index (2^n) x) then shadow (2^n) x else 1

def size (A : Nat) : Nat := 30 * 2^A

theorem value_range {x : Nat} (A : Nat) (hx : x%2=1) :
    0 < value A x ∧ 2 * value A x ≤ size A := by
  match A with
  | 0 => simp only [value,shortValue,size]; split <;> decide
  | 1 => simp only [value,shortValue,size]; split <;> decide
  | n+2 =>
    simp only [value,size,Nat.pow_add]
    have hp := Nat.two_pow_pos n
    split <;> rename_i h
    · have hh := shadow_bounds hp hx h
      omega
    · omega

theorem short_step {x y e A : Nat} (ha : A ≤ 1) (hx : x%2=1) (hy : y%2=1)
    (he : 0<e) (hs : 2^e*y=3*x+1) (hc : Quiet A x) (hd : Quiet A y) :
    3*shortValue x+3 ≤ 2^e * shortValue y := by
  by_cases h4 : 4 ≤ e
  · have hu : 16 ≤ 2^e := Nat.pow_le_pow_right (n:=2) (by decide) h4
    have hlow : 1 ≤ shortValue y := by unfold shortValue; split <;> decide
    have hhigh : shortValue x ≤ 3 := by unfold shortValue; split <;> decide
    have := Nat.mul_le_mul hu hlow
    omega
  have he' : e=1 ∨ e=2 ∨ e=3 := by omega
  have ha' : A=0 ∨ A=1 := by omega
  rcases he' with rfl | rfl | rfl <;>
    rcases ha' with rfl | rfl <;>
    simp only [shortValue, Quiet] at * <;> split <;> (try split) <;> omega

theorem quiet_gain {A x y e : Nat} (hx : x%2=1) (hy : y%2=1) (he : 0<e)
    (hs : 2^e*y=3*x+1) (hc : Quiet A x) (hd : Quiet A y) :
    3*value A x+3 ≤ 2^e * value A y := by
  match A with
  | 0 => exact short_step (by decide) hx hy he hs hc hd
  | 1 => exact short_step (by decide) hx hy he hs hc hd
  | n+2 =>
    simp only [Quiet] at hc hd
    simp only [value, ite_eq_left hc, ite_eq_left hd]
    exact one_step (Nat.two_pow_pos n) hy he hs hc hd

theorem pair_of_loud {A x : Nat} (h : ¬Quiet A x) :
    ∃ j, A ≤ j ∧ j+1 ≤ A+6 ∧ x / 2^j % 4 = 3 := by
  match A with
  | 0 => exact ⟨0,by decide,by decide,by simp only [Quiet] at h; simpa using h⟩
  | 1 =>
    simp only [Quiet] at h
    by_cases h₁ : x/2%4=3
    · exact ⟨1, by decide, by decide, h₁⟩
    by_cases h₂ : x/4%4=3
    · exact ⟨2, by decide, by decide, h₂⟩
    exact ⟨3, by decide, by decide, show x/8%4=3 by omega⟩
  | n+2 =>
    have hb (r : Nat) (hh : r ≤ 5)
        (he : index (2^n) x / 2^(r+2) % 4 = 3) :
        ∃ j, n+2 ≤ j ∧ j+1 ≤ n+2+6 ∧ x / 2^j % 4 = 3 := by
      refine ⟨n+(r+2),by omega,by omega,?_⟩
      rw [Nat.pow_add,← Nat.div_div_eq_div_mul]
      unfold index at he
      have hr : r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 := by omega
      rcases hr with rfl|rfl|rfl|rfl|rfl|rfl <;> omega
    apply Classical.byContradiction
    intro hf
    apply h
    unfold Quiet Clear
    exact ⟨fun h' => hf (hb 0 (by decide) h'),fun h' => hf (hb 1 (by decide) h'),
      fun h' => hf (hb 2 (by decide) h'),fun h' => hf (hb 3 (by decide) h'),
      fun h' => hf (hb 4 (by decide) h'),fun h' => hf (hb 5 (by decide) h')⟩
theorem clean_aux {u v x y a b : Nat} (hu : 2*u ≤ b) (hb : b≤x) (hp : b>0)
    (hs : a*y=3*x+1) (ha : a>0) (hg : 3*u+3 ≤ a*v) :
    (b+1) * y * u ≤ b*x*v := by
  have h₁ := Nat.mul_le_mul_left x hu
  have h₂ := Nat.mul_le_mul_right u hb
  have h₃ := Nat.mul_le_mul_left u hb
  have h₄ : u ≤ x*u := by
    have hx : x > 0 := by
      omega
    exact Nat.le_mul_of_pos_left u hx
  apply Nat.le_of_mul_le_mul_left (c:=a) _ ha
  calc
    _ = (b+1) * (3*x+1) * u := by rw [←hs]; ac_rfl
    _ ≤ b*x*(3*u+3) := by
      grind
    _ ≤ b*x*(a*v) := Nat.mul_le_mul_left _ hg
    _ = _ := by ac_rfl

theorem paid_aux {u v x y a b : Nat} (hu : 2*u ≤ b) (hv : 0<v)
    (hs : a*y=3*x+1) (ha : 2 ≤ a) (_hx : 0<x) :
    y*u ≤ b*x*v := by
  have hl := Nat.mul_le_mul_right y ha
  have hp : y ≤ 2*x := by omega
  calc
    _ ≤ (2*x)*u := Nat.mul_le_mul_right _ hp
    _ = (2*u)*x := by ac_rfl
    _ ≤ b*x := Nat.mul_le_mul_right _ hu
    _ ≤ b*x*v := Nat.le_mul_of_pos_right _ hv

def hit (A x : Nat) : Nat := if Quiet A x then 0 else 1

theorem paid_step {A x y e : Nat} (hx : x%2=1) (hy : y%2=1) (he : 0<e)
    (hs : 2^e*y=3*x+1) (hb : size A ≤ x) :
    (size A+1)*y*value A x ≤
      size A*x*value A y*(size A+1)^(hit A x + hit A y) := by
  have hu := (value_range A hx).2
  have hv := (value_range A hy).1
  have hw := (value_range A hx).1
  by_cases ht : Quiet A x ∧ Quiet A y
  · have hh : hit A x + hit A y = 0 := by simp [hit,ht.1,ht.2]
    rw [hh,Nat.pow_zero,Nat.mul_one]
    exact clean_aux hu hb (by omega) hs (Nat.two_pow_pos _) (quiet_gain hx hy he hs ht.1 ht.2)
  · have hh : 1 ≤ hit A x + hit A y := by
      unfold hit
      by_cases hc : Quiet A x
      · have hd : ¬Quiet A y := fun h => ht ⟨hc,h⟩
        simp [hc,hd]
      · rw [ite_eq_right hc]; omega
    have hp := Nat.pow_le_pow_right (n:=size A+1) (by omega) hh
    rw [Nat.pow_one] at hp
    have hc := paid_aux hu hv hs (Nat.le_pow he) (by omega)
    rw [Nat.mul_assoc, Nat.mul_comm (size A+1)]
    exact Nat.mul_le_mul hc hp

def hits (A : Nat) (x : Nat → Nat) : Nat → Nat
  | 0 => hit A (x 0)
  | n+1 => hits A x n + hit A (x (n+1))

def chain (A : Nat) (x : Nat → Nat) (n : Nat) : Prop :=
  (∀ i, i ≤ n → x i % 2 = 1 ∧ size A ≤ x i) ∧
  (∀ i, i < n → ∃ e, 0 < e ∧ 2^e * x (i+1) = 3*x i + 1)

theorem hits_pos {A n : Nat} {x : Nat → Nat} : hit A (x n) ≤ hits A x n := by
  cases n <;> simp [hits]

theorem telescoped {A n : Nat} {x : Nat → Nat} (hc : chain A x n) :
    (size A+1)^n * x n * value A (x 0) * (size A+1)^hit A (x n)
      ≤ (size A)^n * x 0 * value A (x n) * (size A+1)^(2*hits A x n) := by
  induction n with
  | zero =>
    simp only [Nat.pow_zero,Nat.one_mul,hits]
    exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by omega) (by omega))
  | succ n ih =>
    have h := ih ⟨fun i hi => hc.1 i (by omega),fun i hi => hc.2 i (by omega)⟩
    obtain ⟨e,he,hstep⟩ := hc.2 n (by omega)
    have hx := hc.1 n (by omega)
    have hy := hc.1 (n+1) (by omega)
    have hh := paid_step hx.1 hy.1 he hstep hx.2
    have hm := Nat.mul_le_mul h hh
    have hp := (value_range A hx.1).1
    have hpos : 0 < x n * value A (x n) * (size A+1)^hit A (x n) :=
      Nat.mul_pos (Nat.mul_pos (by have hnx:=hx.1;omega) hp) (Nat.pow_pos (by omega))
    apply Nat.le_of_mul_le_mul_right _ hpos
    rw [hits,Nat.mul_add 2, Nat.pow_succ (size A+1) n, Nat.pow_succ (size A) n,
      Nat.pow_add (size A+1) (2*hits A x n),Nat.two_mul (hit A (x (n+1))),
      Nat.pow_add (size A+1) (hit A (x (n+1)))]
    rw [Nat.pow_add] at hm
    have hh' := Nat.mul_le_mul_right ((size A+1)^hit A (x (n+1))) hm
    simpa only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hh'

theorem bernoulli (b n : Nat) : (b+n)*b^n ≤ b*(b+1)^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.pow_succ, Nat.pow_succ]
    have hs : (b+(n+1))*b ≤ (b+n)*(b+1) := by grind
    have hh := Nat.mul_le_mul_right (b^n) hs
    have hh' := Nat.mul_le_mul_right (b+1) ih
    apply Nat.le_trans _ (show (b+n)*b^n*(b+1) ≤ b*((b+1)^n*(b+1))
      from by simpa only [Nat.mul_assoc] using hh')
    simpa only [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using hh

theorem block_gain (n b : Nat) (hb : b>0) : 2^(n/b)*b^n ≤ (b+1)^n := by
  have ht : 2*b^b ≤ (b+1)^b := by
    apply Nat.le_of_mul_le_mul_left _ hb
    have h := bernoulli b b
    rw [← Nat.two_mul] at h
    simpa only [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h
  have hh := Nat.pow_le_pow_left ht (n/b)
  rw [Nat.mul_pow,← Nat.pow_mul,← Nat.pow_mul] at hh
  have hu := Nat.mul_le_mul hh (Nat.pow_le_pow_left (Nat.le_succ b) (n%b))
  rw [Nat.mul_assoc,← Nat.pow_add,← Nat.pow_add,Nat.div_add_mod] at hu
  exact hu

theorem charges {A n : Nat} {x : Nat → Nat} (hc : chain A x n) :
    2^(n/size A) ≤ x 0 * 2^((A+5)*(2 * hits A x n)) := by
  have h := telescoped hc
  have he := hc.1 n (by omega)
  have hv := (value_range A he.1).2
  have hu := (value_range A (hc.1 0 (Nat.zero_le n)).1).1
  have hs : size A > 0 := Nat.mul_pos (by decide) (Nat.two_pow_pos _)
  have hz : 0 < (size A)^n * x n := Nat.mul_pos (Nat.pow_pos hs) (by omega)
  have hb : size A + 1 ≤ 2^(A+5) := by
    unfold size
    rw [Nat.pow_add]
    have := Nat.two_pow_pos A
    omega
  have hl := block_gain n (size A) hs
  apply Nat.le_of_mul_le_mul_left _ hz
  calc
    _ = 2^(n/size A)*(size A)^n*x n := by ac_rfl
    _ ≤ (size A+1)^n*x n := Nat.mul_le_mul_right _ hl
    _ ≤ (size A+1)^n*x n*value A (x 0) := Nat.le_mul_of_pos_right _ hu
    _ ≤ (size A+1)^n*x n*value A (x 0)*(size A+1)^hit A (x n) :=
      Nat.le_mul_of_pos_right _ (Nat.pow_pos (by omega))
    _ ≤ _ := h
    _ ≤ (size A)^n*x 0*x n*(2^(A+5))^(2*hits A x n) :=
      Nat.mul_le_mul (Nat.mul_le_mul_left _ (by omega)) (Nat.pow_le_pow_left hb _)
    _ = _ := by rw [Nat.pow_mul 2 (A+5)]; ac_rfl

/-- Finite, uniform-in-start counting bound. Every charged date contains
    two adjacent ones in the requested band by pair_of_loud. -/
theorem count_bound {A n : Nat} {x : Nat → Nat} (hc : chain A x n) :
    n / (30 * 2^A) ≤ (x 0).log2 + (A+5)*(2 * hits A x n) := by
  have h := charges hc
  have hh := Nat.mul_lt_mul_of_pos_right (show x 0 < 2^((x 0).log2+1) from Nat.lt_log2_self)
    (Nat.two_pow_pos ((A+5)*(2 * hits A x n)))
  rw [← Nat.pow_add] at hh
  have hk := Nat.lt_of_le_of_lt h hh
  change n / size A ≤ _
  apply Classical.byContradiction
  intro ht
  have hn : (x 0).log2+1+(A+5)*(2 * hits A x n) ≤ n/size A := by omega
  exact (Nat.not_lt_of_ge (Nat.pow_le_pow_right (by decide : 0 < 2) hn)) hk


/-- Each occurrence is counted once, even if multiple pairs are present. -/
def pair (A x : Nat) : Prop :=
  ∃ j : Fin 6, x / 2^(A+j.val) % 4 = 3

instance (A x : Nat) : Decidable (pair A x) := by unfold pair; infer_instance

def count (A : Nat) (x : Nat → Nat) : Nat → Nat
  | 0 => if pair A (x 0) then 1 else 0
  | n+1 => count A x n + (if pair A (x (n+1)) then 1 else 0)

theorem hit_le_pair (A x : Nat) : hit A x ≤ if pair A x then 1 else 0 := by
  by_cases h : Quiet A x
  · simp [hit,h]
  obtain ⟨j,hl,hu,he⟩ := pair_of_loud h
  have hp : pair A x := by
    refine ⟨⟨j-A,by omega⟩,?_⟩
    change x / 2^(A+(j-A)) % 4 = 3
    rwa [Nat.add_sub_of_le hl]
  simp [hit,h,hp]

theorem hits_le_count (A : Nat) (x : Nat → Nat) (n : Nat) :
    hits A x n ≤ count A x n := by
  induction n with
  | zero => exact hit_le_pair _ _
  | succ n ih => exact Nat.add_le_add ih (hit_le_pair _ _)

/-- Every odd Collatz chain of n steps above 30·2^A has this lower
    bound on the number of dates exhibiting 11 among positions A,...,A+6. -/
theorem seven_positions {A n : Nat} {x : Nat → Nat}
    (ho : ∀ i, i ≤ n → x i % 2 = 1 ∧ 30 * 2^A ≤ x i)
    (hs : ∀ i, i < n → ∃ e, 0 < e ∧ 2^e * x (i+1) = 3*x i + 1) :
    n / (30 * 2^A) ≤ (x 0).log2 + (A+5)*(2 * count A x n) := by
  have hc : chain A x n := ⟨ho,hs⟩
  exact Nat.le_trans (count_bound hc) (Nat.add_le_add_left
    (Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (hits_le_count A x n))) _)

#print axioms seven_positions
#print axioms count_bound
end SevenBand
