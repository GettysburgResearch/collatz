# An adaptive two-sided estimate via the first late arrival

**PROPOSED written theorem.** This removes the one-sided restriction in [Guess](GUESS.md) for least ancestors, including the logarithmically extended clock table. The idea of using the *first* extra time and sieving trits is from [PR 250, Late §§2–3](https://github.com/GettysburgResearch/collatz/blob/f1ea8b229fcedd8c88293a5a30dff4c848c1f7ed/research/tate-20261220/synchronous/LATE.md). Here the launch need not have any special initial run or win an intercept comparison. We can afford a polynomial list of residues because the delays under consideration are at least a sufficiently large multiple of $\log n$.

## 1. Full estimate

Under uniform counting on $G_n$, let $R=(Z,X\bmod 3^K)$, $I$ be the entire finite table of [Profile](PROFILE.md) and $U=1_{A_n}$ the unlimited least-ancestor flag. Put $C=(L_b,W_s)$ for the top $b$ input bits and $s$ continuation parities, $M=2^{b+s}$. For every fixed $A>0$ and the fixed table parameters, some $\delta_A>0$ suffices for the following when $b+s+K\le\delta_A n$:
$$
 \boxed{\quad
 \sum_r\max_c\sum_{i,u}
     |M\Pr_G(R=r,I=i,U=u,C=c)-\Pr_G(R=r,I=i,U=u)|
                   \ll_A n^{-A}.\quad}                           \tag{1}
$$
In particular for $E=G,A$,
$$
 \sum_r\max_c\left|M\Pr_E(R=r,C=c)-\Pr_E(R=r)\right|
                  \ll_A n^{-A}.                                 \tag{2}
$$
To normalize on $A_n$ use [Residues §3](RESIDUES.md) or the lower bound cited in Ancestors. In (1) the cell may depend on $R$, while an additional test of the table and flag may depend on both $R$ and the chosen cell. We do not move the maximum inside the table sum. This is an average over records, not a guarantee for an individually specified rare record. In (2) for least ancestors the trits need not be uniform.

For example, for any rule guessing the next $s$ bits from $R$, even with the leading bits supplied, the probability of getting **all** of them right under either law is between $2^{-s}(1-O_A(n^{-A}))$ and $2^{-s}(1+O_A(n^{-A}))$. This also holds conditional on any one prescribed leading string. Indeed apply (2) to the guessed continuation at that leading string and divide by its marginal mass as in Guess §3. There is no efficiency requirement on the rule. Giving true preceding answers as feedback still prescribes just one word along the all-correct branch.

## 2. Which trits permit a first late arrival?

Use $x\ge2^{0.8n}$ in $G_n$, $Y=T^n x$ and $q=Q_n(x)$. Suppose the *first* arrival of any smaller positive start at $Y$ takes $n+j$ steps, $1\le j\le n$. Take such a start $z$ and put $w=T^j z$, $a=Q_j(z)$, $q'=Q_n(w)$. Then
$$
     x/2\le z<x,\qquad T^i z\ge x\qquad(1\le i\le n+j).
$$
Indeed any smaller state at a positive date would itself arrive earlier, and $Tz\le2z$. The multiplicative correction on the last $n$ steps of either history lies in $[1,\exp(n/(3x))]$, by the bound on every state. Thus
$$
      3^{q-q'} x e^{-n/(3x)}\le w\le 3^{q-q'} x e^{n/(3x)}.
$$
Since $w\ge x$, $d=q-q'$ is nonnegative for large $n$. The integer $D=w-3^d x$ satisfies $|D|\le n3^d$. This bound is what permits a general launch in place of the special short interval in PR 250.

Let $P$ be the first $j$ parities of $z$ with numerator $\mathcal D(P)$. Then $2^j w=3^a z+\mathcal D(P)$. The correction on this prefix is at most $\exp(2j/(3x))$, so
$$
     2^j 3^d x e^{-n/(3x)}
          \le 2^j w \le 3^a x e^{2j/(3x)}.
$$
Consequently $3^{a-d}\ge2^{j-1}$, and $g=a-d\ge0$. In particular $a\ge p(j-1)$, where $p=\log_3 2$. For each such word and each $0\le d\le a$ satisfying the bound on $g$,
$$
       2^j D\equiv\mathcal D(P)\pmod{3^d},\qquad
       2^j x\equiv\frac{\mathcal D(P)-2^j D}{3^d}
                                             \pmod{3^{a-d}} .     \tag{3}
$$
The first congruence and the size interval allow at most $2n+1$ choices of $D$. Each gives one residue of $x$ by the second. The power $3^d$ in the size bound is **entirely canceled** in the enumeration. The sign of $D$ is unrestricted.

There are $O(2^{Hj})$ candidate words, by the tilted count bound at score $\ge-1$. Thus for each $n,j$ there is a set of trit strings $\mathcal B_{n,j}$ at precision $j$, independent of the coarse record and the requested binary cell, containing $x\bmod3^j$ for every such arrival. Under uniform trits it has mass
$$
                \ll (n+1)(j+1)2^{-(1-H)j}.                      \tag{4}
$$
This is a union bound using $3^{-g}\le2^{1-j}$. We can include the one-point ring for $g=0$. No count of the unknown last $n$ parities of $w$ is used.

## 3. Uniformity with a chosen cell

Take $B$ large in terms of $A$, increasing the table horizon as necessary and forgetting extra rows at the end. Let $F$ denote absence of smaller arrivals through $n+\lfloor B\log n\rfloor$. We show
$$
          \sum_r M\max_c\Pr_G(R=r,F\setminus A_n,C=c)
                                     \ll_A n^{-A}.                \tag{5}
$$
For a small fixed $\eta>0$, union the sets (4) for $\lfloor B\log n\rfloor<j\le\lfloor\eta n\rfloor$ at common trit precision $K'=\max(K,\lfloor\eta n\rfloor)$. Their uniform trit mass is $O_A(n^{-A})$ for $B$ sufficiently large. Now [Relative (1)](RELATIVE.md) on **growth survivors** has the maximum over the full binary cell and the $K'$ trits inside the sum over $Z$. For each $Z$ and each extended trit string the binary cell has conditional mass bounded, jointly with those trits, by $(1+e_Z)/(M3^{K'})$ with $\mathbf E e_Z\ll_A n^{-A}$. Summing this bound over the union gives (5) for these clocks, even if the chosen cell changes for every extended trit string. Use the growth law here before imposing $F$. We do not assume uniform trits on $A_n$.

For the remaining clocks no smaller launch arrives through $n+\lfloor\eta n\rfloor$. The last entrance argument in [Ancestors §3](ANCESTORS.md) costs exponentially little relative to $M_n$. Take $\eta$ small enough first for the two uses of Relative and then shrink $\delta_A$ so $M$ can absorb this exponential exception, as well as the small $x$ range. This completes (5).

Finally apply [Guess (1)](GUESS.md) to the enlarged finite table. The indicator $1_F$ is a function of that table. Replacing it by $U$ costs at most twice (5) and twice the ordinary error obtained by averaging. This proves (1). Relative, the unnormalized finite-table proof and this argument require no lower bound on $|A_n|$. The latter enters only in passing to its probability law.

The proof does not iterate across a succession of newly revealed records, or extrapolate the allowed precision to cover the whole input. These would require new control on how much information a single positive trajectory can reveal.

## 4. Finite replay

Run **python3 -B check_late.py**. It considers every strict growth survivor with $4n\le x<2^n$ at $n=12,14$, expanding the inverse tree through $n+10,n+8$ respectively until a smaller arrival occurs. At $x\ge4n$ the correction estimates in §2 already give $d\ge0$, $|D|\le n3^d$ and $3^g\ge2^{j-1}$ for $1\le j\le n$. For each first late rival the script constructs the list of offsets and residues in (3) from the incoming prefix, delay and count difference, then checks the original launch against it. The two runs found 72 and 201 such arrivals, including 3 and 2 with positive $d$. They do not test the limiting order in (4) or the mixing argument.

[TritList.lean](TritList.lean) verifies the finite list compression in §2. For a fixed numerator, $j,d,g$, the **Entry** hypotheses are precisely divisibility by $3^{d+g}$ of $2^j(3^d x+D)-\mathcal D(P)$ and the stated bound on the offset. The quotient $\lfloor D/3^d\rfloor$ ranges from $-n$ to $n$. **sameBin** proves that equal quotients give equal offsets and equal launch residues modulo $3^g$, including negative offsets. The estimates that put the actual trajectory in this list and the probability argument are written proofs.
