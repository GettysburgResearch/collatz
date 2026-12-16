import Power

/-! At most two same-square-class prefix offsets, for one arbitrary odd orbit. -/
namespace PrefixPower

private theorem odd_square {n : ℕ} (hn : Odd n) : n^2 % 4 = 1 := by
  obtain ⟨w,hw⟩ := hn
  rw [hw, show (2*w+1)^2 = 4*(w^2+w)+1 by ring]
  omega

private theorem threes {d : ℕ} (hd : 3^d % 4 = 1) : ∃ q, d = 2*q := by
  refine ⟨d/2, ?_⟩
  by_contra h
  generalize he : d/2 = q at *
  have ha : d = 2*q+1 := by omega
  rw [ha, pow_succ, mul_comm 2, pow_mul, Nat.mul_mod,
    odd_square ((show Odd 3 from ⟨1,rfl⟩).pow)] at hd
  contradiction

private theorem other_factor {a b s : ℕ} (hb : 0 < b) (hs : 0 < s)
    (ha : a % 4 = 2) (hd : 2^s ∣ a * b) : 2^s ≤ 2 * b := by
  obtain ⟨k,hk⟩ : ∃ k, a = 2*(2*k+1) := ⟨a/4, by omega⟩
  obtain ⟨r,hr⟩ : ∃ r, s = r+1 := ⟨s-1,by omega⟩
  rw [hk, mul_assoc, hr, pow_succ', Nat.mul_dvd_mul_iff_left (by decide : 0 < 2)] at hd
  have ho : Odd (2*k+1) := ⟨k,rfl⟩
  have h := (ho.coprime_two_left.pow_left r).dvd_of_dvd_mul_left hd
  rw [hr,pow_succ']
  exact Nat.mul_le_mul_left 2 (Nat.le_of_dvd hb h)

theorem sign_bound {u v d s b : ℕ} (hu : Odd u) (hv : Odd v) (hs : 2 ≤ s)
    (hb : 0 < b) (eq : 3^d * u^2 + 2^s * b = v^2) :
    (∃ q, d = 2*q) ∧ 2^s < 4*v := by
  have hd : 3^d % 4 = 1 := by
    have hm : 4 ∣ 2^s*b := dvd_mul_of_dvd_left (pow_dvd_pow 2 hs) _
    obtain ⟨r,hr⟩ := hm
    have he : (3^d*u^2) % 4 = 1 := by
      have := odd_square hv
      omega
    rw [Nat.mul_mod, odd_square hu, mul_one, Nat.mod_mod] at he
    exact he
  obtain ⟨q,hq⟩ := threes hd
  refine ⟨⟨q,hq⟩,?_⟩
  let w := 3^q * u
  have ho : Odd w := ((show Odd 3 from ⟨1,rfl⟩).pow).mul hu
  have he : w^2 + 2^s * b = v^2 := by
    rw [hq, mul_comm 2, pow_mul] at eq
    simpa only [w, mul_pow] using eq
  have hp : 0 < 2^s*b := by positivity
  have hw : w < v := by
    by_contra! h
    have := Nat.pow_le_pow_left h 2
    omega
  have hc : 2^s ∣ (v+w)*(v-w) := by
    refine ⟨b,?_⟩
    rw [Nat.mul_sub, add_mul, add_mul]
    apply Nat.sub_eq_of_eq_add
    nlinarith only [he]
  have hor : (v+w) % 4 = 2 ∨ (v-w) % 4 = 2 := by
    obtain ⟨i,hi⟩ := ho
    obtain ⟨j,hj⟩ := hv
    omega
  rcases hor with h|h
  · have := other_factor (by omega : 0 < v-w) (by omega : 0 < s) h hc
    omega
  · rw [mul_comm] at hc
    have := other_factor (by omega : 0 < v+w) (by omega : 0 < s) h hc
    omega

theorem square_gap {a x : ℕ → ℕ} (p : Path a x) {j l D u v : ℕ}
    (hs : 2 ≤ A a j) (hjl : j < l) (hD : 0 < D) (hv : 0 < v)
    (ej : C a j = D * u^2) (el : C a l = D * v^2) :
    (∃ q, l-j = 2*q) ∧ 2*(A a j : ℝ) + L D ≤ L (C a l) + 4 := by
  have j0 : 0 < j := Nat.pos_of_ne_zero (by rintro rfl; simp [A] at hs)
  obtain ⟨B,hB,h⟩ := Path.between (a:=a) hjl
  rw [el,ej] at h
  have oddj := p.oddC j0
  have oddl := p.oddC (lt_trans j0 hjl)
  rw [ej,sq,Nat.odd_mul,Nat.odd_mul] at oddj
  rw [el,sq,Nat.odd_mul,Nat.odd_mul] at oddl
  have hdiv : D ∣ B := by
    have hd : D ∣ 2^A a j * B := (Nat.dvd_add_right
      (show D ∣ 3^(l-j)*(D*u^2) from dvd_mul_of_dvd_right (dvd_mul_right _ _) _)).mp
        (h ▸ dvd_mul_right D (v^2))
    exact (oddj.1.coprime_two_right.pow_right _).dvd_of_dvd_mul_left hd
  obtain ⟨b,eb⟩ := hdiv
  have hb : 0 < b := Nat.pos_of_ne_zero (by rintro rfl; simp at eb; omega)
  have hrec : 3^(l-j) * u^2 + 2^A a j * b = v^2 := by
    apply Nat.eq_of_mul_eq_mul_left hD
    rw [h,eb]; ring
  obtain ⟨hq,hv'⟩ := sign_bound oddj.2.1 oddl.2.1 hs hb hrec
  refine ⟨hq,?_⟩
  have hl := L_mono (by positivity : 0 < 2 ^ A a j) hv'.le
  rw [L_pow,L_two,L_mul (by decide) hv, show 4 = (2:ℕ)^2 by decide,L_pow,L_two] at hl
  rw [el,L_mul hD (pow_pos hv 2),L_pow]
  norm_num at *
  linarith only [hl]


theorem square_size {K : ℝ} (hK : 1 ≤ K) (abc : ABCAt K)
    {a x : ℕ → ℕ} (p : Path a x) {j D u : ℕ}
    (hj : Late K (x 0) (A a j)) (hD : 0 < D) (hu : 0 < u)
    (ej : C a j = D * u^2) :
    1999/1000*(A a j : ℝ) ≤ L D + L (C a j) ∧
    414/1000*(A a j : ℝ) ≤ L D := by
  have sj := hj.1
  have j0 : 0 < j := Nat.pos_of_ne_zero (by rintro rfl; simp [A] at sj)
  obtain ⟨_,_,hr⟩ := class_size p j0 hD hu (by decide : 0 < 2) ej
  have he : L (C a j) = L D + (2:ℝ)*L u := by
    rw [ej,L_mul hD (pow_pos hu 2),L_pow]; norm_num
  constructor <;> linarith only [rad_lower hK abc p hj, hr, he, c_upper p j0]

theorem square_pair {K : ℝ} (hK : 1 ≤ K) (abc : ABCAt K)
    {a x : ℕ → ℕ} (p : Path a x) {j l D u v : ℕ}
    (hj : Late K (x 0) (A a j)) (hl : Late K (x 0) (A a l)) (hjl : j < l)
    (hD : 0 < D) (hu : 0 < u) (hv : 0 < v)
    (ej : C a j = D * u^2) (el : C a l = D * v^2) :
    (∃ q, l-j = 2*q) ∧ (A a j : ℝ) < 586/1000*A a l ∧
      386/1000*(A a l : ℝ) < L (x l) := by
  have sj := hj.1
  have j0 : 0 < j := Nat.pos_of_ne_zero (by rintro rfl; simp [A] at sj)
  have l0 := lt_trans j0 hjl
  obtain ⟨hp,hg⟩ := square_gap p (by omega) hjl hD hv ej el
  have t0 : (10000 : ℝ) ≤ A a l := by exact_mod_cast hl.1
  have d1 := (class_size p j0 hD hu (by decide : 0 < 2) ej).1
  obtain ⟨d2,d3⟩ := square_size hK abc p hl hD hv el
  have he : L (C a l) ≤ (A a l : ℝ) + L (x l) := by
    have hc : 0 < C a l := by rw [el]; positivity
    have h := L_mono hc (show C a l ≤ 2^A a l*x l by rw [p.identity]; omega)
    rwa [L_mul (by positivity) (p.pos _), L_pow, L_two, mul_one] at h
  refine ⟨hp,?_,?_⟩ <;> linarith only [hg,t0,d1,d2,d3,he,c_upper p l0]

theorem no_three {K : ℝ} (hK : 1 ≤ K) (abc : ABCAt K)
    {a x : ℕ → ℕ} (p : Path a x) {j l m D u v w : ℕ}
    (hj : Late K (x 0) (A a j)) (hl : Late K (x 0) (A a l))
    (hm : Late K (x 0) (A a m)) (hjl : j < l) (hlm : l < m)
    (hD : 0 < D) (hu : 0 < u) (hv : 0 < v) (hw : 0 < w)
    (ej : C a j = D * u^2) (el : C a l = D * v^2) (em : C a m = D * w^2) : False := by
  have sj := hj.1
  have sl := hl.1
  have j0 : 0 < j := Nat.pos_of_ne_zero (by rintro rfl; simp [A] at sj)
  have l0 := lt_trans j0 hjl
  have m0 := lt_trans l0 hlm
  have hg := (square_gap p (by omega) hjl hD hv ej el).2
  have hg' := (square_gap p (by omega) hlm hD hw el em).2
  have r0 : (10000 : ℝ) ≤ A a m := by exact_mod_cast hm.1
  have d1 := (class_size p j0 hD hu (by decide : 0 < 2) ej).1
  have d2 := (square_size hK abc p hm hD hw em).2
  linarith only [hg,hg',r0,d1,d2,c_upper p l0,c_upper p m0]

end PrefixPower
