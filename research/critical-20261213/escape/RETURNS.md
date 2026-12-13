# Power-of-four returns without a height ceiling

**Proposed written theorem.** Let $x_0,\ldots,x_{N-1}$ be distinct
positive odd integers with
$$
                2^{a_i}x_{i+1}=3x_i+1,\qquad a_i\in\mathbb Z_{\ge1}.
$$
Put $\gamma=\log_2 3$, $\eta=.0021$ and $\rho=N^{-\eta}$.
For all sufficiently large $N$ assume just
$$
                           x_0\le N^{2.042}.
$$
For **each** integer $1\le v\le N^\eta$ there are more than
$N^\eta$ different positive lags $d$ for which some start $i$
with $i+d<N$ and some **nonzero** integer $k$ satisfy
$$
 \begin{gathered}
   v\mid d,\qquad v\mid\operatorname{nint}(d\gamma),\qquad
   |\log_2(x_{i+d}/x_i)-2k|\le\rho,\\
   \big\|\log_2(x_{i+jd/v}/x_i)\big\|\le 2\rho
                       \qquad (0\le j\le v).
 \end{gathered}                                                     \tag{1}
$$
Here $\operatorname{nint}$ means nearest integer and $\|\cdot\|$
means distance to an integer. The witnesses may share dates.
Both signs of $k$ are allowed. There is **no restriction** on
the heights after the initial state or on the valuations.

* Every sufficiently large primitive positive cycle of $p$ odd
  states satisfies (1) with $N=p$, starting at a minimum. Indeed
  [CLOCK](../cycle/CLOCK.md) gives $\min x_i\le p^{2+o(1)}$.
  This is the only use of the new irrationality exponent.
* Every escape satisfies (1) starting at every sufficiently late
  state $x$ with $N=\lceil x^{1/2.042}\rceil$. In particular if
  $x_j\le Cj^\alpha$ on any unbounded set of dates,
  $0<\alpha\le2$, (1) occurs within $O(j^{.49\alpha})$
  steps after each such late date.
* If $x_0\le U$ and there are $\lfloor U^{.49}\rfloor$
  departures, this implies (1) with $U^{.001}$ in place of
  $N^\eta$ and $U^{-.001}$ in place of $\rho$, since
  $.49\cdot2.042>1$ and $.49\eta>.001$.
  Inside a strip of fixed ratio less than 16 this forces $|k|=1$.

The conclusion leaves open paths with many such returns. The
proof uses the short difference alphabet of
[PR 237](https://github.com/GettysburgResearch/collatz/pull/237)
with arbitrary tag sizes. The first part of the proof uses
angular packing. When packing alone is insufficient, equalities
of integer gaps can be propagated backwards and counted forwards.

## 1. Selecting an interval and controlling its maximum

Use binary logs. Put $e_i=\log(1+1/(3x_i))<1/x_i$.
For $A_i=\sum_{0\le t<i}a_t$, $Z_i=2^{A_i}x_i$, we have
$$
        \log(Z_j/Z_i)=(j-i)\gamma+\sum_{t=i}^{j-1}e_t
                           \qquad(j\ge i).                         \tag{2}
$$
We will use that $\sum_{i:x_i\ge H}e_i\ll H^{-.01}$ uniformly
on simple segments. Indeed at most $O(U^{.99})$ states lie
below $U$. Run the shortcut map halving evens and taking odds
to $(3x+1)/2$ for $n=\lfloor\log U\rfloor$ steps. Omit the
last $n$ odd dates to ensure enough future steps. The shortcut
path up to its final odd state is simple because repeating an
even state would repeat its next odd state. Thus the $n$-step
images are distinct. Words with at most $.59n$ odd steps end
below $3^{.59n}(U2^{-n}+1)$ by expanding the affine recurrence.
The others occupy at most $2\sum_{r>.59n}\binom nr$ starts
below $U$, since each parity word determines one residue modulo
$2^n$ by induction. Both exponents $.59\gamma$ and the binary
entropy of $.59$ are below $.99$. Summing dyadic intervals gives
the asserted correction bound.

Fix $v$ and suppose the set $F$ of successful lags from (1)
has size at most $N^\eta$. Choose an interval, renumbered as
$[0,L]$ with $A,Z$ also restarted, in one of two ways.

* If all dates in the first half have $x_i\ge N^{.25}$, take
  that half. Then $L\gg N$ and $x_0\le N^{2.042}$.
* Otherwise start just after a date below $N^{.25}$, taking a
  longest run of dates above or equal to this cutoff that starts
  in this way. Since there are at most $N^{.25}$ dates below the
  cutoff and one lies in the first half, $L\gg N^{.75}$.
  Here $x_0\le 2N^{.25}$.

Thus throughout the selected interval $x_i\ge N^{.25}$ and
its total correction is $O(N^{-.0025})\le.01\rho$ eventually.

For dates $i<j$ write $d=j-i$ and consider the conditions
$$
       d\in v\mathbb Z,\qquad
       \operatorname{dist}(d\gamma,v\mathbb Z)\le .1\rho.          \tag{3}
$$
On any translate inside the selected interval all intermediate
comparisons in (1) hold under (3), by (2), since $h d\gamma/v$
is within $.1\rho$ of an integer for $0\le h\le v$. Thus if
$d\notin F$, the endpoint comparison to a nonzero even integer
never holds on such a translate.

Under the supposition on $F$, we have in the selected interval
$$
                     \log\max x_i<N^{.015}.                       \tag{4}
$$
Indeed mark the first date reaching each level $\log x_0+3j$,
$j\ge1$, up to the maximum. Successive marked logs differ by
at least two since an odd step rises by a factor at most two.
Group marks by $i\bmod v$, by $i\gamma\bmod v$ in intervals
of length $.1\rho$, and by $\log x_i\bmod 2$ in intervals of
length $1/2$. Pairs within a group satisfy (3) and their log
differences are within $.11\rho$ of integers by (2). These
integers are even by the last grouping, and nonzero. Thus positive
differences from the first date in a group are distinct members
of $F$. There are at most
$O(\rho^{-1}v^2(1+|F|))=O(N^{4\eta})$ marks, proving (4).

## 2. Integer gaps in an aligned family

Consider a family $I$ of dates in the selected interval, all
pairwise satisfying (3) with differences outside $F$. At
a common translate $t$ inside that interval, the physical
values $x_{i+t}$ have logs within $.11\rho$ of each other modulo
one. Normalize by powers of two to be close to the largest.
Precisely, for $M_t=\max_{i\in I}x_{i+t}$ set
$$
  g_{i,t}=\operatorname{nint}(\log(M_t/x_{i+t})),\qquad
  c_{i,t}=2^{g_{i,t}},\qquad Y_{i,t}=c_{i,t}x_{i+t}.
$$
The tags at one date are either only 1 or $1,2^b$ for a
positive odd $b$. Indeed all normalized logs are within
$.11\rho$ of $\log M_t$. Different exponents of equal parity
would give (1). Consecutive such normalizations satisfy
$$
  2^{u_t}Y_{i,t+1}=3Y_{i,t}+c_{i,t},\qquad
             u_t=a_{i+t}+g_{i,t}-g_{i,t+1}\ge1.                  \tag{5}
$$
Here the integer $u_t$ is common to all $i$ since
$u_t=\gamma+e_{i+t}+\log Y_{i,t}-\log Y_{i,t+1}$ and
the variation across $i$ is below one by the small total correction.
A trajectory reaching tag 1 proves $u_t\ge1$. At a fixed date all
labels are distinct since their odd parts are distinct.

Write $D_{ij,t}=Y_{i,t}-Y_{j,t}$. At each date the possible
symbols $c_{i,t}-c_{j,t}$ are zero and at most two opposite
integers distinct from zero and each other modulo three.
This follows because $2^b\equiv-1\pmod3$ for odd $b$. Therefore
$$
      2^{u_t}D_{ij,t+1}=3D_{ij,t}+c_{i,t}-c_{j,t}                 \tag{6}
$$
recovers the previous gap uniquely from the next one. Equal
gaps at one date remain equal throughout the available past.

We also need a forward count. If $x_i\le H$ for all $i\in I$,
$H\ge2$, and each date has at least $K=\lfloor\log H\rfloor$
following steps in the selected interval, there are $O(H^{.94})$
different gaps at zero. Stop (6) after the first
$n$ steps for which $\sum_{t<n}u_t\ge K$. The $n$ symbols
determine $D_{ij,0}$ modulo $2^K$ by coprimality with three.
There are $O(1)$ lifts since $|D_{ij,0}|\le2H$.

Cut the $n$ symbols after every $u_t\ge2$. Inside one piece
of length $k$ every internal edge has $u_t=1$, so tag
exponents on each trajectory are nondecreasing by (5). Thus
the indicator of a tag above 1 can switch only from zero to one.
The signed symbol between two trajectories is supported on
one interval with a constant sign. At each date the magnitude
when nonzero is fixed. There are at most
$$
                   1+k(k+1)\le 2^{.94(k+1)}
$$
strings on the piece. Check $k=1,2,3$ and use successive ratios
at most $21/13$ thereafter. The sum of $k+1$ over pieces is at
most $K+1$ since the first $n-1$ windings sum to less than $K$.
This proves the gap bound.

## 3. Many paths require many gaps

Suppose an aligned family $I$ as above has
$$
 |I|\ge N^{.988},\qquad a=\min I,\qquad B=\max I-a\le a/4.
$$
Then there are more than $N^{1.965}$ different gaps at zero.

Suppose otherwise. For $i\in I$ write
$$
      r_i=i-a,\qquad m_i=A_i-g_{i,0}-A_a+g_{a,0}.
$$
Then $|m_i-r_i\gamma|<.24\rho$ by (2) and the closeness of
$Y_{i,0}$ and $Y_{a,0}$ in log. By (5),
$$
             Y_{i,t}/Y_{a,t}
                   =2^{-m_i} Z_{i+t}/Z_{a+t}\qquad(-a\le t\le0).
$$
For $i\in I$ put $z_i(X)=2^{-m_i}X^{r_i}$. Whenever two distinct
ordered pairs of different indices give the same terminal gap,
form the nonzero polynomial
$$
                    z_i-z_j-z_k+z_l .                            \tag{7}
$$
Each has degree at most $B$. There exist such pairs since
$|I|^2\ge N^{1.976}$ and there are at most $N^{1.965}$ gaps.
By backward propagation and the definition of the labels every
polynomial in (7) annihilates $Z$ at dates $0,\ldots,a$ under the forward shift $S$.

We show all nonzero common roots are simple as roots of the gcd
and satisfy **one** equation $X^h=2^m$, $1\le h\le B$, $m$ integral.
Use the following two inputs.

* For $\lambda\in\mathbb C^*$ and $c\ne0$ there are at most
  an absolute constant $C_0$ distinct pairs $z,z'$ in
  $\langle 2,\lambda\rangle$ with $z-z'=c$. Apply
  [Evertse–Schlickewei–Schmidt, Theorem 1.1](https://arxiv.org/abs/math/0409604)
  with rank at most four and coefficients $1/c,-1/c$.
* For any reduced $u/d$ with $d\ge1$,
  $|\gamma-u/d|\gg d^{-53}$. This follows from
  [PR 241](https://github.com/GettysburgResearch/collatz/pull/241),
  research/pointwise-20261213/sorted/LOG.md, by the mean value
  theorem when $|u-d\gamma|\le1$, using trivial separation outside
  that range. No sharp irrationality exponent is involved.

Let $\lambda$ be any nonzero common root, $\alpha=\log|\lambda|$,
and $w_i=\log|z_i(\lambda)|=\alpha r_i-m_i$. A repetition
of $w_i$ forces $\alpha=u/d$ rational in lowest terms.
Each level of $w$ then has size at most
$$
  1+\min(B/d,\ O(N^{-\eta}d^{52}))=O(N^{.982}).                   \tag{8}
$$
Indeed its indices agree modulo $d$ and have diameter
$O(N^{-\eta}/|\alpha-\gamma|)$ by the bound on $m_i$. For the final bound
split at $d=N^{1/53}$.
Thus almost all ordered pairs have different $w$ values.
For two common roots the same holds simultaneously.

Choose $\ge N^{.01}$ such pairs with the same terminal gap,
possible from the bound on the gap count. At each common root in question
the difference of the two evaluations is fixed and nonzero.
The unit equation bound leaves a subfamily of size at least
$N^{.01}/C_0^2$ with both evaluations fixed for each of the
one or two roots. The first indices are all distinct since the
gap is fixed and labels distinct. Their common $w$ forces
$\alpha$ rational, and two roots with different slopes $\alpha$
are impossible by subtracting the two equations for $w$.
Thus all nonzero common roots share the same $\alpha=u/d$.

Assume there is a nonzero common root. Each has the form
$\lambda=2^\alpha\zeta$ for a root of unity $\zeta$, since two
of its evaluations coincide at distinct indices. Now choose
$\ge N^{.01}$ ordered pairs with a common terminal gap and
$$
                 w_i-w_j\notin\mathbb Z\cap[-\log B,\log B].
$$
Indeed for each $i$ only $O(N^{.982}\log N)=o(|I|)$ choices of
$j$ fail this condition, by (8). The evaluation differences are
nonzero at every root. Also the ratio $z_i(\lambda)/z_j(\lambda)$
cannot be a quotient of two nonzero integers of absolute value
at most $B$. Its magnitude $2^{w_i-w_j}$ is either irrational
if the rational exponent is nonintegral, or outside $[1/B,B]$.

At any one nonzero common root two such pairs have the same two
evaluations by the unit equation bound. If this root were multiple
in the gcd, differentiating (7) and multiplying by $\lambda$ would
give $(i-k)z_i(\lambda)=(j-l)z_j(\lambda)$ for these two pairs.
Both index differences are nonzero and bounded in magnitude by $B$,
a contradiction.

Keep a subfamily of size at least $N^{.01}/C_0$ with both
evaluations fixed at one root. The two magnitudes are therefore
fixed for **every** nonzero common root. At each such root the
difference is fixed and nonzero, so there are at most two possible
first evaluations by intersection of two circles. Thus the first
indices occupy at most two classes modulo the order of each
$\zeta$. These orders are all at most $B$ since there are more
than two distinct first indices.

Let $Q$ be their least common multiple. Modulo every divisor $Q'$
of $Q$ the first indices occupy at most $2^{\omega(Q')}$ classes
by the Chinese remainder theorem, where $\omega$ counts distinct
prime factors. If $Q>B$ take a product $Q'$ of its maximal prime
powers with $B<Q'\le B^2$, stopping as soon as the product exceeds
$B$. Each prime power is at most $B$. But $2^{\omega(Q')}=N^{o(1)}$
by $\omega(Q')!\le Q'$, impossible. Hence $Q\le B$, and two first
indices agree modulo $Q$ by the same estimate. Their positive
difference $h\le B$ has $\alpha h=m\in\mathbb Z$ by their equal
$w$ values, and every nonzero common root satisfies
$\lambda^h=2^m$, as claimed.

### From the common roots to a repetition

The monic gcd $G$ over the rationals of (7) can be written as
a linear combination with polynomial multipliers of degrees at
most $2B$. Indeed start with any Bézout representation and
reduce every multiplier except the first modulo the first
polynomial, absorbing the multiples into its multiplier.
The degree bound on that multiplier follows by subtraction.
Since $a\ge4B$, $G(S)Z=0$ at dates $0,\ldots,B$.

Write $G=X^e G_0$ with $G_0(0)\ne0$. If $G_0=1$ then $Z_e=0$,
impossible. Otherwise $G_0$ divides $X^h-2^m$ by the preceding argument. Applying
the quotient of degree at most $B$ gives $Z_{e+h}=2^m Z_e$.
Oddness gives $x_{e+h}=x_e$, contradicting simplicity.

## 4. The first approach to the reference trajectory

Put $T=\lceil N^{.02}\rceil$. There is an aligned family $I$
containing date zero and at least $N^{.991}$ dates in the first
case of §1, $N^{.74}$ in the second, all in $[0,L-2T]$. Indeed
group the integers $0\le n\le(L-2T)/v$ by $n\gamma\bmod1$
in intervals of length $.05\rho/v$. Subtract the earliest
member in a largest cell from every member and multiply by $v$.
All pair differences satisfy (3). Remove positive dates in $F$,
then greedily keep an independent set avoiding all differences in
$F$, including zero first. The initial size $\gg L\rho/v^2$
and degree bound $2|F|$ give the claim.

For each $i\in I$ let $t$ be the first date in $[0,T]$ with
$x_{i+t}\le 2x_t$, if any. Before this date all trajectories
still above the threshold have **the same tag at each step**.
Indeed the reference trajectory is present and has a different
tag, so the other tag is forced. Group the first arrivals at
date $t$ by final tag, giving at most two groups. Within each
such group all exponents $a_{i+r}$ agree for $0\le r<t$ by
(5), since the tags agree through date $t$. Therefore the
terminal differences of physical values are divisible by $3^t$.
Their values lie below
$$
               2x_t\le 2(x_0+1)(3/2)^t
$$
by iterating $x_{t+1}+1\le(3/2)(x_t+1)$. Thus in each group
there are at most $O(1+x_0 2^{-t})$ different physical gaps.

In the second case of §1 even the size of each group is at most
that bound by fixing one member. Summing gives $O(T+N^{.25})$
arrivals.

In the first case, dates $t>3\log N$ likewise give $O(T)$
arrivals in total. For $t\le3\log N$, within each group let
$J$ be the set of arrival dates $i+t$. These dates are aligned.
Their tags in the original family are identical, so their physical
logs differ by at most $.22\rho$. Recomputing the normalization
on any subset of $J$ therefore gives only tag 1 initially.

* If $t\le.08\log N$, the arrival heights are at most
  $2(N^{2.042}+1)(3/2)^t\le N^{2.09}$. They have at least
  $T$ following steps in the selected interval, so the forward
  estimate of §2 bounds the number of initial physical gaps
  by $O(N^{.94\cdot2.09})$.
* If $t>.08\log N$, the divisibility estimate just obtained
  bounds the number by $O(1+N^{2.042-.08})$.

Both counts are below $N^{1.965}$. Partition $J$ into $O(\log N)$
subsets, separating zero and using intervals $[a,5a/4]$ starting
at the least remaining positive date $a$ each time. Each subset
has size below $N^{.988}$ by §3. Thus the first case gives
$O(T+N^{.988}(\log N)^2)$ arrivals.

In either case two trajectories remain above the threshold
through $T$. All their tags agree, hence their final physical
difference is divisible by $3^T$. This is impossible by (4)
and distinctness. The contradiction proves (1).

## 5. Scope

The packing argument alone explains why (1) allows very rapid
growth. For example, in a family with all states at least
$N^{.25}$ and $\log(\max_i x_i/x_0)\ge N^{.02}$, the whole
segment has correction at most $.01\rho$ for large N. The level
count of §1 gives (1) immediately. Thus the result also constrains
very wide cycles, but in that regime the conclusion can be
compatible with widely separated heights.
