# Strict convexity at fourfold spread

**PROPOSED.** Consider a primitive cycle of distinct positive odd integers for
\(2^{a_i}x_{i+1}=3x_i+1\), with \(a_i\ge1\). Write \(s=\min x_i\),
\(p\) for the odd period, and \(A=\sum a_i\). Assume every \(x_i<4s\).
For sufficiently large \(s\), the sorted significands in \([2s,4s)\) are
**strictly convex**, including the comparison of the last gap with twice
the first gap. This is a shape restriction on a possible cycle. Its proof
uses both sides of the cut.

The obstruction in PR 229 at the boundary of its
fixed-ratio theorem motivates this question. The specific comparison is
with `descent/PREFIX_SPREAD.md` and `descent/SEAM.md` under
`research/pursuit-20261211/` at
`735897e4fb16f4d3f71b384c94b79c97a8bb320c`. No result in those notes
is required here.

## Rank rotation

For each odd member \(x\) take \(Y=cx\) in \([2s,4s)\) with
\(c\in\{1,2\}\). These labels are distinct since the odd part recovers
\(x\). Order them \(Y_0<\cdots<Y_{p-1}\), writing \(c_r\) for their
tags. Thus \(Y_0=2s\), \(c_0=2\), and

\[
 c_r=1\ \Longrightarrow\ Y_r\equiv1\pmod2,\qquad
 c_r=2\ \Longrightarrow\ Y_r\equiv2\pmod4 .
\]

For \(r\ge0\) extend both arrays by \(Y_{r+p}=2Y_r\),
\(c_{r+p}=2c_r\). On \(0\le r<p\), the successor has folded label
\((3Y_r+c_r)/2^{b_r}\) for an integer \(b_r\). The range forces
\(b_r\in\{1,2\}\). Their sum equals \(A\) by cancellation of tag
exponents around the cycle.

The numerators \(3Y_r+c_r\) increase strictly and the last is smaller
than twice the first. Thus the labels with \(b_r=2\) form a final
segment of length \(e=A-p\), their images lie below all images with
\(b_r=1\), and within each segment order is preserved. So the successor
permutation is \(\sigma r=(r+e)\bmod p\), transitive by primitivity.
For \(p>1\), \(0<e<p\) and \(\gcd(e,p)=1\). The lift satisfies the
exact equation

\[
                  2Y_{r+e}=3Y_r+c_r\qquad (r\ge0).
\]

The rank rotation alone also works when all \(x_i<8s\), using
\([4s,8s)\) and tags \(1,2,4\). Numerators then increase weakly, and
equal numerators would contradict injectivity of the successor on a
primitive cycle. The remainder of this note uses the two-tag hypothesis.

## Finite theorem

Set \(D_r=Y_{r+1}-Y_r\), \(L_r=D_{r+1}-D_r\), and
\(H_r=c_{r+2}-2c_{r+1}+c_r\). Suppose \(p>1\) and there is an integer
\(m\ge0\) with

\[
    D_{e-1}<2^m,\qquad
    2\le te\bmod p\le p-2\quad(1\le t\le m+1).
    \tag{1}
\]

Then \(L_r>0\) for every \(0\le r<p\).

**Proof.** For \(r<p\), put \(b_r=1+\mathbf1_{r+e\ge p}\).
Taking differences on the lift gives

\[
 2^{b_r}D_{\sigma r}=3D_r+c_{r+1}-c_r,\qquad
 2^{b_r}L_{\sigma r}=3L_r+H_r .
 \tag{2}
\]

At least one \(L_r\) is positive since \(\sum_{r<p}L_r=D_0>0\).
For \(r\le p-3\) we have \(|H_r|\le2\), so a nonzero \(L_r\)
keeps its sign under \(\sigma\). The two exceptional indices both
have \(b_r=2\) by (1), and their errors obey

\[
 1\le H_{p-2}\le4,\qquad -5\le H_{p-1}\le-2 .
\]

In particular the only transition from positive to nonpositive is from
\(p-1\), landing at zero at \(e-1\). The only transition from negative
to nonnegative is from \(p-2\), landing at zero at \(e-2\).
Here divisibility by 4 in (2) rules out jumping across zero.

If the conclusion fails, the first transition occurs by transitivity.
Consider the consecutive labels at offsets \(-2,-1,0,1\) about center
\(q=e\). At each of the next \(m\) steps the center changes to
\(q'=\sigma q\), and (1) keeps both packets within the original sorted
list. All four updates use the same denominator. Indeed
\(2\le q'\le p-2\) implies adding the offsets to \(q+e\) does not
change which side of \(p\) it is on.

* If some \(L_r<0\), both transitions occur. The four labels about
  \(e\) are an arithmetic progression. Its difference is even, since
  four consecutive terms of odd difference include a multiple of 4.
  All four tags are therefore equal. The common update preserves the
  progression, so this applies at each step.
* Otherwise \(L_r\ge0\) throughout and the last three labels of the
  packet form a progression. For a progression of three labels with
  tags in \(\{1,2\}\), the tag pattern \((2,1,2)\) is impossible
  modulo 4. Hence \(H_{q-1}\ne2\). Equation (2) makes this tag
  difference even and nonnegative, so it is zero. The three tags
  coincide and the progression persists.

In both cases \(2^{b_{q-1}}D_{q'-1}=3D_{q-1}\). Iteration forces
\(2^m\mid D_{e-1}\), contradicting (1) and positivity. ∎

The standard-library Lean file `Orbit12Order.lean` proves this finite
implication in `Orbit12.Order.strict_convexity` from `Deck`, which
specifies the rising lift, the tag rule, the transitive rotation, the
lifted equation and (1). The elementary folding argument and the
asymptotic application below are on paper.

## Why the finite hypothesis holds for large minima

This step is **SOURCE-QUALIFIED** by the lower bound for a nonzero linear
form in two logarithms. One may use the Baker–Wüstholz bound in
[Beukers, Theorem 5.2.3](https://webspace.science.uu.nl/~beuke106/diophantine/LinearForms.pdf#page=2).
With \(\gamma=\log_2 3\) it gives constants \(C,c>0\) such that
\(\|t\gamma\|\ge c t^{-C}\) for every integer \(t\ge1\). Indeed,
use \(t\log 3-u\log 2\) with \(u\) the nearest integer to
\(t\gamma\). It is nonzero by unique factorization and the
coefficients have size \(O(t)\).

The cycle product gives

\[
   0< A/p-\gamma
     =\frac1p\sum_{i<p}\log_2(1+1/(3x_i))
     \le \frac{1}{3s\log 2} .
\]

Applying the lower bound with \(t=p\) gives
\(p\gg s^{1/(C+1)}\), so in particular \(p>1\) eventually.
Choose \(m=\lceil\log_2(4s)\rceil\). The gap bound is immediate.
If a residue in (1) were \(0,1\) or \(p-1\) we would have

\[
   c t^{-C}\le\|t\gamma\|\le 1/p+t/(3s\log 2),
\]

which is impossible uniformly for \(1\le t\le m+1=O(\log s)\)
once \(s\) is large enough.

## Consequences and boundary

Every pair of equally long nonempty intervals in the lifted rank order
has strictly larger label difference for the interval starting farther
right. The neighboring gaps obey the deterministic rounding law

\[
  D_r=\left\lfloor\frac{2^{b_r}D_{\sigma r}+1}{3}\right\rfloor
          -\mathbf1_{r=p-1}.
\]

Indeed \(c_{r+1}-c_r\) lies in \([-1,1]\) except at the last gap,
where it equals 2 or 3. Also \(D_p=2D_0\) implies \(D_0\ge p\);
summing \(D_r\ge D_0+r\) gives \(4s\ge3p^2-p\).

**OPEN.** Excluding even the strictly convex cycles here still needs a
further obstruction. Three-term progression rigidity does not settle
arbitrary four-label sum coincidences. No spread bound for a general
cycle or conclusion about nonperiodic orbits is assumed or proved.
