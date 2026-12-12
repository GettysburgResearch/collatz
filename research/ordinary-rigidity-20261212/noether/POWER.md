# A density in some power above one

We propose the following strengthening of
[ASSEMBLY](ASSEMBLY.md) and [MOMENTS](../pressure/MOMENTS.md).
For every fixed \(0<\theta<1\) with
\(h_2(\theta)>\theta\log_2 3\), the geometric Syracuse law on
\(\mathbb Z_3\) has density
\[
                           f\in L^{1+\delta}
\]
for some \(\delta=\delta(\theta)>0\). The proof gives no
numerical lower bound on \(\delta\). It uses the exponential
environmental cost of [DEFECT](DEFECT.md), the online
forecasts of [CAUSAL](CAUSAL.md) and the crossing bound of
[OCCUPATION](OCCUPATION.md).

Write \(Z_n(D)\) for the averaged path partition sum of
[GEOMETRIC (3)](GEOMETRIC.md), including the trivial path.
We prove a deterministic bound on a full-measure set of D:
\[
                       \sup_n\log Z_n(D)\le C_\theta(1+R(D)),       \tag{1}
\]
where \(\Pr(R>y)\ll\exp(-c y)\). Use natural logarithms
in this note unless otherwise indicated. All constants may
depend on the fixed block parameters.

## 1. Seed families

Use the two tests \(a,d\) of GEOMETRIC (1). An interval is bad
if its sum for either test is less than half the corresponding
positive iid mean times its length. A specified interval of
length m has probability \(\le\exp(-c m)\) for all large m.
Use [DEFECT](DEFECT.md) with these two families of seeds.

* For dyadic integers K take \(M=\lfloor2^{K/3}\rfloor\).
  A site is a seed if there is a bad interval of length
  \(\ge M\) within radius \(M^7\), including the interval itself
  in this radius.
* For the same K take \(M=\lfloor2^{K/100}\rfloor\).
  Use the same test with radius \(M^{201}\).

A union bound gives the exponential seed estimate required in
[VISIT](VISIT.md). Increase the fixed lower cutoff as needed.
The first family will be used for a uniform tightness estimate.
The second supplies typicality, and only needs a bound at
each **fixed** M before passage to the limit. As in MOMENTS §1,
testing the exponent \(1/100\) suffices. For
\(2^K\le L<2^{2K}\) every violation of GEOMETRIC (6) for
that exponent is covered by the second seed. The invariant
event can be taken to be the union of (6) for rational
exponents strictly between \(1/100\) and \(1/12\), leaving
slack under translation. This gives the estimates used in
[REVEAL](../iris/REVEAL.md) with exponent \(1/2\) in its
display (1), and those used in ASSEMBLY §3. The quantifier
over all exponents in the original GEOMETRIC is unnecessary
here.

## 2. Cost of deep pulses at terminal exceptions

Use decreasing physical indices \(i=n,\ldots,1\), with initial
state zero. At site i write \(x_i\) for the **input**, so
\(3^{r_i}x_{i-1}=P x_i+e_i\), \(P=2^t\). A pulse means
\(e_i\ne0\). Put
\[
   l_i=\max(1,\min(i,\lfloor\log_P(1/(4|x_i|))\rfloor)),
\]
using \(l_i=i\) at zero. Call a site with large \(l_i\)
regular if every subinterval of the next \(l_i\) sites,
including the current site in this range, of length at least
\(l_i^{1/3}\) is not bad. On any path,
\[
   \sum_{\substack{e_i\ne0,\ l_i\ge X\\ i\ \mathrm{regular}}}
                \log l_i\ll\frac{\#\{e_i\ne0\}}{\log\log X}.      \tag{2}
\]
This is exactly the deterministic argument of
[VARIABLE §2](VARIABLE.md). It only needs the stated growth
within the actual interval of length \(l_i\), not regularity
at all larger lengths.

For an irregular site take the unique dyadic K with
\(2^K\le l_i<2^{2K}\). There is a bad interval I of length
\(m\ge l_i^{1/3}\) among those next \(l_i\) sites. Thus i is a
seed of the first family. If it is a terminal exception of
DEFECT (1) for this parameter then I is a witness for R.
Uniformly in all paths,
\[
   \sum_{\substack{e_i\ne0,\ l_i\ge X,\ i\ \mathrm{irregular}\\
                        i\ \mathrm{terminal\ exception}}}
                                  \log l_i\ll R(D)                  \tag{3}
\]
for large X. To see this, take one such I per counted pulse
and select disjoint intervals greedily in decreasing length.
Charge each rejected interval to one selected interval it
meets. For a selected interval of length m, each pulse
assigned to it has \(l_i\le m^3\) and lies within distance
\(l_i\) of it. In the dyadic range \(H\le l_i<2H\), distinct
such pulses have spacing \(\gg_t H\). Indeed at the earlier
pulse the first nonzero carry has absolute value strictly
below its Q, where \(Q=3^{r_i}\), and Q must be greater than
one. The integer
\(3^q x_{i-u}-P^u x_i\), with q the count over the u steps
to the other pulse, is nonzero modulo Q, by coprimality.
For \(u<c_t H\) both terms are smaller than \(1/3\) in
absolute value, a contradiction. Hence at most
\(O_t(1+m/H)\) pulses in the dyadic range are assigned.
Summing \((1+m/H)\log(2H)\) over dyadic \(H\le m^3\)
costs \(O(m)\). Summing over selected intervals proves (3).

## 3. Rank along a zero run

Allow an arbitrary joint law on counts and carries in a fixed
environment D with counts supported on the prescribed pair.
Reveal the count and then the carry at each site. Let
\(K'\) be the sum of expected divergences of the count law
given the earlier history from the prescribed prior, as for
\(L'\) in CAUSAL. Put \(b=\sum_i\Pr(e_i\ne0)\).

Partition sites into runs ending at each successive pulse
inclusive, with a possible incomplete run at the end. At a
site with \(2\le l_i<i\), set
\[
 h_i=t(l_i+1)+2,\qquad
 p_i=\#\{j\text{ in this run up to i inclusive}:|x_j|\ge2^{-h_i}\}.
\]
The rank \(p_i\ge1\) is known before the carry is chosen.
For the truncated depth \(l_i=i\) use \(p_i=1\).
Define
\[
           u_i=(1+l_i)^{-2}p_i^{-2},\qquad
           z_i=\log^+(p_i/h_i^6)
\]
at these sites, with \(z_i=0\) at the truncated depths.
Then deterministically
\[
         \sum_{l_i\ge X}u_i\ll (1+\#\{e_i\ne0\})/X,                \tag{4}
\]
since ranks at a fixed nontruncated depth increase strictly
within the run, and each truncated depth occurs just once.
Also, for every fixed integer \(q\ge1\),
\[
 \sum_i\mathbb E[\mathbf1_{e_i\ne0,\ l_i\ge X}z_i]
       \le K'/q+o_{q,X\to\infty}(1)(1+b).                          \tag{5}
\]
Here the small term tends to zero as X grows **at fixed q**.

For (5) apply OCCUPATION §1 to a zero run under the independent
prior starting from its given input, with threshold zero on
the binary logarithm of absolute value. Its bound
\(\mathbb E M(h)\ll h^4\) implies
\(\|M(h)\|_{L^q}\ll_q h^4\) uniformly. Indeed after a visit,
restart at the next site with the remaining deterministic
environment. Iterating the first moment bound on ordered
tuples gives \(\mathbb E\binom{M(h)}j\le(C h^4)^j\) for
\(1\le j\le q\). At a zero initial state use zero counts of
visits to all finite bands. Thus, truncating at any horizon,
\[
     F=1+\sum_{h\ge X} h^{-6} M(h)
        \quad\text{satisfies}\quad
                         \log\mathbb E_{\rm prior} F^q=o_X(1).
\]
Use actual counts through the end of the run, including the
pulse if any, extended after the run by independent prior
counts, as in OCCUPATION §2. Before and through its pulse the
logarithmic input trajectory has not reached zero. For a pulse
at depth at least X this gives \(z_i\le\log F\).
The conditional divergence of the extended counts is at most
the conditional expected sum of the count costs through this
run, by the chain rule and convexity. Apply
\(q\mathbb E\log F\le D_{\rm KL}+\log\mathbb E_{\rm prior}F^q\)
at each run start and sum. Run starts are determined by the
past and have expected count at most \(1+b\), which proves (5).

## 4. Uniform tightness of the entropy

Write \(H_i\) for the conditional entropy of the carry at its
history including the current count and \(\sigma_i\) for the
realized surprise. For every \(\epsilon>0\), for sufficiently
large X we have
\[
        \sum_i\mathbb E[\mathbf1_{l_i\ge X}H_i]
        \le C R(D)+\epsilon(1+b+K').                              \tag{6}
\]
The fixed constant on R need not be small. The cutoff X may
be taken of the form \(2^{K_0}\) for dyadic \(K_0\).

For details, \(\log(1/u_i)\ll \log l_i+z_i\) at these
histories. The zero symbol's entropy contribution is at most
the total nonzero probability. On the nonzero symbols, for
each probability p use
\[
                   p\log(1/p)\le p\log(1/u_i)+C u_i .
\]
Thus on regular dates and irregular terminal exceptions we
can sum using (2)–(5), choosing q sufficiently large.
These classes and depths are known before the carry choice.

On the other irregular dates the causal version of VISIT (2)
applies for each K, by DEFECT §3, with cutoff \(U=M^{1/8}\).
The sum over dyadic \(K\ge K_0\) of the contributions from
\(s\le\sigma_i\le U\) is \(O_s(b/K_0)\) at fixed
\(0<s<1/4\). Surprises below s cost at most \(s b\)
plus the other contributions, since a zero symbol of
probability greater than \(e^{-s}\) costs at most the entropy
of the remaining symbols, and all these have surprise above s.

For \(\sigma_i>U\), the zero symbol costs \(o_{K_0}(1)\)
times the probability of a pulse at that history, since its
probability is below \(e^{-U}\). For each nonzero symbol
of probability p with surprise above U, if
\(\sigma_i>2\log(1/u_i)\), then
\(p\sigma_i\ll u_i\) since \(p<u_i^2\).
Otherwise
\[
                  \sigma_i\ll\log l_i+z_i,\qquad
                  \sigma_i\le C z_i ,
\]
the second bound following for large \(K_0\) from
\(\log l_i\le2K\log 2=o(M^{1/8})\).
Sum using (4)–(5) again. Choose s small, q large and then
\(K_0\) large. This proves (6).

## 5. The pressure bound and the power moment

Suppose (1) fails on the full-measure set from DEFECT §3.
Take environments and lengths with
\(\log Z_n(D)/(1+R(D))\to\infty\), and use the joint
nontrivial Gibbs laws of CAUSAL §2. In its notation
\(b\ll_t B_n,\ K'=L'\le S'\). On \(l_i<X\) there are at
most X terminal sites and elsewhere \(|x_i|\ge1/(4P^X)\),
so the total entropy on this part is \(O_X(1+B_n)\).
Using (6) with a small fixed \(\epsilon\) to absorb
\(\epsilon K'\), we obtain
\[
                 S'\ll 1+B_n+R(D).
\]
By the Gibbs identity \(S'\ge\log(Z_n(D)-1)\), so
\(B_n\to\infty\), \(R(D)=o(B_n)\) and \(K'=O(B_n)\).
Returning to (6) proves uniform tightness of the normalized
entropies as X increases. This holds also after conditioning
on all counts because \(l_i\) is known at the causal history.

The remaining ingredient for the limiting argument in
GEOMETRIC §§2–3 is environmental typicality in its
entropy-weighted marginal. We spell out the order of limits.
Use the second family in §1. On \(l_i<X\), the integrated
number of histories is \(O_X(1+B_n)\) as just noted.
For a **fixed finite range** of large dyadic K the terminal
exceptions occupy at most \(C_{\rm range}R(D)\) sites by
DEFECT §3. Their normalized contribution vanishes for this
range. Elsewhere bound the medium surprises by VISIT (2)
summed over these K, costing \(O_s(b/K_0)\) if the first
K is \(K_0\). One can use a single upper surprise cutoff
equal to the least \(M^{1/8}\) in this range. The higher
surprises cost \(o_{K_0}(1)O_X(1+B_n)\) in total by the
finite alphabet. Treat surprises below s once on the whole
union as in §4. The entropy here can be taken conditional
on all counts, as required for the weighted empirical
measure. Fixed environmental tests involve only finite
windows and have negligible endpoint errors.

Now pass to the weak limit for each finite range, then
increase its upper endpoint, using monotone convergence.
The estimates after passage are uniform in that endpoint.
Discard \(l_i\ge X\) by (6), then send \(K_0\) to infinity
at fixed X and s, and finally take X large and s small.
The resulting entropy-weighted marginal satisfies the required
growth event of §1. Therefore GEOMETRIC and CAUSAL give
the same limiting obstruction, excluded by ASSEMBLY as
in MOMENTS §2. This proves (1).

For almost every D the conditional density \(f_D\) has
\(\int f_D^2\le\exp(C_\theta(1+R(D)))\) by Parseval.
For \(0<\delta\le1\),
\[
               \int f_D^{1+\delta}\le
                  \left(\int f_D^2\right)^\delta
\]
by Hölder and normalization. The right side is integrable
over D for small positive \(\delta\) by DEFECT (2).
Jensen's inequality for \(f=\mathbb E_D f_D\) proves the claim.
