# How large must the holes be in a ternary Collatz test?

**Research note · 23 December 2026 · Proposed proof for review**

The small-disk argument in [Glazer’s assessment of Jaswal, §5](https://github.com/elliotglazer/mlc-audit/blob/main/manuscript/assessment.md) suggests asking how much of a shrinking neighborhood can be certified to have good dynamics. The test here is [PR #259, Anchor §§1–2](https://github.com/GettysburgResearch/collatz/blob/3612ba2169901399f4942ca62806fb7be74e12f9/research/transfer-20261222/ancestors/ANCHOR.md). All estimates below use elementary Collatz arithmetic. They are independent of the status of the Mandelbrot preprints.

## Main results

Write $p=\log_3 2$, $H=-p\log_2p-(1-p)\log_2(1-p)=0.9499555\ldots$ and $s=H/2$. Let $m\ge32$ and $J\ge1$ be integers. A component consists of all positive integers whose forward orbits eventually meet, allowing different clocks.

* If $m$ is the minimum of its component, the probabilities $P_J(m)$ of finding a smaller real predecessor with legal ternary divisions in a ball of radius $3^{-J}$ satisfy
  $$\sum_{J\ge1}P_J(m)^{H/2}<\infty.$$
  This strengthens ordinary summability for each fixed $m$ and implies summability of the square roots. It covers both a cycle and escape.
* For every odd $m\ge32$ there is a single successful inverse word at every scale $J$, using at most $8J+12$ extra ternary digits. Thus the hit set comes arbitrarily close to the center even in the hypothetical minimum case.
* At a component minimum, scales admitting a single successful word with at most
  $$\frac{\log_3 J}{H(1-p)}+O_m(1)=(2.85225\ldots)\log_3 J+O_m(1)$$
  extra ternary digits have **finite harmonic sum**. Here the coefficient is exactly $1/[H(1-p)]$ and the additive allowance is fixed independently of $J$.

Consequently it would suffice to produce those short witnesses for each fixed odd $m\ge32$ on a set of scales with divergent harmonic sum. The proof does not supply them. The aggregate probability estimate and the single-word estimate are different statements. An entire residue class might be covered by many words.

## 1. The ternary ball at a fixed integer

Use $T(2a)=a$, $T(2a+1)=3a+2$. Write $Q_i(x)$ for the number of odd departures during the first $i$ steps. Mark $y_t=T^t m$ up to, but excluding, the first repeated state, or forever in the absence of repetition.

For $z\in\mathbb Z_3$ start from any marked pair
$$
  (y_t,\ y_t+3^{Q_t(m)}2^{-t}z).
$$
On both coordinates apply the same sequence of inverse maps $A(x)=2x$ or $B(x)=(2x-1)/3$. Allow $B$ only when its output on the second coordinate belongs to $\mathbb Z_3$. The first coordinate is real. Stop successfully if it falls strictly below $m$, including at the start. After any positive number of steps discard a walk returning to one of $y_0,\ldots,y_t$ on the real coordinate. Check success first.

Let $E_m$ be the set of $z$ admitting some success. Each finite successful word defines an open congruence condition. With normalized Haar measure $\mu$ put
$$
 P_J(m)=\frac{\mu(E_m\cap3^J\mathbb Z_3)}{\mu(3^J\mathbb Z_3)}.
$$
Equivalently set $z=3^JU$ with $U$ uniform in $\mathbb Z_3$, using the **same** $U$ at all marks and for all words. A word with $q$ uses of $B$ fixes, when feasible, exactly $d=\max(0,q-Q_t(m)-J)$ digits of $U$. Indeed, integrality at the end of the inverse word implies integrality at all earlier steps by applying the forward affine branches. The linear coefficient of $U$ at the end is a power of two times $3^{Q_t(m)+J-q}$. Denote the least feasible cost of a successful word by $d_J$, with $d_J=\infty$ if none exists. Thus $P_J\ge 3^{-d_J}$.

If a smaller positive start merges with $m$, take the earliest mark reachable from any smaller start and a shortest such incoming path to that mark. Its reverse hits before any discard, possibly at the starting mark. The path remains legal throughout the ball for all large $J$. Hence $d_J=0$ and $P_J=1$ eventually. Conversely a successful path at $z=0$ is a genuine positive integer path from a smaller start. Indeed the legal inverse of a positive integer is positive and integral. This also explains why density at this particular center matters.

## 2. A successful class at every scale

Let $m$ be odd. The mark $y_1=(3m+1)/2$ exists and exceeds $m$. Apply one doubling to $x=3m+1$, a unit congruent to 1 modulo 3. Repeat the following block $J+1$ times. Choose $e\in\{2,4,6\}$ with $2^e x\equiv4\pmod 9$ and take $e-1$ doublings followed by $B$. The output is
$$
 x'=(2^e x-1)/3\equiv1\pmod 3,\qquad x<x'<(64/3)x.
$$
The choice exists since $4,16,64$ represent all units congruent to 1 modulo 3 in $\mathbb Z/9\mathbb Z$. All intermediate real states exceed $y_1$. These $J+1$ divisions are legal for every $U$ because $Q_1(m)=1$ and the initial ternary displacement is divisible by $3^{J+1}$.

At the resulting integer $a$, the second coordinate is $a$ plus a ternary unit times $U$. Now use only $B$. Since $a\equiv1\pmod3$, every subsequent real state
$$
 B^d(a)=(2/3)^d(a+1)-1,\qquad d\ge1,
$$
is nonintegral and avoids the discarded marks. Take the first $d$ for which it falls below $m$. The ternary condition is one residue class of $U$ modulo $3^d$. As $a+1\le 3(m+1)(64/3)^{J+1}$, we have
$$
 d\le1+\log_{3/2}3+(J+1)\log_{3/2}(64/3)\le8J+12 .
$$
Thus $P_J\ge 3^{-(8J+12)}$. If $m$ is a component minimum, zero belongs to the boundary of $E_m$. The existence of holes by itself cannot rule this out.

## 3. Counting distinct excesses of odd departures

For a positive integer $a$ consider all pairs $(t,\ell)$ with
$$
 T^\ell a=y_t,\qquad T^i a\notin\{y_0,\ldots,y_t\}\quad(0\le i<\ell).
$$
The associated excess is $J=Q_\ell(a)-Q_t(m)$. Each $a$ has at most two pairs. At the first marked point reached, say $y_k$, one can take $t=k$. Any other possible $t$ must be smaller than $k$ and reached by wrapping around a cycle. Only the cycle entry can then work, since it precedes any other candidate on the wrap. For each $t$, the first arrival fixes $\ell$. This is the multiplicity argument from Anchor.

Let $C_h(J)$ count the triples $(a,t,\ell)$ with $1\le a<2^h$ and excess $J>0$. Let $N_h$ count the distinct positive excesses. The estimates below are uniform in the marked orbit. For $b=5/4$ we claim
$$
 N_h\ll 2^{Hh}(1+h)^{-b}. \tag{1}
$$
We will also need a fractional moment of the multiplicities.

### Counting words at their lowest multiplier

For each launch use $S_i=Q_i(a)-pi$ through time $h$. Let $r$ minimize $S_i$ over $0\le i\le h$ and put $d=\lfloor-S_r\rfloor$. Thus $0\le d\le ph$. The number of launches for a given $r,d$ is at most
$$
 A_{h,r,d}=C\,2^{Hh+\theta d}(1+d)
       [(1+r)(1+h-r)]^{-3/2},\qquad \theta=\log_2(p/(1-p)). \tag{2}
$$

To prove this, the first $h$ parities biject the residues modulo $2^h$ with binary words. Indeed adding $2^i$ preserves the first $i$ parities and changes the state after them by $3^{Q_i(a)}$, which is odd. Each prefix thus has exactly one extension of each parity. Under independent Bernoulli($p$) letters, conversion from probability to counting measure multiplies by $2^{Hh-\theta S_h}$.

For a centered walk with these increments or their negatives, the probability of staying nonnegative for $n$ steps and ending in $[v,v+1)$, $v\ge0$, is $O((1+v)(1+n)^{-3/2})$. For completeness, the survival probability above $-u$ is $O((1+u)/\sqrt n)$ for $n\ge1$. Stop on leaving $[-u,\sqrt n]$. Optional stopping gives upper-exit probability at most $(u+1)/(\sqrt n+u+1)$ and expected exit time at most $(u+1)(\sqrt n+1)/(p(1-p))$. For the latter, the stopped mean is zero and the stopped second moment is bounded by the product of the two distances to the enlarged endpoints. Truncate the stopping time first and pass to the limit. Apply the survival bound on the first third, its reversed and sign-changed version with allowance $v+1$ on the last third, and the binomial point bound $O(n^{-1/2})$ on the independent middle third conditional on the outer two. Short lengths are absorbed by the constant.

Reverse and negate the first $r$ increments. This walk stays nonnegative and ends in $[d,d+1)$. The independent suffix stays nonnegative relative to the minimum. Weight that suffix by $2^{-\theta(S_h-S_r)}$ and sum the endpoint estimate over nonnegative unit intervals. The prefix weight is at most $2^{\theta(d+1)}$. This gives (2).

### How the minimum limits the number of excesses

Consider only $J>h$, so that $\ell>h$. At time $r$ every suffix multiplier of the first $r$ steps is at most 1, by minimality of $S_r$. Expanding the affine map gives
$$
 T^r a\le 2^{h-d/p}+h/2.
$$
For $d\ge1$ and all sufficiently large $h$ this is strictly less than $2^k$ for $k=h-\lfloor3d/2\rfloor$. Indeed $1/p>3/2$, and $k\ge(1-3p/2)h$ grows linearly. The gap absorbs $h/2$ uniformly. Starting from $T^r a$ retains the same first-arrival condition with length $\ell-r$ and positive excess $J-Q_r(a)$. For fixed $r,d$ the integer $Q_r(a)$ is fixed, since $pr-Q_r(a)\in[d,d+1)$. Hence this group occupies at most $N_k$ excesses. For $d=0$ use $N_h$ directly.

Let $B_n=\max_{0\le j\le n}N_j(1+j)^b2^{-Hj}$. For $h\le n$ sufficiently large, each group above has support of size at most
$$
 L_{h,d}=C B_n 2^{Hh-(3H/2)d}(1+h)^{-b}. \tag{3}
$$
Let $C_{h,r,d}(J)$ denote its multiplicity at $J>h$. Using the two-pair bound and concavity, for $0<u<2/3$,
$$
 \sum_{J>h} C_h(J)^u
 \le\sum_{r,d}\sum_{J>h} C_{h,r,d}(J)^u
 \le\sum_{r,d} (2A_{h,r,d})^u L_{h,d}^{1-u}.
$$
When $\delta_u=(3H/2)(1-u)-\theta u>0$, the $d$ sum converges geometrically with a polynomial factor. Splitting the $r$ sum at $h/2$ gives
$$
 \sum_{J>h}C_h(J)^u\ll_u B_n^{1-u}2^{Hh}
       (1+h)^{1-3u-b(1-u)}. \tag{4}
$$
At $u=3/5$ we have $\delta_u>0.10$ and the last power is $-1.30<-b$. Every occupied excess contributes at least one to this moment. Add at most $h$ smaller excesses and take the normalized maximum over $h\le n$, including the bounded initial range. This gives $B_n\le C+C B_n^{2/5}$ uniformly, proving (1).

Now take $u=s=H/2$. Here $\delta_s>0.38$ and $3s+b(1-s)-1>1.08$. For $1\le J\le h$, the total multiplicity is at most $2^{h+1}$. Applying concavity again gives
$$
 \sum_{J\ge1} C_h(J)^s\ll 2^{Hh}(1+h)^{-1.08}
            +(1+h)^{1-s}2^{sh}. \tag{5}
$$

## 4. Applying the count to the hit set

Suppose $m$ is a component minimum. Until and including the $(Q_t(m)+J)$-th use of $B$, ternary legality forces every division to be integral also in the real coordinate. Indeed the initial displacement is divisible by $3^{Q_t(m)+J}$, and each $B$ consumes one factor of 3. Thus no hit can occur by then. At this cut after $\ell$ steps the pair is
$$
 (a,\ a+2^{\ell-t}U),\qquad a\ge m.
$$
It contributes one of the triples in §3 with excess $J$. The discard rule ensures the first-arrival requirement. For each fixed triple the second coordinate at the cut is uniform on $\mathbb Z_3$. We bound possible continuations by a union bound without conditioning on which path succeeds.

### The cost of any continuation

For $x\ge m\ge32$ set $f(x)=(x+2)^{-2}$, using the same formula for terminal states. Direct expansion gives
$$
 f(x)-f(2x)-\tfrac13 f((2x-1)/3)
 =\frac{4x^3-x^2-44x-48}{4(x+1)^2(x+2)^2(2x+5)^2}>0 .
$$
For uniform ternary input, $A$ preserves uniformity. The branch $B$ is legal with probability $1/3$ and its output is then uniform. Ignore discards after the cut to enlarge the event. Induction on the remaining depth shows the chance of any hit is at most $(m+2)^2 f(x)$. This bound is at least one at terminal states below $m$ reached in one step from $x\ge m$. At an internal node apply the union bound and the inequality above. Increase the depth to infinity. This does not require independent branches.

Group cuts by $2^{h-1}\le a<2^h$. Summing over all triples gives
$$
 P_J(m)\le4(m+2)^2\sum_{h\ge1}2^{-2h} C_h(J).
$$
Raise to $s<1$, use subadditivity and sum over $J$. In (5) the factor $2^{-2sh}$ cancels $2^{Hh}$ exactly, leaving a convergent power of $1+h$ and an exponentially decaying second term. In particular
$$
 \boxed{\displaystyle\sum_{J\ge1}P_J(m)^{H/2}\ll (m+2)^H.}
$$
The advance over Anchor concerns the exponent on $P_J$ for fixed $m$. Anchor’s ordinary first-moment estimate has a better logarithmic factor in $m$.

### The cost of a single word

After the cut each additional $B$ multiplies the real coordinate plus one by $2/3$, and a doubling only increases it. If $d_J\le D$, a successful word must therefore come from some
$$
 a+1<(m+1)(3/2)^D.
$$
Taking the binary ceiling of this height in (1) gives, for fixed $m$,
$$
 \#\{J\ge1:d_J\le D\}\ll_m \frac{(3/2)^{HD}}{(1+D)^{5/4}} .
$$
Multiply the bound at integer $D$ by $(3/2)^{-HD}$ and sum. This proves
$$
 \boxed{\displaystyle\sum_{J\ge1}(3/2)^{-H d_J}<\infty.}
$$
At all scales with $d_J\le \log_{3/2}(J)/H+C_m$, each summand is at least $(3/2)^{-H C_m}/J$. This is the finite-harmonic-sum assertion.

## 5. What would finish the argument?

For any fixed odd $m\ge32$, either of the following would exclude minimality.

1. On scales $J$ with divergent sum of $1/J$, prove $P_J(m)\ge c_m J^{-2/H}$ with $c_m>0$. This can use many words together.
2. On such scales, produce just one successful word using at most $\log_{3/2}(J)/H+O_m(1)$ extra ternary digits.

A nontrivial component must have an odd minimum, since an even positive integer has a smaller successor. All positive integers through 31 reach 1, as can be checked by direct iteration. Thus either condition proved for every indicated $m$ would imply Collatz. Conversely, if Collatz holds, the fixed merger in §1 gives both conditions eventually. These are quantitative reformulations. No lower bound at either required scale is established here.

The geometric analogy stops at the need to find holes. In the Mandelbrot argument a comparison between the size of a copy and the size of an attracting region supplies a lower bound. Here, §2 supplies a witness whose relative measure can be guaranteed only at an exponentially small scale. A density theorem by itself cannot settle the behavior at the prescribed center $z=0$.

### Checks and scope

The proof is a paper argument, without Lean verification or independent review. As consistency checks, the numerator in §4 was expanded symbolically after $x=32+u$. For marks from $1,27,32,41,97,871$ and all $1\le a<2^{15}$, direct enumeration checked the two-pair bound, the transfer of every $J>15$ at the prefix minimum, the affine height inequality, and the counts by $(r,d)$ against the binary words after accounting for the zero launch. The explicit construction in §2 was also checked for odd $3\le m<2048$ and $1\le J\le63$. These finite checks do not establish any infinite-orbit conclusion.
