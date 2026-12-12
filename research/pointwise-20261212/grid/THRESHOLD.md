# An exact threshold for full dyadic output sets

**Proposed written theorem, source-qualified.** For integers $v\ge0$
allow either map $F_0(z)=z/2$, $F_1(z)=(3z+1)/2$ without testing
parity. Let $\mathcal U_k(A)$ be all results of exactly k steps
starting anywhere in the integer set A, retaining only rationals of
exact denominator $2^k$. Work on a fixed interval $I=[a,b]$ with
$0<a<b<\infty$. Write $N_k(A)=|I\cap\mathcal U_k(A)|$, omitting
the subscript I. Endpoints may be included or excluded.

All logarithms are binary. With $h$ binary entropy and
$\gamma=\log_2 3$ put
$$
 h(\theta)=\gamma\theta,\qquad \tfrac12<\theta<1/\gamma,
 \qquad D_*=1-\gamma\theta,\qquad
 s_*=\log_3(\theta/(1-\theta)).
$$
Here $\theta=0.60908976\ldots$ and $D_*$ is about $0.0346$.
Let $R$ be the real limiting intercept for independent fair bits
read from the outside, and put $c_I=\Pr(R\in I)/\sqrt\pi$.

## 1. Coverage and a critical estimate

For $A=[0,2^{Dk}]\cap\mathbb Z$ with D fixed:

* If $0\le D<D_*$, then
  $$
       N_k(A)=\left(\frac{c_I}{\sqrt{1-D/D_*}}+o(1)\right)
                                      2^k/\sqrt k .                  \tag{1}
  $$
* At $D=D_*$,
  $$
            N_k(A)\gg_I 2^k/\sqrt k\quad(c_I>0),\qquad
            N_k(A)=o(2^k),\qquad
            \sqrt k\,2^{-k}N_k(A)\to\infty\quad(c_I>0).
  $$
  More precisely $N_k(A)\ll_I 2^k/\sqrt{\log k}$ even for
  $A=[0,2^{D_* k} k^v]\cap\mathbb Z$ at any fixed
  $v<3/(2(1+s_*))$.
* If $D>D_*$, every $c/2^k\in I$ with c prime to six is obtained
  for all sufficiently large k. When $D<1$ these are **exactly**
  the points obtained, giving $(b-a)2^k/3+O(1)$.
  For $D>1$ all odd c in range are obtained by zeros alone.
  At $D=1$ the additional points with $3\mid c$ are exactly those
  with $c\le 2^k$.

The critical upper estimate applies more generally to sparse families.
For $\tfrac12<p\le\theta$, define
$$
 D_p=1-\gamma p,\qquad I_p=1-h(p),\qquad s=\log_3(p/(1-p)),\qquad
 \kappa_p=\begin{cases}1/2 & p<\theta,\\3/2 & p=\theta.\end{cases}
$$
Take any integer sets $A=A_k$ with
$$
       |A|\ll 2^{I_p k} k^m,\qquad
       0\le v_0\le V=2^{D_p k} k^v\quad(v_0\in A)
$$
for fixed real m and v. Then
$$
        \boxed{\quad m+s v<\kappa_p\quad\Longrightarrow\quad
                      N_k(A)\ll 2^k/\sqrt{\log k}.\quad}             \tag{2}
$$
For clarity, at $p=\theta$ the restriction on m separately has
no effect when $m\ge v$ and the bound can be applied with $m=v$.
The additional power of k saved here uses the ternary congruence
at **all outer prefixes** of a word representing a typical output.

Below the threshold the inputs for (1) are
[DYADIC_CORES §§1–3](DYADIC_CORES.md) and
[PR 231, MULTIPLICITY (1), exact-clock assertion](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/MULTIPLICITY.md).
They are used as written results with their dependencies. Above it
only the latter is needed. For (2) only the upper bound from
DYADIC_CORES for the union over outer depths is needed.
The use of an exponential-sized intermediate grid to get the
constant in (1) was suggested by the sparse-family argument in
this packet.

## 2. All unit numerators above the threshold

We prove slightly more. For every fixed $D>D_*$ and $g=o(k)$,
$g\ge0$, all $c/2^k\in[2^{-g},2^g]$ with c prime to six can
be obtained **with starting integer itself prime to three** in
$[0,2^{Dk}]$. A word having any ones always gives a numerator
prime to three, by the contribution of its last one. All zeros
yield just the original numerator.

Choose fixed large integers r and d with $d/r>1/\theta$ and
$1-\gamma r/d<D$. Choose d as $\lfloor br\rfloor$ for fixed $b>1/\theta$
sufficiently close to $1/\theta$. By MULTIPLICITY, at every
ternary unit z a legal inverse block of r gaps with total cost
d exists, keeping the final input a unit. In ordinary chronological
bit notation the assertion is
$$
              z=(3^r z'+C_w)/2^d,\qquad z'\in\mathbb Z_3^\times,
              \qquad |w|=d,\quad Q_w=r.
$$
Here $C_w$ is the integer word offset, so that
$F_w(x)=(3^r x+C_w)/2^d$. Choose a fixed positive integer H so
large that $C_w+H3^r\le H2^d$ for all these words, possible
since $2^d>3^r$.

For $z=c/2^{l+d}\ge H$ the inverse input therefore has the form
$a'/2^l\ge H$ with $a'$ a positive integer prime to three.
Indeed the denominator $3^r$ in $(c-2^l C_w)/3^r$ clears by
ternary integrality, and its size follows from the inequality
on $C_w$. First undo $g'=\lceil g+\log H\rceil$ outer zeros.
This gives $2^{g'} c/2^k\ge H$ with the same unit numerator.
Use as many d-blocks as possible, then undo the remaining fewer
than d zeros. Padding by these inner zeros simply makes the
input an integer. The positive input is at most
$$
       c\,3^{-r\lfloor(k-g')/d\rfloor}
                   \le 2^{(1-\gamma r/d)k+O(g+1)}<2^{Dk}.
$$
This proves the asserted coverage.
[SeedThreshold.lean](SeedThreshold.lean) checks the step from
the block congruences modulo $3^{r+1}$, their iteration, the
two paddings and the initial numerator bound.

## 3. The constant below the threshold

The case $D=0$ follows directly from DYADIC_CORES. Suppose
$0<D<D_*$ and fix a small $\epsilon>0$. First use
$t=\lceil(D/D_*+\epsilon)k\rceil<k$. Call $[0,H)$ the low
interval with H a sufficiently large fixed integer, unrelated
to the H in §2. The number of outputs from words avoiding it
through t steps is bounded by
$$
 C 2^k\, 2^{(1+s_*)Dk}
              \left(\frac{1+(3+1/H)^{s_*}}{2^{1+s_*}}\right)^t .
$$
This is the moment estimate in DYADIC_CORES §3. The logarithm of
the factor in parentheses tends to $-(1+s_*)D_*$ as $H\to\infty$,
by $h(\theta)=\gamma\theta$. Thus the cost is exponentially
smaller than $2^k$. The other outputs come from a visit leaving
between $k-t$ and k bits. By DYADIC_CORES (3), (6), the count in I
is at most $(c_I+o(1))2^k/\sqrt{k-t}$.

For the lower bound take instead
$t=\lfloor(D/D_*-\epsilon)k\rfloor$ and $j=\lceil 3\log k\rceil$.
Consider the grid $K_{k,k-t+j}(1)$ of DYADIC_CORES. It starts
with all dyadics in $[0,1)$ of exact denominator $2^{t-j}$,
then takes $k-t+j$ steps. After the first j of these steps the
intermediate value lies in $[2^{-j},2^j]$ with exact denominator
$2^t$ and unit numerator, unless those j bits are all zero.
Indeed the last one produces at least $1/2$ and the maximum
is bounded by iterating $(3z+1)/2$ from one. Each nonintegral
step increases the denominator exponent by one. The discarded
cases cost at most $2^{k-j}$ outputs by counting representations.
By §2 every retained intermediate value is obtainable from A
in t steps, since $Dk/t$ is separated from $D_*$ on the larger side.
Consequently the lower bound is
$(c_I+o(1))2^k/\sqrt{k-t+j}-2^{k-j}$. Letting $\epsilon$ decrease
proves (1). Its diverging constant and monotonicity also give the
critical lower assertion, including after a fixed polynomial
change in the number of seeds.

## 4. A barrier on all representations of a typical dyadic

For an output $c/2^k$ in I, consider any representation and read
the word **from the outer end**. Write $q_l$ for the grade of the
first l such bits. For any fixed $B>0$, outside a set of
$O_{I,B}(2^k k^{-B})$ integers c, all representations satisfy
$$
                       q_l\le\theta l+C_B\log k
                                \quad(0\le l\le k).                \tag{3}
$$
Indeed a fixed outer word u of length l and grade q requires
$c\equiv 2^{k-l}C_u\bmod 3^q$, by the word formula, also checked
in the Lean lemma SeedThreshold.residue. Its cost after dividing
by $2^k$ is $O_I(3^{-q}+2^{-k})$. For $q>\theta l+C_B\log k$,
$$
   \binom lq 3^{-q}
      \le 2^{-(\gamma-h'(\theta))(q-\theta l)}
$$
by the tangent to h. The other summand after multiplication by
the binomial coefficient is at most $2^{-(1-h(\theta))k}$,
using $l\le k$ and $h(q/l)\le h(\theta)$. Summing over l and q
proves (3). This bounds even the most favorable of all the
representing words for the same output.

Here is the elementary ballot estimate we need. In t independent
Bernoulli-p variables let $Q_i$ be the first i sum and let
$W_i=Q_i-p i$. With $t\asymp k$ and fixed $C>0$,
$$
 \Pr\left(\max_{i\le t} W_i\le C\log k,\
                    |W_t|\le C\log k\right)\le k^{-3/2+o(1)}.      \tag{4}
$$
On the first third use the one-sided probability
$O_C(k^{-1/2}(\log k)^2)$. For a proof, stop on leaving
$[-\sqrt k/\log k,C\log k]$. The probability of staying inside
through the third is $\exp(-\Omega((\log k)^2))$ by independent
blocks of length $\lceil k/(\log k)^2\rceil$: a displacement
exceeding the interval length has probability bounded below by
the central limit theorem. The exit is integrable by the same
argument. Stopping the martingale with overshoots at most one
bounds the lower exit probability by $(1+C\log k)\log k/\sqrt k$.
On the last third use the same estimate on **negated** centered
increments in reverse order with bound $2C\log k$.
Independently, the middle third must supply an endpoint in an
interval of length $O(\log k)$ once the others are specified.
The maximal binomial atom is $O(k^{-1/2})$, proving (4).

## 5. The critical power in the number of seeds

We prove (2). In this section $Q_i$ counts the chronological
bits and $A_i=3^{Q_i}2^{-i}$ is the slope through i steps. Put
$$
            \chi(u)=\frac{1+3^u}{2^{1+u}} .
$$
Under the law with independent Bernoulli-p bits, denoted by
$\Pr_p$, the fair probability of an event at date j is obtained
by the likelihood ratio $\chi(s)^j A_j^{-s}$. Direct substitution
gives
$$
       \log\chi(s)=-I_p-sD_p,\qquad
       (\log\chi)'(s)=-D_p<0 .
$$
Hence there are $s<s'<1$ and a sufficiently large fixed integer
H such that
$$
      \lambda=\frac{1+(3+1/H)^{s'}}{2^{1+s'}} <\chi(s).
$$
For a fair word started at z the probability of staying at
least H from date zero through date l is at most
$(z/H)^{s'}\lambda^l$. This follows by conditioning one bit
at a time while above H and bounding the last moment from below
by $H^{s'}$ on survival.

Put $n=\lfloor\epsilon\log k\rfloor$, $t=k-n$, with
$\epsilon>0$ small. All outputs from any visit below H through t,
including date zero, cost $O_H(2^k/\sqrt n)$ by
DYADIC_CORES (3), (6). Discard the exceptional outputs in (3)
when $p=\theta$. For each remaining seed $v_0\le V$ we show that
under fair bits the probability of staying at or above H through t
and meeting (3) when required is at most
$$
                   V^s \chi(s)^t k^{-\kappa_p+o(1)}.               \tag{5}
$$
Then multiplying by $|A|2^k$ gives
$O(2^k k^{m+sv-\kappa_p-\epsilon\log\chi(s)+o(1)})$.
Choosing $\epsilon$ sufficiently small gives a power saving,
which together with the prior visits proves (2).

**First crossing of the bare slope.** Take $\tau$ to be the
first date j with $VA_j\le1$. At such a crossing
$1/2<VA_j\le1$. This uses the full V for every seed.
For a large fixed C, the case $\tau>t$, $VA_t>k^C$ costs at
most $V^s\chi(s)^t k^{-Cs}$ by the likelihood ratio. In the
remaining case $\tau>t$, $1< VA_t\le k^C$ one needs
$|Q_t-pt|\ll\log k$, since
$$
    \log(VA_j)=D_p(k-j)+v\log k+\gamma(Q_j-pj).                    \tag{6}
$$
Under the tilted law this costs $k^{-1/2+o(1)}$. At $p=\theta$,
(3) on the entire k bits imposes the barrier of (4) on the
reversal of the first t bits, increasing its bound by at most n
since the other n bits can be dropped. Thus the tilted cost
there is $k^{-3/2+o(1)}$. Reverting to fair probability on these
t bits proves the required bound for $\tau>t$. We only used
conditions on the first t bits necessary for the whole word.

**Controlling the intercept at the crossing.** Let $Z_j$ be
the actual value from $v_0$. We claim for every fixed $q>0$
$$
              \sup_{j\le t}\mathbb E_p[1_{\tau=j} Z_j^q]\ll_q1 .   \tag{7}
$$
Indeed on $\tau=j$ we have
$$
      Z_j=A_j v_0+\tfrac13\sum_{1\le i\le j}
                                b_i\, A_j/A_i,\qquad A_j/A_i\le1 ,
$$
where $b_i$ is chronological bit i. The first term is at most one.
For each $l=j-i$ the probability that $A_j/A_i>2^{-D_p l/2}$
is exponentially small in l by the binomial large deviation bound.
These ratios depend only on the last l bits. After restricting
to the crossing their $L^q$ norms are therefore geometrically
summable for each $q\ge1$, by the cap of one. Minkowski proves
(7), with smaller powers following immediately. This crossing
argument avoids any change of the exponential rate $\chi(s)$
to accommodate the affine intercept.

**The remaining time.** Given a crossing at $j\le t$, use the
fair survival bound from $Z_j$ for the next $t-j$ bits. On the
initial j bits the likelihood ratio is at most
$2^s V^s\chi(s)^j$. Thus, with $B_j$ any necessary condition on
that prefix including the crossing, the bound at j is
$$
       O\left(V^s\chi(s)^t (\lambda/\chi(s))^{t-j}
                      \mathbb E_p[1_{B_j}Z_j^{s'}]\right).          \tag{8}
$$
Dates with $t-j>C'\log k$ are negligible by (7) and the
geometric factor, taking $C'$ sufficiently large. At any other
date the crossing requires $|Q_j-pj|\ll\log k$ by (6). For
$p=\theta$ the entire word barrier imposes (4) on the reversal
of this prefix, increasing the allowance by at most $k-j$.
Consequently choose $B_j$ with
$\Pr_p(B_j)\le k^{-\kappa_p+o(1)}$, using just the binomial
bound for $p<\theta$. By Hölder and (7) the expectation in (8)
obeys the same exponent bound. First use any fixed large q
with exponent factor $1-s'/q$, then take q arbitrarily large.
Summing (8) gives (5).

## Scope

The gain at $p=\theta$ comes from excluding atypical ternary
residues before summing over seeds. The estimate does not decide
the behavior right at $m+sv=\kappa_p$. For the all-seed range
the gap between a logarithmic and a linear allowance in $\log V$
above $D_*k$ is also unresolved here. These are results about
the union over a seed set. A particular positive orbit which crosses
arbitrarily high levels can supply exceptional seeds well above the
threshold. No upper bound for that union is claimed.
