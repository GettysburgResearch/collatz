# Angular correlations of a fine band

**Proposed written estimate.** Suppose \(f:\mathbb N_{>0}\to\mathbb C\)
has modulus at most one and \(f(Tx)=f(x)\) above a fixed bound, for
\(T(2x)=x,\ T(2x+1)=3x+2\). Write \(\gamma=\log_2 3\) and use
rotation \(R v=\{v+\gamma\}\) on the unit circle.

Fix a smooth compactly supported function \(\psi\) on the line with
integral zero. For large integer m, \(s=m+m^\delta+O(1)\), define
\[
 F(w)=f(\lfloor2^w\rfloor),\qquad
 G_m(v)=a(v)\int\psi(u) F(s-1+v+2^{-m}u)\,du,\qquad 0\le v<1 .
\]
Here a is of bounded variation with \(\sup |a|+\operatorname{Var}(a)\le C\).
All interval and circle measures are ordinary Lebesgue measures.
For \(c_k=\int_0^1 G_m(v)\overline{G_m(R^k v)}\,dv\) we claim
\[
 \begin{split}
       |c_k|&\le c_0\ll m^{-1/2+\delta},\\
 \frac1K\sum_{K\le k<2K}|c_k|
       &\ll \frac{m^{-\eta}}{\sqrt m\min(K,\sqrt m)}
             \quad(m^{1/8}\le K\le m^{3/4}) .                        \tag{1}
 \end{split}
\]
Here \(\eta>0\) is absolute and \(\delta>0\) is sufficiently small.
The first bound is the usual estimate for a local difference.
The point of the second is the **additional power saving** after
paying for the simultaneous survival of the two local pairs.
A consequence for all the lower frequencies as well is developed in
[SPECTRUM](SPECTRUM.md).

## 1. A short real average

We use the following estimate with \(1/2\le\lambda\le2\). Suppose
\(\mathcal L\) is a positive measure of mass at most one on this
interval satisfying \(\mathcal L(I)\le C(|I|+D)\) for all intervals I.
Let A and B be arbitrary functions of modulus at most one supported
in \([-10,10]\). Put \(P_e A(t)=\int\psi(u)A(t+eu)\,du\), with
\(0<e<1/10\). Then
\[
 \int\!\int_0^1 \left|\int_0^1 P_e A(t)
         \overline{P_{\lambda e}B(z+\lambda t)}\,dt\right| dz\,
                  d\mathcal L(\lambda)\ll (e^{1/2}+D)^{1/2}.           \tag{2}
\]
The measure need not have a density, and no regularity of either input
function is used. The shift z is needed. Averaging only over dilations
would permit functions oscillating periodically in the log coordinate.

For the proof square by Cauchy–Schwarz and enlarge the z integral of
the square to the line. With \(U={\bf1}_{[0,1]}P_e A\), Plancherel
bounds the result by
\[
 \int |\widehat B(\xi)|^2
     \int |\widehat\psi(-\lambda e\xi)|^2
               |\widehat U(\lambda\xi)|^2\,d\mathcal L(\lambda)\,d\xi .
\]
The sign in the first factor corresponds to the plus shift in \(P_e\).
At \(|\xi|\le e^{-1/2}\) the mean-zero factor is \(O(e^{1/2})\)
before squaring. Otherwise the pushforward of \(\mathcal L\) under
multiplication by \(\xi\) assigns \(O(e^{1/2}+D)\) to each unit
interval. The sum of the suprema of \(|\widehat U|^2\) on the integer
unit intervals is bounded absolutely in terms of \(\psi\), by the
one-dimensional Sobolev bound on each interval and
\(\|U\|_2+\|t U(t)\|_2=O(1)\). This proves (2).

For \(K\le k<2K\) use either of the values
\[
                  \lambda_k=3^k 2^{-\lfloor\gamma k\rfloor-p},
                         \qquad p=0,1 .
\]
The counting measure divided by K for fixed p satisfies this hypothesis
with \(D=O(K^{-\sigma})\), for an absolute \(0<\sigma<1\).
Indeed \(\|h\gamma\|\gg h^{-C}\) by the classical lower bound for
linear forms in logarithms of 2 and 3. Compare with a reduced rational
grid of denominator \(q\le\sqrt K\), \(q\gg K^{1/(2C)}\), as in
[the rotation estimate in DYADIC §5](../jets/DYADIC.md#5-a-rise-with-few-hot-sites).
The exponential coordinate on either branch has bounded inverse
derivative. No particular numerical value of \(\sigma\) is needed.

## 2. Local coordinates and finite records

Use \(b=\lceil10m^\delta\rceil,\ S=2^b,\ X=2^{s-1}\).
Write \(x=X2^v\). On a piece of the integral for \(c_k\), the physical
point for \(R^kv\) is \(y=\lambda_k x\), with p chosen so
\(X\le y<2X\). Split into the two pieces. Both \(a(v)\) and
\(a(R^k v)\) have bounded variation on each such interval.

Partition \([X,2X)\) **independently of k** into
\(N=\lceil 2^{2b}\rceil\) equal long intervals, with left endpoints
\(x_*\). Drop the at most two intervals touching a branch change, and
partition each remaining interval into full blocks \([Sv,S(v+1))\)
with integer v, dropping the two partial ends. Here and below we reuse
v as an integer block index. The loss is \(O(1/N+NS/X)\) in normalized
integrals. On each long interval replace the two a factors and the
logarithmic Jacobian by their values at the left endpoint. The
integrated error is \(O(1/N)\) by bounded variation. We only need an
upper bound after taking absolute values, so the remaining coefficients
cost a constant times \(1/N\) per long interval.

Within one block set \(x=Sv+St\), \(0\le t<1\), and use
\[
                 y=Sw+S(\theta+\lambda_k t),\quad
        w=\lfloor\lambda_k v\rfloor,\quad\theta=\{\lambda_k v\}.
\]
Take \(e=(\log 2)x_*2^{-m}/S\), where log denotes the natural logarithm.
We have \(2^{-2b}\ll e\ll2^{-b/2}\). Both angular integrals defining
the band can be written, up to \(O(1/N+2^{-m})\), as
\[
                 P_e A_v(t),\quad
                 P_{\lambda_k e} B_w(\theta+\lambda_k t),
\]
where \(A_v(r)=f(Sv+\lfloor Sr\rfloor)\) and
\(B_w(r)=f(Sw+\lfloor Sr\rfloor)\) on \([-10,10]\), zero elsewhere.
Indeed the true shift in block units is \(x(2^{2^{-m}u}-1)/S\).
Dividing by e gives a map of u which is within \(O(1/N+2^{-m})\)
of the identity in value and derivative on the support of \(\psi\).
Changing variables in the smooth kernel gives that error in total
variation. For y the corresponding denominator is \(\lambda_k e\).
All shifts lie within the indicated support for large m. Replacing
\(\theta\) by \(z=2^{-4b}\lfloor 2^{4b}\theta\rfloor\) costs
\(O(2^{-4b}/e)\) uniformly, by the translation bound on the kernel.

Use the three records in [PAIRS §1](PAIRS.md#1-local-information).
All joins and records used below depend only on v through at most
\(j+h+\lfloor m/3\rfloor+4b\) low bits, with \(h=\lceil C_0 b\rceil\)
and \(j=\lfloor\gamma k\rfloor+p\). We may compute upper bounds
in the Haar experiment there with exponentially small error. Indeed
the block counts on a long interval are of order \(X/(NS)\), so
complete periods and one remainder suffice. All actual inputs and
their trajectories through the b initial and \(\lfloor m/3\rfloor\)
additional dates stay above the fixed defect cutoff by the worst
halving bound. In particular a counted join forces identical f-values.

## 3. Expansion by distinct labels

At the h-bit records, decompose the integer positions i within
\([-10S,10S]\) by the label of their affine trajectory after \(b+h\)
steps, as in PAIRS. For each class C write
\(A_C(r)={\bf1}_{\lfloor Sr\rfloor\in C}\) on \([-10,10]\), zero
elsewhere, with analogous \(B_D\) on the second block. The two lists
of functions depend only on the respective first two records.
Every class has a common value \(f_C\) or \(f_D\) on the actual lifts.
Subtract the value of the class containing position zero on each
side. This leaves the two convolutions unchanged because the kernel
has mean zero and stays inside the windows. The first convolution
becomes \(\sum_C(f_C-f_{C_0})P_e A_C\) and similarly on the other side.

Consequently the absolute value of the **block integral** is bounded by
\[
 4\sum_{C,D}{\bf1}_{J(C,D)}
       \left|\int_0^1 P_e A_C(t)
            \overline{P_{\lambda_k e} B_D(z+\lambda_k t)}\,dt\right|, \tag{3}
\]
where \(J(C,D)\) requires both pairs \(C,C_0\) and \(D,D_0\)
to have failed to join by the deadline. In particular no absolute value
has been taken inside the t integral. In using complete periods one can
cap (3) by a constant from the **original** block integral. Alternatively
even the trivial size \(O(S^2)\) for (3) is subexponential in m.

Condition on all three records. By PAIRS (3) the cost for each term is
at most
\[
                    C_\epsilon b^2 m^\epsilon/
                              (\sqrt m\min(K,\sqrt m)).
\]
The remaining expression inside the absolute value depends only on
the three records, the branch, its slope and the fixed long interval.
Average over the independent uniform z-grid, replacing it by the continuous
average at cost \(O(2^{-4b}/e)\) per term. The two other records are
independent uniform h-bit strings **with the same distribution for every k**.
We may therefore interchange their averages with the k average. The
first record does not use the second multiplier, since each label
retains its own family's grade. For each fixed pair of lists and classes,
(2) gives \(O(2^{-b/8}+K^{-\sigma/2})\). Dropping the restriction to
long intervals inside the chosen branch is allowed in this nonnegative
bound. The expected product of the list sizes is \(O(b^2)\) by independence
and packing. Summing both branches and the \(O(1/N)\) weights proves
the second part of (1), for example with
\(4\delta+\epsilon<\sigma/32\) and \(\eta=\sigma/32\), adjusting
absolute constants. Powers of \(2^{-b}\) absorb any polynomial loss.

Finally a single window is constant whenever its full list of inputs
has joined by the deadline. From the b initial digits the spread of
grades is at most b with log total residual weight \(O(b)\), so
[PR222, mixed families, (1)](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md)
bounds nonjoining by \(O(b/\sqrt m)\). Use full v periods again.
The kernel vanishes on a constant window, giving the first estimate
in (1) and finishing the argument.

The tests use true ordinary inputs throughout the integration.
The probabilities only bound sets of finite cylinders with exact
affine identities. No ordinary label is assumed random on these cylinders.
