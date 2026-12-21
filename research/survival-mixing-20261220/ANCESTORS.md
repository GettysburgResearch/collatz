# Relative mixing after the unlimited ancestor test

[Late](LATE.md) strengthens the order of summation for adaptive predictions. For a lower bound without assuming Tail, see [Residues §4](RESIDUES.md). The unnormalized exceptional-set arguments below are used first.

**PROPOSED written result.** The small-cell estimate of [Relative](RELATIVE.md) survives testing *all* smaller positive integers at *all* incoming times, with a change in the order of the maximum and the sum. The proof localizes the incoming comparison and uses the same binary output cell at two different arrival clocks. In particular it closes the gap between the two costs in [Sandwich](SANDWICH.md).

## 1. Result and inputs

Use the definitions of [Relative §1](RELATIVE.md) with shortcut map $T$, and those of [Sandwich §1](SANDWICH.md) for $G(t;n)$ and $A(t;n)$. Here $A_n=A(n;n)$ consists of strict growth survivors $0<X<2^n$ for which $X$ is the **least positive ancestor** of $Y=T^n X$, allowing unlimited time. Let $Z$ keep all the first $n$ parities except for orientations of mixed pairs in the middle interval, retaining all pair sums. Put
$$
    C=(\lfloor 2^bX/2^n\rfloor,Y\bmod 2^s),\quad m_0=2^{b+s},
    \qquad Z_K=(Z,X\bmod3^K).
$$
For every fixed $A>0$ there is a $\delta_A>0$ such that for $b+s+K\le\delta_A n$, under uniform counting on $A_n$,
$$
  \boxed{\quad
    \max_c\sum_z\left|m_0\Pr(C=c,Z_K=z)-\Pr(Z_K=z)\right|
                                  \ll_A n^{-A}.\quad}              \tag{1}
$$
In particular **every specified continuation word** has its fair mass up to a vanishing relative error, even jointly with any specified leading bits in range. Given such a cell, the law of the record with trits changes by $O_A(n^{-A})$ in total variation. The trits here keep their actual law. Averaging the displayed error over cells also yields a coupling to independent fair bits independent of this record with failure $O_A(n^{-A})$. The statement does not give the relative guarantee for a cell chosen from the observed record.

We prove the unnormalized estimate with error $O_A(M_n n^{-A})$ where $M_n=2^{Hn}(1+n)^{-3/2}$ and $H=h_2(p)$ for $p=1/\lambda$, $\lambda=\log_2 3$. To normalize we use the proposed $|A_n|\gg M_n$ in [PR 248, Tail §4](https://github.com/GettysburgResearch/collatz/blob/b4dd6c17acdc9a46035e439fe1d63166870002ed/research/complexity-20261220/growth/TAIL.md). A weaker polynomial lower bound would suffice for (1), on increasing $A$ first. We give the late-clock bounds needed here directly. The arithmetic input is the Subspace Theorem as in Relative. The thresholds are ineffective.

Apply (1) at horizon $t=n+k$ with $k$ leading zero bits. For $E=A,G$ (using Relative for $G$),
$$
       |E(t;n)|=2^{-k}|E_t|\big(1+O_A(t^{-A})\big),
               \qquad 0\le k\le\delta_A t .                      \tag{2}
$$
Thus, using the bit-horizon counts, in this range
$$
 \frac{|E(n+k;n)|}{|E_n|}\asymp
       (1+k/(1+n))^{-3/2}\,2^{-(1-H)k}.
$$
The extra cost per step tends to $1-H=0.05004447\ldots$ bits whenever $k\to\infty$ in the range, including small fixed positive $k/n$. For a proposed oscillatory prefactor beyond this argument see [PR 248, Profile](https://github.com/GettysburgResearch/collatz/blob/b480e550aae8f0301d3641f968486f62ffb1a593/research/complexity-20261220/survive/PROFILE.md). A weak test $T^i X\ge X$ excluding 1 has the same conclusions, by the exponentially small discrepancy in [the initial note §2](Collatz-Mixing-After-Survival.md).

## 2. Rules for exceptional sets

Fix a cell $c$ throughout. We can afford $O_D(M_n n^{-D})$ exceptions in total and $O_D(M_n n^{-D}/m_0)$ in the cell, with $D$ as large a fixed constant as needed. We call such errors negligible. All arguments estimating cell costs include the unrestricted case by taking $b=s=0$. Lower bounds on exponent choices in the proof are finite and the allowed fraction is chosen last.

Use independent Bernoulli-$p$ first parities and write $Q_i$ for the number of ones up to length $i$, $S_i=\lambda Q_i-i$, $q(w)=Q_{|w|}$ and $S(w)=S_{|w|}$. For positive words (all nonempty prefix scores positive) conversion to counting costs at most $2^{Hn}$, with weight depending only on $Q_n$. Write $D(w),R(w)$ for the numerator and intercept of [the initial note](Collatz-Mixing-After-Survival.md), so $Y=2^{S(w)}(X+R(w))$ and $0\le R(w)\le n/3$ on these words.

We use [Relative (6)](RELATIVE.md) with a pair of adjacent bands in **any fixed interior interval** of positive fractional length. The proof there uses just a positive fractional lower bound on the band lengths and on the distance to the left boundary, giving enough ones before the bands except at exponentially small cost. Thus a tilted event $F$ readable outside that interval has
$$
    m_0\Pr_p(F,C=c)\le \Pr_p(F)+O_L(n^{-L})                     \tag{3}
$$
for any fixed $L$ upon shrinking the allowed fraction. We may retain all pair sums inside. We can use different bands for different errors. Errors $O(e^{-c_1 n})$ in tilted probability for fixed $c_1>0$ need no localization, since $m_0$ is at most $2^{\delta_A n}$.

As in Relative §5 we may work on positive words, discard $x<2^{0.8n}$ and $S_n>H_0\log n$ for a sufficiently large $H_0$, and use a selected clean window as in [Log §2](LOG.md). The discarded words are negligible in the above sense. At each fixed endpoint $Y$ the number of possible positive words is $O(n^2)$ by the intercept bound and $n+1$ choices of count.

## 3. Late competitors in the same cell

First we need a coarse bound with a **fixed proportional** extension. Choose $a=\lfloor\eta n\rfloor$ for a sufficiently small fixed $\eta>0$. The number of $0<u<2^n$ staying at least $u/2$ through $n+a$ is
$$
         \ll 2^{Hn-(1-H)a}+O(n).                                \tag{4}
$$
Indeed for $u\ge n+a$ the total logarithmic correction is bounded by an absolute constant, so $S_{n+a}\ge-O(1)$. Use the tilted law at length $n+a$ and its upper bound on the leading cell of $a$ zeros by Relative. This costs only one fixed accuracy exponent. Choose $\eta$ before the eventual fraction in (1).

Discard $x$ not falling below $x/2$ by $n+a$. If a smaller $m$ arrives at $Y$ but none arrives by $n+a$, take the last state $u<x$ on a smaller competitor's path. Then $x/2\le u<x$ since $T(u)\le 2u$, and its remaining length $j$ exceeds $n+a$. After leaving $u$ the path stays at least $x$ through $j$. Its first drop below $u$ occurs by $j+a$ by following the path from $Y$. Thus $u$ is counted by (4) and determines $j$ up to $a$ choices. This last entrance argument from Tail gives an exponentially small relative error even with the endpoint multiplicity and the factor $m_0$.

Among arrivals by $n+a$ take the smallest $m<x$ and an arrival word $v$ of length $l$. Then the path stays at least $m$, by minimality. The case $m<2^{0.8n}$ costs $O(n^3 2^{0.8n})$. Otherwise $v$ is positive and $S(v)\ge S(w)$ by separation of unequal multipliers and the intercept bound as in [the initial note §§2,4](Collatz-Mixing-After-Survival.md). This is uniform for lengths at most $2n$.

Suppose $l=n+j>n$. Fix $l,q(w),q(v)$ and write $\Delta=S(v)-S(w)\ge0$. If $x$ lies in the specified interval of length $2^{n-b}$, then
$$
            m=2^{-\Delta}(x+R(w))-R(v)
$$
lies in a **specified** interval of length at most $2^{n-b-\Delta}+2n$. Most importantly, $T^l m$ has the **same prescribed residue** modulo $2^s$ as $Y$. For $r=\min(\lfloor\Delta\rfloor,\lceil R_0\log n\rceil)$ cover the interval for $m$ by at most three cells of width $2^{n-b-r}$ at length $l$. By Relative at length $l$ the number of such positive $v$ is
$$
          \ll 2^{Hl} 2^{-(b+r+j+s)}
            = 2^{Hn} m_0^{-1} 2^{-(1-H)j-r}.                    \tag{5}
$$
Choose $\eta$ small enough for this application too, using only constant relative precision. Summing over clocks and counts and allowing the endpoint multiplicity costs at most a polynomial. Consequently we may restrict to $j\le B_0\log n$ and $\Delta\le R_0\log n$ by choosing large constants. This is why using the actual endpoint, even for the incoming path, matters for a rare continuation word. The estimate fixes $c$ before summing, which explains the order in (1).

## 4. A local comparison estimate

Here and below all comparison probabilities are taken **before** imposing growth, a cell, or a selected window. Expose a prefix of length $d$, followed by an iid Bernoulli-$p$ tape. For $U=T^d x$ compare the second binary integer $V=3^{-g}(U-c')$, where $g$ is integral with $|g|\le 2n$ and $c'$ is binary integral, both chosen from the exposed prefix. Binary integers here are in $\mathbb Z_2$. We write $c'$ to distinguish the translation from the cell $c$.

As in [Flip §2](FLIP.md), on local date $i$ the second state is $3^{-K_i}U_i+B_i$, with $K_0=g$. Mismatches are predictable and at them $K_i$ jumps up with probability $p$ and down otherwise. Let $N_i$ count the jumps so far. For fixed $\xi,\gamma>0$ given there,
$$
                     \exp(-\xi K_i+\gamma N_i)
$$
is a martingale. In particular reaching zero after at least $h$ jumps costs at most $\exp(-\xi g-\gamma h)$ by stopping at the first such date. Fusion means $K_i=0,B_i=0$, and persists.

Fix a buffer of length $\lfloor\beta n\rfloor$ after $d$, with $\beta>0$ fixed and $d+\beta n\le n$. The following two estimates will be used with **polynomial lists** for each $d$, even though the number of possible initial prefixes is exponential.

* For $g\ge L\log n$, returning to zero through date $n$ is covered by an event readable through the buffer of probability at most $e^{-\xi g}+O_R(n^{-R})$, and an event of probability $O(e^{-c_\beta n})$. This holds for every fixed $R$.
* Suppose $|g|\le L\log n$ and $c'$ has magnitude and denominator at most $n^L$ with denominator a power of three. Ending at gap zero without fusion by the end of the buffer is covered by an event readable through the buffer of probability $O_R(n^{-R})$, and one of probability $O(e^{-c_\beta n})$. Constants may also depend on $L,R$.

For the first assertion allow any zero visit within the buffer, paid for by $e^{-\xi g}$. For the second allow a zero visit within it after $C_R\log n$ or more jumps, paid for by the martingale with $C_R$ large enough in terms of $R,L$. On the rest of the second case we need to bound the time spent at zero before fusion. With a stretched exponentially small exception the local input prefix scores in the buffer have absolute value at most $n^{2/3}$. At any zero visit there have been at most $C_R\log n$ mismatches, so both tapes' prefix scores up to it are bounded by $n^{2/3}+O_R(\log n)$ in magnitude. By the affine formula on the two prefixes the input coefficient cancels and $B_i$ has magnitude at most $2^{O(n^{2/3})}$. Indeed each intercept is a sum of at most $n$ terms bounded by an exponential in the score range. In the exact formula the denominator divides a power of two times $3^{O_L(\log n)}$, using the initial translation and slope. Binary integrality cancels the power of two. Hence a nonzero $B_i$ at gap zero has 2-adic valuation $O(n^{2/3})$. An agreement run there lasts at most that long since agreements multiply the difference by an odd number divided by two. There are $O_R(\log n)$ visits (maximal runs) before the allowed jump budget is exceeded. Thus on nonfusion the total time at gap zero is $o(n)$.

In either case, on the remaining paths at least $c_\beta' n$ jumps occur by the end of the buffer, except for a stretched exponentially small event readable through it. This is the finite-valuation argument of [Flip (8)–(9)](FLIP.md) and [Sandwich §5](SANDWICH.md): for a sufficiently high fixed $m_*$ fewer than $\beta n/4$ dates have finite $v_2(3^{-K_i}-1)\ge m_*$. On the remaining finite-valuation dates a predictable guess makes at most $1+m_*$ errors per visit, and the probability of error at each such date is at least $1-p$. Azuma gives the asserted linear number of jumps. The proofs work on the buffer alone, with exponent magnitude at most $3n$ instead of $2n$, changing only the top valuation cutoff by a constant. The probability of reaching zero later after this many jumps is exponentially small by the martingale. This proves both estimates. All prefix-readable exceptional tests above can use a fixed buffer, irrespective of which window will eventually be selected.

## 5. Earlier clocks with a high score

Take $l\le n$ and write $w=zu$ with $d=|z|=n-l$. Let $b'=q(u)$ and
$$
       g=q(v)-b'=(S(z)+S(v)-S(w))/\lambda\ge0.
$$
We claim that $g>L_0\log n$ is negligible for sufficiently large $L_0$. This includes the case of a large score at the cut.

To control list sizes, first reduce to *eligible* positive words with count at most $q(w)$. Eligibility at $Y$ means $2^lY\equiv D(v)\pmod{3^{q(v)}}$. Every suffix is eligible. If $q(v)>q(w)$, remove a prefix through $e=q(v)-q(w)$ ones. The resulting score is at least $S(w)+d+e$. Delete any negative-score prefixes until the word is positive, which can only increase that score. Emptying the word is impossible. At its new cut the new gap is at least $(d+e)/\lambda\ge g/\lambda$ since the new cut score is nonnegative. If the original count already fits there is no change. Thus it suffices to exclude gaps exceeding $(L_0/\lambda)\log n$ in this reduced class.

For such a word the following necessary conditions from [Sandwich (7)](SANDWICH.md) use only eligibility, positivity and $S(v)\ge S(w)$:
$$
   0<g\le q(z),\qquad
   c'=(D(v)-D(u))/3^{b'}\in\mathbb Z,\qquad
   2^d c'\equiv D(z)\pmod{3^g},\qquad |c'|\le 3n\,3^g.           \tag{6}
$$
Indeed $R(u)\le 2^{S(z)}R(w)\le3^g R(w)$. Thus after the cut there are only $O(n)$ translations per $g$, and the comparison of §4 ends at zero by the parity bijection and the count of $v$. We do not assume an ordinary positive launch for the reduced word.

For $d\le 2n/3$ use the first assertion of §4 with $\beta=1/24$. The readable errors use only dates through $3n/4$, and (3) with later bands pays for them relative to our cell. For $d>2n/3$ and $g\ge n/100$, use the unconditional exponential bound $e^{-\xi g}$. In the remaining case, except at exponentially small cost, there are more than $n/100$ ones between $\lfloor n/2\rfloor$ and the cut. Now $D(z)\bmod3^g$ uses only the **last** $g$ ones of $z$ with their positions. Thus both the list in (6) and the entire return test are readable from the final half of the tape, imposing the count condition as part of the test. Its probability is bounded by the same martingale after exposing the prefix, and (3) with earlier bands applies. Take a union over all cuts, gaps and translations and choose $L_0,R$ sufficiently large. This proves the claim.

It follows from this and §3 that the remaining minimal comparisons have $l\le n+B_0\log n$, $S(v)\le J_0\log n$, and, when $l\le n$, $S(z)\le J_0\log n$, for a sufficiently large fixed $J_0$.

## 6. Making the test visible and concluding

Choose sufficiently many clean-window candidates as in Relative §5, with threshold $F\log n$ for $F>J_0+3$. For a selected window let $Z'$ expose all orientations except those in two adjacent bands in its central third. No retained cut can lie inside this window because every intermediate score there also exceeds $J_0\log n$.

If the cut is at or beyond the right end, then $l<n$ and the right margin of the window supplies $\gg n$ ones except at exponentially small tilted cost. Thus the suffix after the hidden bands has at least $q(v)=q(u)+O(\log n)$ ones. It determines $Y\bmod3^{q(v)}$ by the affine formula. Test every positive word in the allowed range for eligibility and $S(v)>S(w)$. The latter is strict since the lengths differ. For the retained large launches eligibility gives an integral inverse, positive and smaller than $x$ by separation as in §3. Its parity word is correct by the parity bijection. This test need not be efficient.

For earlier cuts and for $l>n$, align $w=zu$, $v=z'u'$ with $|u|=|u'|$ and at least one of $z,z'$ empty. Put $d=|z|,d'=|z'|$. Here $d'=O(\log n)$ and $z$ is known from $Z'$. An actual meeting gives
$$
   U=T^d x=3^g T^{d'}m+c',\qquad
   g=q(u')-q(u),\qquad c'=3^gR(u')-R(u).
$$
Both $|g|=O(\log n)$ and $|c'|\le n^{O(1)}$ by the score bounds on $w,v,z,z'$ and positivity. Its denominator divides $3^{\max(0,-g)}$ by the integer state identity. Enumerate the resulting polynomial list of $z',g,c'$ for each $d$ after exposing $z$. Apply the second assertion of §4 to the actual candidates. Choose $\beta>0$ smaller than the left margin as a fraction of $n$, with $\beta<1/24$. Any missed fusion by that buffer is negligible, since the readable errors are visible before $3n/4$ and we can use (3) with later bands. The list size is fixed before choosing $R$ here.

Check fusion inside the buffer and test the proposed predecessor
$$
           m=2^{d'}3^{-q(z')-g}(U-c')-R(z').
$$
For integrality one needs only $O(\log n)$ low trits of $U$ since the denominators are powers of three. These are known from $z$ and the same precision of $x$. The binary test for the $z'$ prefix and for fusion uses the exposed tape after $z$ by the parity bijection. The affine slope from $x$ to $m$ is $2^{d'-d}3^{q(z)-q(z')-g}$ and is between inverse polynomial and polynomial bounds. The additive term is polynomially bounded since $S(z),S(z')=O(\log n)$. Comparing the slope to one, and using the intercept in a tie, decides $0<m<x$ on the retained large launches by separation. A detection gives an actual smaller meeting by length $l$, and every required meeting except the negligible errors has been tested.

We have therefore approximated the least-ancestor event on each selected window by a function of $(Z',X\bmod 3^{K'})$, $K'=\max(K,\lceil C_0\log n\rceil)$, with negligible symmetric difference **both globally and within the cell**. As in Relative §5 positivity is a function of $Z'$ on the selected window and so is the conversion weight. Apply Relative (6) with all $K'$ trits, then restrict to this function. More explicitly, for each record the errors at particular trits, multiplied by $m_0$, sum over the $3^{K'}$ possible values to at most the maximal relative error there. The marginal with the same trits has the same bound on summing over cells. Multiplying by the conversion weight, taking the precision sufficiently high and summing over the fixed windows proves the unnormalized estimate. Forget extra information by the triangle inequality. This gives (1) after normalization.

The choices are finite. First fix the desired error and high terminal cutoff, then the incoming clock, score and high-gap cutoffs, then the subdivision, visibility buffer and the remaining list and probability exponents. Finally choose the allowed linear fraction small enough for all applications of Relative and the exponentially small exceptions. The method gives no useful numerical lower bound for that fraction.
