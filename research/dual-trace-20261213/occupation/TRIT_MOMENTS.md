# The entropy at a single clock and the scale of the large residues

**Proposed written theorem.** Let $(R,Z)$ be the fair real and
ternary stationary pair. Use the shortcut map T and next-odd map S
of [EARLY_ARRIVAL](EARLY_ARRIVAL.md). Write
$$
   \gamma=\log_2 3,\qquad k=\lfloor\sqrt g\rfloor,\qquad M=3^k
$$
for positive integer g. Use the upper-side probability test of
[SINGULAR_ARRIVAL (1)](SINGULAR_ARRIVAL.md) at **one date**,
$$
 C(c)=M2^n\sum_{\substack{D>0\\D\ {\rm odd}}}
       \Pr\{D<R<D+3^g2^{-n},\
              2^n(D-Z)\equiv3^g c\bmod 3^{g+k}\},\qquad c\bmod M .
                                                                    \tag{1}
$$
Choose either row of the following table. A denotes a subset of
the positive odd starts.

| Clock n | A |
| --- | --- |
| $\lfloor 19g/10\rfloor$ | the starts never reaching 1 |
| $\lfloor\gamma g+g^{2/3}\rfloor$ | the starts with unbounded trajectory |

Let $\langle\cdot\rangle$ denote the uniform average over c,
either over the whole grid or just over its units. Write
$m_A=\sum_{x\in A} f(x)$ for f the real stationary density.
We obtain, with $0\log0=0$,
$$
 \boxed{\displaystyle
      \lim_{g\to\infty}\langle C\rangle=m_A,\qquad
      \lim_{g\to\infty}
         \frac{\langle C\log C\rangle}{\log k}=\frac{m_A}{2}.}      \tag{2}
$$
More precisely the signal sits at scale $\sqrt k$ in the
following sense. For each $\epsilon>0$ there exist constants
$0<c_\epsilon<C_\epsilon<\infty$ with
$$
    \limsup_{g\to\infty}
      \left\langle C\,
       \mathbf1_{C\notin[c_\epsilon\sqrt k,C_\epsilon\sqrt k]}
                  \right\rangle\le\epsilon.                        \tag{3}
$$
For every fixed $p>1$ the clipped moments therefore satisfy
$$
 \boxed{\displaystyle
  \left\langle\min(C,\sqrt k)^p\right\rangle=
   \begin{cases}
      o(k^{(p-1)/2}) &\text{if } A=\varnothing,\\
      \asymp_{p,A} k^{(p-1)/2} &\text{if } A\ne\varnothing.
   \end{cases}}                                                    \tag{4}
$$
Indeed the upper bound uses $\min(C,\sqrt k)^p\le
k^{(p-1)/2} C$. For the lower bound take $\epsilon<m_A/2$
in (3), since f is strictly positive. On the indicated interval
the clipped power is at least a positive multiple of
$k^{(p-1)/2}C$.

The tests have no averaging over clocks, and the trit precision
grows in the same limit. In particular one subsequence with
$\langle C\log C\rangle=o(\log g)$ in the first row would
suffice for universal convergence. We do not establish this
little-oh estimate. The entropy calculation does not require
a lower speed assumption on any escape.

The unmarked means here are closely related to
[PR 233, STRIP §§1–4](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/STRIP.md).
For the marked estimates we use the real density f, the mesh
identities and the compression arguments of
[PR 229, DENSITY](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md),
[DIAGONAL](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DIAGONAL.md)
and [Symbolic63Singular §2](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/symbolic/Symbolic63Singular.md).
We specify the moment bound, simultaneous treatment of the
integer targets and control of crossings from negative rational
arguments. The integer lift local limit is not needed.

## 1. The two means

Write $L_g(x)$ for the time taken by g next-odd steps starting
at positive odd x. For the whole grid we have the identity
$$
       \frac1M\sum_c C(c)
          =\sum_{x\ {\rm odd}>0}\int_0^1 f(x+t\,2^{L_g(x)-n})\,dt .
                                                                    \tag{5}
$$
Indeed stop the fair outermost-first word at its g-th one,
with length L and numerator B. Its multiplier is $3^g/2^L$.
The trit condition after summation in c requires
$x=(2^L D-B)/3^g$ integral. This is exactly an ordinary
path from x to D with reversed parities as in PHYSICAL_PAIR §4.
It starts odd and positive and $D=S^g x$, so $L=L_g(x)$.
The remaining real endpoint must lie between x and $x+2^{L-n}$.
The prefix probability $2^{-L}$ cancels the width and the
factor $2^n$. Tonelli's theorem applies throughout.

For the mean on units use the same formula with f in the
integral replaced by $\tfrac32 f^{[x]}$, where $f^{[x]}$ is
the unnormalized density of R restricted to $x-Z$ a ternary
unit. Indeed after the prefix the trit argument for c is
$2^{n-L}(x-Z')$ with $Z'$ the new endpoint. The functions
$f^{[x]}$ are bounded by f and continuous at x by the
finite-trit argument of SINGULAR_ARRIVAL §1. There
$$
     \tfrac32 f^{[x]}(x)=\tfrac12(3f(x)-(S_*f)(x)).
$$
Pushforward uses only positive odd integers.

For either row in the table, put $j_x=n-L_g(x)$. We have
$$
           j_x\ge 5k\text{ eventually for each }x\in A,\qquad
           j_x\longrightarrow-\infty\text{ for each }x\notin A.    \tag{6}
$$
For the first row use $L_g(x)=2g+O_x(1)$ on the standard
basin and $L_g(x)\le g\log_2(10/3)+\log_2 x$ off it. In the
second row each positive cycle has raw length per odd
departure strictly greater than $\gamma$. On a nonrepeating
trajectory,
$$
               L_g(x)=\gamma g+\log_2(x/S^g x)+O(1)
$$
by the simple-path reciprocal bound in STRIP §3. Since
$f(x+t)\ll(1+x)^{-2}$ for $x,t>0$, dominated convergence
in (5) and its unit variant proves the first limit in (2).
Indeed $S^{-1}A=A$.

The same argument below works for
$n=\lfloor\alpha g+g^{2/3}\rfloor$ with any fixed
$\gamma\le\alpha<2$. Take A to consist of escaping orbits
and those attracted to cycles of raw length per odd step
**at most** $\alpha$. The padding selects the equality case.

## 2. A clock on a rational mesh

For each positive odd integer l use the rational start $l/M$.
Take k odd-to-odd steps with numerator parity at odd
denominators. Write $A_k(l)$ for the raw time and $Y_k(l)$
for the final odd integer. The denominator has been absorbed.
The mesh measure
$$
                       \pi_k(l)=2 f(l/M)/M
$$
is a probability by DIAGONAL (4). After h odd steps,
$0\le h\le k$, the new odd numerator at assigned denominator
$3^{k-h}$ has law $\pi_{k-h}$. This follows one step at a
time from the real density identity
$$
           f(y)=\tfrac13\sum_{a\ge1} f((2^a y-1)/3).
$$
For a given new odd numerator the old numerator is its
multiple by $2^a$ minus the new denominator. The positive
choices occur exactly once each by forward determinism.
In particular $\Pr_{\pi_k}(Y_k=x)=2 f(x)$.

For every fixed $r\ge1$,
$$
                  \|A_k-2k\|_{L^r(\pi_k)}\ll_r \sqrt k.            \tag{7}
$$
This is the halving argument of Symbolic63Singular (10),
with the indicated extension to all fixed moments.
Put $h=\lfloor k/2\rfloor$ and examine the first h odd
steps. Through $d=\lfloor 6k/5\rfloor$ binary digits, each
odd input residue has probability $O(2^{-d})$ by summing
the envelope $C M^{-1}(1+l/M)^{-2}$ on a progression.
The conversion to the rational start permutes the residues.
Thus on completing those h steps before date d, the
elapsed-time moment about $2h$ is bounded by a constant
times the moment for h independent positive gaps of law
$2^{-a}$, which is $O_r(k^{r/2})$ by exponential moments
or expansion of a higher even moment. Failure to finish
before d has exponentially small probability, by the same
comparison and binomial tails on the first d bits.
The crude bound $A_k(l)\ll k^2+k\log(1+l/M)$ suffices
there by Cauchy–Schwarz. Indeed each new numerator is the
odd part of the old one plus the next denominator, where
the addition is performed **before** taking the odd part.
All numerators before stripping powers of two are at most
$l+M$, and the reference measure has uniformly bounded log
moments. Apply Minkowski's inequality and iterate on the
remaining law $\pi_{k-h}$. The square roots of the block
lengths sum to $O(\sqrt k)$, and the single final step
is bounded in each fixed moment. This proves (7).

## 3. A comparison that permits arbitrary trit rotations

For any assignment of a ternary unit $u_x$ to each odd x put
$$
       F(c)=\sum_x F_x(c),\qquad
       F_x(c)=
           \sum_{\substack{l>0\ {\rm odd},\ Y_k(l)=x\\
                           u_x 2^{-A_k(l)}l\equiv c\bmod M}}
                       f(l/M).
$$
By (5) in SINGULAR_ARRIVAL this is the sum of
$M f(x)\nu_x\{z:u_x z\equiv c\bmod M\}$, where $\nu_x$
is the section of $x-Z$ at $R=x$. In particular
$M^{-1}\sum_c F_x(c)=f(x)$. We will use the two bounds
$$
  \begin{split}
   &\exists E\subset\mathbb Z/M\mathbb Z,\qquad
         |E|\ll M/\sqrt k,\qquad
         M^{-1}\sum_{c\notin E}F(c)\ll \log(2k)/\sqrt k,\\
   &\langle F^p\rangle\ll_p k^{(p-1)/2}\qquad(1<p<2).
  \end{split}                                                       \tag{8}
$$
The first is the simultaneous compression proved in
SINGULAR_ARRIVAL §1, applied to all x. For the second we give
details to track the exponent despite the independent rotations.

At fixed x, c and raw time $A_k(l)=s$, the possible l lie in
one residue class modulo M. Hence their total weight $F_{x,s}(c)$
is at most an absolute constant by the envelope for f. Put
$V_s=1+|s-2k|/\sqrt k$. Weighted Hölder using
$\sum_{s\ge0} V_s^{-2}\ll\sqrt k$ yields
$$
    F_x(c)^p\ll_p k^{(p-1)/2}
                \sum_{s\ge0} V_s^{2(p-1)} F_{x,s}(c),
$$
since $F_{x,s}^p\ll_p F_{x,s}$. The full-grid average of
the last sum is
$\tfrac12\mathbb E_{\pi_k}\mathbf1_{Y_k=x} V_{A_k}^{2(p-1)}$.
By (7) and Hölder this is
$O_{p,r}(f(x)^{1-1/r})$ for every fixed $r>1$.
Take $r>2/(2-p)$. Then
$\sum_x f(x)^{(1-1/r)/p}<\infty$ by the quadratic decay.
Minkowski's inequality gives (8), also on units since they
occupy a fixed fraction of the grid.

## 4. Separating the crossing terms

After the first g ones in §1 the summand at x before averaging
over c is
$$
     C_x(c)=M2^{j_x}\Pr\{x<R<x+2^{-j_x},\
                             2^{j_x}(x-Z)\equiv c\bmod M\}.
$$
Thus $C=\sum_x C_x$. Stop the new stationary word at its
k-th one, of length s and numerator B. Let $l=2^s x-B$.
Retain only $l>0$. For these words the retained part is exactly
$$
 P_x(c)=\!\!\!\!
   \sum_{\substack{l>0\ {\rm odd},\ Y_k(l)=x\\
            2^{j_x-A_k(l)}l\equiv c\bmod M}}
              \int_0^1 f\left(\frac{l+t\,2^{A_k(l)-j_x}}M\right)dt .
                                                                    \tag{9}
$$
Indeed the remaining real coordinate is in precisely the
interval in (9), the prefix probability cancels the length
factor, and the positive rational start has these forced
parities. Negative l must be treated separately. Negative
rational starts with odd denominator can reach a positive
integer. Put $P=\sum_x P_x$ and $N=C-P$, both nonnegative.
Since $f(y+t)\ll f(y)$ for $y>0,t\ge0$ by the two-sided
density bounds, $P\ll F$ with $u_x=2^{j_x}$ in (8).

We claim $\langle N\rangle=o(1)$. It suffices to check the
whole grid. For fixed $x\notin A$ this follows from (5)–(6)
for the entire $C_x$. For $x\in A$, the full-grid mean of
$P_x$ tends to f(x). Indeed the terms of $F_x$ with
$A_k(l)>4k$ have negligible mean by (7), and so do those of
$P_x$ by domination. In the rest, $j_x\ge5k$ and the change
of real argument from $l/M$ in (9) is at most $1/M$.
We have
$$
 M^{-1}\sum_{l>0}
       \sup_{0\le h\le1/M}|f(l/M+h)-f(l/M)|=o(1).
$$
On compacts this follows from Riemann integrability by comparing
upper and lower sums, and the quadratic envelope controls the
tail. This proves the claim for fixed x, and summation uses
the bound $M^{-1}\sum_c C_x(c)\ll(1+x)^{-2}$ from (5).
In particular the proof takes no quantitative rate on the
tails of the eventual hitting times.

For entropy we also need a polynomial bound. For $1<p<2$,
$$
                     \langle C^p\rangle\ll_p (1+g)^{p-1}.         \tag{10}
$$
To see this first note that $C_x(c)\ll 1+g$ uniformly.
Expose $b_0=100(g+k)$ bits in its defining probability.
The part with fewer than k ones costs at most
$M 2^{j_x}3^k(2/3)^{b_0}$ by the binomial generating function,
negligible since $j_x\le n\le 2g$ for large g.
At each remaining count q the required ternary class determines
the numerator modulo M, and the distinct numerators B give
a real density after multiplication by M bounded by
$$
                  \frac M{3^q}\sum_B
                   f\left(\frac{2^{b_0}y-B}{3^q}\right)\ll1 .
$$
The grid spacing is at least $M/3^q\le1$, and f is bounded
by its integrable decreasing envelope on positive arguments.
This is the same sampling bound as in LAUNCH_PROFILE (5).
Integrating on the real interval of width $2^{-j_x}$ and
summing over q gives the asserted upper bound. Interpolate
with the mean estimate for $C_x$ and sum the resulting
$p$-norms in x. This proves (10).

## 5. Moment and entropy conclusions

The first part of (8) and $\langle N\rangle=o(1)$ show
$\langle C\mathbf1_{c\notin E}\rangle=o(1)$ for either
averaging convention. Inside E the portion below
$c_\epsilon\sqrt k$ costs at most $O(c_\epsilon)$ in
the mean. For the upper tail use, pointwise at level T,
$$
       C\mathbf1_{C>T}\le
             2P\mathbf1_{P>T/2}+2N.
$$
The second part of (8) gives mean cost
$O_p(C_\epsilon^{1-p})+o(1)$ at $T=C_\epsilon\sqrt k$.
This proves (3).

For any nonnegative grid function Y of mean v, use the
convention $0\log0=0$. By Jensen under its normalized weight
for $v>0$,
$$
          \langle Y\log Y\rangle\le
              \frac v{p-1}\log\frac{\langle Y^p\rangle}v .
$$
The left side is bounded below by $v\log v$.
For $Y=N$ the upper bound (10), $v=o(1)$ and
$\log(1+g)=O(\log k)$ show $\langle N\log N\rangle=o(\log k)$.
For $Y=P$ we have $v\to m_A$. The upper bound in (8) gives
limsup at most $m_A/2$ after division by $\log k$.
For the reverse bound apply convexity on E alone. Its mean
mass $v_E=\langle P\mathbf1_E\rangle$ tends to $m_A$ and its
relative size is $O(1/\sqrt k)$, so that part costs at least
$v_E\log(v_E\sqrt k/C_0)$ for a suitable constant $C_0$.
The complement contributes at least $-1/e$. Finally the
entropy difference between the sum $P+N$ and the two separate
terms is between zero and $\langle C\rangle\log2$ by the
binary entropy bound. This proves (2).

One can remove clipping in (4) for the retained histogram
P when $1<p<2$, by (8) and interpolation with a larger
exponent below two if $m_A=0$. For the original C the
small total mass of N alone would not justify the same
unclipped upper bound.
