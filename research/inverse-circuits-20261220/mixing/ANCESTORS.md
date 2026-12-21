# A linear leading block with unrestricted incoming time

**PROPOSED.** We transfer the [growth calculation](GROWTH.md) to the least-ancestor test of [PR 252, Log §3][log]. The new issue is **relative** error inside a prescribed leading cell of exponentially small mass. We use short intervals of competing launches and an initial stretch of the aligned comparison on which failure of a drift estimate can still be charged using a separate band. This avoids multiplying an inverse-polynomial exceptional fraction by an exponential conditioning cost.

## 1. Exact error claim

Use $G_n,A_n,M_n,p,\rho,\lambda,H,L_b,W_s,R_K$ of [Growth](GROWTH.md). Let Z retain all departure letters except inside $[\lfloor n/3\rfloor,\lfloor n/2\rfloor)$, where it retains consecutive pair sums and the unpaired letter if any. Write $\#_E(F)$ for the **counting measure** of the displayed records F on the set E, and allow a further restriction after a semicolon. Let $U_s$ be uniform probability on s bits. For each fixed $D>0$ there is a $\delta>0$ such that for $b+s+\lambda K\le\delta n$ and **every** $0\le a<2^b$,
$$
 \left\| 2^b\#_{A_n}(Z,R_K,W_s\,;\ L_b=a)
              -\#_{A_n}(Z,R_K)\otimes U_s\right\|_1
                             \ll_D n^{-D} M_n .                     \tag{1}
$$
The norm sums absolute masses. In particular the count in each leading cell is $2^{-b}(|A_n|+O_D(n^{-D} M_n))$. This proves Growth (1) for A. The same holds with weak growth excluding 1 by the small-start argument of Growth §2. One may replace $W_s$ by the actual next s parities since the parity transform is a permutation at this precision.

The error is uniform **outside** the norm in the specified leading cell. We sum over the records and future words. In particular there is no claim of relative accuracy on an additional prescribed exponentially rare future word under the least-ancestor test. To divide by $|A_n|$ use [PR 248, Tail §4][tail] with its inputs. The unnormalized (1) only needs the elementary arguments here and the Subspace Theorem used in Growth and Fourier.

## 2. Reductions and large arrival clocks

Throughout, take b in a sufficiently small linear range including zero, and put $I_a=[a2^{n-b},(a+1)2^{n-b})$. We call a discarded set negligible if its cardinality in **each** such interval is $O_D(2^{-b}M_n n^{-D})$. Constants used in cutoffs may be increased to absorb fixed polynomial factors. The final allowed $\delta$ is chosen after these constants. Logs are base two unless noted.

We want a test on positive words approximating the existence of a smaller ancestor of $Y=T^n x$. We can discard $x<2^{.8n}$, use positive words, and require $S(w)\le H_0\log n$ with a sufficiently large $H_0$. For the high-score exception use the weight $\rho^{S(w)/\lambda}$ and [Growth (5)](GROWTH.md) on the count event under the tilted law. Each endpoint Y has at most $O(n^2)$ possible retained x by $x=2^{-S(w)}Y-R(w)$, since $0\le R(w)\le n/3$ and there are at most $n+1$ counts.

Two useful consequences of Growth (6) are as follows. Choose a sufficiently small fixed $\omega>0$. Let $0\le d\le\omega n$.

* Among the x in $I_a$, at most $O(2^{-b}M_n 2^{-(1-H)d})$ stay at or above half their start through $n+d$. Apply Growth (6) at $l=n+d$ with $b+d$ leading bits.
* For a fixed pair of lengths $n,l\le (1+\omega)n$ and words w and v arriving at Y from x and m respectively, if both words are positive, then
$$
        m=2^{S(w)-S(v)}(x+R(w))-R(v).                              \tag{2}
$$
Thus at fixed two counts and lengths, m belongs to an interval of width at most $2^{S(w)-S(v)}(2^{n-b}+n)+l$ for $x\in I_a$. If $m<x$ with both launches at least $2^{.8n}$, necessarily $S(v)\ge S(w)$ by the separation in Growth §2. In that case the interval can be taken of width $2^{n-b+O(1)}$. This restriction on **location**, not just size, matters for $a\ne0$.

Put $B=\lceil B_0\log n\rceil$. Discard x that stay at or above $x/2$ through $n+B$. This is negligible for large $B_0$ by the first bullet. Suppose a smaller arrival exists but none by $n+B$. On that incoming path take the last $m<x$ before Y and let j be its remaining duration. Then $j>n+B$, $m\ge x/2$ and all its positive dates through j are above m. Its first drop below m occurs strictly after j and by $j+B$, following the common trajectory from Y. In particular each such m permits at most B dates j and Y's even if j is huge. If $j>n+\lfloor\omega n\rfloor$, bound these m globally by the first bullet at $b=0$, costing exponentially little even in a specified cell when $\delta<(1-H)\omega/2$. For $n+B<j\le n+\lfloor\omega n\rfloor$ use (2) and Growth (6) at $l=j$ to bound possible m at each pair of counts by
$$
                 O(2^{-b} M_n 2^{-(1-H)(j-n)}).
$$
Here $m\ge 2^{.8n-1}$ is enough for the same separation argument, $m<2^n\le2^j$, and one covers the interval by a bounded number of cells with $j-n+b$ leading digits. Sum over lengths and count choices, allowing the $O(n^2)$ multiplicity of Y. This proves negligibility on choosing $B_0$ large. It is the last-entrance argument of [PR 252, first note §4.1][fn] applied locally.

For the remaining question take the smallest $m<x$ arriving by $n+B$ and an arrival length l. It stays at or above m up to l by minimality. Values $m<2^{.8n}$ are negligible by endpoint multiplicity and the polynomial number of lengths. Thus its word v is positive, and $S(v)\ge S(w)$.

## 3. Large differences of clocks

First eliminate the following cases with a sufficiently large fixed C, always allowing polynomially many choices of lengths, counts and lifts per endpoint.

* If $l>n$ and $S(v)-S(w)> C\log n$, then (2) localizes m to width at most $O(n^{-C}2^{n-b}+n)$ inside $[0,2^l)$. Use Growth (6) at $l$ with $b+l-n+\lfloor C\log n\rfloor$ leading bits. This costs $O(2^{-b}M_n n^{-C})$ per choice.
* If $l\le n$ and $e=q(v)-q(w)>0$, put $d=n-l$. Then $m\le 2^{-d}3^{-e}(2^n+n)<2^l$ for large n, since $l\ge q(v)>pn$. The width in (2) is at most $3^{-e}2^{l-b}+O(n)$. For $d>C\log n$ apply Growth (6) at l with b leading bits, gaining $O(2^{-Hd})$ relative to $2^{-b}M_n$. For $e>C\log n$ one may also impose $\lfloor C\log n\rfloor$ extra leading bits in the covering, gaining $O(n^{-C})$. Thus only $d,e\le C\log n$ need remain in this case.

Suppose now $l\le n$, $q(v)\le q(w)$ and $d=n-l\le3n/4$. Split $w=zu$ with $|z|=d$ and put $g=q(v)-q(u)$. Then
$$
  0\le S(z)\le\lambda g=S(z)+S(v)-S(w),\qquad 0\le g\le q(z).
$$
Writing $t=T^d x$, the endpoint relation gives
$$
       t=3^g m+c,\qquad c=3^g R(v)-R(u),\qquad |c|\le 2n3^g.      \tag{3}
$$
Indeed $R(u)\le 2^{S(z)}R(w)$ by concatenation. For each g there are only $O(n)$ **integer** possibilities for c after reading z, since $c\equiv t\bmod3^g$ and this residue is determined by z when $g\le q(z)$. This remains true at a linear-size g. Section 4 will eliminate $g>C_1\log n$ in this case.

## 4. Why an advertised comparison must decide early

Here is a general estimate for the aligned tests, including the large g in (3). Expose an initial word z of length $d\le3n/4$, and consider at most polynomially many comparisons specified from z. The first input is the binary tape t following z. The second input is $t'=3^{-g}(t-c)$ where g is integral with $|g|\le2n$ and c has only powers of three in its denominator. All operations use enough binary precision for the dates tested. Under the tilted law the first tape has independent Bernoulli-p parities given z. Write $e_i,f_i$ for first and second parities. At aligned date i let
$$
 t_i=3^{j_i}t'_i+c_i,\qquad j_0=g,\quad c_0=c,\qquad
 j_{i+1}=j_i+e_i-f_i,\quad
 c_{i+1}=(3^{e_i}c_i+e_i-3^{j_{i+1}}f_i)/2.
$$
The indicators of mismatch are predictable from earlier letters since the multiplier is odd in binary arithmetic. Each jump, when active, thus raises $j_i$ with probability p and lowers it otherwise. We call $j_i=c_i=0$ an affine meeting. An advertised successful comparison has $j_{n-d}=c_{n-d}=0$. In particular it must finish at exponent zero.

Fix any $0<\eta_0<1/16$ and use $L=\lfloor\eta_0 n\rfloor$. We will discard events determined by z and the first L following parities that have arbitrarily small inverse-polynomial probability under the tilted law, and events anywhere of exponentially small probability. Both are negligible on retained x in **each** cell. For the first kind apply Growth (5) with a fresh orientation band between $7n/8$ and $15n/16$, and for the second choose $\delta$ smaller than the exponential saving in bits. The tilted-to-count conversion costs only $O(n^{3/2})$ in the normalization. Polynomial union bounds are taken after conditioning on z for each d, with no factor exponential in d.

### Visits to nonzero levels

With arbitrarily small inverse-polynomial exception in this prefix, the total duration at nonzero gaps during the first L steps is at most
$$
                    C_2 N_L+o(n),                                \tag{4}
$$
where $N_L$ counts jumps. We give details following [PR 252, Flip §5][fl]. At a fixed nonzero level j the valuation $\nu(j)=v_2(3^j-1)$ is 1 for odd j and $2+v_2(|j|)$ otherwise, by successive differences of squares. A run of r agreements requires $t_i\equiv t'_i\bmod2^r$ at its start. This prescribes at least $(r-\nu(j))_+$ first-arm letters by the parity bijection and the congruence for $t_i-t'_i$. Conditional on the prior prefix it costs at most $p^{(r-\nu(j))_+}$. Thus the excess of each visit length beyond $1+\nu(j)$ has a uniformly bounded small positive exponential moment. The sum of excesses is $O(N_L+1+\log^2 n)$ outside a superpolynomially small event, by iterating that moment bound up to each fixed number of visits and taking a union bound. Count the clipped last visit, and use zero excess at zero levels.

To sum the valuations over jump levels, for $M=2^r$ use the periodic function $f(j)=1/M-1_{M\mid j}$ and set
$$
     d_j=p^{-1}\sum_{a\ge0}((1-p)/p)^a f(j-a).
$$
It sums to zero over a period and has period sum of absolute values at most $2/(2p-1)$. Take it as the forward difference of a uniformly bounded periodic potential. The expected increment at a jump is $p d_j-(1-p)d_{j-1}=f(j)$. Hence the number of jumps at multiples of M is at most $N_L/M+O(n^{2/3})$ except with probability $O(e^{-c'n^{1/3}})$ by bounded martingale differences. Sum over $r\ge1$ up to $\lceil\log(4n)\rceil$ since all levels have magnitude at most $3n$. This gives (4), including one unfinished visit of valuation $O(\log n)$. The possible zero level was counted only for an upper bound on visits to nonzero multiples.

### Escape of the gap or early decision

If $g>C_1\log n$, a visit to zero in the first L steps costs at most $((1-p)/p)^g$ by the biased walk martingale. For the list of (3) choose $C_1$ large enough to discard this event. Otherwise, for $|g|\le C_3\log n$ with any fixed $C_3$, the number of visits to zero by date L is $O(\log^2 n)$ outside a superpolynomially small event. Indeed the jump signs are those of a biased simple walk stopped at a possibly dependent number of jumps. One may draw the next sign from an independent sequence at each predictable mismatch. An infinite such walk has a geometric tail on its number of returns to zero, since at each visit it can leave upwards and never return with probability $2p-1$. Include a possible last unfinished visit.

For the small-gap case we only consider actual successful comparisons with $|c|\le n^{O(1)}$ and
$$
           R(u_i),R(u'_i)\le n^{O(1)}
$$
for their two aligned prefixes through each $i\le L$. These bounds will follow from positivity and small scores of removed prefixes. At $j_i=0$ before an affine meeting, $c_i$ is a nonzero integer and its agreement run lasts at most $\log |c_i|$. For such a comparison
$$
            c_i=2^{S(u_i)}(c+R(u_i)-3^g R(u'_i)).
$$
Since $\max_{i\le L}|S(u_i)|\le n^{2/3}$ outside a stretched-exponential **prefix** exception by the centered tilted walk, each such visit costs at most $1+n^{2/3}+O(\log n)$ dates. Their sum is $o(n)$. The extra bounds on the second word are deterministic implications for the successful comparisons, not probabilistic conditioning assumptions.

Consequently, unless an affine meeting already occurred, (4) forces $N_L\ge c_4 n$ in the comparisons in question. Outside an exponentially small event the biased jump walk then has $j_L\ge c_5 n$ for some $c_5>0$, by a union bound over the possible jump totals, using $g\ge-O(\log n)$. From so high a level a subsequent return to zero costs $O(e^{-c_6n})$, using the same biased martingale **under the original unconditioned tilted law**. This last assertion need not be visible from the prefix, which is why the linear height is important.

We have proved that the candidates with $g>C_1\log n$ in (3) are negligible altogether, and every needed small-gap success is already an affine meeting in the first L aligned steps apart from negligible exceptions.

## 5. A test read without the inner orientations

Choose the clean windows of Growth §3 inside the paired part of Z. Use sufficiently many for the desired accuracy. The constant F in the height requirement can exceed any fixed multiple needed below, independently of the number of windows. Expose all letters except the orientations of the selected inner band, giving $Z'$. In addition we permit $x\bmod3^{K'}$ for $K'=\max(K,\lceil C_7\log n\rceil)$ with a sufficiently large constant. We describe an existence test on these data, with no running time bound.

For $l\le n$ put $d=n-l$. For $l>n$ put $d=0$, $d'=l-n$, and otherwise $d'=0$. Write
$$
            w=zu,\qquad v=z'u',\qquad |z|=d,\quad |z'|=d'.
$$
We use lower-case $z'$ for the removed competitor prefix, upper-case $Z'$ for the visible record. The aligned suffixes have the same length. Set $g=q(u')-q(u)$.

* For $l\le n$ with $d\le3n/4$ and $q(v)\le q(w)$ the surviving possibilities have $g\le C_1\log n$ by §4. Thus $S(z),S(v)=O(\log n)$ by (3) and the bound on $S(w)$.
* For $l\le n$ and $q(v)>q(w)$ the surviving $d,e$ are both logarithmic by §3. Thus $g=e+q(z)=O(\log n)$ and again both scores are logarithmic.
* For $l>n$ we have $d'\le B$, $S(v)-S(w)\in[0,C\log n]$ and $g=O(\log n)$ in absolute value from the counts and lengths.

So for all these cases with $d\le3n/4$, no d can be in the selected window if F is large enough. Pair-start heights bound both intermediate and next heights within a constant. The case $d>3n/4$ is automatically after the window.

**Cuts after the window.** Here $l<n$. For $d\le3n/4$ we have $q(v)=q(u)+O(\log n)$. The trits of Y through precision $3^{q(v)}$ are determined by the visible suffix starting after the inner band. Indeed it contains u and a margin of length proportional to n supplying the extra ones. For $d>3n/4$ we can simply use $q(v)\le l<n/4$, while the visible last half has more than $n/4$ ones with exponentially small exception since $p>1/2$. The other fixed margins likewise supply the needed counts except with exponentially small error. These costs can be paid by shrinking $\delta$. The suffix affine formula kills its starting value modulo $3^{q(v)}$.

Test positive v in the indicated ranges with $S(v)>S(w)$ and
$$
                        2^lY\equiv D(v)\pmod {3^{q(v)}}.
$$
The only possible inverse is integral by this test, follows the word by the binary parity bijection, and lies strictly between 0 and x for the retained large starts. Indeed for $d\le3n/4$ the scores are logarithmic, and for $d>3n/4$ we have $S(v)\le(\lambda-1)n/4$. Both give positivity by (2). Strict comparison follows by score separation, and equality of scores is impossible at unequal lengths. Include length zero by rejecting it since $Y>x$.

**Cuts before the window.** Use the formula
$$
    t=T^d x=2^{S(z)}(x+R(z)),\quad t'=3^{-g}(t-c),\quad
    m=2^{d'}3^{-q(z')} t'-R(z').                                  \tag{7}
$$
For actual successes $|g|=O(\log n)$ and $c=3^gR(u')-R(u)$ has polynomial magnitude with denominator dividing $3^{\max(0,-g)}$, by the integer relation $t=3^g t'+c$. The bounds $R(u_i)\le 2^{S(z)}R(w)$ and $R(u'_i)\le 2^{S(z')}R(v)$ hold for all aligned prefixes by positivity and concatenation. Thus §4 applies to the polynomial list of $g,c,z'$ at each d after z is given. Take $\eta_0$ smaller than the proportional width of the left margin of every window, so all L aligned first-arm letters and z are known. Constants determining F concern the needed candidate sizes and are chosen before taking this small $\eta_0$.

Enumerate (7). Integrality and consistency with the word $z'$ require only $O(\log n)$ trits of t, obtained from z and the allowed trits of x, and $O(\log n)$ binary digits of t, obtained from the visible parity prefix following z. To check $0<m<x$, the slope in (7) is $2^{d'-d}3^{q(z)-q(z')-g}$ and the additive term is polynomially bounded since $S(z)=O(\log n)$. The slope and its inverse are polynomially bounded. For $x\ge2^{.8n}$ comparison with one decides the strict inequality by score separation, using the additive term if the slope equals one. Use the visible letters and the computed offset relation to check for $j_i=c_i=0$ by L. A detected affine meeting gives actual equality through the common remaining length. Thus detection is sound for the retained large starts. Every needed smaller arrival before this window is detected by §4 up to negligible exceptions.

The tests may give arbitrary answers at discarded records or starts. Choose the arithmetic slope and score limits in the enumeration as above, so soundness on the remaining starts does not require knowing which starts were discarded. In particular, neither a small-start test nor an exceptional hitting-time test is an additional input to the record.

## 6. Transfer

This constructs, on selected positive words, a test for membership in $A_n$ using only $Z'$ and $R_{K'}$, with negligible errors in each cell and also at $b=0$. We may set it to false on the unselected records. The latter have negligible positive-word mass per cell by Growth §3. On each selected inner band use Fourier (1) at $(b,s,K')$, with a sufficiently large fixed error power and a slightly larger allowed range than the final $\delta n$ to accommodate the extra logarithmic trits. Selection, positivity and the tilted-to-count weight depend only on $Z'$. Keeping any subset of the trit residues as a function of $Z'$ preserves the following bound: for each prescribed leading cell multiply by $2^b$ and sum the absolute errors over all $2^s3^{K'}$ other cells. The result costs at most the expected **relative** maximum in Fourier (1) times $2^{Hn}$. Apply the same estimate without a leading restriction for the marginal. Hence the filtered record with the true marginal law of its trits has the claimed estimate. Restore the discarded starts using the per-cell counts, forget the extra trits and orientations and sum the finitely many selections. This proves (1).

**Range of the result.** A least positive ancestor at one terminal time may acquire a smaller partner later, and the exponentially many short-interval survivors need not contain a permanent one. In particular these estimates do not remove the all-zero-prefix problem of [PR 252, first note §5][fn] at nearly the full length.

[fn]: https://github.com/GettysburgResearch/collatz/blob/38e099e37705d8034fb46dd2f848aefb5ed1349e/research/survival-mixing-20261220/Collatz-Mixing-After-Survival.md
[log]: https://github.com/GettysburgResearch/collatz/blob/38e099e37705d8034fb46dd2f848aefb5ed1349e/research/survival-mixing-20261220/LOG.md
[fl]: https://github.com/GettysburgResearch/collatz/blob/38e099e37705d8034fb46dd2f848aefb5ed1349e/research/survival-mixing-20261220/FLIP.md
[tail]: https://github.com/GettysburgResearch/collatz/blob/0c42c2a4bb18fbc5a1ec7d61919f593be9763edb/research/complexity-20261220/growth/TAIL.md
