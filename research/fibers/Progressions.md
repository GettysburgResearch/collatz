# One time step separates every short relation on high paths

**Explore · PROPOSED, source-qualified.** This is an individual
orbit result. It does not use an entropy, density or drift
assumption on the tested trajectory. Its counting input is
[Lags](Lags.md), including the external inputs specified there.
For comparison, [Few sums][few] counted tuples near one target
for a fixed choice of weights. We permit simultaneous
post-selection of the coefficients and exhibit an arithmetic
progression of dates on which even that choice cannot make
a nontrivial short linear relation nearly vanish.

## 1. One step for all paths

Take $H$ consecutive positive odd states
$$
             2^{g_i}x_{i+1}=3x_i+1,\qquad g_i\ge1,
   \qquad y_i=2^{-\lfloor\log_2 x_i\rfloor}x_i\in[1,2).
$$
Fix $\epsilon\in(0,1)$, $A>0$ and positive integers $d,R,D$.
A coefficient is allowed to be any real algebraic number of
degree at most $D$ with primitive minimal polynomial of height
at most $H^A$ (maximum absolute coefficient).

There are constants $B,C>0$ and, for every sufficiently large
$H$, an integer $s$ with $1\le s\le H^\epsilon$, depending
on these parameters and $H$ alone, with the following property.
Require
$$
                         \min_i x_i\ge H^B.
$$
On **every** residue class of dates modulo $s$, every choice of
at most $R$ distinct dates and allowed coefficients, not all
zero, satisfies
$$
                        \left|\sum a_i y_i\right|>H^{-C}.        \tag{1}
$$
A whole class has length at least $\lfloor H^{1-\epsilon}\rfloor$.
This includes signed integers up to $H^A$. No upper bound on
the heights is needed. In fact all but a vanishing fraction of
the possible steps in $[1,H^\epsilon]$ work simultaneously.

Here is the stronger version for polynomials. For any
homogeneous polynomial $P$ of degree at most $d$ with at most
$R$ terms in the variables on **one** such residue class, with
allowed coefficients, form the univariate polynomial
$$
        P_*(z)=P\big((2^{-b_i}z^i)_i\big),\qquad
 b_i=\sum_{j<i}g_j+\lfloor\log_2 x_i\rfloor
                                  -\lfloor\log_2 x_0\rfloor .
$$
Then
$$
          \boxed{\quad |P(y)|\le H^{-C}
                       \quad\Longleftrightarrow\quad
                       P_*(z)\equiv0 .\quad}                    \tag{2}
$$
For nonhomogeneous tests use the ratios $y_i/y_0$ on the
residue class of 0. Equation (2) holds there with $P(y/y_0)$
on the left. Indeed one homogenizes by adjoining the
coordinate at date zero. We allow constant factors in the
bounds by choosing slack in $B,C$.

This describes the obstruction from equal sums of dates.
Two monomials with different sums of their dates cannot cancel
formally. Those with the same sum can, since the corresponding
sums of the $b_i$ differ by bounded integers. It would be
incorrect to assert independence of all degree-two monomials
on the full progression. In particular (2) is not a
nonvanishing theorem for ordinary Hankel minors.

## 2. A universal set of exceptional differences

Let $\gamma=\log_2 3$. We first give an arithmetic consequence
of Lags for bounded integers $u_i,v_i$, with
$$
          |u_i|\le LH,\qquad |\gamma u_i-v_i|\le L,
$$
where $L$ is a fixed positive constant. Fix an upper bound $r$
on the number of terms, and let $a_i$ be nonzero integers of
magnitude at most $H^K$, with $K$ fixed.

For every $\eta>0$ there is a constant $C_0$ and for each
$H$ a set $\mathcal E_H$ of $O(H^\eta)$ positive integers
at most $2LH$ such that
$$
  \left|\sum a_i 3^{u_i}2^{-v_i}\right|\le H^{-C_0}
 \quad\Longrightarrow\quad
 \begin{cases}
  \sum a_i z^{u_i}2^{-v_i}=0\text{ as a Laurent polynomial},\\
  \hfill\text{or}\\
  0<|u_i-u_j|\in\mathcal E_H\text{ for some pair}.
 \end{cases}                                                     \tag{3}
$$
The set need not see the $a_i$ in advance.

Group terms at equal $u$. Within a group take $v$ equal to
the largest $v_i$, giving an integral coefficient with only a
bounded growth factor. Drop zero coefficients. If anything
remains, all terms have distinct first exponents and individual
magnitudes bounded below by $2^{-L}$. For two or more terms
divide by $3^{u_i}2^{-v_i}$ of the first term. Now an application
of Lags, with the first term anchored at exponent zero and
$b_i=1$ in its notation, bounds by $O(H^\eta)$ the possible
lists of relative exponents in any cancellation to high
precision whose proper subsums have a prescribed power lower
bound. The fixed bounds on the exponents after anchoring and
the factor $2^L$ lost in either direction are absorbed by
increasing constants.

Explicitly choose a threshold exponent $C_1=1$ and recursively
choose $C_j>C_{j-1}+1$ large enough for Lags on $j$ terms
with proper subsum threshold $H^{-C_{j-1}-1}$ after division.
If a sum of $j$ terms is at most $H^{-C_j}$ in magnitude,
either apply that bound, or use a smaller nonempty subsum of
size $l<j$ and magnitude at most $H^{-C_l}$. A singleton
cannot occur.

Take $C_0=C_r$ and collect absolute nonzero differences of
first exponents from all the lists, for each $2\le j\le r$.
This proves (3).

Take $\eta=\epsilon/3$. Each member of $\mathcal E_H$ has
$O(H^{\epsilon/3})$ divisors by the elementary divisor bound.
Indeed for all large enough primes $p$, $1+a\le p^{a\epsilon/3}$
for every nonnegative exponent $a$ and the finitely many
remaining primes cost bounded factors. Thus all but
$O(H^{2\epsilon/3})$ candidate steps divide none of
$\mathcal E_H$. For any of the remaining steps, all sums with
the $u_i$ in a **common** residue class must obey the formal
cancellation alternative whenever they are small.

## 3. Reading the leading bits

By multiplying the actual odd-step identities,
$$
 \frac{y_i}{y_0}=3^i2^{-b_i}
             \prod_{j<i}\left(1+\frac1{3x_j}\right)
             =3^i2^{-b_i}\big(1+O(H^{1-B})\big).
$$
In particular $|\gamma i-b_i|\le2$ for large $H$ and $B>2$.
The numbers $3^i2^{-b_i}$ have bounded magnitude. Substitution
in any of the polynomials of §1 changes the normalized value by
at most $O(H^{A+1-B})$ since the coefficient magnitudes are at
most $1+H^A$. For the homogeneous statement divide by $y_0$
to the common degree.

Suppose first that the coefficients are integers. Each monomial
of degree $d'$ gives $u$ equal to the sum of its dates and
$v$ equal to the sum of the corresponding $b_i$, counting
multiplicities. Thus (3) applies with $L=2d+2$. The $u$'s
all belong to one residue class since $d'$ is fixed.

For algebraic coefficients take the field $K_0$ generated by
all of them, of degree $m\le D^R$. There is a positive integer
$Q\le H^{AR}$ such that $QP$ has algebraic integer coefficients,
by using the leading coefficients of the minimal polynomials.
For $Q P$ form the product over the $m$ field embeddings,
before the substitution defining $P_*$. This produces a
homogeneous polynomial with rational algebraic integer
coefficients, hence integers. Its degree, number of terms and
coefficient height are bounded by $dm$, $R^m$ and $H^{O(1)}$
respectively, since every conjugate of an original coefficient
has absolute value at most $1+H^A$. Take the constants in §2
large enough to include these products.

The resulting formal univariate polynomial is zero exactly when
$P_*$ is zero. Indeed substitution commutes with all embeddings
and the polynomial ring is a domain. At $z=3$ each other factor
is bounded by a fixed power of $H$, again by boundedness of
$3^i2^{-b_i}$. Thus for the allowed steps from §2,
$P_*\ne0$ implies $|P_*(3)|\ge H^{-C'}$ for some fixed $C'$.
Choose $C$ with slack above $C'$ and $B$ with enough further
slack to absorb the substitution errors. If $P_*$ is zero,
only these errors remain. This proves (2), and (1) follows
since the monomials in a nonzero linear form have distinct dates.

## 4. Extracting simultaneous polynomial separation

For every allowed step $s$ and the progression starting at date
0 we can choose a
sublist of positive dates of size $\gg_d H^{(1-\epsilon)/d}$
on which **every** nonzero polynomial as above in the ratios
$y_i/y_0$ has magnitude $>H^{-C}$. The sublist can be chosen
independently of the path for a step allowed by §2.

Here is an elementary construction. Choose a prime
$p>d$ comparable to $(H/s)^{1/d}/(2d)$ from below by Bertrand's
postulate. Take
$$
          i_a=s\sum_{j=1}^d [a^j]_p (dp)^{j-1},
                      \qquad 1\le a<p,
$$
using least residues. These dates are below $H$.
Sums of at most $d$ dates, allowing repetitions, are unique as
multisets. Indeed pad to exactly $d$ by zeros, include the
formal index $a=0$ for padding, and divide by $s$. There are
no carries in base $dp$. The first $d$ power sums over
$\mathbb F_p$ determine the multiset by Newton's identities.
Thus in (2) all distinct monomials in these ratios have distinct
exponents. For $d=1$ the full positive progression works.

## 5. Consequences and limits

* If the height ratio is at most $H^a$ for fixed $a$, the
  homogeneous results hold also for $x_i/M$ with $M=\min x_i$.
  Indeed clear the common power of two at the minimum. The
  remaining dyadic factors in each coefficient are integers
  at most $(2H^a)^d$. Multiplying any algebraic coefficient
  by such an integer preserves a fixed polynomial height bound
  by rescaling its minimal polynomial. Use the correspondingly
  increased $A$. In (2) for these physical states the formal
  substitution becomes $2^{-\sum_{j<i}g_j}z^i$, with a common
  scalar omitted by homogeneity. For (1) this excludes even an exact bounded
  length rational dependence of the states with coefficients
  of polynomial height on the progression. The same argument
  with a common denominator handles the ratios $x_i/x_0$
  in §4.
* In particular on a putative primitive cycle of minimum $M$
  use $H=\lfloor M^{1/B}\rfloor$ for large $M$. A single
  allowed step works on **every** cyclic window of this length,
  even crossing the closing date. For the normalized $y_i$ no
  ratio hypothesis is needed.

* There is a form without any imposed floor. On $N$ consecutive
  distinct odd states take $H=\lfloor N^{1/(2B+2)}\rfloor$.
  Of the $N-H+1$ possible starts at most $O(N^{1/2})$ have
  a state below $H^B$ in their window, by counting the possible
  small integers and charging each to at most $H$ windows.
  The same step works on **all** remaining windows, with the
  same separation and coefficient bounds. This applies also
  to every sufficiently long primitive cycle, with cyclic
  windows and no minimum hypothesis.
* On any single escaping orbit, for each fixed sufficiently
  large $H$ every sufficiently late window obeys the conclusion.
  For families with $\log\min x_i/\log H\to\infty$, one can let
  $\epsilon\downarrow0$ slowly, giving a progression of
  $H^{1-o(1)}$ dates and a sublist of $H^{1/d-o(1)}$ dates.
  The separation exponent can deteriorate in that statement.

The theorem leaves room for an orbit with no such short
relations, and for a cycle whose only relevant relation is
spread over a long period. In particular, even in a fixed
height strip it does not permit taking $H$ to be a whole
lap with minimum only of order $H^2$. See
[the finite replay](check_progressions.py) for the algebra
of the observation and the sublist without asymptotic claims.

[few]: https://github.com/GettysburgResearch/collatz/blob/85e0e791ee2021a2570f1882660a49d38cb4b568/research/integer-fibres-20261212/waves/FEW_SUMS.md
