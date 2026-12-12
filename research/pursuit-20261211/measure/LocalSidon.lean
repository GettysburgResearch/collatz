import Orbit12Order

/-!
Local distinctness of all positive differences for a strictly convex rank
order whose gap doubles after a lap. This is the finite part of LOCAL_SIDON.
-/
namespace LocalSidon
open Orbit12.Order

variable {p e m : Nat} {y c : Nat → Int}

def inc (y : Nat → Int) (i k : Nat) := y (i+k) - y i

theorem rise (a : Deck p e m y c) {i j : Nat}
    (h : i<j) (k : j≤p) : gap y i < gap y j := by
  induction j with
  | zero => omega
  | succ j ih =>
    have s := strict_convexity a j (by omega)
    by_cases w : i=j
    · rw [w];exact s
    have := ih (by omega) (by omega)
    omega

theorem weak (a : Deck p e m y c) {i j : Nat}
    (h : i≤j) (k : j≤p) : gap y i ≤ gap y j := by
  by_cases w : i=j
  · rw [w];omega
  have := rise a (i:=i) (j:=j) (by omega) k; omega

theorem step (y : Nat → Int) (i k : Nat) :
    inc y i (k+1) = inc y i k + gap y (i+k) := by
  unfold inc gap; rw [← Nat.add_assoc];omega

theorem limits (a : Deck p e m y c) {r i j k : Nat}
    (h : r≤i) (l : i+k≤j) (b : j≤p) :
    (k:Int)*gap y r ≤ inc y i k ∧ inc y i k ≤ (k:Int)*gap y j := by
  induction k with
  | zero => simp [inc]
  | succ k ih =>
    have d := ih (by omega)
    have := weak a (i:=r) (j:=i+k) (by omega) (by omega)
    have := weak a (i:=i+k) (j:=j) (by omega) b
    rw [step, Int.natCast_succ,Int.add_mul,Int.add_mul,Int.one_mul,Int.one_mul]
    omega

theorem advances (a : Deck p e m y c) {i j k : Nat}
    (h : i<j) (b : j+k≤p) (l : 0<k) : inc y i k < inc y j k := by
  induction k with
  | zero => omega
  | succ k ih =>
    have s := rise a (Nat.add_lt_add_right h k) (by omega)
    rw [step,step]
    by_cases z : k=0
    · simpa [inc,z] using s
    have := ih (by omega) (by omega)
    omega

def flat (y : Nat → Int) (r h : Nat) :=
  (h:Int)*(gap y (r+h)-gap y r)<gap y 0

theorem longer (a : Deck p e m y c) {r h i j k l : Nat}
    (b : r+h≤p) (f : flat y r h)
    (il : r≤i) (ih : i+k≤r+h) (jl : r≤j) (jh : j+l≤r+h)
    (d : k<l) : inc y i k < inc y j l := by
  obtain ⟨_,g⟩ := limits a il ih b
  obtain ⟨t,_⟩ := limits a jl jh b
  have u := weak a (show 0≤r by omega) (by omega)
  have v := weak a (show r≤r+h by omega) b
  have s := a.rising 0 (by have := a.wide;omega)
  have pr : 0<gap y r := by unfold gap at *;omega
  have q := Int.mul_le_mul_of_nonneg_right (show (k:Int)≤h by omega)
            (show 0≤gap y (r+h)-gap y r by omega)
  have z := Int.mul_le_mul_of_nonneg_right (show (k:Int)+1≤l by omega)
            (show 0≤gap y r by omega)
  rw [Int.mul_sub] at q
  rw [Int.add_mul, Int.one_mul] at z
  unfold flat at f
  omega

theorem sidon (a : Deck p e m y c) {r h i j k l : Nat}
    (b : r+h≤p) (f : flat y r h)
    (il : r≤i) (ih : i+k≤r+h) (jl : r≤j) (jh : j+l≤r+h)
    (pos : 0<k) (d : inc y i k=inc y j l) : i=j ∧ k=l := by
  have t : k=l := by
    by_cases h : k<l
    · have := longer a b f il ih jl jh h;omega
    by_cases h : l<k
    · have := longer a b f jl jh il ih h;omega
    omega
  subst l
  by_cases u : i<j
  · have := advances a u (Nat.le_trans jh b) pos; omega
  by_cases v : j<i
  · have := advances a v (Nat.le_trans ih b) pos;omega
  omega

theorem twice (a : Deck p e m y c) : gap y p=2*gap y 0 := by
  have l := (a.lift 0).1
  have r := (a.lift 1).1
  unfold gap
  simp only [Nat.add_zero] at l
  change y (p+1)-y p=2*(y 1-y 0)
  omega

theorem packet (a : Deck p e m y c) {h : Nat} (len : (h+1)*h≤p) :
    ∃ r, r+h≤p ∧ flat y r h := by
  apply Classical.byContradiction; intro no
  have w : ∀ i, i≤h+1 → (i:Int)*gap y 0 ≤
      (h:Int)*(gap y (i*h)-gap y 0) := by
    intro i
    induction i with
    | zero => simp
    | succ i ih =>
      intro b
      have f := ih (by omega)
      have k := Nat.le_trans (Nat.mul_le_mul_right h b) len
      rw [Nat.succ_mul] at k ⊢
      have z : ¬ flat y (i*h) h := fun g => no ⟨_,k,g⟩
      unfold flat at z
      rw [Int.natCast_succ,Int.add_mul,Int.one_mul,Int.mul_sub]
      rw [Int.mul_sub] at f z
      omega
  have lt := w (h+1) (by omega)
  have hi := weak a len (Nat.le_refl _)
  rw [twice a] at hi
  have d := Int.mul_le_mul_of_nonneg_left hi (show 0≤(h:Int) by omega)
  have q := a.rising 0 (by have := a.wide;omega)
  have q0 : 0<gap y 0 := by unfold gap;omega
  rw [Int.natCast_succ, Int.add_mul,Int.one_mul, Int.mul_sub] at lt
  rw [Int.mul_left_comm] at d
  omega


/-- Two ordered pairs with identical tag differences on the same schedule. -/
theorem same_diff (u v : Nat → Int) (t : Nat → Nat) (n : Nat)
    (dyn : ∀ i, i<n → 2^t (i+1)*(u (i+1)-v (i+1))=3*(2^t i*(u i-v i)))
    (start : t 0=0) (bound : (u 0-v 0).natAbs < 2^t n) : u 0=v 0 := by
  have h : ∀ i, i≤n → 2^t i*(u i-v i)=3^i*(u 0-v 0) := by
    intro i
    induction i with
    | zero => simp [start]
    | succ i ih =>
      intro l
      rw [dyn i (by omega),ih (by omega), Int.pow_succ', Int.mul_assoc]
  have d : (2:Int)^t n ∣ 3^n*(u 0-v 0) := ⟨_,(h n (Nat.le_refl n)).symm⟩
  rw [← Int.natAbs_dvd_natAbs,Int.natAbs_pow,Int.natAbs_mul,Int.natAbs_pow] at d
  have co : Nat.Coprime (2^(t n)) (3^n) :=
    ((show Nat.Coprime 2 3 by decide).pow_left _).pow_right _
  have g := co.dvd_of_dvd_mul_left (show 2^(t n)∣3^n*(u 0-v 0).natAbs from d)
  by_cases w : u 0=v 0
  · exact w
  · have r := Nat.le_of_dvd (show 0<(u 0-v 0).natAbs by omega) g
    omega

theorem code (a : Deck p e m y c) {r h i j k l n : Nat}
    (b : r+h≤p) (f : flat y r h)
    (il : r≤i) (ih : i+k≤r+h) (jl : r≤j) (jh : j+l≤r+h)
    (pos : 0<k) (t : Nat → Nat) (start : t 0=0)
    (cal : ∀ d, d<n → ∀ z, z=i+k ∨ z=i ∨ z=j+l ∨ z=j →
      (2:Int)^t (d+1)=2^t d * scale p e (orbit p e z d))
    (words : ∀ d, d<n →
      c (orbit p e (i+k) d) - c (orbit p e i d) =
      c (orbit p e (j+l) d) - c (orbit p e j d))
    (size : (inc y i k - inc y j l).natAbs < 2^t n) :
    i=j ∧ k=l := by
  apply sidon a b f il ih jl jh pos
  apply same_diff (fun d => y (orbit p e (i+k) d) - y (orbit p e i d))
      (fun d => y (orbit p e (j+l) d) - y (orbit p e j d)) t n _ start size
  intro d lt
  have eq (z : Nat) (hz : z=i+k ∨ z=i ∨ z=j+l ∨ z=j) :
      2^t (d+1)*y (orbit p e z (d+1)) =
      2^t d*(3*y (orbit p e z d)+c (orbit p e z d)) := by
    have q := exchange a (orbit p e z d) 0
    simp only [Nat.add_zero] at q
    rw [orbit,cal d lt z hz,Int.mul_assoc,q]
  simp only [Int.mul_sub]
  rw [eq _ (by omega),eq _ (by omega),eq _ (by omega),eq _ (by omega)]
  have := words d lt
  grind

end LocalSidon

#print axioms LocalSidon.packet
#print axioms LocalSidon.sidon
#print axioms LocalSidon.code
