import Symbolic63Cell

/-!
A bounded dictionary for a factor-poor word. The cost is charged on the list
of source intervals **with multiplicity**, even when the intervals overlap.
See Symbolic63Dictionary.md for the construction. This file is purely finite
and does not assume any Diophantine statement.
-/

namespace Symbolic63.Dictionary

variable {α : Type}

structure Piece where
  start : Nat
  len : Nat
deriving Repr, DecidableEq

def cost : List Piece → Nat
  | [] => 0
  | t :: ts => t.len + cost ts

def Fits (p : Nat) (ts : List Piece) : Prop :=
  ∀ t ∈ ts, t.start+t.len ≤ p

/-- Read successive source intervals in their given order to produce the word at `a`. -/
def Writes (w : Nat → α) (a : Nat) : List Piece → Prop
  | [] => True
  | t :: ts =>
      (∀ i < t.len, w (a+i) = w (t.start+i)) ∧ Writes w (a+t.len) ts

/-- A code need not use every label. The specified bound applies only to legal starts. -/
def Codes (w : Nat → α) (p n b : Nat) (label : Nat → Nat) : Prop :=
  (∀ i, i+n ≤ p → label i < b) ∧
    ∀ i j, i+n ≤ p → j+n ≤ p → label i = label j →
      ∀ k < n, w (i+k) = w (j+k)

@[simp] theorem cost_append (L R : List Piece) :
    cost (L ++ R) = cost L + cost R := by
  induction L with
  | nil => simp [cost]
  | cons t ts ih => simp [cost,ih,Nat.add_assoc]

theorem fits_append {p : Nat} {L R : List Piece} (hl : Fits p L) (hr : Fits p R) :
    Fits p (L ++ R) := by
  intro x hx
  rcases List.mem_append.mp hx with h | h
  · exact hl x h
  · exact hr x h

theorem writes_append {w : Nat → α} {a : Nat} {L R : List Piece}
    (hl : Writes w a L) (hr : Writes w (a+cost L) R) : Writes w a (L ++ R) := by
  induction L generalizing a with
  | nil => simpa [cost] using hr
  | cons t ts ih =>
    simp only [List.cons_append,Writes] at hl ⊢
    exact ⟨hl.1, ih hl.2 (by simpa only [cost,Nat.add_assoc] using hr)⟩

theorem cost_replicate (t : Piece) (n : Nat) :
    cost (List.replicate n t) = t.len * n := by
  induction n with
  | zero => simp [cost]
  | succ n ih =>
    rw [List.replicate_succ,cost,ih,Nat.mul_succ,Nat.add_comm]

theorem writes_repeated {w : Nat → α} {a m s : Nat} (hs : 0 < s)
    (period : ∀ i < m, w (a+i) = w (a+i%s)) (q : Nat) (hq : s*q ≤ m) :
    Writes w a (List.replicate q ⟨a,s⟩) := by
  induction q with
  | zero => simp [Writes]
  | succ q ih =>
    rw [Nat.mul_succ] at hq
    rw [List.replicate_succ']
    apply writes_append (ih (by omega))
    rw [cost_replicate]
    simp only [Writes, and_true]
    intro i hi
    have he := period (s*q+i) (by omega)
    rw [show (s*q+i)%s = i by
      rw [Nat.add_comm,Nat.mul_comm,Nat.add_mul_mod_self_right,Nat.mod_eq_of_lt hi]] at he
    simpa [Nat.add_assoc] using he

theorem periodic_plan {w : Nat → α} {a m s d p : Nat}
    (hend : a+m ≤ p) (hs : 0 < s) (hsd : s ≤ d) (hsm : s ≤ m) (hms : m < 32*s)
    (period : ∀ i < m, w (a+i) = w (a+i%s)) :
    ∃ D P : List Piece, Fits p D ∧ cost D ≤ 2*d ∧ D.length ≤ 2 ∧
      P ⊆ D ∧ cost P = m ∧ P.length ≤ 32 ∧ Writes w a P := by
  let q := m/s
  let r := m%s
  let t : Piece := ⟨a,s⟩
  let last : Piece := ⟨a,r⟩
  have hq : q < 32 := (Nat.div_lt_iff_lt_mul hs).mpr hms
  have hr : r < s := Nat.mod_lt _ hs
  have hmr : r + s*q = m := Nat.mod_add_div m s
  refine ⟨[t,last], List.replicate q t ++ [last], ?_,?_,by simp,?_,?_,?_,?_⟩
  · intro z hz
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hz
    rcases hz with rfl | rfl <;> simp only [t,last] <;> omega
  · simp only [cost,t,last]
    omega
  · intro z hz
    simp only [List.mem_append,List.mem_replicate,List.mem_cons,
               List.not_mem_nil,or_false] at hz ⊢
    grind
  · rw [cost_append,cost_replicate]
    simp only [cost,t,last]
    omega
  · simp only [List.length_append,List.length_replicate,List.length_cons,List.length_nil]
    omega
  · apply writes_append (writes_repeated hs period q (by omega))
    rw [cost_replicate]
    simp only [Writes,and_true,last]
    intro i hi
    have he := period (s*q+i) (by omega)
    rw [show (s*q+i)%s = i by
      rw [Nat.add_comm,Nat.mul_comm,Nat.add_mul_mod_self_right,
          Nat.mod_eq_of_lt (show i < s by omega)]] at he
    simpa [Nat.add_assoc] using he


/-- The central interval that any shift by at most `d` can reuse. -/
def core (a m d : Nat) : Piece := ⟨a+m+d,m-2*d⟩

theorem shifted_plan {w : Nat → α} {a b m u v d p : Nat}
    (hend : a+4*m ≤ p) (hd : 2*d ≤ m) (hu : u ≤ d) (hv : v ≤ d)
    (heq : ∀ i < 3*m, w (a+u+i) = w (b+v+i)) :
    ∃ D P : List Piece, Fits p D ∧ cost D ≤ 2*d ∧ D.length ≤ 2 ∧
      P ⊆ core b m d :: D ∧ cost P = m ∧ P.length ≤ 3 ∧ Writes w (a+m) P := by
  let l := d+u-v
  let r := d+v-u
  let left : Piece := ⟨a+m,l⟩
  let right : Piece := ⟨a+m+l+(m-2*d),r⟩
  have hsum : l+r = 2*d := by unfold l r; omega
  refine ⟨[left,right],[left,core b m d,right],?_,?_,by simp,?_,?_,by simp,?_⟩
  · intro z hz
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hz
    rcases hz with rfl | rfl <;> simp only [left,right] <;> omega
  · simp only [cost,left,right]
    omega
  · intro z hz
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hz ⊢
    grind
  · simp only [cost,core,left,right]
    omega
  · simp only [Writes,core,left,right,and_true]
    refine ⟨fun _ _ => True.intro,?_,fun _ _ => True.intro⟩
    intro i hi
    have h := heq (m+d-v+i) (by omega)
    rw [show a+u+(m+d-v+i) = a+m+l+i by unfold l; omega,
        show b+v+(m+d-v+i) = b+m+d+i by omega] at h
    exact h

/-- Every stored label points to a central interval already paid for in `D`. -/
structure Bank (label : Nat → Nat) (p m d q : Nat)
    (D : List Piece) (keys : List Nat) : Prop where
  fits : Fits p D
  price : cost D ≤ q*m
  size : D.length = q
  count : keys.length = q*(d+1)
  distinct : keys.Nodup
  points : ∀ z ∈ keys, ∃ b v, b+4*m ≤ p ∧ v ≤ d ∧
    label (b+v) = z ∧ core b m d ∈ D

variable {label : Nat → Nat} {p m d q : Nat} {D : List Piece} {keys : List Nat}

theorem empty_bank (label : Nat → Nat) (p m d : Nat) :
    Bank label p m d 0 [] [] := by
  constructor <;> simp [Fits,cost]

theorem Bank.insert {a : Nat} (h : Bank label p m d q D keys) (ha : a+4*m ≤ p)
    (hd : 2*d ≤ m)
    (hinj : ∀ u v, u < v → v ≤ d → label (a+u) ≠ label (a+v))
    (hnew : ∀ u, u ≤ d → label (a+u) ∉ keys) :
    Bank label p m d (q+1) (core a m d :: D)
      ((List.range (d+1)).map (fun u => label (a+u)) ++ keys) := by
  constructor
  · intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · simp only [core]
      omega
    · exact h.fits _ hx
  · rw [cost,Nat.succ_mul]
    have := h.price
    simp only [core]
    omega
  · simp [h.size]
  · rw [List.length_append,List.length_map,List.length_range,h.count,Nat.succ_mul,Nat.add_comm]
  · rw [List.nodup_append]
    refine ⟨?_,h.distinct,?_⟩
    · apply List.pairwise_map.mpr
      apply List.Pairwise.imp_of_mem _ List.nodup_range
      intro u v hu hv hne
      simp only [List.mem_range] at hu hv
      by_cases lt : u < v
      · exact hinj u v lt (by omega)
      · exact Ne.symm (hinj v u (by omega) (by omega))
    · intro x hx y hy hxy
      obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hx
      have hl := List.mem_range.mp hi
      exact hnew i (by omega) (hxy.symm ▸ hy)
  · intro z hz
    rcases List.mem_append.mp hz with hz | hz
    · obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hz
      have hl := List.mem_range.mp hi
      exact ⟨a,i,ha,by omega,rfl,by simp⟩
    · obtain ⟨b,v,hb,hv,he,hmem⟩ := h.points z hz
      exact ⟨b,v,hb,hv,he,List.mem_cons_of_mem _ hmem⟩

theorem Bank.bound {C : Nat} (h : Bank label p m d q D keys)
    (hd : d = m/16)
    (hb : ∀ i, i+3*m ≤ p → label i < 5*C*m) : q ≤ 80*C := by
  have sub : keys ⊆ List.range (5*C*m) := by
    intro z hz
    obtain ⟨b,v,hb',hv,rfl,_⟩ := h.points z hz
    exact List.mem_range.mpr (hb _ (by omega))
  have l := h.distinct.length_le_of_subset sub
  rw [h.count,List.length_range] at l
  have hmul := Nat.mul_le_mul_left (5*C) (show m ≤ 16*(d+1) by omega)
  apply Nat.le_of_mul_le_mul_right _ (show 0 < d+1 by omega)
  apply Nat.le_trans l
  rw [show 80*C*(d+1) = 5*C*(16*(d+1)) by rw [show 80 = 5*16 by decide]; ac_rfl]
  exact hmul

theorem maximum_exists {P : Nat → Prop} {b : Nat} (h0 : P 0)
    (hb : ∀ q, P q → q ≤ b) : ∃ q, P q ∧ ¬ P (q+1) := by
  apply Classical.byContradiction
  intro h
  have hall : ∀ q, P q := by
    intro q
    induction q with
    | zero => exact h0
    | succ q ih => exact Classical.byContradiction (fun hn => h ⟨q,ih,hn⟩)
  have := hb (b+1) (hall (b+1))
  omega


/-- Every interior cell can use a common dictionary plus at most two extra intervals. -/
def Serves (w : Nat → α) (p m d : Nat) (D : List Piece) : Prop :=
  ∀ a, a+4*m ≤ p → ∃ E P : List Piece, Fits p E ∧ cost E ≤ 2*d ∧ E.length ≤ 2 ∧
    P ⊆ E ++ D ∧ cost P = m ∧ P.length ≤ 32 ∧ Writes w (a+m) P

theorem make_dictionary {C : Nat} {w : Nat → α} (hm : 0 < m)
    (hc : Codes w p (3*m) (5*C*m) label) :
    ∃ D : List Piece, Fits p D ∧ cost D ≤ 80*C*m ∧ D.length ≤ 80*C ∧
      Serves w p m (m/16) D := by
  let d := m/16
  let B (q : Nat) := ∃ D keys, Bank label p m d q D keys
  have hq : ∀ q, B q → q ≤ 80*C := by
    rintro q ⟨D,keys,h⟩
    exact h.bound rfl hc.1
  obtain ⟨q,⟨D,keys,h⟩,last⟩ :=
    maximum_exists (show B 0 from ⟨[],[],empty_bank label p m d⟩) hq
  have hsize := h.bound rfl hc.1
  have hd : d = m/16 := rfl
  refine ⟨D,h.fits,Nat.le_trans h.price (Nat.mul_le_mul_right m hsize),
      by rw [h.size]; exact hsize,?_⟩
  intro a ha
  by_cases eq : ∃ u v, u < v ∧ v ≤ d ∧ label (a+u) = label (a+v)
  · obtain ⟨u,v,hu,hv,he⟩ := eq
    have heq := hc.2 (a+u) (a+v) (by omega) (by omega) he
    obtain ⟨s,_,hsm,hms,_,_,hper⟩ :=
      next_cell_copies w a m u v hu (by omega) heq (by omega)
    obtain ⟨E,P,hf,hcost,hlen,hsub,hp,hpl,hw⟩ :=
      periodic_plan (w := w) (a := a+m) (s := s) (p := p) (d := m/16) (m := m)
        (by omega) (by omega) (by omega) (by omega) hms (fun i hi => (hper i hi).1)
    exact ⟨E,P,hf,hcost,hlen,hsub.trans (List.subset_append_left _ _),hp,hpl,hw⟩
  · have hinj : ∀ u v, u < v → v ≤ d → label (a+u) ≠ label (a+v) :=
      fun u v hu hv he => eq ⟨u,v,hu,hv,he⟩
    have old : ∃ u, u ≤ d ∧ label (a+u) ∈ keys := by
      apply Classical.byContradiction
      intro hn
      have hnew : ∀ u, u ≤ d → label (a+u) ∉ keys :=
        fun u hu hmem => hn ⟨u,hu,hmem⟩
      exact last ⟨_,_,h.insert ha (by omega) hinj hnew⟩
    obtain ⟨u,hu,hmem⟩ := old
    obtain ⟨b,v,hb,hv,hkey,hcore⟩ := h.points _ hmem
    have heq := hc.2 (a+u) (b+v) (by omega) (by omega) hkey.symm
    obtain ⟨E,P,hf,hcost,hlen,hsub,hp,hpl,hw⟩ :=
      shifted_plan ha (by omega) hu hv heq
    refine ⟨E,P,hf,hcost,hlen,?_,hp,by omega,hw⟩
    intro z hz
    rcases List.mem_cons.mp (hsub hz) with rfl | hrest
    · exact List.mem_append.mpr (Or.inr hcore)
    · exact List.mem_append.mpr (Or.inl hrest)

theorem write_interior {w : Nat → α} (hs : Serves w p m d D)
    (k : Nat) (hk : k*m+3*m ≤ p) :
    ∃ E P : List Piece, Fits p E ∧ cost E ≤ k*(2*d) ∧ E.length ≤ 2*k ∧
      P ⊆ E ++ D ∧ cost P = k*m ∧ P.length ≤ 32*k ∧ Writes w m P := by
  induction k with
  | zero => exact ⟨[],[],by simp [Fits,cost,Writes]⟩
  | succ k ih =>
    rw [Nat.succ_mul] at hk
    obtain ⟨E,P,hf,he,hl,hsu,hc,hpl,hw⟩ := ih (by omega)
    obtain ⟨F,Q,hf',he',hl',hsu',hc',hpl',hw'⟩ := hs (k*m) (by omega)
    refine ⟨E ++ F,P ++ Q,fits_append hf hf',?_,?_,?_,?_,?_,?_⟩
    · rw [cost_append,Nat.succ_mul]
      omega
    · rw [List.length_append]
      omega
    · intro z hz
      rcases List.mem_append.mp hz with hz | hz
      · have := hsu hz
        simp only [List.mem_append] at this ⊢
        grind
      · have := hsu' hz
        simp only [List.mem_append] at this ⊢
        grind
    · rw [cost_append,hc,hc',Nat.succ_mul]
    · rw [List.length_append]
      omega
    · apply writes_append hw
      rw [hc,Nat.add_comm]
      exact hw'


/-- Delete the empty pieces that can arise in exact divisions or extreme shifts. -/
def trim (L : List Piece) : List Piece := L.filter (fun t => 0 < t.len)

theorem trim_mem {L : List Piece} {z : Piece} :
    z ∈ trim L ↔ z ∈ L ∧ 0 < z.len := by simp [trim]

theorem trim_cost (L : List Piece) : cost (trim L) = cost L := by
  induction L with
  | nil => rfl
  | cons t ts ih =>
    by_cases h : 0 < t.len
    · rw [show trim (t :: ts) = t :: trim ts by simp [trim,h],cost,cost,ih]
    · rw [show trim (t :: ts) = trim ts by simp [trim,h],cost,ih]
      omega

theorem trim_writes {w : Nat → α} {a : Nat} {L : List Piece}
    (h : Writes w a L) : Writes w a (trim L) := by
  induction L generalizing a with
  | nil => exact h
  | cons t ts ih =>
    rw [Writes] at h
    by_cases hz : 0 < t.len
    · rw [show trim (t :: ts) = t :: trim ts by simp [trim,hz],Writes]
      exact ⟨h.1,ih h.2⟩
    · rw [show trim (t :: ts) = trim ts by simp [trim,hz]]
      apply ih
      simpa [show t.len = 0 by omega] using h.2

/-- The dictionary entries are nonempty source intervals in the original word.
The plan is a list of copies, each of which is an entire entry. -/
structure Description (w : Nat → α) (p K : Nat) (book plan : List Piece) : Prop where
  fits : Fits p book
  positive : ∀ t ∈ book, 0 < t.len
  cost_bound : 4*cost book < p
  size : book.length ≤ 3*K
  uses : plan ⊆ book
  length_word : cost plan = p
  copies : plan.length ≤ 32*K
  exact_word : Writes w 0 plan

theorem describe {w : Nat → α} {p K : Nat} {book plan : List Piece}
    (hf : Fits p book) (hb : 4*cost book < p) (hl : book.length ≤ 3*K)
    (hu : plan ⊆ book) (hc : cost plan = p) (hn : plan.length ≤ 32*K)
    (hw : Writes w 0 plan) : Description w p K (trim book) (trim plan) := by
  constructor
  · exact fun t ht => hf t (trim_mem.mp ht).1
  · exact fun _ ht => (trim_mem.mp ht).2
  · rwa [trim_cost]
  · exact Nat.le_trans (List.length_filter_le _ _) hl
  · intro t ht
    obtain ⟨hm,hp⟩ := trim_mem.mp ht
    exact trim_mem.mpr ⟨hu hm,hp⟩
  · rwa [trim_cost]
  · exact Nat.le_trans (List.length_filter_le _ _) hn
  · exact trim_writes hw

theorem dictionary_of_codes {C K : Nat} {w : Nat → α} (hm : 0 < m)
    (hK : K = 4096*(C+1)) (hc : Codes w (K*m) (3*m) (5*C*m) label) :
    ∃ book plan, Description w (K*m) K book plan := by
  let k := K-3
  have hk : k+3 = K := by unfold k; omega
  have hlen : k*m+3*m = K*m := by rw [← Nat.add_mul,hk]
  have hfull : K*m = 4096*(C*m+m) := by
    rw [hK,Nat.mul_assoc,Nat.add_mul,Nat.one_mul]
  obtain ⟨D,hf,hcost,hl,hs⟩ := make_dictionary hm hc
  obtain ⟨E,P,hf',hcost',hl',hsub,hc',hpl,hw⟩ := write_interior hs k (by omega)
  let first : Piece := ⟨0,m⟩
  let last : Piece := ⟨m+k*m,2*m⟩
  let book := [first,last] ++ (E ++ D)
  let plan := [first] ++ P ++ [last]
  refine ⟨trim book,trim plan,describe ?_ ?_ ?_ ?_ ?_ ?_ ?_⟩
  · apply fits_append _ (fits_append hf' hf)
    intro t ht
    simp only [List.mem_cons,List.not_mem_nil,or_false] at ht
    rcases ht with rfl | rfl <;> simp only [first,last] <;> omega
  · have aux := Nat.mul_le_mul_left k (show 8*(2*(m/16)) ≤ m by omega)
    rw [show k*(8*(2*(m/16))) = 8*(k*(2*(m/16))) by ac_rfl] at aux
    rw [show 80*C*m = 80*(C*m) by ac_rfl] at hcost
    unfold book
    rw [cost_append,cost_append]
    simp only [cost,first,last]
    omega
  · unfold book
    simp only [List.length_append,List.length_cons,List.length_nil]
    omega
  · intro z hz
    unfold plan at hz
    unfold book
    simp only [List.mem_append,List.mem_cons,List.not_mem_nil,or_false] at hz ⊢
    rcases hz with (he | hmem) | he
    · exact Or.inl (Or.inl he)
    · exact Or.inr (List.mem_append.mp (hsub hmem))
    · exact Or.inl (Or.inr he)
  · unfold plan
    rw [cost_append,cost_append,hc']
    simp only [cost,first,last]
    omega
  · unfold plan
    simp only [List.length_append,List.length_cons,List.length_nil]
    omega
  · unfold plan
    apply writes_append
    · apply writes_append
      · simp [Writes,first]
      · simpa [cost,first] using hw
    · rw [cost_append,hc']
      simp [Writes,cost,first,last]


def factor (w : Nat → α) (n i : Nat) : List α :=
  List.ofFn (fun j : Fin n => w (i+j.val))

def factors [DecidableEq α] (w : Nat → α) (p n : Nat) : List (List α) :=
  ((List.range (p+1-n)).map (factor w n)).eraseDups

def complexity [DecidableEq α] (w : Nat → α) (p n : Nat) : Nat :=
  (factors w p n).length

theorem code_of_complexity [DecidableEq α] {w : Nat → α} {n b : Nat}
    (h : complexity w p n ≤ b) : ∃ label, Codes w p n b label := by
  let F := factors w p n
  let key (i : Nat) := F.idxOf (factor w n i)
  have hn (i : Nat) (hi : i+n ≤ p) : key i < F.length := by
    apply List.idxOf_lt_length_iff.mpr
    apply List.mem_eraseDups.mpr
    exact List.mem_map.mpr ⟨i,List.mem_range.mpr (by omega),rfl⟩
  refine ⟨key,fun i hi => Nat.lt_of_lt_of_le (hn i hi) h,?_⟩
  intro i j hi hj hkey k hk
  have hfi : F[key i]'(hn i hi) = factor w n i := List.getElem_idxOf (hn i hi)
  have hfj : F[key j]'(hn j hj) = factor w n j := List.getElem_idxOf (hn j hj)
  have he : factor w n i = factor w n j := by
    rw [← hfi,← hfj]
    congr
  have hv := congrArg (fun L => L[k]?) he
  simpa [factor,hk] using hv

theorem shorten_codes {w : Nat → α} {l n b : Nat} (hl : l ≤ n)
    (h : Codes w p n b label) : ∃ key, Codes w p l (b+(n-l)) key := by
  let key (i : Nat) := if i+n ≤ p then label i else b+(i+n-(p+1))
  refine ⟨key,?_,?_⟩
  · intro i hi
    unfold key
    split
    · have := h.1 i (by omega)
      omega
    · omega
  · intro i j hi hj he k hk
    unfold key at he
    split at he <;> split at he
    · exact h.2 i j (by omega) (by omega) he k (by omega)
    · have := h.1 i (by omega)
      omega
    · have := h.1 j (by omega)
      omega
    · rw [show i = j by omega]

theorem dictionary_of_factors [DecidableEq α] {w : Nat → α} {n C K : Nat}
    (hC : 1 ≤ C) (hm : 3 ≤ m) (hlo : 3*m ≤ n) (hhi : n ≤ 3*m+2)
    (hK : K = 4096*(C+1)) (hcomp : complexity w (K*m) n ≤ C*n) :
    ∃ book plan, Description w (K*m) K book plan := by
  obtain ⟨key,h⟩ := code_of_complexity hcomp
  obtain ⟨key',h'⟩ := shorten_codes hlo h
  have bound : C*n+(n-3*m) ≤ 5*C*m := by
    have h1 := Nat.mul_le_mul_left C hhi
    have h2 := Nat.mul_le_mul_left C hm
    rw [Nat.mul_add,show C*(3*m) = 3*(C*m) by ac_rfl,Nat.mul_comm C 2] at h1
    rw [Nat.mul_comm C 3] at h2
    rw [Nat.mul_assoc]
    omega
  exact dictionary_of_codes (label := key') (by omega) hK
    ⟨fun i hi => Nat.lt_of_lt_of_le (h'.1 i hi) bound,h'.2⟩

end Symbolic63.Dictionary

#print axioms Symbolic63.Dictionary.make_dictionary
#print axioms Symbolic63.Dictionary.dictionary_of_codes
#print axioms Symbolic63.Dictionary.dictionary_of_factors
