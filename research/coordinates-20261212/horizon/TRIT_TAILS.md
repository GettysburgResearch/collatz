# Bounded-displacement companions on late grades

**PROPOSED written theorem.** This note proves and strengthens
[CORRECTION (3)](CORRECTION.md). The two ingredients from
that note are the conditional nonatomicity of the real
correction given the bit past and, in one range, its full
conditional entropy dimension. We also use
[ALTERNATING](ALTERNATING.md).

## 1. Results

Let \(x_i=T^i x\) be a positive integer shortcut trajectory
with empirical parity word frequencies converging to a
stationary ergodic process of positive entropy rate h and
odd frequency \(p>\alpha=\log_3 2\). Use
\(d=p\log3-\log2\) and the corrected height \(\xi\).
For a fixed real \(B>1\), define
\[
  c_B(i,k)=1\left[\exists y>0\text{ an integer with nonrepeating
      trajectory},\quad \xi(y)=3^k\xi(x_i),\quad \xi(y)-y\le B\right].
\]
No merger of y with x is required. Then
\[
 \boxed{\displaystyle
  \lim_{K\to\infty}\sup_{r\ge0}\limsup_{N\to\infty}
     \frac1{NK}\sum_{i=0}^{N-1}\sum_{k=r}^{r+K-1}c_B(i,k)=0.}   \tag{1}
\]
Here r is an integer. In the full dimension range one can
take **individual** grades:
\[
 \boxed{\displaystyle h\ge d\quad\Longrightarrow\quad
    \lim_{k\to\infty}\limsup_{N\to\infty}
        \frac1N\sum_{i=0}^{N-1}c_B(i,k)=0 .}                    \tag{2}
\]
These conclusions concern fixed B. There is no upper
bound here on the rate at which one may let B grow.
All counts are taken first on longer and longer date
intervals, at each indicated fixed grade or finite
grade window.

## 2. A stopping estimate uniform in the trit position

On the probability space \((\Omega,\mathbb P)\) of the
stationary two-sided bits use the shift \(\sigma\), the
past \(\mathcal P_j\), real series \(D_j\), and counts
\(Q_j=Q_{0,j}\) as in CORRECTION. Put
\[
 S_j=Q_j-\alpha j,\qquad
 \tau=\tau_m=\min\{j\ge0:S_j\ge m+u\},
\]
where m is a nonnegative integer and u is independent
uniform on \((0,1)\). The time is finite almost surely
since \(S_j/j\to p-\alpha>0\). For each j the event
\(\tau=j\) is known from \(u,\mathcal P_j\).

The laws of \(\sigma^\tau\omega\) are uniformly absolutely
continuous with respect to \(\mathbb P\), uniformly in m.
More explicitly, for every \(\epsilon>0\) there is a
finite \(L_\epsilon\) such that every measurable
\(0\le f\le1\) satisfies
\[
     \mathbb E_{\omega,u} f(\sigma^\tau\omega)
                 \le\epsilon+L_\epsilon\mathbb E_\omega f.       \tag{3}
\]
To prove it, work with the invertible map on
\(\Omega\times\mathbb R\)
\[
            (\omega,t)\mapsto
                 (\sigma\omega,t-E_0(\omega)+\alpha),
\]
which preserves \(\mathbb P\) times Lebesgue measure.
Start with the restriction to \(m<t<m+1\), of total
mass one, and stop at the first nonpositive second
coordinate. This gives exactly the stated law and lands
in \((-1,0]\). Count the visits to the initial strip
over **all** integer times for a starting point. This
count is finite almost surely by the ergodic theorem
in both directions. Its distribution is independent
of m by translation. Delete a set of initial mass at
most \(\epsilon\) to bound it by \(L_\epsilon\).
The first-crossing map now has multiplicity at most
\(L_\epsilon\) since each preimage is a visit of the
same orbit to the initial strip. Sum the measure-preserving
changes of variables on each fixed hitting time.
The final strip has length one, proving (3).

At this cut
\[
           3^m D_0=t+\rho D_\tau,\qquad
               \rho=3^{m-S_\tau}\in[1/9,1],                    \tag{4}
\]
where t and \(\rho\) are given by the prefix through
the cut. This follows from (4) of CORRECTION using
\(\tau\) in place of n. At \(\tau=j\), conditioning on
u and \(\mathcal P_j\) still gives for \(D_j\) precisely
the conditional law at that past. This is the stopped
use of the past in what follows.

## 3. Predicting blocks of trits

Use the ternary fractional digits of \(D_0\), starting
at digit zero and choosing the expansion ending in
zeros at ties. For any m and q, given the first m
trits let \(P_{m,q}\) denote the largest conditional
probability of a word of the next q trits. Then
\[
                        \sup_{m\ge0}\mathbb E P_{m,q}
                                 \longrightarrow0 \quad(q\to\infty).
                                                                    \tag{5}
\]
Indeed let \(\lambda_\omega\) be the conditional law
of \(D_0\) given \(\mathcal P_0\). It is almost surely
nonatomic by CORRECTION. Write
\[
           b_q(\omega)=\sup_{z\in\mathbb R}
                 \lambda_\omega([z,z+9\cdot 3^{-q}]).
\]
This tends to zero almost surely by nonatomicity and
tightness. One may use rational endpoints with slightly
enlarged lengths throughout to ensure measurability.

Fix an integer \(T\ge1\). Consider any predictor for
the q trits using the initial m trits. Condition as
in (4). On \(D_\tau\le T\) there are at most \(T+2\)
possible integer parts of \(3^m D_0\), hence at most
that many possible prefixes. For each integer part,
success restricts \(D_\tau\) to an interval of length
at most \(9\cdot3^{-q}\) by (4). Thus the success
probability is bounded by
\[
     \mathbb E_{\omega,u}
       \big[1_{\{D_\tau>T\}}+(T+2)b_q(\sigma^\tau\omega)\big].
\]
The first term is uniformly small for large T by (3).
For fixed T the second is uniformly small for large q
by (3) and bounded convergence. Taking the best
predictor gives (5).

Let \(\eta\) be any weak limit, as \(K\to\infty\)
with r allowed to vary, of the average of the laws
of the digit tails starting at \(r,\ldots,r+K-1\).
It is stationary. In its two-sided extension, every
predictor of the next q trits from a fixed number l
of preceding digits has success probability at most
the left side of (5). Indeed in the finite averages
the test is a fixed cylinder starting l places earlier,
and shifting the averaging window costs \(O(l/K)\).
It can use at most the information of the prefix in
(5). By martingale convergence the same upper bound
applies given the entire past.

Consequently \(\eta\) has **zero mass of zero-entropy
ergodic components**. To check this, the component is
known from the past by the backward empirical word
frequencies. On entropy-zero components every next
q-word is determined by the past almost surely,
since one-step entropy given the past is zero and
one may iterate. Their combined mass is bounded by
the success probability of the best predictor given
the entire past, and (5) now applies.

## 4. The carry and the ordinary trajectory

Let \(X\in\mathbb Z_2\) be the unique dyadic state with
future bits \(E_0,E_1,\ldots\) by the shortcut parity
bijection. Define
\[
          Z_k=3^k X+\lfloor3^k D_0\rfloor\in\mathbb Z_2 ,
          \qquad
 \mathcal C_B=\bigcup_{b=0}^{\lfloor B\rfloor}
         \bigcap_{l\ge1}\{Z:Q_l(Z-b)\ge\alpha l-\log_3 B\}.
\]
The update from \(Z_k\) to \(Z_{k+1}\) multiplies by
three and adds the kth ternary digit of \(D_0\).
By [ALTERNATING §2](ALTERNATING.md), \(\mathcal C_B\)
is closed and covered at depth l by at most
\(\exp((\log2-c)l)\) cylinders for some \(c>0\)
and all large l.

Take the joint laws of the trit tails of \(D_0\) and
their carries \(Z_k\). Every weak limit of the averages
on \(r\le k<r+K\), as \(K\to\infty\), is stationary.
Its base law satisfies §3, so its ergodic components
almost surely have positive digit entropy. By the
entropy dimension theorem of ALTERNATING these components
give \(\mathcal C_B\) measure zero. Compactness and
the closed-set inequality show
\[
           \lim_{K\to\infty}\sup_{r\ge0}\frac1K
                 \sum_{k=r}^{r+K-1}\Pr(Z_k\in\mathcal C_B)=0.   \tag{6}
\]

For each fixed k the empirical law in i of
\(\lfloor3^k\xi(x_i)\rfloor\) in \(\mathbb Z_2\)
converges to that of \(Z_k\). Indeed
[CORRECTION §6](CORRECTION.md) gives joint convergence
of the state residues and displacements. The floor
map has only a countable exceptional set for the
displacement, of zero probability by nonatomicity.
The test \(c_B(i,k)=1\) implies that this carry belongs
to \(\mathcal C_B\) by (1) of ALTERNATING and its
closed-set proof. Thus for every k the upper frequency
in i is at most \(\Pr(Z_k\in\mathcal C_B)\). This
proves (1).

## 5. An individual late grade at full dimension

Suppose \(h\ge d\). For a positive integer l let
\[
   D_l^*(\omega)=l\log2-
        H_{\lambda_\omega}(\lfloor2^l\{D_0\}\rfloor)
\]
be the entropy deficit of the l fractional bits within
the conditional law at the specified past. It is
nonnegative and at most \(l\log2\). The proof of
CORRECTION §5 gives
\[
                         \mathbb E D_l^*=o(l).                  \tag{7}
\]
In detail, (2) there gives the unconditional full
dimension, the loss in conditioning on the past is
sublinear by the comparison with the word statistic
\(\mathcal C\), and the stated comparison depths have
bounded increments. The latter extends (7) to all l
by monotonicity of conditional entropy.

Take k large and \(l=\lfloor k/4\rfloor\).
Use (4) at
\(m=k-\lfloor l\log_3 2\rfloor\), so that \(\tau\ge m\ge l\).
The first l shortcut bits, hence \(X\bmod2^l\),
are already known at the cut. The residue of \(Z_k\)
is a known translate of
\[
               \lfloor v+wD_\tau\rfloor\bmod2^l,\qquad
                 2^l/27\le w\le 2^l ,
\]
with v,w given by (4). For any conditional law of
\(D_\tau\), record also whether \(D_\tau>T\).
On the complementary event a fixed residue permits
at most \(T+2\) integer values of the floor before
reduction. Each gives an interval meeting at most 29
bins of the \(2^{-l}\) mesh, hence at most that many
values of the l fractional bits. Thus at a fixed
stopped past the entropy of the residue is at least
\[
    l\log2-D_l^*(\sigma^\tau\omega)
       -\log2-\log(29(T+2))
       -l\log2\,\lambda_{\sigma^\tau\omega}((T,\infty)).
\]
Average over the stopped past and u. By (7) and (3)
the mean of the deficit divided by l tends to zero.
The last probability can be made uniformly small by
taking T large. We conclude
\[
                  H(Z_k\bmod2^l)=l\log2-o(l).
\]
The strict cylinder-count saving for \(\mathcal C_B\)
now implies \(\Pr(Z_k\in\mathcal C_B)\to0\). The same
closed-set bound for ordinary dates as in §4 proves (2).
