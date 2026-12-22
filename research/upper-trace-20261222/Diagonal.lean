import Std

/-!
A finite difference test at two adjacent word lengths.
This file is independent of the Fourier interpretation. The descent
reconstructs the argument of PR 146, THREE_RAY, with PR 225's
FullSquareCriterion as a prior Lean proof of the tripling step.
-/

namespace UpperDiagonal

def T (x : Nat) := if x % 2 = 0 then x/2 else (3*x+1)/2

def path : Nat → Nat → Nat
  | 0, x => x
  | n+1, x => path n (T x)

def Q : Nat → Nat → Nat
  | 0, _ => 0
  | n+1, x => x%2 + Q n (T x)

def Hit (x : Nat) := ∃ n, path n x = 1

def pick (m t x : Nat) : Int := if t ≤ Q m x then 1 else 0

def jump (m t x : Nat) : Int := pick m t x - pick m t (x-1)

def probe (s v : Nat) : Int :=
  jump (8*s+1) (4*s+1) (2^(s+1)*v) - jump (8*s) (4*s) (3*2^s*v)

theorem step_label (x : Nat) : Hit (T x) = Hit x := by
  apply propext
  constructor
  · rintro ⟨n,hn⟩
    exact ⟨n+1, hn⟩
  rintro ⟨n,hn⟩
  cases n with
  | zero =>
    change x = 1 at hn
    subst x
    exact ⟨1, by decide⟩
  | succ n => exact ⟨n,hn⟩

theorem pos_step (x : Nat) (hx : 0 < x) : 0 < T x := by
  unfold T
  split <;> omega

theorem halves (s l x : Nat) : Q (l+s) (2^s*x) = Q l x := by
  induction s with
  | zero => simp
  | succ s ih =>
    rw [← Nat.add_assoc, Q, Nat.pow_succ, show 2^s*2*x = 2*(2^s*x) by grind]
    have h (y : Nat) : T (2*y) = y := by unfold T; split <;> omega
    rw [h, Nat.mul_mod_right, Nat.zero_add, ih]

theorem cancellation (s v : Nat) (hv : 0 < v) :
    probe s v = pick (7*s) (4*s+1) v - pick (7*s) (4*s) (3*v) := by
  let y := 2^s*v
  have hy : 0 < y := Nat.mul_pos (Nat.pow_pos (by decide)) hv
  have h1 : 2^(s+1)*v = 2*y := by unfold y; rw [Nat.pow_succ]; grind
  have h2 : 3*2^s*v = 3*y := by unfold y; grind
  have h3 : pick (8*s+1) (4*s+1) (2*y-1) = pick (8*s) (4*s) (3*y-1) := by
    have he : T (2*y-1) = 3*y-1 := by unfold T; split <;> omega
    unfold pick
    rw [Q, he]
    split <;> split <;> omega
  have h4 : Q (8*s+1) (2*y) = Q (7*s) v := by
    rw [← h1, show 8*s+1 = 7*s+(s+1) by omega, halves]
  have h5 : Q (8*s) (3*y) = Q (7*s) (3*v) := by
    rw [show 3*y = 2^s*(3*v) by unfold y; grind, show 8*s = 7*s+s by omega, halves]
  unfold probe jump
  rw [h1, h2, h3]
  unfold pick
  rw [h4, h5]
  omega

theorem missed (m x : Nat) (hx : 0 < x) (hm : ¬ Hit x) :
    2^m * 3^(Q m x) ≤ 10^(Q m x) * x := by
  induction m generalizing x with
  | zero => simp [Q]; omega
  | succ m ih =>
    have hn : x ≠ 1 := fun he => hm ⟨0,he⟩
    have hs := ih (T x) (pos_step x hx) (by rw [step_label]; exact hm)
    rw [Q, Nat.pow_add, Nat.pow_add, Nat.pow_succ]
    have hu : 2*3^(x%2)*T x ≤ 10^(x%2)*x := by
      unfold T
      split
      · rename_i h; rw [h]; simp; omega
      · rw [show x%2=1 by omega]; simp; omega
    calc
      _ = (2*3^(x%2)) * (2^m * 3^(Q m (T x))) := by grind
      _ ≤ (2*3^(x%2)) * (10^(Q m (T x)) * T x) := Nat.mul_le_mul_left _ hs
      _ = 10^(Q m (T x)) * (2*3^(x%2)*T x) := by grind
      _ ≤ 10^(Q m (T x)) * (10^(x%2)*x) := Nat.mul_le_mul_left _ hu
      _ = _ := by grind

theorem separation (s : Nat) : (s+28)*10000^s ≤ 28*10368^s := by
  induction s with
  | zero => decide
  | succ s ih =>
    rw [Nat.pow_succ, Nat.pow_succ]
    calc
      _ = ((s+1+28)*10000)*10000^s := by grind
      _ ≤ ((s+28)*10368)*10000^s := Nat.mul_le_mul_right _ (by omega)
      _ = 10368*((s+28)*10000^s) := by grind
      _ ≤ 10368*(28*10368^s) := Nat.mul_le_mul_left _ ih
      _ = _ := by grind

theorem miss_count (s x : Nat) (hx : 0 < x) (hm : ¬ Hit x) (hs : 28*x ≤ s) :
    4*s < Q (7*s) x := by
  apply Classical.byContradiction
  intro h
  let a := Q (7*s) x
  let b := 4*s-a
  have he : 4*s = a+b := by unfold a b; omega
  have hu : 10368^s ≤ 10000^s * x := by
    rw [show 10368=2^7*3^4 by decide, Nat.mul_pow, ← Nat.pow_mul, ← Nat.pow_mul,
        show 10000=10^4 by decide, ← Nat.pow_mul, he, Nat.pow_add, Nat.pow_add]
    calc
      _ = (2^(7*s) * 3^a) * 3^b := by grind
      _ ≤ (10^a*x) * 10^b := Nat.mul_le_mul (missed _ _ hx hm)
                                  (Nat.pow_le_pow_left (by decide) _)
      _ = _ := by grind
  have hv := Nat.le_trans (separation s) (Nat.mul_le_mul_left 28 hu)
  rw [show 28*(10000^s*x)=28*x*10000^s by grind] at hv
  exact (Nat.not_le_of_gt (Nat.mul_lt_mul_of_pos_right
    (show 28*x < s+28 by omega) (Nat.pow_pos (by decide : 0 < 10000)))) hv

theorem pair_bound (n x : Nat) (hp : x=1 ∨ x=2) : 2*Q n x ≤ n+1 := by
  match n with
  | 0 => simp [Q]
  | 1 => rcases hp with rfl|rfl <;> decide
  | n+2 =>
    have hr := pair_bound n x hp
    rcases hp with rfl|rfl <;>
      simp only [Q, show T 1 = 2 by decide, show T 2 = 1 by decide] at * <;> omega

theorem hit_count (t x : Nat) (ht : path t x = 1) (n : Nat) (hn : t ≤ n) :
    2*Q n x ≤ n+t+1 := by
  induction t generalizing x n with
  | zero =>
    change x=1 at ht
    exact pair_bound n x (Or.inl ht)
  | succ t ih =>
    cases n with
    | zero => omega
    | succ n =>
      have hu := ih (T x) ht n (by omega)
      rw [Q]
      omega

noncomputable def verdict (x : Nat) : Int := by
  classical
  exact if Hit x then 0 else 1

theorem eventual (x : Nat) (hx : 0 < x) :
    ∃ N, ∀ s ≥ N, ∀ t, 4*s ≤ t → t ≤ 4*s+1 → pick (7*s) t x = verdict x := by
  classical
  by_cases h : Hit x
  · obtain ⟨u,hu⟩ := h
    refine ⟨u+2, ?_⟩
    intro s hs t ht _
    have hb := hit_count u x hu (7*s) (by omega)
    have hh : Hit x := ⟨u,hu⟩
    simp [pick, verdict, hh, show ¬ t ≤ Q (7*s) x by omega]
  · refine ⟨28*x, ?_⟩
    intro s hs t _ ht
    have hb := miss_count s x hx h hs
    simp [pick, verdict, h, show t ≤ Q (7*s) x by omega]

theorem eventual_probe (v : Nat) (hv : 0 < v) :
    ∃ N, ∀ s ≥ N, probe s v = verdict v - verdict (3*v) := by
  obtain ⟨a,ha⟩ := eventual v hv
  obtain ⟨b,hb⟩ := eventual (3*v) (by omega)
  refine ⟨a+b, ?_⟩
  intro s hs
  rw [cancellation s v hv, ha s (by omega) _ (by omega) (by omega),
    hb s (by omega) _ (by omega) (by omega)]
/- The descent below uses only the first theorem of PR 146. -/

theorem double (x : Nat) : Hit (2*x) = Hit x := by
  have h := step_label (2*x)
  rw [show T (2*x) = x by unfold T; split <;> omega] at h
  exact h.symm

theorem on_path (n x : Nat) : Hit (path n x) = Hit x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => rw [path, ih, step_label]

theorem neighbors (x : Nat) (h : x%8=5 ∨ x%16=3) : Hit (x-1) = Hit x := by
  rcases h with ha|hb
  · let u := x/8
    have hx : x = 8*u+5 := by unfold u; omega
    have ha1 : path 3 (x-1) = 3*u+2 := by
      simp only [path]
      rw [show T (x-1) = 4*u+2 by unfold T; split <;> omega]
      rw [show T (4*u+2) = 2*u+1 by unfold T; split <;> omega]
      rw [show T (2*u+1) = 3*u+2 by unfold T; split <;> omega]
    have hb1 : path 3 (x) = 3*u+2 := by
      simp only [path]
      rw [show T (x) = 12*u+8 by unfold T; split <;> omega]
      rw [show T (12*u+8) = 6*u+4 by unfold T; split <;> omega]
      rw [show T (6*u+4) = 3*u+2 by unfold T; split <;> omega]
    exact (on_path 3 _).symm.trans ((congrArg Hit (ha1.trans hb1.symm)).trans (on_path 3 _))
  · let u := x/16
    have hx : x = 16*u+3 := by unfold u; omega
    have ha1 : path 4 (x-1) = 9*u+2 := by
      simp only [path]
      rw [show T (x-1) = 8*u+1 by unfold T; split <;> omega]
      rw [show T (8*u+1) = 12*u+2 by unfold T; split <;> omega]
      rw [show T (12*u+2) = 6*u+1 by unfold T; split <;> omega]
      rw [show T (6*u+1) = 9*u+2 by unfold T; split <;> omega]
    have hb1 : path 4 (x) = 9*u+2 := by
      simp only [path]
      rw [show T (x) = 24*u+5 by unfold T; split <;> omega]
      rw [show T (24*u+5) = 36*u+8 by unfold T; split <;> omega]
      rw [show T (36*u+8) = 18*u+4 by unfold T; split <;> omega]
      rw [show T (18*u+4) = 9*u+2 by unfold T; split <;> omega]
    exact (on_path 4 _).symm.trans ((congrArg Hit (ha1.trans hb1.symm)).trans (on_path 4 _))

theorem exchange (x : Nat) (hx : 0 < x) : Hit (2*x-1) = Hit (3*x-1) := by
  have he : T (2*x-1) = 3*x-1 := by unfold T; split <;> omega
  exact (step_label _).symm.trans (congrArg Hit he)

def Triple := ∀ x : Nat, 0 < x → Hit x = Hit (3*x)

theorem four (h : Triple) (x : Nat) (hx : 0 < x) : Hit (4*x-1) = Hit (8*x-1) := by
  calc
    _ = Hit (2*(2*x)-1) := by congr 1; omega
    _ = Hit (3*(2*x)-1) := exchange _ (by omega)
    _ = Hit (2*(3*x)-1) := by congr 1; omega
    _ = Hit (3*(3*x)-1) := exchange _ (by omega)
    _ = Hit (2*(2*(3*(3*x)-1))) := by rw [double, double]
    _ = Hit (T (3*(8*x-1))) := by congr 1; unfold T; split <;> omega
    _ = Hit (8*x-1) := by rw [step_label, ← h _ (by omega)]

theorem reduce_four (h : Triple) (x : Nat) (hx : 0 < x) :
    Hit (4*x-1) = Hit x := by
  have move (y : Nat) (hy : 0 < y) : Hit (4*y-1) = Hit (4*(3*y)-1) := by
    have he := exchange (4*y) (by omega)
    rw [four h y hy, show 8*y-1 = 2*(4*y)-1 by omega, he]
    congr 1
    omega
  have after_moves (y : Nat) (hy : 0 < y) : Hit (4*y-1) = Hit (9*y-1) := by
    have ha := exchange (2*y) (by omega)
    have hb := exchange (3*y) (by omega)
    rw [show 4*y-1=2*(2*y)-1 by omega, ha, show 3*(2*y)=2*(3*y) by omega, hb]
    congr 1
    omega
  induction x using Nat.strongRecOn with
  | ind x ih =>
    by_cases he : x%2=0
    · let y := x/2
      have hy : 0 < y := by unfold y; omega
      have heq : x = 2*y := by unfold y; omega
      rw [show 4*x-1=8*y-1 by omega, ← four h y hy, ih y (by omega) hy, heq, double]
    have hop : x%2=1 := by omega
    have loop (i : Nat) : Hit (4*x-1) = Hit (4*(3^i*x)-1) ∧ Hit x = Hit (3^i*x) := by
      induction i with
      | zero => simp
      | succ i hi =>
        have hp : 0 < 3^i*x := Nat.mul_pos (Nat.pow_pos (by decide)) hx
        rw [Nat.pow_succ, show 3^i*3*x = 3*(3^i*x) by grind]
        exact ⟨hi.1.trans (move _ hp), hi.2.trans (h _ hp)⟩
    have hp : ∃ i : Nat, 9*(3^i*x)%8=5 ∨ 9*(3^i*x)%16=3 := by
      have check : ∀ r : Fin 16, r.val%2=1 → ∃ a : Fin 4,
          9*(3^a.val*r.val)%16=5 ∨ 9*(3^a.val*r.val)%16=13 ∨
          9*(3^a.val*r.val)%16=3 := by decide
      obtain ⟨a,ha⟩ := check ⟨x%16, by omega⟩ (by simp; omega)
      have hb : 9*(3^a.val*x)%16 = 9*(3^a.val*(x%16))%16 := by
        rw [← Nat.mul_assoc, ← Nat.mul_assoc, Nat.mul_mod,
            Nat.mul_mod (9*3^a.val) (x%16), Nat.mod_mod]
      exact ⟨a.val, by dsimp at ha; omega⟩
    obtain ⟨i,hi⟩ := hp
    have hy : 0 < 3^i*x := Nat.mul_pos (Nat.pow_pos (by decide)) hx
    rw [(loop i).1, after_moves _ hy, neighbors _ hi, (loop i).2, h _ hy]
    exact (by
      have hh := h (3*(3^i*x)) (by omega)
      rw [hh, show 9*(3^i*x)=3*(3*(3^i*x)) by omega])

theorem all_of_triple (h : Triple) (x : Nat) (hx : 0 < x) : Hit x := by
  induction x using Nat.strongRecOn with
  | ind x ih =>
    by_cases he : x=1
    · exact ⟨0,he⟩
    by_cases hb : x%2=0
    · have hu := ih (x/2) (by omega) (by omega)
      rw [← double (x/2), show 2*(x/2)=x by omega] at hu
      exact hu
    by_cases hc : x%4=1
    · rw [← step_label x, ← step_label (T x)]
      have hu : T (T x) = 3*(x/4)+1 := by unfold T; split <;> split <;> omega
      rw [hu]
      exact ih _ (by omega) (by omega)
    have hu := reduce_four h (x/4+1) (by omega)
    rw [show 4*(x/4+1)-1=x by omega] at hu
    rw [hu]
    exact ih _ (by omega) (by omega)

/-- The unproved side asks for a zero at arbitrarily late scales for each v. -/
theorem criterion :
    (∀ x : Nat, 0 < x → Hit x) ↔
    (∀ v : Nat, 0 < v → ∀ b : Nat, ∃ s ≥ b, probe s v = 0) := by
  classical
  constructor
  · intro h v hv b
    obtain ⟨N,hN⟩ := eventual_probe v hv
    refine ⟨N+b,by omega,?_⟩
    rw [hN _ (by omega)]
    simp [verdict, h v hv, h (3*v) (by omega)]
  intro h
  apply all_of_triple
  intro x hx
  obtain ⟨N,hN⟩ := eventual_probe x hx
  obtain ⟨s,hs,hs0⟩ := h x hx N
  rw [hN _ hs] at hs0
  by_cases a : Hit x <;> by_cases b : Hit (3*x) <;> simp [verdict,a,b] at *

/- A smaller, directed test. The Fourier filter in Single is separate. -/

def Allowed (v : Nat) := v%8=7 ∨ v%32=21

def Forward := ∀ v : Nat, Allowed v → Hit v → Hit (3*v)

theorem down (hf : Forward) (h : Nat) (hp : 0 < h) :
    Hit (8*h-1) → Hit (4*h-1) := by
  intro hu
  have hv := hf (8*h-1) (Or.inl (by omega)) hu
  rw [← step_label, show T (3*(8*h-1)) = 2*(2*(9*h-1)) by
        unfold T; split <;> omega, double, double] at hv
  rw [show 4*h-1 = 2*(2*h)-1 by omega, exchange _ (by omega),
      show 3*(2*h)=2*(3*h) by omega, exchange _ (by omega),
      show 3*(3*h)-1=9*h-1 by omega]
  exact hv

theorem lower (hf : Forward) (u t d : Nat) (hu : 0 < u) :
    Hit (2^(t+d)*(4*u)-1) → Hit (2^t*(4*u)-1) := by
  induction d with
  | zero => simp
  | succ d ih =>
    intro hh
    have hp : 0 < 2^(t+d)*u := Nat.mul_pos (Nat.pow_pos (by decide)) hu
    rw [← Nat.add_assoc, Nat.pow_succ,
      show 2^(t+d)*2*(4*u)=8*(2^(t+d)*u) by grind] at hh
    have hs := down hf _ hp hh
    apply ih
    rwa [show 2^(t+d)*(4*u)=4*(2^(t+d)*u) by grind]

theorem lift_unit (hf : Forward) (z : Nat) (hz : 0 < z) (h3 : z%3=1)
    (h32 : z%32=0) (h : Hit z) : Hit (z-1) := by
  let w := z/3
  have hw : z=3*w+1 := by unfold w; omega
  have ha : Allowed w := Or.inr (by omega)
  have hodd : w%2=1 := by omega
  have he : T w = T z := by unfold T; split <;> split <;> omega
  have hs : Hit w := by rwa [← step_label w, he, step_label]
  rw [show z-1=3*w by omega]
  exact hf w ha hs

theorem two_unit (t : Nat) : 2^t%3=1 ∨ 2^t%3=2 := by
  induction t with
  | zero => decide
  | succ t ih =>
    rw [Nat.pow_succ, Nat.mul_mod]
    rcases ih with ha|ha <;> rw [ha] <;> decide

theorem from_unit (hf : Forward) (u t : Nat) (hu : 0 < u) (ht : u%3 ≠ 0)
    (h : Hit u) : Hit (2^t*(4*u)-1) := by
  let z := 2^t*(4*u)
  have hz : 0 < z := Nat.mul_pos (Nat.pow_pos (by decide)) (by omega)
  have hs : Hit z := by
    unfold z
    clear hz
    induction t with
    | zero => simpa [show 4*u=2*(2*u) by omega, double] using h
    | succ k ih => rw [Nat.pow_succ, show 2^k*2*(4*u)=2*(2^k*(4*u)) by grind, double]; exact ih
  have hc : z%3=1 ∨ z%3=2 := by
    unfold z
    rw [Nat.mul_mod, Nat.mul_mod 4]
    have hv : u%3=1 ∨ u%3=2 := by omega
    rcases two_unit t with ha|ha <;> rcases hv with hb|hb <;> rw [ha,hb] <;> decide
  have h32 : Hit (32*z) := by
    rw [show 32*z=2*(2*(2*(2*(2*z)))) by omega]
    simpa only [double] using hs
  rcases hc with a|a
  · apply lower hf u t 6 hu
    rw [Nat.pow_add, show 2^t*2^6*(4*u)=64*z by unfold z; grind]
    apply lift_unit hf _ (by omega) (by omega) (by omega)
    rw [show 64*z=2*(32*z) by omega, double]
    exact h32
  · apply lower hf u t 5 hu
    rw [Nat.pow_add, show 2^t*2^5*(4*u)=32*z by unfold z; grind]
    exact lift_unit hf _ (by omega) (by omega) (by omega) h32

theorem from_smaller (hf : Forward) (u : Nat) (hu : 0 < u)
    (ih : ∀ j, 0 < j → j ≤ u → Hit j) (t : Nat) : Hit (2^t*(4*u)-1) := by
  induction u using Nat.strongRecOn generalizing t with
  | ind u h =>
    by_cases hd : u%3=0
    · let v := u/3
      have hv : 0 < v := by unfold v; omega
      have he : u=3*v := by unfold v; omega
      have hit := h v (by omega) hv (fun j hj hb => ih j hj (by omega)) (t+1)
      rw [Nat.pow_succ, show 2^t*2*(4*v)=2*(2^t*(4*v)) by grind,
        exchange _ (Nat.mul_pos (Nat.pow_pos (by decide)) (by omega))] at hit
      rwa [he,show 2^t*(4*(3*v))=3*(2^t*(4*v)) by grind]
    exact from_unit hf _ _ hu hd (ih _ hu (by omega))

theorem all_of_forward (hf : Forward) (x : Nat) (hx : 0 < x) : Hit x := by
  induction x using Nat.strongRecOn with
  | ind x ih =>
    by_cases he : x=1
    · exact ⟨0,he⟩
    by_cases hb : x%2=0
    · rw [← step_label, show T x = x/2 by unfold T; simp [hb]]
      exact ih _ (by omega) (by omega)
    by_cases hc : x%4=1
    · rw [← step_label x, ← step_label (T x)]
      have hu : T (T x) = 3*(x/4)+1 := by unfold T; split <;> split <;> omega
      rw [hu]
      exact ih _ (by omega) (by omega)
    let u := x/4+1
    have hu : x = 4*u-1 := by unfold u; omega
    have h := from_smaller hf u (by omega) (fun j hj hb => ih j (by omega) hj) 0
    simpa only [Nat.pow_zero, Nat.one_mul, ← hu] using h

theorem single (v s : Nat) (hv : Allowed v) (hs : 0 < s) :
    jump (7*s) (4*s) (3*v+1) = probe s v := by
  unfold Allowed at hv
  have hp : 0 < v := by omega
  have ho : v%2=1 := by omega
  have ht : T (3*v+1) = T v := by unfold T; split <;> split <;> omega
  have hq : Q (7*s) v = 1 + Q (7*s) (3*v+1) := by
    rw [show 7*s=7*s-1+1 by omega]
    simp only [Q, ht]
    omega
  rw [cancellation s v hp]
  unfold jump pick
  rw [Nat.add_sub_cancel]
  split <;> split <;> split <;> omega

theorem single_criterion :
    (∀ x : Nat, 0 < x → Hit x) ↔
    (∀ v, Allowed v → ∀ b : Nat, ∃ s ≥ b, 0 ≤ jump (7*s) (4*s) (3*v+1)) := by
  classical
  constructor
  · intro h v hv b
    have hp : 0 < v := by unfold Allowed at hv; omega
    obtain ⟨s,hs,he⟩ := criterion.mp h v hp (b+1)
    exact ⟨s, by omega, by rw [single _ _ hv (by omega), he]; decide⟩
  intro h
  apply all_of_forward
  intro v hv hit
  have hp : 0 < v := by unfold Allowed at hv; omega
  obtain ⟨N,hN⟩ := eventual_probe v hp
  obtain ⟨s,hs,he⟩ := h v hv (N+1)
  rw [single _ _ hv (by omega), hN s (by omega)] at he
  apply Classical.byContradiction
  intro hbad
  simp [verdict, hit, hbad] at he

end UpperDiagonal
#print axioms UpperDiagonal.cancellation
#print axioms UpperDiagonal.eventual_probe
#print axioms UpperDiagonal.criterion
#print axioms UpperDiagonal.single_criterion
