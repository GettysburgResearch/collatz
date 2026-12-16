# Exact average cost on a doubled time table

**Proposed finite theorem.** This combines the generic rank argument of
[Invariant](INVARIANT.md) with actual Hankel shifts. It replaces the
denominator $R-r+1$ of [Shift](SHIFT.md) by **R**, simultaneously at
every prime, once $R\ge 2r-2$. The proof does not require a cyclic
extension, unit columns, or primality conditions on r. It uses the
tensor-price axioms and no external arithmetic theorem.

Use the notation of [Shift](SHIFT.md), in particular
$$
 C=\sum_{i<a,j<b}e_i\otimes e_j\otimes e_{i+j},\qquad
 T_{ijt}=x_{t+i+j},\qquad V_R=(x_{t+s})_{0\le t\le N-R,\ 0\le s<R}.
$$
Let $r=a+b-1$, $r\le R$, and suppose $V_R$ has full column rank R
over the rationals. Let $D_R$ denote the positive gcd of its maximal
minors. If $R\ge 2r-2$ then at every prime p, every placement, every
scale and any local price over the algebraic closure,
$$
 \boxed{ 0\le P_\lambda(C)-P_\lambda(T)
              \le \frac{\lambda\log p}{R}v_p(D_R). }             \tag{1}
$$
Thus this total additional loss is at most $\lambda(\log D_R)/R$.
The same bound holds with the local prices averaged. More precisely,
(1) holds prime by prime for any full-rank $R\ge G_p(r)$ where
$$
    p^h\le r<p^{h+1},\qquad G_p(r)=p^h\lceil r/p^h\rceil .
$$
For $p>r$ this threshold is just r. If $r>1$ and $p^h<r$, it is
at most $r+p^h-1\le2r-2$. The other cases have $G_p(r)=r$.

## 1. The size of shifts of a digit set

Fix p. Put $G=G_p(r)$ and take any nonempty invariant subset I from
[Invariant (3)](INVARIANT.md), of size s. It is closed downward under
digitwise comparison in base p, and symmetric in $\{0,\ldots,r-1\}$
by swapping the two variables up to sign. The integers below G are
a full product of digit chains. Both I and any initial interval
$[0,t)$ are downsets in this larger grid. Under the uniform product
measure they are positively correlated: on a single chain this follows
by averaging products of pairwise differences, then induct by conditioning.
Consequently each prefix of length t in the r labels contains at least
$st/G$ members of I. By symmetry the same holds at the right end.
For an arbitrary nonempty interval J in the r labels, counting its
complement at the two ends gives
$$
              \frac{|I\cap J|}{s}\le\frac{|J|+G-r}G .
$$

For every subset $A\subset I$ and every $R\ge G$ this implies
$$
        \boxed{\big|A+\{0,\ldots,R-r\}\big|\ge R|A|/s.}           \tag{2}
$$
Indeed split the indicated sumset into its interval components.
In each component the contributing elements of A have a smallest
containing interval J. The length of this component is $|J|+R-r$.
Since $|J|\le r$,
$$
  |A\cap J|/s\le(|J|+G-r)/G\le(|J|+R-r)/R.
$$
Sum over the disjoint components. This also handles empty A.

## 2. Lifting rank deficiencies to the extended table

The hypothesis on $V_R$ ensures full rank of $V_r$. Work over the local
integer ring at p. Write $V_r$ after a unimodular output operation and
discarding zero rows as $\operatorname{diag}(p^{d_j})U$, U unimodular,
with nondecreasing Smith orders. Reduce the rows of U modulo p, and let
$e_k$ be the deficiency on columns I of the rows of order at most k:
$$
      e_k=s-\operatorname{rank}_{\mathbb F_p}
                   U[\{j:d_j\le k\},I],\qquad k\ge0.
$$
The minimum total row cost $Q(I)$ in [Invariant](INVARIANT.md) is
$\sum_{k\ge0}e_k$, since after the greedy basis selection exactly
$e_k$ selected rows have order greater than k.

Choose an echelon basis of the $e_k$-dimensional kernel on I, extended
by zeros to all r coefficients. View vectors as polynomials of degree
below r. Their distinct leading exponents form a set $A\subset I$.
Each kernel vector b lifts to a local integer vector f congruent to b
with
$$
                      V_r f\equiv0\pmod{p^{k+1}} .
$$
To see this lift $U b$ using **exact zeros** in all positions with
$d_j\le k$, and apply $U^{-1}$. The lift need not be supported on I.

For $0\le h\le R-r$ the coefficient vector of $z^h f(z)$ maps to zero
modulo $p^{k+1}$ under $V_R$, by retaining the corresponding successive
time rows. The reductions of these shifted vectors have leading
exponents covering the sumset in (2), hence span dimension at least
$Re_k/s$ over the residue field. On the other hand the reductions of
all vectors solving this congruence have dimension exactly the number
of Smith orders of $V_R$ greater than k, by its Smith diagonal.
Summing over k proves
$$
                   v_p(D_R)\ge(R/s)Q(I).
$$
Maximize over invariant I and apply [Invariant (4)](INVARIANT.md) to
obtain (1).

## 3. Interpretation

In particular, for any nonsingular R-row minor B of $V_R$, the
additional loss divided by scale is at most
$$
   \frac{\log D_R}R\le \frac{\log|\det B|}R
        \le \log\max_t|x_t|+\tfrac12\log R.
$$
This is an upper barrier for an individual, unwrapped lag tensor.
The geometric price equals that of C by full rank. One still has to
account for the loss of C itself. The proof gives no such rank
hypothesis for free on an arbitrary trajectory.

## 4. The global height is already sufficient in two cases

Apply the simultaneous comparison **only to the bare tensor C** as an
external hypothesis. Then the full lag estimate follows from (1)
under either of the following extra hypotheses, retaining all the
earlier assumptions.

* Some nonsingular R-row minor B uses only entries $x_i$ with
  $r-1\le i\le N-r$. For example the extended Hankel table formed on
  just this central subsegment has full column rank R.
* $R\ge ab$.

Indeed write $h_\infty$ for the log Frobenius norm and note that
$h_\infty(C)=\tfrac12\log(ab)$. In the first case each column of B has
norm at most the Euclidean norm of the central subsegment. Each entry
of the subsegment is used exactly ab times in T, counting by its time
index even if values repeat. Thus Hadamard gives
$$
         \frac1R\log D_R\le h_\infty(T)-h_\infty(C).               \tag{3}
$$
In the second case use the arithmetic-geometric mean on the squared
column norms in Hadamard. We get
$$
       D_R^{2/R}\le \|V_R\|_F^2/R\le \|T\|_F^2/(ab).
$$
For the last inequality compare multiplicities at each time index.
On the central subsegment the fractions of the R columns and ab lag
pairs using the index are at most one and exactly one respectively.
For an initial index $j<r-1$, the first fraction is at most $(j+1)/R$
and the second at least $(j+1)/(ab)$, since each lag sum through j
occurs at least once and $N\ge2R-1$. The terminal indices follow by
reversal. This proves (3) also in the second case.

Adding (3) to the comparison for C proves the comparison for T,
since $H(T)=H(C)$. This reduces a possible contradiction to the
rank-deficient case or failure of these hypotheses. The reduction
itself does not rule out a counterexample to Collatz.

## 5. An unconditioned rank input on every simple shortcut path

Take **shortcut** time here, so
$2x_{t+1}=3^{u_t}x_t+u_t$, $u_t=x_t\bmod2$. Suppose $x_0,\ldots,x_{N-1}$
are distinct positive integers. Fix $R\ge\max(r,2r-2)$, and suppose
$$
           N>\log_2 x_0+3r+2R+2^R .                               \tag{4}
$$
The central subsegment in §4 has an R-row minor **odd**, in particular
nonzero. Thus (1) applies, the contribution at 2 is exactly zero, and
the full height reduction of §4 holds. This covers
$R=\lfloor(1-\epsilon)\log_2 N\rfloor$ on every sequence with
$\log x_0=o(N)$, and even $R=\lfloor\log_2 N\rfloor-1$ there.

**Proof.** Let $M=N-2(r-1)$ be the central length. A nonzero kernel
polynomial over $\mathbb F_2$ for the R-column central table has first
and last nonzero coefficients at h and $h+d$, $h+d<R$. Consequently
the parity word starting at $s=r-1+h$ of length $L=M-R+1+d$ satisfies
an order-d binary recurrence with first and last coefficients one.
For $d=0$ the word is zero. For $d>0$ the recurrence gives an invertible
update on the $2^d$ possible d-blocks. In both cases the word has a
period $p\le 2^d\le 2^{R-1}$. Inequality (4) ensures $p<L$.

Hence the two trajectories from $x_s$ and $x_{s+p}$ have at least
$L-p-1$ matching parity departures within the given segment.
Subtracting their shortcut recurrences shows
$2^{L-p-1}\mid x_{s+p}-x_s$, since the multiplier left after clearing
twos is odd. But $x_t\le2^t x_0$, and (4) gives
$L-p-1>s+p+\log_2 x_0$. Thus their difference vanishes, contradicting
distinctness.

This supplies the rank input for a growing family of lag widths. It is
a restriction on attempts to overspend with those widths, not an
upper bound on the rank of an escaping orbit.
