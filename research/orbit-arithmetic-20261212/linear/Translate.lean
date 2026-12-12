import Clock

/-! Exponential approximation of every rational center, conditional
only on a common finite synchronizing residue. -/
namespace TernaryLanding
open AffinePair

def demand (J Q t M : Nat) (C n U V : Int) : Int :=
  2^(M+J)*V*n - 3^(t+1)*(V*C+3^Q*U)

def scale (J t : Nat) (V : Int) : Int := 2^J*3^(t+1)*V

theorem demand_bounds (J K Q t M : Nat) (C n U V : Int)
    (hlo : 2^(J+1)*3^(t+1) < 2^M) (hhi : 2^M ≤ 2^(J+2)*3^(t+1))
    (hn : 1 ≤ n) (hn' : n ≤ 2^K) (hv : 0 < V) (hu : -V ≤ U) (hu' : U ≤ V)
    (hC : 3^Q ≤ C) (hC' : C ≤ 3^J - 2^J) :
    0 < scale J t V ∧ scale J t V ≤ demand J Q t M C n U V ∧
    demand J Q t M C n U V < 2^(J+K+3) * scale J t V := by
  have hj : 0 < (2:Int)^J := Int.pow_pos (by decide)
  have hr : 0 < (3:Int)^(t+1) := Int.pow_pos (by decide)
  have hq : 0 < (3:Int)^Q := Int.pow_pos (by decide)
  have hs : 0 < scale J t V := Int.mul_pos (Int.mul_pos hj hr) hv
  have hsmall : 0 ≤ V*C+3^Q*U := by
    have a := Int.mul_le_mul_of_nonneg_left hC (Int.le_of_lt hv)
    have b := Int.mul_le_mul_of_nonneg_left hu (Int.le_of_lt hq)
    grind
  have hlarge : V*C+3^Q*U ≤ V*(2*2^J*2^J-2^J) := by
    have h1 : (3:Int)^J ≤ (2:Int)^J * (2:Int)^J := by
      have hx := Int.ofNat_le.mpr (Nat.pow_le_pow_left (by decide : 3 ≤ 2*2) J)
      rw [Nat.mul_pow] at hx
      simpa using hx
    have a := Int.mul_le_mul_of_nonneg_left hu' (Int.le_of_lt hq)
    have b := Int.mul_le_mul_of_nonneg_left (by omega : C+3^Q ≤ 2*(2^J*2^J)-2^J)
      (Int.le_of_lt hv)
    grind
  have hlo' := Int.ofNat_lt.mpr hlo
  have hhi' := Int.ofNat_le.mpr hhi
  simp at hlo' hhi'
  have hM : 0 < (2:Int)^M := Int.pow_pos (by decide)
  have hV0 := Int.mul_pos hj hv
  unfold demand
  rw [Int.pow_add 2 M]
  refine ⟨hs,?_,?_⟩
  · have a := Int.mul_le_mul_of_nonneg_left hn (Int.le_of_lt (Int.mul_pos (Int.mul_pos hM hj) hv))
    have b := Int.mul_le_mul_of_nonneg_right (Int.le_of_lt hlo') (Int.le_of_lt hV0)
    have c := Int.mul_le_mul_of_nonneg_left hlarge (Int.le_of_lt hr)
    rw [Int.pow_succ 2 J] at b
    unfold scale
    grind
  · have a := Int.mul_le_mul_of_nonneg_left hn' (Int.le_of_lt (Int.mul_pos (Int.mul_pos hM hj) hv))
    have b := Int.mul_le_mul_of_nonneg_right hhi'
      (Int.le_of_lt (Int.mul_pos hV0 (Int.pow_pos (by decide : (0:Int)<2) (m := K))))
    have c := Int.mul_nonneg (Int.le_of_lt hr) hsmall
    have d := Int.mul_pos (Int.pow_pos (by decide : (0:Int)<2) (m := J+K+2)) hs
    rw [Int.pow_add 2 J] at b
    rw [Int.pow_add 2 (J+K),Int.pow_add 2 J] at d ⊢
    unfold scale at d ⊢
    grind

theorem translate_accuracy (J Q P t j M : Nat) (r B n U V : Int) (w : List Bool)
    (hp : P = Q+(t+1)) (hv : 0 < V) (hl : w.length=M) (hw : weight w=t+1)
    (hprec : 2^((P+3)/4)*(6*2^(J+j)) ≤ 3^P)
    (h : let A := demand J Q t M (2^J*B-3^Q*r) n U V
         let D := scale J t V
         0 < 3^(t+1)*A-D*carry w ∧ 3^(t+1)*A-D*carry w < 6*(2^j*D)) :
    let q := adjustment r B n J P w
    0 < V*q-3^P*U ∧ 2^((P+3)/4)*(V*q-3^P*U) < 3^P*V := by
  let q := adjustment r B n J P w
  let A := demand J Q t M (2^J*B-3^Q*r) n U V
  let D := scale J t V
  have hr : 0 < (3:Int)^(t+1) := Int.pow_pos (by decide)
  have eq : 3^(t+1)*A-D*carry w = 3^(t+1)*(V*q-3^P*U) := by
    unfold A D q demand scale adjustment
    rw [hl,hw,hp,Int.pow_add 3 Q,Int.pow_add 2 M]
    grind
  change 0 < 3^(t+1)*A-D*carry w ∧ 3^(t+1)*A-D*carry w < 6*(2^j*D) at h
  have H : 6*(2^j*D) = 3^(t+1)*(6*2^(J+j)*V) := by
    unfold D scale
    rw [Int.pow_add 2 J]
    grind
  rw [eq,H] at h
  have h1 : 0 < V*q-3^P*U := by
    apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt hr)
    rw [Int.mul_zero];exact h.1
  have h2 : V*q-3^P*U < 6*2^(J+j)*V := Int.lt_of_mul_lt_mul_left h.2 (Int.le_of_lt hr)
  have hi := Int.ofNat_le.mpr hprec
  simp at hi
  refine ⟨h1,Int.lt_of_lt_of_le (Int.mul_lt_mul_of_pos_left h2 (Int.pow_pos (by decide))) ?_⟩
  rw [←Int.mul_assoc]
  exact Int.mul_le_mul_of_nonneg_right hi (Int.le_of_lt hv)

/-- A single synchronized prefix yields one clock for all integer
targets up to 2^K and all rational approximation centers in [-1,1].
The translation is shared by every input covered by that prefix. -/
theorem translate (J K Q P : Nat) (r B : Int)
    (hbig : 512 ≤ P) (hJ : 64*J ≤ P) (hK : K < J) (hr : OddAt r K)
    (hs0 : run r J = B) (hg0 : odds r J = Q)
    (hs1 : run (1+r) J = B) (hg1 : odds (1+r) J = Q) :
    ∃ s : Nat, s ≤ 2*P ∧ ∀ (n U V : Int),
      1 ≤ n → n ≤ 2^K → 0 < V → -V ≤ U → U ≤ V →
      ∃ q : Int, q%3 ≠ 0 ∧ OddAt q K ∧
        0 < V*q-3^P*U ∧ 2^((P+3)/4)*(V*q-3^P*U) < 3^P*V ∧
        ∀ x : Int, run (x+r) J = B → odds (x+r) J = Q →
          let start := (3^P*x+q,P)
          trace start K = trace (x,0) K ∧
          orbit start J = orbit (q,P) J ∧
          orbit start s = (n,0) ∧ First start s n := by
  have hQ := weight_bound J r
  rw [hg0] at hQ
  let t := P-Q-1
  have hp : P = Q+(t+1) := by unfold t;omega
  obtain ⟨M,hlo,hhi,hm,hm'⟩ := clocks J K P t hbig hJ hK (by omega) (by omega)
  refine ⟨J+M,hm,?_⟩
  intro n U V hn hn' hv hu hu'
  have h0 := (carry_bounds J r).2
  have h1 := (carry_bounds J (1+r)).1
  rw [hs0,hg0] at h0
  rw [hs1,hg1,Int.mul_add _ 1 r,Int.mul_one] at h1
  have hc : 3^Q ≤ 2^J*B-3^Q*r := by omega
  obtain ⟨hd,ha,ha'⟩ := demand_bounds J K Q t M _ _ _ _ hlo hhi hn hn' hv hu hu' hc h0
  obtain ⟨j,w,hj,hl,hw,hy,hc1,hc2⟩ := correction t _ M _ _ n hd ha ha' hm'
  have pr := precision J K P t j hbig hJ hK (by omega) hj
  have acc := translate_accuracy J Q P t j M r B n U V w hp hv hl hw pr ⟨hc1,hc2⟩
  have hyp : (2^w.length*n-carry w)%3 ≠ 0 := by rw [hl];exact hy
  obtain ⟨hunit,hord,each⟩ := common_translation J K Q P r B n w
    (by omega) (by omega) hK hr (by omega) hn hyp
  refine ⟨_,hunit,hord,acc.1,acc.2,?_⟩
  intro x hx hx'
  have paths := each x hx hx'
  have base := each 0 (by simpa) (by simpa)
  dsimp only at paths base ⊢
  rw [hl] at paths
  rw [Int.mul_zero,Int.zero_add,hl] at base
  exact ⟨paths.1,paths.2.2.1.trans base.2.2.1.symm,paths.2.2.2⟩

#print axioms translate
end TernaryLanding
