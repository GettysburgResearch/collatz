# Real Fourier decay and a square-integrable density

**PROPOSED written theorem.** Let $G_i$ be independent with
$\Pr(G_i=g)=2^{-g}$ for positive integer g and set
$$
       R=\sum_{j\ge1}3^{j-1}2^{-S_j},\qquad S_j=G_1+\cdots+G_j.
$$
All logs are natural unless a base is indicated. Write
$\phi(t)=\mathbb E\exp(2\pi i t R)$.
There are absolute constants $c,C>0$ such that for $T\ge 3$,
$$
 \boxed{\displaystyle
      \sup_{|t|\ge T}|\phi(t)|
             +\int_{|t|\ge T}|\phi(t)|^2\,dt
            \le C\exp\{-c(\log\log T)^2\}.}                     \tag{1}
$$
In particular the real law has a density f, and for some $c'>0$
$$
         \int_{\mathbb R} f(x)\exp(c'\log^2(2+f(x)))\,dx<\infty . \tag{2}
$$
This gives all finite $L^p$ norms. No bounded-density claim
is made. The result is for fair bits.

[PR 229, OCTAVE](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/OCTAVE.md)
already obtains $L^2$ with a tail smaller than any fixed
inverse power of $\log T$, and
[DENSITY](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md)
gives a stronger boundedness result. The point here is
an elementary proof with an explicit form of the decay
rate (1). For comparison see also
[Weaver and Wren, Paper 95](https://rstation.ai/problems/collatz/papers/95)
on renewal estimates.

[PR 232, REAL_TILT](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/recovered/REAL_TILT.md)
gives an $L^{1+\epsilon}$ result for a range of biases.
[PR 231, REAL](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/real/REAL.md)
studies fixed rational clocks. Here we use the elementary
triangle estimates of [TRIANGLES](../local/TRIANGLES.md),
following [Weaver–Wren, Paper 48 v2](https://rstation.ai/problems/collatz/papers/48/v2)
and [Tao §7](https://arxiv.org/pdf/1909.03562v7).
The horizontal strip boundary in the modular argument is
replaced here by the log magnitude of a real frequency.
The resulting budget can increase at individual steps. It
is important to allow this in the stopping argument.

## 1. Real triangles

It suffices to take $t>0$. Group successive gaps in pairs,
and put $b_j=G_{2j-1}+G_{2j}$. Conditional on the pair
sums, the two possibilities for a pair of sum 3 are equally
likely. Interchanging them changes the phase in turns by
$$
        t\,3^{2j-2}2^{1-l}=:\theta(j,l),\qquad
                  l=b_1+\cdots+b_j .
$$
Only the first gap term of this pair changes. Call a site
white if $\|\theta(j,l)\|_{\mathbb R/\mathbb Z}>\epsilon$ for
a small absolute $\epsilon>0$. By conditioning on all other
choices, $|\phi(t)|$ is at most $\mathbb E e^{-aW}$ for some
$a>0$, where W counts white locations of pairs with sum 3.
This follows first for any finite list of such pairs from
the factor $|\cos(\pi\theta)|$, then by a limit. These locations
form the renewal walk of TRIANGLES §1, with mean increments
$(4,16)$. Denote the increments by $(J_i,L_i)$ and cumulative
increments by $(U_p,V_p)$ starting at $(0,0)$. Write
$g=\log_2 9<3.2$.

Use all sites $j\ge1,\ l\in\mathbb Z$. Mark as black the
sites within $\epsilon$ of a **positive** integer d. Ignore
sites near zero when forming the triangles. At a black site
put
$$
     B=l+v_2(d),\qquad A=\max(1,j-v_9(d)),\qquad
     D=d\,2^{l-B}9^{A-j},
$$
where $v_9(d)$ is the largest integer e with $9^e\mid d$.
D is a positive odd integer, indivisible by 9 if $A>1$.
The sites with the same $(A,B,D)$ are exactly
$$
       j\ge A,\quad l\le B,\qquad B-l+g(j-A)\le H,\qquad
       H=\log_2\frac{\epsilon}{|\theta(A,B)-D|}.                  \tag{3}
$$
Allow $H=\infty$. The assertion follows by multiplying the
error at the anchor by $9^{j-A}2^{B-l}$.

The different triangles are separated by any prescribed
constant K if $\epsilon$ is sufficiently small in terms of K.
For two black sites at coordinate distances at most K,
multiply their values and their integers forward to the
larger j and smaller l. The two integers now differ by
at most $2\epsilon\,9^K2^K<1$, hence are equal.
Removing the powers of two and nine recovers the same
anchor. For every fixed j there is a unique real l solving
$\theta(j,l)=1$, so near-zero sites are far from the part
used below once the remaining budget is large.

## 2. Exiting and restarting on the real scale

At the current location use the budget
$$
                 m=\log_2\theta(j,l).
$$
On moving by $(U_p,V_p)$ its change is $gU_p-V_p$.
At a black site write $s=B-l$. In particular
$$
                   0\le s=v_2(d)\le m+1                         \tag{4}
$$
when m is large. Take the first passage
$\tau=\min\{p:V_p>s\}$. We use the overshoot,
concentration and atom bounds of TRIANGLES (3).

First there is an absolute $p_0>0$ such that the top
passage is white with probability at least $p_0$.
Indeed on an event of probability at least $1/2$ we have
$V_\tau=s+O(1)$ and $U_\tau=s/4+O(\sqrt{1+s})$.
The exit is then within a bounded distance of the top
row of the original triangle. This follows from (3)
since the available horizontal length is at least
$s/g$ and $1/g>1/4$. Choose K large compared with that
bound. The new site cannot be in any black triangle
and has budget at least
$$
              m-(1-g/4)s-O(\sqrt{1+s}) .
$$
This excludes a zero nearest integer for large m.
Fix these constants before taking m large.

Next suppose $s>m/\log m$ and put $P=\lfloor m^{1/4}\rfloor$.
The number of white locations at dates $\tau$ through
$\tau+P-1$ is at least $c_1\log m$ except on an event
of probability $O(m^{-c_2})$, for some $c_1,c_2>0$.
Here are the details of applying TRIANGLES §§3–5 in
the absence of a strip. Its event (6) still has probability
$1-O(m^{-3})$, by (4) and the same renewal bounds.
On it the exit is horizontally inside the original top
row with margin $\gg s$ on either side, even allowing the
error $\sqrt{s}\log m$ and the subsequent $O(P+\log m)$
increments. An infinite top row to the right is allowed.
By (4), throughout this window all budgets are at least
$m/2$ for large m, so every nonwhite site is black.
Every later triangle met there has lower tip strictly
above B. Otherwise its row B would meet the original
top row as in TRIANGLES (7). This also excludes infinite
H for that later triangle.

Use the block construction of TRIANGLES §3. A large jump
from dyadic index h to k restricts the exit abscissa to
intervals of radius $O(2^h)$ with centers separated by
$\gg2^k$, exactly by the common integer row at $B+2^{k-2}$.
This argument requires no upper bound on the length of
a later top row. Thus the descending intersection and
atom bound of §4 give probability $O(m^{-1/8})$ for too
few blocks on this event. In §5 one uses a conditional
white probability at each black block start. For precision
declare the count of blocks stopped if the budget falls
below $m/2$, treating that as the end of the window.
This does not occur on (6). Each counted black start
now unconditionally admits the preceding $p_0$ estimate
given its past, using its full passage even if that goes
beyond the cutoff. Section 5 applies with that convention,
proving the stated white count.

## 3. A stopping argument without monotone budgets

Use $f_0(m)=\exp(-\delta\log^2(\max(1,m)))$.
At any location with m above some fixed large threshold,
take a block of T renewal increments, counting the present
location and excluding the new one. Write w for the number
of whites counted. Then for sufficiently small $\delta>0$
$$
       \mathbb E[e^{-aw} f_0(m+gU_T-V_T)]\le f_0(m).              \tag{5}
$$

* If white take $T=1$. At a black site with $s\le m/\log m$
  take $T=\tau+1$. In either case $\Pr(w\ge1)\ge p_0$.
  The budget loss is at most $2m/\log m$ except with
  probability $O(e^{-c m/\log m})$ by the overshoot bound
  and the next increment's exponential tail. The ratio
  of $f_0$ values is then at most $e^{C\delta}$, and on
  the exception at most $e^{\delta\log^2 m}$. Take $\delta$
  so small that $e^{C\delta}(1-p_0(1-e^{-a}))<1$.
* For $s>m/\log m$ take $T=\tau+P$. Section 2 gives
  $\mathbb E e^{-aw}\ll m^{-c_3}$ for some $c_3>0$.
  The remaining budget is at least $m/2$ except with
  probability $O(e^{-c m})$. Indeed
  $V_\tau=s+O(\eta m)$, $U_\tau=s/4+O(\eta m)$ and
  the further vertical displacement is at most $\eta m$
  off that event for any sufficiently small fixed
  $\eta>0$, with (4) giving the margin. The ratio of the
  $f_0$ values on the good event is at most
  $m^{2\delta\log 2}$. Take $2\delta\log 2<c_3$.

Start at the first renewal location, using fresh increments
thereafter. Repeat (5) until the budget at a block boundary
falls below the fixed threshold. This happens almost surely
since $V_p-gU_p$ tends to infinity by the strong law, and
each block takes a finite positive number of steps. Iterate
(5) for a bounded number of blocks with stopping, then
take the limit by bounded convergence. The last $f_0$ is
bounded below by a positive constant. The expected
exponential weight of all whites is therefore at most
$C f_0(m)$ given the initial location of budget m.
The initial budget is $\log_2(2t)-L_1+g(J_1-1)$, at least
$\frac12\log_2 t$ except with probability $O(t^{-c})$.
This proves the pointwise estimate in (1).

## 4. The Fourier integral over a band

Take $n=\lceil\log_2 T\rceil$. In the fair-bit representation
of [REAL §1](REAL.md), split off n bits. Then
$$
  \phi(t)=\sum_{q=0}^n P_{n,q}(t)\phi(3^q2^{-n}t),\qquad
  P_{n,q}(t)=2^{-n}\sum_{\substack{|W|=n\\q(W)=q}}
                          \exp(2\pi i t D_W/2^n).
$$
By distinctness of the integer numerators within a single
grade, integration over one period gives
$$
      \int_T^{2T}|P_{n,q}(t)|^2\,dt
            \le 2^{-n}\binom nq=:\pi_n(q).                       \tag{6}
$$
On $q\ge n/4$ the remaining real frequency is at least
$3^{n/4}/2$, so §3 supplies the factor
$C\exp(-c\log^2 n)$ uniformly. The other q together have
exponentially small binomial mass. The triangle inequality
in $L^2$ and $\sum_q\sqrt{\pi_n(q)}\le\sqrt{n+1}$ now give
the band estimate with a possibly smaller c. Sum over dyadic
bands, decreasing c again, to get the integral in (1).
Plancherel gives a probability density f in $L^2$.

For (2), smooth with the uniform law on $[0,2^{-n}]$,
calling the density $f_n$. By the interval estimate of
REAL §1 we have $\|f_n\|_\infty\ll n+1$. Also
$\|f-f_n\|_2^2\ll \exp(-c\log^2 n)$ for $n\ge2$ by (1)
above frequency $2^{n/2}$ and the $O(2^{-n/2})$ bound
for the change in multiplier below. For some absolute C
we get
$$
                \int_{\{f>C n\}}f^2\ll\exp(-c\log^2 n)
$$
by using $f-f_n\ge f/2$ on that set. Summing on dyadic
levels gives (2). The same two bounds give convergence
of $f_n$ to f faster than any negative power of n in
each fixed finite $L^p$, $p\ge2$, by interpolation with
a larger finite exponent.

These conclusions concern the real marginal. In particular
$L^p$ bounds alone need not control conditional mass in
the tiny intervals at a single positive ternary address
in [the trace test](README.md).
