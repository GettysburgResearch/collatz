# Why signed averaging sees a signal even if every positive start succeeds

**Explore · PROPOSED, SOURCE-QUALIFIED.** In a possible Fourier
approach to escape, summing over a full lattice seems to preserve
the sign because the test uses positive real displacements. In
fact the rate coming from **negative** integers is explicit. It
even has a transition as the smoothing is reduced. All growth
rates below are binary. The only non-elementary inputs are the
inverse counting statements specified in §4.

Use $T(x)=(3^b x+b)/2$ on **all integers**, $b=x\bmod2$,
$A_k=3^{Q_k}/2^k$ with $Q_k$ the odd count in $k$ departures,
$\gamma=\log_2 3$ and $\beta=\gamma-1$. Define the positive random
variable
$$
 W=\sum_{j\ge0} \frac{b_j 2^j}{3^{b_0+\cdots+b_j}},
              \qquad \Pr(b_j=1)=3/4
$$
with independent bits. The series converges by the strong law and
$W\ge1$ by using the earliest possible position of each one.
See also [Bridge][bridge] for the inverse real law.

## 1. The sign test

With $W'$ an independent copy, put $W'_\lambda=1+\lambda(W'-1)$,
$0\le\lambda\le1$. For a set $S$ of integer launches define
$$
 L_k(S,\lambda)
     =\sum_{x\in S} A_k(x)
        \Pr\left(1<\frac{T^k x+W'_\lambda}{A_k(x)}\le16\right).
$$
The constants 1 and 16 allow a short elementary tail proof. There
is no cutoff on the integer launches.

To see the origin of the expression, prescribe the first $k$
bits of $W$. They are the departure bits of one class modulo
$2^k$, by the usual parity bijection. Its probability is $2^{-k}A_k$.
For **every** integer lift $x$ in it,
$$
       x+W=\frac{T^k x+W'}{A_k}
$$
under this conditioning. Thus at $\lambda=1$ the full signed sum
is $2^k$ times the expected number of lifts in the window for
$x+W$. The corresponding dyadic address is the negative of the
series for $W$ evaluated in $\mathbb Z_2$. Decreasing $\lambda$
changes only the real tail after depth $k$.

**Claim.** For $d\ge0$ define $a=\min(3/4,(\beta+d)/\gamma)$,
and let $H$ be binary entropy. Then
$$
 \boxed{\quad
 \lim_{k\to\infty} k^{-1}\log_2 L_k(\mathbb Z_{<0},2^{-dk})
       =R(a)-d,\qquad
 R(v)=\begin{cases}
   \beta v&0\le v\le2/3,\\
   H(v)-\gamma(1-v)&2/3\le v\le1 .
 \end{cases} \quad}                                                \tag{1}
$$
The same limit holds for the part with $T^kx=-1$. The remainder
is exponentially smaller. In particular the rate at $d=0$ is
$\beta^2/\gamma>0.215$ and the change of sign occurs at
$d=\beta^2=0.34218\ldots$. The result at equality is only an
exponential rate of zero.

The positive-integer part of this **particular** test cannot
produce that growth. Indeed $x+W$ or its modified version is at
least $x+1$, and the finitely many $1\le x\le15$ succeed by
direct iteration. On replacing 16 by any larger fixed $B$ the
negative rate (1) persists. If there is a positive escape then
for some such $B$ the positive sum tends to infinity. Its rate
is unknown. See §5 for the limitation that survives freezing
the tail entirely.

## 2. Tail costs

For $t\ge1$,
$$
       (2t)^{-1}\le \Pr(W>t)\le 4/(1+t).
$$
For the lower bound use the first prefix with
$B_j=2^j/3^{b_0+\cdots+b_{j-1}}>t$. Under **fair** bits this is
almost surely finite, and under the indicated bias each such
prefix has probability $1/B_j\ge1/(2t)$ times its fair probability.
The omitted real tail is $B_j W'\ge B_j$. For the upper bound
apply the recursion $W=(2W'+b_0)/3^{b_0}$ first to partial sums
starting at zero. For $g(t)=1/(1+t)$ one has
$$
 g(t)-\tfrac14g(t/2)-\tfrac34 g((3t-1)/2)
        =\frac{t-3}{2(t+1)(t+2)(3t+1)}\ge0\qquad(t\ge3).
$$
Use the trivial bound below 3 and pass to the limit.

For $T^kx=-1$ put $A=A_k(x)$ and $\lambda>0$. The summand is
$$
           A\Pr(1+A/\lambda<W'\le1+16A/\lambda).
$$
This is $O(\min(A,\lambda))$ always, and $\gg\lambda$ when
$A\ge\lambda$. For the latter apply the two bounds at $1+r$
and $1+16r$, $r=A/\lambda\ge1$. Their difference is at least
$c/r$ for some $c>0$ since
$1/(2(1+r))-4/(2+16r)=(8r-6)/(2(1+r)(2+16r))$.

## 3. All the other negative launches

Write $x=-m$, $m\ge1$, and $y=-T^kx>1$.
Here the summand is $O(\lambda A_k/y)$. Until any repeated
departure, $A_k/y\ll1/m$ by the proof of
[Transfer §1](Transfer.md), applied to $m\mapsto(3^bm-b)/2$.
Indeed the octave count is unchanged with a minus sign, and
$-\log_2(1-1/(3m))\ll1/m$. A repeated cycle avoiding the fixed
point 1 of this reflected map has minimum at least 5 by checking
$1,2,3,4$. Each further step can multiply the ratio by at most
$15/14$. Hence for $m\le 2^k$ this part contributes at most
$O(\lambda (k+1)(15/14)^k)$ in total.

For larger $m$, fix a parity class and write $W_k$ for the finite
prefix of the real series. The test is
$$
     1<-m+W_k+1/A_k+\lambda(W'-1)/A_k\le16.
$$
The first three terms together are at most $-2^k$ for $m>2^k$.
In fact the expression at $m-2^k>0$ without the random last term
is nonpositive by preservation of sign, and the prefix and slope
are unchanged. The intervals for $W'$ inside one class are disjoint
as soon as $2^k>15$. Their total probability is
$O(\lambda/(A_k2^k))$ by the tail estimate. After weighting and
summing over classes this gives $O(\lambda)$, even without imposing
$y>1$. The proof works for fixed $B\ge16$ with $2^k>B$.

## 4. Counting at the fixed point

Let $M_{k,e}$ count the negative $x$ with $T^kx=-1$ and
exactly $e$ even departures among the $k$ steps. We claim
$$
 \begin{aligned}
  \limsup k^{-1}\log_2 M_{k,e}&\le R(v)
          &&(e/k\to v\in[0,1]),\\
  \liminf k^{-1}\log_2 M_{k,e}&\ge R(v)
          &&(e/k\to v\in(0,1)).
 \end{aligned}                                                     \tag{2}
$$
The count includes all paths already at $-1$ before the last
date. In particular it does **not** require a first visit at $k$.

For a trit target $z$ let $N_{n,h}(z)$ count legal inverse lists
of $n$ gaps $g\ge1$ with $\sum(g-1)=h$, with inverse update
$z\mapsto(2^g z-1)/3$. Each update must stay integral in the
trits. Our inputs for $n\to\infty$, $h/n\to u$ finite, are

* [Flattening §4, (8)][flat]. The upper exponent per gap,
  uniformly in $z$, is $\beta u$ through $u=2$, and
  $(1+u)H(1/(1+u))-\gamma$ for $u\ge2$.
* [Tilt §5][tilt]. The latter exponent is attained at every
  trit unit for $u\ge2$, even with an additional fixed positive
  upper bound on the real offset. This uses the positive-policy
  and absolute continuity inputs cited there. We need just
  the unrestricted lower bound at $-1$.

Both are proposed results from other branches. No new proof
of those inputs is asserted here. At a negative integral target
the inversions are ordinary negative odd integers. An inverse list
of total length $n+h$ gives one launch with those gap data, and
two different lists with the same $n,h$ cannot give the same
launch by determinism.

For the upper bound of (2) take $n=k-e$. An even launch can first
have $j$ successive even departures before the first odd one,
giving $M_{k,e}=\sum_{0\le j\le e}N_{n,e-j}(-1)$ for $n>0$.
If $e/k\to1$, simply count binary words, at cost $2^{o(k)}$.
Otherwise take a maximizing term and a subsequential limit for
$(e-j)/n$. Both pieces of the upper exponent per gap are
increasing in $u$, so replacing $e-j$ by $e$ in the limiting
exponent gives the asserted upper bound.

For the lower bound put $n=\min(k-e,\lfloor e/2\rfloor)$, take
$N_{n,e}(-1)$ and pad the end of every forward path with
$k-e-n$ stays at $-1$. These stays are odd, and all launches
remain distinct. The lower input applies since $e/n$ has limit
at least two. For $v\le2/3$ this gives $n/k\to v/2$ and cost
$R(v)$ as claimed. Above $2/3$ the time constraint binds, giving
the second branch of $R$. Ignoring this constraint would give an
incorrect answer at small smoothing widths.

Since $A_k=2^{\beta k-\gamma e}$, §2 and the upper bound in (2)
give for the fixed-point part the upper rate
$$
              \max_{0\le v\le1}
           \{ R(v)+\min(-d,\beta-\gamma v)\}.
$$
Here $R$ increases to $v=3/4$ and its slope never exceeds
$\beta<\gamma$. Thus the maximum is at $v=a$ from (1). Take
$e=\lfloor ak\rfloor$ to obtain $A_k\ge\lambda$ and the matching
lower rate by (2) and §2. This proves (1) since
$R(a)\ge\beta^2/\gamma>\log_2(15/14)$, as needed for §3.

## 5. What survives exact removal?

For $\lambda=0$ the negative integers contribute nothing at all.
For positive $x$ the displacement equals
$$
 \frac{T^kx+1}{A_k(x)}
       =x+1+\sum_{\substack{0\le j<k\\T^jx\ {\rm even}}}
                                                     1/A_j(x).
$$
This follows by differencing. The test with upper endpoint $B$
therefore selects nested subsets of $1\le x\le B-1$. A repeated
orbit has $A_k\to0$ so cannot persist. On an escape,
$T^kx/A_k(x)$ has a finite limit $D(x)$ by
[Transfer §1](Transfer.md), and $A_k(x)\to\infty$. The frozen
displacement increases to $D(x)$. For any $B>D(x)$ even the
smoothed test passes with probability tending to one for every
choice $0\le\lambda\le1$, since $W'$ is finite almost surely.
Conversely for any of these smoothings only the finitely many
launches passing the frozen test can contribute.

In particular, boundedness along a subsequence for every fixed
$B\ge16$ of the full signed sum with any $d>\beta^2$ would exclude
escape, and with no positive escape these sums in fact tend to
zero. The zero launch eventually contributes nothing. The missing
bound cannot ignore a single word. Even one persistent positive
launch gives a term tending to infinity, regardless of the
frequency of collisions with other words. The calculation isolates
a source of exponential leakage in a signed Fourier approach.
It does not bound the remaining positive contribution, and does
not distinguish different positive cycles.

[The replay](check_aliasing.py) checks signed lifts through depth 13,
the fixed-point count formula through depth 30, and the small
positive examples. It does not check the asymptotic inputs.

[bridge]: https://github.com/GettysburgResearch/collatz/blob/5584e1af1ad7333df88889df015027ac6ed82aa2/research/trace-fibres-20261213/bridge/BRIDGE.md
[flat]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/FLATTENING.md
[tilt]: https://github.com/GettysburgResearch/collatz/blob/0a2a694a6ddff6381c6fa0cbd5c35c3ccdefdf7c/research/closure-20261214/coordinator/TILT.md
