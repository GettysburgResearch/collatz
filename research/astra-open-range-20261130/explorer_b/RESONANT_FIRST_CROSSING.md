# A native first crossing separates escape from every positive cycle

**Prior work.** The critical native-binary-clock first slope resonance and subsequent physical equal-state fusion for $r=O(\sqrt{\log X})$ are in [Coalescing grade paths, commit 36c64bd](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md), with the earlier scalar first-fusion law cited there. The present event has $r/\sqrt{\log X}\to\infty$ and is measured at, or beyond, the actual minimum clocks. The ordinary and Haar probabilities then differ on any positive-mass escaping part.

**SOURCE-QUALIFIED written theorem.** Take $q$ uniformly from the integers, or from the primes, of $(X,2X]$. Let $L=\log X$ and take integers $\sqrt L=o(r)$, $r=o(L)$. Put $P=3^r$,
$$
 D_t=Q_t(q)-Q_t(Pq),\qquad
 w=\sqrt{r\sqrt L},\qquad
 N^+=\left\lfloor\mu\log(PX)+w\right\rfloor,\qquad
 \sigma_j=\inf\{t\ge0:D_t=j\}.
$$
Here $Q_t$ counts odd departures under the shortcut map, and $\mu=1/(\log2-\tfrac12\log3)$. The following are genuine finite-prefix tests with deterministic time and no supplied endpoint:
$$
 \Pr\{\mathbf1_{\{\sigma_r\le N^+\}}\ne
                  \mathbf1_{\{q\ {\rm escapes}\}}\}\longrightarrow0.
 \tag{1}
$$
For each $0<\lambda<\mu\log3\,(\log2/\log(10/3)-1/2)$,
$$
 \Pr\{\mathbf1_{\{\sigma_{\lceil\lambda r\rceil}\le N^+\}}\ne
                  \mathbf1_{\{q\ {\rm never\ reaches\ }1\}}\}
               \longrightarrow0.
 \tag{2}
$$
Here escape means an unbounded, hence nonrepeating, positive integer orbit. Thus the two nested tests distinguish the standard basin, all additional cyclic basins together, and escape. All misclassification probabilities are unconditional in both samplings. In ordinary sampling their probabilities converge to the corresponding ordinary densities. Equality of the prime and ordinary fate marginals additionally uses the externally checked ordinary-RH source specified in [the postminimum grade paper](ORDINARY_POSTMINIMUM_GRADE.md).

On the full uniform binary residue model through $N^+$ bits, either first crossing has probability $\le \exp(-j^2/(2N^+))$ at its own threshold $j$. In particular both probabilities tend to zero there. At the upper crossing the paired slopes are literally equal, including the initial multiplier. The original larger arm is strictly *smaller* in the ordinary order at that instant.

### Ordinary endpoints and whole-path estimates

Write $\tau,\tau'$ for the two first minimum dates and $a,a'$ for their minima. In both samplings, $a,a'$ are tight, $\tau=\mu L+O_{\Pr}(\sqrt L)$, $\tau'=\mu(L+r\log3)+O_{\Pr}(\sqrt L)$, and for each arm $z$,
$$
             \max_{t\le\tau(z)} |Q_t(z)-t/2|=O_{\Pr}(\sqrt L).
 \tag{3}
$$
The octave result is the [Leen height-process input and true product identity](TRUE_PREMINIMUM_PAIR_WORDS.md). The [postminimum grade paper](ORDINARY_POSTMINIMUM_GRADE.md) gives the variable-$P$ progression and prime transfers for the minimum endpoints. For the full maxima, in either transfer require the shifted ordinary sample to satisfy its full bound (3). At equal-grade fusion, the subsequent cumulative grades agree exactly. Before its deadline $u=\lfloor cL\rfloor$, with $2^u<X^{1/4}$, the individual original arms' maxima are $O_{\Pr}(\sqrt L)$ by the fair-prefix martingale maximal bound. For uniform integers this follows by full binary periods and the odd multiplier permutation, and for primes by Brun–Titchmarsh on the $2^u$ classes. In the ordinary-to-prime transfer fix the short averaging exponent $\delta$, choose the ordinary tightness constants large enough for the resulting fixed $O_\delta(1)$ comparison constant, and release $\delta$ as proved there. This proves (3) jointly by finite unions. In particular $\tau<\tau'\le N^+$ with probability tending to one and $N^+-\tau'=o_{\Pr}(r)$.

For $t\le\tau$, (3) gives $D_t=O_{\Pr}(\sqrt L)$ uniformly outside an event of probability tending to zero where $\tau>\tau'$. On the interval $\tau\le t\le\tau'$ put $h=t-\tau$. There
$$
                    D_t=Q_h(a)-h/2+O_{\Pr}(\sqrt L)
 \tag{4}
$$
with one simultaneous error. Between $\tau'$ and $N^+$ the additional change of $D$ is $o_{\Pr}(r)$.

If $a$ has a bounded orbit, its postminimum word is eventually periodic with odd fraction $\rho_a<\alpha=\log2/\log3$. The inequality is strict because any positive lap has a strictly positive odd toll, hence $3^{Q_{\rm lap}}<2^{t_{\rm lap}}$. Thus $Q_h(a)=\rho_a h+O_a(1)$. At $a=1$ one has $\rho=1/2$. For each fixed bounded $a$, (3)–(4) give
$$
 \frac1r\max_{t\le N^+}D_t
       = \mu\log3\,\max(\rho_a-\tfrac12,0)+o_{\Pr}(1)
       <1+o_{\Pr}(1)
 \tag{5}
$$
on that label, with the main term strictly less than one because $\mu\log3(\alpha-\tfrac12)=1$. Statements on a label mean that its intersection with the exceptional event has probability tending to zero. Truncating the tight integer $a$ to a finite set, then removing the truncation, gives absence of the upper crossing on all cyclic fates with error $o(1)$. This argument does not assume a uniform gap between $\rho_a$ and $\alpha$ over all possible cycles.

For an escaping $q$, let $x=T^{\tau'}q$. Then $x\to\infty$ in probability on that event. Indeed the time after reaching $a$ tends to infinity in probability; each fixed escaping $a$ eventually stays above any fixed bound, uniformly over the finitely many retained labels. The exact multiplicative correction $C_t(z)$ defined by $T^t z=z3^{Q_t(z)}2^{-t}C_t(z)$ satisfies $1\le C_t(z)\le C_*$ on every simple positive segment, uniformly in its source, by summing reciprocals using the translated-interval compression [Weaver 28/v3, Theorem 1](https://rstation.ai/problems/collatz/papers/28/v3). Both segments through $\tau'$ are simple on this event. Dividing their two exact identities at $\tau'$ gives
$$
      D_{\tau'}-r
       =\log_3(x/a')+\log_3(C_{\tau'}(Pq)/C_{\tau'}(q))
                   \longrightarrow+\infty
 \tag{6}
$$
in probability on escape, since $a'$ is tight. This proof resolves even an arbitrarily slowly escaping tail, for which the $O_{\Pr}(\sqrt L)$ error in (4) need not be smaller than $\log x$. It follows that $D$ has crossed $r$ by $\tau'$ on escape outside probability $o(1)$; its increments are in $\{-1,0,1\}$. This proves (1). For (2), (5) excludes the lower crossing on the standard basin. At all other minima $a\ge3$, the actual product formula from that minimum gives $Q_h(a)\ge h\log2/\log(10/3)$ for every $h$. Taking $h=\tau'-\tau=\mu r\log3+O_{\Pr}(\sqrt L)$ in (4) proves (2).

### The integer sign and the Haar rare event

At any time before the first equality put $k=r-D_t\ge1$, $x=T^t q$, $y=T^t(Pq)$, and write $y=3^k x+h$ with $h$ an ordinary integer. Initially $h=0$. For the next parities $b=x\bmod2$, $c=y\bmod2$, the new offset is respectively
$$
 \begin{array}{c|c|c}
 (b,c)& k_{\mathrm{new}}& h_{\mathrm{new}}\\\hline
 (0,0)&k&h/2\\
 (1,1)&k&(3h+1-3^k)/2\\
 (1,0)&k-1&(h-3^{k-1})/2\\
 (0,1)&k+1&(3h+1)/2 .
 \end{array}
$$
Hence $h\le0$ throughout: in the last case the offset is odd, so $h\le-1$. The first crossing uses $(b,c)=(1,0)$ from $k=1$, and the new offset $(h-1)/2$ is at most $-1$. Thus $T^{\sigma_r}(Pq)<T^{\sigma_r}(q)$ with exactly equal slopes in the remaining input. This sign argument was also independently supplied by the coordinator.

For a Haar binary input, after the common first $t$ parameter digits the two current states are affine in the free high part, with odd slopes $3^{Q_t(q)}$ and $3^{r+Q_t(Pq)}$. Both next parities are conditionally fair, so $D$ is a bounded-increment martingale. The maximal exponential Azuma bound gives the stated estimate for $\sigma_j\le N^+$. Taking full binary residues is exactly equivalent for this finite test. This contrasts two precise orders of ordinary sampling: a whole residue period of size $2^{N^+}$ has a vanishing first-crossing probability, whereas its sparse ordinary octave $(X,2X]$ has an upper-crossing probability asymptotic to its true escape density. For integer escape exclusion it would suffice to transfer just the vanishing upper-crossing probability to one sequence of ordinary octaves. For full convergence it would suffice to do so for the lower threshold in (2). No such transfer is currently proved. At an upper crossing integer order separates the two states even though the affine slopes agree, so slope equality alone is no physical merger.

[ResonantCrossing.lean](ResonantCrossing.lean) verifies five native finite arithmetic roots for the even and odd formulas, the four cleared offset updates, propagation of the sign at positive slope grade, and the strict order at the equal-slope boundary. Local Lean 4.36.0 with Std and warning-as-error exited successfully. The combined printed axiom set was propext, Classical.choice and Quot.sound. The probability statements remain written proofs.
