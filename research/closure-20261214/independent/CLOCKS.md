# True radii below one and the growth of the earliest dates

**Proposed written theorem, with research inputs where indicated.** This is the negative log radius side of [weights/SPECTRUM](../weights/SPECTRUM.md). The issue below one is the size of the **earliest** date minima, with a direction of time opposite to [WIDTH](../coordinator/WIDTH.md). It also gives a test for individual first-visit basins, including at a periodic target. The decisive lower edge and even its convergence test can be read on a single power-sparse set defined by finitely many parity bits per integer. No trajectory classification is assumed.

## 1. Two settings

Use $T x=(3^e x+e)/2$, $e=x\bmod2$ and $Q_n(x)$ the number of odd departures in the first n steps. Write $\gamma=\log_2 3$, $\kappa=1/\gamma$ and $\nu=1-\gamma/2$. Choose either of the following sets C with a date d.

* An escaping component, normalized by $d(y)=0$ at a reference integer y and $d(Tx)=d(x)+1$. Thus $d(x)=j-t$ when $T^t x=T^j y$.
* The entire basin of visits to a specified integer $y\ge1$ prime to three. Put $d(x)=-\min\{t\ge0:T^t x=y\}$. Stop at first arrival even if y is periodic.

For $n\ge1$ set
$$
 C_{-n}=\{x\in C:d(x)=-n\},\quad m_{-n}=\min C_{-n},\quad
 B=\liminf_{n\to\infty}\frac{\log_2 m_{-n}}{n}.
$$
All sufficiently large n occur. In the basin case one can take a sufficiently large $2^k y$ off any cycle and prepend more even inverses, so that the first-visit times increase by one at each prepend. For $s>1$ the quantities of interest are
$$
 F_n(s)=\sum_{x\in C_{-n}} x^{-s},\qquad
 G(s)=\liminf_{n\to\infty}-\frac{\log_2 F_n(s)}n,\qquad
 Z_s(b)=\sum_{x\in C}2^{-b d(x)}x^{-s}\quad(b\ge0).
$$
Thus $Z_s(b)$ is finite below $G(s)$ and infinite above it. The nonnegative dates cost at most $\sum_{x\ge1}x^{-s}$. At an escape this tests an actual right eigenvector supported on C of
$$
              V_s f(x)=(3^e/2)^s f(Tx)\quad\text{on }\ell^1,
              \qquad |\lambda|=2^{-b}.
$$
Indeed the only candidates are multiples of $\lambda^{d(x)}K(x)^{-s}$ with $K$ the corrected height of [SPECTRUM §3](SPECTRUM.md), satisfying $K(Tx)=(3^e/2)K(x)$, $K(x)\asymp x$. At a visit basin take the same height product stopped at y, with $K(y)=y$. Comparability again follows by reciprocal packing on simple paths. There we test the incoming mass with a given terminal value at y, and full eigenvectors only when the cycle equation also holds and the basin is a component. As usual replace s by $ps$ and the modulus by $|\lambda|^p$ to use $\ell^p$.

**Elementary consequences.**
$$
   (s-1)B\le G(s)\le sB,\qquad
              \lim_{s\to\infty}G(s)/s=B .                           \tag{1}
$$
Indeed $m_{-n}^{-s}\le F_n(s)\ll_s m_{-n}^{1-s}$. The function G is concave by Hölder on each date and taking the lower limit. Also
$$
            G(t)\ge G(s)+(t-s)B\qquad(t>s>1)                        \tag{2}
$$
by comparison with the minimum. Thus $G(s)/s$ is nondecreasing and strictly increases until it reaches B. In particular existence at **any** $b>0$, $s>1$ implies existence at some $b>0$ for **every** $s>1$. The exact criterion is $B>0$, a uniform bound $(-d(x))_+\ll_C 1+\log x$.

Use $\theta$, $t_*$ and $D_*=1-\gamma\theta$ from [INNER](../coordinator/INNER.md). With its [SUPPLIED][s] input we have
$$
 B\le D_*,\qquad G(s)\le g(s):=
 \begin{cases}
  s-\log_2(1+3^{s-1})&1<s\le t_*,\\
  s D_*&s\ge t_* .
 \end{cases}                                                        \tag{3}
$$
Choose a fixed nonperiodic unit modulo three in C. Such a vertex is available by doubling y as above in a basin or taking a forward odd step on an escape. Its admissible inverse words of length h are distinct ordinary inputs at date $d(u)-h$. In a basin no such word can have visited y before reaching u, since u itself later reaches y and would then be periodic. An input x from a word with q ones satisfies $x\le u2^h3^{-q}$. Thus the lower rate in INNER for the incoming row gives (3), taking $s\to\infty$ for B.

## 2. A finite parity test for the entire edge, including equality

Take $Y=1$ for an escape and $Y=y$ for a visit basin. Given $1/2<\beta<\kappa$ put
$$
 D_\beta=1-\gamma\beta,\qquad
 \mathcal S_\beta(Y)=\left\{u\ge1:
     Q_i(u)\ge\beta i\quad(1\le i\le\lfloor\log_2(u/Y)\rfloor)\right\}.
$$
Among $u\le X$ there are $O_{\beta,Y}(X^{H_2(\beta)})$ such sites by dyadic summation, since k parity bits code residues modulo $2^k$ bijectively and the final constraint costs the binomial tail. No future verification enters membership in this set.

**Comparison.** For any $s>1$ and $0\le b<(s-1)D_\beta$,
$$
 \boxed{\displaystyle
        Z_s(b)\asymp_{s,b,\beta}
           \sum_{u\in C\cap\mathcal S_\beta(Y)}2^{-b d(u)}u^{-s}.}     \tag{4}
$$
This step is elementary. To use it throughout the potentially finite range $0\le b\le g(s)$, choose
$$
               \tfrac12<\beta<
                  \frac{1-g(s)/(s-1)}{\gamma}.                     \tag{5}
$$
The interval is always nonempty. Indeed $g(1)=0$, $g'(1)=\nu$ and g is strictly concave before its linear continuation at $t_*$. Therefore $0<g(s)<\nu(s-1)$ throughout. For example at $s=2$ one may take $\beta=0.58$. With (3) this gives
$$
 G(s)=\liminf_{n\to\infty}-\frac1n\log_2
              \sum_{u\in C_{-n}\cap\mathcal S_\beta(Y)}u^{-s},       \tag{6}
$$
with a zero row giving $+\infty$ after taking the negative logarithm. Indeed (4) applies on a slightly larger interval than $[0,g(s)]$, fixing the abscissa even at $G(s)=g(s)$. At $b=G(s)$ itself, convergence agrees by (4).

**Proof of (4).** Cut each path at the first maximum of $\beta i-Q_i$ up through first arrival or over the entire escaping future. In the latter case $Q_i-\kappa i\to+\infty$ by the corrected height formula, so the maximum exists. The cut endpoint u satisfies the lower parity condition on its remaining path. If it eventually stops at y, that path has length at least $\log_2(u/y)$ by $Tx\ge x/2$. Thus $u\in\mathcal S_\beta(Y)$. The first t bits up to the cut have every nonempty suffix of odd fraction strictly below $\beta$.

For this strict row, fix grade q and put $L=2^t3^{-q}\ge2^{D_\beta t}$. The ordinary affine formula is $u=x/L+\Delta$ with $0\le\Delta\le(2(1-2^{-D_\beta}))^{-1}$ by geometric summation over the suffixes after odd steps. Thus there are $O_\beta(L)$ possible integer x. Also $x\asymp Lu$ by the corrected product on the simple segment. Since $d(x)=d(u)-t$, the contribution per u is bounded above by
$$
        O_{\beta,s}(2^{-bd(u)}u^{-s})
             \sum_{t\ge0}(1+t)2^{(b-(s-1)D_\beta)t}.
$$
This proves the upper comparison, and the reverse is inclusion.

## 3. The first part of the pressure curve is rigid

Using (3), if $B=0$ then $G$ vanishes identically, whereas if $B>0$ then **on an open interval immediately above one**
$$
                         G(s)=s-\log_2(1+3^{s-1}).                 \tag{7}
$$
In particular the right derivative after adjoining $G(1)=0$ is either zero or $\nu$, with no intermediate possibility. For just the derivative at positive B, use any fixed $\beta>1/2$ below $\kappa$. The binomial bound and (4) force
$$
          G(s)\ge\min\{(s-1)D_\beta,\ (s-H_2(\beta))B\}.             \tag{8}
$$
Indeed the sparse row of date $-n$ is $O_{\beta,s,Y}(m_{-n}^{H_2(\beta)-s})$ by summing octaves. Let $s\downarrow1$ first, then $\beta\downarrow1/2$.

For the full statement (7) also use [PRESSURE (1)–(3)][p] with its research inputs. Put $\beta=11/20$, $h=H_2(\beta)$. A sufficient range is
$$
      \frac{3^{s-1}}{1+3^{s-1}}\le0.50332,\qquad
                           g(s)\le (s-h)B.
$$
This contains the claimed interval whenever $B>0$. The improved strict row in the proof of (4) costs at most $O_{\epsilon,s}(u^{-s}2^{(-g(s)+\epsilon)t})$ before inserting the date factor. Indeed at the tilt $p=3^{s-1}/(1+3^{s-1})$, the tangent in PRESSURE is $-\log_2(1-p)-s\gamma q/t$. Multiplying by $L^{-s}$ cancels the grade term and summing the grades only costs $t+1$. Therefore (4) applies for every $0\le b<g(s)$ in this range. The same sparse row estimate proves (7) using the upper bound in (3).

Consequently an escape permitting even a single true radius strictly below one casts a precise constraint at other powers. For all $s>1$ sufficiently close to one, every modulus strictly between the approximate inner annular radius of INNER and one is then a true radius on that component. This argument does not decide inclusion of the inner edge. If $B=0$ no true radius strictly below one occurs at any such power.

## 4. Cyclic components

At a cycle target y let P be its odd fraction and $\delta=1-\gamma P>0$. The modulus of any genuine right eigenvalue carried by this component must be $2^{-s\delta}$. At the positive real parameter the cycle consistency condition holds, so existence is exactly finiteness of $Z_s(s\delta)$. The same applies after multiplying by any root of unity of order dividing the period.

Thus $B<\delta$ excludes such a vector at every $s>1$, and $B>\delta$ gives one for every sufficiently large s. At $B=\delta$ the sparse test (4)–(5) still decides the series, with divergence automatic if $s\delta>g(s)$. In particular under (3) the standard cycle is excluded since $P=1/2<\theta$. More generally a genuine vector on a cycle basin **with some finite positive power moment of its absolute mass** exists at some $s>1$ exactly when $B>\delta$. Indeed a moment $\eta>0$ replaces the exponent s on x by $s-\eta$ while leaving the date weight unchanged. Reduce $\eta$ if necessary to stay above one. Then (1) forces $s\delta\le(s-\eta)B$. In the other direction $(s-\eta-1)B>s\delta$ for fixed $\eta>0$ and all large s when $B>\delta$.

These are restrictions on the entire first-visit basin. None supplies a uniform logarithmic first-visit bound for an ordinary unit or forces a particular behavior of the unknown components.

[s]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/SUPPLIED.md
[p]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/PRESSURE.md
