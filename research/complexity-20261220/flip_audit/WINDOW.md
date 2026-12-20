# Comparing two launches at the square-root arrival window

**PROPOSED.** A refinement of the one-bit test combines [Renewal](RENEWAL.md) with [Single](SINGLE.md) and, for one terminal parity alone, [Kernel](../response/KERNEL.md). Compare [Pad](../response/PAD.md), which uses an ordinary shift of the high word and a much wider transition. The observation here is that two known launch multipliers can cancel the ordinary fluctuations in the counts up to the nominal arrival. After cancellation a single fixed parity comparison has a response determined by the mass of failures that have passed the arrival window. No convergence of the odd frequency on a hypothetical escaping path is needed.

Use positive shortcuts $T(2x)=x,\ T(2x+1)=3x+2$, with $Q_j$ the odd count in the first $j$ steps. Write
$$
      \gamma=\log_2 3,\quad \mu=1-\gamma/2,\quad
      t_*=\lfloor n/\mu\rfloor,\quad \sigma=\gamma/(2\mu^{3/2}).
$$
Let $X$ be uniform on $[2^n,2^{n+1})$ in the integers and $g(x)$ be the indicator that $x$ never reaches 1. Let $p$ denote the natural density of successes, $r=1-p$ and $V=pr$. The proposed inputs in Renewal alone give these densities, $p>0$, and $r>0$ if there is any positive failure. We use $\Phi$ for the standard normal distribution function.

## 1. Experiments at deterministic dates

Fix $\lambda\in\mathbb R$ or $\lambda=+\infty$. For large $n$ put
$$
 \begin{aligned}
          m&=\lfloor n^{2/3}\rfloor,\qquad
          k=
          \begin{cases}
             t_*+\lfloor\lambda\sqrt n\rfloor,&\lambda\text{ finite},\\
             t_*+m,&\lambda=+\infty,
          \end{cases}\\
          j&=t_*-m\ \text{or}\ t_*-m-1
                       \ \text{so that}\ d=k-j\ \text{is even},\\
          h&=\lfloor n^{3/4}\rfloor,\qquad L=\lceil\log_2 n\rceil.
 \end{aligned}
$$
In particular $j>n$ and $k+h<5n$ eventually. For a uniform independent $U$ in the integer range $[0,2^{h+L})$ define
$$
      A=X+2^k U,\qquad
      B=2^d X+2^k[3^{d/2}U]_{2^{h+L}},
$$
with least nonnegative residues in brackets. A common leading 1 at position $k+h+L$ may be added to fix the total length. Both launches then have that same fixed length. The date and the transformations of the source use no stopping rule or orbit query.

Consider three tests.

* Let $J_n(X,U)$ indicate unequal **low $L$ bits** of $T^{k+h}A$ and $T^{k+h}B$. Equivalently, their parity words starting at the indicated date differ somewhere in $L$ letters.
* Let $P_n(X,U)$ indicate unequal **least significant bits** at that date alone. Write $a_n(X)=\Pr_U(P_n(X,U)=1)$.
* Let $C_n(X)$ be the unpadded count test
$$
              C_n(X)=1_{\{Q_k(X)-Q_j(X)-d/2>n^{3/8}\}}.
$$

The claims are
$$
 \begin{aligned}
       \mathbb E C_n &\longrightarrow r\Phi(\lambda/\sigma),\\
       \mathbb E|J_n-C_n|&\longrightarrow0,\qquad
       \mathbb E|a_n-C_n/2|\longrightarrow0 .                     \tag{1}
 \end{aligned}
$$
Thus a vanishing subsequence of the mean discrepancy of **one** specified pair of terminal parity bits at any fixed finite $\lambda$, including zero, would imply Collatz under the stated inputs. At $\lambda=0$ the proposed limiting parity discrepancy is $r/4$. At $+\infty$ it is $r/2$ and $C_n=g(X)$ except on $o(1)$ of the inputs. These are new tests for the missing estimate. There is no argument here that their discrepancies vanish.

The first assertion and the $J_n$ test use the estimates in Renewal, with only the scalar [Pair (P)](../logspace_audit/PAIR.md) added for $J_n$. For $a_n$ add the large-gap case of Kernel and hence its cited Wiener estimate. For the implications of zero discrepancy use also the positivity argument of Renewal §7. The single-bit **source** comparison below requires additional inputs.

### The change under one free source bit

Choose $i$ uniformly in a fixed proportional band $[an,bn)$, $0\le a<b\le1$, independently of $X,U$. Let $X^i$ toggle that source bit. In the two launches it changes respectively bits $i$ and $d+i$, leaving the high words alone. For the shared $U$ comparison put
$$
       D_\lambda(a,b)=\lim_n
              \Pr(J_n(X,U)\ne J_n(X^i,U)).
$$
Under the inputs of Single this limit exists and is also the corresponding limit for $C_n$. It is strictly positive for every such band and every fixed $\lambda$ as above if there is a failure. For the one-parity test the conclusion is
$$
 \begin{aligned}
   \lim_n\mathbb E|a_n(X)-a_n(X^i)|&=\tfrac12D_\lambda(a,b),\\
   \liminf_n\Pr(P_n(X,U)\ne P_n(X^i,U))&\ge \tfrac12D_\lambda(a,b). \tag{2}
 \end{aligned}
$$
The one-bit change is in the common **source** of the experiment. Each individual launch receives a single toggle. The test compares two outputs. It does not assert that the two launches themselves are Hamming neighbors.

For $\lambda=+\infty$ the answer for $D_\lambda$ is exactly [Single (1)](SINGLE.md), hence $0.9275116040809\ldots\,V$ on the middle third and $0.9419188351754\ldots\,V$ on the full band. For finite $\lambda$ use the following integral. For $0<z<1$ take the two limiting paths of [Haar](HAAR.md) to time $1/\mu$. Scale their endpoints by $\gamma/\mu$, and write $\nu_z$ for their joint measure restricted to **distinct** positions. It is a subprobability with mass $U(z)$ of Single (1), and each unrestricted marginal is normal with variance $\sigma^2$. Then
$$
      D_\lambda(a,b)=\frac{2r}{b-a}\int_a^b
          \int 1_{\{s_0\le\lambda\}}
                       (1-r\,1_{\{s_1\le\lambda\}})\,
                   d\nu_z(s_0,s_1)\,dz .                          \tag{3}
$$
The density in [Single (9)](SINGLE.md), at $\kappa=0$ and with the indicated rescaling, gives an explicit Gaussian integral. It is positive at every pair of distinct finite coordinates. The inner integral is at least $p\,\nu_z(s_0\le\lambda)>0$. These observations also give the limiting case $+\infty$ by monotone thresholds and dominated convergence.

## 2. A clock that can be retained before exposing the endpoint

We explain the probability details for (1). Run the width recursion of [Renewal §3](RENEWAL.md) on the actual trajectory, using block lengths $l=\lceil\log_2 V\rceil$, actual counts and the same width parameters. Begin on the full uniform cube $[0,2^{n+1})$, but run the recursion with **initial** $V=2^{n+1}$ and $a=0$ even when the observation is restricted to its top half. Denote the clock at first exit below block length $M_n=\lceil n^{1/4}\rceil$ by $S_0$. Stop with a default value on a noncentral count. Continue also to a second floor of fixed sufficiently large length $M$, giving clock $S$ and endpoint $Y$. We will need
$$
 \begin{gathered}
  ( (S_0-t_*)/\sqrt n,\ g(X))
                \Longrightarrow (\sigma Z,\ G),\\
          Z\sim N(0,1),\qquad G\sim\operatorname{Bernoulli}(r),
                      \qquad Z,G\text{ independent}.              \tag{4}
 \end{gathered}
$$
Some care is needed in proving (4) on the upper half. Bounded density alone transfers exceptional events, but it need not transfer independence.

For an unconditioned cube of size $2^b$ with $b=n$ or $n+1$, start with width $2^b$ and stop at $M_n$. By Renewal §§2–3 the joint final parameters, elapsed clock and endpoint are within $o(1)$ in TV of the iterated model, with $S_0=O(n)$ and
$$
       \mu S_0=b-w_{\rm end}+\gamma(Q_{S_0}-S_0/2)+O(1),
                      \qquad w_{\rm end}=O(M_n).                  \tag{5}
$$
This is also the deterministic width identity on central paths. In the model, $Q_{S_0}$ is the count in a single iid fair stream up to its random clock. The maximal inequality gives $S_0=t_*+O_{\Pr}(\sqrt n)$, then the centered difference from using exactly $t_*$ letters is $o_{\Pr}(\sqrt n)$ by the same inequality on bounded multiples of $\sqrt n$ before and after $t_*$. This proves the normal limit by the ordinary binomial CLT. Moreover the final endpoint retained by the sampler, conditional on its parameters and clock, has the progression law of [Renewal (2)](RENEWAL.md), with $\log_2 V_{\rm end}\ge(2/3)M_n-O(1)$ and multiplier exponent at most $(\log_2 V_{\rm end})^{1/6}$ for large $n$. Thus the conditional expectation of $g$ at that endpoint is uniformly $r+o(1)$. Exact invariance of failure along the true path proves independence in (4) on both full cubes for their respective width choices. The launch zero has negligible mass and may be kept as zero.

To subtract the smaller cube we verify that its two width conventions give asymptotically identical centered clocks. The following estimate will also identify the joint times for two launches. For every small fixed $\kappa>0$ use $t_\kappa=\lfloor n(1-\kappa)/\mu\rfloor$. In either full-cube experiment, for its stated initial width,
$$
   \lim_{\kappa\downarrow0}\limsup_n
      \Pr\left(\left|\frac{S_0-t_*}{\sqrt n}
         -\frac{\gamma}{\mu}\frac{Q_{t_\kappa}-t_\kappa/2}{\sqrt n}\right|
                                  >\epsilon\right)=0              \tag{6}
$$
for every fixed $\epsilon>0$.

Indeed use the actual block bounds from Renewal §3.1 up to $S_0$. Except with arbitrarily small probability, every block numbered $u=0,1,\ldots$ has maximal centered prefix count at most $C\sqrt{(u+1)l_u}$, and $S_0=t_*+O_{\Pr}(\sqrt n)$. For fixed $\kappa$ and large $n$ the block containing $t_\kappa$ then has length $O(\kappa n)$. To see this, every nonfinal block leaves at least $2l_u/3$ further dates from the **next** block, and a final block has length $O(M_n)$. Also $l_u\le(n+1)(.90)^u$. The centered change between $t_\kappa$ and $S_0$ divided by $\sqrt n$ is thus bounded by a constant times
$$
              \sum_{u\ge0}\sqrt{(u+1)\min(C'\kappa,2(.90)^u)}.
$$
This tends to zero by dominated convergence. Equation (5) gives (6). On the lower cube (6) holds for the width $2^n$ directly and for width $2^{n+1}$ by restriction at cost two. The same count at $t_\kappa$ approximates both clocks, proving their scaled difference tends to zero in probability. Subtract the lower cube from twice the full-cube law with $b=n+1$ against bounded continuous tests in (4), to get (4) on the upper half. The comparison (6) holds there too.

## 3. Detecting an excess count

On paths central through the fixed floor $M$,
$$
             0\le S-S_0\le10M_n,\qquad Y\le2^{2M}.
$$
The probability of any noncentral block or a violated prefix bound is arbitrarily small by raising $M$ and the constant $C$ of §2. This is exactly the exceptional-probability argument of Renewal §3.1. Thus $S=t_*+O_{\Pr}(\sqrt n)$ outside the prescribed exceptional cost. For fixed large $M$ and large $n$, with that convention, $j<S$ and $S-j=O(m)$. The block containing $j$ has length $O(m)$ by the next-block argument in §2. Geometric shrinkage and $O(\log n)$ blocks imply
$$
          \max_{j\le t\le S}
             |Q_t-Q_j-(t-j)/2|\ll_C \sqrt{m\log n}=o(\sqrt h).     \tag{7}
$$
The possible first partial block costs twice the prefix maximum.

If $k\le S$ apply (7). If $k>S$ and $g(X)=0$, the finite successful endpoints $Y\le2^{2M}$ each reach 1 in a finite time, uniformly for that fixed finite set. Afterward the departures alternate. Thus the centered count in the additional segment is $O_M(1)$, with no effective bound needed. In both cases
$$
                     |Q_k-Q_j-d/2|=o(\sqrt h).
$$
Also the logarithms of both $T^jX$ and $T^kX$ are $O(m+M)$ by the worst halving bound going back from $Y$ and at most doubling going forward.

On the other hand if $g(X)=1$ and $k-S\ge\epsilon\sqrt n$, then the path from $Y$ avoids 1 and 2. Each odd departure there has multiplier at most $5/3$. For $u=k-S$ and $q=Q_u(Y)$,
$$
          1\le T^uY\le Y(10/3)^q2^{-u},\qquad
                       q-u/2\ge u/14-O(M)
$$
by $(10/3)^4<2^7$. Therefore $Q_k-Q_j-d/2\gg_\epsilon\sqrt n$ by (7). The interval $|k-S_0|\le2\epsilon\sqrt n$ has arbitrarily small limiting probability by (4) as $\epsilon\downarrow0$, and none in the limit at $+\infty$. Combining the estimates and removing the floor and prefix error costs proves
$$
           \Pr\big(C_n(X)\ne g(X)1_{\{S_0\le k\}}\big)\to0 .       \tag{8}
$$
In particular (4) gives the first part of (1).

## 4. Two terminal readings

At the shared clock $k$ the two actual states, reduced modulo $2^{h+L}$, are
$$
       A'=3^{Q_k(X)}U+T^k X,\qquad
       B'=3^{Q_j(X)+d/2}U+T^j X.                                  \tag{9}
$$
The second identity uses $d$ initial halvings. Reading the low $L$ bits after $h$ more dates depends only on these residues. The grade difference in (9) is precisely the centered count increment tested above.

On the small increment cases of §3, the logarithms of the intercepts are $o(h)$ and the gap is $o(\sqrt h)$. Apply [Pair (P)](../logspace_audit/PAIR.md) with the lower-grade state as Haar variable. The logarithm of the relative displacement is $O(1+m+M+|\text{gap}|)$, hence $o(h)$. Thus with probability $1-o(1)$ the two affine arms coincide in grade and state by $h$ dates. This forces $J_n=P_n=0$.

On the large increment case the gap has magnitude $\gg_\epsilon\sqrt n$. Under the uniform shared variable the gap evolves by martingale differences bounded by one, since each parity is marginally fair. The chance of any tie through $h$ is $O_\epsilon(h/n)=o(1)$. Given the first $h$ digits, if the gap at that date is $a\ne0$, the states have odd slopes with ratio $3^a$ in the remaining uniform $L$ digits. Their probability of congruence modulo $2^L$ is at most
$$
        2^{-L+v_2(3^{|a|}-1)}
               \le 4|a|2^{-L}=O(h/n).
$$
Here $|a|\le d+h=O(h)$ and the valuation bound is by repeated squaring. This proves $J_n=1$ with probability $1-o(1)$ on that case, using no cancellation theorem at a single terminal date. For $P_n$, [Kernel §4](../response/KERNEL.md) applies directly since the initial gap is polynomial in $h$ and its ratio to $\sqrt h$ tends to infinity. This gives conditional probability $1/2+o(1)$ uniformly there. With (8) and the arbitrarily small exceptional costs this proves (1).

## 5. Two source positions and their marks

Let $i/n\to z\in(0,1)$ outside the exceptional sets of [Haar §1](HAAR.md). On the paired octave compare $X,X^i$. Each arm has the uniform marginal law, so (6) and (8) hold simultaneously by a union bound. At fixed $\kappa$ the two approximating expressions in (6) have joint limit $\gamma(W_0,W_1)$ of [Single (5)](SINGLE.md), by its notation. We need this with the two failure marks retained.

For explicit justification, partition the two grade ranges in Single §§2–3 into bounded bins. In addition to selecting the two marks, keep the bins in the comparison. All errors there were in mean conditional bin probabilities or in the probability of a bad cell and bin weighted by the selected marginals. Thus the same estimate applies with an arbitrary bounded function of the two bin indices retained. On the diagonal of the limiting positions, (8) of Single assigns the same mark. Off it use the density (9) there, which converges in $L^1$ as $\kappa\downarrow0$. Multiplication by the two threshold indicators can be included in the finite box approximation by splitting each box at the threshold. Both limiting marginals are Gaussian, so refining the bins and discarding a small neighborhood of each finite threshold costs arbitrarily little. The off-diagonal marks can therefore be averaged as independent Bernoulli variables of parameter $r$ in each box, independently of the limiting positions, by Single §4. This argument requires only off-diagonal color mixing, since the diagonal contributes zero to the change of the thresholded label.

By (6) this computes the limit of the disagreement for the table on the right side of (8). Exchange symmetry gives the factor two in (3). For $\lambda=+\infty$ one may simply use $C_n=g(X)$ outside $o(1)$ mass by (4), (8). The averaging over $i$ is justified as in Single §5, using the continuity in $z$ of the off-diagonal integrals on interior compact intervals by the explicit killed Gaussian density. This proves (3) for $C_n$. Apply (1) on both marginals and use the triangle inequality to get the same limit for $J_n$ and the equality in (2). The inequality in (2) follows by conditional Jensen. No independence is assumed between the two evaluations at the shared $U$.

## 6. Interpretation and a shorter post-arrival version

The comparison strips away counts accumulated before $j$. It does not locate the first visit of any prescribed integer. The two postulated population effects are separated. On a typical successful path the centered count changes by little relative to $\sqrt h$ on this short interval. On any failing path which has already reached a fixed bounded site, the subsequent odd surplus is forced over a sufficiently long interval starting at that site. The new contribution of (3) is to preserve the entire $\sqrt n$-scale transition in the one-bit disagreement.

For the special case of merely detecting failure after the window there is a shorter implementation using very few extra high digits, described in [Probes](PROBES.md). It does not resolve the finite-$\lambda$ profile. The [finite checks](check_probes.py) test (9) and the Boolean change-of-input identities only.

