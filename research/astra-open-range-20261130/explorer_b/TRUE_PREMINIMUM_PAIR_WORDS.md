# Paired word frequencies through the actual ordinary minimum clocks

**SOURCE-QUALIFIED written theorem, pending independent review.** Use the shortcut map $T$ and let $\tau(z)$ be the first attainment time of the global minimum of the positive orbit of $z$. Fix an odd $P>1$ coprime to three and $d\in\mathbb Z$. For uniform $n\in(X,2X]$, set
$$
       L=\log X,\qquad \nu=\log 2-\tfrac12\log3,\qquad N_X=\lfloor L/\nu\rfloor.
$$
With probability tending to one, the fraction of dates before $N_X$ at which the actual pair $n,Pn+d$ starts any specified pair of length-$k$ words tends to $4^{-k}$. Precisely, the empirical frequency converges in probability, simultaneously on every fixed finite family of words. The same conclusion holds with $N_X$ replaced by $\tau(n)$, $\tau(Pn+d)$, their minimum or maximum. It also holds unconditionally for a uniformly sampled prime $n$ on the octave. The cutoff $N_X$ is about $4.82\log_2 X$. This is a full typical first-minimum clock, compared with the parameter-digit cutoff in the [affine Haar theorem](AFFINE_JOINT_NORMALITY.md). The proof does not yield a joint functional CLT at this larger clock.

### 1. A near-exponential finite-clock bound for the coupled binary process

Fix a pattern length $k$ and tolerance $\delta>0$. Take a binary-Haar base $u$ and comparison $P3^{s_0}u+h$ with *any* $h\in\mathbb Z_2$ and integer $|s_0|\le m^2$. Uniformly in these data the probability that an $m$-date pair-word frequency differs from $4^{-k}$ by more than $\delta$ is at most
$$
                           C\exp[-c\,m/(\log m)^C]                    \tag{1}
$$
for large $m$, with constants allowed to depend on the fixed $P,k,\delta$. This quantitative form matters because the true comparison at a selected low passage can depend on prior behavior of both arms.

Here are finite estimates behind (1). Write $S_i$ for the *absolute* slope grade at the start of the $i$-th holding period. It is $s_0$ plus a simple symmetric walk. The deterministic cap $\max_{i\le m}v_2(P3^{S_i}-1)\le C_P\log^2(m+2)=B_m$ follows from the fixed arithmetic multiplier's two-logarithm estimate in the affine proof. For cycle-walk residues modulo $q\le(\log m)^{12}$, the Poisson-kernel proof of (5) there, using the same bound $\|g\|_\infty\ll q$, gives
$$
 \left|\frac1m\#\{i<m:S_i=b\bmod q\}-q^{-1}\right|
                  \le(\log m)^{-12}                                  \tag{2}
$$
for every binary-power $q$ and residue simultaneously off a set of size (1). Azuma with bounded increments $O(q)$ gives $\exp[-c m/(\log m)^{48}]$, before a polylogarithmic union. This bound is uniform in the initial level.

For a fixed conductor index $j$ and class $c\bmod 2^{j-2}$, sum (2) for the predicates $S_i=c$ and $v_2(P3^{S_i}-1)\ge l$ up to $l_0=\lfloor10\log_2\log m\rfloor$. Each intersection is empty or a single residue class as in the affine proof; $j$ is fixed while $m$ grows. The upper tail costs at most $B_m(2^{2-l_0}+(\log m)^{-12})$. Thus the embedded mean of $1_c(S_i)(2+v_2(P3^{S_i}-1))$ is at most $C_0(j+1)2^{-j}+o(1)$, with absolute $C_0$.

The physical residence-time correction has the same exception budget. Conditional on the past the full waiting time $W_i$ is stochastically dominated by $B_m$ plus a geometric variable of absolute exponential tail. Its centered version multiplied by a predictable $0$–$1$ indicator therefore has conditional absolute moments of order $r\ge2$ at most $r![C(B_m+1)]^r$. Expanding its exponential and using centering gives the conditional mgf bound $\exp(C'\lambda^2(B_m+1)^2)$ for $|\lambda|\le c/(B_m+1)$. Multiplying these conditional bounds over $m$ terms and applying exponential Markov bounds the upper deviation of the centered average by $(\log m)^{-2}$ with failure $\exp[-c_Pm/(\log m)^8]$ (a larger fixed exponent is also harmless). As before, the occupation through physical time $m$ is bounded by the first $m$ complete holding periods, including extension of the final one.

For the realized empirical pair measure, each fixed conductor-$2^j$ character differs from the sum of its predictable averages by bounded $j$-delayed martingale differences. Azuma on the $j$ classes gives average error $O((\log m)^{-2})$ outside (1). Conditional character cancellation then bounds its empirical Fourier coefficient by $C_0(j+1)2^{-j}+o(1)$. This holds simultaneously up to any *fixed* $J$ with error (1), uniformly in all of the initial data. The same holds for the smaller conductors, with an absolute enlargement of $C_0$.

Take $J$ a multiple of the requested $k$. On this good event the length-$J$ empirical pair-word entropy is $\ge J\log4-O(\log(J+1))-o_J(1)$ by the finite Parseval and collision-entropy calculation in the affine proof. Subadditivity bounds it above by the sum of $J/k$ length-$k$ entropies at offsets $0,k,\ldots,J-k$ in the window of $m$ dates. Each shifted empirical distribution differs from the first one by total variation at most $J/m$. Hence its finite-alphabet entropy differs by $o_{k,J}(1)$. It follows that the length-$k$ empirical entropy deficit is $O(k\log(J+1)/J)+o_{k,J}(1)$. Fix $J$ large enough depending on $k,\delta$ and use Pinsker's inequality relative to the uniform law. This proves (1). No uniformity in the conductors after $J$ has been chosen is needed.

### 2. The small list containing the true continuation

We use three written one-source inputs from Leen: tightness of the global minimum in natural sampling, $\tau(z)=\nu^{-1}\log z+O_{\Pr}(\sqrt{\log z})$, and tightness after division by $\sqrt{\log z}$ of the preminimum log-height process about its straight chord. These apply on fixed-source octaves, including a fixed odd subset by domination. The actual distribution of $Pn+d$ is bounded by a fixed multiple of a uniform distribution on a comparable octave, so the same high-probability assertions hold on that arm too. See [Leen, *Brownian motion in Collatz orbits*, especially the minimum and height process theorems](https://doi.org/10.5281/zenodo.23269488) and [Weaver 18, §C.2, exact shortcut-height convention](https://rstation.ai/problems/collatz/papers/18). The first-minimum probability estimates are imported; no local formal compilation of the source is asserted.

For either arm $z=n,Pn+d$, uniformly up to its first minimum,
$$
   \log T^t z=\log z-\nu t+O_{\Pr}(\sqrt L),\qquad
               Q_t(z)=t/2+O_{\Pr}(\sqrt L).                           \tag{3}
$$
Indeed the true chord has derivative $(\log m(z)-\log z)/\tau(z)$; multiplying its difference from $-\nu$ by at most $\tau(z)$ costs $O_{\Pr}(\sqrt L)$. In the exact log-height identity the added log toll is at most $O(\log(2+\tau(z)))$, since the preminimum departed states are distinct positive integers. This gives the grade assertion. All clock bounds can be imposed jointly by a two-event union; no assertion of independent minima is needed.

Let $\mathcal T=\min(\tau(n),\tau(Pn+d))$. Except with probability $o(1)$, throughout $t\le\mathcal T$ both grade errors in (3) are bounded by $L^{2/3}$. Write $T^t z=3^{Q_t(z)}2^{-t}z+E_t(z)$. The affine correction is a sum of terms bounded by a constant times $3^{Q_t-Q_j}2^{j-t}$ over $j\le t$. On the good event these are $\ll \exp(2(\log3)L^{2/3}-\nu(t-j))$. Thus $E_t(z)\ll \exp(C L^{2/3})$ on both arms.

At any such true date the second current state lies on the following affine line in the first current state:
$$
   y=P3^s x+\frac h{3^{\max(-s,0)}} ,\qquad
                 |s|\le L^{3/4},\quad |h|\le \exp(L^{3/4}),            \tag{4}
$$
with $s,h$ ordinary integers for all sufficiently large $X$. Here $s=Q_t(Pn+d)-Q_t(n)$. Both native slopes in the free high parameter have this ratio, and clearing $3^{\max(-s,0)}$ gives an integer $h$ by evaluating at the actual integer pair. Its absolute bound follows from
$$
 h/3^{\max(-s,0)}
      =3^{Q_t(Pn+d)}2^{-t}d+E_t(Pn+d)-P3^sE_t(n).
$$
In particular the complete admissible list in (4) has $\exp(O(L^{3/4}))$ members. We do not assert that their conditional laws after selection are Haar.

### 3. Transport the whole exceptional union at once

First assume $n$ is odd. Choose the first height $B_0=X^{.98}$ and then $B_{j+1}=B_j^{1/\alpha}$ with $\alpha=1.001$. For a fixed $\eta>0$ take finitely many of these cuts down to log height at most $\eta L$, within a factor $\alpha$ of $\eta L$. All resulting $\ell=\log B$ are comparable to $L$ with constants depending on $\eta$. The passage date $\sigma_B$ is the first *odd* state at most $B$. Equation (3) gives, simultaneously at these finitely many cuts,
$$
                   \sigma_B=\nu^{-1}(\log n-\log B)+O_{\Pr}(\sqrt L).
                                                                         \tag{5}
$$
More explicitly, on a height/grade error cap $K\sqrt L$, times earlier than the displayed center minus $C K\sqrt L$ are above $B$. After the center plus $C K\sqrt L$ there is an odd state within $O(K\sqrt L+1)$ ticks, by the grade bound on a run of evens, and the height bound puts it below $B$. The relevant times precede the base minimum with probability tending to one by its clock and tightness. The same clock laws show $\sigma_B<\mathcal T$ at all retained cuts with probability tending to one. Releasing the fixed cap $K$ proves (5).

For consecutive cuts $B,B^{1/\alpha}$ the raw duration lies in $[.003\ell,.011\ell]$ with probability tending to one, since its limiting ratio to $\ell$ is $(1-\alpha^{-1})/\nu$. Define a binary-valued mark of a positive odd integer $y$: bad if, for **some** affine line in (4) at $y$ and **some** integer $m$ in this duration interval, one of the desired $m$-date joint word frequencies differs from uniform by more than $\delta$. Fractions with odd denominator in the enlarged list are valid binary inputs. The actual comparison state is positive ordinary. This is just one bounded first-landing test; the changing list of states is included inside its definition.

For a smooth moderate odd source at scale $Y=B^{1.01}$, its first odd passage at $B$ occurs before $0.20\ell$ shortcut dates with probability $1-o(1)$ by the one-source height and clock bounds (5) at that scale. Its initial binary residues through $0.22\ell+k+3$ bits have $o(1)$ total variation from uniform odd residues, by complete periods for a fixed smooth bump. For each deterministic possible passage date $j\le0.20\ell$, under this model $T^j$ of the initial parameter is Haar for $j\ge1$, and at $j=0$ it is odd Haar which costs a factor two in upper bounds. Thus (1), a union over the $O(\ell^2)$ dates and lengths, and the $\exp(O(L^{3/4}))$ lines bound the probability of that mark at the actual moderate-source landing by $o(1)$. All these tests fit inside the single indicated binary period. Here $|s|\le m^2$ eventually and the near-exponential exponent with $m\asymp_\eta L$ absorbs $L^{3/4}$. The moderate-source coupling error is paid once after taking the union.

Use Wren's smooth odd first-landing Proposition 6, in the bounded-test telescope written out in Weaver 18, §§A.2–3 and PR222's ordinary inverse shells. Its input compares the law of the genuine first landing below a scale $b$ for smooth log-scale sources in $[b^\alpha,b^{\alpha^2}]$, with error $O_A((\log b)^{-A})$ uniform in the bounded test. To transport the bad mark at $B$ from $Y=B^{1.01}$ to the actual smooth source scale $X\ge Y$, telescope over source scales $Y,Y^\alpha,\ldots$, interpolating the last step. Each comparison cut $b\ge Y^{1/\alpha}>B$. The bad mark evaluated at the first odd landing at $B$, set to zero on failure, is a bounded function of the landing at $b$ (also zero on passage failure). Overshooting $B$ at that earlier landing leaves the identity valid. Summing the comparison errors costs $O_{A,\eta}((\log B)^{-A})$. The bad mark therefore has probability $o(1)$ also at the original source. There is **no** factor for the number of states multiplying the passage error. [Wren, Paper 7 v3, Proposition 6](https://rstation.ai/problems/collatz/papers/7) · [Weaver 18, §A.2, bounded-test telescope](https://rstation.ai/problems/collatz/papers/18) · [PR222, fixed-root shell comparison at df768cc753e902553a54333e65e9188cb275a91a](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_INVERSE_SHELLS.md).

A fixed smooth odd octave weight can be chosen first, and uniform odd octave sampling recovered by approximating the interval density in $L^1$ as in Weaver's proof, or by bounded domination by a fixed larger bump positive throughout the octave. All moderate estimates and (3) hold for that larger fixed-ratio smooth source as well. At the initial source the segment through $B_0=X^{.98}$ has duration between $.09L$ and $.20L$ with probability tending to one by (5). The joint-word test on that first segment is directly within the initial digit budget: use (1) for the original line $Pn+d$ and all lengths in this interval, with the exact octave residue-count bound. The small shift of the initial log-height by $O(1)$ is harmless.

The finite shell intersection, (4), and (5) now give word frequencies within $\delta$ on the whole initial segment down to the last retained cut. Words straddling shell endpoints can either be counted on their true continuation, as above, or omitted at cost $O_\eta(k)/L$. The remaining time up to $N_X$ or any of the four stated first-minimum clocks is at most $O(\eta L)+o_{\Pr}(L)$. Each denominator divided by $L$ tends to $1/\nu$. Let $X\to\infty$, then $\eta,\delta\downarrow0$. If $n$ is unrestricted, condition on $v_2(n)=v$ for each fixed $v$ and remove the first $v$ ticks. The new first parameter is an odd ordinary integer and the comparison is $P3^b(n/2^v)+T^v(d)$, with $b$ the fixed odd count from the first $v$ bits of $d$. The baseline multiplier is still $P$ in the slope family $P3^s$, with a fixed shift of its initial grade. The argument is unchanged. Truncate $v$ at a fixed height and then release the geometric tail.

### 4. Prime parameters and the terminal boundary

The prime conclusion is unconditional because the event being transported has vanishing ordinary probability. We give the parameters explicitly. Fix a desired table tolerance $\epsilon>0$ and an early deadline $u=\lfloor c\log X\rfloor$, with $c>0$ small enough that removing the first $u$ dates changes a normalized table by less than $\epsilon/4$. Also require $c\log 2<1/4$. Fix $0<\delta<c$, then average uniformly over shifts $1\le j\le H=\lfloor X^\delta\rfloor$. Compare the true pair at prime $n$ with the pair at $n+j$, using common-clock, equal-grade fusion through $u$ separately on gaps $j$ and $Pj$. For each shift the bad input binary residues have Haar fraction
$$
                O_P\!\left(\sqrt{(1+\log(2+H))/u}\right)
                  =O_P(\sqrt{\delta/c})+o(1).
$$
The prefix criterion is determined by the first $u$ binary digits, and $Pn+d$ permutes these residues. Brun–Titchmarsh at modulus $2^u<X^{1/4}$ bounds the probability on primes by an absolute multiple of the Haar fraction (including the factor two for odd sources), uniformly in the shift. Successful fusions make the endpoint continuations on both arms equal from date $u$ onward. For tables with the same deterministic denominator $N_X$, their distance in total variation is at most $u/N_X$.

For any set $\mathcal B$ of ordinary parameters in $(X,2X+H]$ with $o(X)$ members, the averaged number of shifted prime parameters in $\mathcal B$, normalized by the number of primes in the original octave, is
$$
 \frac1{H\,\#\{X<p\le2X\}}
       \sum_{m\in\mathcal B}\#\{X<p\le2X:\ m-H\le p<m\}
     \ll_\delta \#\mathcal B/X=o_\delta(1).
$$
Here the ordinary prime number theorem gives the denominator and the interval form of Brun–Titchmarsh gives $O(H/\log H)$ uniformly in $m$. The negligible extension of the octave or any fixed larger octave preserves an ordinary zero-density exception. Apply this to the ordinary bad table set at tolerance $\epsilon/2$. The $\limsup$ bad probability for the prime table at tolerance $\epsilon$ is $O_P(\sqrt{\delta/c})$. First let $X\to\infty$ with fixed $c,\delta$, then let $\delta\downarrow0$. This uses the sparse transfer principle of [PR220, equation (3)](https://github.com/GettysburgResearch/collatz/blob/330dc8f7f1f7e970ad52b2835bf151cc71e44030/research/semiprime-factor-clocks-20261128/README.md) and the [PR146 counted-fusion bound](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md). No prime short-interval asymptotic is used.

The same comparison transfers the high-probability ordinary event that both minima are below $X^{1/2}$ and their times differ from $N_X$ by at most $\eta L$, for every fixed $\eta>0$. Before fusion all four arms stay $\gg_P X2^{-u}>X^{1/2}$. Thus on successful fusions if the ordinary arms attain such low minima then their prime partners have exactly the same minimum values and first attainment dates. For each fixed $\eta$, let $X\to\infty$ and then $\delta\downarrow0$, finally let $\eta\downarrow0$ to replace the clock in the tables. This sparse upper transfer does not identify limiting probabilities of arbitrary events having ordinary probabilities strictly between zero and one.

**OPEN.** The result verifies full-descent frequencies on the genuine pair, including on any positive-relative-proportion selection of parameter samples. Its Gaussian conclusion remains at the native digit horizon in the affine paper. Extending the empirical word test to a fixed positive fraction of *postminimum* time asks about orbits of the attained small integers. A comparison on a smooth first landing cannot replace that deterministic tail. The polynomial diagonal has an additional issue: for a square the derivative depends on the original parameter and can cost order $\log X$ bits in the continuation list, whereas (4) costs $o(\log X/(\log\log X)^C)$.
