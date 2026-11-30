import Std

namespace SquareCompatibility

def step (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else (3 * n + 1) / 2

def mult (n : Nat) : Nat := if n % 2 = 0 then 1 else 3

def run : Nat → Nat → Nat
  | 0, n => n
  | t + 1, n => run t (step n)

def slope : Nat → Nat → Nat
  | 0, _ => 1
  | t + 1, n => slope t (step n) * mult n

private theorem step_lift (n z : Nat) :
    step (n + 2*z) = step n + mult n*z := by
  have hp : (n+2*z)%2 = n%2 := by omega
  unfold step mult
  rw [hp]
  split <;> omega

theorem prefix_lift (t n z : Nat) :
    run t (n+2^t*z) = run t n + slope t n*z := by
  induction t generalizing n z with
  | zero => simp [run, slope]
  | succ t ih =>
    change run t (step (n+2^(t+1)*z)) = run t (step n) + slope t (step n)*mult n*z
    have h : 2^(t+1)*z = 2*(2^t*z) := by rw [Nat.pow_succ]; grind
    rw [h, step_lift]
    have h' : mult n*(2^t*z)=2^t*(mult n*z) := by grind
    rw [h', ih]
    grind

theorem four_segments :
    run 19 67 = 1 ∧ slope 19 67 = 6561 ∧
    run 14 201 = 1 ∧ slope 14 201 = 81 ∧
    run 13 4489 = 1199 ∧ slope 13 4489 = 2187 ∧
    run 13 40401 = 1199 ∧ slope 13 40401 = 243 := by decide

theorem square_pair_meets (h : Nat) :
    run 13 ((67+1048576*h)^2) = run 13 ((3*(67+1048576*h))^2) := by
  obtain ⟨_, _, _, _, h₁, h₂, h₃, h₄⟩ := four_segments
  let k := 17152*h+134217728*h^2
  have a : (67+1048576*h)^2=4489+2^13*k := by dsimp [k]; grind
  have b : (3*(67+1048576*h))^2=40401+2^13*(9*k) := by dsimp [k]; grind
  rw [a,b,prefix_lift,prefix_lift,h₁,h₂,h₃,h₄]
  omega

theorem root_endpoints (h : Nat) :
    run 19 (67+1048576*h) = 1+13122*h ∧
    run 14 (3*(67+1048576*h)) = 1+15552*h := by
  obtain ⟨h₁,h₂,h₃,h₄,_,_,_,_⟩ := four_segments
  have a : 67+1048576*h=67+2^19*(2*h) := by omega
  have b : 3*(67+1048576*h)=201+2^14*(192*h) := by omega
  constructor
  · rw [a,prefix_lift,h₁,h₂]; omega
  · rw [b,prefix_lift,h₃,h₄]; omega

theorem label_run {α : Type} (f : Nat → α) (hf : ∀ n, f (step n)=f n)
    (t n : Nat) : f (run t n)=f n := by
  induction t generalizing n with
  | zero => rfl
  | succ t ih => exact (ih (step n)).trans (hf n)

theorem label_double {α : Type} (f : Nat → α) (hf : ∀ n, f (step n)=f n) (n : Nat) :
    f (2*n)=f n := by
  have h : step (2*n)=n := by simp [step]
  rw [←hf (2*n),h]

private theorem shifted_four {α : Type} (f : Nat → α) (hf : ∀ n, f (step n)=f n) (n : Nat) :
    f (1+4*n)=f (1+3*n) := by
  have h : run 2 (1+4*n)=1+3*n := by
    change step (step (1+4*n))=1+3*n
    have a : step (1+4*n) = 2*(1+3*n) := by
      unfold step
      split <;> omega
    rw [a]; simp [step]
  exact (label_run f hf 2 _).symm.trans (congrArg f h)

theorem high_shift {α : Type} (f : Nat → α) (hf : ∀ n, f (step n)=f n)
    (hs : ∀ h, f (67+1048576*h) = f ((67+1048576*h)^2) ∧
               f (3*(67+1048576*h)) = f ((3*(67+1048576*h))^2))
    (h : Nat) : f (1+13122*h)=f (1+6561*h) := by
  obtain ⟨ha,hb⟩ := root_endpoints h
  obtain ⟨hc,hd⟩ := hs h
  have hp := square_pair_meets h
  have h₀ : f (1+13122*h)=f (1+15552*h) := by
    calc
      f (1+13122*h) = f (67+1048576*h) := ha ▸ label_run f hf 19 _
      _ = f ((67+1048576*h)^2) := hc
      _ = f (run 13 ((67+1048576*h)^2)) := (label_run f hf 13 _).symm
      _ = f (run 13 ((3*(67+1048576*h))^2)) := congrArg f hp
      _ = f ((3*(67+1048576*h))^2) := label_run f hf 13 _
      _ = f (3*(67+1048576*h)) := hd.symm
      _ = f (1+15552*h) := hb ▸ (label_run f hf 14 _).symm
  have h₁ := shifted_four f hf (3888*h)
  have h₂ := shifted_four f hf (2916*h)
  have h₃ := shifted_four f hf (2187*h)
  grind

private theorem odd_shift {α : Type} (f : Nat → α) (hf : ∀ n, f (step n)=f n)
    (n : Nat) (ho : n%2=1) : f n=f (1+3*n) := by
  have h : 2*step n=1+3*n := by unfold step; split <;> omega
  calc
    f n = f (step n) := (hf n).symm
    _ = f (2*step n) := (label_double f hf _).symm
    _ = f (1+3*n) := congrArg f h

theorem high_tripling {α : Type} (f : Nat → α) (hf : ∀ n, f (step n)=f n)
    (hs : ∀ h, f (67+1048576*h) = f ((67+1048576*h)^2) ∧
               f (3*(67+1048576*h)) = f ((3*(67+1048576*h))^2))
    (x : Nat) (ho : x%2=1) (hd : 2187 ∣ x) : f x=f (3*x) := by
  obtain ⟨a,ha⟩ := hd
  have h₁ := high_shift f hf hs a
  have h₂ := high_shift f hf hs (2*a)
  have h₃ := shifted_four f hf (3*x)
  have h₄ := odd_shift f hf x ho
  have h₅ := odd_shift f hf (3*x) (by omega)
  grind

theorem square_to_guarded_tripling {α : Type} (f : Nat → α) (hf : ∀ n, f (step n)=f n)
    (hs : ∀ h, f (67+1048576*h) = f ((67+1048576*h)^2) ∧
               f (3*(67+1048576*h)) = f ((3*(67+1048576*h))^2))
    (hm : ∀ h, f (243*(2*h+1))=f ((243*(2*h+1))^2))
    (h : Nat) : f (243*(2*h+1))=f (3*(243*(2*h+1))) := by
  let x := 243*(2*h+1)
  have ho : x%2=1 := by dsimp [x]; omega
  have he : (3*x)^2=9*x^2 := by grind
  have h₁ : f x=f (x^2) := hm h
  have h₂ : f (3*x)=f ((3*x)^2) := by
    have a : 3*x=243*(2*(3*h+1)+1) := by dsimp [x]; omega
    rw [a]; exact hm _
  have oddSquare : x^2%2=1 := by simp [Nat.pow_succ,Nat.mul_mod,ho]
  have hd : 2187 ∣ x^2 := by
    refine ⟨27*(2*h+1)^2,?_⟩
    dsimp [x]; grind
  have ht₁ := high_tripling f hf hs (x^2) oddSquare hd
  have ht₂ := high_tripling f hf hs (3*x^2) (by omega) (by
    obtain ⟨c,hc⟩ := hd
    exact ⟨3*c,by omega⟩)
  change f x=f (3*x)
  grind

#print axioms four_segments
#print axioms square_pair_meets
#print axioms square_to_guarded_tripling

end SquareCompatibility
