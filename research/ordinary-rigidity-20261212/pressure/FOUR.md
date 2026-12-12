# One fixed target with positive weights

**Proposed written theorem.** The map throughout is the shortcut T.
Put
\[
  c_n=\sum_{\substack{1\le x\le4\cdot2^n\\T^n x=4}}\frac1x,
 \qquad \nu=\log2-\tfrac12\log3 .
\]
There are no other positive n-step parents. Then
\[
 \boxed{\quad\sum_{n\ge0}|c_{n+1}-c_n|<\infty,\qquad
         c_n\to c=\nu d_1 .\quad}                                   \tag{1}
\]
Here \(d_1\) is the logarithmic density of the class visiting 1.
Thus full Collatz is equivalent to \(\limsup c_n\ge\nu\).
This uses one fixed nonperiodic target, no time average and positive
weights. We also obtain quantitative information in the reverse
direction. The [rate theorem](LATE.md) shows how a one-sided
lower bound with a rate controls the worst actual delays and the
entire tail variation. We do not establish the required lower bound.

Compare the [one-date parity criterion](ONECLOCK.md) and the
[unweighted increment theorem](../ramanujan/HARDY.md). We use
the same trit comparison and fixed-target visiting input described
in [the formal guide](FORMAL.md). The visiting input is used for
the implication from density one to every integer. The convergence
in (1) itself uses only the comparison. There are earlier results on
the density and first-passage clocks of inverse trees. The point
here is a summable bound for the changes in the positive reciprocal
mass, uniform over **arbitrary selections of dates**, with a converse
quantitative use of the scalar deficit.

## 1. A positive target from a signed discrepancy

Let \(a(x)=1/x\) on the positive integers, let P sum over the
ordinary one-step parents, and let
\[
   b(x)=Pa(x)-a(x)=
   \frac{3\mathbf1_{x\equiv2\ (3)}}{2x-1}-\frac1{2x}.
\]
The parents of 1 and 2 together give exactly \(1,2,4\), once
each. Therefore, writing \(B(A)=\sum_{x\in A}b(x)\) in increasing
order and \(G_n=\{x>0:T^n x\in\{1,2\}\}\),
\[
 \begin{split}
 B(G_n)&=(P^n b)(1)+(P^n b)(2)=(P^n a)(4)=c_n,\\
 c_{n+1}-c_n&=(P^n b)(4)=B(\{x:T^n x=4\}).                         \tag{2}
 \end{split}
\]
Write \(\tau(x)=n\) when \(T^n x=4\). Such n is unique since
\(4\to2\to1\to2\). Set \(\tau(1)=\tau(2)=-1\) and \(\tau(x)=\infty\)
on the set E missing 1. Then \(G_n=\{\tau<n\}\).

## 2. Summing all delayed errors at once

For **every** function F on the possible values of \(\tau\) bounded
by one in modulus, every \(X\ge2\) and every fixed \(A>0\),
\[
       \left|\sum_{x>X} b(x)F(\tau(x))\right|
                    \ll_A(1+\log X)^{-A}.                          \tag{3}
\]
The same bound holds if the sum stops at any larger finite cutoff.
Indeed on \(2^j<x\le2^{j+1}\) take \(m=\lceil j/3\rceil\).
For all sufficiently large j every state through m is above 4,
by \(T^i x\ge x/2^i\). Hence \(F(\tau(x))\) on that octave is
a bounded test of \(T^m x\). For an interval of length \(H\)
within the octave use [PR225, progression laws (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md)
at modulus three with logarithmic exponent \(A+2\) when
\(H\ge2^{j/2}\), and the trivial bound otherwise. The former
gives the signed trit test as in [FORMAL](FORMAL.md), since
\(m\ge\lfloor(\log_2 H)/4\rfloor\). Partial summation gives
\(O_A(j^{-A-2}+2^{-j/2})\) on each partial octave. Sum over j.
The fixed exponent 2 in the Lean input also suffices for (1),
giving an inverse first power in (3).

By duality on the countable set of labels, the vectors
\[
   \left(\sum_{x\le X:\tau(x)=k} b(x)\right)_{k=-1,0,1,\ldots,\infty}
\]
converge in sum norm. Their coordinates indexed by finite nonnegative dates tend to
\(c_{k+1}-c_k\) by (2), and the initial coordinate equals \(1/4=c_0\).
This proves absolute summability of the differences and the identity
\(c=B(E^c)\). Also \(B(\mathbb N_{>0})=\nu\). In fact for any
invariant class D, with \(H_D(Y)=\sum_{x\le Y,x\in D}1/x\),
the [flux formula](CHARGE.md) gives
\[
    2B(D\cap[1,3Y])=2H_D(2Y)-H_D(Y)-H_D(3Y)+O(1/Y).
\]
Integrate against \(dY/Y\) from 1 to R. On the right, shifting
the integration bounds gives \(2\nu H_D(R)+O(1)\), since
\(H_D(uR)=H_D(R)+O(1)\) for each fixed \(u>0\).
Apply this first to the full set and then to \(E^c\). The latter
limit exists by the sum norm convergence. This proves (1).
If E is nonempty it has positive lower density by the visiting
bound, so \(c<\nu\).

## 3. A finite comparison and a separate product version

The value \(\nu\) can be replaced in the upper-limit test by
\(\sum_{x\le n} b(x)\). This is the formulation of the test in
[AtFour.lean](AtFour.lean). The finite comparison there takes a
large fixed X and then a sufficiently late n. On \(x\le X\),
membership in \(G_n\) has stabilized. On the remaining sources,
use the uniform trit estimate directly with test set \(\{1,2\}\)
at date n. The proof needs no rate of stabilization and no analytic
integration. [Variation.lean](Variation.lean)
proves the bounded variation assertion, in the form of one uniform
bound for the sum of absolute differences over **every finite set**
of dates. Its only hypothesis is HighSources.Progression.
[LimitFour.lean](LimitFour.lean) additionally proves actual convergence,
the limiting deficit formula, and the equivalence using the explicit
real logarithms. It evaluates the seed along multiples of three by
the exact flux formula and the harmonic-number asymptotic.
[LogDensity.lean](LogDensity.lean) proves the identification with
logarithmic density by a second, discrete argument below. The arbitrary
logarithmic rates and the polynomial conclusions are written arguments.

For a further equivalent analytic test define the polynomials
\[
       p_n(z)=\prod_{T^n x=4,\ x>0}(1-z/x).
\]
They converge locally uniformly on the complex plane to
\(\exp(-cz)\). Indeed every fixed positive integer occurs at
most once among all the zero sets. The least zero thus tends to
infinity. On any fixed disk, the logarithm after subtracting
\(-c_nz\) is eventually \(O_R(\sum_{T^n x=4}x^{-2})\).
These errors are summable in n. In particular the full conjecture
is equivalent to \(\liminf p_n(1)\le\sqrt3/2\).

## 4. A discrete proof of the density formula

For an invariant class $D$, suppose $B(D\cap[1,n])\to w$. Let
$H_D(n)$ and $H(n)$ be the reciprocal sums over D and over all
positive integers up to n. For real u and v with $uw+v\nu<0$,
put $f(n)=uH_D(n)+vH(n)$. By the exact flux identity, for some
$\delta>0$ and all large n,

$$
  2 f(2n)+3\delta\le f(n)+f(3n).
$$

The changes in f in one step tend to zero. On any interval
$[x,2x]$ with positive x, the oscillation is at most $|u|+|v|$.

Suppose that f is unbounded above. Take a sufficiently late record
x, meaning that $f(i)\le f(x)$ for all $i\le x$. Initially set $k=0$.
We maintain the stronger bound $f(i)+k\delta\le f(x)$ for all
$i\le\lceil x/2\rceil$. Put $n=\lceil x/2\rceil$. The one-step
estimate gives $f(2n)\ge f(x)-\delta$. Therefore

$$
  f(3n)\ge f(x)+(k+1)\delta.
$$

Choose y maximizing f through $3n$. It satisfies $x<y\le 2x$.
In particular $\lceil y/2\rceil\le x$, so the record property of x
proves the stronger bound at y with $k+1$. Iteration contradicts
the bound on the oscillation in an octave. Thus f is bounded above.

For $a>w/\nu$ use $(u,v)=(1,-a)$ and for $a<w/\nu$ use
$(u,v)=(-1,a)$. Since $H(n)\to\infty$, the ratio $H_D(n)/H(n)$
tends to $w/\nu$. Apply this to the starts missing one, with
$w=\nu-c$ from [LimitFour.deficit](LimitFour.lean). Taking the
complement gives [LogDensity.basin](LogDensity.lean). The visiting
bound is absent throughout this proof.
