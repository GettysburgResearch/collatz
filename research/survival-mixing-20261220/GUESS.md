# Choosing the future word after reading the record

[Late](LATE.md) upgrades the one-sided conclusion below to a two-sided estimate. The finite-table argument in §2 here is an input there.

**PROPOSED written result.** Two different changes of quantifier are useful. On growth survivors we can choose the cell using the coarse parity record and the trits, then test the *whole* finite clock table. On unlimited least ancestors we obtain a one-sided adaptive estimate. In particular we can compute the optimal exact guessing probability to relative inverse-polynomial accuracy in the short linear range.

## 1. Statements

Use [Profile](PROFILE.md) with $R=(Z,X\bmod3^K)$, the finite table $I$ through $n+\lfloor B\log n\rfloor$ for fixed $B,C_*>0$, and $C=(L_b,W_s)$ the leading $b$ input bits and the next $s$ parities, in place of the equivalent final binary residue. Write $M=2^{b+s}$. For each fixed $A>0$, take $b+s+K\le\delta_A n$ with sufficiently small $\delta_A>0$ as before.

For the strict growth law,
$$
  \sum_r \max_c \sum_i
     \left|M\Pr_G(R=r,I=i,C=c)-\Pr_G(R=r,I=i)\right|
                          \ll_A n^{-A}.                          \tag{1}
$$
The cell can depend on $r$. Here it may **not** depend on the realized table $i$. In (1) the table has no unlimited flag. In contrast [Profile (2)](PROFILE.md) includes the flag but fixes the cell before seeing either record.

For the uniform law on $A_n$, let $(u)_+=\max(u,0)$. Then
$$
 \sum_r \max_c
     \big(M\Pr_A(R=r,C=c)-\Pr_A(R=r)\big)_+
                       \ll_A n^{-A}.                             \tag{2}
$$
In particular, optimizing over all guessing functions and allowing the observer to see the actual leading bits as well,
$$
       \boxed{\quad
       \sup_f \Pr_A\{W_s=f(R,L_b)\}
              =2^{-s}\big(1+O_A(n^{-A})\big).\quad}              \tag{3}
$$
This holds also conditionally on **each specified** $L_b$ in the same range. Adaptive feedback revealing preceding true bits does not increase the optimal probability of getting **every** answer right, since along the all-correct branch the strategy prescribes a single word. The statement also holds on $G_n$ by Relative. For $A_n$ the one-sided estimate does not exclude a deficit in one exceptional cell selected from each record.

## 2. Localizing the finite-table errors inside the hidden interval

We supply the details for (1) to identify the distinction between the finite and infinite clocks. Work on $G_n$. A negligible error set $E$ here must satisfy
$$
         \sum_r M\max_c\Pr_G(R=r,E,C=c)\ll_A n^{-A}.              \tag{4}
$$
This implies the same ordinary error bound by averaging over cells. Exponentially small relative errors still suffice by reducing the linear fraction. For the others, a tilted event readable outside **any fixed positive-width subinterval of the hidden pair interval**, retaining its pair sums, can be charged by [Relative (6)](RELATIVE.md) on two bands there. In detail retain the whole refined parity record in that estimate, maximize over both the cell and the trits, and sum the resulting bound over $3^K$ trit values. The $3^{-K}$ in a single triple cancels this sum. The refined record determines $Z$. After forgetting extra information the sum in (4) costs at most the tilted event probability plus an arbitrarily small polynomial error, times the $O(n^{3/2})$ conversion loss for positive words. For a high terminal score use its additional decaying weight. The no-clean-window enlargement in Relative §5 works unchanged.

Repeat Profile §2. The minimum over the finite table horizon is controlled as there, with two changes.

1. **No rare cell is imposed on a different launch.** If a minimal arrival word of length $l=n+j$, $1\le j\le B\log n$, has a large terminal score, trim its first $j$ letters. The remaining word of length $n$ has score at least $S(v)-(\lambda-1)B\log n$. Thus when $S(v)>J_0\log n$ with $J_0$ sufficiently large it has count exceeding $q(w)$ by an arbitrarily large fixed multiple of $\log n$. At the same endpoint trim through those excess ones, then delete negative prefixes. As in [Ancestors §5](ANCESTORS.md) this gives an eligible positive word of length at most $n$, count at most $q(w)$ and a gap at least the excess divided by $\lambda$. All suffixes remain eligible. The high-gap comparison there therefore applies. The small-launch exclusions for the minimum cost exponentially little even here, since their endpoint multiplicity is polynomial.
2. **Use only bands hidden in $Z$.** In each high-gap test of Ancestors §5 and Profile §2 split the cuts at $5n/12$ instead of $2n/3$. For earlier cuts use a buffer of length $\lfloor n/48\rfloor$. The readable events end before $0.45n$ and can be charged inside $[0.46n,0.49n]$. For later cuts, gaps $g\ge n/100$ cost exponentially little by the martingale. Otherwise there are at least $n/100$ ones between $0.38n$ and the cut except at exponential cost. Thus the whole candidate list and return event are readable from $0.38n$ onward as in Ancestors §5, and can be charged inside $[0.34n,0.37n]$. Round endpoints inward to pair boundaries.

These two changes give (4) for failure of the common polynomial lower bound and for the simultaneous high-gap tests. The second comparison estimate in Ancestors §4, for low gaps before the selected window, uses a buffer ending before the inner bands of that window. Charge its readable errors there using the fixed window, taking a union over the possible windows and eligible cut locations without conditioning on selection. Later cuts already have the needed trits and only an exponential margin error. Thus every exceptional set in Profile §§2–3 for the finite table satisfies (4).

On the retained records the approximating table is a deterministic function of the refined parity record and the extended trits. For each such refined record and trit label there is only one approximate table, so [Relative (6)](RELATIVE.md) gives (1) for that table upon forgetting the refinements and summing over the additional trits. Replacing it by the true table costs at most twice (4) plus twice the ordinary error. This proves (1). No maximization over guesses depending on an erroneously reconstructed table was taken.

## 3. Domination handles the unlimited clock for guessing

Let $F$ mean no smaller arrival through $n+\lfloor B\log n\rfloor$ at the endpoint, a test of $I$ at threshold 1. We have $A_n\subset F$ inside $G_n$ and
$$
                     \Pr_G(F\setminus A_n)\ll_A n^{-A}
$$
for $B$ sufficiently large. This is just the **global** error of the late-clock argument in Ancestors §3, or (4) and the deadline removal of [Residues §3](RESIDUES.md) since distinct launches in $F$ have distinct endpoints. Now for every $r,c$,
$$
 M\Pr_G(r,A_n,c)-\Pr_G(r,A_n)
 \ \le\
 M\Pr_G(r,F,c)-\Pr_G(r,F)+\Pr_G(r,F\setminus A_n).
$$
The last term has **no factor $M$**. Take positive parts, maximize and sum, apply (1), then divide by $\Pr_G(A_n)\gg1$ from Residues or the bit-horizon bound of PR 248. This gives (2). The loss of the other direction is exactly at this domination step.

For a fixed leading string $l$, the success mass on $L_b=l$ is at most $M^{-1}(1+O_A(n^{-A}))$ by (2), even on choosing the best continuation separately at each $r$. Divide by $\Pr_A(L_b=l)=2^{-b}(1+O_A(n^{-A}))$ from Ancestors. Uniform random guessing gives the matching lower bound, and summation covers a revealed random leading string. This proves (3).
