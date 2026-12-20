# A hard first descent on one exceptional date

**PROPOSED.** This combines the [five-label return of PR 249](https://github.com/GettysburgResearch/collatz/blob/17b1d1406c5bc5d11a7b30b5a43cdf77fa536007/research/circuit-memory-20261220/CRITICAL.md) with the new [strip lemma](STRIP.md). It extends the promise in [Survivors](../space/SURVIVORS.md) by controlling **all** multipliers and **all** crossings during the first $n$ steps. The last counting step uses the proportional extension bound of [Transition §2](../growth/TRANSITION.md) and hence the $p$-adic Subspace Theorem. Thresholds are ineffective. [Finite replay](check_dip.py) tests the arithmetic separately.

[Logarithmic excursions](LOG.md) and [shared launch trits](SHARED.md) further reduce the strip to logarithmic width with a different counting proof. The body and the readout from this note are used in both extensions.

## 1. Result

Use $T(2a)=a$, $T(2a+1)=3a+2$ and let $\tau(X)$ be the first positive date strictly below $X$. Write $Q_i$ for the number of odd departures in $i$ steps and $S_i=\lambda Q_i-i$, where $\lambda=\log_2 3$. A launch is an ordinary positive integer of binary length $n$.

Fix $0<\delta<1/4$. Set $r=\lfloor(1-\delta)n\rfloor$. For all sufficiently large $n$ there is a common date
$$
              r<t< r+\delta n/100
$$
and a constant $C_\delta$ such that distinguishing the following alternatives needs $\Omega_\delta(n)$ classical or quantum bit queries, allowing bounded error on each promised input.

* Early. At the single date $t$ the height is in $(.96X,.99X)$. At **every other** date $1\le j\le n$ the height is strictly above $X$.
* Late. Every date $1\le j\le n$ has height strictly above $X$, and $n+n^{1/3}<\tau(X)\le n+\delta n/4$.

Both alternatives satisfy
$$
 \begin{aligned}
 |S_j-S_i|&\le C_\delta n^{1/3} &&(0\le i\le j\le n),\\
 T^i(X)&\ne T^j(Z) &&(0<Z<X,\quad 0\le i\le r,\quad j\ge0).
 \end{aligned}                                                    \tag{1}
$$
In fact $S_j>0$ for every $1\le j\le n$ except at the indicated dip in the early case. Both alternatives visit a state below $X/2$ by $n+\delta n/4$.

The same distinction is hard for $\mathrm{NC}^1$ by nonuniform $\mathrm{TC}^0$ many-one reductions, using a possibly different common $t$ in the displayed range. The reduction reads neither $t$ nor the answer from an oracle. Thus deciding $\tau\le n$ remains hard even with just the stated trajectory promises and no date supplied. The query proof gives linear degree for real polynomial approximants bounded on the whole cube, with any constant error below one on the promise.

For either alternative the number of odd departures and the leading multiplicative factor at the end of the programmed body are the **same** in the fixed construction. The entire decision lies inside a transient dip. No lower bound for sequential iteration on unrestricted machines or implication of divergence follows.

## 2. How to dip and recover

Use [STRIP](STRIP.md) notation, and set
$$
 h=\lceil n^{1/3}\rceil,\qquad b=\lceil A h\rceil,\qquad
 K=\lfloor b/(2\lambda)\rfloor .
$$
Here $A$ will be a sufficiently large fixed constant. Take the prefix words $w$ of length $r$ and common count $q$ in (2) of that note. Their common final score $S_r$ lies in $(0,O(h)]$.

A row $(k,s,a,c,g)$ on the offsets $d=(0,1,3,7,10)$ means
$$
 T^k(a+2^k U+d_i)=c+3^s U+d_{g(i)},\qquad Q_k=s .
$$
We use the three rows of Stérin with $(k,s)=(59,34)$ and images $01234,12034,12340$, and PR 249's row $R_l$ with $(199+l,109+l)$ and images $P=41023$. Explicit constants and all finite tests are in [check_dip.py](check_dip.py). Checking the five base inputs of each row proves the formulas for all lifts by the odd-coefficient identity. We use only $l=53,54,63$. Here are the details needed for the dip.

* A letter consists of one Stérin row followed by $R_{53}$ or $R_{54}$. Each position has its length fixed in advance, independently of the chosen row. The products of six letters give all 60 even permutations, by finite enumeration. For letters in each run choose the two lengths so that the cumulative score measured from the beginning of the run at letter boundaries stays in $[0,\lambda-1)$. Their increments are $a=196\lambda-311\in (-(\lambda-1),0)$ and $a+\lambda-1$. Use the shorter when the new value is nonnegative. Every within-letter relative score lies between $-32$ and $44$ for all input labels.
* Run a program $G$ of such letters from label 0 ending on label 0 in the early case and 1 in the late case. Follow it by two original identity rows and $R_{63}$. Arrange that the **absolute score immediately before** $R_{63}$ lies in $(26.36,26.37)$. At the end of $G$ this means a score between $36.58$ and $36.60$ since each original row costs $59-34\lambda$. To achieve this, insert a common adjustment $1^u0^v$ immediately after $w$. Its score increment is $(\lambda-1)u-v$. A bounded number of successive multiples of the irrational $\lambda-1$ form a sufficiently fine net modulo one. Start this list with $u$ large enough that $v\ge0$ is possible, independently of $S_r>0$. Thus $u=O(1)$ and $v=O(h)$ suffice. All intermediate scores are positive, including in the two identity rows.
* On label 0 the relative score of $R_{63}$ at step 131 is $66\lambda-131\in(-26.393,-26.392)$. At every other step of that row it exceeds $-26$. On label 1 it always exceeds $-26.34$. Thus the only negative absolute score occurs at the indicated date $t$ on label 0. It is between $-.033$ and $-.022$. The relative score at the end is $172\lambda-262\in(10,11)$ on every label.
* Undo $P$ and then $G$, using another run of letters scheduled as above. Here $P$ is odd. Take one letter with the original identity row, realizing another $P$, then six letters for the even permutation $P^{-2}$. The inverse program reverses the permutation instructions and replaces them by their inverses, so each instruction still depends on at most one original input bit. Both possible computations return to label 0. The score at the start of this run exceeds 36, so all scores in it stay positive as well.

Call the whole segment from just after $w$ through this return the body. Its length $m$, final score increment and final output label are common to all instances, with the absolute score at its end bounded. The **departure word of the entire body** is fixed once the Boolean instance is fixed. In particular this word does not vary with the choice of $w$ of fixed count. We take $m\le\delta n/1000$ by scaling the program as in §5.

## 3. Many launches with a programmable tail

Put $L=n-r-m-b$. Append a tail word $v$ of length $L$, independent of the Boolean instance. Take words with positive scores relative to their beginning, with all relative scores $O_A(h)$ and scores on the second half satisfying
$$
           |S_j(v)-2b|\le C h\qquad (L/2\le j\le L).            \tag{2}
$$
The constant $C$ is independent of $A$. There are at least
$$
                     2^{H L-2\kappa b-O(h)}                       \tag{3}
$$
such words. Start with enough ones to reach $(M+2)h$, where $M$ is the constant in (3) of STRIP. On the remaining letters track a linear rise to $2b$ by $\lfloor L/2\rfloor$, then track the constant $2b$. The slopes are $O_\delta(Ah/n)$, so STRIP §1 gives probability $2^{-O(h)}$ with exponent constant independent of $A$ (for all sufficiently large $n$ depending on $A,\delta$). Convert probability to counts using $2^{-HL+\kappa S_L(v)}$ per word.

The first $n-b$ departures now specify a residue of $X$ modulo $2^{n-b}$. Also impose $X\bmod 3^K$ equal to any good trit residue for $w$ from STRIP (2). Split $[2^{n-1},2^n)$ into complete consecutive integer intervals of length
$$
                            M_*=2^{n-b}3^K,
$$
discarding the incomplete remainder. Each complete interval gives a unique solution for each pair of prescribed residues. There are at least $2^{b-2}/3^K$ complete intervals. A tuple consists of $w$, its good trit residue, a tail $v$ and an interval index. For any fixed Boolean instance this is an injection into launches. Combining (2) of STRIP and (3) here gives
$$
           \#\text{tuples}\ \ge             2^{H(n-m)+(1-H)b-2\kappa b-O(h)} .                 \tag{4}
$$
All implicit constants in exponent errors $O(h)$ below can be taken independent of $A$.

The last $b$ departures are arbitrary. They start at score at least $2b-O(h)$ by (2). Hence even if every one halves, the score stays above $h$ through date $n$, with room for at least $h$ further halvings, on taking $A$ sufficiently large. The range of all scores is $O_A(h)$ on $[0,n]$. Thus (1)'s first line holds. Positive scores give strict growth. At the negative score, the additive term is bounded by $n2^{O_A(h)}=o(X)$ by summing the remaining multipliers after the odd departures. This proves the stated strict dip interval. In particular all trajectories stay above $X/2$ through $n$, including in the early case.

## 4. Count all failures of the ancestor promise

It suffices to exclude any smaller ancestor of $T^r X$, by common-suffix extension. If one exists, take the last value $W<X$ on its path before reaching $T^r X$ and use that value as the new partner. Write $j=r+u$ for its remaining clock and $e=Q_j(W)-q$. Then $X/2\le W<X$ and all its states at dates 1 through $j$ are at least $X$. For fixed $W,j$ there is at most **one** candidate $X$. Indeed the endpoint and $q$ fix the winning length-$r$ word by the restricted tie rule, and that word and endpoint determine the ordinary launch.

### 4a. Delays $u\le b$

First $e>K$ is necessary. Otherwise the ternary test excludes larger partner score or equal score with larger intercept, the latter forced by a smaller start on a tie. A smaller score cannot compensate with the additive term. Here are details. Write $B=2^{S_r(X)}$, $B'=2^{S_j(W)}$. For $j\le r$ and $B'<B$, integrality of $3^{-e}$ gives $B/B'-1\ge 2^{-(r-j)}$. For $j>r$ and $B'<B$, integrality of $3^e$ when $e\ge0$ gives $1-B'/B\ge2^{-u}$, also true directly for $e<0$. The partner intercept is zero if all steps are even, and otherwise is less than $2^{j-1}$ by putting all ones at the end in $R$. Since $r+2b\le n$, either gap gives $T^j(W)<BX$, impossible. Thus in every possible meeting
$$
                     e>K,\qquad \lambda e-u\ge0 .
$$

At fixed count the number of possible partner prefixes of length $j$ is at most
$$
                2^{H(r+u)-\kappa(S_r+\lambda e-u)}
$$
by the entropy tangent at $p$. Crucially the next $m$ departures must be the **same fixed body for that Boolean instance**. There is no entropy cost of guessing a second program. The next $L$ departures are a tail from (2), with at most $2^{HL-2\kappa b+O(h)}$ choices by the same entropy tangent, summing polynomially many counts. The remaining $b-u$ departures to date $n$ are unrestricted. Each resulting parity word gives at most one partner below $2^n$.

Compared with (4) the exponent saving before $O(h)$ errors is at least
$$
        (1-H)u+\kappa(\lambda e-u)\ge (1-H)\lambda e
                 \ge (1-H)b/2 .
$$
The inequality uses $\kappa>1-H$ and $\lambda e\ge u$, even when $u<0$.

### 4b. Delays $b<u\le b+L/2$

By the last-entrance choice,
$$
   2^{S_j(W)} W\exp(j/(3W))\ge T^j(W)=T^r(X)\ge X ,
$$
so $S_j(W)\ge-1$ for large $n$. The partner has at most $2^{H(r+u)+O(\log n)}$ possible prefixes at the meeting. It must replay the same fixed body. Its remaining $L-(u-b)\ge L/2$ departures through $n$ end on the plateau. They have at most
$$
              2^{H(L-u+b)-2\kappa b+O(h)}
$$
choices. Thus the saving compared with (4) is now $(1-H)b-O(h)$. All sums over $u$ and counts in §§4a–4b cost at most polynomial factors. Choosing $A$ sufficiently large, these losses together eliminate a fraction at most $2^{-c h}$ of tuples for an absolute $c>0$.

### 4c. Arbitrarily large delays

Take $s=\lfloor\delta n/4\rfloor$. The [proportional tail estimate](../space/SURVIVORS.md#4b-a-smaller-partner-with-unlimited-time) gives at most
$$
                 2^{Hn-.02s+o(n)}
$$
starts $2^{n-2}\le Y<2^n$ with $T^i(Y)\ge Y/2$ through $n+s$. This is the argument in [Transition §2](../growth/TRANSITION.md) with $Q_i\ge pi-O(1)$ since the odd relative corrections multiply to at most $\exp(2(n+s)/(3Y))$. The fixed change in count costs $O(1)$ in its exponent. The constant $.02$ uses $2(H-.9386)>.02$.

Discard the tuples for which $X$ has this property. For a longer delay $u>b+L/2>s$, the partner $W$ also has it, since after meeting it follows $X$ through target time $n$, staying above $X/2$ through partner time $n+u$. Write $D(W)$ for its first date of strict descent below $W$. We have
$$
                         j<D(W)\le j+n+s
$$
since the retained $X$ falls below $X/2\le W$ by $n+s$ and did not do so by $r$. There are at most $n+s$ possible dates $j$ per such $W$, even for unbounded incoming time. The bound in (4) exceeds this entire loss by an exponential factor because $m\le\delta n/1000$. This finishes both the ancestor test and the finite upper deadline on the late descent.

## 5. Transfer to the two complexity claims

Fix $n$ and the number of permutation instructions. Standardize lengths by replacing each even instruction by six letters, independently of the associated bit. This works just as well on reversing the instructions for the inverse program.

Each launch is computable from the Boolean input and a fixed tuple without evaluating any intermediate label. Given a target anchor $z$ modulo $2^a$ after a row $(k,s,r_0,c_0,g)$, its previous anchor is
$$
          r_0+2^k3^{-s}(z-c_0)\pmod {2^{a+k}} .
$$
Work back from the tail's launch residue, which applies because the restored label is zero. The fixed adjustment and $w$ use the same affine formula with no labels. The coefficients of $z$ are independent of all program choices. Unrolling gives an additive sum of constants each selected by at most one literal, modulo $2^{n-b}$. Lifting by the Chinese remainder theorem to the selected interval preserves the additive form modulo $M_*$. Specifically the launch is the interval start plus a least nonnegative sum of local terms modulo $M_*$. Iterated addition, reduction and all this arithmetic are in nonuniform $\mathrm{TC}^0$ as in [the reduction](../programs/REDUCTION.md). No efficient means of finding the advice is asserted.

For $\mathrm{NC}^1$, Barrington's theorem supplies a polynomial-length program of even permutations with labels 0 and 1 as specified, applying it to the complement if needed. Take $n$ polynomially large in source length $N$ so $m\le\delta n/1000$ and $N=o(n^{1/3})$. Each fixed source input loses at most a $2^{-c h}$ fraction of tuples by §4. Union over all $2^N$ choices gives one common tuple as polynomial advice. This proves the reduction.

For queries, use the [controlled inner product](../space/IP.md#2-a-controlled-involution) on $d=\lfloor c_\delta n\rfloor$ pairs, with $c_\delta$ small enough for $m\le\delta n/1000$. A fixed final even permutation can interchange the two outputs. All the instructions, including those in the inverse, have single-party controllers. By averaging choose one tuple with promise failure on at most a $2^{-ch}$ fraction of **pairs**. The tuple need not work on every pair. Its launches are the interval start plus a sum of two local shares modulo $M_*$.

For a degree-$E$ approximant bounded by two on the full cube, restrict it to the interval as a function of the residue modulo $M_*$. Its cyclic Fourier norm is at most $2^{O(E\log(en/E)+\log n)}$ for $1\le E\le n$ by [Late gap §2](../space/LATEGAP.md) and [Survivors §7](../space/SURVIVORS.md). In detail one first uses the length-$2^n$ cyclic bound and then restricts each character to the interval. The latter costs $O(1+\log M_*)$ by summing the geometric-series bound for its coefficients modulo $M_*$. Each character of the sum of the two shares is a product of two unit-modulus functions. Its average correlation with inner-product sign is at most $2^{-d/2}$ by orthogonality. The approximant has correlation bounded below by a positive constant since its error on the promise is bounded below one by a fixed amount and the exceptional fraction tends to zero. Thus $E=\Omega_\delta(n)$. The same proof allows any fixed global bound. Expected output signs of $k$-query classical or quantum algorithms have degree at most $2k$ and are bounded on the entire cube. The promise therefore gives the query lower bound, truncating any promised worst-case time limit off the promise as well.

**Boundary.** The merger exclusion ends at $r$, just before the programmed body. A merger between $r$ and $t$ is allowed. These are growing families of finite ordinary inputs. Establishing a strip of fixed width together with the unrestricted ancestor promise remains open here.

## 6. Finite checks

Run `python3 -B critical/check_dip.py` from the packet root. The replay checks all 30 base row transitions, 30 letter traces, the dip inequalities, and the six-letter permutation closure. A four-input example uses the AND commutator and common advice. The launches have 18,164 bits, obey the additive identity modulo the interval length and stay strictly above their starts through the bit length except for a single dip at date 8,077 in three of the four cases. The fourth case stays above throughout.

Separately, the replay checks restricted trit preference for the word $1^7$ with launch zero modulo 27, then checks every smaller ordinary launch at every incoming time for all 19 starts below $2^{16}$ matching those trits and parities. No unrestricted ancestor search was performed for the large examples. The examples use their own scales and do not establish the asymptotic estimates.

## 7. Lean check and an intrinsic limit of the readout

[Dip.lean](Dip.lean) checks the two relevant labels of $R_{63}$ on **all nonnegative lifts** in Lean 4.24.0 with Mathlib. Write $X$ for the initial launch, $Y$ for the entry to this row and $A$ for its anchor. The theorem `CriticalDip.dip` assumes
$$
       Y=A+i+2^{262}z,\quad i\in\{0,1\},\quad z\ge0,\quad
       86{,}100{,}000X\le Y\le86{,}800{,}000X,\quad
       X>100\cdot3^{131}.
$$
It proves the stated strict inequalities on the **actual** heights at each date $0\le j\le262$, including the unique dip at $j=131$ on label 0. The incoming bounds follow in the paper construction from the score range $(26.36,26.37)$ and $o(X)$ additive error before the row. The exact rational endpoint slack and the input anchor congruence are checked in `compatibility`.

There is a sharp limitation. On label 1, the state $y=T^{104}Y$ satisfies $y\equiv2\bmod3$ and $2y<3X$. Thus the odd predecessor $(2y-1)/3$ is positive and strictly smaller than $X$. The theorem `CriticalDip.forced` proves this meeting under the corresponding row and upper-height assumptions. On label 0 the dip itself gives a smaller ancestor at its own date. In particular this compiler **cannot** move the ancestor exclusion through the entire readout. Its earlier promise through $r$ is unaffected.

Run `lean critical/Dip.lean` from the packet root in the stated environment. The two main declarations report only `propext`, `Classical.choice` and `Quot.sound`. This verifies the row implications from their listed hypotheses. The construction of suitable inputs and all asymptotic claims remain written arguments.
