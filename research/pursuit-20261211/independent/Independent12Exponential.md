# A competing inverse branch has an exponential penalty

**PROPOSED written theorem.** We use the positive-drift late-merger theorem
[PR 231, path/LATE, (1)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/path/LATE.md)
as an input. The aligned-clock argument below builds on
[PR 231, kepler/TRANSVERSE, §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/TRANSVERSE.md).
We strengthen the bounded ratio statement of
[PR 231, riemann/BRIDGE_TRACE, §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/BRIDGE_TRACE.md)
for independent gaps of **strictly positive** logarithmic drift. The improvement concerns all shorter competing inverse paths as well as the rate of stabilization. The constants can deteriorate to zero at the drift threshold.

## 1. Statement

Take the shortcut map \(T(2x)=x,\ T(2x+1)=3x+2\).
On the positive odd integers a gap \(g=v_2(3x+1)\) carries x to
\(F_g(x)=(3x+1)2^{-g}\) in g shortcut steps.
Use the same affine maps on \(\mathbb Z_3\) with arbitrary \(g\ge1\).
Write the gaps of a word \(u=(g_1,\ldots,g_n)\) in **forward order** and put
\[
   t_u=\sum_i g_i,\qquad A_u=3^n2^{-t_u},\qquad
   F_u=F_{g_n}\circ\cdots\circ F_{g_1},\qquad
   F_u(x)=A_u(x+V_u)=A_u x+\beta_u .
\]
The empty word has multiplier one and offset zero.
The cylinder \(B_u=F_u\mathbb Z_3\) consists of one residue modulo \(3^n\).
If y is in this cylinder, each suffix of u is legal as a reverse path from y.
Legality here means membership in the corresponding trit cylinder.

Write \(a=\log 2,\ b=\log 3,\ \alpha=a/b\), with natural logarithms.
Fix \(\alpha<p<1\). Draw the \(g_i\) independently, each with
\(\Pr(g_i=k)=p(1-p)^{k-1}\).
Define
\[
 M(u)=\max\{A_v:\ 1\le |v|\le n,\ B_v\supset B_u,\
                       v_{\rm last}\ne g_n\}.
\]
This maximum exists since changing \(g_n\) to \(g_n+2\) gives a legal one-letter alternative and there are only finitely many words above any positive multiplier at bounded depth.

**Theorem 1.** There are constants \(c,C>0\) depending only on p such that
\[
          \Pr\{M(u)>A_u e^{-cn}\}\le C e^{-cn}.                 \tag{1}
\]
In particular at any successful word, **every** positive odd lift x following u has the following property. For an odd z reaching \(F_u(x)\) in one to n odd steps whose final gap differs from \(g_n\),
\[
                          z\ge x e^{cn}-n/3 .                    \tag{2}
\]
Here the positive lift can depend arbitrarily on the word.

For \(y\in\mathbb Z_3\) let
\[
 \rho_n(y)=\sum_{|v|=n} A_v 1_{B_v}(y),\qquad
 R_n=\rho_n(F_u(0))/A_u,\qquad R_0=1.
\]
Thus \(\rho_n\) is the density relative to Haar on trits of the n-gap fair address, observed modulo \(3^n\). The sampled word in \(R_n\) has the biased law p above. The terms with matching final gap contribute exactly \(R_{n-1}\) by inversion of that gap.

**Theorem 2.** On a single infinite sample \(R_n\) increases weakly to a finite \(R_\infty\) almost surely. There are \(\zeta,c',C'>0\) depending only on p for which
\[
            \mathbb E (R_\infty-R_n)^\zeta
                          \le C'e^{-c'n}\qquad(n\ge0).           \tag{3}
\]
All finite words have positive ordinary lifts by binary coding. These assertions about a probability law do not exhibit any fixed positive integer following such an infinite path.

## 2. Two elementary facts about the affine maps

For a word v of length d, direct composition gives
\[
 V_v=\tfrac13\sum_{i=0}^{d-1} A_{v[1,i]}^{-1},\qquad
 \beta_v=\tfrac13\sum_{j=1}^{d} A_{v[d-j+1,d]} ,                \tag{4}
\]
using the empty prefix for \(i=0\). In particular if v competes in (1), every nonempty suffix also competes. So \(\beta_v\le n M(u)/3\), and \(V_v\le n/3\) for a maximizing v. For an actual reaching word v as in (2) we get
\[
       A_u x\le F_u(x)=F_v(z)\le M(u)(z+n/3),
\]
which proves (2) whenever \(M(u)\le A_u e^{-cn}\).

At fixed length d, clock t and cylinder B, the distinct values \(V_v\) are spaced by at least one, with no repetitions. Choose a positive odd representative y of B. Reverse each gap \(g\) by \(z\mapsto(2^g z-1)/3\). Integrality follows from cylinder membership, and the result is again positive and odd at each step. Thus \(y/A_v-V_v\) is a positive odd starting integer whose forward gaps are v. A common value would determine the same start and hence the same word. This also verifies directly that we may use ordinary lifts in the next comparison.

## 3. Close clocks with distinct last gaps

Fix \(K>1\). For some \(c_0,\eta>0\), the following event for a random d-letter word w has probability at most \(O(e^{-c_0d})\). We require
\[
 t_w\le Kd,\quad V_w\le e^{\eta d},\quad w_{\rm last}\le d/4
\]
and the existence of another word v satisfying the same three inequalities, with
\[
 B_w=B_v,\quad v_{\rm last}\ne w_{\rm last},\quad
                         0\le t_v-t_w\le\eta d .                \tag{5}
\]
Here and below an alternative to a d-letter word with equal cylinder also has length d. We give details for the full range \(p>\alpha\) needed here.

Use the two odd starting integers from §2 and call them x for w and \(x'\) for v. Put \(l=t_w,\ \Delta=t_v-t_w\). They satisfy
\[
 x'=2^\Delta x+D,\qquad D=2^\Delta V_w-V_v\in\mathbb Z,\qquad
                         |D|\le 2e^{2\eta d}.
\]
After the first \(\Delta\) steps of \(x'\) the aligned pair is \(x,3^r x+D'\), with \(0\le r\le\Delta\) and \(D'\) an integer depending only on \(\Delta,D\). Indeed the initial \(\Delta\) departure bits are those of D modulo \(2^\Delta\). The aligned endpoints agree at time l, with final slope one between the charts since each original word had d ones. The charts cannot have agreed with relative slope one at any time before \(l/2\), as the two last odd departures occur at different aligned times, both after \(l/2\).

For fixed \(l,\Delta,D\) use LATE (1) with driver bit probability p and \(\eta_{\rm LATE}=1/2\). The law of the bits after the initial one in w is Bernoulli p up to the stopping clock. To upper bound a test on l bits with this clock fixed, drop the requirement of a one at the endpoint and condition only on the initial one, at cost \(1/p\). The chart test and final equality at relative slope one depend only on the l driver bits. We obtain \(O(e^{-c_*l})\) for sufficiently small \(\eta\), uniformly in the triple. A union over \(O_K(d^2 e^{2\eta d})\) triples proves (5), after shrinking \(\eta\) further. The exponent \(c_0>0\) can be kept fixed on all further decreases of \(\eta\).

## 4. A faster competitor or a late merge

We record an asymmetric version of §3. There are constants \(c_1,\lambda,\xi>0\) such that except with probability \(O(e^{-c_1 d})\) no random word w satisfying
\[
 t_w\le (K-1)d,\quad V_w\le e^{\xi d},\quad w_{\rm last}\le d/4
\]
has a partner with
\[
 B_v=B_w,\quad v_{\rm last}\ne w_{\rm last},\quad
                V_v\le e^{\xi d},\qquad t_v\le t_w+\lambda d.   \tag{6}
\]
Take \(K>3+2/p\). Use (5) with \(0<\lambda\le\min(\eta,1/2)\) so small that
\(\lambda|\log(1-p)|<|\log(1-p)|/16\).
Then choose \(0<\xi\le\eta\) much smaller than \(\lambda|\log(1-p)|\) and \(c_0\).

Write \(h=t_w-t_v\) and denote the geometric product law by \(\pi\).
For each v and h at most \(1+e^{\xi d}\) choices of w arise by spacing, and
\(\pi(w)=(1-p)^h\pi(v)\).
Thus \(h>\lambda d\) costs \(O(e^{\xi d}(1-p)^{\lambda d})\) after summing over h and v.
For \(|h|\le\lambda d\) and \(v_{\rm last}>d/4\), the same comparison costs
\[
        O\big((1+d)e^{\xi d}(1-p)^{d/4-1-\lambda d}\big).
\]
In the remaining cases, when \(h\le0\) apply (5) directly to w.
When \(h>0\) apply (5) to v, and transfer its bound back to w at a cost at most \(O((1+d)e^{\xi d})\) by the same spacing argument. All the resulting bounds are exponential. This proves (6) with no lower bound on \(t_v\) relative to \(t_w\).

## 5. Competitors of every shorter depth

The increments of \(\log A\) have mean \(\delta=b-a/p>0\) and have an exponential moment on both sides of zero. Given any small fixed \(\epsilon>0\), except with probability \(O_\epsilon(e^{-c_\epsilon n})\),
\[
 |\log A_s-\delta |s||\le\epsilon n
             \quad\text{for every contiguous subword s of u}.   \tag{7}
\]
In (7) the inner bars denote word length. This follows by exponential Markov bounds for each of the at most \(n(n+1)/2\) sums, using a sufficiently small tilt of either sign independent of length. We may also suppose \(g_n\le n/16\) at exponential cost.

Suppose \(M(u)>A_u e^{-\epsilon n}\), and let v maximize it. Write \(d=|v|\), \(k=n-d\), and w for the d-letter suffix of u. On (7),
\[
   (b-a)d\ \ge\ \log A_v>(\delta-2\epsilon)n,\qquad
       a(t_w-t_v)> \delta k-2\epsilon n.                        \tag{8}
\]
In particular \(d\ge c_2 n\) with \(c_2=\delta/(2(b-a))\) for all sufficiently small \(\epsilon\). We can and do require \(g_n\le c_2 n/4\) at exponential cost. Choose \(\epsilon\) small in terms of \(c_2,\xi,\lambda,a,\delta\). Then (8) implies \(t_v\le t_w+\lambda d\). Equation (7) gives \(t_w\le(K-1)d\) and
\(V_w\le (d/3)e^{\epsilon n}\le e^{\xi d}\) for large n.
Also \(V_v\le n/3\le e^{\xi d}\) by maximality. The two cylinders at depth d coincide since both contain \(B_u\).

For each such d the suffix w has the original independent gap law before any of these tests. Thus (6) bounds the probability by \(O(e^{-c_1d})\).
Summing over \(d\ge c_2 n\) proves (1), reducing c to cover both exponents and enlarging C for small n.

## 6. From a maximum to all competing mass

The increment \(R_n-R_{n-1}\) sums \(A_v/A_u\) over competitors of length n. At a fixed clock \(t=t_v\), put \(A=3^n2^{-t}\). Every such v satisfies \(V_v\le nM(u)/(3A)\) by (4), so by spacing the sum of their unnormalized weights is at most \(A+nM(u)/3\) if nonempty, hence at most \((1+n/3)M(u)\).

Beyond \(t>Kn\), allowing all words gives total weight at most
\[
              3^n \Pr\{G_1+\cdots+G_n>Kn\},
                \qquad \Pr(G_i=j)=2^{-j}
\]
for independent \(G_i\). Taking K sufficiently large makes this exponentially small. On (7) with \(\epsilon<\delta/2\) and the successful event of (1) it follows that \(R_n-R_{n-1}\ll e^{-c_3 n}\) for some \(c_3>0\).
The complement has exponentially small probability. Always
\[
       R_n-R_{n-1}\le R_n\le3^n/A_u=2^{t_u}.
\]
For small \(\zeta>0\), \(\mathbb E 2^{2\zeta t_u}=\exp(O_p(\zeta)n)\).
Cauchy–Schwarz on the complement, with \(\zeta\) sufficiently small, gives
\(\mathbb E (R_n-R_{n-1})^\zeta\ll e^{-c_4 n}\).
Take \(\zeta\le1\), sum by subadditivity and pass to the increasing limit. This proves (3).

## Open ordinary step

The result controls blocks sampled from a positive-drift law. It leaves open whether any single ordinary start has an infinite trajectory retaining these estimates. Conversely a hypothetical escaping path need not have this drift or this distribution of competitors. No such characterization of ordinary paths is used.

## Lean scope

[Independent12Competition.lean](Independent12Competition.lean) verifies
the shortcut equations, affine formula, offset spacing and the finite
competing-source inequality. It also checks the last-gap recovery
argument under the specified multiplier comparisons. Its lists are in
reverse order. The probability estimates and the application to trit
eigenfunctions are written arguments.
