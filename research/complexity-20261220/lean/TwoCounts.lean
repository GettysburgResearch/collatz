import Mathlib.Data.Finset.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Positivity

/-!
A finite detection test on two ordinary odd departure counts.
The first test takes SmallLoss as a bound on distinct segments.
The elementary counting proof of that hypothesis, the final small
table, and the population asymptotics are outside this Lean file.
The second test later_certificate does not require those inputs.
Theorem exact_deadline assumes SharpLoss as stated below. The single
count theorem middle_period uses the tighter Loss17 hypothesis.
The final word and uniqueness theorems have no analytic premises.
-/

namespace TwoCounts
set_option exponentiation.threshold 10000
set_option maxHeartbeats 800000

def T (x : ℕ) := if x % 2 = 0 then x / 2 else (3*x+1)/2
def f (x : ℕ) : ℕ → ℕ
  | 0 => x
  | i+1 => T (f x i)
def q (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | i+1 => q x i + f x i % 2

lemma add (x i j : ℕ) : f x (i+j) = f (f x i) j := by
  induction j with
  | zero => rfl
  | succ j ih => rw [← Nat.add_assoc, f, f, ih]

lemma addq (x i j : ℕ) : q x (i+j) = q x i + q (f x i) j := by
  induction j with
  | zero => simp [q]
  | succ j ih => rw [← Nat.add_assoc, q, ih, add, q, Nat.add_assoc]

lemma pos (x i : ℕ) (hx : 0 < x) : 0 < f x i := by
  induction i with
  | zero => exact hx
  | succ i ih => rw [f]; unfold T; split <;> omega

def Cost (x l c : ℕ) := 2^l * f x l ≤ x * 3^(q x l) * 2^c

def SmallLoss : Prop :=
  ∀ x d, (∀ i < d, 4096 < f x i) →
    (∀ i j, i < j → j < d → f x i ≠ f x j) → Cost x d 64

lemma join (x a b c d : ℕ) (ha : Cost x a c)
    (hb : Cost (f x a) b d) : Cost x (a+b) (c+d) := by
  unfold Cost at *
  rw [add, addq, pow_add, pow_add, pow_add]
  calc
    _ = 2^a * (2^b * f (f x a) b) := by ring
    _ ≤ 2^a * (f x a * 3^q (f x a) b * 2^d) := Nat.mul_le_mul_left _ hb
    _ = (2^a * f x a) * (3^q (f x a) b * 2^d) := by ring
    _ ≤ (x * 3^q x a * 2^c) * (3^q (f x a) b * 2^d) :=
        Nat.mul_le_mul_right _ ha
    _ = _ := by ring

lemma cover (x a L c B d : ℕ) (hd : d ≤ L * B)
    (step : ∀ i m, i+m ≤ d → m ≤ L → Cost (f x (a+i)) m c) :
    Cost (f x a) d (c*B) := by
  induction B generalizing d with
  | zero =>
    have : d = 0 := by simpa using hd
    simp [this, Cost, f, q]
  | succ B ih =>
    let t := min d (L*B)
    have ht : t ≤ d := Nat.min_le_left _ _
    have hb : t ≤ L*B := Nat.min_le_right _ _
    rw [Nat.mul_succ] at hd
    have hr : d-t ≤ L := by unfold t; omega
    have h := ih t hb (by intro i m h h'; exact step i m (by omega) h')
    have h' := step t (d-t) (by omega) hr
    rw [add] at h'
    have := join _ _ _ _ _ h h'
    rwa [Nat.add_sub_of_le ht, ← Nat.mul_succ] at this

lemma step_cost (x : ℕ) (hx : 4096 < x) :
    12288 * (2*T x) ≤ x * 3^(x%2) * 12289 := by
  unfold T
  split
  · rename_i he
    rw [he, pow_zero]
    omega
  · have ho : x%2=1 := by omega
    rw [ho, pow_one]
    omega

lemma short_cost (x d : ℕ) (hd : d ≤ 8192) (hx : ∀ i < d, 4096 < f x i) :
    Cost x d 1 := by
  have hs : 12288^d * (2^d * f x d) ≤ x * 3^(q x d) * 12289^d := by
    clear hd
    induction d with
    | zero => simp [f, q]
    | succ d ih =>
      have hh := ih (by intro i hi; exact hx i (by omega))
      have he := step_cost _ (hx d (by omega))
      rw [pow_succ, pow_succ, f, q, pow_add, pow_succ]
      calc
        _ = (12288^d*2^d) * (12288*(2*T (f x d))) := by ring
        _ ≤ (12288^d*2^d) * (f x d * 3^(f x d%2) * 12289) :=
          Nat.mul_le_mul_left _ he
        _ = 12288^d * (2^d * f x d) * (3^(f x d%2)*12289) := by ring
        _ ≤ (x * 3^(q x d) * 12289^d) * (3^(f x d%2)*12289) :=
          Nat.mul_le_mul_right _ hh
        _ = _ := by ring
  have hr : (12289:ℕ)^d ≤ 2 * 12288^d := by
    have htop : (12289:ℕ)^8192 ≤ 2 * 12288^8192 := by decide
    have hm := Nat.pow_le_pow_left (show (12288:ℕ) ≤ 12289 by decide) (8192-d)
    apply Nat.le_of_mul_le_mul_left (c:=12288^(8192-d)) _ (by positivity)
    calc
      _ ≤ 12289^(8192-d) * 12289^d := Nat.mul_le_mul_right _ hm
      _ = 12289^8192 := by rw [← pow_add, Nat.sub_add_cancel hd]
      _ ≤ 2 * 12288^8192 := htop
      _ = _ := by rw [mul_left_comm _ 2, ← pow_add, Nat.sub_add_cancel hd]
  unfold Cost
  apply Nat.le_of_mul_le_mul_left (c:=12288^d) _ (by positivity)
  exact hs.trans ((Nat.mul_le_mul_left _ hr).trans (by ring_nf; exact le_rfl))

lemma step_cube (x : ℕ) (hx : 4096 < x) :
    8 * (T x)^3 ≤ x^3 * 2^(5*(x%2)) := by
  unfold T
  split
  · rename_i he
    rw [he]
    have h := Nat.pow_le_pow_left (show 2*(x/2) ≤ x by omega) 3
    simpa [mul_pow] using h
  · have ho : x%2 = 1 := by omega
    rw [ho]
    have h := Nat.pow_le_pow_left (show 20*((3*x+1)/2) ≤ 31*x by omega) 3
    rw [mul_pow, mul_pow] at h
    norm_num at h ⊢
    omega

lemma return_count (x d : ℕ) (hx : 0 < x) (hh : ∀ i < d, 4096 < f x i)
    (hret : f x d = x) : 3*d ≤ 5*q x d := by
  have h : 2^(3*d) * (f x d)^3 ≤ x^3 * 2^(5*q x d) := by
    clear hret
    induction d with
    | zero => simp [f, q]
    | succ d ih =>
      have hp := ih (by intro i hi; exact hh i (by omega))
      have hs := step_cube _ (hh d (by omega))
      rw [Nat.mul_succ, pow_add, f, q, Nat.mul_add, pow_add]
      calc
        _ = 2^(3*d) * (8 * (T (f x d))^3) := by ring
        _ ≤ 2^(3*d) * ((f x d)^3 * 2^(5*(f x d%2))) := Nat.mul_le_mul_left _ hs
        _ = 2^(3*d) * (f x d)^3 * 2^(5*(f x d%2)) := by ring
        _ ≤ x^3 * 2^(5*q x d) * 2^(5*(f x d%2)) := Nat.mul_le_mul_right _ hp
        _ = _ := by ring
  rw [hret, mul_comm] at h
  exact (Nat.pow_le_pow_iff_right (by decide : (1:ℕ)<2)).mp
    (Nat.le_of_mul_le_mul_left h (by positivity))

lemma later (x i p r : ℕ) (he : f x (i+p) = f x i) (hr : i ≤ r) :
    f x (r+p) = f x r := by
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le hr
  rw [show i+d+p=i+p+d by omega, add x (i+p), he, ← add]

lemma loops (x a p b : ℕ) (he : f x (a+p) = f x a) :
    f x (a+p*b) = f x a := by
  induction b with
  | zero => simp
  | succ b ih =>
    rw [Nat.mul_succ, ← Nat.add_assoc, later x a p _ he (by omega), ih]

lemma no_short (x k s r : ℕ) (hx : 0 < x) (hk : k=r+1024*s)
    (hh : ∀ i < k, 4096 < f x i)
    (hg : 100*q x k ≤ 100*q x r + 51*(1024*s)) :
    ∀ i j, i < j → j ≤ r → j ≤ i+128*s → f x i ≠ f x j := by
  intro i j hij hj hp he
  let p := j-i
  have hpos : 0 < p := by unfold p; omega
  have hper : f x (i+p) = f x i := by rw [show i+p=j by unfold p; omega, he]
  let a := r + (1024*s)%p
  let d := p*((1024*s)/p)
  have hlen : a+d=k := by unfold a d; rw [Nat.add_assoc, Nat.mod_add_div, hk]
  have ha : r ≤ a := Nat.le_add_right _ _
  have hrem : a < r+128*s := by
    have := Nat.mod_lt (1024*s) hpos
    have : p ≤ 128*s := by unfold p; omega
    unfold a; omega
  have hret : f (f x a) d = f x a := by
    rw [← add]
    exact loops x a p _ (later x i p a hper (by omega))
  have hq := return_count (f x a) d (pos x a hx)
    (by intro u hu; rw [← add]; exact hh _ (by omega)) hret
  have hu : q x k = q x a + q (f x a) d := by rw [← hlen, addq]
  have hr : q x r ≤ q x a := by
    obtain ⟨b,hb⟩ := Nat.exists_eq_add_of_le ha
    rw [hb, addq]
    omega
  omega

lemma expensive (x n k s c : ℕ) (hx : 0 < x) (hu : x < 2^(n+1))
    (hc : 4^n * 3^k < 4^(k+1)) (hq : 2*q x k + s ≤ k) (h : Cost x k c) :
    3*s < 4*c+8 := by
  have h1 : 2^k < 2^(n+1) * 3^q x k * 2^c := by
    calc
      _ ≤ 2^k * f x k := by simpa using Nat.mul_le_mul_left (2^k) (pos x k hx)
      _ ≤ x * 3^q x k * 2^c := h
      _ < _ := by gcongr
  have h2 : 4^k * 3^s < 4^k * 2^(2*c+4) := by
    calc
      _ = (2^k)^2 * 3^s := by rw [← pow_mul, Nat.mul_comm k, pow_mul]; norm_num
      _ < (2^(n+1) * 3^q x k * 2^c)^2 * 3^s := by gcongr
      _ = (4^n * 3^(2*q x k+s)) * 2^(2*c+2) := by
        rw [show (4:ℕ)=2^2 by decide, pow_add (3:ℕ), pow_add (2:ℕ) (2*c), pow_succ, Nat.mul_comm 2 (q x k), pow_mul, Nat.mul_comm 2 c, pow_mul, ← pow_mul (2:ℕ) 2 n, Nat.mul_comm 2 n, pow_mul]
        ring
      _ ≤ (4^n * 3^k) * 2^(2*c+2) := by gcongr ; omega
      _ < 4^(k+1) * 2^(2*c+2) := by gcongr
      _ = _ := by rw [pow_succ, show 2*c+4=2*c+2+2 by omega, pow_add _ (2*c+2)]; ring
  have h3 := Nat.lt_of_mul_lt_mul_left h2
  have h4 : 2^(3*s) < (2:ℕ)^(4*c+8) := by
    calc
      _ = 8^s := by rw [pow_mul]; norm_num
      _ ≤ 9^s := Nat.pow_le_pow_left (by decide) _
      _ = (3^s)^2 := by rw [← pow_mul, Nat.mul_comm s, pow_mul]; norm_num
      _ < (2^(2*c+4))^2 := by gcongr
      _ = _ := by rw [← pow_mul, show (2*c+4)*2=4*c+8 by omega]
  exact (Nat.pow_lt_pow_iff_right (by decide : (1:ℕ)<2)).mp h4

theorem reaches_small (hl : SmallLoss) (x n k s r : ℕ)
    (hx : 0 < x) (hu : x < 2^(n+1)) (hc : 4^n * 3^k < 4^(k+1))
    (hs : 2048 ≤ s) (hk : k = r + 1024*s) (hsize : k < (s+1)^2)
    (hq : 2*q x k + s ≤ k)
    (hg : 100*q x k ≤ 100*q x r + 51*(1024*s)) :
    ∃ i < k, f x i ≤ 4096 := by
  by_contra! hh
  have hn := no_short x k s r hx hk hh hg
  have hr : r ≤ 128*s*(s/128+2) := by
    have hv : s ≤ 128*(s/128)+127 := by omega
    nlinarith [Nat.mul_le_mul_left s hv]
  have hL : 1024*s ≤ 8192*(s/8+1) := by omega
  have ha : Cost x r (64*(s/128+2)) := by
    change Cost (f x 0) r _
    apply cover x 0 (128*s) 64 _ r hr
    intro i m hi hm
    rw [zero_add]
    apply hl
    · intro j hj; rw [← add]; exact hh _ (by omega)
    · intro u v huv hv; rw [← add, ← add]; exact hn _ _ (by omega) (by omega) (by omega)
  have hb : Cost (f x r) (1024*s) (1*(s/8+1)) := by
    apply cover x r 8192 1 _ _ hL
    intro i m hi hm
    apply short_cost _ _ hm
    intro j hj; rw [← add]; exact hh _ (by omega)
  have hm := join _ _ _ _ _ ha hb
  rw [← hk] at hm
  have hv := expensive x n k s _ hx hu hc hq hm
  omega

#print axioms reaches_small


/- A slightly later readout, with no distinct-segment hypothesis. -/
open Finset

lemma distinct_weight (s : Finset ℕ) (hp : ∀ u ∈ s, 0 < u) :
    (∏ u ∈ s, (u+1)) ≤ (s.card+1) * (∏ u ∈ s, u) := by
  induction s using Finset.strongInductionOn with
  | _ s ih =>
    by_cases hem : s = ∅
    · simp [hem]
    have hbig : ∃ u ∈ s, s.card ≤ u := by
      by_contra! h
      have hs : s ⊆ range s.card := by
        intro v hv; exact mem_range.mpr (h v hv)
      have hpos := card_pos.mpr (nonempty_iff_ne_empty.mpr hem)
      have hzero : 0 ∉ s := fun h0 => (Nat.lt_irrefl 0) (hp 0 h0)
      have := card_lt_card ((ssubset_iff_of_subset hs).mpr ⟨0,mem_range.mpr hpos,hzero⟩)
      rw [card_range] at this
      exact Nat.lt_irrefl _ this
    obtain ⟨u,hu,hcu⟩ := hbig
    have he := ih (s.erase u) (erase_ssubset hu)
      (by intro v hv; exact hp v (mem_of_mem_erase hv))
    rw [card_erase_add_one hu] at he
    rw [← prod_erase_mul s (fun v => v+1) hu, ← prod_erase_mul s (fun v => v) hu]
    calc
      _ ≤ (s.card * ∏ v ∈ s.erase u, v) * (u+1) := Nat.mul_le_mul_right _ he
      _ = (s.card*(u+1)) * (∏ v ∈ s.erase u, v) := by ring
      _ ≤ ((s.card+1)*u) * (∏ v ∈ s.erase u, v) :=
        Nat.mul_le_mul_right _ (by nlinarith)
      _ = _ := by ring

lemma path_weight (x d : ℕ) :
    2^d * f x d * (∏ i ∈ range d, f x i) ≤
    x * 3^(q x d) * (∏ i ∈ range d, (f x i+1)) := by
  induction d with
  | zero => simp [f, q]
  | succ d ih =>
    have he (y : ℕ) : 2*T y ≤ 3^(y%2)*(y+1) := by
      unfold T; split
      · rename_i h; rw [h, pow_zero]; omega
      · have h : y%2=1 := by omega
        rw [h, pow_one]; omega
    rw [prod_range_succ, prod_range_succ, pow_succ, f, q, pow_add]
    calc
      _ = (2^d * f x d * (∏ i ∈ range d, f x i)) * (2*T (f x d)) := by ring
      _ ≤ (x * 3^(q x d) * (∏ i ∈ range d, (f x i+1))) *
          (3^(f x d%2) * (f x d+1)) := Nat.mul_le_mul ih (he _)
      _ = _ := by ring

lemma path_cost (x d l : ℕ) (hx : 0 < x) (hl : d+1 ≤ 2^l)
    (hd : ∀ i j, i < j → j < d → f x i ≠ f x j) :
    Cost x d l := by
  have hi : Set.InjOn (f x) ↑(range d) := by
    intro i hi j hj he
    have h1 := mem_range.mp hi
    have h2 := mem_range.mp hj
    rcases lt_trichotomy i j with h|h|h
    · exact (hd i j h h2 he).elim
    · exact h
    · exact (hd j i h h1 he.symm).elim
  have hp : ∀ u ∈ (range d).image (f x), 0 < u := by
    intro u hu
    obtain ⟨i,_,rfl⟩ := mem_image.mp hu
    exact pos _ _ hx
  have h := distinct_weight _ hp
  rw [card_image_of_injOn hi, card_range, prod_image hi, prod_image hi] at h
  have hpos : 0 < ∏ i ∈ range d, f x i := by
    apply prod_induction (f x) (fun v => 0 < v) (fun a b u v => Nat.mul_pos u v)
      (by decide)
    intro i _; exact pos _ _ hx
  unfold Cost
  apply Nat.le_of_mul_le_mul_left _ hpos
  calc
    _ = 2^d*f x d*(∏ i ∈ range d, f x i) := by ring
    _ ≤ _ := path_weight x d
    _ ≤ x*3^q x d*((d+1)*(∏ i ∈ range d, f x i)) := Nat.mul_le_mul_left _ h
    _ ≤ x*3^q x d*(2^l*(∏ i ∈ range d, f x i)) :=
        Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ hl)
    _ = _ := by ring


lemma step_four (x : ℕ) (hx : 2 < x) :
    16 * (T x)^4 ≤ x^4 * 2^(7*(x%2)) := by
  unfold T
  split
  · rename_i he
    rw [he]
    have h := Nat.pow_le_pow_left (show 2*(x/2) ≤ x by omega) 4
    simpa [mul_pow] using h
  · have ho : x%2 = 1 := by omega
    rw [ho]
    have h := Nat.pow_le_pow_left (show 6*((3*x+1)/2) ≤ 10*x by omega) 4
    rw [mul_pow, mul_pow] at h
    norm_num at h ⊢
    omega

lemma return_four (x d : ℕ) (hx : 0 < x) (hh : ∀ i < d, 2 < f x i)
    (hret : f x d = x) : 4*d ≤ 7*q x d := by
  have h : 2^(4*d) * (f x d)^4 ≤ x^4 * 2^(7*q x d) := by
    clear hret
    induction d with
    | zero => simp [f, q]
    | succ d ih =>
      have hp := ih (by intro i hi; exact hh i (by omega))
      have hs := step_four _ (hh d (by omega))
      rw [Nat.mul_succ, pow_add, f, q, Nat.mul_add, pow_add]
      calc
        _ = 2^(4*d) * (16 * (T (f x d))^4) := by ring
        _ ≤ 2^(4*d) * ((f x d)^4 * 2^(7*(f x d%2))) := Nat.mul_le_mul_left _ hs
        _ = 2^(4*d) * (f x d)^4 * 2^(7*(f x d%2)) := by ring
        _ ≤ x^4 * 2^(7*q x d) * 2^(7*(f x d%2)) := Nat.mul_le_mul_right _ hp
        _ = _ := by ring
  rw [hret, mul_comm] at h
  exact (Nat.pow_le_pow_iff_right (by decide : (1:ℕ)<2)).mp
    (Nat.le_of_mul_le_mul_left h (by positivity))

lemma long_guard (x k P : ℕ) (hx : 0 < x) (hh : ∀ i < k, 2 < f x i)
    (hg : 100*q x (k+16*P) ≤ 100*q x k + 51*(16*P)) :
    ∀ i j, i < j → j < k → j ≤ i+P → f x i ≠ f x j := by
  intro i j hij hj hp he
  let p := j-i
  have hpos : 0 < p := by unfold p; omega
  have hper : f x (i+p) = f x i := by rw [show i+p=j by unfold p; omega, he]
  have hall (v : ℕ) (hv : i ≤ v) : 2 < f x v := by
    obtain ⟨w,rfl⟩ := Nat.exists_eq_add_of_le hv
    have hm := Nat.mod_lt w hpos
    have hel := loops x (i+w%p) p (w/p) (later x i p _ hper (by omega))
    rw [Nat.add_assoc, Nat.mod_add_div] at hel
    rw [hel]
    have hhij : i+p = j := by unfold p; omega
    exact hh _ (by omega)
  let d := p*((16*P)/p)
  have hd : d ≤ 16*P := Nat.mul_div_le _ _
  have hlo : 15*P ≤ d := by
    have hm := Nat.mod_lt (16*P) hpos
    have hl : 16*P%p+d=16*P := Nat.mod_add_div _ _
    have hsp : p ≤ P := by unfold p; omega
    omega
  have hret : f (f x k) d = f x k := by
    rw [← add]
    exact loops x k p _ (later x i p _ hper (by omega))
  have hq := return_four (f x k) d (pos x k hx)
    (by intro u _; rw [← add]; exact hall _ (by omega)) hret
  have hm : q x (k+d) ≤ q x (k+16*P) := by
    obtain ⟨b,hb⟩ := Nat.exists_eq_add_of_le hd
    rw [hb, ← Nat.add_assoc, addq x (k+d)]
    omega
  rw [addq x k d] at hm
  omega

/-- A certificate on the actual positive input. The final sample may
be after k, but acceptance forces a visit no later than k. -/
theorem later_certificate (x n k s l R P : ℕ)
    (hx : 0 < x) (hu : x < 2^(n+1)) (hc : 4^n * 3^k < 4^(k+1))
    (hs : 7 ≤ s) (hl : k+1 ≤ 2^l) (hr : 2*(l*R) ≤ s) (hp : k ≤ P*R)
    (hq : 2*q x k + s ≤ k)
    (hg : 100*q x (k+16*P) ≤ 100*q x k + 51*(16*P)) :
    ∃ i ≤ k, f x i = 1 := by
  by_contra! hm
  have hh (i : ℕ) (hi : i < k) : 2 < f x i := by
    have h1 := hm i (by omega)
    have h2 : f x i ≠ 2 := by
      intro h
      have h3 := hm (i+1) hi
      rw [f, h] at h3
      exact h3 rfl
    have := pos x i hx
    omega
  have hn := long_guard x k P hx hh hg
  have h : Cost x k (l*R) := by
    change Cost (f x 0) k _
    apply cover x 0 P l R k hp
    intro i m hi hm'
    rw [zero_add]
    apply path_cost _ _ _ (pos x i hx) (by omega)
    intro u v huv hv; rw [← add, ← add]; exact hn _ _ (by omega) (by omega) (by omega)
  have := expensive x n k s _ hx hu hc hq h
  omega

#print axioms later_certificate

/-- The strictly sharper bound in the earlier written mod-nine argument. -/
def SharpLoss : Prop :=
  ∀ x d, (∀ i < d, 2 < f x i) →
    (∀ i j, i < j → j < d → f x i ≠ f x j) →
    2^d * f x d < 2 * (x * 3^q x d)

lemma reach_correction (x k : ℕ) : x * 3^q x k ≤ 2^k * f x k := by
  induction k with
  | zero => simp [q,f]
  | succ k ih =>
    have hs (y : ℕ) : y * 3^(y%2) ≤ 2*T y := by
      unfold T; split
      · rename_i h; rw [h, pow_zero]; omega
      · have h : y%2=1 := by omega
        rw [h,pow_one]; omega
    rw [q, pow_add, f, pow_succ, ← Nat.mul_assoc]
    calc
      _ ≤ 2^k * f x k * 3^(f x k%2) := Nat.mul_le_mul_right _ ih
      _ = 2^k * (f x k*3^(f x k%2)) := by ring
      _ ≤ 2^k * (2 * T (f x k)) := Nat.mul_le_mul_left _ (hs _)
      _ = _ := by ring

lemma terminal_three (x k : ℕ) (h : 3 ∣ f x k) : x=2^k*f x k ∧ q x k=0 := by
  induction k with
  | zero => simp [f,q]
  | succ k ih =>
    rw [f] at h
    unfold T at h
    have he : f x k % 2 = 0 := by split at h <;> omega
    have hm : 3 ∣ f x k := by split at h <;> omega
    obtain ⟨hy,hq⟩ := ih hm
    rw [q, he, hq, f]
    unfold T
    rw [if_pos he, pow_succ, Nat.mul_assoc, show 2*(f x k/2)=f x k by omega]
    exact ⟨hy,rfl⟩

lemma alternating (y k : ℕ) (h : y=1 ∨ y=2) :
    f y (2*k)=y ∧ q y (2*k)=k := by
  induction k with
  | zero => simp [q,f]
  | succ k ih =>
    rw [Nat.mul_succ, add, addq, ih.1, ih.2]
    rcases h with rfl|rfl <;> exact ⟨rfl,rfl⟩

lemma remains (y k : ℕ) (h : y=1 ∨ y=2) : f y k=1 ∨ f y k=2 := by
  induction k with
  | zero => exact h
  | succ k ih =>
    rcases ih with h1|h2
    · rw [f,h1]; exact Or.inr rfl
    · rw [f,h2]; exact Or.inl rfl

/-- Two counts on the unchanged launch decide the deadline k+1.
Only the displayed distinct-segment estimate SharpLoss is assumed. -/
theorem exact_deadline (hl : SharpLoss) (x k : ℕ) (hx : 0 < x) :
    (∃ i ≤ k+1, f x i = 1) ↔
     x * 3^q x k ≤ 2^(k+1) ∧ q x (17*k) = q x k + 8*k := by
  constructor
  · rintro ⟨i,hi,he⟩
    have h : f x k=1 ∨ f x k=2 := by
      by_cases hh : i ≤ k
      · obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le hh
        rw [hd, add, he]
        exact remains 1 d (Or.inl rfl)
      · rw [show i=k+1 by omega, f] at he
        unfold T at he
        split at he <;> omega
    constructor
    · rw [pow_succ]
      exact (reach_correction x k).trans (Nat.mul_le_mul_left _ (by omega))
    · rw [show 17*k=k+2*(8*k) by omega, addq, (alternating _ (8*k) h).2]
  · rintro ⟨ha,hb⟩
    by_contra! hm
    have hh (i : ℕ) (hi : i ≤ k) : 2 < f x i := by
      have h1 := hm i (by omega)
      have h2 : f x i ≠ 2 := by
        intro h
        have h3 := hm (i+1) (by omega)
        rw [f, h] at h3
        exact h3 rfl
      have := pos x i hx
      omega
    have hg : 100*q x (k+16*k) ≤ 100*q x k + 51*(16*k) := by
      rw [show k+16*k=17*k by omega, hb]; omega
    have hn := long_guard x k k hx (fun i hi => hh i (by omega)) hg
    have hsmall := hl x k (fun i hi => hh i (by omega))
      (fun i j hi hj => hn i j hi hj (by omega))
    rw [pow_succ] at ha
    have h4 : f x k < 4 := Nat.lt_of_mul_lt_mul_left (by
      show 2^k * f x k < 2^k * 4
      omega)
    have h3 : f x k = 3 := by have := hh k le_rfl; omega
    obtain ⟨hu,hq⟩ := terminal_three x k (by rw [h3])
    rw [h3] at hu
    rw [hq, pow_zero, mul_one] at ha
    have hpos : 0 < 2^k := by positivity
    omega

#print axioms exact_deadline
end TwoCounts

namespace TwoCounts

/-- This uses the first row of residue/BALANCE.md. The enclosure is
a written argument with a separate replay, not proved in this file. -/
def Loss17 : Prop :=
  ∀ x d, (∀ i < d, 2 < f x i) →
    (∀ i j, i < j → j < d → f x i ≠ f x j) →
    10 * (2^d * f x d) ≤ 17 * (x * 3^q x d)

/-- The linear part lies strictly above 2 and at most 2.3.
The actual terminal integer is periodic outside the known cycle. -/
theorem window_period (hl : Loss17) (x k : ℕ) (hx : 0 < x)
    (hlo : 2 * 2^k < x * 3^q x k)
    (hhi : 10 * (x * 3^q x k) ≤ 23 * 2^k) :
    2 < f x k ∧ ∃ d, 0 < d ∧ d < k ∧ f (f x k) d = f x k := by
  have ht : 2 < f x k := by
    apply Nat.lt_of_mul_lt_mul_left (a := 2^k)
    rw [Nat.mul_comm _ 2]
    exact hlo.trans_le (reach_correction x k)
  have hh (i : ℕ) (hi : i < k) : 2 < f x i := by
    by_contra! h
    have hp := pos x i hx
    have hu : f x i = 1 ∨ f x i = 2 := by omega
    obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le hi.le
    rw [hd, add] at ht
    have := remains _ d hu
    omega
  refine ⟨ht, ?_⟩
  by_contra! hn
  have hdist (i j : ℕ) (hij : i < j) (hj : j < k) : f x i ≠ f x j := by
    intro he
    let d := j-i
    have hd : i+d=j := by unfold d; omega
    have hp : f x (i+d) = f x i := by rw [hd]; exact he.symm
    apply hn d (by unfold d; omega) (by unfold d; omega)
    rw [← add]
    exact later x i d k hp (by omega)
  have hu := hl x k hh hdist
  have hfour : f x k < 4 := by
    apply Nat.lt_of_mul_lt_mul_left (a := 2^k)
    have : 0 < 2^k := by positivity
    omega
  have hthree : f x k = 3 := by omega
  obtain ⟨hx3,hq⟩ := terminal_three x k (by rw [hthree])
  rw [hthree] at hx3
  rw [hq, pow_zero, mul_one] at hhi
  have : 0 < 2^k := by positivity
  omega

/-- A single middle count in the rational launch interval. -/
theorem middle_period (hl : Loss17) (x m : ℕ) (hx : 0 < x)
    (hlo : 21 * 4^m ≤ 10 * (x * 3^m))
    (hhi : 10 * (x * 3^m) < 23 * 4^m)
    (hq : q x (2*m) = m) :
    2 < f x (2*m) ∧ ∃ d, 0 < d ∧ d < 2*m ∧ f (f x (2*m)) d = f x (2*m) := by
  have h : 2^(2*m) = 4^m := by rw [pow_mul, show (2:ℕ)^2 = 4 by decide]
  have : 0 < 4^m := by positivity
  apply window_period hl x (2*m) hx <;> rw [hq,h] <;> omega

#print axioms middle_period
end TwoCounts

namespace TwoCounts

/-! Binary words are in chronological order. A prefix ending at 4 has
two final zero bits appended to make a first arrival at 1. -/

def grade : List Bool → ℕ
  | [] => 0
  | b :: w => b.toNat + grade w

def offset : List Bool → ℕ
  | [] => 0
  | b :: w => 3^(grade w) * b.toNat + 2 * offset w

def bits (x : ℕ) : ℕ → List Bool
  | 0 => []
  | t+1 => decide (x % 2 = 1) :: bits (T x) t

lemma emit (x t : ℕ) :
    (bits x t).length = t ∧ grade (bits x t) = q x t ∧
    3^(q x t)*x + offset (bits x t) = 2^t * f x t := by
  induction t generalizing x with
  | zero => simp [f,q,grade,offset,bits]
  | succ t ih =>
    obtain ⟨hu,hq,ha⟩ := ih (T x)
    have h : (decide (x % 2 = 1)).toNat = x%2 := by
      by_cases hh : x % 2 = 1
      · simp [hh]
      · simp [hh]; omega
    have h1 : f x 1 = T x := rfl
    have h2 : q x 1 = x%2 := by simp [q,f]
    have h3 : 3^(x%2)*x+x%2 = 2*T x := by
      unfold T
      split
      · rename_i e; rw [e,pow_zero]; omega
      · rw [show x%2=1 by omega,pow_one]; omega
    rw [bits, List.length_cons, grade, offset, h, hu, hq]
    rw [show t+1=1+t by omega, addq, add, h1, h2, pow_add, pow_add]
    refine ⟨by omega,rfl,?_⟩
    rw [pow_one]
    calc
      _ = 3^(q (T x) t) * (3^(x%2)*x+x%2) + 2*offset (bits (T x) t) := by ring
      _ = 2 * (3^(q (T x) t)*T x + offset (bits (T x) t)) := by rw [h3]; ring
      _ = _ := by rw [ha]; ring

lemma decode (w : List Bool) (y : ℕ) (hy : 0 < y) (x : ℤ)
    (he : (3:ℤ)^(grade w)*x + offset w = 2^w.length * (y:ℤ)) :
    0 < x ∧ bits x.toNat w.length = w ∧ f x.toNat w.length = y := by
  induction w generalizing x with
  | nil =>
    simp [grade,offset] at he
    subst x
    simp [hy,bits,f]
  | cons b w ih =>
    rw [grade,offset,List.length_cons,pow_succ,pow_add] at he
    push_cast at he
    let a : ℤ := 3^b.toNat * x + b.toNat
    have he' : (3:ℤ)^grade w * a + 2*(offset w:ℤ) = 2*(2^w.length*(y:ℤ)) := by
      unfold a
      convert he using 1 <;> ring
    have hm : ((3:ℤ)^grade w * a) % 2 = 0 := by omega
    have ho : ((3:ℤ)^grade w) % 2 = 1 := by
      suffices ∀ k : ℕ, ((3:ℤ)^k) % 2 = 1 from this _
      intro k
      induction k with
      | zero => decide
      | succ k h => rw [pow_succ]; omega
    rw [Int.mul_emod,ho] at hm
    have ha : a = 2*(a/2) := by omega
    have hc : (3:ℤ)^grade w*(a/2)+(offset w:ℤ)=2^w.length*(y:ℤ) := by
      apply mul_left_cancel₀ (show (2:ℤ)≠0 by decide)
      rw [← he']
      calc
        _ = 3^grade w * (2*(a/2))+2*(offset w:ℤ) := by ring
        _ = _ := by rw [← ha]
    obtain ⟨hz,hw,hf⟩ := ih (a/2) hc
    have hp : 0 < x ∧ decide (x.toNat % 2 = 1) = b ∧ T x.toNat = (a/2).toNat := by
      cases b <;> unfold T <;> simp [a] at ha hz ⊢ <;> split <;> omega
    rw [List.length_cons,bits,hp.2.1,hp.2.2,hw]
    rw [show w.length+1=1+w.length by omega, add, show f x.toNat 1=T x.toNat by rfl,
        hp.2.2,hf]
    exact ⟨hp.1,rfl,rfl⟩

lemma difference_witness (A B N : ℕ) (h : B%N = A%N) :
    ∃ z : ℤ, (N:ℤ)*z+B=A := by
  have hA := Nat.mod_add_div A N
  have hB := Nat.mod_add_div B N
  rw [h] at hB
  have he : N*(A/N)+B=N*(B/N)+A := by omega
  have he' := congrArg Nat.cast (α := ℕ) (β := ℤ) he
  refine ⟨(A/N:ℕ)-(B/N:ℕ),?_⟩
  push_cast at he'
  rw [mul_sub]
  omega

/-- The terminal zeros are implicit. The short word followed by
two zeros realizes a first arrival at 1 iff it passes one congruence. -/
theorem bridge_word (w : List Bool) :
    offset w % 3^grade w = (2^w.length*4) % 3^grade w ↔
    ∃ x : ℕ, 0 < x ∧ bits x w.length = w ∧ f x w.length = 4 ∧
      q x (w.length+2) = grade w ∧ f x (w.length+2) = 1 ∧
      (∀ j, j < w.length+2 → f x j ≠ 1) := by
  constructor
  · intro hm
    obtain ⟨z,hz⟩ := difference_witness _ _ _ hm
    push_cast at hz
    obtain ⟨hp, hw, hf⟩ := decode w 4 (by decide) z hz
    let x := z.toNat
    have hg : grade w = q x w.length := by
      have h := (emit x w.length).2.1
      rw [show bits x w.length=w from hw] at h
      exact h
    change f x w.length = 4 at hf
    refine ⟨x, by unfold x; omega, hw, hf, ?_, ?_, ?_⟩
    · rw [addq,hf,show q 4 2=0 by rfl,hg,add_zero]
    · rw [add,hf]; rfl
    · intro j hj he
      have h : f x (w.length+1) = 2 := by rw [f,hf]; rfl
      by_cases hle : j ≤ w.length
      · obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le hle
        rw [hd, add, he] at hf
        have := remains 1 d (Or.inl rfl)
        omega
      rw [show j=w.length+1 by omega,h] at he
      contradiction
  · rintro ⟨x,_,hw,hf,_⟩
    obtain ⟨_,hg,he⟩ := emit x w.length
    rw [hw] at hg
    rw [hw,hf,← hg] at he
    rw [← he, Nat.add_mod, Nat.mul_mod_right, zero_add, Nat.mod_mod]

#print axioms bridge_word

/-- The same prefix and prescribed first-arrival suffix have only one launch. -/
theorem bridge_unique (w : List Bool) (x y : ℕ)
    (hx : bits x w.length = w) (hy : bits y w.length = w)
    (ex : f x w.length = 4) (ey : f y w.length = 4) : x = y := by
  obtain ⟨_,gx,ax⟩ := emit x w.length
  obtain ⟨_,gy,ay⟩ := emit y w.length
  rw [hx] at gx
  rw [hy] at gy
  rw [ex,hx,← gx] at ax
  rw [ey,hy,← gy] at ay
  exact Nat.mul_left_cancel (show 0 < 3^grade w by positivity)
      (Nat.add_right_cancel (ax.trans ay.symm))

#print axioms bridge_unique
end TwoCounts
