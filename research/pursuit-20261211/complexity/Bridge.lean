import Prefix
import Symbolic63Dictionary

/-!
The simple-prefix and unbounded-trajectory implications of a quantified
arithmetic hypothesis. The hypothesis itself is outside this Lean proof.
-/

namespace Climb

open Symbolic63.Dictionary

def bits (x j : Nat) := run x j % 2 == 1

theorem factor_eq (x i n : Nat) :
    Symbolic63.Dictionary.factor (bits x) n i = Climb.factor (run x i) n := by
  unfold Symbolic63.Dictionary.factor
  induction n generalizing i with
  | zero => simp [Climb.factor]
  | succ n ih =>
    rw [List.ofFn_succ,Climb.factor,← show run x (i+1) = T (run x i) from rfl,← ih (i+1)]
    simp [bits,run,Nat.add_left_comm,Nat.add_comm]

theorem Many.le {x n N k : Nat} (many : Many x n N k) :
    k ≤ complexity (bits x) N n := by
  obtain ⟨f, pos, diff⟩ := many
  let a := fun i => Symbolic63.Dictionary.factor (bits x) n (f i)
  have nd : ((List.range k).map a).Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ (List.nodup_range (n:=k))
    intro i j hi hj ne
    unfold a
    rw [factor_eq,factor_eq]
    exact diff i j (List.mem_range.mp hi) (List.mem_range.mp hj) ne
  have sub : (List.range k).map a ⊆ factors (bits x) N n := by
    intro v hv
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hv
    have := pos i (List.mem_range.mp hi)
    exact List.mem_eraseDups.mpr (List.mem_map.mpr ⟨f i,List.mem_range.mpr (by omega),rfl⟩)
  simpa [complexity] using nd.length_le_of_subset sub

theorem subcodes {x N p n L : Nat} (hc : complexity (bits x) N n ≤ L)
    (j : Nat) (room : j+p ≤ N) :
    ∃ key, Codes (bits (run x j)) p n L key := by
  obtain ⟨key,ha,hb⟩ := code_of_complexity hc
  refine ⟨fun i => key (j+i), fun i hi => ha _ (by omega), ?_⟩
  intro i t hi ht heq k hk
  have h := hb (j+i) (j+t) (by omega) (by omega) heq k hk
  simpa only [bits, Nat.add_assoc, run_add x j] using h

def dictionaryWords (X : Nat) (book : List Piece) : List (List Bool) :=
  book.map (fun e => Climb.factor (run X e.start) e.len)

theorem factor_length (x n : Nat) : (Climb.factor x n).length = n := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => simp [Climb.factor, ih]

theorem words_cost (X : Nat) (book : List Piece) :
    chars (dictionaryWords X book) = cost book := by
  induction book with
  | nil => rfl
  | cons e book ih =>
    change (Climb.factor (run X e.start) e.len).length + chars (dictionaryWords X book)
      = e.len + cost book
    rw [factor_length,ih]

def cells (C : Nat) := 4096*(C+1)
def width (C n : Nat) := cells C * (n/3)
def horizon (C n : Nat) := 4*(C+1)*(width C n+2*n)

/-- Diophantine input at one pair (C,n). All physical words, lengths,
positive states, and clock exponents are specified. -/
def Clock (C n : Nat) : Prop :=
  ∀ X, X ≤ 2^(n/4+1) → (∀ i < width C n, 2^(n/4) < run X i) →
    ∀ book plan : List Piece,
      Fits (width C n) book → book.length ≤ 3*cells C →
      plan ⊆ book → cost plan = width C n → plan.length ≤ 32*cells C →
      Writes (bits X) 0 plan →
    ∃ K ≤ 2^(width C n/4), 2^width C n ≤ X * volume (dictionaryWords X book) * K

theorem prefix_complexity {x C n : Nat}
    (hC : 1 ≤ C) (hn : 9 ≤ n) (hs : x ≤ 2^(n/4))
    (simple : ∀ i j, i<horizon C n → j<horizon C n → run x i = run x j → i=j)
    (clock : Clock C n) : C*n < complexity (bits x) (horizon C n) n := by
  by_cases le : complexity (bits x) (horizon C n) n ≤ C*n
  · obtain high | many :=
      prefix_alternative (R:=4*(C+1)) (p:=width C n) (n:=n) (Nat.le_refl _) (by omega)
        (by omega) hs simple
    · obtain ⟨j,room,hx,hi⟩ := high
      obtain ⟨key,hk⟩ := subcodes le j room
      obtain ⟨key',hk'⟩ := shorten_codes (l:=3*(n/3)) (by omega) hk
      have bound : C*n+(n-3*(n/3)) ≤ 5*C*(n/3) := by
        have h1 := Nat.mul_le_mul_left C (show n ≤ 3*(n/3)+2 by omega)
        have h2 := Nat.mul_le_mul_left C (show 3 ≤ n/3 by omega)
        rw [Nat.mul_add,show C*(3*(n/3)) = 3*(C*(n/3)) by ac_rfl,Nat.mul_comm C 2] at h1
        rw [Nat.mul_comm C 3] at h2
        rw [Nat.mul_assoc]
        omega
      obtain ⟨book,plan,desc⟩ := dictionary_of_codes (C:=C) (K:=cells C) (m:=n/3)
        (w:=bits (run x j)) (label:=key') (by omega) rfl
        ⟨fun i h => Nat.lt_of_lt_of_le (hk'.1 i h) bound,hk'.2⟩
      have hX : run x j ≤ 2^(n/4+1) := by rw [Nat.pow_succ,Nat.mul_comm]; exact hx
      obtain ⟨K,err,ine⟩ := clock (run x j) hX
        (fun i h => by rw [← run_add]; exact hi i h) book plan desc.fits desc.size
          desc.uses desc.length_word desc.copies desc.exact_word
      have hp : 10*n ≤ width C n := by
        have hh := Nat.mul_le_mul_right (n/3) (show 100 ≤ cells C by unfold cells; omega)
        unfold width
        omega
      have fail := no_short_description _ (by omega)
        (Nat.le_trans hX (Nat.pow_le_pow_right (by decide) (by omega))) err ine
      rw [words_cost] at fail
      exact False.elim (Nat.not_lt_of_ge (Nat.le_of_lt desc.cost_bound) fail)
    · have b := Nat.le_trans many.le le
      have d := Nat.mul_le_mul_left C (show n ≤ 3*(n/2) by omega)
      rw [show C*(3*(n/2))=3*(C*(n/2)) by ac_rfl] at d
      rw [Nat.mul_assoc,Nat.add_mul,Nat.one_mul] at b
      omega
  · omega


theorem bounded_of_repeat {x i j : Nat} (lt : i < j) (eq : run x i = run x j)
    (t : Nat) : run x t ≤ 2^j * x := by
  induction t using Nat.strongRecOn with
  | ind t ih =>
    by_cases h : t ≤ j
    · exact Nat.le_trans (iter_upper x t)
        (Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) h))
    · have e : run x (i+(t-j)) = run x t := by
        rw [run_add,eq,← run_add,show j+(t-j)=t by omega]
      rw [← e]
      exact ih _ (by omega)

/-- Conditional superlinear factor complexity. At a fixed target C,
    the witnessing prefix has length O(C² n). -/
theorem superlinear_of_clock
    (arithmetic : ∀ C, 1 ≤ C → ∃ n₀, ∀ n ≥ n₀, Clock C n)
    {x : Nat} (unbounded : ∀ H, ∃ t, H < run x t) :
    ∀ C, 1 ≤ C → ∃ n₀, ∀ n ≥ n₀,
      C*n < complexity (bits x) (horizon C n) n := by
  intro C hC
  obtain ⟨N, hN⟩ := arithmetic C hC
  refine ⟨N+4*x+9, ?_⟩
  intro n hn
  have small : x ≤ 2^(n/4) := by
    have := Nat.lt_two_pow_self (n:=n/4)
    omega
  apply prefix_complexity hC (by omega) small _ (hN n (by omega))
  intro i j _ _ e
  by_cases a : i < j
  · obtain ⟨t,h⟩ := unbounded (2^j*x)
    exact False.elim (Nat.not_lt_of_ge (bounded_of_repeat a e t) h)
  by_cases b : j < i
  · obtain ⟨t,h⟩ := unbounded (2^i*x)
    exact False.elim (Nat.not_lt_of_ge (bounded_of_repeat b e.symm t) h)
  omega

end Climb

#print axioms Climb.prefix_complexity
#print axioms Climb.superlinear_of_clock
