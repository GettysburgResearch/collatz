# Sharp entropy and list size with repeated grade observations

**PROPOSED written theorem.** This gives a matching lower
example for [CHECKPOINTS](CHECKPOINTS.md) on the full period.
It also covers observations at every step. We use
[ENTROPY](../trace/ENTROPY.md), [LISTS](LISTS.md) and
[OVERLAP](OVERLAP.md), including their stated dependencies.
In particular the lower bound uses [FUSION (1)](../probe/FUSION.md)
and displacement capacity as in ENTROPY §4. The S-adic Subspace
Theorem input in OVERLAP is needed here only for a bounded
number of observation dates.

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

The upper bounds allow arbitrary fixed observation times
$0<t_1<\cdots<t_r=n$ with
$S=\sum_{i=1}^r\sqrt{t_i-t_{i-1}}$, $t_0=0$.
There is no condition on their spacing. We use this more
general schedule through §3. Here and below, logarithms of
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
