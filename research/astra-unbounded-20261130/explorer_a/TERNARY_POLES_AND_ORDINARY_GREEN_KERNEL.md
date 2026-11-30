# Recovering individual ordinary Collatz paths from negative ternary poles

**Written theorem.** Unrestricted words in the two affine Collatz branches, started from a negative integer, give a convergent positive ternary potential at every positive integer. Its drift under the true positive inverse transfer has an explicit strictly positive value. A radial limit over the negative seeds recovers the full ordinary Green kernel from any specified positive source, uniformly after height normalization at all nonperiodic positive targets. The Haar integral and the radial limit answer different questions. An estimate of the moving-target potential needed to exclude escape remains open.

## A positive series of unrestricted affine words

Use the raw shortcut branches \(T_0 a=a/2,\ T_1a=(3a+1)/2\). Write \(\lambda_0=1/2,\ \lambda_1=3/2\), and let \(T\) use the physical parity of its input. Define
\[
 K_p f(n)=2^{-p}f(2n)+(3/2)^p{\bf1}_{n\equiv2\ (3)}f((2n-1)/3).
\]
Take \(1<p<2\) and \(0<\tau<1\) sufficiently close to one that
\[
 q_0=2^{-p},\quad q_1=(3/2)^p3^{-\tau},\quad R=q_0+q_1<1,\quad M=(1-R)^{-1}.
\]
Such a choice exists by strict convexity of \(p\mapsto(1/2)^p+(3/2)^p/3\), whose values at one and two are both one. (At one the second term is \(1/2\), and at two it is \(3/4\).)

For an integer \(b\ge1\) and every finite formal binary word \(w\), let \(a_w=T_w(-b)\) in chronological order and \(q_w=\prod_i q_{w_i}\). Until the first wrong parity the phase remains a negative ordinary integer. The first wrong parity puts an odd numerator over two, after which the reduced dyadic denominator doubles at every step. Thus no \(a_w\) equals a positive integer. Set
\[
  k_a(n)=3^{\tau v_3(n-a)},\qquad F_b(n)=\sum_{w}q_w k_{a_w}(n).       \tag{1}
\]
The empty word is included. Every pole belongs to \(\mathbb Z_3\). With ternary Haar probability, Tonelli gives
\[
           \int F_b\,dm_3=M\frac{2/3}{1-3^{\tau-1}}.
\]
This integral by itself gives no conclusion at any particular positive integer.

For \(n\equiv2\bmod3\), the odd inverse kernel on \(k_a\) gives exactly \(q_1 k_{T_1a}(n)\), and the even inverse gives \(q_0k_{T_0a}(n)\) everywhere. On the other two residue classes \(k_{T_1a}(n)=1\). Appending one symbol to formal words therefore proves the positive-term identity
\[
 F_b=K_pF_b+h_b,\qquad
 h_b(n)=3^{\tau v_3(n+b)}+q_1M{\bf1}_{n\not\equiv2\ (3)}.             \tag{2}
\]
The identity is valid with extended values and gives the stated drift once finiteness is proved.

## Exact decomposition by the first illegal inverse

For a word \(v\), call its inverse legal at \(n\) when all reverse branches are genuine positive integer inverses. Write \(y\) for its initial positive site, \(a\) for its number of odds, \(t\) for its length and \(\Lambda_v=3^a/2^t\). A legal full word contributes \(\Lambda_v^p3^{\tau v_3(y+b)}\) to (1). Any remaining full word is uniquely \(u1v\), where \(v\) is the longest legal suffix, \(y\not\equiv2\bmod3\), and \(u\) is an arbitrary formal prefix. Indeed an even inverse is always legal. The ternary distance at \(y\) from \(T_1T_u(-b)\equiv2\bmod3\) is one. The common suffix increases the ternary valuation by exactly \(a\); its coefficient \(q_v\) is \(\Lambda_v^p3^{-\tau a}\). Summing unrestricted \(u\) supplies \(q_1M\). Consequently
\[
       F_b(n)=\sum_{v\ {\rm legal\ at}\ n}\Lambda_v^p h_b(y)
             =\sum_{t\ge0}(K_p^t h_b)(n).                             \tag{3}
\]
Explorer C supplied the first-illegal-suffix decomposition while we were comparing the two constructions.

At a nonperiodic target every possible source occurs at most once, and for a legal path \(\Lambda_v y\le n\) by its nonnegative affine correction. Hence
\[
  \frac{F_b(n)}{n^p}\le\sum_{y\ge1} y^{-p}h_b(y)<\infty.             \tag{4}
\]
For fixed \(b\), convergence follows by grouping \(3^j\mid y+b\). For \(3^j>2b\), every such \(y=3^j l-b\ge3^j l/2\), so its entire weighted mass is \(O_p(3^{-pj})\). The valuation weights grow as \(3^{\tau j}\) with \(\tau<p\). Bounded \(j\) costs a finite multiple of \(\zeta(p)\). At a periodic target use first arrivals and multiply their bound by \((1-\Lambda_{\rm lap}^p)^{-1}\). The positive cycle has an odd departure and therefore a strictly positive affine correction, so \(\Lambda_{\rm lap}<1\). This proves pointwise finiteness even at cyclic targets, and (2) gives \(F_b-K_pF_b\ge1\) everywhere.

## Uniform recovery of one specified positive source

For ordinary positives \(s,n\), put
\[
  L_p(s,n)=\sum_{t:T^t s=n}\left(3^{Q_t(s)}/2^t\right)^p,
\]
where \(Q_t\) counts the odd departures. Let \(b_j=3^j-s>0\), with \(j\) sufficiently large. Then
\[
 \sup_{n\ {\rm nonperiodic}}
 \left|\frac{3^{-\tau j}F_{b_j}(n)-L_p(s,n)}{n^p}\right|
             \ll_{p,\tau,s}3^{-\tau j}.                               \tag{5}
\]
For a fixed cyclic target the same conclusion holds with its own lap factor. Thus (1), evaluated only with negative ordinary seeds, separates every source-to-target question by a radial limit.

In (3) the valuation weight at \(y=s\) is exactly \(3^{\tau j}\), producing the full displayed kernel. The indicator terms cost \(O_{p,\tau}(3^{-\tau j})\) after the normalizations in (5) by the bound on a legal path in (4). For \(y\not\equiv s\bmod3^j\), one has \(v_3(y+b_j)=v_3(y-s)\). The sum of \(y^{-p}3^{\tau v_3(y-s)}\) over \(y\ne s\) is finite by the same divisibility argument as in (4). For \(y\equiv s\bmod3^j,\ y\ne s\), write \(y=s+3^jl,\ l\ge1\). Its normalized valuation weight is \(3^{\tau v_3(l+1)}\), and its size weight is at most \(3^{-pj}l^{-p}\). The sum over these sites is \(O_{p,\tau}(3^{-pj})\). All bounds hold before selecting a target, proving uniformity. Finiteness and the radial formula use ordinary positive sites and their usual Archimedean heights in an essential way.

## The missing estimate on large ordinary targets

For any fixed \(b\), each single formal word satisfies \(k_{a_w}(n)=O_{w,b}(n^\tau)\) as \(n\to\infty\) through positive integers. This follows by clearing its fixed dyadic denominator and bounding the power of three dividing the resulting nonzero integer by its absolute value. Thus *every finite word truncation* is \(o(n^p)\). Uniform control of the infinite tail is exactly where a source can escape.

More precisely, on a putative escaping component let \(H\ge n\) be the ordinary corrected height satisfying \(H(Tn)=\lambda_{n\bmod2}H(n)\), with \(H(n_i)/n_i\to1\) on a fixed native escaping future. Then by (3), monotone precursor cones and (4),
\[
   \frac{F_b(n_i)}{n_i^p}\ \longrightarrow\
       \sum_{y\in C}H(y)^{-p}h_b(y)>0.                                \tag{6}
\]
The second term in (2) counts genuine odd-branch ineligibility and the first term probes actual ternary residues of this finite atomic component measure. Conversely, if \(F_b(n)/n^p\ge\epsilon\) at infinitely many distinct nonperiodic targets, (4) permits one fixed finite cutoff on the initial source. A source below that cutoff then reaches infinitely many targets and escapes. Therefore \(F_b(n)=o(n^p)\) along nonperiodic ordinary \(n\to\infty\), for just one fixed \(b\), is equivalent to absence of escaping positive orbits. Additional finite positive cycles are a separate issue.

The ordinary Green bound, escape spikes, conformal height and left eigenmeasure occur already for the accelerated map in [PR223, ordinary tilted Green measures, pinned at 665e998be60f4992765bdfd0094eab3230dbe46e](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/ORDINARY_TILTED_GREEN_MEASURES.md). The raw height formulation and mixed components are also discussed in [this pass, ordinary reflected returns](../explorer_c/ORDINARY_REFLECTED_RETURNS.md). These prior results already exhibit the failure of using Haar integrability to contradict an ordinary escaping measure. Here the additional statements are the explicit formal negative-pole construction, the full positive resolvent identity (3) and the uniform source probe (5). The analytic argument is written mathematics.

The [finite checker](check_ternary_poles.py) uses the rational values \(p=2,\tau=1\) exclusively for fixed-depth identities, where the assumption \(R<1\) is unnecessary. It verified 3,700 layer decompositions over 378,510 word evaluations and 2,450 two-radius source coefficients including 43 nonzero coefficients. Both ordinary and optimized Python reproduced the [integer counts](../../../reports/astra-unbounded-20261130/explorer_a/ternary-poles.json). No infinite-series theorem is represented as formally compiled.
