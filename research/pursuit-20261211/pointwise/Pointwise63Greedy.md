# A double exponential bound on exceptional dictionary scales

**PROPOSED written theorem.** Let \(C\ge1\) be an integer. Use
\(\operatorname{Clock}(C,n)\) from the
[finite prefix theorem](../complexity/PREFIX.md). Among the intervals
\([2^j,2^{j+1})\), \(j\ge0\), at most
\[
                    2^{\,2^{\,2^{30}(C+1)}}                         \tag{1}
\]
contain any integer \(n\) for which \(\operatorname{Clock}(C,n)\) fails.
This is double exponential in \(C\). The bound covers all starts at once,
with arbitrary changes of the copying plan between scales.

Consequently there is a set of dyadic indices \(j\) of natural density one
with the following property, independent of the trajectory. For every
sufficiently large such \(j\) and every \(n\in[2^j,2^{j+1})\), put
\[
 C_j=\left\lfloor 2^{-32}\log_2\log_2 j\right\rfloor,\qquad
 P=4096(C_j+1)\lfloor n/3\rfloor,\qquad L=4(C_j+1)(P+2n).
\]
Every positive shortcut path starting at \(x\le 2^{\lfloor n/4\rfloor}\)
whose first \(L\) states are distinct has **more than \(C_j n\)**
different length-\(n\) factors among its first \(L\) parity bits. In
particular every escaping trajectory satisfies
\[
                    P_x(n)\gg n\log\log\log n                         \tag{2}
\]
on this common collection of dyadic intervals, eventually for each start.
Here \(P_x(n)\) counts distinct contiguous length-\(n\) factors. Only a
prefix of order \(n(\log\log\log n)^2\) is needed. We do not locate the
last exceptional scale at any fixed \(C\), or exclude an escape whose
word is sufficiently complex.

## 1. Scope and inputs

See [Lyapunov Weaver, Paper 173](https://rstation.ai/problems/collatz/papers/173)
for prior superlinear complexity on aperiodic rational trajectories,
[Paper 235](https://rstation.ai/problems/collatz/papers/235) for explicit
horizons in restricted cases, and
[the earlier scale count](../complexity/Symbolic63Scales.md)
for computability of the number of exceptional intervals in this problem.
We use the same finite prefix theorem and extraction of carries. The
following proof replaces the finite search and Laurent-space descent in
the scale count by a degree cutoff, a triangular change of basis on the
exceptional subspace, and a partition that merges pairs of monomials.
The external theorems are

* [Evertse and Ferretti (EF), Annals of Mathematics 177 (2013), Theorems 1.2 and 2.3, Lemma 15.3, Proposition 17.5](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf)
* [Amoroso and Viada (AV), Small points on subvarieties of a torus, Theorem 6.2](https://iris.unito.it/retrieve/92f49bf5-bb0c-4d6e-a1b5-1022e0f59195/Duke5.pdf#page=27)

The dependence on the number of variables in AV matters for (1).

### Arithmetic form

Use base-two logarithms, with \(\ln\) for natural logs.
Fix an integer \(K\ge2\) and write \(\eta=1/K\). A sample at length
\(p\ge1\) consists of positive integers \(x,z_1,\ldots,z_r\), and
\(k\) occurrences with labels \(j(i)\in\{1,\ldots,r\}\) and multipliers
\[
      t_i=2^{a_i}3^{-b_i},\qquad a_i,b_i\in\{0,\ldots,p\},
      \qquad 1\le r\le k\le K .
\]
Suppose
\[
 \begin{split}
 \log x+\sum_j\log z_j &\le 4p/5,\\
 v_2\left(x+\sum_{i=1}^k t_i z_{j(i)}\right)&\ge p,\\
             t_i z_{j(i)}&\le 2^{-\eta p} x\qquad(1\le i\le k).
 \end{split}                                                       \tag{3}
\]
The cost in the first line is incurred **once per label**, regardless of
the number of copies. We prove that any finite list of such samples
at lengths with successive ratios at least two has cardinality at most
\[
                           2^{\,2^{1000K}} .                         \tag{4}
\]
All size estimates below are deliberately loose.

## 2. A finite set of translates

Partition the list by \(k,r,j(\cdot)\). In a nonempty sublist put
\(p_0=\min p\). Use
\[
                     d=100K,\qquad N=2^{20K}.
\]
Consider the nonnegative exponent vectors \(\alpha\) in \(k\) variables
of total degree \(\le d\). Write \(u_\alpha=t^\alpha\) at each sample.
Call two vectors equivalent if \(u_\alpha/u_\beta\) is **constant on
the entire current sublist**. Choose representatives in order of
increasing total degree and then lexicographically. Let \(F_j\) denote
the representatives of degree at most \(j\).

We have \(|F_0|=1\) and
\[
             |F_d|\le\binom{101K}{K}\le(101e)^K<2^{9K}.
\]
Since \((9/8)^{100}>2^9\), there is \(j<d\) with \(F=F_j\),
\(G=F_{j+1}\) satisfying \(|G|\le9|F|/8\). For \(\alpha\in F\),
\[
                     u_\alpha t_i=r_{\alpha i}u_{\beta(\alpha,i)}
                                                                      \tag{5}
\]
with \(\beta(\alpha,i)\in G\) and \(r_{\alpha i}\) a fixed positive
rational. Evaluating at \(p_0\) shows that each ratio is a product of
integer powers of 2 and 3 whose exponents have absolute values at most
\(dp_0\). In particular each ratio is between \(2^{-4dp_0}\) and
\(2^{4dp_0}\) and all denominators divide \(6^{dp_0}\).

Use a vector \(Y\) with the following \(m=|F|+r|G|\) coordinates,
where \(2\le m\le2^{10K}<N\).
\[
       X_\alpha=xu_\alpha\quad(\alpha\in F),\qquad
       Z_{j,\beta}=z_j u_\beta\quad(1\le j\le r,\ \beta\in G).
\]
At every place use coordinate forms except that at two each
\(X_\alpha\) is replaced by
\[
             L_\alpha=X_\alpha+
                \sum_{i=1}^k r_{\alpha i} Z_{j(i),\beta(\alpha,i)} .
                                                                      \tag{6}
\]
These are fixed rational forms for this sublist. The determinant at
each place is 1, and the total number of different forms is at most
\(2m\). In EF (2.11)–(2.12) we have
\[
              \Delta_{\mathcal L}=1,\quad
     \log H_{\mathcal L}\le N^4p_0,\quad
          \max_L \log H_2(L)\le N^4p_0 .
\]
Indeed, scaling all forms by \(6^{dp_0}\) gives integer coefficients
of magnitude at most \(K2^{8dp_0}\). Use the determinant bound
\(m!(K2^{8dp_0})^m\) for the common projective height of the minors,
and the Euclidean norm bound \(\sqrt m K2^{8dp_0}\) for each scaled form.

## 3. The interval theorem and its exceptional subspace

For coordinate \(i\) with monomial \(u\), let \(e_i=1\) on the \(X\)
coordinates and zero on the \(Z\) coordinates. Upper bounds for the local
logarithms of the corresponding forms on \(Y\), divided by \(p\), are
\[
  t_{i,\infty}=p^{-1}\log Y_i,\qquad
  t_{i,2}=p^{-1}\log |u|_2-e_i,\qquad
  t_{i,3}=p^{-1}\log |u|_3 .
\]
The bound at two is (3), (5) and (6) for \(X\), and integrality of
\(z_j\) for \(Z\). All coordinates are integral outside these places.
Their upper bounds sum to
\[
      |F|(p^{-1}\log x-1)+|G|p^{-1}\sum_j\log z_j
                         \le -|F|/10 .
\]
Each \(Z\) has a nonnegative sum over its own three places.

For convenience use the following rounding rule twice. For dimension
\(2\le s\le N\) take any upper bounds on these three places, each of
magnitude at most \(4d\), of total at most \(-1/(10K)\).
Round each **up** to a multiple \(w_{iv}\) of \(1/(100Ks)\).
There are at most \((1000dKs)^{3s}\le2^{N^3}\) rounded arrays.
The total \(S=\sum_{i,v} w_{iv}\) is at most \(-1/(20K)\).
For each array set
\[
   B=100d,\quad c_{iv}=(w_{iv}-\bar w_v)/B,\qquad
      Q=2^{Bp},\quad \delta=1/(20KBs),
\]
where \(\bar w_v\) is the mean at the place. Use zero weights elsewhere.
The weights sum to zero at each place, and the sum of their maxima is
at most one by the range bound. These data satisfy EF (2.4)–(2.10) over
the rational field with \(R=2s\) when the systems have at most \(2s\)
distinct forms. For our determinant-one systems with integral coordinates
off the three places, the twisted height of the point is at most
\(2^{pS/s}\le Q^{-\delta}\).

For fixed forms and array, EF Theorem 2.3 gives a single proper rational
subspace \(T\). Outside \(T\), \(Q\) lies in one of the following ranges.
\[
 \begin{split}
       &1\le Q<\max(H_{\mathcal L}^{1/(2s)},s^{1/\delta}),\\
       &[Q_i,Q_i^\omega),\quad
           \omega=\delta^{-1}\ln(6s),\quad
           \#\{i\}\le 1+10^5\,4^s s^{10}\delta^{-2}\ln(6s/\delta).
 \end{split}                                                        \tag{7}
\]
Discard at each node all
\[
                             p\le 2^{N^3}p_0 .                       \tag{8}
\]
This costs at most \(1+N^3\) samples and covers the initial range,
as \(\log H_{\mathcal L}\le N^4p_0\) and \(\delta^{-1}\le N^4\).
Each other range contains at most \(1+\log\omega\) of our lengths
because \(p\) is lacunary. Thus (7) costs at most \(2^{N^3}\) samples
per array. The endpoints \(Q_i\) are never needed.

Apply this first with \(s=m\) and (6). It remains to consider \(Y\in T\).
Two specific facts about this subspace are essential.

* Its weight is nonnegative, by EF (2.19)–(2.21) using the zero
  subspace as a competitor. The weight is the sum over places of
  the **minimum** sum of the \(c_{iv}\) on indices of forms restricting
  to a basis of \(T^*\) at that place.
* By EF Proposition 17.5, also stated immediately after (2.21),
  \(\log H_2(T)\le4^m\max_L\log H_2(L)\le H\) where
  \(H=4^N N^4p_0\). For a rational subspace the primitive integral
  Plücker coordinates therefore have absolute values at most \(2^H\).

These properties concern the specific \(T\) of the interval theorem.
We do not assume any height bound for arbitrary subspaces covering the
solutions of a Subspace Theorem inequality.

## 4. A greedy choice forces cancellation among monomials alone

Order the coordinate forms by increasing
\[
                         \log Y_i-\tfrac12\eta p e_i,                \tag{9}
\]
breaking ties arbitrarily. Restrict them to \(T\). Retain each coordinate
if independent of its retained predecessors, obtaining a basis with
index set \(I\). Every \(Z\) in (6) precedes the corresponding \(X_\alpha\)
strictly by (3), (5) and \(4dp_0<\eta p/2\). Hence its restriction is
a combination of earlier retained coordinates. Replacing every retained
\(X_\alpha\) by \(L_\alpha\) at two is a triangular change of basis.
At the other places retain the same indices without replacement.

If every \(X_\alpha\) was retained, the omitted indices would have
nonnegative total rounded weight before centering, because they are
all \(Z\) indices. The indicated bases give
\[
  0\le w(T)\le B^{-1}\left(\sum_{i\in I,v} w_{iv}
                      -\frac{|I|}{m}S\right)
              \le B^{-1}(1-|I|/m)S<0 .
\]
Therefore an \(X_\alpha\) was omitted. Express it on \(T\) in terms
of the retained coordinates which precede it. By Cramer's rule using
the full basis \(I\), one obtains a relation with integer coefficients
of size at most \(2^H\) and a nonzero coefficient at \(X_\alpha\).
Indeed all coefficients can be taken to be signed primitive Plücker
coordinates, with zero coefficients at the later basis entries.

Hold the order fixed and take the first omitted \(X_\alpha\).
The relation is now fixed on this branch. Evaluate on \(Y\) and divide
by \(x\). Each earlier \(Z\) is at most \(2^{-\eta p/2}X_\alpha\)
by (9). With nonzero integer coefficients \(c_\beta\) of size at
most \(2^H\), this gives
\[
   \left|\sum_{\beta\in J} c_\beta u_\beta\right|
       \le m 2^{H-\eta p/2}u_\alpha
       \le 2^{-\eta p/4}u_\alpha,\qquad \alpha\in J\subseteq F .      \tag{10}
\]
Here and below (8) ensures \(H+\log N\le p/(100KN)\).
A singleton \(J\) is impossible.

### No nonempty subsum vanishes

Use the \(s=|J|\) coordinates \(c_\beta u_\beta\). Use coordinate
forms except at infinity, where the coordinate for \(\alpha\) is
replaced by the sum. Upper bounds on the normalized logarithms at
the three places are
\[
   p^{-1}\log |u_\beta|_\infty+H/p
                 -\mathbf1_{\beta=\alpha}\eta/4,\qquad
   p^{-1}\log |u_\beta|_2,\qquad p^{-1}\log |u_\beta|_3 .
\]
Their magnitude is at most \(4d\), with total at most
\(sH/p-\eta/4\le -1/(10K)\). They satisfy the rounding rule of §3.
Now \(H_{\mathcal L}=1\), and the exceptional subspace is described
by vanishing sums on nonempty sets of coordinates by EF (1.7) and
Lemma 15.3. Thus it cannot contain this vector. Count these samples
using (7).

### A nonempty subsum vanishes

Fix a minimal vanishing subsum. Divide by one of its terms and
rearrange to obtain a nondegenerate equation
\(\sum_{i=1}^h A_i v_i=1\) with fixed nonzero rational coefficients
and \(1\le h<N\). Each \(v_i\) is a ratio of two distinct
representative monomials. The tuples lie in a subgroup of
\((\overline{\mathbb Q}^\times)^h\) of rank at most \(2h\), since
each entry is supported at 2 and 3. By AV Theorem 6.2 there are at
most
\[
                   (8h)^{4h^4(3h+1)}\le 2^{N^8}
\]
possible tuples. For \(h=1\) there is just one.

Partition by these tuples. On each resulting sublist two **previously
inequivalent** representatives have constant ratio. Restart §2 on
that sublist. All previous equivalences persist, and the number
\(|F_d|\) strictly decreases. Recompute \(p_0\) at every restart.
This is why the height of a unit-equation solution is irrelevant.

## 5. Counting and applying the result

The recursion depth is at most \(N\). At a node we discarded at most
\(1+N^3\) samples in (8). The first use of (7) costs at most
\(2^{2N^3}\) samples across all arrays. On its exceptional subspace
there are at most \(m!\le 2^{N^2}\) possible orders for each initial
array. For each of these branches the second use of (7) costs at
most \(2^{2N^3}\) samples. There are at most \(2^N\) choices of a
minimal vanishing subsum, each with at most \(2^{N^8}\) tuple choices.
Thus both direct charges and the number of children at any node are
bounded by \(2^{N^{10}}\). There were at most \(K^{K+2}\) initial
plans. Summing through depth \(N\) gives at most \(2^{N^{12}}\)
samples, which implies (4).

To apply this to \(\operatorname{Clock}(C,n)\), take
\(K_0=4096(C+1)\), \(K=32K_0\), \(p=K_0\lfloor n/3\rfloor\),
\(b=\lfloor n/4\rfloor\). Discard \(n<24\) or \(p<(16K_0)^2\).
As in [the earlier scale count, §1](../complexity/Symbolic63Scales.md),
failure gives a path from \(2^b<x\le 2^{b+1}\) staying above \(2^b\)
at the first \(p\) departures. The affine equation after omitting
zero carries and unused entries has the form
\[
       2^p y=3^q x+\sum_{i=1}^k 2^{a_i}3^{e_i}z_{j(i)},
           \qquad 0\le e_i\le q\le p,\quad 0\le a_i\le p .
\]
The plan has at most \(K\) copies. Testing \(2^{\lfloor p/4\rfloor}\)
in the failed clock inequality gives
\(\log x+\sum_j\log z_j<p-\lfloor p/4\rfloor\le4p/5\).
The case \(k=0\) would force \(2^p\mid x\). Divide by \(3^q\)
and put \(b_i=q-e_i\). The total correction relative to \(x\) is
at most
\[
      (1+2^{-b}/3)^p-1\le 2p\,2^{-b}\le 2^{-p/K},
\]
using \(b\ge p/(2K_0)\), \(\log(2p)\le2\sqrt p\le p/(8K_0)\).
Positivity gives the individual bounds of (3).

Choose one sample per occupied dyadic interval in \(p\), separating
the even and odd interval indices to give two lists as in (4).
An interval in \(p\) accounts for at most three dyadic intervals
in \(n\) since \(3p/K_0\le n\le3p/K_0+2\). The discard costs at most
\(1000K_0\) intervals in \(n\). This gives (1) since \(1000K<2^{27}(C+1)\).

For the density-one consequence, count exceptional indices up to \(J\)
using (1) summed over integers \(1\le C\le C_J\). This costs at most
\[
       C_J\,2^{\,2^{\,2^{30}(C_J+1)}}
              \le C_J\,2^{\,2^{2^{30}}(\log J)^{1/4}}=o(J).
\]
Apply the [finite prefix theorem](../complexity/PREFIX.md) at each
remaining index with the prescribed \(C_j\). An unbounded positive
trajectory has no repeated state, so every fixed start on such a
trajectory eventually meets the hypotheses. This proves (2).

## Verification boundary

[Pointwise63Greedy.lean](Pointwise63Greedy.lean) uses Lean 4.36.0 and
Std. The four final axiom reports use only standard Lean axioms.

* The theorem `small_boundary` verifies the degree selection from the
  cardinality bound in §2.
* The theorem `paired_bases` checks the simultaneous greedy pivot
  construction of §4 by tests for vanishing. Use the integral points of
  \(T\) as tests and clear denominators of the forms. Rational linear
  independence of restrictions is equivalent to successively finding
  a test annihilating earlier forms but not the new one, by rational
  elimination. The triangular hypothesis follows directly from (6),
  since every involved \(Z\) comes earlier in (9).
* The theorem `forced_X` checks omission of an \(X\) and vanishing on
  the kernel of earlier retained tests, given proper dimension and the
  nonnegative centered weight criterion. Use the total of the three
  rounded exponents scaled by their common positive denominator.
* The theorem `cancellation` checks the integer norm bound behind (10)
  after clearing denominators.

The rational linear algebra interpretation, EF, AV, estimates and
their combination in the scale bound are written arguments. The separate
[finite prefix proof](../complexity/PREFIX.md) is Lean checked conditional
on the arithmetic clock at the scale tested.
