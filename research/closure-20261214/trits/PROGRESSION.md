# Smooth progressions give independent precritical grade processes

**Proposed written lemma with the sources below.** The progression steps can be exponentially large in the number of observed dates and the translations are unrestricted. This version is useful after conditioning the two inverse targets in [INTERSECTION](INTERSECTION.md) on a common binary prefix of linear length.

We combine [PR 212, the quantitative common-tape estimate (2)][P] and [PR 230, FLOW][F] with the dependencies stated there, including the logarithm bound and the Subspace Theorem. The one-progression assertion and the independent-map argument are from FLOW. [COALESCENCE §1][C] already uses the same maps with multiple starts on one common family. The two fixed multipliers here give distinct families even at equal running grades.

[P]: https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/PRECRITICAL_PAIR_WORDS.md
[F]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[C]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md

Put $\alpha=\log_2 3,\ \mu=1-\alpha/2$, and use the forward shortcut $T$ and cumulative odd count $Q$. Fix distinct positive odd integers $B_1,B_2$ prime to three. Let $M\to\infty$ and choose $v$ uniformly from $V$ consecutive integers, with $\log_2 V/M\to\lambda>0$. Consider
$$
           x_i=a_i v+c_i,\qquad a_i=B_i3^{e_i},\qquad
           e_i\ge0,\quad e_i/M\to E\quad(i=1,2).
$$
The integer translations $c_i$ are arbitrary with both inputs positive on this interval. Set $L=\lambda+\alpha E$.

**Lemma.** Jointly over the two coordinates and any finite list of positive times $s<L/\mu$,
$$
       \left(\frac{Q_{\lfloor sM\rfloor}(x_i)-\lfloor sM\rfloor/2}
                           {\sqrt M}\right)_{i,s}
$$
converges in law to the corresponding evaluations of two independent Brownian motions of variance rate $1/4$. The assertion holds along every such parameter sequence.

## 1. Tapes at one date and at several separated dates

Use the prospective maps of [FLOW §4][F], with base-two sizes and scaling $\sqrt M$. Write $n_s=\lfloor sM\rfloor$. On a short interval $[s,t]$ of positive starting time, and for $z$ a deterministic real input, put $k_s(z)=\lfloor n_s/2+z\sqrt M\rfloor$. In coordinate i the map is
$$
 F^i_{s,t;M}(z)=
  \frac{k_s(z)+Q_{n_t-n_s}(\lfloor3^{k_s(z)}2^{-n_s}x_i\rfloor)-n_t/2}
       {\sqrt M}.
$$
At time zero use input zero only and the actual $x_i$. Every individual coordinate has the order and polynomial offset comparisons of [FLOW §3][F] on sufficiently short intervals. Indeed its progression has odd step with prime factors in a fixed set and $\log_2 a_i/M\to\alpha E$. Fix a strict precritical horizon $s_*<L/\mu$. The short interval cutoff below is a sufficiently small fixed constant depending only on $\lambda,L,\mu,s_*$.

For a finite list of deterministic inputs at one positive starting date $s$, take
$$
 g=\min_{i,z}(e_i+k_s(z)),\qquad
 U=3^g2^{-n_s}v,\qquad b_{i,z}=B_i3^{e_i+k_s(z)-g}.
$$
All the requested states are
$$
             \lfloor b_{i,z} U+\theta_{i,z}\rfloor,\qquad
             \theta_{i,z}=3^{k_s(z)}2^{-n_s}c_i .
$$
Here $g/M\to E+s/2$ and $\max b_{i,z}=2^{o(M)}$. Use the record consisting of $\lfloor U\rfloor\bmod 2^{h}$ and $\lfloor 3^D\{U\}\rfloor$, with $h=n_t-n_s$ and $D=o(M)$ large enough that $\max b_{i,z}/3^D=o(1)$, for example the ceiling of $\log_3\max b_{i,z}+\sqrt M$. Each requested floor modulo $2^h$ is then fixed by the record except when the fractional cell meets a rounding boundary. Under uniform records this has probability $O(\sum_{i,z}(1+b_{i,z})/3^D)=o(1)$. This remains true for arbitrarily large translations.

For any fixed family of strictly separated short intervals beginning at positive dates with sufficiently small **total** duration, these records are jointly uniform and independent up to $o(1)$ in total variation. To detail the changes from [FLOW §2][F], the torus slopes for those intervals are $3^{g_j}2^{-n_{t_j}}$ with $g_j/M=E+s_j/2+o(1)$. Use the same Subspace Theorem argument on the forms with numerator coordinates $2^{N-n_{t_j}}u_j3^{g_j}$, where $N=\max n_{t_j}$, and the possible nearest-integer coordinate. Each frequency satisfies $1\le |u_j|\le2^{h_j+\xi M}$ on the nonzero support. With
$$
             d=\min(\lambda,L-\mu s_*)>0
$$
take total duration less than $d/100$, and choose $\xi$ with the number of intervals times $\xi$ less than $d/100$ and $\xi$ smaller than half every positive gap and first start. A violation of the desired lower bound $2^{(-\lambda+d/4)M}$ for distance to the nearest integer would give the product of absolute values of the forms at most
$$
              2^{(-\lambda+d/4)M}\prod_j |u_j|,
$$
or this quantity divided by $|u_j3^{g_j}2^{-n_{t_j}}|$ for one j when the nearest integer vanishes. The divisor is at least $2^{(-\lambda+d-d/100+o(1))M}$. These bounds are exponentially small in $M$, with all heights at most exponential. The dimension-one zero-nearest-integer case is already excluded by the same divisor bound. The remaining contradiction with a fixed rational relation uses the separated 2-adic valuations as in FLOW, unchanged by all the powers of three. This proves the desired lower bound. The same Fejér smoothing as there has $2^{(d/50+o(1))M}$ or fewer frequencies and permits $3^{D_j}=2^{o(M)}$ subdivisions in the fractional records. In particular the $o(M)$ error in the powers and in the resolution costs no fixed slack.

At one interval and for **one** fixed input to each coordinate, condition on its uniform fractional record, away from rounding boundaries. The two inputs for the next $h$ steps are then affine functions of the same uniform binary residue, with odd slopes $B_i3^{e_i+k_s(z_i)-g}$ and arbitrary integer offsets. By [P, (2)][P] their paired departure signs have vanishing mean product in probability. The estimate is uniform for the indicated exponents, which differ by at most $O(M)$, and for all offsets. Use a Haar extension of the residue for the martingale calculation. Each next centered parity is a predictable sign times a common fresh symmetric sign divided by two, since the coefficient of the unread binary digit is odd. The two diagonal predictable brackets scaled by $M$ are $(t-s)/4+o(1)$ and the cross bracket tends to zero by the paired sign estimate. Equivalently apply that estimate at a finite grid of intermediate positive fractions of the interval and use the uniform Lipschitz bound for the rescaled brackets. The bounded-increment martingale central limit theorem gives two independent centered normal increments. At time zero the identical calculation applies to the actual progressions by complete periods since $2^h=o(V)$. We need only the two-point input law here, one input from each coordinate.

## 2. Independence and propagation

For completeness we specify why local pair estimates extend through the long horizon. Take joint subsequential limits of the two countable arrays of evaluations as in [FLOW §4][F], on rational inputs and the countable list of cuts, subdivisions and inward deletions there. The limit is a pair of nondecreasing maps on each interval, extended by right limits. Each coordinate is almost surely continuous at every fixed input, by the mean identity and monotonicity. The two marginal families retain all the order comparisons, inward approximation and composition identities of FLOW, including the propagation of the actual input by these maps. These conclusions are statements of each marginal limit with the given progression parameters. They hold simultaneously on the joint limit. Independence of the **pairs** of maps on separated intervals of small total duration follows from §1 on finite evaluations and then on the countable arrays. The marginal inward approximations of FLOW (9) pass this to touching intervals and ones beginning at zero.

Apply [FLOW §1][F] to the pairs. Here are details of the vector modification. On resampling one of $m$ independent subinterval pairs in an interval, the expected absolute change just after that subinterval for each tested coordinate is $O(m^{-1/2})$ by the marginal variance. Later common submaps preserve this expected absolute gap separately in each coordinate by monotonicity and the mean identity. A bounded Lipschitz test of finitely many evaluations of both maps thus changes in mean square by $O(m^{-1/2})$. The orthogonal product projection onto terms depending on at most $m^{3/4}$ subintervals approximates that test in $L^2$ with error $o(1)$, by the sum of resampling errors as in FLOW. Products of the projections on any fixed number of disjoint intervals, and the products of their squares, have exactly the independent expectations for large $m$ because each expanded term uses a total duration $O(m^{-1/4})$. Cauchy–Schwarz in the telescoping replacement now proves independence of the pairs over a fixed short partition of arbitrary total duration within the horizon. Independence inside a pair as entire maps was never assumed.

On this partition, each actual grade at the next cut is given by the corresponding limit map acting on the preceding grade, in the limit. This follows from the marginal order-bracket argument in FLOW. At each transition the input pair depends only on earlier maps and is therefore independent of the new pair. By the deterministic-input result of §1 the conditional increments are independent centered normals of variance one quarter of the interval length, regardless of the current input pair. This proves the lemma on every subsequence.

## 3. Fixed finite families and signs

The same conclusion holds for any fixed finite list of **distinct signed** odd $B_i$ prime to three, still requiring actual inputs positive. For positive distinct $B_i$ use all the arms on the same uniform residue. Each pair has the same vanishing cross bracket, so the multivariate martingale theorem gives independent increments on the whole fixed list. The record and map arguments use only fixed finite sums of the estimates in §§1–2.

For a negative coefficient reindex the progression in decreasing order for every individual application of FLOW. The joint record construction in §1 permits signed $b_{i,z}$, using $|b_{i,z}|$ in all size and rounding bounds and a common $v$. We give the details of the sign change in the use of [P, (2)][P], whose stated slopes are positive. At any prefix the ratio of the two coefficients in the unread variable is still $B_j3^l/B_i$, a binary unit, and the next parity of each coordinate is still a common fresh bit or its complement. The affine line argument is on the binary integers. In particular, the hold through the next unequal parity is obtained by exposing the valuation of the difference of the states plus one for the unequal step. While parities agree, their difference is multiplied by either $1/2$ or $3/2$. The initial affine difference has slope of valuation $v(l)=v_2(B_j3^l-B_i)$, so its valuation is either fixed below $v(l)$ or has law $v(l)$ plus a geometric valuation. At a mixed departure the grade difference moves by a symmetric sign. The level sets for direction residues and high valuations are unchanged in form since three has order $2^{h-2}$ modulo $2^h$ for $h\ge3$. If $|B_i|\ne|B_j|$, the upper bound on $v(l)$ follows also by bounding
$$
                    v_2(B_j^2 3^{2l}-B_i^2)
$$
by the positive-coefficient logarithm estimate in [P]. If $B_i=-B_j$, then $v(l)=v_2(3^l+1)\le2$ for every integer $l$. These are the only facts about the coefficients used in the holding-time, direction-occupation and dyadic line-incidence proof there. Hence the paired sign conclusion and the entire argument above apply also to these signed lists.
