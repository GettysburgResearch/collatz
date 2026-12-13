# A cyclotomic trace and the bias of specified conjugates

**PROPOSED written result.** For a sequence of explicit polynomials we
can read a single logarithmic derivative over two complete sets of
conjugates. Its behavior at the identity automorphism is a test for all
positive orbits. The same bias persists over a family of inverse
multipliers growing exponentially with the depth. The missing estimate
is a lower bound at a specified embedding in §5. Nothing here establishes
that bound.

Write $T(x)=(3^e x+e)/2$ on signed integers, $e=x\bmod 2$. Set
$Q_n(x)=\sum_{i=0}^{n-1}(T^ix\bmod 2)$, $N=2^n$, $n\ge1$,
$\zeta_N=\exp(2\pi i/N)$ and $e(t)=\exp(2\pi i t)$.
The odd count is periodic modulo N. For each $x=1,\dots,N-1$ use
$q_x=Q_n(x)$ to define
$$
 P_n(w)=\prod_{x=1}^{N-1}
          (1-\zeta_N^x w^{3^{n-q_x}})^{3^{q_x}}.
$$
Let $\sigma_u$ act on the coefficients by $\zeta_N\mapsto\zeta_N^u$
for an odd integer u. Put
$$
 L_n^u(z)=\frac1N\frac{d}{dz}\log
             [(\sigma_u P_n)(e(z/3^n))]-\pi i(1-1/N).
$$
This is a meromorphic function, with no choice of branch needed for
the logarithmic derivative. All logs of positive numbers below are
natural.

## 1. Two finite traces

The two identities are
$$
 \boxed{\displaystyle
 \prod_{u\bmod N,\ u\ {\rm odd}}\sigma_u P_n(w)
  =\prod_{j=1}^n\prod_{q=1}^j
     (1+w^{2^{j-1}3^{n-q}})^{2^{n-j}3^q\binom{j-1}{q-1}} ,}       \tag{1}
$$
$$
 \boxed{\displaystyle
 3^{-n}\sum_{a=0}^{3^n-1} L_n^u(z+a)
       =\pi\,\mathbb E\cot\pi(z-uV_n)-\frac{\pi}{N}\cot(\pi z).}  \tag{2}
$$
Here $V_n$ is a real random variable obtained by n independent fair
affine branches of T applied to zero, with either branch allowed
at each step. In particular (2) has no inverse-tree condition. These
are two root-of-unity operations of different orders. This construction
uses the principle in [Lichtman §§2–3][L] of comparing readings of one
object through different power maps. There is no transfer of his
finite-field estimates assumed here.

For (1) group $x=2^{n-j}t$ with t odd, $1\le t<2^j$. Then
$q_x=Q_j(t)$, since T first removes $n-j$ powers of two. There are
$\binom{j-1}{q-1}$ such t with count q by the parity bijection. The
orbit of $\zeta_N^x$ runs through the primitive $2^j$-th roots with
multiplicity $2^{n-j}$. This proves (1). The corresponding sum of
the derivatives is
$$
    \sum_{u\bmod N,\ u\ {\rm odd}} L_n^u(z)
     =-\frac{\pi}2\sum_{j=1}^n\sum_{q=1}^j
             \binom{j-1}{q-1}\tan(\pi 2^{j-1}z/3^q).
$$
For (2), direct differentiation gives
$$
 L_n^u(z)=\frac\pi N\sum_{x=1}^{N-1}
                     \cot\pi(ux/N+z/3^{q_x}).                     \tag{3}
$$
Averaging the summand over a gives $\cot\pi(3^{q_x}ux/N+z)$ by
cotangent multiplication. Adjoin $x=0$ and use the parity bijection
again. Indeed $T^nx=3^{q_x}x/N+V_n$ when $V_n$ uses the same word,
so $3^{q_x}ux/N\equiv-uV_n\bmod 1$. Removing the zero term gives (2).

## 2. The effect of a small real displacement

For an odd positive b let $u=b^{-1}\bmod N$, and set
$A_n(x)=3^{Q_n(x)}/N$, $r_n(x)=A_n(x)x$. An exact formula is
$$
 -L_n^u(z)=\sum_{y\in\mathbb Z,\ N\nmid y}
             \frac1y\frac{bz}{r_n(by)+bz}.                        \tag{4}
$$
Indeed in (3) permute the nonzero residues by $y=ux$, subtract
the value zero at $z=0$ and use the partial fractions of cotangent
on each residue. The resulting differences converge absolutely.
If $x<0$, then $T^nx\le-1$ and $r_n(x)\le T^nx$ because the affine
intercept is nonnegative. Hence for $b|z|<1/2$ the negative terms
with $-N<y<0$ are $O(nb|z|)$ in absolute sum. All $|y|\ge N$
contribute $O(|z|)$ by $|r_n(by)|\ge b|y|/N$. In particular for
real $0<z<1/(2b)$ both signs in (4) contribute positively.

Write
$$
 \nu=\log 2-\tfrac12\log3,\qquad
 \nu_C=\log2-(H_C/P_C)\log3
$$
for a positive cycle C of least shortcut period $P_C$ with $H_C$
odd departures. Multiplication around C gives
$$
 P_C\nu_C=\sum_{x\in C,\ x\ {\rm odd}}\log(1+1/(3x))>0.
$$
Thus for each $a>0$ only finitely many cycles can have $\nu_C\ge a$,
since their smallest members are bounded. We have $\nu_C=\nu$ for
$C=\{1,2\}$. For all other cycles every odd state is at least three,
so $2^{P_C}\le (10/3)^{H_C}$ and
$$
 \nu_C\le\nu_*:=\log2-\frac{(\log2)(\log3)}{\log(10/3)}<\nu.
$$
Let $d_C$ denote the ordinary density of positive starts entering C.

**Profile.** Suppose $\log b_n/n\to\lambda\ge0$, $b_n$ positive odd,
with part outside a fixed finite set of primes $\exp(o(n))$. Suppose
$|z_n|=\exp(-cn+o(n))$, $\Re z_n\ge0$ and $c>\lambda$. Then
$$
 \boxed{\displaystyle
 -\lim_{n\to\infty}\frac{L_n^{b_n^{-1}}(z_n)}n
 =\sum_C d_C\left[\nu\left(1-\frac{c-\lambda}{\nu_C}\right)
                    -\lambda\right]_+ .}                         \tag{5}
$$
Here $[t]_+=\max(t,0)$. The inverse label always refers to the
dyadic modulus at date n. The right side has finite support in C.
For example $b_n=3^{\lfloor\lambda n/\log 3\rfloor}$ is allowed.
The assertion for $b_n=1$ needs only the first-visit input in §3.
For varying $b_n$ we use the stronger written one-start progression
law in [PR 237, AFFINE §1][A], with all its dependencies including
Subspace Theorem arguments. These inputs are source-qualified,
with no assertion of Lean verification.

## 3. Counting the first visits

Fix once and for all a target $v_C\in C$ on each cycle, and write
$\tau_C(x)$ for its first visit date, infinite on a miss. For every
positive x the identity
$$
 r_n(x)=T^nx\exp\left(-\sum_{i<n,\ T^ix\ {\rm odd}}
                                   \log(1+1/(3T^ix))\right)
$$
follows by multiplication. The sum during a simple segment of one
trajectory is absolutely bounded by a universal constant. Here is
an elementary argument from [PR 237, TRACE §3][T]. In the octave
$[2^l,2^{l+1})$ at most $3^l2^{-3l/5}$ inputs have $Q_l>3l/5$
by summing $2^{Q_l}$ over a parity period. For the others the images
at time l are at most $2\cdot3^{3l/5}+(3/2)^l$. These images are
distinct among the states of the segment except for at most l states
at its end. Both counts are $O(2^{.99l})$, so summing reciprocals
gives the bound. The same argument applies to one simple lap.

Thus if no periodic target has been visited by n, $r_n(x)\gg1$.
If $\tau=\tau_C(x)\le n$, extract complete laps after $\tau$ and
estimate the remainder by the same bound. Then
$$
 r_n(x)\asymp T^nx\exp(-\nu_C(n-\tau)),                           \tag{6}
$$
with absolute constants. The first part of the path through its first
visit to the chosen target is simple even if it enters C elsewhere.

Now take $b_n=1$, $|z_n|=\exp(-cn)$, $c>0$ fixed. On the right
half-plane $|z/(r+z)|\le\min(1,|z|/r)$ for $r>0$. By (6), all
positive terms of (4) with $y<N$ and no reached target or with
$\nu_C\le c/2$ have total $O(ne^{-cn/2})$. For each of the remaining
finitely many C put $m_C=(1-c/\nu_C)n$. With $\tau\le n$ we have
$$
  \left|\frac{z_n}{r_n(y)+z_n}-\mathbf1_{\tau\le m_C}\right|
                    \ll_C \exp(-\nu_C|\tau-m_C|).
$$
Here $T^ny$ ranges over the fixed finite cycle. By [PR 237, FIRST
§4][F] the sum of $1/y$ over all positive starts with first visit to
$v_C$ at t tends to $\nu d_C$, so it is bounded for all t. Also
$\tau\le m_C$ implies $y\le2^{m_C}v_C<N$ eventually since every
step is at least halving. The geometric error is summable and (4)
now yields the sharper comparison
$$
 -L_n^1(z_n)=\sum_{C:\nu_C>c}
                 \sum_{y>0:\tau_C(y)\le (1-c/\nu_C)n}\frac1y+O_c(1).
                                                                    \tag{7}
$$
A term at $m_C=0$ costs only a bounded amount. Dividing by n proves
(5) in this case. For $|z_n|=\exp(-cn+o(n))$ use
$c_n=-\log |z_n|/n$ for the same proof with the fixed finite set
$\nu_C>c/3$. First-visit dates in an additional $o(n)$ window cost
$o(n)$ in harmonic measure.

## 4. The inverse conjugates

For variable $b=b_n$ the negative and remote terms in (4) still cost
$o(1)$, since $b_n|z_n|=\exp(-(c-\lambda)n+o(n))$. Exactly as in
§3 retain only $\nu_C>(c-\lambda)/2$. Split $1\le y<N$ into dyadic
octaves $[2^j,2^{j+1})$. For any sequence $j=j_n$ with
$j\log2/n\to u\in(0,\log2)$, [AFFINE §1][A] gives, on this octave,
$$
 \Pr(\tau_C(b_ny)<\infty)\to d_C,\qquad
 \Pr\left(\tau_C(b_ny)<\infty,\quad
     |\tau_C(b_ny)/n-(\lambda+u)/\nu|>\epsilon\right)\to0
$$
for each $\epsilon>0$. Indeed take $a=b_n$, positive slope one and
$V=2^j$. Then $\log a/\log V\to\lambda/u$, the part outside the
fixed prime set is $V^{o(1)}$, and the time normalization there has
center $\log(aV)/\nu$ with width $O(\sqrt{\log(aV)})$. The same
conclusions hold with probabilities proportional to $1/y$. To see
this apply the same input on every fixed positive-fraction subinterval
and approximate $2^j/y$ by step functions.

By (6), except at the single value
$$
                     u_C=\nu(1-(c-\lambda)/\nu_C)-\lambda,
$$
the octave contribution of C tends to $(\log 2)d_C\mathbf1_{u<u_C}$.
Here starts with $\tau>n$ have no retained contribution. For the
others $|(b_n z_n)/(r_n(b_ny)+b_n z_n)|\le1$, and this fraction
itself tends to one or zero away from an arbitrarily narrow transition
in $\tau/n$. The transition is below 1, since $c>\lambda$. To sum,
view the octave contributions as step functions constant on
$[j\log2/n,(j+1)\log2/n)$. They are uniformly bounded by the harmonic
sum on an octave. Bounded convergence applies away from the finite
list of exceptional u and the endpoints. Since $u_C<\log2$ this gives
(5).

## 5. A complete-orbit test and a remaining lower bound

Let $0\le\lambda<\nu$ and choose
$$
              \lambda+(1-\lambda/\nu)\nu_*<c<\nu.
$$
Then every term except the standard one vanishes in (5) and
$$
  -L_n^{b_n^{-1}}(z_n)/n\longrightarrow(\nu-c)d_{\{1,2\}}.       \tag{8}
$$
Consequently for any one such choice the full positive conjecture
is equivalent to
$$
    \limsup_n\left(-\frac1n\Re L_n^{b_n^{-1}}(i e^{-cn})\right)
                                                    \ge\nu-c.
$$
Here we use the positive logarithmic density of the basin of any
single failure, by [PR 237, TAO (2)][B] applied to its first odd
successor if necessary. At this argument the average real part over
**all** odd u is zero, exactly, by (1).

More quantitatively, fix $\lambda_0<\nu$ and c satisfying the strict
inequalities above at $\lambda_0$, with $\lambda_0\ge0$. Then (8)
holds uniformly for all odd $1\le b\le e^{\lambda_0 n}$ whose part
outside a fixed finite set of primes is at most $\exp(\epsilon_n n)$,
for any $\epsilon_n\to0$ with $\epsilon_n\ge0$. Otherwise extract a
subsequence with $\log b/n$ convergent and apply (5). Taking all
$b\le\exp(o(n))$ is a special case. These are sparse subsets of the
dyadic group and there is no implication here from the complete
trace to the requisite one-sided estimate on those subsets.

## Finite check

[check_conjugates.py](check_conjugates.py) evaluates (1)–(3) in prime fields
for depths 1 through 6. At each depth it checks one value of w away from
the poles, all odd conjugates, all ternary shifts and the full norm.
The 63 trit traces and six norms agree. This tests the identities and
does not check any asymptotic statement.

[L]: https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf
[A]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/meetings/AFFINE.md
[F]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/FIRST.md
[T]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/poles/TRACE.md
[B]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/TAO.md
