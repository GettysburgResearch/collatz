# Multipliers separated by up to the full logarithmic scale

**Proposed theorem with research inputs.** Consider shortcuts at comparable ordinary sizes, with multipliers of the form
$$
 b_k=2^{[k]_d},\qquad d=2-\gamma,\qquad
 \gamma=\log_2 3,\qquad [k]_d=k-d\lfloor k/d\rfloor .
$$
We extend the multiplier case of [Colors](COLORS.md) from $|k|=O(\sqrt R)$ to $|k|=O(R)$. Here R is log height above the cutoff. Distinct groups of indices separated by much more than $\sqrt R$ give independent samples. Within each group the old coalescence law applies. The conclusion holds along every such sequence, with no averaging over the multipliers. [Lifts](LIFTS.md) applies the result to arithmetic progressions of power-size modulus with individually specified low bits.

The inputs are [Colors §§2–4](COLORS.md), [Two groups §1][g], [Replicas §3][p] and the estimates cited there. The arithmetic used here is only the qualitative rational Subspace Theorem for the places $\infty,2,3$ in the form of [Bands §5][b] at fixed dimension and fixed saving. One can instead assume the indicated fixed-parameter cases of that paper's external hypothesis. No arithmetic input is needed when all the indices differ by $o(R)$. The proof modifies the short substitutions of [Replica law §5][r] and [Full shift §3][f]. A large spread in entering dates requires a different initial period calculation.

## 1. The laws

Let $B\ge1,\ R\to\infty,\ w=d/2,\ N=R/w,\ X=B2^R$. Use x uniform real or integer on $[c_1X,c_2X)$ for fixed $0<c_1<c_2$. Use a fixed number of integer indices $k_i=O(R)$. The starts are
$$
                       \lfloor b_{k_i}x\rfloor.
$$
Use a partition into groups C with integer centers $k_C=O(R)$ such that
$$
 \frac{k_i-k_C}{\sqrt N}\longrightarrow z_i\qquad(i\in C),
       \qquad |k_C-k_{C'}|/\sqrt N\longrightarrow\infty
                                 \qquad(C\ne C').                         \tag{1}
$$
Within C take standard coalescing Brownian motions $Z_i$ starting at $z_i$. Distinct groups have independent processes. Define $\mathcal P$ by putting i and j together just when they are in the same group and $Z_i(1)=Z_j(1)$.

* For $B\to\infty$, let $L_B(n)$ be first arrival at most B, with one extra symbol for nonarrival. Nonarrival probabilities are $o(1)$. The partition by equality of the $L_B$ converges in total variation to $\mathcal P$. In the same law one may ask for each nonempty subset of arms whether their paths before first arrival have a common integer. Precisely the subsets inside a class give yes in the limiting law.
* For B fixed take a fixed countable label F invariant under the shortcut T above B. The joint law of its values converges in total variation to the law obtained by coloring each class of $\mathcal P$ independently with the natural distribution of F.

These statements include arbitrary bounded scaled positions in (1) without convergence, by using their actual values as the Brownian starts. For positions varying on compact sets, couple by putting the combined finite list into the same coalescing motions. Each pair started within $\delta$ coincides after any fixed positive duration except with probability $O(\delta)$ by reflection. Integer versus real x and any fixed-for-the-sample additive errors of absolute size $2^{o(R)}$ before rounding are covered as in [Colors §2](COLORS.md).

In particular the error in the following uniform statement is $o(1)$, with the constant in $|k_i|=O(R)$ fixed. Use one group and start at the actual $k_i/\sqrt N$, even when unbounded. To see this, on any subsequence choose a further one on which each scaled separation converges in the extended reals. Separate indices into groups at bounded differences. In the Brownian model these groups approach one another by a vanishing time-one probability, by the marginal maximal inequality. Within each group the previous continuity argument applies after recentering.

## 2. Independent short binary periods

We work at first with real x. Along a subsequence combine groups C into larger sets A according to equality of the limits of $k_C/R$. These limits may be assumed to exist. Take a base index $a_A$ in each set, one of its $k_C$, and put $x_A=b_{a_A}x$. Write
$$
 m_l=\lfloor l/d\rfloor,\qquad h_l=2m_l-l,\qquad
 b_l=3^{m_l}2^{-h_l},\qquad
 M_i=m_{k_i}-m_{a_A},\qquad \nu_i=h_{k_i}-h_{a_A}\quad(i\in A).
$$
All these $M_i,\nu_i$ are $o(R)$. The multiplier from $x_A$ to the start of arm i is $3^{M_i}2^{-\nu_i}$. It enters at calendar date $\nu_i$ with grade $M_i$, incrementing the grade at every odd step. Write $P_i(v)$ for the grade at date v.

For an even t with $t/R$ tending to a sufficiently small fixed positive constant, we need all parities through calendar date t. Allow two translated copies, replacing x by $x+z$ or $x+z'$ for fixed shifts of magnitude $o(X)$. For A put $M^*_A=\min_{i\in A}M_i$. The entire prefix information for that set, including both copies, depends on x via
$$
              \theta_A x\bmod1,\qquad \theta_A=3^{M^*_A}2^{-t}b_{a_A}.
$$
Indeed increasing x by $1/\theta_A$ adds $3^{M_i-M^*_A}2^{t-\nu_i}$ to the launch. Over one such period each input floor has $2^{t+o(R)}$ discontinuities.

**Claim.** The law of all these prefixes is at distance $o(1)$ in total variation from the law obtained by drawing independent uniform phases for the different A, keeping both copies at the same phase within each A. This holds uniformly over the two translations.

For one A it follows from $X\theta_A\gg 2^{R-t+o(R)}$. In general, for all integer tuples $j_A$ with $0<\max|j_A|\le 2^{3t}$ we have
$$
                         \left|\sum_A j_A\theta_A\right|
                                 > 2^{-R/2}.                              \tag{2}
$$
Here is a proof. Restrict to the nonzero entries. One entry suffices trivially. The rational coordinates $U_A=j_A\theta_A$ are integral outside two and three, the log height of their primitive integer vector is $O(R)$ and each pair has three-orders differing by $\gg R$. Indeed $m_{a_A}/R$ have distinct limits, the $M_A^*$ are $o(R)$ and $|v_3(j_A)|\le 3t/\gamma$. This works once the upper bound for $t/R$ is small enough. The primitive log height therefore tends to infinity. Use coordinate forms except for replacing one by the sum at infinity. A violation of (2) gives product at the three places at most
$$
                2^{-R/2+t+o(R)} \prod_{j_A\ne0}|j_A| .
$$
Primitive scaling cannot increase this bound, since outside two and three only division by common factors may be required. At sufficiently small $t/R$ this is $\le 2^{-R/4}$. [Bands §5][b] with a fixed parameter then gives a nonzero bounded-height relation, impossible by the separated three-orders. Using the qualitative theorem gives a fixed finite set of possible relations, equally sufficient.

For the claim, take any test of the prefixes bounded by one. Smooth it on the phase torus with the product of normalized Fejér kernels of order $\lfloor2^{3t}\rfloor$. In each coordinate the displacement exceeds $2^{-2t}$ with probability $O(2^{-t})$, by the bound $O(2^{-3t}/\|u\|^2)$ on the kernel. The chance of being within that displacement tolerance of any floor discontinuity is $o(1)$ under either phase law by the single-coordinate estimate and the discontinuity count. Thus smoothing costs $o(1)$. The smoothed Fourier coefficients have magnitude at most one. Each nonconstant frequency has ordinary integral $O(2^{-R/2})$ by (2), and there are at most $(2^{3t+1}+1)^{\#\{A\}}$ frequencies. This proves the claim at a sufficiently small fixed upper bound for $t/R$. This upper bound may be taken uniformly with the given finite list of distinct limiting slopes $k_C/R$.


## 3. A joint binary limit and the shorter-scale tests

For $i\in C\subset A$ use
$$
 W_i(v)=\frac{2P_i(v)-v-(k_C-a_A)}{\sqrt N}.
$$
On the independent periods of §2, take copies translated by independent uniform reals $z,z'\in[0,J]$, $J=2^{wt-R^{3/4}}$. We claim convergence of their two position processes to independent copies of $(Z_i)_i$ through time $\lim t/N$, with time measured in units N. For a single copy the same limit holds with zero translation.

Here are the details inside a single A. On its full period, reading the fractional part and then the low bits of $3^{M_A^*}2^{-\min_{i\in A}\nu_i}x_A$ gives the usual common binary filtration of [Replicas §2][p]. The real translation is fixed when reading the bits. Each active parity is a predictable permutation of the next fair bit because the current slope in the unread quotient is an odd power of three. In the translated copy, the current state has the representation
$$
             3^{P_i(v)}2^{-v} b_{a_A}(x+z)+B_i(v),\qquad
       \mathbb E|B_i(v)|\le 1+(v-\nu_i)/4.                              \tag{3}
$$
The mean bound follows from the initial floor error, the conditional mean-one gain and the expected additive term $1/4$. The correction is known after the prefix since the common high quotient cancels. Hence all corrections are bounded by $R^5$ outside probability $o(1)$.

At the latest entry, ignoring an initial interval of $o(R)$ dates, the centered positions are $z_i+o_{L^2}(1)$ by the marginal binomial law. Tightness in the continuous path metric after interpolation follows from the marginal walk invariance principle. All position limits are continuous martingales of bracket $du$ in scaled time u. For any pair their cross bracket can come only from shared-parity runs of length at least $\lceil R^{1/10}\rceil$ at equal grade. This is [Replicas (5)][p], or [Replica law (7)][r]. The proof there works with gaps $O(R)$ uniformly. The mixed-step visits to the three levels near zero are bounded independently of the initial gap, and the shared-run and mixed-clock bounds use only $\log(2+g)=O(\log R)$ at gap g. Jumps are bounded by $N^{-1/2}$ and the fourth moments of centered increments on the whole interval are bounded by the marginal laws, justifying passage of the martingale and product identities to the limit.

Different C in A cannot tie on this interval except with probability $o(1)$, by (1) and the marginal maximal inequality. Within a C in one copy the cross bracket is supported on equality of the limiting positions. Indeed the contributing steps are at equal positions and the scaled paths are tight and continuous in the limit. Moreover a first tie is followed by coalescence on this scale. At a tie (3) gives state difference at most $2R^5$ on the retained bounds. Apply [Two groups (2)][g] conditionally at the first such tie. In $\lceil R^{1/3}\rceil$ more steps a counted merger occurs except with probability $o(1)$, unless the interval already ends, in which case the change in positions is $o(1)$. One may extend the period for this prefix assertion by fresh bits. A limit pair therefore preserves its initial order, since any reversal passes through a tie. For zero limiting initial gap use the following direct bound. Up to a tie the absolute grade gap is a stopped nonnegative martingale, with expected initial value $o(\sqrt N)$ in this case. Its maximum is $o_{\Pr}(\sqrt N)$ by the maximal inequality. After a tie the preceding merger bound applies. Thus equal limiting starts stay together. Ordered continuous martingales stay together on meeting by optional stopping of the nonnegative difference.

For different copies we verify the vanishing cross bracket as in [Replicas (6)][p]. At equal grade G and at the beginning of a run of $b=\lceil R^{1/10}\rceil$ shared parities, the two states agree modulo $2^b$ by the parity bijection. Thus (3) gives
$$
       \operatorname{dist}\big(3^G2^{-v} b_{a_A}(z-z'),2^b\mathbb Z\big)
                        \le 2R^5 .                                      \tag{4}
$$
Uniformly over all dates $G=v/2+o(R)$ on an event of probability $1-o(1)$, allowing all the deterministic $o(R)$ entry parameters. For $v\le t-\eta R$ at fixed $\eta>0$, the image of the z interval in (4) has length at least $2^{w\eta R+o(R)}$. Union over the $O(R^2)$ candidate pairs $(v,G)$ costs $o(1)$ by the uniform z law, without conditioning on hitting their values. The last $\eta R+b$ steps have scaled contribution $O(\eta)+o(1)$. Send $\eta$ to zero.

These bracket rules identify the claimed joint limit. Between collisions within one group use one representative of each coalesced class, including the representatives from the other groups and copies. Their brackets are the identity until the next such collision. Continuing independently after that stopping time gives standard independent Brownian increments by the continuous martingale characterization. Restart at each collision, of which there are finitely many. This also explains why the copies are independent in the limit. For one copy translation does not change a full-period law. For several A the independent periods give the same conclusions jointly since the one-copy laws are unaffected by the shifts and the preceding argument also gives zero cross brackets between distinct A using independent bits.

A consequence used below is that for each bounded continuous test H of the exit vector, or for a fixed rectangle of position cells, and any bounded test $A_0(x)$ of a fixed finite list of floors
$$
                 \lfloor 2^{-wt} b_l x\rfloor,
$$
the index l in each floor being arbitrary, we have
$$
     \mathbb E_x H(\mathbf W(t))A_0(x)
           =\mathbb E H(\mathbf Z(\lim t/N))\,\mathbb E_x A_0(x)+o(1) .    \tag{5}
$$
The original vector in (5) has zero translation. Indeed the conditional mean of the translated H over z converges in mean square over x to the constant at right. Use §2 and the single and double laws above to compute its first two moments. Rectangle boundaries have zero limiting probability by the marginal normal laws. Translating the source interval changes its normalized integral by $O(J/X)$, and replacing translated floors by untranslated ones costs $O(J2^{-wt}+J/X)=o(1)$ by counting discontinuities. This proves (5) for tests $A_0$ uniformly bounded, allowed to vary with all parameters.


## 4. Substitution and continuation

For any fixed list of labels invariant above B, possibly varying with R and having arbitrary countable alphabets, a short substitution replaces their arguments $\lfloor b_{k_i}x\rfloor$ in joint law by
$$
     \left\lfloor 2^{-wt} b_{l_i} x\right\rfloor,\qquad
     l_i=k_C+\operatorname{nint}\big(\sqrt N\, Z_i(\lim t/N)\big)
          \quad(i\in C),                                                \tag{6}
$$
with the Brownian draws independent of x. The error in total variation is $o(1)$. Here t is as in §2, with $t\le R/4$. As throughout, $\operatorname{nint}$ uses any fixed nearest integer convention.

To verify (6), use a mesh of width at most $\delta$ on $[-K,K]$, and first choose $l_i$ by replacing the Brownian coordinate by the mesh value of $W_i(t)$. Charge the outside tails. For each candidate index l, give the lower arm grade and date
$$
           t/2+m_l-m_{a_A},\qquad t+h_l-h_{a_A}.
$$
The unrounded start is exactly the corresponding multiple of $x_A$. Its entry date differs from t by $o(R)$ and its initial centered position is $(l-k_C)/\sqrt N$. Compare at a common date $t+o(R)$ after t and all these entries, with the extra duration deterministic. By the marginal binomial laws on every fixed mesh, the chosen gap is at most $(\delta+o(1))\sqrt N$ with probability $1-o(1)$ outside the tails. The corrections in (3) for all arms are bounded by $R^5$ except with probability $o(1)$. In a comparison of two grades with gap g, the higher state equals $3^g$ times the lower plus an integer c, where $|c|/3^g\le2R^5$. This follows by cancellation of the common $x_A$ term. [Two groups (2)][g] conditionally at this comparison date gives a counted merger within $\lfloor R/8\rfloor$ steps except with probability $O(\delta)+o(1)$. The selection for this comparison uses only the prefix of the same A. These estimates need only a single period at a time for each A, which fits inside the shell with exponential margin through all dates used. All ordinary states through the comparison and merger remain above B even by $Ty\ge y/2$.

Now (5) factors off each mesh event against an arbitrary bounded joint label test of the corresponding lower arms, with $o(1)$ cost at fixed mesh. The lower indices may therefore be selected by independent-of-x Brownian draws. To restore the unrounded mesh values in (6), we use the following position stability at a shell of any log height $r\ge cR$ above B, c fixed. Changing an index l to $l'$ with $|l-l'|\le \delta\sqrt N+2$ costs $O_c(\delta)+o(1)$ in integrated probability of changing a label. Indeed use $b_l$ times the shell variable as the new source. The two multipliers are 1 and
$3^{m_{l'}-m_l}2^{-(h_{l'}-h_l)}$, with both exponents $O(1+\delta\sqrt N)$. Apply the same comparison at the later entry with $\lfloor cR/4\rfloor$ additional dates. At that entry the grade gap is at most $(\delta+o(1))\sqrt N$ with probability $1-o(1)$ by the marginal walk bound. The corrections are polynomially bounded with high probability by (3). Fixed-factor shells vary in a compact range, preserving all period estimates. Sending $\delta$ down to zero and K to infinity proves (6).

Iterate to any residual rank $r=R-wq$ with even q and $r/R\to\beta\in(0,1)$. Divide q into finitely many even pieces of positive limiting relative length small enough for each substitution. This is possible since each remaining rank is at least $(\beta/2)R$ and (2) uses only the boundedness and uniform separation of the different A at the scale R. Keep the original time unit N and centers $k_C$ throughout. For the proof at a later step with current rank $R'$ and $N'=R'/w$, (1) is simply rescaled by $\sqrt{N/N'}$, and Brownian scaling returns (6) to the original units. The estimates are uniform for the entering centered positions in any compact set. Otherwise take a subsequence on which those positions converge and use (6) and its continuity under changing Brownian starts. The boundedness and separation hypotheses for the A persist on these compact sets. The marginal normal tails allow removing the truncation. The successive roundings can be omitted in the Brownian dynamics by the coupling in §1 for each positive duration. By the Markov property this gives, in joint label law with vanishing total variation error,
$$
    \left\lfloor 2^{-wq} b_{l_i} x\right\rfloor,\qquad
    l_i=k_C+\operatorname{nint}\big(\sqrt N\, Z_i(1-\beta)\big).          \tag{7}
$$
Changing durations by $o(1)$ is harmless by Brownian continuity and position stability on the remaining shell. No assertion of total variation for rounded real positions themselves is used.

## 5. Final sampling

Apply [Colors §4](COLORS.md) to (7), using independent groups. We specify the only changes. For a fixed small $\epsilon>\beta$ freeze the classes at time $1-\epsilon$. The probability of any new meeting before time one tends to zero as $\epsilon\downarrow0$ by reflection, summing over the fixed finite pairs in common groups. We can therefore use independent normal increments of variance $\epsilon-\beta$ for representatives after the freeze, at this probability cost. Given the history and x, these representatives now have independent index draws.

Within one group the centering index $k_C$ need not be bounded in units $\sqrt N$. In the calculation of both moments of a representative's conditional symbol law, change variable to $b_{k_C}2^{-wq}x$, a shell variable at rank r. For each l the ratio $b_l/b_{k_C}$ is either $b_{l-k_C}$ or $2^{-d} b_{l-k_C}$. The extra factor costs $o(1)$ in integrated label change by [Arcsine (4)][a], or by the two-arm comparison with a bounded date and grade difference as in §4. Thus [Colors (6)–(8)](COLORS.md) apply to each representative separately, including their uniformity on a bounded set of entering positions. Specifically, letting R tend to infinity and then $\beta$ tend to zero at fixed $\epsilon$, the integrated total variation to the natural distribution tends to zero for a finite label. For first arrivals the integrated sum of squares of the conditional symbol probabilities tends to zero. The latter suffices for different representatives by Cauchy–Schwarz. The one-coordinate shell tails, countable-label truncation and nonarrival statements are as in [Colors §2](COLORS.md). Remove the position tails and let $\epsilon$ tend to zero. This proves the two laws. Applying the partition law also at $2B$ and using nesting as in [Colors §4](COLORS.md) proves the common-integer statement.

[b]: https://github.com/GettysburgResearch/collatz/blob/bf3a79dc58091db7afa33a0eac20e9a4a4070137/research/further-20261216/bands/BANDS.md
[g]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/dual/TWOGROUP.md
[p]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/renewal/REPLICAS.md
[r]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/bridge/REPLICA_LAW.md
[f]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/renewal/FULLSHIFT.md
[a]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/renewal/ARCSINE.md
