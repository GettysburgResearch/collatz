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
