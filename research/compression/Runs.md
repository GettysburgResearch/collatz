# Correlated inputs and adjacent activations

**PROPOSED.** Proof of [Hybrid (3)](Hybrid.md). The variables
$B,b,\zeta,v,p,A,P_2$ and the schedule are those of that note.
The limits are taken with $k$ first, then $B$, then $b$.
We use $o_k(k)$ for error at fixed partition and schedule
parameters. A block has length $\ell$, weight $q$, maximum
suffix excess $P$, integer numerator $Z$ with positions reset
to start at zero, and
$$
          0\le Z\le k2^{\ell+P},\qquad
                     R=\ell+P-\gamma q\ge0 .
$$
Number the blocks from the rightmost, so that $s_i,C_i$ are
cumulative lengths and weights through block $i$, with
$s_0=C_0=0$. Its coefficient in the full numerator is
$v_i=2^{k-s_i}3^{C_{i-1}}$ (distinct from the slope parameter
$v$ of its part).

## 1. Entropy replacement

Take a product reference $Q$ over blocks. On a part in the
table use independent Bernoulli letters of parameter $p$,
including in the forced inactive block. On skipped parts one
can use independent letters with parameter the actual odd
fraction **of the part**, fixed by the records. This avoids
any support issue at 0 and 1. By the entropy identity in
[Hybrid §2](Hybrid.md), for fixed partition
$$
        D(W\Vert Q)/k\le
            \delta-\mu V/\gamma-\langle d(v)\rangle+o_k(1).       \tag{1}
$$
Indeed the part counts divided by part lengths converge to
$p$ and the table probabilities stay in a compact subinterval
of $(0,1)$.

Process the actual word one block at a time in schedule order.
For the current block $W_0$, let $V_0$ be the remaining original
words other than this block, together with any freshly generated
replacement variables already retained. Write $T_0$ for their
contribution to $N$ and
$D_i=\mathbb E D(W_0\mid V_0\Vert Q_i)$. The laws here are
original marginals times independent uniforms. Hence $D_i$
is independent of the random schedule and $\sum_i D_i=D(W\Vert Q)$.

For an available block let $U$ be uniform on $[0,d)$,
independent of all original and previous replacement data.
The integer $d$ is the alphabet size, not its bit length:
$$
  d=\begin{cases}
  2^{\ell+\lceil P\rceil+\lceil\log(k+1)\rceil},&\text{binary},\\
  3^q,&\text{ternary}.
  \end{cases}
$$
Set $G=f(T_0+v_i U)$ and $B'=[U-Z]_d$. Then
$$
 I(B';G)\le(1-\lambda)I(U;G)+2D_i
       +\lambda P\mathbf1_{\rm binary}+O(\log k).              \tag{2}
$$
For the binary rows this is [Replacement §§2–3](Replacement.md)
with exponent $a=1-\lambda$. In detail we use
$\|Pg\|_{2/(1-\lambda)}\le\|g\|_2$ for translation by a
Bernoulli bit. Here $P$ in the norm denotes the averaging
operator. For even integer exponent $d_*=2/(1-\lambda)$
the binomial comparison
$\binom{d_*}{2j}(1-2p)^{2j}\le\binom{d_*/2}j$
suffices. These inequalities hold on each of the four rows
by [hybrid.py](hybrid.py). The variational and conditional
chain rule proof of Replacement uses the actual fixed
$q$ when reading the low-to-high bits of $Z$.

For a ternary row read $W_0$ from the right, writing $G_1,\ldots,G_q$
for the gaps up to and including each one, starting at the right
edge. The unreached leading bits are zeros. The list determines
the word, and
$$
                Z=\sum_{j=1}^q3^{j-1}2^{\ell-G_1-\cdots-G_j}.
$$
Use as auxiliary reference independent gaps with law
$p(1-p)^{g-1}$ on $g\ge1$. For every actual list its probability
is at least the Bernoulli probability of the word, because
the extra leading zeros have not been charged. The conditional
KL cost for the list is therefore at most the word cost.

At trit $j$, conditional on earlier gaps, the new contribution
after removing a known translate is a known unit times
$(-1)^{G_j}$ modulo three. The two probabilities are
$r_0=1/(2-p)$ and $1-r_0$. For this translation average the
squared centered spectral bound is $S=1-3r_0(1-r_0)$ and the
squared centered $L^2$ to $L^\infty$ bound is $2S$. Thus
[Channel §2](../cycle-pressure/Channel.md) gives the required
norm inequality with $d_*=2/(1-\lambda)$ when
$$
              (d_*-1)S\,2^{1-2/d_*}\le1.
$$
These rational-power inequalities are checked in hybrid.py.
Apply the one-digit variational inequality conditional on $G$
and the lower digits of $U$ and earlier gaps, including the
known translation. The lower output trits are determined.
By the interleaved chain rule of Channel §3, the unweighted
input and gap costs sum to the conditional joint divergence
from uniform times the independent gap reference. The input
cost is at least $I(U;G)$. The remaining conditional gap cost
given $U,G$ is at most $D_i$, since $G$ is determined by $U,V_0$.
The output cost is $I(B';G)$ since $B'$ is uniform.
This proves (2). The argument works also with an unbounded
gap reference since all actual lists are finite with bounded entries.

Given $B'$ and the lift integer $\lfloor(U-Z)/d\rfloor$,
one recovers $G$ from $f(T_0+v_i Z)$ with one additional wrap bit.
This holds for the stride version too. The lift costs at most
$O(1)$ in the binary case and $R+O(\log k)$ in the ternary case.
Consequently (2) gives
$$
 \begin{split}
 H(f(T_0+v_iZ))\ \ge\ &
    \lambda H(f(T_0+v_i U))+(1-\lambda)H(f(T_0))\\
   &-2D_i-\lambda P\mathbf1_{\rm binary}
               -R\mathbf1_{\rm ternary}-O(\log k).
 \end{split}
$$
Here we used $H(G\mid U)\ge H(f(T_0))-1$ by the same
known translation. For any skipped block, including an
unavailable one, the bound $H(f(T_0))-D_i-1$ follows by
conditioning on the removed word as in Replacement §3.

Iterating the two inequalities along the schedule gives
$$
 H(f(N(W)))\ \ge\
 H\left(f\left(\sum_{i\in I}v_iU_i\right)\middle|I\right)
      -2D(W\Vert Q)-kP_2-O(\zeta k)-o_k(k),                     \tag{3}
$$
where $I$ is the random active set. The expected charge for
$\lambda P$ on available binary blocks is the expected $P$
on activated ones. On ternary rows $R=O(\zeta\ell)+o_k(k)$,
as $v>0$. The forced inactivity at part boundaries can only
reduce the binary charge.

## 2. Arithmetic across a run

Write $D$ for the progression step. At fixed active list the
inner residue in (3) is
$$
 y=\left[2^{-k}3^{C_{Bb}}u+
         \sum_{i\in I}3^{C_{i-1}}2^{-s_i} U_i\right]_{3^{C_{Bb}}D}.
$$
Group the actives into maximal runs $[l,h]$ in increasing index
order. Every run is followed by an inactive index $h+1$ in
the same part. Its contribution has the form
$3^{C_{l-1}}2^{-s_h} Z_*$ where
$$
      Z_*=\sum_{i=l}^h3^{C_{i-1}-C_{l-1}}2^{s_h-s_i}U_i,
 \qquad 0\le Z_*\le 2^{\sum_{i=l}^h(\ell_i+P_i)+O_{B,b}(\log k)}. \tag{4}
$$
The bound follows term by term using $\gamma q_i\le\ell_i+P_i$.

The full residue $y$ determines the replacement list up to
$2^{O(\zeta k)+o_k(k)}$ possibilities, as follows.

* On a nonnegative-slope run read in increasing index order.
  After removing earlier contributions one learns $U_i$ modulo
  $3^{q_i}$. Its number of lifts is one on ternary rows,
  and at most $2^{R_i+O(\log k)}$ on binary rows. Here
  $R_i=O(\zeta\ell_i)+o_k(k)$.
* On a negative-slope run use the following inactive block too.
  After removing earlier contributions the residue gives $Z_*$
  modulo $3^{q_l+\cdots+q_{h+1}}$. This determines it exactly
  by (4) for large $b$ then large $k$. Indeed for $m=h-l+1$
  the limiting local margin in units of one block is
  $(m+1)(1+v)-m=1+(m+1)v\ge.09$
  on the three capped rows, before the $O(m\zeta)$ errors.
  Now read the exact sum in reverse order using moduli
  $2^{\ell_h},2^{\ell_{h-1}},\ldots$. At each step the coefficient
  left after division by the known powers of two is odd,
  so the number of lifts is at most $2^{P_i+O(\log k)}$.
  On these rows $P_i=O(\zeta\ell_i)+o_k(k)$.

Multiplying the branch counts proves the assertion. No estimate
on the joint distribution of the possible carries is needed.

## 3. Keeping only the observed bits

Put $S_I=\sum_{i\in I}(\ell_i+P_i)$.
For any fixed $\xi>0$, if $t\ge S_I+\xi k$ and $t\ge.035k$,
the low $t$ bits of $y$ determine $y$ itself for sufficiently
large $k$. This is [Observation](Observation.md) with (4)
in place of the individual terms. We give the details that
change.

Suppose two distinct full residues have equal observed bits.
Write $J=y-y'$, and for each active $i$ put
$\Delta_i=3^{C_{i-1}}2^{-s_i}(U_i-U_i')$.
As in Observation, $\log|\Delta_i|\le .03k+O(\log k)$ when
nonzero, by the entire suffix bound from Hybrid §1. For inactive
$j$ the coordinates $Z_j=J-\sum_{i<j}\Delta_i$
are nonzero since $|J|\ge2^t$.
Use the same rational subspace and greedy bases at two and three
as in Observation. Use the terminal inactive block also at each
additional prime as in [Strides](Strides.md), removing the
$\log D$ enlargement of the real bound for $J$.
At infinity keep $J$ and difference each selected inactive
coordinate against its immediate inactive predecessor in the
original list, or $J$ if none. A nonzero difference corresponds
to exactly one preceding run $[l,h]$ with $h=j-1$. By (4) its
log magnitude is at most
$$
              \gamma C_{j-1}-s_{j-1}
                        +\sum_{i=l}^h R_i+O_{B,b}(\log k).
$$
The greedy rank bound of Observation (2) is unchanged. Thus the
log product of all basis evaluations is bounded above by
$$
             -t+\sum_{i\in I}(\gamma q_i+R_i)+O_{B,b}(\log k)
                       \le-\xi k+O_{B,b}(\log k).
$$
The finite-place Subspace Theorem contradiction of Observation
applies. This separates full residues. The multiplicity within
each full residue was handled in §2.

## 4. Applying the schedule

The total $S_I/k$ has expectation $A+O(\zeta+1/b)+o_k(1)$
and variance $O(1/B)+o_k(1)$ since the parts have independent
schedules and each contributes $O(1/B)$. Thus, for fixed large
$b$ and $t=\lceil(A+\rho)k\rceil$, $\rho=b^{-1/2}$, the probability
of failing $S_I\le t-\rho k/2$ tends to zero as $k$ then $B$
tend to infinity, by Chebyshev. There are finitely many lists
at fixed $B,b$ so the onset in §3 may be made uniform.
For every good list the observed entropy is at least
$S_I-O(\zeta k)-o_k(k)$, by §§2–3 and the entropy of the
uniform variables. In the ternary case
$\log d_i=\gamma q_i=\ell_i+P_i-R_i$ costs only the stated
small error. Bad lists contribute nonnegative entropy and
$S_I=O(k)$. Inserting these bounds and (1) into (3) proves
Hybrid (3), including the binary charge.
