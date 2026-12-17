# What a single prescribed low binary word does to the ordinary color law

**Proposed theorem with research inputs.** Choose an integer U in a large ordinary interval. Inspect different integers $m_i+2^{h_i}U$, with the **same** U and with any prescribed low words, even those of individual hypothetical exceptional trajectories. The law at first arrival below a high cutoff, and the law of every eventual color, recover information about each original trajectory through its individual odd count $Q_{h_i}(m_i)$. This gives a zero-one discrepancy criterion for each positive integer, using an ordinary fixed label of known nonzero variance. It also gives a range of input progressions of power-size modulus on which every fixed color has its ordinary distribution.

We use [Clusters](CLUSTERS.md) with its inputs, and write $T(2v)=v$, $T(2v+1)=3v+2$ even for integer arguments of either sign. $Q_h(m)$ counts odd departures through h shortcuts. Use binary logarithms and
$$
  \gamma=\log_2 3,\quad w=1-\gamma/2,\quad d=2w,\quad
  B\ge1,\quad X=B2^R,\quad N=R/w,\quad R\longrightarrow\infty .
$$
Let U be uniform on the integers in $[c_1X,c_2X)$ with fixed $0<c_1<c_2$. The first two sections suffice for the individual-trajectory criteria, using only the multiplier case in which the indices differ by $o(R)$ in [Clusters](CLUSTERS.md). The extension to power-size moduli in §§3–5 uses the rational Subspace Theorem, as in [Bands §5][b].

## 1. Arbitrary prescribed low words of sublinear length

Take a fixed number of arms,
$$
          n_i=m_i+2^{h_i}U,\qquad
     0\le h_i=o(R),\qquad \log(2+|m_i|)=o(R),\qquad q_i=Q_{h_i}(m_i).
$$
There is no restriction on the parity words. Run standard coalescing Brownian motions for one time unit starting at
$$
                              2q_i/\sqrt N .
$$
Independently until meeting, two motions then agree forever. Take the partition by their final locations.

* For $B\to\infty$ this gives, to $o(1)$ in total variation, the partition by equality of the first visits of $n_i$ at most B. Nonarrival is negligible. For each nonempty set of arms, one can equivalently test whether their paths before first arrival contain a common positive integer. The joint answers are given by containment in classes of that same partition.
* For fixed B let F be a fixed countable-valued color with $F(n)=F(Tn)$ whenever $n>B$, with limiting natural distribution $\pi$. The joint law of the $F(n_i)$ is, to $o(1)$ in total variation, the law of coloring each Brownian class independently from $\pi$.

In particular let $D_F=1-\sum_c\pi(c)^2$. The pair discrepancies are
$$
 \begin{aligned}
 \Pr(L_B(n_1)\ne L_B(n_2)) &=
              \operatorname{erf}\!\left(
                 \frac{|q_1-q_2|}{\sqrt N}\right)+o(1)
                                      &&(B\to\infty),\\
 \Pr(F(n_1)\ne F(n_2)) &=
             D_F\,\operatorname{erf}\!\left(
                 \frac{|q_1-q_2|}{\sqrt N}\right)+o(1)
                                      &&(B\ \text{fixed}).              \tag{1}
 \end{aligned}
$$
Here $L_B$ uses a common nonarrival symbol. The formulas follow by reflection for a Brownian difference of variance rate two. They cover counts much further apart than $\sqrt N$.

**Proof.** For the first $h_i$ steps the low digits give the exact identity
$$
       T^{h_i}n_i=3^{q_i}U+u_i,\qquad u_i=T^{h_i}m_i .                    \tag{2}
$$
All values through that time exceed B by $Ty\ge y/2$ on positives, and $|u_i|\le2^{o(R)}$. Replace U by $x=U+\xi$, with independent uniform $\xi\in[0,1)$, and use the launches $\lfloor3^{q_i}x\rfloor$ instead of (2). For fixed $\xi$ the shift is an integer of size at most $2^{o(R)}$. The progression in (2) has odd multiplier, so its first $\lfloor R/4\rfloor$ parities use complete binary periods up to negligible end error. At equal grade [Two groups (2)][g] gives a merger with probability $1-o(1)$ by this deadline, throughout which both arms stay above B. The same estimate applies to any of the labels in the statement. The real x law is within $O(1/X)$ of uniform on the shell.

Write $m_l'=\lfloor l/d\rfloor$, $h_l'=2m_l'-l$, $b_l=3^{m_l'}2^{-h_l'}=2^{[l]_d}$. Then
$$
        3^{q_i}=2^{d j_i} b_{2q_i},\qquad
        j_i=m_{2q_i}'-q_i=O(q_i).
$$
Removing $2^{d j_i}$ costs $o(1)$ in the probability of label change by [Arcsine (4)][a]. This comparison works for arbitrary B and label alphabets. In detail, at the larger launch run $2j_i=o(R)$ steps, keeping the smaller one fixed. On a complete binary period in the larger real argument the two new states have grades $Q_{2j_i}$ and $j_i$ on a common unread quotient. Their intercepts are of size $2^{O(1+j_i)}$ and the expected squared grade gap is $j_i/2$. Apply [Two groups (2)][g] for another $\lfloor R/4\rfloor$ steps, taking the square root after averaging. All periods fit, the source is uniform on a fixed-factor shell and all paths still exceed B. This gives the asserted comparison even for the first-visit symbols. Now apply [Clusters §1](CLUSTERS.md) with indices $2q_i$. For common integers before the cutoff, use also the partition at $2B$ as in [Colors §4](COLORS.md).

## 2. An individual trajectory tested with no conjectural color

Take $F(n)=\mathbf1_{\{n\text{ ever visits }5\}}$, $B=5$. It has $D_F>0$. Indeed every positive integer visiting 85 avoids 5, since $T(85)=128$ enters powers of two and the trajectory from 5 also avoids 85. Both 5 and 85 have positive predecessor density by [Record cones][rc]. The natural means used here exist by [Weyl][we].

Fix a positive integer m and put
$$
       A_h(m)=\Pr_U\big(F(m+2^h U)\ne F(1+2^h U)\big).
$$
If $h=o(R)$ and $\sqrt R=o(h)$, for example $R=h^{3/2}$, then
$$
            \boxed{\quad
       A_h(m)\longrightarrow
       \begin{cases}
       0,& m\text{ ever visits }1,\\
       D_F,& m\text{ never visits }1 .
       \end{cases}\quad}                                              \tag{3}
$$
In the second case the two colors tend jointly to independent samples from the known-to-be-nonconstant color law. The same dichotomy with limits zero and **one** holds with first-visit discrepancy and any $B\to\infty$. To prove it, $Q_h(1)=h/2+O(1)$ and $Q_h(m)=h/2+O_m(1)$ in the first case. In the second case all values exceed two. At every step from an odd y we have $3y+1\le (10/3)y$, so that
$$
       Q_h(m)\ \ge\ \frac{h-\log_2 m}{\log_2(10/3)} ,
                   \qquad 1/\log_2(10/3)>1/2 .                        \tag{4}
$$
Apply (1). Thus even proving $\liminf_h A_h(m)=0$ for each ordinary positive m would suffice for Collatz. Section 5 permits $R=8h$ as well.

The transition at $R\asymp h^2$ records the actual odd frequency. For example use $0+2^h U$ in place of $1+2^h U$ in (1), so the comparison count is zero. With $R=h^2$,
$$
 \frac1{D_F}\Pr(F(m+2^hU)\ne F(2^h U))
        =\operatorname{erf}\big(\sqrt w\, Q_h(m)/h\big)+o(1).            \tag{5}
$$
This statistic determines $Q_h(m)/h$ up to $o(1)$ by uniform continuity of the inverse on this range. The auxiliary color is used solely on ordinary positive arguments. As a check on the sign issue, the prescribed low start $-1$ gives $Q_h(-1)=h$ and hence the full iid limit against 1 in (3), although its lifted arguments are positive.

There is a version of (3) measuring only equality at a fixed date during the initial binary periods. Take U uniform on $[2^{2n},2^{2n+1})$ in integers, $n\to\infty$, $n=o(h^2)$. The probability that
$$
        T^{h+n}(m+2^hU)\ne T^{h+n}(1+2^hU)
$$
tends to zero if m visits 1 and tends to one otherwise. In the first case the gap and both intercepts in (2) are bounded, so [Two groups (2)][g] gives $O_m(n^{-1/2})$. In the second case each additional count is marginally $\operatorname{Bin}(n,1/2)$ on a complete period. Their final grades differ except with probability $O(\exp(-c h^2/n))$ by (4) and the binomial tail, for sufficiently large h depending on m. Distinct grades imply distinct values here. Indeed $0<u_i/3^{q_i}\le m+2$ by the affine recursion, and a further n-step word adds at most $2^n$ to the intercept when expressed in units of the final slope on U. Thus the two values are their slopes times $U+O_m(2^n)$, with slope ratio at least three in one order. The date test uses neither the later ordinary transfer nor the Subspace Theorem.


## 3. Larger prescribed progressions

Take a fixed list of starts
$$
              Y_i=3^{q_i}U+u_i,\qquad q_i\ge0,\qquad
       \limsup \max_i q_i/R<w/\gamma,\qquad
                \max_i 3^{-q_i}|u_i|\le 2^{o(R)} .                      \tag{6}
$$
Here $q_i,u_i$ are integers. The bound on the common logarithmic scale is $w/\gamma=1/\log_2 3-1/2>0.1309$. Use groups C as in [Clusters (1)](CLUSTERS.md) for the indices $2q_i$, choosing centers $2q_C$ at representative arms. Pass to a subsequence with
$$
       \gamma q_C/R\longrightarrow\beta_C,\qquad
       (2q_i-2q_C)/\sqrt N\longrightarrow z_i
                                  \quad(i\in C).
$$
Assume that within a group the normalized intercepts are close in the following precise sense,
$$
       3^{q_C}|3^{-q_i}u_i-3^{-q_j}u_j|\le 2^{o(R)}
                                      \qquad(i,j\in C).                 \tag{7}
$$
This is automatic for intercepts of subexponential size in R. A singleton group has no such restriction.

The two laws in §1 hold for these starts, with independent groups and with the following Brownian partition. Within C run coalescing Brownian motions from the $z_i$ for time
$$
                             1+\beta_C .                              \tag{8}
$$
Use equality in a common group at its terminal time. In particular the marginal color law for **one** arbitrary residue class modulo $3^q$ is the ordinary color law, on the entire stated range, with no condition (7). This permits moduli with binary logarithm just below $wR$, or with log size approaching $w/(1+w)$ times the log size of the sampled integers when B is fixed.

For clarity we prove this by one substitution on the actual integer progression, followed by [Clusters](CLUSTERS.md) on ordinary real shells. Filling a progression by a continuous shell at the start as in §1 would no longer give a vanishing bound.

Choose an even t with $t/R$ tending to a sufficiently small fixed positive constant. Recall $h_l'=2\lfloor l/d\rfloor-l$ and put
$$
     t_i=t+h_{2q_i}',\qquad
     \frac{t_i}{N}\longrightarrow \tau_C=\lim t/N+\beta_C
                                  \quad(i\in C).                         \tag{9}
$$
Here $h_{2q_i}'=\gamma q_i/w+O(1)$. By (6) we can and do take $\max_i t_i<(1-c)R$ for some fixed $c>0$. $Y_i$ has entry date zero and entry grade $q_i$. At date v put $G_i(v)=q_i+Q_v(Y_i)$ and
$$
                    W_i(v)=(2G_i(v)-v-2q_C)/\sqrt N .
$$
Use complete binary periods in U for all prefixes through the indicated dates, with exponentially small end error. Marginally each added parity stream is fair. The single-copy exit vector $(W_i(t_i))_i$ converges to the vector $(Z_i(\tau_C))_i$ of coalescing motions within groups and independent motions in distinct groups. We will also need the same assertion with two copies sharing U and translated independently, giving independent limiting vectors.

## 4. Joint binary periods on sparse starts

Take independent uniform integers z and $z'$ in $[0,J)$ where $J=\lfloor 2^{wt-R^{3/4}}\rfloor$, and replace U by $U+z$ or $U+z'$. Conditional on the translations the common binary filtration applies to all arms, since the multipliers in (6) are odd. Put $a_i=3^{-q_i}u_i$. The current state is
$$
           3^{G_i(v)}2^{-v}(U+z+a_i)+B_i(v)
$$
with $\mathbb E|B_i(v)|\le v/4$ by the affine recursion. All corrections stay bounded by $R^5$ except with probability $o(1)$. Also $|G_i(v)-q_i-v/2|\le R^{2/3}$ uniformly at these dates with probability $1-o(1)$. These bounds hold for both copies and also at zero translation for the one-copy result.

The tightness, martingale convergence, cross-bracket support and order proof of [Clusters §3](CLUSTERS.md) work as follows. Between different groups ties are negligible by the diverging scaled gaps. Within a group and one copy at a tie of grade G, the state difference is bounded by
$$
                  2R^5+3^G2^{-v}|a_i-a_j|\le2^{o(R)}
$$
on the retained bounds by (7) and $G\le q_C+v/2+o(R)$. At a first such tie [Two groups (2)][g] gives a merger in $o(R)$ steps with probability $1-o(1)$, taking the duration to dominate the log of that bound by a factor tending to infinity. Changes in position over this duration are $o_{\Pr}(1)$ by the marginal walk maximal inequality or tightness. The order and coalescence conclusions follow as in Clusters. The unequal exit dates within C differ by $O(\sqrt R)$, which does not affect the continuous limit. One can run every process through the largest date and restrict its observations.

It remains to remove the cross brackets between different copies through their required dates. By [Replicas (5)][p], or [Replica law (7)][r], it suffices to exclude long shared runs at equal grade up to the last $\eta R$ dates for each pair, with $\eta>0$ fixed and then tending down to zero. At grade G and date v at the start of a shared run of $b=\lceil R^{1/10}\rceil$ steps as in [Clusters (4)](CLUSTERS.md), one would have
$$
         \left\|3^G2^{-v-b}(z-z'+a_i-a_j)\right\|
                              \le 2R^5 2^{-b}.                          \tag{10}
$$
Here $\|\cdot\|$ denotes distance to the nearest integer. Because z is now an integer, an arithmetic estimate is needed.

For $v\le wt/2$, with $z'$ fixed, z is uniform modulo $2^{v+b}$ up to exponentially small total variation. The coefficient $3^G$ is odd, so (10) costs $O(R^5 2^{-b})$. For $wt/2<v\le \min(t_i,t_j)-\eta R$ and any candidate G satisfying the retained bounds,
$$
               \gamma G-v\ge -wt+w\eta R+o(R).                         \tag{11}
$$
Indeed $G\ge q_i+v/2-R^{2/3}$ and $wt_i=wt+\gamma q_i+O(1)$. Choose a fixed small $\kappa>0$ with $4\kappa R<\min(wt,w\eta R)$ eventually. Then for every integer $1\le l\le 2^{b}$ we have
$$
              \big\|l3^G2^{-v-b}\big\|\ge 2^{-wt+2\kappa R}.            \tag{12}
$$
For a nearest integer of zero this follows from (11). Otherwise, writing j for the nearest integer, suppose the bound fails. Use coordinates
$$
                  U_1=l3^G,\qquad U_2=-j2^{v+b}.
$$
At infinity use their sum and the first coordinate, and at two and three the coordinate forms. The form product is at most
$$
                |U_1+U_2|\,l\,2^{-v-b}< l\,2^{-wt+2\kappa R}.
$$
This remains an upper bound after primitive scaling. The primitive log height is $O(R)$ and tends to infinity because the two-orders differ by at least v. The right side is exponentially small. [Bands §5][b] with fixed parameter, or the qualitative rational Subspace Theorem, now gives a bounded-height relation, impossible by the two-orders. This proves (12) uniformly.

By the finite geometric sum, the normalized Fourier sums over z at frequencies l in (12) are $O(2^{-\kappa R})$. This bounds the probability of (10) for the fixed candidate by $O(R^52^{-b}+2^{b-\kappa R})$. For example, take the interval in (10) enlarged at both ends by $4\cdot2^{-b}$, convolve its indicator on the unit circle with the normalized Fejér kernel of order $2^b$, and multiply by two. This majorizes the indicator since the kernel has at least half of its mass within that displacement by the bound $1/(4\cdot2^b\|u\|^2)$. The constant coefficient is $O(R^52^{-b})$ and each other coefficient has magnitude at most two. The estimate is uniform in the fixed shift $z'-a_i+a_j$.

Taking the union over $O(R^2)$ choices $(v,G)$ costs $o(1)$. As in Clusters, the residual $\eta R+b$ dates have scaled contribution $O(\eta)+o(1)$ to the bracket. This proves the vanishing for all different copies up to their required dates. With processes stopped separately at the limits of their dates, the Brownian identification of [Clusters §3](CLUSTERS.md) now applies, removing coordinates also at the finitely many deterministic exit times. This proves the single and double limits of §3.


## 5. Transfer to ordinary labels

From the two-copy assertion, the factorization [Clusters (5)](CLUSTERS.md) holds now for the vector of exit positions in §3 and every bounded test of a fixed finite list of floors $\lfloor 2^{-wt}b_l U\rfloor$. Indeed the conditional mean over integer translations converges to its limiting constant in mean square. Translating the integer shell changes its normalized sum by $O(J/X)$, and any of these floors changes on a fraction $O(J2^{-wt}+J/X)$ by counting its jump points in an interval extended by J.

Use a fixed finite mesh on $[-K,K]$ of width at most $\delta$. For each exit $W_i(t_i)$ with $i\in C$, take l equal to $2q_C$ plus the mesh representative multiplied by $\sqrt N$ and rounded. For that l insert the lower arm
$$
             \lfloor2^{-wt} b_l U\rfloor,\qquad
        \text{grade }t/2+m_l',\qquad \text{date }t+h_l'.
$$
Its unrounded value is $3^{t/2+m_l'}2^{-t-h_l'}U$. All these entering grades and dates are positive for large R, and the dates are within $O_K(\sqrt R)$ of $t_i$ by (9). At $v_i=t_i+\lceil R^{3/4}\rceil$ the selected arm and its original have grade gap at most $(\delta+o(1))\sqrt N$ except on a set of probability $o(1)$ and the discarded tails. This follows by the marginal walk bounds on the fixed mesh. Their states have main terms $3^G 2^{-v_i}U$ at their respective grades G, with corrections $O(R^5)$ outside a negligible set. For the original arm the additional displacement $3^G 2^{-v_i}a_i$ is bounded by $2^{-wt+o(R)}$, by (6), (9) and the retained count bound. For the lower arm the initial floor error is covered by the mean bound in [Clusters (3)](CLUSTERS.md).

Compare each pair at its own $v_i$. As the selection uses only the corresponding prefix, the conditional merger bound [Two groups (2)][g] applies then, with intercept divided by the higher-to-lower slope ratio of size $O(R^5)$. Allow $\lfloor cR/4\rfloor$ more dates with c as in §3. This gives all mergers except with probability $O(\delta)+o(1)$ and the discarded tails. Complete binary periods in U fit throughout since every date used is below $(1-c/2)R$. All ordinary states remain above B. For the original this follows from $T^j y\ge 2^{-j}y$, since $Y_i\gg X$. For the lower arm the initial size is comparable to $2^{-wt}X$, and it runs for at most $cR/4+o(R)$ steps. Take t small enough in §3.

Apply the preceding factorization to the finite number of lower label tests. Given independent-of-U mesh choices one can replace U by real uniform x in the same shell, with error $O(2^{-wt}+1/X)$ by the floor counts. Then remove the mesh by position stability as in [Clusters §4](CLUSTERS.md) and remove K by tails. We have proved that for arbitrary labels invariant above B, the joint law at the integer starts $Y_i$ differs by $o(1)$ in total variation from the one at
$$
  \left\lfloor 2^{-wt} b_{l_i} x\right\rfloor,\qquad
      l_i=2q_C+\operatorname{nint}\!\left(\sqrt N\,Z_i(\tau_C)\right),
               \qquad i\in C ,                                         \tag{13}
$$
where the Brownian draws are independent of x.

The remaining rank is $R-wt$. Apply [Clusters §1](CLUSTERS.md) conditionally on the indices, first truncated to bounded centered positions. Its uniform version applies. The remaining Brownian time in the present units is $1-\lim t/N$, so that (9) gives exactly (8) by the Markov property. Rounding has no effect on the limit by the common coalescing coupling. Remove the truncation by normal tails. This proves the claims for first arrivals and colors. For common states use the same argument at $2B$ with X fixed as in [Colors §4](COLORS.md).

To apply the result to $m_i+2^{h_i}U$ one may now take **any** $h_i\ge0$ with $|m_i|\le 2^{h_i+o(R)}$ provided the counts and intercepts of (2) satisfy (6)–(7). In fact (2) gives $|u_i|/3^{q_i}\le |m_i|/2^{h_i}+1$ by summing the affine recursion in units of the final slope, so the intercept bound of (6) is automatic. All initial prefixes remain above B by the lower bound on T. In (3), $R=8h$ suffices. Every $q_i\le h$ then obeys (6). If m visits 1, both intercepts are bounded and the counts differ by $O_m(1)$, so the limiting positions coincide. Otherwise (4) gives divergent normalized separation, and (7) is vacuous. In either case the stated limits follow on every subsequence.

## 6. What is still needed

The laws control the single-color distribution at every prescribed low word here. A discrepancy involves the joint behavior on the **same** high digits U. The estimates do not give $A_h(m)=o(1)$ for every fixed positive m. The unrestricted low-word analogue would be false even when the lifted starts are positive, by the $-1$ example in §2. A proof must use additional information on the particular class of ordinary positive low inputs.

[a]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/renewal/ARCSINE.md
[g]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/dual/TWOGROUP.md
[p]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/renewal/REPLICAS.md
[r]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/bridge/REPLICA_LAW.md
[b]: https://github.com/GettysburgResearch/collatz/blob/bf3a79dc58091db7afa33a0eac20e9a4a4070137/research/further-20261216/bands/BANDS.md
[we]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/WEYL.md
[rc]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
