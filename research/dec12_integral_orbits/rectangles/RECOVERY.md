# Geometric differences recover launches on a single rectangle

**PROPOSED, with the decoding inequality in Lean.** Work in odd
time, \(2^{a_i}x_{i+1}=3x_i+1\) with x positive odd and a positive.
All logarithms and entropies here use base two. Set \(\gamma=\log_2 3\).

Consider segments with distinct states, or one primitive lap of
a cycle. Let L tend to infinity, with length P and heights satisfying
\[
        P=2^{\eta L+o(L)},\quad \eta>0,\qquad
                   2^L\le x_i\le 2^{L+W},\quad W=o(L).             \tag{1}
\]
These conditions allow **unbounded height ratios**. Put
\(h_i=\lfloor\log_2 x_i\rfloor\). In the fourfold setting the
height tags can instead be taken to be the usual \(c_i\in\{1,2\}\)
with \(2s\le c_ix_i<4s\), s the minimum.

Choose an integer lag l and a nearest integer m to \(l\gamma\).
Write \(\lambda=3^l/2^m,\ b=-\log_2|\lambda-1|\). Suppose
\[
  \sqrt L+W=o(b),\quad b=o(L),\quad
   \limsup\frac{\log_2 l}{b}\le\rho<\infty,\qquad L=o(l).          \tag{2}
\]
Lags exist with \(\rho=1\). The conclusion holds for **every**
choice in (2). For a uniform launch I and each fixed \(u,v\ge1\),
\[
   \boxed{\displaystyle
     \liminf\frac{H((a_{I+t+jl})_{0\le t<u,\,0\le j<v})}{uv}
                         \ \ge\ \frac{\eta\gamma}{1+\rho}.}        \tag{3}
\]
Use launches with the displayed observations present, or read a
cycle cyclically. The same bound holds for h, and for c in the
fourfold setting. In fact \(\eta\) can be replaced by any lower
bound on the limiting normalized entropy of a uniform launch
**state**, with repeated states allowed under that version if
\(P=2^{\Omega(L)}\).

Thus for the fourfold problem the bound for suitable lags is
\(\eta\gamma/2\), or \(\gamma/6\) if the separate input
\(\eta\ge1/3\) is used. Compare
[PR 235, sparse packets](https://github.com/GettysburgResearch/collatz/blob/0d1e6079cc6b1f26e60fcf65512e3a5a75982846/research/orbit-arithmetic-20261212/curvature/SPARSE_PACKETS.md)
and
[PR 234, polynomial packets](https://github.com/GettysburgResearch/collatz/blob/a49b571b481b96d8d6a916c0f7ea9d2685dc9b96/research/integer-fibres-20261212/cycles/PolynomialPackets.md),
with bounds \(\eta\gamma/14\) and \(\eta\gamma/64\).
The new proof uses a single consecutive rectangle and a larger
modulus in each column. This lets us descend through the orders of
differencing using the size of the **next** difference as well.
The improvement concerns the long-lag construction. If l may grow
more slowly than L, there is a simpler bound \(\eta\gamma\) on
fourfold cycles by a sliding cover, see
[COMPONENTS §5](COMPONENTS.md#5-short-and-long-lags).
It needs neither a trit obstruction to polynomial interpolation nor
the strict convexity of ranks. The exponent-three input and its
source status are as in PR 235. No such input is required for (3).

## 1. Exact recovery from separated observations

Here is a finite fact proved in [Geometric.lean](Geometric.lean).
Let \(0<\delta=|\lambda-1|\le1\), \(Q>0,\ E\ge0\). Suppose
there are integers \(z_0,\ldots,z_k\) and rational parameters with
\[
 |Qz_j-d\lambda^j|\le E,\qquad 2^{k+1} E<Q\delta,\qquad
                      2|d|\delta^k\le Q .                         \tag{4}
\]
Then \(z_0=0\). If the first observation has no error, \(d=0\).

In fact for the forward difference \(\Delta\), the error in
\(Q\Delta^r z_0\) relative to \(d(\lambda-1)^r\) is at most
\(2^r E\). Whenever \(|d|\delta^r\le Q/2\) this forces the
integer difference to be zero. For \(r>0\) it follows that
\[
              |d|\delta^{r-1}\le 2^r E/\delta<Q/2.
\]
Start at k and descend. This is the entire decoding argument.
All needed accuracy in the data is specified in (4).

## 2. A rectangle that identifies the start

Choose
\[
 k=\left\lceil (L+W+3)/b\right\rceil,\qquad
 n=\left\lceil\frac{b+\log_2 l+6(W+k+\log_2 L+10)}{\gamma}
                                                     \right\rceil .
\]
Then \(k,n\to\infty,\ k=o(b),\ n=O(b)\), and the last date
\(kl+n\) is \(2^{o(L)}\). Write \(G_{rt}=\sum_{i=r}^{t-1}a_i\)
within a launch, starting at index zero. Record the following.

1. In columns \(0\le j\le k\), record the n gaps starting at \(jl\).
2. In each column record also the integer
   \(f_j=G_{0,jl}-jm\).

For all times in the experiment,
\[
 G_{rt}=\gamma(t-r)+\log_2(x_r/x_t)+O((t-r)2^{-L}).
\]
Thus \(|f_j|\le W+2\) since \(k|l\gamma-m|=o(1)\).
The second record costs \(O(k\log L)=o(L)\) bits.

If two launches give identical records, let \(d=x_0-x'_0\).
Equal n-gap words at column j give
\[
 2^{G_{jl,jl+n}}\mid x_{jl}-x'_{jl},\qquad
                  G_{jl,jl+n}\ge\gamma n-W-1,
\]
by the affine formula and coprimality with three. Therefore, even
when \(f_j\) is negative, we have
\[
       2^{f_j}(x_{jl}-x'_{jl})=Qz_j,\quad z_j\in\mathbb Z,\qquad
                    Q=2^{\lfloor\gamma n-2W-4\rfloor}.
\]
On the other hand
\[
 2^{f_j} x_{jl}= \lambda^j x_0
    \prod_{i<jl}(1+1/(3x_i))=\lambda^j x_0+O(2^W kl)
\]
because \(k2^{-b}=o(1)\). The same is true for the second
launch. This gives (4) with \(E=O(2^Wkl)\), since
\[
 \log_2(Q\delta)\ge\log_2 l+4W+6k+6\log_2 L+50,\qquad
                    |d|\delta^k\le1/8 .
\]
The first observation is exact. By §1 the two **starting states**
coincide. The dates therefore coincide when the states are distinct.

## 3. Fixed rectangles

The full gap array in §2 has entropy at least \(\eta L-o(L)\).
The finite segment loses only a fraction \(2^{-\Omega(L)}\) of
launches at its end. The same entropy argument works with an
entropy lower bound for the initial state because it is determined
by the two records, and taking off this short end changes its
entropy by \(o(1)\).

The height array of the same columns and \(n+1\) rows has this
lower bound too. Indeed, if \(v_i=\{\log_2 x_i\}\), the windings
\[
 w_i=\lfloor v_i+\gamma+\log_2(1+1/(3x_i))\rfloor,\qquad
                     a_i=w_i+h_i-h_{i+1}
\]
in each column have just \(O(n+1)\) possible strings. The partial
sums are floors of \(v_0+t\gamma\) with perturbations bounded by
\(O(n2^{-L})\). The cut points are separated by at least
\(2^{-O(n)}\), directly by \(3^t\ne 2^r\) for \(t>0\). So at most
one partial sum can be ambiguous and it changes at its own cut.
This gives at most a constant times \(n+1\) choices. With a
shifted origin for the logarithm the same proof works for c,
taking \(h_i=-\log_2 c_i\) after shifting by \(\log_2(2s)\).
The additional winding information across all columns is \(o(L)\).

Tile the big array by \(u\times v\) rectangles, also covering
the boundary with possibly overlapping rectangles of that same
shape. The number used is \((1+o(1))nk/(uv)\). Every one has
the same law on a cycle. On a segment the launch distributions
differ from the reference uniform distribution by total variation
at most \(O((kl+n)/P)\). The alphabet size per fixed rectangle is
polynomial in L, since \(a_i\le W+3\) and the heights vary by
at most \(W+1\) levels. Thus each entropy changes by \(o(1)\),
by conditioning on the common part. Subadditivity and
\[
           \limsup nk/L\le (1+\rho)/\gamma
\]
prove (3).

## 4. Choosing the lag

Take \(D=\sqrt{L(\sqrt L+W+1)}\) and apply pigeonholing at
\(\lfloor 2^D\rfloor\) to \(j\gamma\bmod1\). This gives an
\(l\le 2^D\) with \(b\ge D-O(1)\). The classical finite
Diophantine type \(\|l\gamma\|\gg l^{-C}\) follows from the
[Baker–Wüstholz bound cited in PR 229](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md).
It implies \(b=O(D)\) and \(\log l\gg D\), giving (2).
This is the only outside mathematical input for the choice of
lag. The proof conditional on (2) is elementary.

The conclusion excludes limiting tag patterns with too little
joint entropy along these shifts. It does not exclude all
positive-entropy laws, force a descent, or handle arbitrary
exponential changes of height on the physical path.
