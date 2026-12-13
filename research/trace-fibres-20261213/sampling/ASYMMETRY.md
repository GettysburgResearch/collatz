# Two slopes at the stationary point zero

**PROPOSED written theorem.** We use the single-depth densities
$D_j(a)$ and $B_a(J)=\sum_{j=1}^J D_j(a)$ as in [SHIFT](SHIFT.md).
This is the quotient by all diagonal integers. The normalization
is on the unit circle.

Let $d_1$ be the ordinary natural density of positive starts
reaching one. Let
$$
             w_1=2\sum_{y>0\ {\rm odd},\ y\to1} f(y)
$$
be the probability of the same event under the stationary
odd landing law of [PR 229 DIAGONAL][I]. We use
[PR 229 DENSITY][F] including its proof of (3),
and [PR 237 TAO (1)][T] with its stated input. For existence
of natural density we may use [LOCAL](LOCAL.md) with the
stopping set $\{1\}$ and total mass on this hitting label.

Put $\kappa=2-\log_2(10/3)>0$. For an integer $0\le l<\kappa J$
let $n=2J-l$ and
$$
         A_J^\pm(n)=2^n\int_0^{2^{-n}} B_{\pm a}(J)\,da .
$$
For $l\to\infty$ in this range, at **any speed**, we have
$$
 \boxed{\begin{aligned}
   B_0(J)-A_J^+(n)&=\tfrac12 w_1 l+o(l),\\
   A_J^-(n)-A_J^+(n)&=\tfrac12 d_1 l+o(l),\\
   B_0(J)-A_J^-(n)&=\tfrac12 (w_1-d_1)l+o(l).
 \end{aligned}}                                                     \tag{1}
$$
In the first formula we may replace $A_J^+(n)$ by the single
value $B_{2^{-n}}(J)$. The sign convention is $D_j$ at
$(R-Z)/3^j$ as in [OVERLAP](OVERLAP.md). Reversing this sign
would interchange the two sides of zero.

Thus the same local profile gives both a probability weighted
by the real density and an ordinary integer density. In
particular the first two slopes would each be $1/2$ under
universal convergence. We do not prove either sharp lower bound.

## 1. A uniform modulus at positive integers

For $b\ge1$ and each fixed A we need
$$
        \sum_{m=1}^\infty \sup_{|u|\le 2^{-b}}
                     |f(m+u)-f(m)|\ll_A b^{-A}.                  \tag{2}
$$
Here is a derivation from the proof of DENSITY, using the
notation $P_i,B_w,D_q$ of its §1 only in this paragraph and
the next two. In the telescoping formula (2) there for
$f(x)-P_{\lceil b/2\rceil}(x)$, all $q>b^{1/4}$ together
cost $O_A(b^{-A})$ uniformly in x by (3) there.

Take $q\le b^{1/4}$ and $i\ge b/2$. For any integer $m\ge1$,
$$
                  |2^i m-B_w|\ge 2^{i-b/3}                       \tag{3}
$$
for large b. To prove it, write
$B_w=\sum_{r=1}^q 2^{a_r}3^{q-r}$, with increasing exponents.
Choose an integer j in $[i-b/4,i]$ for which no exponent
lies in $[j-4q-4,j)$. At most $q(4q+4)$ choices are forbidden.
The part below j has size at most $2^{j-1}$. The remaining
part is divisible by $2^j$ and cannot be $2^im$.
In fact if it is nonempty its binary valuation is its least
exponent, less than i. This proves (3).

For $x=m+u$, $|u|\le2^{-b}$, the arguments $2^ix-B_w$
are therefore negative or at least $2^{i-b/3-1}$. At a
fixed $i,q$ their nonempty half-cells in DENSITY are disjoint
because the offsets are distinct. Their absolute contributions
sum to at most a constant times
$\Pr(3^q R\ge 2^{i-b/3-1}-1)$. The finite half moment makes
this exponentially small in i, uniformly in this range of b
and q. Summing i and q proves
$|f(x)-P_{\lceil b/2\rceil}(x)|\ll_A b^{-A}$ there. Finally
the $P$ term changes by $O(2^{-b/2})$ by boundedness of f.
This proves the required estimate for each m uniformly.
Sum first to $b^{A+2}$, increasing the exponent, and use
the inverse-square density envelope on the tail to give (2).

## 2. The common part and the positive sample

For an odd positive y let $L_J(y)$ denote the elapsed
shortcut time through J next-odd transitions. It starts on
an odd state and ends on the next odd state after the Jth
odd departure. Thus $Q_h(y)\le J$ precisely for $h\le L_J(y)$.
We have
$$
                  B_0(J)=\sum_{y>0\ {\rm odd}} f(y)L_J(y).
$$
The general expression from OVERLAP (4) is
$$
  B_a(J)=\sum_{h\ge1}\sum_{z\in\mathbb Z\ {\rm odd}}
                   f(z+2^ha)\mathbf1_{Q_h(z)\le J}.              \tag{4}
$$
At $|a|\le2^{-n}$ in our range, every contributing z is
positive. Indeed if z is negative then $T^h z\le-1$, so
the affine formula gives $|z|\ge2^h3^{-Q_h(z)}$. This
makes $z+2^h a\le0$ since $n>J\log_2 3$.

By (2), summing $h\le n$ in (4) costs only a bounded
absolute error in replacing $f(y+2^ha)$ by $f(y)$, using
boundedness and the envelope also at $h=n$. This gives a
common contribution
$$
                \sum_{y>0\ {\rm odd}} f(y)\min(L_J(y),n)+O(1).   \tag{5}
$$
For $h=n+s$, $s\ge1$, the remaining positive-side cost
in the average is
$$
        \le 2^{-s}\int_0^{2^s}\sum_{y\ge1} f(y+u)\,du
                    \ll (1+s)2^{-s}.
$$
At the single sample $a=2^{-n}$ the bound is $O(2^{-s})$.
Thus (5) already estimates both these quantities.

If y never reaches one, then
$L_J(y)\le \log_2 y+(2-\kappa)J$ since all odd departures
are from states at least three. If y reaches one, then
$L_J(y)=2J+O_y(1)$ for all sufficiently large J.
Always $L_J(y)\le\log_2 y+2J$. Consequently the difference
between $B_0(J)$ and (5), divided by l as $l\to\infty$,
tends to $w_1/2$ by dominated convergence, even if
$\kappa J-l$ is bounded. This proves the first formula of (1).

## 3. An ordinary count for the negative side

For successful odd y let r be its number of odd departures
to the first hit of 1, and put $D(y)=L_r(y)-2r$.
The letter D without subscript denotes this clock difference,
not a density. We claim
$$
 A_J^-(n)-A_J^+(n)=
     \sum_{s\ge1}2^{-s}
       \#\{1\le y\le2^s:\ y\ {\rm odd},\ y\to1,\ D(y)\ge s-l\}
                                      +O(1).                       \tag{6}
$$
The error is uniform in J and l in the stated range.
For $h=n+s$ the negative-side contribution is exactly
$$
     2^{-s}\sum_{y>0\ {\rm odd},\ Q_{n+s}(y)\le J}
                \int_{y-2^s}^y f(v)\,dv .
$$
Replace the integral by $\mathbf1_{y\le2^s}$. For $y\le2^s$
its error is $O((1+y)^{-1})$. For $y>2^s$ the total error
is $O(1+s)$ as well, by integrating the inverse-square
majorant and splitting at $y=2^{s+1}$. The weighted errors
are summable.

With $y\le2^s$ the grade condition forces a visit to one by
date $n+s$, since otherwise
$1\le T^{n+s}y\le 2^{-n}(10/3)^J<1$. This implies
$r\le J$ and $L_J(y)=2J+D(y)$, giving the test in (6).
Conversely for a successful y we have
$$
                 D(y)\le\log_2 y-\kappa r ,
$$
by the bound on odd multipliers before the first hit.
So $D(y)\ge s-l$ implies $r\le l/\kappa<J$, and again
$L_J(y)=2J+D(y)$. This proves (6).

The part of the series in (6) with $s>C l$ is exponentially
small for a sufficiently large absolute C as $l\to\infty$.
Indeed $r\le l/\kappa$ and $L_r(y)\le s+2r$. A fixed
binary word ending at 1 determines at most one start. Thus
the number of possibilities is at most
$$
       \sum_{0\le r\le l/\kappa}\ \sum_{t\le s+2r}\binom tr
                                 \ll 2^{s/2}
                      \qquad(s>C l)
$$
by a binomial tail or entropy bound with sufficiently large C.

## 4. Ordinary successful clocks

We include the elementary probabilistic consequence of TAO (1)
used here. Extend D to all successful positive integers as time
minus twice the grade to the first visit to one. For every
fixed $\epsilon>0$,
$$
           \#\{y\le X:\ y\to1,\ |D(y)|>\epsilon\log X\}=o(X).   \tag{7}
$$
Let $\mu_X$ place mass $1/X$ at $D(y)$ for each successful
$y\le X$. Write $\tau_c$ for translation by c. In sum norm,
for each fixed A as $X\to\infty$,
$$
     \mu_X=\tfrac12\tau_1\mu_{X/2}
          +\tfrac12\tau_{-1}\mu_{3X/2}+O_A((\log X)^{-A}).        \tag{8}
$$
The even branch follows by dividing by two. The odd branch
other than 1 goes to $z\equiv2\pmod3$, up to $3X/2+1/2$.
Here its clock is $D(z)-1$. To replace this progression by
one third of all integers with arbitrary bounded test of D,
use TAO (1) at $t=\lceil\log_2(2X)\rceil$. The success test
is readable from the terminal value. The formula
$D(z)=t-2Q_t(z)+D(T^t z)$ holds until the first visit to 1.
If the visit occurs before t, the possible terminal states
are 1 and 2. For such states the formula still holds if
$D(1)=0$ and $D(2)=1$, since the two-step clock difference
on the standard cycle is zero. Thus the test is always a
function of the exact pair in TAO. Endpoint and singleton
errors cost $O(1/X)$.

Iterate (8) with fair independent choices, stopping when
the log of the size first drops below a fixed large M.
The log size has bounded increments $-\log2,\log(3/2)$ and
strictly negative drift. Its expected visits to any unit interval
are bounded uniformly. Indeed after the first visit, a return
j steps later requires a displacement of modulus at most one,
of exponentially small probability for large j. Thus for
$A>1$ the accumulated sum-norm error is $O_A(M^{1-A})$.
This iteration may first be stopped at a deterministic horizon,
then that horizon sent to infinity using almost sure hitting
and the bounded mass of each measure.

The terminal D is bounded in terms of M. The stopping time
is at most $C_1\log X$ except with probability tending to
zero by the negative drift bound. The accumulated translation
is then $o(\log X)$ in probability by the maximal inequality
for the fair signed sum. This proves (7) on letting M tend
to infinity after X.

The fraction of $1\le y\le 2^s$ that are odd and successful
tends to $d_1/2$ by separating the even successful starts,
which correspond exactly to the successful starts up to
$2^{s-1}$. In (6), for any fixed small $\eta>0$ and
$\eta l\le s\le (1-\eta)l$ the count divided by $2^s$ is
$d_1/2+o(1)$ uniformly by (7). For
$(1+\eta)l\le s\le C l$ it is $o(1)$. The earlier cut
and the middle transition cost $O(\eta l+1)$, and §3
controls the rest. This proves the second formula of (1)
by letting $\eta\downarrow0$. The third follows by subtraction.

[F]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
[I]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DIAGONAL.md
[T]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/TAO.md

The finite equivalence in §3 is also proved for every positive
integer start with the clock measured to the first visit, in
[ClockBand.lean](ClockBand.lean), theorem
`CorrectionSampling.ClockBand.exact_test`. Its scale hypothesis
is $10^J<2^n3^J$. This Lean result is independent of the
analytic inputs and does not assert their asymptotics.
