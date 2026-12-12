# A quantitative bound on trit table overlap

**PROPOSED written theorems.** Consider the conditional trit
tables of [Sections](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/symbolic/Symbolic63Singular.md)
and [Reflected](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/pointwise/Pointwise63Reflected.md).
The following estimates control whole ranges of dates at once,
with a freely chosen additional trit depth. We also allow
arbitrary thinning of the mass at each date. The application
to the observed real window in Section 5 uses a limit at
**fixed** trit depth. The moving-depth estimates in Sections
1–4 concern the indicated conditional tables themselves.

Use the two fair maps \(x/2,(3x+1)/2\) on the real and ternary
coordinates and their joint stationary pair \((R,Z)\).
Let f be the specified real density from
[Density](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/DENSITY.md).
Write \(\nu_x\) for the law of \(x-Z\) conditional at \(R=x\)
from Sections §1. Use the positive next-odd map U and write
\(A_d(x)\) for the total halving count of d odd departures
from odd x. For \(k\ge1\) set \(D=3^k\), and write \([k]\)
for projection to residues modulo D.

For \(d\ge1\) let \(P_d\) be **any** nonnegative table dominated
entrywise by
\[
       \sum_{x>0\ {\rm odd}} f(x)
                         \big((2^{-A_d(x)})_*\nu_x\big)^{[k]}.       \tag{1}
\]
Here a subscript star means pushforward by multiplication.
The dominating table has mass \(1/2\) by
[Diagonal (4)](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/DIAGONAL.md).
The sum over only escaping x, with no other changes, is an
important example. For nonnegative tables define
\[
           O(P,Q)=\sum_b\min(P(b),Q(b)).
\]
Use sum norm \(\|\cdot\|_1\), without division by two.

### Results

* For any nonnegative reference Q of mass at most one,
  \[
     \frac1N\sum_{d=1}^N O(P_d,Q)\ll
                       \frac{1+D/N}{\sqrt k}.                       \tag{2}
  \]
  For varying nonnegative references \(Q_1,\ldots,Q_N\)
  satisfying \(Q_d(3^v\mathbb Z/D)\le C3^{-v}\) for
  \(0\le v\le k\), let \(V=\sum_{d<N}\|Q_{d+1}-Q_d\|_1\).
  Then
  \[
     \frac1N\sum_{d=1}^N O(P_d,Q_d)\ll_C
                     \frac{1+D(1+V)/N}{\sqrt k}.                    \tag{3}
  \]
  The indices on first differences start at 1.
* For \(D\le N\), if the mean mass of the \(P_d\) is at
  least \(\epsilon>0\), then
  \[
       \frac1{N^2}\sum_{d,d'=1}^N O(P_d,P_{d'})
                                    \asymp_\epsilon k^{-1/2}.       \tag{4}
  \]
  Giving \((d,b)\) mass proportional to \(P_d(b)\), the
  marginal entropy of b is \(\ln D+O_\epsilon(1)\), and
  the mutual information of d and b is
  \(\tfrac12\ln k+O_\epsilon(1)\).
* In particular, suppose \(P_d\) consists of the escaping
  summands of (1). If any positive trajectory escapes, then
  for **every sufficiently large fixed k**,
  \[
       \liminf_{N\to\infty}\frac1N
                        \sum_{d<N}\|P_{d+1}-P_d\|_1>0.              \tag{5}
  \]
  The same holds for the real observations in Section 5.
  Proving the vanishing of this lower limit at all fixed
  resolutions would rule out escape. No such upper bound is
  known from this argument.

The inputs include the external estimates used in the linked
notes, in particular the counted merger estimate. The proofs
of (2)–(4) use no assumption on whether any orbit escapes.

## 1. A common compressed list, with the valuation retained

Run k odd steps from the rational \(p/D\), for p positive
odd, decreasing the assigned exponent j of three at each
step. Replace the current numerator u by the odd part of
\(u+3^{j-1}\). Write x for the final odd positive integer,
s for the total halving count and
\[
      B(p)=2^{-s}p\bmod D,\qquad \pi(p)=D^{-1} f(p/D).
\]
By Sections §1, p has weight \(\pi(p)\) in (1), and at
date d is observed at
\[
                         2^{-A_d(x)}B(p).                         \tag{6}
\]
Indeed a path of k reverse gaps at real x has numerator
\(p=2^s x-B\), where B is its affine offset, and probability
\(3^{-k} f(p/D)/f(x)\). Each p occurs once, by the rational
forward rule. We have
\[
 \pi(p)\asymp D^{-1}(1+p/D)^{-2},\qquad
 \pi\{p:x=y\}=f(y),\qquad x\le p+D.
\]
In particular the unthinned mass on multiples of \(3^v\)
is \(3^{-v}/2\) for \(0\le v\le k\), using Diagonal (4)
at the smaller denominator. This bound passes to \(P_d\).
Entrywise thinning can equivalently be realized by reducing
the weights of the individual p at each date.

For \(0\le v\le\lfloor k/2\rfloor\), collect all pairs
\((x,B(p))\) obtained on the **short list** \(1\le p\le D\)
with \(v_3(p)=v\). Denote by \(B_{x,v}\) the set of second
coordinates at x. We claim
\[
  \sum_x |B_{x,v}|\ll \frac{D3^{-v}}{\sqrt k},\qquad
  \pi\{p:(x,B(p))\text{ absent from all these lists}\}
                                         \ll k^{-1/2}.             \tag{7}
\]
Here absence means the absence of the **pair**, even if p
itself exceeds D. In particular all listed x satisfy
\(x\le2D\).

These are valuation and tail variants of Sections (7)–(9).
Allow even numerators temporarily, with initial halvings.
Select a representative on the short list with least s for
each pair. It is odd since halving an even numerator preserves
the pair. Compare this numerator p to \(p+D\), with rational
denominator D. If the two paths have equal state and count
after \(l=\lfloor k/4\rfloor\) raw steps, then \((p+D)/2\)
is a shorter representative with the same valuation, since
\(v<k\). Thus only merger failures contribute. The comparison
is a test on \(pD^{-1}\bmod 2^l\), with at most
\(O(2^l/\sqrt k)\) failures. Multiples of \(3^v\) run through
complete periods and a remainder, giving the first bound as
\(D3^{-v}\gg 2^l\). Bounded k are absorbed in constants.

On \(jD<p\le(j+1)D\), compare p with \(p-jD\) in **one**
translation of size j at denominator D. Outside a fraction
\(O(\sqrt{(1+\ln(2+j))/k}+2^l/D)\) of the whole block,
the pair is preserved, by Sections (7). The short
representative can be made odd by initial halvings.
Sum the costs with weights \(O((1+j)^{-2})\) and discard the
large valuations by the multiple-of-three estimate. This
proves (7).

## 2. Counting dates

At any valuation v retained in (7), powers of 2 permute
the shell transitively with period \(T_v=2\cdot3^{k-v-1}\).
For instance 4 has order \(3^{r-1}\) modulo \(3^r\),
by cubing starting from \(4-1=3\), and 2 has order two
modulo three.

The clock \(a_d=A_d(x)\) is strictly increasing and
\[
                          a_N\le2N+\log_2 x .                     \tag{8}
\]
This follows by multiplying \(3u+1\le4u\) along the path.
For a fixed b of valuation v, a necessary condition for it
to be reached by a listed pair at x is
\[
                          2^{a_d}b\in B_{x,v}.
\]
At most \(|B_{x,v}|\) classes of \(a_d\bmod T_v\) work.
From (8), the fraction of dates for which **any** listed pair
can reach b is at most
\[
 \frac1N\sum_x |B_{x,v}|
               \left(1+\frac{2N+\log_2(2D)}{T_v}\right)
                        \ll\frac{1+D/N}{\sqrt k}.
\]
The overlap at the listed positions costs at most the
corresponding Q mass. The omitted p cost \(O(1/\sqrt k)\)
regardless of date. This proves (2).

For varying Q we give the details to avoid a uniform bound
on the individual increments of the clocks. For nonnegative
weights \(u_d\) and any set S of classes modulo T, one has
\[
 \sum_{d=1}^N u_d\mathbf1_{a_d\bmod T\in S}
 \le |S|\left(
    T^{-1}\sum_{d=1}^N u_d(a_{d+1}-a_d)
         +u_1+2\sum_{d<N}|u_{d+1}-u_d|\right).                    \tag{9}
\]
Indeed fill all integer positions from \(a_d\) through
\(a_{d+1}-1\) with weight \(u_d\), which can only increase
the left side. A consecutive interval of length n contains
each residue \(n/T+O(1)\) times with absolute error at most
one. Summation by parts gives (9), even with a single copy
of the variation term by using suffix counts.

Apply (9) for each x and b with \(u_d=Q_d(b)\). For a
given x,v the first term, summed over b of valuation v,
costs at most
\[
             C |B_{x,v}|\, T_v^{-1}\,3^{-v}
                                  (2N+2+\log_2(2D)).
\]
This uses (8) after summing the increments. The total over
all x,v is \(O_C((N+k)/\sqrt k)\) by (7).
The remaining terms over everything cost
\(O_C(D(1+V)/\sqrt k)\) by (7). Include again the omitted
mass and divide by N to obtain (3).

## 3. Sharp order of pairwise overlap

The upper bound in (4) follows immediately from (2).
For the lower bound we can restrict p to those with
\[
  x\le C_\epsilon,\qquad p\le C_\epsilon D,\qquad
                         |s-2k|\le C_\epsilon\sqrt k,
\]
while retaining mean mass at least \(\epsilon/2\).
Indeed the first two losses use the inverse-square tails
and the third uses Sections (10), the first absolute
centered moment estimate in the reference law.
At fixed b,d,x,s and \(\lfloor p/D\rfloor\), (6) specifies
p uniquely. Every retained table \(P'_d\) therefore has
all entries at most \(H=C'_\epsilon\sqrt k/D\).
Consequently
\[
 \frac1{N^2}\sum_{d,d'}O(P_d,P_{d'})
  \ge H^{-1}\sum_b\left(\frac1N\sum_d P'_d(b)\right)^2
  \ge \frac{\epsilon^2}{4DH}.
\]
This proves (4).

## 4. Entropy

The average table has every entry \(O(1/D+1/N)\).
Indeed a p at valuation \(v<k\) can reach a given b on that
shell at most \(1+(2N+\log_2 x)/T_v\) times by (8).
Use its weight \(\pi(p)\), the multiple-of-three estimate and
\[
       \sum_{p:\,3^v\mid p}\pi(p)\log_2 x
                               \ll (k+1)3^{-v},
\]
which follows from \(x\le p+D\) by summing over the blocks
of length D. At zero the unthinned mass is \(1/(2D)\).
This proves the asserted marginal entropy for \(D\le N\)
and mean mass at least \(\epsilon\).

For the conditional entropy, in the normalized experiment
the probability of an omitted p in (7) is
\(O_\epsilon(1/\sqrt k)\). At each date the others use at
most \(O(D/\sqrt k)\) cells. Paying at most \(\ln2\) for
the omission indicator gives
\(H(b\mid d)\le\ln D-\tfrac12\ln k+O_\epsilon(1)\).
Conversely \(H(p\mid d)\ge\ln D-O_\epsilon(1)\). In fact
a date of mass m has conditional probabilities at most
\(C/(Dm)\). The extra \(-\ln m\) in the loss has bounded
mean by the boundedness of \(m|\ln m|\) and the lower
bound on mean mass. In the whole experiment the entropies
of x and \(\lfloor p/D\rfloor\) are \(O_\epsilon(1)\) by
their inverse-square tails. Also
\(H(s)\le\tfrac12\ln k+O_\epsilon(1)\), using the same
moment bound as Section 3 and comparison with probabilities
proportional to \(\exp(-|s-2k|/\sqrt k)\).
The uniqueness used in Section 3 now gives the matching
lower bound on \(H(b\mid d)\). Subtracting from the marginal
entropy proves the information assertion. The same reasoning
at a single date of mass at least \(\epsilon\) gives that
date's entropy \(\ln D-\tfrac12\ln k+O_\epsilon(1)\).

## 5. Fixed-width observations and escape

Now let \(P_d\) consist of the escaping summands of (1),
of constant total mass E. Applying (3) with \(Q_d=P_d\)
gives (5) when \(E>0\), since its left side is E.
Consider instead
\[
 M_{d,k}(b)=3^d\Pr\big\{\lfloor R\rfloor\ {\rm odd},\
          \lfloor R\rfloor-Z\equiv 3^d b\pmod{3^{d+k}}\big\}.
\]
For each fixed k, Reflected (4) gives
\(\|M_{d,k}-P_d\|_1\to0\) as d grows. Thus if any positive
trajectory escapes, (5) holds with \(M_{d,k}\) in place
of \(P_d\). If none escapes these tables tend to zero in
sum norm for every fixed k. This proves equivalence of
nonexistence of escape to each of the following properties.

* The observed tables converge on every fixed trit depth.
* The mean changes have lower limit zero at every fixed depth.

By (4), for \(E>0\) the upper and lower limits in N of the
mean pairwise overlap of the observed tables, at fixed k,
are both comparable to \(k^{-1/2}\). Reflected (5) also
permits growing depth with an **additive** \(o(1)\) error
in the averages on its stated range.

For clarity, \(M_{d,k}\) is not assumed to satisfy (1)
at finite d. The real displacement in this experiment
can allow signed rational preimages in the k extra gaps.
The statements here about \(M_{d,k}\) use the stated
comparisons or limits. Equations (2)–(4) themselves hold
at every N and k in their indicated ranges for tables
dominated by (1).

## Verification boundary

[Weights12Scenery.lean](Weights12Scenery.lean) proves the finite
weighted clock inequality (9) for one residue, with natural
weights and only their upward variation. Use its extra final
weight equal to the last observed one. Summing over residues
and scaling rational weights, then taking limits, gives the
form used here. The applications to probabilities, the entropy
estimates and the compressed lists are written mathematics.
