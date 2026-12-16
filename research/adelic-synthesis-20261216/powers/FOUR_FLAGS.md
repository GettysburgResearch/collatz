# A degree-four spectral test for each Collatz arc

**Proposed conditional written result.** This uses the December 14 OpenAI
[absolute spectral height theorem for nonrational marks][W] and its
[isolated layers][J]. I have not independently verified those theorems.
The idea is to alter the dihedral cover in [Beal, sections 3–5][B] so
that the first-order losses single out **simple primes**, as in the
[powerful progressions paper][M]. The estimate here has an explicit
small additive constant and applies to individual paths. This is not
a proof of Collatz.

All logs are natural. Put
$$
 P(z)=\prod_{p\parallel z}p,\qquad
 d=2(\sqrt2-1),\qquad e=2(2^{1/4}-1).
$$

**Theorem.** Suppose $0<B<C$ are coprime integers,
$v_3(B)=b\ge1$, $v_2(C)=a\ge4$. Write $W=C-B$. Then
$$
 \boxed{\log P\left(\frac{B}{3^b}\frac{C}{2^a} W\right)
   >d b\log 3+e a\log 2-\log C-5.}                         \tag{1}
$$
In particular for $2^a>3^b$, $a\ge4$, the product of the simple prime
factors of $2^a-3^b$ exceeds
$\exp(-5)3^{(d+e-1)b}(2^a/3^b)^{e-1}$. The exponent $d+e-1$ is
greater than 0.2068. This is useful near the critical clock, even though
there need not be any common factor of two adjacent states.

## The arc application

For any $q\ge4$ successive odd departures from $x=x_0$ to $y=x_q$, write
$$
 2^{g_i}x_{i+1}=3x_i+1,\quad
 t_i=\sum_{j<i}g_j,\quad a=t_q,\quad
 M=\sum_{i<q}3^{q-i-1}2^{t_i}=2^a y-3^q x .
$$
Let $h=\gcd(x,y)$, $x'=x/h$, $y'=y/h$, $W=M/h$, $u=v_3(x')$,
$X=x'/3^u$. Since y is prime to 6, $B=3^q x'$ and $C=2^a y'$
satisfy (1), with $b=q+u$. The three numbers $X,y',W$ are pairwise
coprime and prime to six. Thus
$$
 \log P(X)+\log P(y')+\log P(W)
   >d(q+u)\log3+e a\log2-\log(2^a y')-5.                     \tag{2}
$$
This detects primes occurring **exactly once in the reduced factors**.
It does not say they occur once in the original factors after h is restored.

On an escaping odd path from a fixed x, every state is distinct. Hence
$$
  \log(2^a y')=q\log3+\log x'+\sum_{i<q}\log(1+1/(3x_i))
       \le q\log3+\log x+\tfrac13(1+\log q).
$$
Using $a\ge q$ and $P(X)\le x$, every such prefix obeys
$$
  \boxed{\log\big(P(y')P(W)\big)>
     0.0738 q-2\log x-\tfrac13(1+\log q)-5.}                 \tag{3}
$$
Indeed $(d-1)\log3+e\log2>0.0738$. If $\log y=o(q)$ along a
subsequence then $a\log2=q\log3+o(q)$ and along it
$$
  \log P(W)\ge (d+e-1)q\log3-o(q).
$$
For an odd period q, use $y=x$, $h=x$ and $W=2^a-3^q$ directly in
(1). If the minimum state is s then $0<a\log2-q\log3\le q/(3s)$.
Consequently $\log P(W)>(d+e-1)q\log3-(1-e)q/(3s)-5$ for $q\ge4$.

Asymptotically a sharp abc estimate would give stronger exponents in
these applications, with its own threshold. Formula (2) uses the
spectral comparison directly, retaining the constant 5.

## The cover and the global height

Use all four roots
$$
 V=\pm\sqrt{W/B}\ \pm\sqrt{-C/B},\qquad
              B(V^2-1)^2=-4CV^2,
$$
with signs independent. The two signs in this expression give four
distinct nonreal marks $[1:V]$, so unrestricted flag weights are
permitted. Take a common finite Galois extension containing the roots,
the Euclidean metric, and average the four applications of [W]. This
averaging avoids any need for irreducibility.

All four complex moduli are one of $R,1/R$, each twice, with
$R+1/R=2\sqrt{C/B}$. The mean archimedean term is
$\tfrac12\log2+\tfrac14\log(C/B)$. At finite places write
$v(p)=1$. Away from B every root is a unit by the monic equation with
constant term one. At $p\mid B$ the equation implies
$v(V)=\pm v_p(B)/2$ since $p$ is odd, and each value occurs twice
by inversion. The mean finite height is $\tfrac14\log B$. Therefore
$$
           \overline h=\tfrac14\log C+\tfrac12\log2.          \tag{4}
$$

## One interval of two layers

Use order two on $[1,2)$, zero elsewhere. Its order mass
$\int a(u)\,du/u^2$ is one. No two tested frequencies differ by a
positive power of any prime. Both scalar contacts and joint corrections
are zero. By the [archimedean forms][A], the constant mark contributes
at most
$$
 \tfrac12(C_P+D_P)
 \le \tfrac12(2\log2-\gamma-\log(2\pi)+1/4)<-0.389.
$$
Indeed in reciprocal frequency the positive reflection integral is at
most the area $1/4$ of $[1/2,1]^2$, since its kernel is at most one.

Here and below local gains are measured in units of $\log p$. With
a primitive row $\alpha+t\beta$ in an integral unimodular flag basis,
suppose $v(t)\ge c$, $v(\partial t)\ge c-r$ with $c,r\ge0$.
For flag height S the isolated two-layer gain net of flag cost at
weight $w\log p$ is at least
$$
 \int_1^2 \min(uw,c-r,2c-uw)\frac{du}{u^2}-w S.
$$
All our flag heights are nonnegative, so the cap in [W] has no effect.
Taking $w=c\exp(-S/2)/\sqrt2$, for $0\le S\le\log2$ this is at least
$$
                 c(\sqrt2\exp(-S/2)-1)-r/2.                 \tag{5}
$$
For $r=0$ integrate the two lines meeting at
$u=\sqrt2\exp(S/2)$, with the zero weight case immediate. For $r>0$
the integrand before the measure drops by at most r.
At $c=0$ this simply reads $-r/2$.

## Local entries

Use the [first-order coefficient rules][F] for Fontaine's bracket
discrepancy, especially the product rule with compatible brackets,
integrality of the polynomial rule up to integral error, and the
tame estimate. A nonpositive lower bound for
$v(\partial\log t)$ is independent of bracket choices.

* At 3 take $t=V$ or $1/V$ of valuation $b/2$, at a coordinate flag of
  height zero. The field generated by the square roots is tame at
  every odd prime. Thus $v(\partial t)\ge b/2-1$. Formula (5) gives
  $(\sqrt2-1)b/2-1/2$.
* At 2 write $V=z+\epsilon R_0$ with $z^2=-C/B$,
  $R_0^2=1+z^2$, $\epsilon=\pm1$. As $a\ge4$ there is a square root
  $R_0$ in $\mathbb Q_2$ congruent to one modulo four, and
  $v(R_0-1)=a-1$. Take $t=V-\epsilon=z+\epsilon(R_0-1)$ at flag
  $(1,\epsilon)$ of height $\tfrac12\log2$. Then $v(t)=a/2$.
  For the derivative, $v(\partial\log z)\ge-2$ by doubling and using
  the unramified estimate on $z^2$. A direct additive rule only
  holds modulo integral error, which alone would lose positive depth.
  To preserve it put $u=(R_0-1)/z$, of valuation $a/2-1$. Then
  $v(\partial\log u)\ge-2$ by the quotient rule for compatible
  brackets. The polynomial rule gives
  $v(\partial(1+\epsilon u))\ge\min(0,a/2-3)\ge-1$.
  Since this factor is a unit, the factorization
  $t=z(1+\epsilon u)$ gives $v(\partial t)\ge a/2-2$.
  Formula (5) now gives $(2^{1/4}-1)a/2-1$.
* For $p\ge5$ use zero weight. The contribution is at least $-1/4$
  if $p\parallel BCW$, and at least zero otherwise. Indeed for
  $p\mid B$ the same coordinate as at 3 has valuation $v_p(B)/2$.
  For $p\nmid B$ use $t=V$ in the coordinate chart. Each square
  root is an unramified unit or has valuation $m/2$ for the order m
  in C or W. The tame estimate gives coefficient valuation at least
  $m/2-1$ for the latter. Addition preserves the minimum of zero
  and the two bounds by the polynomial rule. Thus only simple primes
  can have a negative coefficient valuation, and then it is at least
  $-1/2$. Use (5) with $c=0$.

Insert the three bounds in [W], use (4) and multiply by four. The
constant charged is at most $4(1.5\log2+0.5\log3-0.389)<5$,
which proves (1).

[W]: https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Absolute-spectral-height-inequalities-on-the-projective-line-December-14-2026/build/main.tex#L1580-L1598
[J]: https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Absolute-spectral-height-inequalities-on-the-projective-line-December-14-2026/build/main.tex#L1113-L1180
[A]: https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Absolute-spectral-height-inequalities-on-the-projective-line-December-14-2026/build/main.tex#L807-L862
[F]: https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Beals-conjecture-and-primes-of-order-three-December-14-2026/build/main.tex#L1516-L1560
[B]: https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Beals-conjecture-and-primes-of-order-three-December-14-2026/build/main.tex#L711-L1340
[M]: https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/The-Erdos-Mollin-Walsh-conjecture-and-gaps-in-powerful-progressions-December-14-2026/build/main.tex#L231-L324
