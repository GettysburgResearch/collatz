# The trit cancellation survives an exact ballot restriction

**Proposed written lemma.** Write $T(2x)=x$, $T(2x+1)=3x+2$ and let $q_i(x)$ be the number of odd departures through i steps. For an interval I of $2^\ell$ consecutive positive integers, a mean-zero function $\psi$ modulo $3^k$ with $|\psi|\le1$, and $|g|\le1$, we have
$$
 \boxed{
 \left|
   \sum_{x\in I}\psi(x)\,g(q_\ell(x),T^\ell x)\,
       {\bf1}_{\min_{0\le i\le\ell}(2q_i(x)-i)\ge-d}
 \right|
        \ll_{A,C}2^\ell(1+\ell)^{-A}
       }                                                              \tag{1}
$$
uniformly for all integers d and $1\le k\le C\log(2+\ell)$, for every fixed $A,C>0$. The lower barrier is imposed at **all** steps, with no margin. This supplies the error estimate at the absorbing boundary in [BALLOT](BALLOT.md).

The inputs are the pairing argument and its white-point estimate in [PR 238, WHITE_EPOCHS](https://github.com/GettysburgResearch/collatz/blob/68a0d5c0/research/dual-trace-20261213/labels/WHITE_EPOCHS.md), following [Tao, §7](https://arxiv.org/pdf/1909.03562v7). The proof below modifies the stopped-prefix and physical transfer of [PR 238, INVERSE_EXCESS §§1–2](https://github.com/GettysburgResearch/collatz/blob/68a0d5c0/research/dual-trace-20261213/labels/INVERSE_EXCESS.md). The key observation is that both orders of a paired $(1,2)$ contribute nonnegative surplus at every step inside the pair. Thus this mark preserves all the swaps used by the Fourier estimate.

## 1. The mark and the Fourier bound

For independent geometric gaps $G_i$ with $\Pr(G_i=b)=2^{-b}$, $b\ge1$, put
$$
          S_i=\sum_{j=1}^iG_j,\qquad Z_i=\sum_{j=1}^i3^{j-1}2^{-S_j}.
$$
The gaps are in inverse order. For a list of m gaps define $B_d$ to be the indicator that in **forward** order the sums of the increments $2-G_j$ never fall below $-d$, including the empty sum. This is the stepwise barrier when the launch is odd, since within a gap the odd step is followed only by halvings.

For each fixed $A,C>0$, uniformly in d, $|v|\le1$, $3\nmid\xi$ and $1\le k\le C\log(2+m)$,
$$
 \left|\mathbb E\left[B_d v(S_m)
       e\!\left(\xi[Z_m]_{3^{m+k}}/3^{m+k}\right)\right]\right|
                       \ll_{A,C}(1+m)^{-A}.                         \tag{2}
$$
Here $e(u)=\exp(2\pi i u)$ and brackets denote dyadic rationals reduced by modular inversion.

Indeed put $n=m+k$ and pair adjacent gaps as in WHITE_EPOCHS §1. Condition on the pair totals, the splits of all pairs of total other than three, and any singleton. The only remaining choices are independent swaps $(1,2)\leftrightarrow(2,1)$. Both orders have the same total and are nondecreasing in surplus at the ends of their gaps. Thus they have identical effect on the minimum over this pair including its entry point. This works in either reading order, and the entire multiplier $B_d v(S_m)$ is fixed under these choices.

The absolute Fourier average is bounded by the expectation of $\exp(-aW')$ in WHITE_EPOCHS, with $W'$ counting its white pairs of total three among the first $\lfloor m/2\rfloor$ pairs at conductor $3^n$. Complete the independent totals to $\lfloor(n-1)/2\rfloor$ pairs. With W the count there, $W-W'\le k$, since the earlier factors depend only on the earlier totals and the conductor. The bound becomes at most $e^{ak}\mathbb E\exp(-aW)$. The estimate for this **positive majorant** in WHITE_EPOCHS gives arbitrary powers of n, so the polynomial factor $e^{ak}$ is absorbed. This proves (2).

## 2. Smoothing on the extra digits

Take $M=3^m,\ Q=M3^k$ and
$$
       p_s(a)=\Pr(S_m=s,\ [Z_m]_Q=a,\ B_d=1).
$$
Let $\bar p_s$ be its average on the lifts of residues modulo M. We claim
$$
                    \sum_s\|p_s-\bar p_s\|_1\ll_{A,C}(1+m)^{-A},      \tag{3}
$$
using the counting-measure norm. The inequality is for marked subprobabilities, with no normalization by the chance of passing the barrier.

Here are details of the stopped-prefix step. For large m, outside a probability $O_{A,C}(m^{-A-2})$ the geometric tail and exponential moments give
$$
  \max_{i\le m}G_i\le C_0\log_2 m,\qquad
  S_i\ge1.9i-C_0\log_2m\quad(1\le i\le m),\qquad S_m\le4m .
$$
Take $C_0$ sufficiently large. For the middle bound use the geometric series from $\mathbb E\exp(u(1.9-G_1))<1$ at a small positive u. These inequalities imply $Z_i\le m^D$ at all those dates, for fixed D, since $3/2^{1.9}<1$. They imply $S_{\lfloor.9m\rfloor}>\log_2 Q$ eventually.

Fix $L>C_0+D+2$. Stop at the first j with $S_j\ge\log_2 Q-L\log_2 m$. Keep prefixes with $j\le.9m$, $l=S_j\le\log_2 Q-(L-C_0)\log_2 m$ and $Z_j\le m^D$. These requirements use the prefix alone. The discarded mass and that with $s>4m$ contribute at most twice their probability to (3).

At fixed j,l,s the mark factors. In forward order the tail of $m-j$ gaps is read first and must obey the original barrier. The head of j gaps must obey it with allowance $d+2(m-j)-(s-l)$, since the tail has added that surplus $2(m-j)-(s-l)$. Thus the relevant measure is a convolution of a restricted prefix measure P and the law of $3^j2^{-l}Z_{m-j}$ with total $s-l$ and the original barrier on the independent tail. All restrictions are unnormalized.

Every prefix atom has mass $2^{-l}$. Indeed $2^l Z_j$ is an integer less than Q, and its residue determines the word. One recovers the terms $3^{i-1}2^{l-S_i}$ starting at the last by the smallest 2-adic valuation, the known odd coefficient, and subtraction. Hence $\sum P(a)^2\le 2^{-l}$.

Subtracting the average on the M-classes retains just characters of order $3^{m+b}$ with $1\le b\le k$. At any such character the tail factor has order $3^{m-j+b}$ in its argument, so (2) bounds its Fourier coefficient by $O_E(m^{-E})$ for every E, using $m-j\ge m/10$. By Parseval for the unnormalized Fourier transform and Cauchy–Schwarz the sum norm of this part of the convolution after subtraction is at most
$$
                    O_E(m^{-E})\sqrt{Q\sum P(a)^2}
                                \ll_E m^{-E+L/2}.
$$
Sum over $O(m^3)$ triples and take E sufficiently large to prove (3).

## 3. Physical sources

We can assume $d\ge0$. Put $m=\lfloor\ell/32\rfloor$ and take $\ell$ large. Write $x=2^a u$ with u odd and discard $a>m$ at cost $O(2^{\ell-m})$. The barrier immediately excludes $a>d$. For fixed remaining a, u lies in an interval J of length $D=2^{\ell-a}$. Use the first m odd gaps, discarding totals $s>4m$ at cost $O(D e^{-cm})$. Indeed, on complete binary periods the parity words are uniform by the parity dictionary, and the geometric gap tail applies here since D is divisible by $2^{4m+1}$. Adding $2^j$ to a source preserves its first j bits but flips the next bit, proving the dictionary by induction.

At $s\le4m$ the odd endpoint y after those gaps and the data a,s determine the subsequent path through $\ell$. Its remaining barrier test, as well as g, is therefore known. In the first m gaps the barrier is exactly $B_{d-a}$. The trit sign on u is $\psi(2^a u)$, still of mean zero. Write $K=3^k$. The possible positive odd sources at y are
$$
                 u=2^s(y-Z_m)/M,\qquad Z_m\equiv y\bmod M.
$$
The congruence makes all gap inversions legal since a denominator of three could never subsequently disappear. Integrality at a positive odd endpoint gives positive odd predecessors.

Replace $u\in J$ by $y\in M2^{-s}J$. This costs $O(2^{4m}+1)$ sources over all s jointly since $0<Z_m<M$ and any discrepancy lies within $2^{4m}$ of a source boundary. Newly admitted words also give physical sources with unique forward histories, so they are included in the same count. At a retained odd y the signed coefficient is now
$$
                    2^s\sum_{j\bmod K}\psi(2^{a+s}j)\,p_s(y-Mj),
$$
with $p_s$ for allowance $d-a$. We may subtract $\bar p_s$ since the signs average to zero. Summing absolute values over one period modulo Q costs at most $2^s K\|p_s-\bar p_s\|_1$. Each residue occurs at most $1+D/(K2^s)$ times in the transported interval. As $K2^{4m}\ll_C D$, (3) gives $O_{A,C}(D\ell^{-A})$ after summing over s. Sum over a to obtain (1).
## 4. More trits in bounded tests

One can increase the range of k in (1), (2) and (3) to
$$
                           k\le C m^{1-\delta}
$$
for any fixed $0<\delta<1$, with $\ell$ in place of m for (1) and constants also depending on $\delta$. Here is the modification avoiding the exponential loss in k from §1.

In the notation there, use the first
$J=\lfloor(\delta/2)\log_{20}m\rfloor$
epochs of WHITE_EPOCHS §§3–6 at conductor $3^{m+k}$. The initial number of pairs is $N=\lfloor(m+k-1)/2\rfloor$ and an epoch with r pairs remaining leaves $\lceil r/20\rceil$. At least $N/20^J\gg m^{1-\delta/2}$ pairs remain after all these epochs. Thus **all** their tests use the actual m gaps, since fewer than $k+1$ pairs were added. In each epoch the conditional expectation of the exponential majorant for its own tests is at most any fixed $\eta>0$ for all sufficiently large m, uniformly in the initial ordinate, by WHITE_EPOCHS (4) and §6. Iterating gives $\eta^J$. Taking $\eta=20^{-2(A+1)/\delta}$ proves (2) in the wider range.

The stopping argument in §2 still has $\log_2 Q=(\log_2 3+o(1))m$ and $m-j\ge m/10$, so the enlarged range in (2) handles the tail upon increasing C. Likewise $m=\lfloor\ell/32\rfloor$ in §3 and $3^k=2^{o(\ell)}$, so (1) follows. This is an absolute error estimate for bounded tests. Resolving single classes with a **relative** power saving by this argument still requires $k=O(\log \ell)$.
