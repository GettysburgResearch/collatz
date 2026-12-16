# A linear information cost from a second moment

**PROPOSED, conditional on [Multiplicity](../renewal/MULTIPLICITY.md),
[Exact packets](../renewal/EXACTPACKETS.md) and their stated inputs.**
The rank conclusions use the additional input of [Entropy](ENTROPY.md).
Only the shortcut $T(x)=(3^{x\bmod2}x+(x\bmod2))/2$ is used.
We give a version without a loss in the power of the log height.
The key is to keep the summable weight of the trit discrepancy
**before** taking a second moment over starts.

## 1. Estimates

For a bounded Hilbert-space label of norm at most one, invariant
above B, put $X=B2^R$ and $g(x)=f(\lfloor x\rfloor)$.
With $0<\gamma<1/2$ fixed and
$2^{\gamma R}\le J\le2^{(1-\gamma)R}$, write $A_J$ for the
continuous forward average on length J. Then
$$
   \frac1X\int_X^{2X}\|(A_J-A_{2J})g(x)\|^2\,dx
                                  \ll_\gamma R^{-1}.           \tag{1}
$$
If X is an integer, put $F(i)=f(X+i)$ on the cyclic group of
size X. As in [Middle](MIDDLE.md), for physical frequencies
with $2^{-(1-\gamma)R}\le v\le2^{-\gamma R}$,
$$
    \boxed{\quad\sum_{v\le|\xi|<2v}\|\widehat F(\xi)\|^2
                                    \ll_\gamma R^{-1}.\quad}   \tag{2}
$$
Under the additional assumptions of Entropy, take B equal to one
and a fixed Boolean invariant label with mean strictly between
zero and one. For some $c_f,\delta_f>0$, approximating
$F(i+j+k)$ with at most a fraction $\delta_f$ of disagreements
over any residue ring $\mathbb Z/m\mathbb Z$, $m\ge2$, requires
$$
    \boxed{\quad
         r\log m\ \ge\
         \mathsf H(C_i)+r_j\log m+\mathsf H(C_k)
                    \ \ge\ c_f R .
         \quad}                                                \tag{3}
$$
The notation is that of Entropy (1), with r slices in total.
This bound holds simultaneously in the sense that it is uniform
over all moduli and fits. It is not additive in the moduli.
The constant is label dependent. It need not be near one.

## 2. A pointwise majorant at each width

Use
$$
       D(y)=g(y)-\tfrac12g(y/2)-\tfrac12g(3y/2)
$$
as in [Transfer](TRANSFER.md). Fix $N=\lfloor\gamma R/10\rfloor$.
In this section $l\ge1$ is an integer at most $R^{1/40}$,
$2^{l-1}\le W\le2^{l+1}$ and $y\gg B2^{\gamma R}$.
Write $w=l+C_0$ for a sufficiently large absolute integer $C_0$.
A permitted test $P(z)$ is the indicator that two integers
$$
       \lfloor z\rfloor+b_i(z),\qquad i=1,2
$$
fail to merge with equal counts by date N. Each $b_i$ is an integer
function of $z\bmod (3\cdot2^w)$, including its fractional part,
of magnitude at most $2^w$. All inputs used below stay above B
until the deadline.

For every fixed A the following **pointwise** bound holds,
with the weights and tests allowed to depend on W:
$$
           \|A_W D(y)\|\le\sum_{\nu} c_\nu P_\nu(a_\nu y),
   \qquad c_\nu\ge0,\quad \sum_\nu c_\nu\ll_A(1+l)^{-A},
   \qquad a_\nu\in\{1/2,1,3/2\}.                               \tag{4}
$$
The $c_\nu$ and $a_\nu$ are independent of y. At bounded widths
one uses boundedly many tests. We include details since an
integrated error bound for a single coordinate would be weaker.

First, any difference of labels at two integer offsets of size
$O(W)$ about one of these three centers is at most twice the
corresponding failure test in norm. For the differences between
the anchors at $y,y/2,3y/2$ use $j=\lfloor y/2\rfloor$ and
the equalities $f(2j)=f(j)$ and $f(2j+1)=f(3j+2)$.
All anchor comparisons are then bounded by sums of fixed
offset tests at the three centers, since the remaining offsets
have bounded size. The union over possible bounded offsets
has bounded cost.

Expand $A_W D$ as in [Exact packets §4](../renewal/EXACTPACKETS.md).
Subtract the common anchor $g(y)$ in all three means. Replace
integrals by sums over integer points, split the first sum by
parity, and use the two branch identities. The even sum reproduces
the part at $y/2$. The odd sum, at $z=3y/2$ and width $V=3W/2$,
uses the residue 2 modulo three with a half-unit shift of its
endpoints. Removing that shift and subtracting the uniform third
gives, apart from a bounded factor, the norm of
$$
       \frac1V\sum_{k\in[z,z+V)\cap\mathbb Z}
        (\mathbf1_{k\equiv2\bmod3}-1/3)(f(k)-g(z)).            \tag{5}
$$
All rounding and endpoint terms have coefficients $O(1/W)$ at
boundedly many offsets within one unit of a relevant endpoint.
For each such endpoint the possible offsets relative to its
center form a set of bounded cardinality. Change of anchor in
(5) costs the same since the unweighted sum of the trit
coefficients is bounded. The anchor comparisons above cover
these terms in (4).

For (5) use the fixed-length word expansion in Exact packets
§§2–3 with $t=\lfloor(\log_2 V)/4\rfloor$. Replacing the launch
condition by the aligned endpoint condition changes only
$O(2^t)$ possible integer offsets from the two ends, each
counted at most once by uniqueness of the actual forward word.
Their total test weight is $O(2^t/V)$. After replacement we
have exactly [Exact packets (5)](../renewal/EXACTPACKETS.md).
For each odd count p and terminal residue b modulo $3^{p+1}$
with nonzero $\delta_p(b)$ choose one word as there. Its
multiplier is $G_p=3^p2^{-t}$ and offset $A_0$. The points
$$
    k'=(b+3^{p+1}j-A_0)/G_p,\qquad j\in\mathbb Z
$$
form one integer progression of step $3\cdot2^t$. Keep points
of this progression in
$[z-A_0/G_p,z+V-A_0/G_p)$.
At every kept point the chosen word is legal and
$f(k')=f(b+3^{p+1}j)$, since its first t steps stay above B.
The displacement from $\lfloor z\rfloor$ is $O(V)$.
Take the first progression point at or above the left endpoint,
then its next $\lceil V/(3\cdot2^t)\rceil$ successors, allowing
extra nonnegative tests. **Each displacement** from $\lfloor z\rfloor$
so obtained is a function of $z\bmod(3\cdot2^t)$.
Compare each launch with the anchor at z. Each coefficient is
bounded by $2|\delta_p(b)|\,2^t/V$, so their sum for this p,b
is $O(|\delta_p(b)|)$. The sum over p,b decreases faster than
any inverse power of $1+l$ by Exact packets (4). This proves
(4) with no factor exponential in t.

## 3. Summing the layers in squared mean

Use the exact expansion [Transfer (3)](TRANSFER.md) with
$L=\log_2 J$ and the stopping and layer definitions there.
Average over translations of x in each of $[0,J]$ and $[0,2J]$,
using the same stopping rule for both. The contribution of
layer $l\ge1$ is
$$
       \sum_q p_{lq}(A_{G_{lq}J}-A_{2G_{lq}J})D(G_{lq}x).
$$
For $l=0$ the formula uses g in place of D. At this terminal
layer the norm of each difference is bounded by a fixed sum
of permitted tests at $G_{0q}x$ with bounded offsets, by
comparison with the anchor. For $l>R^{1/40}$ the integrated
norm of the layer is $O_A(R^{-1/2}(1+l)^{-A})$ from Exact
packets (6), with bounded total weight per layer. The pointwise
norm is bounded, so even the sum of the $L^2$ norms of these
high layers is $O(R^{-1})$ by taking A large. At every retained
l discard the q tails as in Transfer (5).

Partition the retained q interval into consecutive blocks of
length $\lfloor\sqrt N\rfloor$, starting at the center and
working out on either side. On each block take its smallest
index $q_0$. For each of the three choices of a in (4) put
$y=aG_{lq_0}x$ and $\lambda_j=G_{l,q_0+j}/G_{lq_0}$. Then
$\lambda_j=3^j2^{-h_j}\in[1/2,2]$ with $h_0=0$ and $h_j$
nondecreasing by Transfer (4). The new interval is $[Y,2Y]$
with $Y\ge 2^{3N}$ for large R. The permitted tests at
$aG_{l,q_0+j}x=\lambda_j y$ satisfy exactly the hypotheses of
[Multiplicity (1)](../renewal/MULTIPLICITY.md), since
$w\le N^{1/20}$. Their sum, **one chosen test per index**,
has normalized $L^2$ norm $O((1+l)^C)$.

For each q in the block, normalize the coefficients in (4)
by a common upper bound $C_A(1+l)^{-A}$, allowing a zero test
for the missing weight. We can integrate the preceding
one-test-per-index estimate over the separate choices by
the triangle inequality in $L^2$. The result, after restoring
the weights and summing over the three centers and the two
widths, is a block norm at most
$$
             C_A(1+l)^{C-A}\max_{q\ {\rm in\ block}}p_{lq}.
$$
By Transfer (5) the sum of these maxima over blocks is
$O_\gamma(R^{-1/2})$, since their lengths are comparable to
$\sqrt R$ and the bound has a Gaussian tail. Use $A>C+2$ and
sum in l. This proves (1) by squaring the resulting norm bound.
The end correction and discrete multiplier from Middle prove (2).

## 4. Alternative second moment using only the pair bound

The [summable two-pair estimate](../bridge/TWO_PAIR.md) is another
route to the block norm in §3. It avoids the stopped mixed-clock
hypothesis in proving (1) and (2). For this purpose each permitted
test is bounded by a sum of three such tests with period $2^w$
by freezing each possible lift of a remainder modulo $2^w$
to one modulo $3\cdot 2^w$. Both offsets use the same lift.
It suffices by the triangle inequality to take one of the three
possibilities per index. Within a block let K count the surviving
pairs for a fixed selection, with $N$ and Y as in §3.
The diagonal contribution to $\mathbb E K^2$ is $O(w)$ by the
single-pair bound on $O(\sqrt N)$ indices. For two distinct
indices at distance m change variables once more to the first
of their input coordinates. The ratio stays in $[1/2,2]$ because
all multipliers are in a common factor-two interval.
Apply Two pair (1) there with its R equal to $2N$.
Its earlier deadline is sufficient and its required height
is available. For each m there are $O(\sqrt N)$ pairs, and
$$
   \sqrt N\sum_{m=1}^{\lfloor\sqrt N\rfloor}
        \left(m^{-1/2} N^{-3/4}+
              m^{-2}\sqrt{\log(2m)/N}\right)=O(1).
$$
Thus $\mathbb E K^2\ll w^5$, also sufficient for (1).
The two proofs of the second moment use different inputs.
The subsequent entropy statement still uses the separately
stated assumptions on label averages.

## 5. Entropy consequence

If (3) failed at the fixed small error threshold of Entropy,
there would be a sequence with
$\mathsf H(C_i)+r_j\log m+\mathsf H(C_k)=o(R)$.
In [Entropy §§3–4](ENTROPY.md) replace the middle-band estimate
by (2), and the squared filter estimate by (1) in the argument
for the weighted test. At each fixed choice of the interior
exponents, the partition costs are now
$O((1+\mathsf H)/R)=o(1)$. The same low- and high-frequency
truncations therefore give Entropy (3) and (5), and its final
sign-product argument gives the contradiction. The constant
$c_f$ follows by the subsequence criterion. This reasoning
gives no explicit effective value for it.

A direct code sending one full residue in $\mathbb Z/X\mathbb Z$
has entropy $\log X$. Thus a linear information lower bound
has the right scale for the row coding problem. It does not
supply an upper bound for slice rank. A proof that a true
invariant label, as opposed to a label with a finite stopping
defect, admits a sublinear description would have to use more
than the distribution of high mergers.
