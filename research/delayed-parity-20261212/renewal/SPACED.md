# Sharp entropy and list size with repeated grade observations

**PROPOSED written theorem.** This gives a matching lower
example for [CHECKPOINTS](CHECKPOINTS.md) on the full period.
It also covers observations at every step. We use
[ENTROPY](../trace/ENTROPY.md), [LISTS](LISTS.md) and
[OVERLAP](OVERLAP.md), including their stated dependencies.
In particular the lower bound uses [FUSION (1)](../probe/FUSION.md)
and displacement capacity as in ENTROPY §4. The preliminary proof in §5
uses the S-adic Subspace Theorem input of OVERLAP when r
stays bounded. The general proof in §§7–8 removes this
dependency by using the marks to control the cross terms.

## 1. Statement

Take $n=rm$, with r and m positive integers. For a uniform
binary input x modulo $2^{n+1}$ use the shortcut Collatz map T
and odd counts $Q_i$. Observe the vector
$$
            v(x)=(Q_m(x),Q_{2m}(x),\ldots,Q_{rm}(x)).
$$
For any unit phases $b_v$ put
$$
 \begin{split}
     f_b(x)&=b_{v(x)}(-1)^{T^n x},\\
     p_b(h)&=|\widehat f_b(h)|^2,\qquad
     \rho(h)=\sum_v
       \left|\widehat{\mathbf1_{v(x)=v}(-1)^{T^n x}}(h)\right|^2 .
 \end{split}                                                       \tag{1}
$$
Use Fourier normalization $2^{-n-1}$. Thus $\rho$ is the
average probability on taking independent uniform phases
for all count vectors. The same average follows on using
independent uniform signs. Put
$$
                              S=r\sqrt m=\sqrt{rn}.
$$
We have, for each fixed $0<\delta<1$ as $n\to\infty$,
uniformly in r and m,

* A single list of at most $2^{O_\delta(S)}$ frequencies
  carries mass at least $\delta$ under **every** $p_b$
  and under $\rho$. All these entropies are $O(S)$.
* Every list of $\rho$-mass at least $\delta$ has at
  least $2^{c_\delta S}$ elements for some $c_\delta>0$.
  In particular $\mathsf H(\rho)\asymp S$.
* With probability tending to one over independent
  uniform phases $b_v$, every list of $p_b$-mass at least
  $\delta$ has at least $2^{c'_\delta S}$ elements for some
  $c'_\delta>0$. Thus the order S is attained also by
  individual phases and is sharp for their worst-case
  Fourier entropy. Some phase choices have much smaller
  entropy when r grows, for example $b_v=1$ by ENTROPY.

**All these bounds** extend in §§7–8 to arbitrary observation times
$0<t_1<\cdots<t_r=n$ with
$S=\sum_{i=1}^r\sqrt{t_i-t_{i-1}}$, $t_0=0$.
There is no condition on their spacing. We use this more
general schedule through §3. The independent phases can also
be replaced by independent uniform signs in the third assertion.
Here and below, logarithms of
probabilities and entropies are in bits.

## 2. Projection and the upper list

At each $0\le j\le n$, look at the schedule remaining
after deleting the first $n-j$ dates, subtracting $n-j$
from the strictly later observation times. Its law with
independent phases averaged is denoted $\rho_j$.
Allow also the individual phase laws $p_{j,b}$ for this
schedule. At $j=0$ the sign law is the point mass at 1
modulo two. All laws at j are supported on odd frequencies
modulo $2^{j+1}$ by changing x to $x+2^j$.

As in ENTROPY (5), write $\tau$ for multiplication by
three and $\pi_i$ for reduction modulo $2^{i+1}$. Then
$$
    (\pi_j)_*\rho_{j+1}=\tfrac12(\rho_j+\tau_*\rho_j),\qquad
    (\pi_i)_*\rho_j=\sum_d P_{j-i}(d)(\tau^d)_*\rho_i
                                     \quad(i\le j),             \tag{2}
$$
where $P_l(d)=2^{-l}\binom ld$. For individual phases in
the first identity the two laws on the right use the
shifted phase arrays. Indeed, fixing the first parity e
removes any observation at time one, substituting e for
it, and adds e to all subsequent counts. The remaining
grade profiles still index distinct original profiles,
so the two shifted laws have the same average $\rho_j$.
The even and odd substitutions are $x\mapsto x$ and
$x\mapsto3x+2$, respectively, in the coordinate remaining
after the first bit. This proves (2).

Couple frequencies $h_j$ through n as in ENTROPY §2.
For $\rho_n$ their laws are $\rho_j$. For individual
phases they are mixtures of the shifted laws. The relation
is
$$
                    h_{j+1}\equiv 3^{e_j}h_j\bmod 2^{j+1}
                                   \quad(e_j=0,1).               \tag{3}
$$
For $0\le i<j\le n$ with no observation strictly between
$n-j$ and $n-i$, the angle estimate holds in the form
$$
      \Pr\{\|h_j/2^{j+1}\|\ge 2^{-s}\}
                     \ll\sqrt{(1+s)/(1+j-i)}\qquad(s\ge1).       \tag{4}
$$
Indeed fusion with equal counts by $j-i$ makes the entire
remaining phase agree, since the first remaining observation
is at or after that delay. The same first translation estimate
and geometric average as in ENTROPY §1 suffice.

Partition the frequency steps $[0,n)$ at the reversed
observation times $n-t_i$. On each part $[i,k)$ use
the code of ENTROPY §3 from $h_i$ to $h_k$. It uses only
(3) and (4), measuring the proof's elapsed time from i.
In detail, a dyadic interval of length l starting at j
inside this part has bad probability
$O(\min(1,\sqrt{l/(1+j-i)}))$ by the endpoint test.
Thus its aligned decomposition gives expected total cost
$O(\sqrt{k-i})$ as there. Starting at $h_0=1$ this gives
a common prefix code of expected length $O(S)$, with the
schedule known. Entropy and the upper list follow by the
coding inequality and Markov's inequality.

## 3. A second moment for the averaged spectrum

We need
$$
          \big\|-\log_2\rho_n(h)\big\|_{L^2(\rho_n)}
                                               \ll S .          \tag{5}
$$
For a single observation-free segment $[i,k)$ from §2,
the conditional information in LISTS satisfies
$$
              \|I_{i,k}^{\rho_k}\|_{L^2(\rho_k)}
                                               \ll\sqrt{k-i}.    \tag{6}
$$
Here the lower residue is taken from the law $\rho_k$
itself, without any claim that this residue has law
$\rho_i$. We spell out the modifications to LISTS
because the phase array may have many indices.

Take its moment supremum over all schedules and all
subintervals of a single segment, with a fixed finite
horizon, using only the averaged laws. It is finite as
before. In LISTS (2), for the law at j, use projections
only to levels $v\ge i$ during the estimate on $[i,j)$.
The initial $j-v$ dates preceding this projection have
no strictly interior observations. Hence fusion by
$j-v$ kills the translated difference and the two
arm squares at grade d each give
$(\tau^d)_*\rho_v$ after averaging. This last statement
uses the injective shift of profiles in (2). The
coefficients in LISTS (2) still sum to
$O(\sqrt{L_c/(1+j-v)})$ with its translation parameter
$L_c=1+\log_2(1+|c|)$. Where LISTS §3 uses $v=0$
to bound the whole mass of the difference, use $v=i$
instead, giving exactly the required
$O(\sqrt{L_c/(1+j-i)})$. These are all its projection
requirements. In LISTS §4 the law at a shorter date
conditional on the previously chosen parity count
is always the corresponding averaged law, by (2)
and the same lift construction. Its simultaneous
description bound uses only the multipliers in (3).
Thus LISTS (3)–(9) hold on the indicated family,
closed under the subintervals used in that proof.
The $s=3$ closure and moment monotonicity give (6).

To combine segments, encode $h_k$ from $h_i$ under
the coupling of (2)–(3). Give the total exponent of
the multiplier in (3) over this segment in
$\lceil\log_2(1+k-i)\rceil$ bits. The decoder then
knows $\pi_i h_k$. Give $h_k$ by a conditional Shannon
code for $\rho_k$ over this residue, of length at most
$1+I_{i,k}^{\rho_k}(h_k)$. This code need not be the
common code used for the upper list. By (6) and the
marginal law at k the total code length D has
$\|D\|_2\ll S$ by the triangle inequality.
For the final output,
$$
             \mathbb E\,2^{-\log_2\rho_n(h_n)-D}\le1 .
$$
Indeed each description specifies one output, hence
has probability at most that of the output, and the
description weights $2^{-D}$ sum to at most one.
The positive excess over D has bounded second moment
by the exponential tail, proving (5).

## 4. Conditioning below many whole segments

Return to equal spacing m. We show that for any
$i$ divisible by m with $0\le i<n$, any set B of
residues modulo $2^{i+1}$ with
$\rho_n\{\pi_i h\in B\}\ge\delta$, and m sufficiently
large depending on $\delta$,
$$
      \mathsf H_{\rho_n}(h\mid\pi_i h\in B)
                     \gg_\delta \frac{n-i}{\sqrt m}.             \tag{7}
$$
This is the entropy of the conditional law on one event.
In the following computation the observation of a grade
at each segment end removes a cross term that required
spectral separation for a single sign in OVERLAP.

For $s\ge0$ write $B_s=3^{-s} B$ and
$$
       L_{j,s}=\rho_j\{\pi_i h\in B_s\}\qquad (j\ge i).
$$
Let $k\in\{i,i+m,\ldots,n-m\}$ and $j=k+d$ with
$\lceil m/2\rceil\le d<m$. Thus at horizon j the next
observation is after d steps. Use $w_d$ from
[OVERLAP §3](OVERLAP.md), the common marginal of the law
proportional to
$|a-a'|P_{d+1}(a)P_{d+1}(a')$. By (2) and OVERLAP (6),
$$
       L_{j,s}=\sum_a P_d(a)L_{k,s+a},\qquad
       R_{j,s}=\sum_a w_d(a)L_{k,s+a}\gg L_{j,s}.                \tag{8}
$$
Both quantities change by $O(d^{-1/2})$ when s increases by
one, by the sum bounds on first differences of the weights.

For fixed positive integer c let $H(c)$ be the displacement
capacity in ENTROPY. We claim
$$
   D_{j,s}(c):=
    \sum_{\pi_i h\in B_s}\rho_j(h)\sin^2(\pi c h/2^{j+1})
          =\frac{H(c)R_{j,s}+o(1)}{\sqrt{\pi d}} .              \tag{9}
$$
The error tends to zero inside the numerator as
$m\to\infty$, uniformly in $n,k,j,s,i,B$ with the stated
restrictions. As in OVERLAP §4, this is the energy of
a translated difference divided by two, projected first
to level k and then restricted by $\pi_i$. Average over
a uniform input prefix modulo $2^d$ and its translate
by c. On fusion by d the difference vanishes. On
survival with two prefix counts $a,a'$, the individual
squares after averaging the phases and projecting give
$L_{k,s+a},L_{k,s+a'}$, by the two affine substitutions.
When $a\ne a'$ the cross term averages to **zero**
since every profile on one arm differs from every
profile on the other already in the first observed
count. The total probability of survival with equal
grades is $o(d^{-1/2})$ by the joint count estimate
[OVERLAP (5)](OVERLAP.md), whose main term vanishes
on the diagonal. Each such cross term is bounded in
absolute value by one using Cauchy–Schwarz. Finally
OVERLAP (5) gives the diagonal contribution from
the two squares, with factor $1/4$, as
$$
 \tfrac14\left(\frac{2H(c)}{\sqrt{\pi d}}+o(d^{-1/2})\right)
               (2R_{j,s})+o(d^{-1/2}).
$$
This proves (9).

For completeness let $E_{j,s}$ be the entropy at horizon j
conditioned on $\pi_i h\in B_s$, using zero at null events.
By (2) we have for **every** $i\le j<n$
$$
  L_{j+1,s} E_{j+1,s}
    \ge \tfrac12\big(L_{j,s}E_{j,s}
                    + L_{j,s+1}E_{j,s+1}\big)
                       +L_{j+1,s}G_{j,s}.                      \tag{10}
$$
Here $G_{j,s}\ge0$ is the gain in entropy in mixing the
two conditioned laws at j, tripling the second, with
weights proportional to their event masses. This uses
that projection cannot raise entropy and tripling is a
permutation. Set the gain to zero for a null mixture.
For j in the upper half of each segment as above, with
$L_{j+1,s}\ge\delta/2$, the two masses are at least
$\delta/3$ for large m by (8). Choose c with $H(3c)\ne H(c)$
as in ENTROPY §4. Testing the mixture by success probability
$\sin^2(\pi c h/2^{j+1})$, the two success probabilities
are
$$
         D_{j,s}(c)/L_{j,s},\qquad
                    D_{j,s+1}(3c)/L_{j,s+1}.
$$
By (8)–(9) they are $O_\delta(m^{-1/2})$ and differ
by $\gg_\delta m^{-1/2}$. Indeed after scaling by
$\sqrt{\pi d}$ their leading terms have the same
factor $R_{j,s}/L_{j,s}$ bounded below by an absolute
constant. The two weights are bounded away from zero,
so the entropy gain of the binary test is
$\gg_\delta m^{-1/2}$ by strict concavity as in
OVERLAP §5. Testing only decreases the mutual information
with the branch, so $G_{j,s}\gg_\delta m^{-1/2}$.

Iterate (10). For each such j the sum
$\sum_s P_{n-j-1}(s)L_{j+1,s}=L_{n,0}\ge\delta$
by (2), so at least $\delta/2$ comes from terms
with $L_{j+1,s}\ge\delta/2$. Each of the $(n-i)/m$
segments therefore contributes $\gg_\delta\sqrt m$
to $L_{n,0} E_{n,0}$. This proves (7).

## 5. Every fixed fraction

Suppose along a sequence that some lists A with
$\rho_n(A)\ge\delta$ have $\log_2|A|=o(S)$.
After passing to subsequences we may take both
r and m to infinity. Indeed if m is bounded then
$$
       \rho_n(h)\le\sum_v\Pr(v(x)=v)^2
              =\left(\sum_a P_m(a)^2\right)^r\le 2^{-r},
$$
by the parity bijection and the maximal binomial atom.
If r is bounded, project to $i=m$ by (2). Some
tripled or inversely tripled image of the projected
list has mass at least $\delta$ for the law with
just the final count marked, which is the averaged
law at m in OVERLAP (1). That theorem gives
$\log_2|A|\gg_\delta\sqrt m$, a contradiction.

Take $i=m\lfloor r/2\rfloor$ and $B=\pi_i A$. By
(7) the integral of $-\log_2\rho_n(h)$ on the event
$\pi_i h\in B$ is $\gg_\delta S$. Its integral
over A is at most $\log_2|A|+O(1)$, by conditioning.
Thus by Cauchy–Schwarz and (5),
$$
          \rho_n\{\pi_i h\in B\}\ge\rho_n(A)+c(\delta)
$$
for a fixed positive constant. By (2) a list of size
at most $|A|$ at i has gained at least $c(\delta)$
in mass. Its log size is still $o((i/m)\sqrt m)$.
Repeat, using the same $\delta$ and gain, a fixed
number of times greater than $1/c(\delta)$, which
is possible since $r\to\infty$. The resulting mass
exceeds one. This proves the lower bound for
$\rho=\rho_n$. Taking, for example, a list of mass
one half formed by a Markov cutoff on the information
gives also the entropy lower bound.

## 6. Single random phases

To pass from the averaged lower bound to a single
phase choice, let $\mathcal A$ be the deterministic
set of frequencies with $\rho(h)>2^{-aS}$ for a
sufficiently small constant $a=a(\delta)>0$. It has
at most $2^{aS}$ elements. By the preceding lower
bound with mass $\delta/4$ and a smaller a,
$\rho(\mathcal A)<\delta/4$. We need two estimates. For
arbitrary $U>1$ observe that
$$
 \mathbb E\sum_{h:p_b(h)>U\rho(h)}p_b(h)
                \le \sum_{h:\rho(h)>0}
                     \frac{\mathbb E p_b(h)^2}{U\rho(h)}
                \le \frac{2}{U}.                               \tag{11}
$$
The second inequality follows by pairing the phases
in a fourth moment of a sum of independent uniform
complex phases. Secondly, use concentration for
the fixed set $\mathcal A$ as follows.

Let $w_v=\mathbf1_{v(x)=v}(-1)^{T^n x}$ in the input
space with normalized counting measure, and let P be
the orthogonal projection onto the characters indexed
by $\mathcal A$. The quadratic form matrix is
$D_{v,v'}=\langle w_v,P w_{v'}\rangle$. Its trace is
$\rho(\mathcal A)$ and
$$
     0\le D\le\operatorname{diag}(\Pr(v(x)=v)).
$$
Thus by independence,
$$
      \operatorname{Var}(p_b(\mathcal A))
        =\sum_{v\ne v'} |D_{v,v'}|^2
        \le\operatorname{tr}(D^2)
        \le\max_v\Pr(v(x)=v)=o(1).
$$
For the last estimate use
$(\max_a P_m(a))^r$, tending to zero whether r or
m grows. Therefore $p_b(\mathcal A)\le\delta/2$ with
probability tending to one. Also by (11) with
$U=2^{aS/4}$, all frequencies with $p_b>U\rho$
together have $p_b$-mass at most $\delta/4$ with
probability tending to one. On these two events any
list of size at most $2^{aS/2}$ has $p_b$-mass at
most
$$
                 \delta/2+\delta/4+2^{-aS/4}<\delta
$$
for large n, proving the assertion. The same argument
works for independent signs with a factor of two in
the variance bound and three in place of two in (11).

## 7. A single long first gap, with arbitrary later observations

We now prove the stronger assertion needed to allow every
schedule in the lower bounds and to drop the Subspace Theorem
dependency in §5. The phase averaging is important for this
strengthening.

Suppose the first observation occurs at time M, with
arbitrary later observations including the terminal count
at n. Put $k=n-M$. For every fixed $0<\delta<1$, uniformly
in n and the later schedule, we claim
$$
     \rho_n(A)\ge\delta
               \quad\Longrightarrow\quad
              \log_2 |A|\gg_\delta \sqrt M
                          \quad\text{as } M\to\infty.            \tag{12}
$$
Use a projection cutting strictly inside this first gap.
Choose $\ell=\lfloor\eta M\rfloor$, $i=k+\ell$, where
$0<\eta<1/8$ will be fixed sufficiently small depending
on $\delta$. Consider
$$
                 k+\lceil M/2\rceil\le j<n,\qquad d=j-i.
$$
The first observation at horizon j is after $d+\ell$
steps. Start with any B at level i of projected mass
$L_{n,0}\ge\delta$. Define $L_{j,s},D_{j,s}(c)$ as
in §4. Use the following version of (8),
$$
     L_{j,s}=\sum_a P_d(a)L_{i,s+a},\qquad
     R_{j,s}=\sum_a w_d(a)L_{i,s+a}.
$$
We assert that (9) still holds, now with numerator error
$O_c(\eta)+o(1)$ as $M\to\infty$.

Indeed project to level i after the first d steps.
The individual squares of (9) still give the stated
main term, including $o(1)$ in the numerator by
OVERLAP (5). For the cross term the prefix grades
$a,a'$ need no longer be equal. We show that, given
the two prefixes, its absolute value after averaging
the phases, before any constant factor, is at most
$$
    \sum_g\sqrt{P_\ell(g)P_\ell(g+a-a')}
                      \ll \exp\big(-c_0(a-a')^2/\ell\big)        \tag{13}
$$
for an absolute $c_0>0$. To see this, the two functions
of the remaining binary input have affine arguments
with odd slopes $3^a,3^{a'}$. Split each function by
the count $g,g'$ over the next $\ell$ steps. Independent
phase averaging annihilates terms with $a+g\ne a'+g'$
since these first observed counts already distinguish
the profiles. For every phase choice the function
restricted to g on the first arm has squared norm
$P_\ell(g)$ by the parity bijection and invertibility
of the argument substitution. The analogous assertion
holds on the other arm. Parseval and Cauchy–Schwarz on
the restricted frequency set give the sum in (13).
For its bound at least one of the two binomial arguments
deviates from $\ell/2$ by at least $|a-a'|/2$. Split
accordingly and apply Cauchy–Schwarz and the binomial
tail bound.

In the normalized survival main term $W_d$ of OVERLAP §3
the weight of the pairs with $a-a'=v$ is
$O(|v|/d)$, by the maximal binomial atom and the
normalizer of order $\sqrt d$. Hence the average of
(13) is $O(\ell/d)=O(\eta)$, using the summable
Gaussian bound with that weight. The error in the
joint survival law is $o(d^{-1/2})$ in sum norm.
This proves the assertion about (9), uniformly in B.

We need the new entropy above the projection, because
the arbitrary schedule below i could already have
large entropy. Iterate (10) all the way down to i.
The gain argument of §4 still works by fixing $\eta$
small enough that the two scaled probabilities remain
separated for $L_{j+1,s}\ge\delta/2$. Thus
$$
   L_{n,0} E_{n,0}\ge
       \sum_s P_{n-i}(s)L_{i,s} E_{i,s}
                          +c_\delta\sqrt M.                     \tag{14}
$$
The distribution of $\pi_i h$ on the event $\pi_i h\in B$
is a mixture of the corresponding conditioned laws
at i multiplied by $3^s$, with weights
$P_{n-i}(s)L_{i,s}/L_{n,0}$ by (2). Its entropy is
bounded by their weighted average plus
$\log_2(1+n-i)$. Subtracting this entropy with
weight $L_{n,0}$ in (14) gives for M large
$$
   \int_{\pi_i h\in B} I_{i,n}^{\rho_n}(h)\,d\rho_n(h)
                              \gg_\delta \sqrt M .               \tag{15}
$$
Indeed conditioning on this event leaves the distribution
over each of its individual residues unchanged.
Also $\|I_{i,n}^{\rho_n}\|_2\ll\sqrt M$ by (6), since
there is no observation strictly inside the removed
prefix.

If (12) fails, take a sequence of lists with mass at
least $\delta$ and $\log_2 |A|=o(\sqrt M)$. Set
$B=\pi_i A$. The integral in (15) over A itself is at
most $\log_2|A|+O(1)$ since the conditional information
is bounded by the full information. By Cauchy–Schwarz
the projected event has gained a fixed positive mass
depending only on $\delta$. By (2) some multiplied
image of B achieves this mass at horizon i. Its first
observation is now after $\ell$ steps, and its log size
remains $o(\sqrt\ell)$. Iterate a fixed number of times
as in §5, retaining the same $\delta,\eta$. No lower
bound on the ratio of the first gap to the whole
horizon was used, so every iteration gives the same
gain. This proves (12). In particular the case $M=n$
itself covers the averaged law with one observation,
without the spectral separation input of OVERLAP §3.

## 8. Sharp order for every schedule

For arbitrary positive gaps $m_u=t_u-t_{u-1}$ with
$t_r=n$ the lower bounds of §1 and §6 hold with
$$
                             S=\sum_{u=1}^r \sqrt{m_u}.
$$
More precisely the assertions are uniform for every
fixed mass fraction as $n\to\infty$. No extra analytical
inputs beyond §7 and the proof of (5) are needed.

To prove the claim for $\rho_n$, suppose that along
some sequence $\rho_n(A)\ge\delta$ and
$\log_2|A|=o(S)$. Then

1. $r=o(S)$, since the maximal atom is bounded by
   $\prod_u\sum_aP_{m_u}(a)^2\le 2^{-r}$ as in §5.
2. $\max_u\sqrt{m_u}=o(S)$. Otherwise on a subsequence
   project to level $n-t_{u-1}$ for a maximizing u and
   apply (2) to find a multiplied image of the list with
   at least the same mass. Its first gap $m_u$ tends
   to infinity, contradicting (12).

Choose an observation boundary so that the prefix and
suffix of the schedule each have square-root sum
$(1/2+o(1))S$, possible by the second property. Use i
equal to the length of the suffix and $B=\pi_i A$.
Apply the proof of (7) over the prefix segments.
Each gap $m_u$ greater than the fixed threshold there
contributes at least $c_\delta\sqrt{m_u}$ to
$L_{n,0} E_{n,0}$. Indeed that proof uses the identities
at the next observation for each j and requires no
equality of the other gap lengths. All shorter gaps
combined have square-root sum $O_\delta(r)=o(S)$.
Thus the projected event has information integral
$\gg_\delta S$. By (5) the same argument as in §5
gives a list at i with a fixed gain in mass. Its log
size is still of smaller order than the suffix square-root sum.
Iterate with that suffix a fixed number of times.
Both properties above persist under each such cut,
and the gain gives a contradiction.

Finally the concentration proof of §6 still applies.
The largest profile mass is now
$\prod_u\max_a P_{m_u}(a)=o(1)$ uniformly, by the
factor $2^{-r}$ when r grows and the bound from the
largest gap when r stays bounded. This proves the
claim also for a single random array of phases or signs.

## 9. Pure counts, and indicators of one grade profile

All statements in §§1 and 8 hold also for the phases
$b_{v(x)}$ **without the terminal parity sign**, including
the averaged probability using just the indicators
$\mathbf1_{v(x)=v}$. These assertions may be made on the
ordinary period $2^n$.

Indeed work first on the doubled period $2^{n+1}$. All
frequencies are now even and $h_0=0$ replaces $h_0=1$.
The projection, code and translated differences in
§§2–3 use precisely the same substitutions and bounds:
fusion before the first observation still forces
agreement of the whole function. In using LISTS (2)–(9)
in §3 only the permutation by three, the multiplier
relation, the translated difference estimate and
conditional normalization of the probabilities are
needed. All remain valid on the even support. The
dephasing arguments in §§4 and 7 are unchanged as the
individual arm phases still have modulus one and the
profile labels distinguish the same counts. Thus §8
and the random-phase argument in §6 apply, without
using the preliminary bounded-r argument of §5 that
went through odd frequencies. Finally divide each
frequency by two to return to the period $2^n$.

Here is a consequence for a single random grade
profile V sampled with the actual probabilities
$p_v=\Pr(v(x)=v)$ on a full period. Normalize the
indicator $\mathbf1_{v(x)=v}$ by $1/\sqrt{p_v}$,
optionally multiplying by the terminal sign. Write
$N_v(\delta)$ for the smallest list size carrying at
least $\delta$ of the normalized squared Fourier energy.
For fixed $0<\epsilon,\delta<1$,
$$
    \Pr\{c_{\epsilon,\delta} S\le \log_2 N_V(\delta)
                \le C_{\epsilon,\delta}S\}\ge1-\epsilon          \tag{16}
$$
for all sufficiently large n, uniformly in the schedule,
where $c_{\epsilon,\delta}>0$. The constants here are
allowed to depend on the exceptional probability.

Indeed the mixture of these spectral laws with weights
$p_v$ is exactly the averaged law. The upper list for
that law with omitted mass $\epsilon(1-\delta)/2$
gives the upper bound in (16) by Markov's inequality.
For the lower bound suppose along a sequence that a
set of profiles of total weight at least $\epsilon/2$
has $\log_2 N_v(\delta)\le a_n S$ with $a_n\to0$.
Every atom of a normalized indicator law, with or
without sign, is at most $p_v\le 2^{-r}$ by the triangle
inequality. Thus $r=o(S)$. The **total** number of
possible profiles has log at most
$$
            \sum_u\log_2(1+m_u)=o(S).
$$
To see this, bounded gaps contribute $O(r)$ with a
constant depending on the chosen cutoff, and above
a sufficiently large cutoff the ratio
$\log_2(1+m_u)/\sqrt{m_u}$ is arbitrarily small.
Taking the union of the small lists for all indicated
profiles now gives a list of log size $o(S)$ with
averaged mass at least $\epsilon\delta/2$, contradicting
§8. This proves (16).

In particular for one count $Q_n$ the logarithm of
the list size needed for its normalized level-set
indicator has order $\sqrt n$ in the sense of (16)
for a binomially sampled level. No specific prescribed
level is guaranteed by that assertion.
