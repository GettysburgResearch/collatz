# Full additive spread of two ordinary inverse fibres

**Proposed theorem conditional on [PR 231, FINITE §1 (3)][F].**
This is a Shannon entropy and small-set result complementary
to [ADDITIVE](ADDITIVE.md). Its distinguishing feature is
that **two** origins suffice, with no loss in the dimension
exponent when their individual dimensions add to at least
one. Both endpoints can be prescribed, including the same
endpoint. We compare the two parity paths at equal *real*
resolution. The comparison requires an independence argument
because averaging a pair of finite paths over the same scale
does not in general give independent limits.

Use base-two logarithms and entropies throughout. For $0<p<1$ put
$$
  \gamma=\log 3,\quad h=H_2(p),\quad r=\gamma p,\quad
  G=h-r,\qquad u=1-r.
$$
Assume $G>0$ and $u>0$. We index parameters by $a=1,2$ to
allow different tilts, with $p_a$ fixed. Use
$H_D(X)=H(\lfloor 2^D X\rfloor)$ for real X and resolution D.

## 1. Result for ordinary origins

For each a use $n_a\to\infty$ shortcut steps with a prescribed
number $k_a$ of odd steps and an arbitrary terminal integer
$y_a$, of either sign. Put $D_a=n_a-\gamma k_a$. Suppose
$k_a/n_a\to p_a$ and $D_a/D\to1$ for some common $D\to\infty$.
Let $X_a$ be a uniform ordinary origin in a family satisfying

* $T^{n_a}X_a=y_a$, with odd count exactly $k_a$, and the
  number of choices is $2^{G_a n_a+o(n_a)}$.
* On every chosen origin the frequencies of all fixed
  overlapping parity patterns tend to the Bernoulli-$p_a$
  probabilities, uniformly over the family.

Here $T(x)=x/2$ on even integers and $(3x+1)/2$ on odd ones.
Take independent choices on the two sides. Define
$$
 B_a=y_a-2^{-D_a}X_a,\qquad
       \alpha=\min(1,G_1/u_1+G_2/u_2).
$$
For every nonzero real c, and also for $c=c_D$ varying
in any compact subset of $\mathbb R\setminus\{0\}$, we have
$$
                 H_D(B_1+cB_2)=\alpha D+o(D).                    \tag{1}
$$
For every fixed $\epsilon>0$, the probability of landing in
**any union** of at most $2^{(\alpha-\epsilon)D}$ intervals
of length $2^{-D}$ is at most $2^{-c_\epsilon D}$ for some
$c_\epsilon>0$ and all sufficiently large D. The constant
may depend on the family of data and coefficient range.

For example at $p_1=p_2=1/3$, $\alpha=1$. In two equal
lengths and counts, take $D=D_1=D_2$. For $X_1-X_2$ or
$X_1+X_2$ the number of possible **integer** values then has
exponent D, and any $2^{(1-\epsilon)D}$ integers carry
exponentially small probability. This applies to the typical
strict inverse families from $-2$ in ADDITIVE §1 with those
pressure inputs. More generally, the conclusion extends to
the whole strict cells there. Indeed a contrary sequence
of pairs with probability $2^{-o(D)}$ can be trimmed to satisfy
the empirical assumption while retaining probability $2^{-o(D)}$,
by the exponential estimate for each fixed test in
[PR 237, PRESSURE (4)][P] and diagonal choice.

We prove (1) even when the two words are given any joint law on
the specified families with
$$
          H(\text{pair of words})=
                    G_1n_1+G_2n_2+o(D).                         \tag{2}
$$
This suffices for the exponential conclusion. Otherwise pass
to events of probability $2^{-o(D)}$ under the independent
uniform law and condition on them. The law remains uniform
on the selected pairs, with (2), but the entropy at resolution D
is at most $(\alpha-\epsilon)D+1$ since each interval meets
at most two half-open grid cells. We may take closed intervals
and allow the extra endpoint by enlarging the additive constant.

## 2. One Bernoulli path

Read parities in **inverse** order, starting at the terminal.
At a bit b use the map $F_b(z)=(3^b z+b)/2$.
For a word $w=(b_0,\ldots,b_{n-1})$ put
$$
 d_i=i-\gamma\sum_{j<i} b_j,\qquad
 F_{b_0}\cdots F_{b_{n-1}}(z)=B(w)+2^{-d_n}z,\qquad
 B(w)=\sum_{i<n} b_i 2^{-d_i-1}.
$$
Thus $B_a=B(w_a)$, and w and the origin determine one another
given the endpoint. At each prefix, the current terminal for
the remaining word is determined by the original endpoint
and that prefix. In particular its residue modulo the trit
modulus of the next block equals the intercept of that block
modulo the same modulus.

On an infinite iid Bernoulli-p path $\omega$, let $(B,Z)$ be the
limits of the intercepts on the real and trit sides. Both exist
almost surely by the positive means of $d_i/i$ in the limit and
of the odd frequency. Also $\mathbb E B^s<\infty$ for a sufficiently
small $s\in(0,1)$ by subadditivity and
$\mathbb E 2^{-s d_1}<1$. We first derive the information identity without revealing
the grades of the individual bits.

Partition into length-L blocks and give all their grades. Given
the grades, the digits $2^L B(w)$ for each grade have distinct
residues modulo $2^L$. Indeed the affine composition sends a
source with the forward parity word (the reversal of w) to the
specified terminal. The congruence for the source modulo $2^L$
is therefore $-3^{-|w|_1} 2^L B(w)$, different for all
words by the parity bijection. The grade-zero list is zero.
[FINITE §1 (3)][F] applies to these blocks. With past bits, all grades
and Z given, the entropy of the first block is
$(Lh-H(\mathrm{Bin}(L,p))-rL)_+$. Removing all grades and past
bits can only increase it. For the upper bound with just Z
given we detail the information argument below.

With no grade conditioning, let $c_0=H(b_0\mid Z)$. Independence
and the invertibility of each affine map on its image give
$H(w_{[0,L)}\mid Z)=Lc_0$ by the chain rule. We use
$$
                       H(Z\bmod3^m)=\gamma m+o(m)                \tag{3}
$$
which we derive in the next paragraph. For $m$ just below
$pL$, the prefix determines $Z\bmod3^m$ except on an exponentially
small binomial event. Hence
$Lc_0\le Lh-\gamma m+o(L)$ at $m=\lfloor(p-\epsilon)L\rfloor$.
Sending $\epsilon$ to zero and using the block lower bound gives
$$
                      c_0=G,\qquad H(w_{[0,l)}\mid Z)=lG.         \tag{4}
$$

For completeness, (3) does not require a second dimension input.
Fix L so large that $Lh-H(\mathrm{Bin}(L,p))>rL$.
In the iid block model conditioned on the entire grade sequence,
the mutual information between the first N blocks and Z is then
exactly $NrL$, by FINITE and the chain rule. To localize it,
let $J$ be their total grade and $Z_J=Z\bmod3^J$. Given the
grades, the information about the **first** block in Z is
approached by that in the first m blocks' worth of trits as
$m\to\infty$, by martingale convergence. For each successive
block the same holds with m the number of blocks remaining,
since the already read affine prefix is invertible onto its
trit cylinder, and future bits given grades are independent
of earlier blocks. Summing by Cesàro yields
$H(Z_J\mid\mathrm{grades})\ge NrL-o(N)$.
Replacing J by $\lfloor NpL\rfloor$ costs at most
$\gamma\mathbb E|J-\lfloor NpL\rfloor|=O_L(\sqrt N)$.
Monotonicity and the alphabet bound prove (3).

Write $\mu_z$ for the law of the real B conditional on $Z=z$.
For almost every z, this law gives full mass to a countable
union of restrictions with interval bounds
$$
                   \mu_z^{\rm res}(I)\le C |I|^s
                         \qquad(s<G/u\text{ fixed},\ 0<s<1).      \tag{5}
$$
More precisely use restrictions of the conditional **path**
law, then project. The conditional probability of the first n
bits along a path is $2^{-Gn+o(n)}$ almost surely. It is the
product of the one-bit conditional probabilities at the successive
suffix trit addresses, by independence and affine inversion.
Apply the ergodic theorem to their negative logarithms, of
mean G by (4). Also $d_n=un+o(n)$ and $B(\sigma^n\omega)\le
2^{o(n)}$ eventually, the latter by the positive moment and
Borel–Cantelli. Disintegrate these full-measure statements and
restrict to the sets where all three estimates with tolerance
$\epsilon n$ hold for all $n\ge N$. These sets exhaust the
conditional path measure. At fixed grade the length-n intercepts
for a given z are spaced at least $2^{-d_n}$ apart, since their
integer numerators are distinct and congruent modulo $3^{|w|_1}$.
For an interval of length $2^{-un}$ the possible prefixes on
this restriction therefore number at most
$O((n+1)2^{3\epsilon n})$, using the tail bound. Multiply by
$2^{-(G-\epsilon)n}$ and take $\epsilon$ small for (5).


## 3. Comparing the scales

Use two-sided sequences with shift $\sigma$, padding both ends
of each finite word with zeros. Define $d_j$ on both sides
by $d_0=0,\ d_{j+1}-d_j=1-\gamma b_j$. We use a real scanner
at level q. It returns the shifted sequence and overshoot
$$
      i(q)=\min\{j:d_j>q\},\qquad
      C_\omega(q)=(\sigma^{i(q)}\omega,d_{i(q)}-q).
$$
This is defined whenever $d_j\to\pm\infty$ at the corresponding
two ends. The overshoot belongs to $(0,1]$. The space of scanner
states consists of $(\omega,v)$ where $0<v\le1$ and
$d_j+v\le0$ for all $j<0$, with the same end conditions.
It has a measurable translation flow
$$
        S_s(\omega,v)=C_\omega(s-v),\qquad
        S_s C_\omega(q)=C_\omega(q+s).
$$
The natural scanner law for tilt p is
$$
      d\Pi_p(\omega,v)=u^{-1}
           \mathbf1_{\{d_j+v\le0\ \forall j<0\}}\,
                   d\mathbb P_p(\omega)\,dv,\qquad 0<v\le1,      \tag{6}
$$
where $\mathbb P_p$ is the two-sided Bernoulli law.

Here are the required sampling facts, including the treatment
of nonmonotone scales. At a uniform letter i of any sequence
of our length-n words the shifted sequence tends in law to
$\mathbb P_p$. For every $\eta>0$, apart from a fraction
$\eta+o(1)$ of i, one has
$$
       d_{i+l}-d_i\ge ul/2,\qquad
       d_i-d_{i-l}\ge ul/2\qquad (l\ge K_\eta)                    \tag{7}
$$
with a fixed sufficiently large $K_\eta$. To see this, group
the bits in disjoint length-k windows. Their empirical
distribution tends to the Bernoulli block law since any
aligned limiting law is shift-by-k invariant, and its mean
over k translates is the Bernoulli law, ergodic for that shift.
Windows with drift below $3u/4$ thus have limiting density
tending to zero as k grows. Every interval of length at least
$C_u k$ violating the claimed bound has at least a fixed
positive fraction of bad sites, allowing two partial windows.
Padding with zeros cannot introduce low drift. A disjoint
greedy selection of witness intervals in decreasing order of
length has triples covering all the witnesses, so the number
of possible endpoints is bounded by a constant times the number
of bad sites. This proves (7), including the harmless effect
of the partial final window. All bounds are uniform over the
word families. Also $d_i=ui+o(n)$ uniformly on $0\le i\le n$.
Indeed any macroscopic prefix has Bernoulli limiting frequencies
by decomposing the full empirical law into that prefix and its
complement and using extremality. A contradiction subsequence
then gives uniformity.

Consequently $C_\omega(q)$ at a uniform $0\le q\le D$ converges
in law to (6), for $d_n/D\to1$. To see this, sample i uniformly
in the word and v uniformly in $(0,1)$, independently. Retain
the sample precisely when all $d_j\le d_i-v$ for $j<i$.
Then $q=d_i-v$ samples Lebesgue levels with weight $1/n$,
up to the ends. Indeed the retained intervals for successive
first crossings are disjoint and cover the levels traversed.
The missing or extra levels have total length $o(n)$ by the
uniform drift estimate. The test of the whole past can be
truncated by (7). This gives (6) and also its normalization.
Invariance under $S_s$ follows by shifting the uniform q
by s, using (7) to test any fixed shift with a finite window
up to arbitrarily small probability. Boundary equalities in a
finite window have probability zero by the continuous v.

This law is ergodic even under the dense subgroup generated by
$1,\gamma$. For clarity, $S_s$ acts strongly continuously on
$L^2(\Pi_p)$, first on bounded continuous finite-window tests
since almost every level is interior to its first-crossing
interval, then by density and invariance. Thus an invariant
set for that subgroup is invariant modulo null sets for
each real shift. Along almost every Bernoulli path its indicator
is essentially constant in q. Indeed invariance and Fubini
give this first on pairs consisting of a level in the
first-crossing interval at zero and any other level, then
for each integer translate of the path. These intervals
cover the line. The resulting path value is shift-invariant
because shifting the word merely translates the levels.
Bernoulli ergodicity proves the claim.

## 4. Two scanners at the same level are asymptotically independent

Under (2) take q uniform in $[0,D]$ independently. We claim
$$
   \big(C_{\omega_1}(q),C_{\omega_2}(q)\big)
                          \Longrightarrow\Pi_{p_1}\times\Pi_{p_2}.
                                                                    \tag{8}
$$
Begin in the first path at uniform **letter** i and take
$v\in(0,1)$ independently uniform. Observe
$$
      \omega=\sigma^i\omega_1,\qquad v,\qquad
                   g=C_{\omega_2}(d_i(\omega_1)-v).
$$
Pass to a subsequential law m on sequences and closed overshoot
intervals. The first marginal is Bernoulli-$p_1$, independent
of v. The g marginal is absolutely continuous with respect
to $\Pi_{p_2}$. Indeed after deleting an arbitrarily small
fraction of i by (7), the levels $d_i-v$ have density at
most $C_\eta/n_1$ with respect to Lebesgue measure. If several
retained i supply the same level, the earliest one's (7)
forces them all to be within bounded distance. This bound
holds for each fixed pair of paths, without independence.
Levels outside $[0,D]$ have negligible additional mass.
By testing bounded continuous functions and then measurable
sets, the limiting marginal is bounded by $C'_\eta\Pi_{p_2}$
up to additive error $\eta$ for every $\eta>0$.

The limiting law is invariant under
$$
    (\omega,v,g)\longmapsto
               (\sigma\omega,v,S_{1-\gamma\omega_0}g).           \tag{9}
$$
In fact this is exactly advancing i one step, with negligible
boundary error. To justify passage to the limit for a negative
or positive bounded scanner shift, truncate the search for
its first crossing to a fixed window. By the preceding density
comparison and (7) on the second path, the error probability
can be made arbitrarily small. In this comparison a uniform
level on the second path gives any letter weight at most
$1/D$, so (7) still applies. Equalities at the window's tests
are null by absolute continuity. This also justifies any
fixed finite list of such shifts.

Write $h,r,G$ for the first path's constants. In m reveal
the state $(v,g)$, the full past of $\omega$, all its grades
in length-L blocks aligned at zero, and the trit address Z
of its future. Then
$$
  H_m(\omega_{[0,L)}\mid v,g,\mathrm{past},\mathrm{grades},Z)
                                  \ \ge\ LG-\log(L+1).            \tag{10}
$$
To prove this, start with finite windows of the past and
grades, finite partitions of $v,g$ with null boundaries, and
the trit residue supplied by a fixed number of blocks from
the current one onward. The residue here is modulo three to
the total grade of those blocks, so it is finite-window data.
Condition further in the finite sample on i, v, the whole
second word, the entire preceding first prefix and all block
grades at the indicated alignment. These determine g and
the trit residue, the latter by undoing the prefix from
$y_1$. Only boundary windows require discarding. At each of
the L alignments, the chain rule for full first blocks
conditional on the second word and the grades costs at most
$\log(L+1)$ per block for giving the grades and $O(L)$ in all
for the incomplete ends. Before giving grades,
$H(\omega_1\mid\omega_2)=G n_1+o(n_1)$ by (2) and the support
sizes. Averaging over positions, passing to m, then refining
the tests proves (10). The future grades sum to infinity
almost surely.

We next remove Z from (10) and recover the **full** Bernoulli
rate. Use the stationary length-L block process under (9)
iterated L times. Take as finite environment at each block
its grade and a finite partition of $(v,g)$ at that date.
The entire environment is determined by the grades and
initial $(v,g)$, since (9) translates the scanner over a
block by L minus $\gamma$ times its grade. Thus the entropy
with this environment, the block past and Z given is at least
the right side of (10). On almost every ergodic component the
first path is still Bernoulli, by ergodicity under shift by L.
Write $h'$ for its block entropy conditional on block past
and the entire environment there. By [FINITE §1 (3)][F] the
corresponding entropy with Z added is $(h'-rL)_+$. The component
of this finite process is known from its past by backward
averages, so the two entropies are the averages of the
component values. Since $0\le h'\le Lh$,
$$
 Lh-h'\ \le\ (h/G)\big(LG-(h'-rL)_+\big).
$$
Average and refine the partition of $(v,g)$. By martingale
convergence this gives
$$
 H_m(\omega_{[0,L)}\mid v,g,\mathrm{past},\mathrm{grades})
                                \ge Lh-(h/G)\log(L+1).
$$
The left side is at most $L H_m(\omega_0\mid v,g,\mathrm{past})$,
by (9) and the chain rule. Therefore
$H_m(\omega_0\mid v,g,\mathrm{past})=h$. We claim the **whole**
first sequence is independent of $(v,g)$. To see the past part
explicitly, the same argument at each date gives independence
of the future of that date from its scanner and v. The scanner
at date zero is its translate by the displacement up to zero.
That displacement depends on earlier bits. We verify below
that the conditional scanner laws are invariant under each
possible translation, which removes this dependence too.

Indeed conditional on v let $\lambda_v$ denote the scanner law.
By independence of the first bit from this state and by (9),
$$
   \lambda_v=(1-p_1)(S_1)_*\lambda_v+
                         p_1(S_{1-\gamma})_*\lambda_v .
$$
Iteration gives the translate mixture over
$n-\gamma\,\mathrm{Bin}(n,p_1)$. Its distance in total variation
from the same mixture shifted by $\gamma$ tends to zero by
unimodality and the vanishing maximum binomial probability.
Hence $\lambda_v$ is invariant under $S_\gamma$, and then
under $S_1$. For any fixed past length j, independence of the
word from date $-j$ onward from the scanner at $-j$, conditional
on v, follows by the forward chain rule using (9). Translating
that scanner by the observed j-bit displacement preserves
$\lambda_v$. This proves the asserted whole-sequence independence.

Finally apply the retention rule of §3 to the first path.
The first scanner has law $\Pi_{p_1}$, and the second scanner
given the first has law $\lambda_v$ at the observed overshoot.
Its marginal is $\Pi_{p_2}$ by uniform level sampling. But the
latter law is ergodic for the same countable translation subgroup.
Consequently the mixture of invariant laws $\lambda_v$ giving
it is trivial, for almost every retained v. This proves (8).


## 5. Conditional laws at a first crossing

For uniform q as in (8) expose q and both prefixes through the
first crossings, meaning all bits strictly before their indices
$i_1,i_2$. Discard the $o(1)$ probability of reaching padded
bits or a final incomplete test window. Let $\mathcal M_D$
be the conditional law given these data of the two remaining
real intercepts, using zero padding to the right. We have
joint convergence in distribution, in the weak topology on
probability measures,
$$
 \big(C_{\omega_1}(q),C_{\omega_2}(q),\mathcal M_D\big)
   \ \Longrightarrow\
       \big((\omega'_1,v_1),(\omega'_2,v_2),
             \mu^{(1)}_{Z(\omega'_1)}
                      \otimes\mu^{(2)}_{Z(\omega'_2)}\big),       \tag{11}
$$
where the first two entries on the right have the product
law of (8). In particular, this gives a product limit for the conditional
laws themselves.

Here are details. First consider one path at a uniform letter
i. Give i, its entire preceding prefix and the **whole other
path**. The average conditional entropy of its next l bits
tends to $lG$ for each fixed l. This follows by summing
the chain rule over sliding l-blocks, with multiplicity l
except for the ends, and using (2). Among the known data
is the first m trits of the current terminal. Jointly with
the next l bits these converge to the corresponding Bernoulli
finite test $(Z\bmod3^m,\omega_{[0,l)})$. Indeed for fixed m
the probability of not obtaining m ones within the next K
bits tends to zero in the iterated limit, by empirical
frequencies. The additional entropy of the l bits when
conditioning only on the m trits therefore has upper limit
$H(\omega_{[0,l)}\mid Z\bmod3^m)-lG$, tending to zero by
(4). Conditional relative entropy and Pinsker's inequality
show that the actual conditional law is close in mean total
variation to the Bernoulli conditional kernel for those m
trits, in this same iterated limit. In this argument the
finite-word conditional given m trits converges to the
Bernoulli one in mean since their joint alphabet is finite.

This approximation survives first-crossing sampling since
each letter gets weight at most $1/D$ for fixed paths and
$q$ is independent before the prefix test. The selection
of letter i is known from q and the prefix alone. Hence
giving q as well does not alter the conditional law given
the prefix and entire other path at that letter. In the
joint conditional distribution with just the two prefixes
and q, one may therefore replace each l-bit block in turn
by its m-trit kernel with the same vanishing average error.
Formally, for bounded tests on the two blocks, condition
first on the entire second path and the first prefix and q,
then average the error back to the two-prefix conditioning.
The first kernel is measurable from that conditioning.
Now do the same with the second block. This gives a product
kernel even for the joint laws (2).

For each fixed m, trit addresses at the scan are identified
in the limit by finite windows as above. Letting m increase
gives the full conditional kernels by martingale convergence.
Finally the real suffix is approximated by its first l terms
in probability, uniformly in the iterated limit, by (7) and
the geometric bound on later terms. This works for the
conditional laws in mean bounded-Lipschitz distance by
averaging the same truncation error capped at two. These
finite approximations and (8) prove (11).

## 6. Projection and entropy

In the limit of (11) consider the random projected law
$$
        \mathcal N=\mathcal L\big(
               2^{-v_1}b_1+c 2^{-v_2}b_2\big),
       \qquad b_a\sim\mu^{(a)}_{Z(\omega'_a)}
             \text{ conditionally independently}.
$$
For almost every choice of the scanner states,
$$
                   \liminf_{L\to\infty} H_L(\mathcal N)/L
                                                      \ge\alpha. \tag{12}
$$
In fact one may first restrict both b's to bounded intervals
of positive conditional mass and renormalize. The scanner
law is absolutely continuous relative to the product of
Bernoulli path laws and Lebesgue overshoots. For almost every
pair of paths use (5) with $s_a<G_a/u_a$. On the product of
two such restricted path measures the planar law has ball
masses $O(\rho^{s_1+s_2})$. Thus its t-energy, the integral
of inverse t-th powers of distances over pairs, is finite for
$0<t<\min(1,s_1+s_2)$ by geometric summation. Averaging the
projected inverse t-th power over $v_1,v_2$ costs at most a
constant times the same planar inverse power. Indeed integrate
in the coefficient of the larger coordinate difference,
whose density is bounded on a finite interval, and use $t<1$.
Hence almost every projection has finite t-energy on the
restrictions. Its sum of squared grid masses at resolution L
is $O(2^{-Lt})$, so its entropy after normalization is at
least $Lt-O(1)$. Use increasing restrictions, concavity of
entropy and a countable sequence of t tending up to $\alpha$
to obtain (12). These projections have no atoms, also for
the full measures, by exhaustion. This proof does not require
absolute continuity at the borderline $G_1/u_1+G_2/u_2=1$.

It remains to pass from local to global resolution. Take a
subsequence where $c_D\to c\ne0$ and write $X=B_1+c_D B_2$.
For fixed positive integer L use differences
$H_{q+L}(X)-H_q(X)$, which are conditional entropies by
nesting. Give the two prefixes and further condition on
whether both remaining real intercepts lie in $[0,K]$ for
a fixed K. Ignore the nonnegative contribution of a failure.
On success the variable X is a known translation of
$$
            2^{-q}\big(2^{-v_1}b_1+c_D 2^{-v_2}b_2\big)
$$
in the finite scanner notation. Its coarse entropy given
the prefixes and success is at most $O_c(1+\log(1+K))$,
by the support length. The fine entropy is at least the
resolution-L entropy of the parenthesized term minus one,
since a translated cell overlaps at most two cells.
Consequently, integrating in q and using (11),
$$
 \liminf_D \frac1D \int_0^D
         \big(H_{q+L}(X)-H_q(X)\big)\,dq
 \ \ge\ \mathbb E\big[m_K H_L(\mathcal N_K)\big]
                              -O_c(1+\log(1+K)),                 \tag{13}
$$
where $m_K$ is the limiting conditional success probability
and $\mathcal N_K$ the normalized projected law after success,
with zero product at $m_K=0$. Here we use that (5) implies
no atoms in either coordinate, and (12)'s energy proof gives
no atoms at projected grid boundaries. The finite-grid
mass-weighted entropy on the bounded support therefore
passes to the limit.

The integral on the left before division by D is at most
$L(H_D(X)+L+2)$ by cancellation of the internal intervals
and the elementary bound for at most L extra bits. Take a
subsequence attaining the lower entropy limit, divide by L
and send L to infinity, using (12) and Fatou, then let K
increase to infinity. This proves the lower bound in (1).
The upper bound by $\alpha D+o(D)$ follows from (2) and
the support length $2^{o(D)}$ for the intercepts, the latter
by $d_i=ui+o(n)$ uniformly. This completes the proof.

[check_project.py](check_project.py) checks the finite affine
spacing, suffix and scanner identities with exact rationals.
It does not test the limit argument.

The small-set conclusion does not give a bounded density,
a sharp collision exponent for two copies, or pointwise
convergence of any individual inverse count. In particular
the critical series of [ATOMS](ATOMS.md) remains undecided.

[F]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/FINITE.md
[P]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/PRESSURE.md

