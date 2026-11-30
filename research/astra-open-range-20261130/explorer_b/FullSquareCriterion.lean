import SquareCompatibility

namespace FullSquareCriterion

open SquareCompatibility

private theorem mul_pow_label {α : Type} {f : Nat → α} {b : Nat}
    (h : ∀ n, f n = f (b*n)) (n j : Nat) : f n = f (b^j*n) := by
  induction j with
  | zero => simp
  | succ j ih =>
    calc
      f n = f (b^j*n) := ih
      _ = f (b*(b^j*n)) := h _
      _ = f (b^(j+1)*n) := by rw [Nat.pow_succ]; grind

private theorem actual_pow_two {α : Type} {f : Nat → α}
    (hf : ∀ n, f (step n)=f n) (n j : Nat) : f n = f (2^j*n) :=
  mul_pow_label (fun z => (label_double f hf z).symm) n j

private theorem repeated_square {α : Type} {f : Nat → α}
    (hs : ∀ n, f n = f (n^2)) (n j : Nat) : f n=f (n^(2^j)) := by
  induction j with
  | zero => simp
  | succ j ih =>
    calc
      f n = f (n^(2^j)) := ih
      _ = f ((n^(2^j))^2) := hs _
      _ = f (n^(2^(j+1))) := by rw [←Nat.pow_mul, Nat.pow_succ]

private theorem triple_chain {α : Type} {f : Nat → α} {n : Nat}
    (ht : ∀ i, f (3^i*n)=f (3*(3^i*n))) (j : Nat) : f n=f (3^j*n) := by
  induction j with
  | zero => simp
  | succ j ih =>
    calc
      f n = f (3^j*n) := ih
      _ = f (3*(3^j*n)) := ht _
      _ = f (3^(j+1)*n) := by rw [Nat.pow_succ]; grind

private theorem odd_three_pow (i : Nat) : 3^i%2=1 := by
  rw [Nat.pow_mod]; simp

private theorem odd_mult_power (n i : Nat) (ho : n%2=1) : (3^i*n)%2=1 := by
  rw [Nat.mul_mod, odd_three_pow, ho]

private theorem multiple_three {α : Type} {f : Nat → α}
    (hf : ∀ n, f (step n)=f n) (hs : ∀ n, f n=f (n^2))
    (n : Nat) (ho : n%2=1) (h3 : 3∣n) : f n=f (3*n) := by
  have hpow : 2187∣n^8 := by
    obtain ⟨k,hk⟩ := h3
    exact ⟨3*k^8,by rw [hk, Nat.mul_pow]; omega⟩
  have hodd : n^8%2=1 := by rw [Nat.pow_mod,ho]
  have h := @triple_chain α f (n^8) (fun i =>
    high_tripling f hf (fun j => ⟨hs _,hs _⟩) (3^i*n^8) (odd_mult_power _ _ hodd)
      (Nat.dvd_mul_left_of_dvd hpow _)) 8
  have hc : (3*n)^8=3^8*n^8 := Nat.mul_pow _ _ _
  have h₁ : f n=f (n^8) := repeated_square hs n 3
  have h₂ : f (3*n)=f ((3*n)^8) := repeated_square hs (3*n) 3
  rw [hc] at h₂
  exact h₁.trans (h.trans h₂.symm)

private theorem odd_minus {α : Type} {f : Nat → α}
    (hf : ∀ n, f (step n)=f n) (n : Nat) (hn : n>0) :
    f (2*n-1)=f (3*n-1) := by
  have h : step (2*n-1)=3*n-1 := by unfold step; split <;> omega
  exact (hf _).symm.trans (congrArg f h)

private theorem exchange_powers {α : Type} {f : Nat → α}
    (hf : ∀ n, f (step n)=f n) (j n : Nat) (hn : n>0) :
    f (2^j*n-1)=f (3^j*n-1) := by
  induction j generalizing n with
  | zero => simp
  | succ j ih =>
    have hp : 3^j*n>0 := Nat.mul_pos (Nat.pow_pos (by decide)) hn
    calc
      f (2^(j+1)*n-1) = f (2^j*(2*n)-1) := by rw [Nat.pow_succ]; grind
      _ = f (3^j*(2*n)-1) := ih _ (by omega)
      _ = f (2*(3^j*n)-1) := by grind
      _ = f (3*(3^j*n)-1) := odd_minus hf _ hp
      _ = f (3^(j+1)*n-1) := by rw [Nat.pow_succ]; grind

private theorem adjacent_lift {α : Type} {f : Nat → α}
    (hf : ∀ n, f (step n)=f n) (r t n : Nat) (hr : 0<r)
    (hrem : n%2^t=r)
    (hbase : run t (r-1)=run t r) (hslope : slope t (r-1)=slope t r) :
    f (n-1)=f n := by
  let k := n/2^t
  have hk : n=r+2^t*k := by
    have h := Nat.mod_add_div n (2^t)
    dsimp [k]; omega
  have hk' : n-1=r-1+2^t*k := by omega
  have ha : run t (n-1)=run t n := by
    calc
      run t (n-1)=run t (r-1)+slope t (r-1)*k := by rw [hk',prefix_lift]
      _ = run t r+slope t r*k := by rw [hbase,hslope]
      _ = run t (r+2^t*k) := (prefix_lift t r k).symm
      _ = run t n := congrArg (run t) hk.symm
  exact (label_run f hf t _).symm.trans ((congrArg f ha).trans (label_run f hf t _))

set_option maxRecDepth 20000 in
set_option maxHeartbeats 2000000 in
private theorem odd_unit_residues (x : Nat) (ho : x%2=1) (hu : x%3≠0) :
    x^128%512=1 ∧ (x^128%9=1 ∨ x^128%9=4 ∨ x^128%9=7) := by
  have h₂ : ∀ r : Fin 512, r.val%2=1 → r.val^128%512=1 := by decide
  have h₃ : ∀ r : Fin 9, r.val%3≠0 →
      r.val^128%9=1 ∨ r.val^128%9=4 ∨ r.val^128%9=7 := by decide
  constructor
  · rw [Nat.pow_mod]
    exact h₂ ⟨x%512,by omega⟩ (by simp; omega)
  · simpa only [Nat.pow_mod x] using h₃ ⟨x%9,by omega⟩ (by simp; omega)

set_option exponentiation.threshold 512 in
private theorem phase_choice {y : Nat} (h₂ : y%512=1)
    (h₃ : y%9=1 ∨ y%9=4 ∨ y%9=7) :
    ∃ e : Nat, e>0 ∧ (2^e*y)%9=1 ∧ (3^e*y)%512=369 := by
  rcases h₃ with ha|ha|ha
  · refine ⟨108,by decide,?_,?_⟩
    · rw [Nat.mul_mod,ha] <;> decide
    · rw [Nat.mul_mod,h₂] <;> decide
  · refine ⟨364,by decide,?_,?_⟩
    · rw [Nat.mul_mod,ha] <;> decide
    · rw [Nat.mul_mod,h₂] <;> decide
  · refine ⟨236,by decide,?_,?_⟩
    · rw [Nat.mul_mod,ha] <;> decide
    · rw [Nat.mul_mod,h₂] <;> decide

private theorem nonunit_ladder {α : Type} {f : Nat → α}
    (hf : ∀ n, f (step n)=f n) (hs : ∀ n, f n=f (n^2))
    (y j : Nat) (hy : y%2=1) : f (3*y)=f (3^(j+1)*y) := by
  have h := @triple_chain α f (3*y) (fun i =>
    multiple_three hf hs _ (odd_mult_power _ _ (by omega))
      ⟨3^i*y,by grind⟩) j
  simpa only [Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h

private theorem unit_power_tripling {α : Type} {f : Nat → α}
    (hf : ∀ n, f (step n)=f n) (hs : ∀ n, f n=f (n^2))
    (y e : Nat) (hy : y%2=1) (he : e>0) (h₉ : (2^e*y)%9=1)
    (h₅₁₂ : (3^e*y)%512=369) : f y=f (3*y) := by
  let m := 2^e*y/9
  have h₀ : 2^e*y=9*m+1 := by
    have H := Nat.mod_add_div (2^e*y) 9
    dsimp [m]; omega
  obtain ⟨d,hd⟩ : ∃ d, e=d+1 := ⟨e-1,by omega⟩
  have h_even : 2^e*y=2*(2^d*y) := by rw [hd,Nat.pow_succ]; grind
  have h_odd : (3*m)%2=1 := by omega
  have hpre : step (3*m)=2^d*y := by
    unfold step; rw [h_odd]; simp; omega
  have hstep : f (3*m)=f y :=
    (hf _).symm.trans ((congrArg f hpre).trans (actual_pow_two hf y d).symm)
  have htr : f (3*m)=f (3*(3*m)) := multiple_three hf hs _ h_odd ⟨m,rfl⟩
  have hroot : 3*(3*m)=2^e*y-1 := by omega
  have hadj : f (3^e*y-1)=f (3^e*y) :=
    adjacent_lift hf 369 9 (3^e*y) (by decide) h₅₁₂ (by decide) (by decide)
  have hlast : f (3*y)=f (3^e*y) := hd ▸ nonunit_ladder hf hs y d hy
  exact hstep.symm.trans (htr.trans ((congrArg f hroot).trans
    ((exchange_powers hf e y (by omega)).trans (hadj.trans hlast.symm))))

theorem square_implies_tripling {α : Type} {f : Nat → α}
    (hf : ∀ n, f (step n)=f n) (hs : ∀ n, f n=f (n^2)) (x : Nat) :
    f x=f (3*x) := by
  induction x using Nat.strongRecOn with
  | ind x ih =>
    by_cases hz : x=0
    · simp [hz]
    by_cases he : x%2=0
    · let u := x/2
      have hu : x=2*u := by dsimp [u]; omega
      have hlt : u<x := by omega
      have h₁ : f x=f u := hu ▸ label_double f hf u
      have h₂ : f (3*x)=f (3*u) := by
        have ha : 3*x=2*(3*u) := by omega
        rw [ha]; exact label_double f hf _
      exact h₁.trans ((ih u hlt).trans h₂.symm)
    have ho : x%2=1 := by omega
    by_cases h3 : 3∣x
    · exact multiple_three hf hs x ho h3
    have hu : x%3≠0 := by omega
    obtain ⟨ha,hb⟩ := odd_unit_residues x ho hu
    obtain ⟨e,he,hc,hd⟩ := phase_choice ha hb
    let y := x^128
    have hy : y%2=1 := by dsimp [y]; rw [Nat.pow_mod,ho]
    have hfirst : f x=f y := repeated_square hs x 7
    have hp : f y=f (3*y) := unit_power_tripling hf hs y e hy he hc hd
    have hl : f (3*y)=f (3^128*y) := nonunit_ladder hf hs y 127 hy
    have hend : f (3*x)=f ((3*x)^128) := repeated_square hs (3*x) 7
    rw [Nat.mul_pow] at hend
    exact hfirst.trans (hp.trans (hl.trans hend.symm))

private theorem four_eight {α : Type} {f : Nat → α}
    (hf : ∀ n, f (step n)=f n) (ht : ∀ n, f n=f (3*n))
    (h : Nat) (hp : h>0) : f (4*h-1)=f (8*h-1) := by
  have h₁ : f (4*h-1)=f (9*h-1) := exchange_powers hf 2 h hp
  have h₂ : step (3*(8*h-1))=4*(9*h-1) := by unfold step; split <;> omega
  have h₃ : f (9*h-1)=f (4*(9*h-1)) := actual_pow_two hf _ 2
  exact h₁.trans (h₃.trans ((congrArg f h₂.symm).trans ((hf _).trans (ht _).symm)))

private theorem near_minus_power {α : Type} {f : Nat → α}
    (hf : ∀ n, f (step n)=f n) (ht : ∀ n, f n=f (3*n))
    (h j : Nat) (hp : h>0) : f (4*h-1)=f (3^(2+j)*h-1) := by
  have hgrow : ∀ i, f (4*h-1)=f (4*(2^i*h)-1) := by
    intro i
    induction i with
    | zero => simp
    | succ i ih =>
      have hnext := four_eight hf ht (2^i*h) (Nat.mul_pos (Nat.pow_pos (by decide)) hp)
      have hmul : 8*(2^i*h)=4*(2^(i+1)*h) := by rw [Nat.pow_succ]; grind
      exact ih.trans ((congrArg f (congrArg (fun x : Nat => x-1) hmul)) ▸ hnext)
  have hsmall : 4*(2^j*h)=2^(2+j)*h := by rw [Nat.pow_add]; grind
  exact (hgrow j).trans ((congrArg f (congrArg (fun x : Nat => x-1) hsmall)).trans
    (exchange_powers hf (2+j) h hp))

private theorem small_phase (n : Nat) (ho : n%2=1) :
    ∃ j : Nat, (3^(2+j)*n)%8=5 ∨ (3^(2+j)*n)%16=3 := by
  let r : Fin 16 := ⟨n%16,by omega⟩
  have hc : ∀ u : Fin 16, u.val%2=1 →
      ∃ k : Fin 4, (3^(2+k.val)*u.val)%16=5 ∨
                   (3^(2+k.val)*u.val)%16=13 ∨ (3^(2+k.val)*u.val)%16=3 := by decide
  have hr : r.val%2=1 := by dsimp [r]; omega
  obtain ⟨k,hk⟩ := hc r hr
  have hh : (3^(2+k.val)*n)%16=(3^(2+k.val)*r.val)%16 := by
    dsimp [r]; rw [Nat.mul_mod, Nat.mul_mod (3^(2+k.val)) (n%16), Nat.mod_mod]
  exact ⟨k.val,by omega⟩

private theorem short_descent {α : Type} {f : Nat → α}
    (hf : ∀ n, f (step n)=f n) (ht : ∀ n, f n=f (3*n))
    (h : Nat) (hp : h>0) : f (4*h-1)=f h := by
  induction h using Nat.strongRecOn with
  | ind h ih =>
    by_cases he : h%2=0
    · let u := h/2
      have hu : h=2*u := by dsimp [u]; omega
      have hup : u>0 := by omega
      have h₁ : f (4*h-1)=f (8*u-1) := congrArg f (by omega)
      have h₂ : f (2*u)=f u := label_double f hf u
      exact h₁.trans ((four_eight hf ht u hup).symm.trans
        ((ih u (by omega) hup).trans (hu ▸ h₂.symm)))
    have ho : h%2=1 := by omega
    obtain ⟨j,hj⟩ := small_phase h ho
    have h₁ := near_minus_power hf ht h j hp
    have h₂ : f (3^(2+j)*h-1)=f (3^(2+j)*h) := by
      rcases hj with ha|hb
      · exact adjacent_lift hf 5 3 _ (by decide) ha (by decide) (by decide)
      · exact adjacent_lift hf 3 4 _ (by decide) hb (by decide) (by decide)
    exact h₁.trans (h₂.trans (mul_pow_label ht h (2+j)).symm)

theorem tripling_implies_constant {α : Type} {f : Nat → α}
    (hf : ∀ n, f (step n)=f n) (ht : ∀ n, f n=f (3*n))
    (n : Nat) (hn : n>0) : f n=f 1 := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h₁ : n=1
    · simp [h₁]
    by_cases h₂ : n%2=0
    · let u := n/2
      have hu : n=2*u := by dsimp [u]; omega
      exact (hu ▸ label_double f hf u).trans (ih u (by omega) (by omega))
    by_cases h₃ : n%4=1
    · let u := n/4
      have hu : n=4*u+1 := by dsimp [u]; omega
      have ha : step n=2*(3*u+1) := by unfold step; split <;> omega
      have hb : f n=f (3*u+1) :=
        (hf _).symm.trans ((congrArg f ha).trans (label_double f hf _))
      exact hb.trans (ih _ (by omega) (by omega))
    · let u := n/4+1
      have hu : n=4*u-1 := by dsimp [u]; omega
      exact (hu ▸ short_descent hf ht u (by omega)).trans (ih u (by omega) (by omega))

def reachesOne (n : Nat) : Prop := ∃ t, run t n=1

private theorem reaches_edge (n : Nat) : reachesOne (step n) = reachesOne n := by
  apply propext
  constructor
  · rintro ⟨t,ht⟩
    exact ⟨t+1,ht⟩
  · rintro ⟨t,ht⟩
    cases t with
    | zero =>
      change n=1 at ht
      exact ⟨1, by rw [ht]; decide⟩
    | succ t =>
      exact ⟨t,ht⟩

theorem positive_collatz_iff_square_compatibility :
    (∀ n : Nat, n>0 → reachesOne n) ↔
      (∀ n : Nat, n>0 → (reachesOne n ↔ reachesOne (n^2))) := by
  constructor
  · intro h n hn
    exact ⟨fun _ => h _ (Nat.pow_pos hn), fun _ => h n hn⟩
  · intro h n hn
    have hs : ∀ a, reachesOne a=reachesOne (a^2) := by
      intro a
      by_cases hz : a=0
      · simp [hz]
      · exact propext (h a (by omega))
    have hc := tripling_implies_constant reaches_edge (square_implies_tripling reaches_edge hs) n hn
    have h₁ : reachesOne 1 := ⟨0,rfl⟩
    exact hc ▸ h₁

#print axioms square_implies_tripling
#print axioms tripling_implies_constant
#print axioms positive_collatz_iff_square_compatibility

end FullSquareCriterion
