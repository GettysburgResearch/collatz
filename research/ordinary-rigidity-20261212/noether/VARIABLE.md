# Sparse phase entropy for variable ternary clocks

This proposed extension of [TRANSFER](../pressure/TRANSFER.md)
uses [VISIT](VISIT.md) and [CARRIES](../iris/CARRIES.md).
Logarithms are natural except where explicitly indicated.

Use independent environmental variables
\(D_i\in\{1,\ldots,t\}\), iid with
\(\mathbb E a(D_i)>0\) for
\[
       a(d)=t\log2-d\log3,\qquad P=2^t.
\]
As in VISIT, paths traverse the sites \(n,\ldots,1\) in that order.
Choose **any** fixed counts \(0\le r_i\le D_i\), set \(Q_i=3^{r_i}\),
and take any probability on paths of centered representatives in
\([-1/2,1/2)\) satisfying \(x_{\rm out}=(P x_{\rm in}+e_i)/Q_i\)
with integer \(e_i\), starting from a known state. Write \(x_i\)
for the input at i, \({\cal F}_i\) for the past before this step,
and \(b=\sum_i\Pr(e_i\ne0)\). Let \(H_i\) be the entropy of
the conditional law of the next carry at this history.

## 1. A deterministic radius of bad growth

Fix \(0<d<\mathbb E a(D_i)\). A length \(1\le L\le i\) is bad
at i if in the next L sites, starting there, there is some
consecutive interval I of length at least \(L^{1/3}\) with
\(\sum_I a(D_j)<d|I|\). Put \(T_i\) equal to the largest bad
length, or 1 if there is none. Define
\[
 l_i=\max(1,\min(i,\lfloor\log_P(1/(4|x_i|))\rfloor)),\qquad
                     m_i=\max(T_i,l_i),
\]
taking \(l_i=i\) at zero. Both quantities are known at the
history since the counts and D are fixed.

**Claim.** Almost surely in the environment, uniformly in the
count choices, lengths, starting states and path laws,
\[
       \sum_i\mathbb E[{\bf1}_{m_i\ge X} H_i]
                           \le o_{X\to\infty}(1)(1+b).             \tag{1}
\]
In particular this applies near the zero input, apart from any
fixed number of terminal sites.

A useful deterministic estimate is
\[
                   \sum_{i:m_i\ge X}m_i^{-2}
                            \ll (1+\#\{i:e_i\ne0\})/X.            \tag{2}
\]
Indeed if the next j carries, including the present one, are zero
and \(j>T_i\), then \(|x_i|\le e^{-dj}/2\) by expansion. Thus
\(1+m_i\) bounds, up to a constant, one plus the remaining length
of the current run of zero carries. On each such run sum the
reciprocals of the squares of the maximum of X and a constant
multiple of that remaining length. Nonzero dates themselves
satisfy the same bound trivially.

## 2. Good growth and carries

At any collection of nonzero-carry sites with \(l_i>T_i\), one has
for sufficiently large X
\[
 \sum_{i:e_i\ne0,\ l_i>T_i,\ l_i\ge X}\log l_i
                   \ll \frac{\#\{j:e_j\ne0\}}{\log\log X}.         \tag{3}
\]
Here are the changes needed to apply CARRIES. From one such site
use forward local numbering \(0,\ldots,L-1\), with \(L=l_i\),
and let \(q_j\) denote the sum of the local ternary counts up to
but excluding j. In the scale proof there, replace \(D_j\) by
\(tj\), \(bj\) by \(q_j\), and \(A(j)\) by
\(tj-(\log_2 3)q_j\). Over any interval of length at least
\(L^{1/3}\) the latter increases by at least \(d/\log 2\) times
the length. Smallness at the start is \(|x_0|P^L\le1/4\).

In detail, for every selected interval \([l,r)\) at tested
scale M its integer is now
\[
  Y=\sum_{j=l}^{r-1}e_j3^{q_j} P^{M-j-1}
    =3^{q_l}P^{M-r}
        (3^{q_r-q_l}x_r-P^{r-l}x_l).
\]
The first nonzero carry at local time zero satisfies
\(0<|e_0|<3^{q_1}\) by the starting bound, so \(q_1>0\)
and the first interval and total cannot vanish. The bracket is
an integer of absolute value strictly below \(P^{r-l}\) for
the tested interval sizes. This gives (4) of CARRIES with the
replacements just stated. The full sum is at most \(3^{q_M}\)
in absolute value and the first interval furnishes the same
lower height bound \(dM/(2\log 2)\) in binary units when the
cover width is sufficiently small. The exponents there require
only monotonicity of the \(q_l\)'s and increase of A between
the selected endpoints. Thus the same finite discretization and
quantitative Subspace Theorem give the same bound
\(\exp(O(K))\) on bad scales, using the separated 2-adic
valuations in CARRIES §2. No positive lower bound on each
individual ternary count is needed.

The overlap proof in CARRIES §3 applies with the nonzero carries
themselves as the costs. In its spacing step, for sites at distance
r, the integer \(3^{q_r}x_r-P^r x_0\) is nonzero modulo
\(3^{q_1}\); the two smallness bounds then force
\(r\gg\min(l_i,l_{i-r})\), since \(q_r\le tr\).
The same crowded and uncrowded scale counts yield (3).

On the predictable event \(l_i>T_i,\ l_i\ge X\), compare the
branch law to one of mass \(1-l_i^{-2}\) at zero and remaining
mass uniform on the other letters in a fixed containing alphabet.
The entropy is at most the expected log cost. Equations (2)–(3)
therefore prove (1) for these dates.

## 3. Exceptional growth

For the other dates \(T_i\ge l_i\), group \(m_i=T_i\) into
ranges \(2^K\le m_i<2^{2K}\) for dyadic K. Membership in
this deterministic T-range implies a bad-growth event depending
on at most \(2^{2K}+1\) environmental sites. Its probability
is \(O(\exp(-c_1 2^{K/3}))\) by the iid large-deviation bound
and a union over at most \(2^{O(K)}\) intervals. In applying
VISIT use as candidate event existence of such a bad interval
even beyond the terminal boundary, using the extended iid
environment. The seed parameter can be \(M=\lfloor2^{K/3}\rfloor\)
with an absolute polynomial radius (or just restrict (2) of
VISIT to this sequence).

Here is an explicit way to account for very small probabilities.
Let \(0<s<1/4\) and let \(\sigma_i\) be the realized surprise
given the past. At a history with \(m_i\ge2\),
\[
 H_i\le s\Pr(e_i\ne0\mid{\cal F}_i)
     +C\mathbb E[{\bf1}_{s\le\sigma_i\le4\log m_i}
                           \sigma_i\mid{\cal F}_i]+C_t m_i^{-2}.    \tag{4}
\]
Indeed at most one symbol has surprise below s. If nonzero it
costs at most the first term. If zero, its entropy contribution
is at most the remaining probability, which is bounded by the
remaining entropy since the other probabilities are below \(1/4\).
The upper tail of the surprise costs \(O_t(m_i^{-2})\) directly
on the bounded alphabet. The middle term for this K-range,
summed and averaged, costs \(O_s(b/K)\) by VISIT since
\(8K\log2\le M^{1/8}\) eventually. Summing over dyadic K
above the cutoff for X, and using (2), leaves only \(sb\)
in the limit. Then let s decrease to zero. This proves (1).

## 4. Other environmental tests

The same argument gives the following form for later use. For
**any** predetermined local candidate sets \(\mathcal B(M)\)
as in VISIT §1,
\[
 \lim_{M\to\infty}\ 
 \sup_{n,\ {\rm counts,\ laws}}
    \frac{1}{1+b}\sum_{i\in\mathcal B(M)\cap[1,n]}\mathbb E H_i=0    \tag{5}
\]
almost surely. In (4) first discard \(m_i\ge X\) using (1).
On the remainder a constant upper surprise cutoff need not
control the aggregate if many sites have small surprise tails,
so we give the detail. A site with \(m_i<X\) has a nonzero
carry within \(O(X)\) steps or lies within \(O(X)\) steps of
the terminal boundary, by the argument for (2). These sites
have weighted expected number \(O(X)(1+b)\). The surprise
tail above \(M^{1/8}\) costs \(o_M(1)\) per such history.
For surprises below s and zero as the most likely symbol
use the same comparison to the remaining entropy as in (4).
The other small surprises cost at most \(s b\). Apply VISIT
to the rest, and let M, X and then \(1/s\) tend to infinity.
