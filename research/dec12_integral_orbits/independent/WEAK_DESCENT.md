# The complementary stopping rule has uniform mixing at every endpoint

**PROPOSED written theorem.** Use the shortcuts $T(2x)=x$ and
$T(2x+1)=3x+2$, with $U_t=2Q_t-t$ for the number of odd
departures minus the number of even ones. Stop a physical word at

$$
                   \tau=\min\{t>0:U_t\le0\}.
$$

The possibilities are a single zero, or $1w0$ with w Dyck.
Iterating the stopping rule counts **all** weak minima, including ties.
Words in this note are chronological. A legal inverse word at y is
read from the right, with zero doubling and one replacing u by
$(2u-1)/3$ when $u\equiv2\pmod3$. Let $y_v$ denote its source.
As before, $A_v=3^{Q(v)}2^{-|v|}$.

On functions of trits $y\in\mathbb Z_3$ use the operators

$$
 Ef(y)=\tfrac12 f(2y),\qquad
 Of(y)=\tfrac32 1_{y\equiv2\bmod3} f((2y-1)/3),\qquad D=E+O .
$$

Write $K$ for the weighted inverse sum on $1w$ with w Dyck,
and $L$ for the weighted inverse sum on $\tau$-words, each using
$A_v f(y_v)$. These give a factorization

$$
                  I-D=(I-L)(I-K),\qquad L=E(I+K).
$$

Indeed, first hitting reverse U equal to one takes either one
odd inverse or one even inverse followed by two first hits,
so $K=O+EK^2$. The operators are bounded on continuous functions
by [CATALAN (2)](CATALAN.md). While the K transfer at moving
points may grow exponentially, the other factor behaves differently.

## Results

Let $m_3$ denote Haar probability and let $\Theta$ be the continuous
function of [CATALAN (1)](CATALAN.md), of mean one and bounded
above and below by positive constants on units, zero on nonunits.
Then

$$
 L\Theta=\Theta,\qquad
 \boxed{\displaystyle
 \sup_{y\in\mathbb Z_3}
     |L^j f(y)-\Theta(y)\textstyle\int f\,dm_3|
                        \longrightarrow0 }                        \tag{1}
$$

for every continuous f. For $|f|\le1$ depending only on the first
$b\le j^{1/3}$ trits, the error is $O_A((1+j)^{-A})$ for each A,
uniformly over all those tests. This bound also holds for a fixed
continuous f whose variation on every depth-b cylinder is
$O_B((1+b)^{-B})$ for all B, with constants allowed to depend on f.

For a ternary unit y, the canonical inverse step selects v with
probability $A_v\Theta(y_v)/\Theta(y)$ among the legal
$\tau$-words. Start at any unit, take j such steps, and let
$S_j$ be the number of singleton zeros and $N_j$ the total number of
shortcut bits. For $t\in\mathbb R$, $\lambda\ge0$,

$$
 \boxed{\displaystyle
 \mathbb E_y\exp\left(
      it\frac{S_j-j/2}{\sqrt{j}}-\lambda\frac{N_j}{j^2}\right)
       \longrightarrow
     \exp\left(-\frac{t^2}{8}-\sqrt{\lambda/2}\right) }            \tag{2}
$$

**uniformly over all units y**. The limiting normal and positive
stable variables are independent. For positive ordinary units the
inverse paths are actual integer paths. With source x one may
replace $N_j/j^2$ by $\log(x/y)/(\nu j^2)$, where
$\nu=\log2-\tfrac12\log3$, in the same limit.

The input for the new mark and growing trit precision is
[PR 233, HOT §4, (6)](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/HOT.md),
including its stated dependencies. We use the **active-date**
estimate before its four-bit swap, and give the altered experiment
below. The cone estimates here concern a first weak decrease,
which need not happen on the unknown forward integer trajectory.
The changed mark is essential because the original swaps do not
preserve weak contacts with the minimum.

## 1. The extra mark

For a tape let $a$ be its final U, m its minimum including time
zero, and define for integer $d\ge0$

$$
 B_d=\#\{i>0: U_i=\min_{0\le j\le i}U_j,\ U_i\le-d\}.
$$

These are marks relative to a possible earlier minimum.
If $v=pq$, then

$$
 B_d(v)=B_d(p)+B_{a(p)-\min(m(p),-d)}(q).                          \tag{3}
$$

The final and minimum heights follow the rule in CATALAN §1.
For example $110$ and $101$ have the same final and minimum heights
but different $B_0$. Instead, in **reverse** shortcut order use

$$
                         11011\ \longleftrightarrow\ 10111.
$$

In physical order both alternatives are strictly above their
starting level at every positive date, and have the same final
height. They leave every $B_d$ of the full tape unchanged.

We claim that if X is uniform on any H consecutive positive
integers, $m_* =\min(t,\log_2 H)$, and $|\psi|\le1$ has mean zero
modulo $3^b$ with $1\le b\le C(1+m_*)^{1/3}$ for fixed C, then

$$
 \left\|\mathbb E\,\psi(X)
     \delta_{(T^t X,\ Q_t,\ \min U,\ B_0)}\right\|_1
                   \ll_{A,C}(1+m_*)^{-A}.                          \tag{4}
$$

Here all tape marks are through t, and the norm is the sum of
absolute masses. We detail the modifications to CATALAN §1,
which also permit tests of all extra trits simultaneously.

For N iid geometric gaps put $S_i=G_1+\cdots+G_i$,
$Z_N=\sum_{i\le N}3^{i-1}2^{-S_i}$ in reverse order.
For a primitive character of conductor $3^h$, $h\asymp N$ and
$h\le N+C N^{1/3}$, the bound

$$
     |\mathbb E\chi(Z_N)v|\ll_{A,C}N^{-A}
$$

holds when $|v|\le1$ is any function of $S_N$, the physical minimum
and all $B_d$. In HOT §4, (6), the useful dates have
$h-1-h^{4/5}\le Q_t\le h-1-h^{1/2}/16$. In particular a block of
five raw bits there finishes before the N-th one for large N,
including the possible extra trits. At each tested active date
reveal five bits together, resuming the scan after the block.
If they form the displayed pair, hide which alternative occurred.
The conditional chance of a hit at each fresh trial is $1/16$.
The choices remain independent and fair conditional on the
disclosures, since the future schedule sees identical times and
counts. The fifth bit is common, so the difference in $Z_N$
is still $(3/8)3^{Q_t}2^{-t}$ in absolute value.
Its trit phase multiplied by eight is active, hence the phase
before multiplication has distance at least $1/80$ from the
integers. The mark is fixed. Each hidden choice therefore costs
a fixed factor strictly less than one in the absolute conditional
Fourier expectation. Outside the exceptional set of HOT (6)
there are at least $\lfloor h^{1/16}/5\rfloor$ trials, since
each scan skips at most five tested dates including its own.
Having this many trials and fewer than $1/32$ of this number
of successes costs exponentially little in $h^{1/16}$ by
completing missing trials with fresh randomness as there.
This proves the coefficient bound.

For clarity on mark counts, lift $Z_n$ from n trits to $n+b$ trits
as in CATALAN §1, with $b\le C n^{1/3}$. At each successive level
$n<h\le n+b$ stop after the first j gaps reaching
$\lfloor h\log_2 3\rfloor$ bits. Discard the same exceptional
sets as there, so $j\le .9h$, $S_n\le4n$ and the maximum atom on
the stopped part in a fixed length cell is $O(h^{C_L}3^{-h})$,
with losses $O_L(h^{-L})$ in total probability. The physical
concatenation has the **remaining** part first. To retain any one
$B_d$ for the whole tape, fix its value on the remaining part,
the length and the minimum there. These determine the one cutoff
in (3) required on the stopped part. Split the stopped part by
this one count and its minimum also. The number of cells is
polynomial in h, even for arbitrary prescribed d. In each,
the same convolution and Parseval bound of CATALAN applies.
The second factor now uses $N=n-j$ and conductor depth $h-j$,
with $(h-j)-N\le C' N^{1/3}$. The coefficient just proved gives
the needed arbitrary power. Summing the bound and then the lifts
costs only polynomial factors. This is a sum-norm comparison of
all lifts, without a factor $3^b$.

In the ordinary input argument at the end of CATALAN §1, the
initial zeros and the remaining trajectory from the intermediate
odd state are both known. Formula (3) shows that the marked gaps
with a single prescribed cutoff suffice. Taking
$n=\lfloor m_*/20\rfloor$ complete gaps as there proves (4),
since the fixed multiplicative constant in the trit range is
arbitrary.

## 2. Identifying the bounded harmonic function

Let $D_m$ now denote the operator on all Dyck words of length
$2m$ and $K_m=D_m O$. Write $P_m=E K_{m-1}$ for the operator
on primitive Dyck words of length $2m$, $m\ge1$, so
$P=\sum_{m\ge1}P_m$ and $L=E+P$. Put
$d_m=C_m/4^m$ with $C_m$ the Catalan number. Then
$\int D_m f\,dm_3=d_m\int f\,dm_3$. Indeed a word with q ones
has exactly one legal cylinder of depth q and the inverse input
is Haar there. In particular L preserves the Haar integral,
since $\sum d_m=2$ and $\int P_m f=(d_{m-1}/4)\int f$.
The sum of the $d_m$ follows by counting a fair walk stopped
on first hitting one, or by the Catalan generating function.

For a fixed continuous f, uniformly in y,
$$
  D_m f/d_m\longrightarrow \Theta\int f\,dm_3,\qquad
  P_m f/d_m\longrightarrow \tfrac12 E\Theta\int f\,dm_3 .
                                                                    \tag{5}
$$
The first holds for functions of finitely many trits by the
source cancellation [CATALAN (5)](CATALAN.md) and its main
estimate (1). Uniform approximation suffices since
$\|D_m1\|_\infty\ll d_m$. For the second use continuity of O,
$\int Of=\frac12\int f$ and $d_{m-1}/d_m\to1$.

Cut a nonempty Dyck word at the beginning of its last primitive
excursion. This gives $D_m=\sum_{j=1}^m P_j D_{m-j}$ for $m>0$.
Apply to 1 and divide by $d_m$. For bounded j the contribution
tends term by term to $P_j\Theta$. For bounded $l=m-j$ the limit
is $\frac12 d_l E\Theta$ by (5). These account for the full
limit because the summand norm before division is at most
$C d_j d_{m-j}$, with $d_j\asymp (1+j)^{-3/2}$. Omitting both
ends through index M costs $O((1+M)^{-1/2})$ after division,
uniformly in m. Thus
$$
              \Theta=P\Theta+E\Theta=L\Theta .
$$

## 3. Uniform convergence

A tape made of j successive $\tau$-words is exactly a tape
ending at a weak minimum with $B_0=j$. Indeed the first new weak
minimum is the first stop, and restarting there counts precisely
the remaining contacts, by (3). In a cell of length n and grade q
one has $A=3^q2^{-n}\le e^{-\nu n}$ and $n\ge j$. The affine
enclosure of CATALAN §2 places all ordinary sources in
$((y-1)/A,y/A]$, since every suffix has at least as many zeros
as ones. At a given length the test of membership is determined
by the observables of (4). Hence for every test $\psi$ as in (4)
with $b\le j^{1/3}$,

$$
               \|L^j\psi\|_\infty\ll_B(1+j)^{-B}                  \tag{6}
$$

for all B. Indeed the normalized error in one cell is smaller
than any power of $1+n$, uniformly in j. Sum over $n\ge j$ and
at most $n+1$ grades per n. Each fixed finite cell extends to
all trit endpoints by ordinary representatives, and the series
defining the operators converge uniformly by CATALAN (2).

Use (6) on $1_{3\nmid x}-2/3$. Since $\Theta\ge c>0$ on units
and $L^j\Theta=\Theta$, this bounds $\|L^j1\|_\infty$ uniformly.
Consequently (6) extends by uniform approximation to every
continuous centered function with error tending to zero.
It extends with arbitrary polynomial decay to any fixed centered
function satisfying the stated cylinder variation bound, by
taking its conditional expectation through
$\lfloor j^{1/3}\rfloor$ trits. This includes $1-\Theta$.
Subtracting $(\int f)\Theta$ proves (1) with all its rates.

## 4. Counts and time under the normalized law

Work on the compact unit set. Put
$$
 Mf=\frac{L(\Theta f)}{\Theta},\qquad
 Jf=\frac{E(\Theta f)}{\Theta},\qquad h=J1,\qquad
 \pi(f)=\int\Theta f\,dm_3 ,
$$
extending $\Theta f$ by zero on nonunits. The operator M is
a Markov operator, $\pi M=\pi$ and $\pi J=\frac12\pi$.
By (1) $M^j f\to\pi(f)$ uniformly for continuous f.
Also $h$ has the same cylinder regularity as $\Theta$ on units,
so the series
$$
              u=\sum_{l\ge0} M^l(h-1/2)
$$
converges in the uniform norm and $(I-M)u=h-1/2$.

For fixed real t and fixed nonnegative $\lambda$ write $W_j$
for the one-step operator M with each transition multiplied by
$$
   \exp\big(it(1_{\text{singleton}}-1/2)/\sqrt j
                    -\lambda |v|/j^2\big).
$$
Its supremum operator norm is at most one. For each **fixed**
continuous f there is a uniform expansion
$$
 W_j f=M f+j^{-1/2}A f+j^{-1}B f+o_f(j^{-1}),
 \quad
 A=it(J-M/2),\qquad
 Bf=-\tfrac{t^2}8 Mf-\sqrt{2\lambda}\,h\,\pi(f).                 \tag{7}
$$
For the time term, (5) and $d_m\sim m^{-3/2}/\sqrt\pi$ give
$$
 \frac{P_m(\Theta f)}{\Theta}
      =\frac{h\pi(f)}{2\sqrt\pi\, m^{3/2}}+o(m^{-3/2})
$$
uniformly. Multiply by $1-e^{-2\lambda m/j^2}$ and sum.
The Riemann sum times j converges to
$\int_0^\infty (1-e^{-2\lambda x})x^{-3/2}\,dx=2\sqrt{2\pi\lambda}$
before the prefactor. Domination after truncation outside compact
x ranges follows from $1-e^{-a}\le\min(1,a)$ for $a\ge0$.
The singleton time costs $O(j^{-2})$ and the mixed error
$O(j^{-3/2})$. The centered count takes the values $\pm1/2$,
so Taylor expansion gives the other terms of (7).

Set $v=it u$, $c=\pi(B1+Av)=-t^2/8-\sqrt{\lambda/2}$,
using $\pi A=0$. For $b=B1+Av-c$ and any $\varepsilon>0$, choose
a fixed N large enough that $\|M^N b\|_\infty<\varepsilon$.
Then $w=\sum_{l<N}M^l b$ satisfies
$\|(I-M)w-b\|_\infty<\varepsilon$. In (7) use
$f_j=1+j^{-1/2}v+j^{-1}w$, expanding separately on the three
fixed functions. Since $(I-M)v=A1$,
$$
      \|W_j f_j-(1+c/j)f_j\|_\infty
                      \le\varepsilon/j+o(j^{-1}).
$$
Iterate j times by telescoping, using the norm bound and
$|1+c/j|\le1$ for large j. As $f_j\to1$ uniformly, letting
$\varepsilon$ tend to zero proves (2).

For ordinary y, $A=e^{-\nu N_j}3^{-S_j/2}$ and
$x/y=(1-\beta/y)/A$. The error in the logarithm for $y\ge2$
is bounded by $\log 2$. For $y=1$ note that a singleton sends
$[0,1]$ into $[0,1/2]$, and a primitive Dyck word of length at
least four sends $[0,1]$ into $[0,7/8]$. In fact its last two bits
are zero, improving the last-odd contribution $1/4$ of the bound
$\beta\le1-A$ in CATALAN §2 to at most $1/8$.
The only other block, $10$, multiplies the distance from one
by $3/4$. Hence $1-\beta\ge(3/4)^j/8$, also if every block is
$10$. This bounds the log error by $O(1+j)$, and $S_j\le j$.
After scaling by $j^2$ the claimed replacement is uniform.

## 5. What is left on the integer graph

Except at $x=1$, whenever the forward rule $\tau$ is finite it
gives strict ordinary descent. A singleton divides by two, and
a primitive Dyck word obeys $T^\tau x\le 1+A(x-1)$ with $A<1$.
Thus any additional component has points at which $\tau$ is
infinite, for example its least member. There can also be such
points in the component of one. In the level convention assigning
zero to site 1, these have negative level, since the path to
one has positive net U. For example $x=27$ eventually reaches one
and has no weak descent. A claim that all weak descents are
finite would therefore be false.

The uniformity of (1) and (2) comes from the enclosure for a
sequence of completed weak descents. If an escape exists, its
forward last exits instead follow K. On that side even the
unweighted inverse mass $K^j1$ need not stay bounded uniformly
in the endpoint. At the ternary point $-1$ the word consisting
of j ones contributes $(3/2)^j$ by itself. A positive ordinary
representative modulo $3^j$ has the same legal word. Thus no
bound for K analogous to (1) follows by interchanging the factors.

## Finite replay

[WeakDescent.lean](WeakDescent.lean) checks the reflected-height
counter, the guarded swap and the failure of the shorter swap,
the first-contact cut, its uniqueness and the equivalence of
the j-block parser with the terminal-height and contact test.
It uses Std only. [check_weak.py](check_weak.py) compares that
counter to the running minima, checks the stronger primitive
enclosure and tests the inverse operator factorization by
enumerating all words through length 15. Neither verifies the
analytic estimates in Lean.

~~~sh
lean -DwarningAsError=true WeakDescent.lean
python -X utf8 -B check_weak.py
~~~
