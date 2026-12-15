# Every individual terminal trit cell up to the entropy threshold

**Proposed written theorem with research inputs.** [JOINT_WINDOW](JOINT_WINDOW.md) buys a sharp number of trits in total variation. Here the error is small **relative to one cell**, even at a specified central grade. The selected residue can be arbitrary. In particular an empty cell below the threshold is eventually impossible at any unit target. A common earlier prefix can be retained in sum norm. The result concerns the raw strict row, before weighting its terminal source by a harmonic continuation.

Use the inputs of JOINT_WINDOW, especially [FLOW][F], [LP][L], [MIXED][M] and the strict row estimates in [BLOCKLAW](../trits/BLOCKLAW.md). We additionally use [PR 225, subgaussian grade scan (1)][G]. Compare [FAIRWINDOWS](../formal/FAIRWINDOWS.md) for rapid errors at small linear fractions of a remaining interval that may itself be sublinear, and a stronger order of maximum and summation there. The present estimate is qualitative with a **linear** depth up to the sharp proportion.

The new issue is to control paths on the boundary of the grade bins in an arbitrarily thin progression. An error measured under the actual unconditional strict law would be insufficient. We use the freedom to prescribe **a second short string of trits in the common integer base**, independently of the short binary part used for the merging estimate. Together with the position within its cell this supplies an entire final binary interval, precisely where the precritical law within a cell runs out.

[F]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[L]: https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md
[M]: https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md
[G]: https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/SUBGAUSSIAN_GRADE_SCAN.md

## 1. Statement

Let $\gamma=\log_2 3,\ \mu=1-\gamma/2$. At any $y\in\mathbb Z_3$ let $U_y(n,q,I)$ sum $1/R=3^q2^{-n}$ over legal n-bit words v of grade q, strict at every nonempty prefix, whose first a bits are I. Write $U_y(n,q,I;z,M)$ for the same sum restricted to $y_v\equiv z\bmod M$ with $M=3^l$. Strictness means $22i-35Q_i(v)>0$. In particular these are the **raw** masses, with no continuation factor. Uniformly in the address, all $0\le a\le n$, all residues z, and the indicated grades and moduli, for fixed $\epsilon,C>0$,
$$
 \begin{split}
    |q-n/2|&\le C\sqrt n,\qquad \log_2 M\le\mu(n-a)-\epsilon n\\
    &\Longrightarrow\quad
    \boxed{\displaystyle
       \sum_{I\in\{0,1\}^a}
         \big|M U_y(n,q,I;z,M)-U_y(n,q,I)\big|=o(n^{-1/2}).}       \tag{1}
 \end{split}
$$
Thus with $a=0$, for every unit y the **number** of words in that single class is
$$
             (1+o(1))\,\frac{\binom nq}{3^{q+l}}\Lambda(y).          \tag{2}
$$
Indeed the strict row total is $\Lambda(y)2^{-n}\binom nq+O(1/n)$ by the summable-error convolution in BLOCKLAW (3) and the binomial difference bound, and $\Lambda(y)\gg1$. For $a=0$ the number of occupied classes divided by M tends to zero if $\log_2 M\ge\mu n+\epsilon n$, simply by cardinality. We do not put the maximum over z **inside** the sum over I in (1).

## 2. The base cells and the bridge from them to the target

Use a sufficiently large positive integer lift of y, freely increasing it as needed. View v forward from $x=y_v$. Write $G_i(x)$ for its forward counts. Then $T^n x=y$ and the final forward score must be strictly larger than all its previous values. Strictness confines all x to an interval of length $O(R)$ near $Ry$ by the intercept bound. Take subsequences so the fractions of all dates and log moduli in the construction have limits. Choose j with $\mu j-\log_2 M\ge c n$ and $n-a-j\ge c n$ for some fixed $c>0$. Write $s=\lim j/n>0$. Choose $h=\lfloor c_1 n\rfloor$ sufficiently small with $d=n-j-h$ and $d-a\ge cn/2$.

For a bin
$$
              k\le G_j(x)<k+\eta\sqrt n
$$
where rounding the upper endpoint by at most one is harmless, put
$$
               L=2^j3^{-k},\qquad B=\lfloor x/L\rfloor=2^h w+b,
                          \quad 0\le b<2^h .
$$
We use $|k-j/2|\le 2n^{3/5}$, widths $\eta\le1$ fixed and bins forming a disjoint partition. A cell for B contains $(1+o(1))L/M$ integers of the chosen class, with exponentially small relative rounding error. In this cell write $x=L(B+\theta)$, $0\le\theta<1$. Subject to the bin and intercept at j at most $2^{n^{1/3}}$, the possible states at j are among
$$
     3^e B+c',\quad 0\le e\le\eta\sqrt n+2,\quad
            0\le c'\le3^{\eta\sqrt n+2}+2^{n^{1/3}}+1 .
$$
At $j+h$ this family has labels $(k+g,3^g w+b')$ in a list $\mathcal A(b)$ independent of w. The reference is the label obtained from $e=c'=0$, so its g is $G_h(b)$. As in JOINT_WINDOW (9),
$$
      2^{-h}\sum_b(|\mathcal A(b)|-1)\ll_{c_1}\eta+o(1).           \tag{3}
$$

For a label write $q'=q-k-g$, $R'=2^d3^{-q'}$. For each $D\le c_2 n$, with $c_2$ fixed sufficiently small, **additionally** prescribe $B\bmod3^D$. This fixes w modulo $3^D$. The count of w with the required remaining strict row into y and prefix I, as a vector over I, is
$$
       \frac{R'}{3^{g+D}}\big(U_y(d,q',I)+e_I\big),\qquad
                        \sum_I |e_I|\ll n^{-8}.                   \tag{4}
$$
Here $|q'-d/2|\le h/2+O(n^{3/5})$, so the remaining score is bounded below by a positive multiple of d and $\log_2 R'\asymp d$ for small $c_1$. Apply exactly JOINT_WINDOW (10), now using modulus $3^{g+D}$ and LP at power ten. Explicitly choose a piece exponent $\beta>0$ with $\beta n$ less than $\log_2 R'$ and both $(\beta n+1)/4<d-a$ and $22(\beta n+1)/4<22d-35q'$ with linear margins. Then take $c_1,c_2$ so small that $\gamma(c_1+c_2)<\beta c_{10}/2$ with the LP exponent $c_{10}$. The strict row totals in (4) are $O(n^{-1/2})$ uniformly even on the stated wider range by the summable-error binomial convolution. All sources counted there are allowed to determine a cell, with y lifted large enough for positivity. Only the strict row **after** $j+h$ is being tested in (4).

The conversion from a cell fraction to the mass scaled by M is exact apart from rounding,
$$
                 \frac M R\,\frac L M\,\frac{R'}{3^{g+D}}
                           =2^{-h}3^{-D}.                         \tag{5}
$$
In particular a uniform bound P on the fraction inside each cell of a set of candidate x gives total contribution $O(P/\sqrt n)$ per bin using (3)–(5). The same holds when the bound depends on $B\bmod 3^D$ and **averages** to P over these trits, uniformly in b, taking the supremum in the other digits of B **before** averaging. Errors from (4) are $O(n^{-8})$ per bin. No assumption that the actual x is random conditional on hitting y is used.

## 3. Initial control and the last short interval

Here are the concentration details for this use of (5).

**A precritical bound.** Use a class modulo M on any interval of log width $W\asymp n$. Suppose a horizon $j_0\asymp n$ has both $W-\mu j_0$ and $W-\log_2 M$ bounded below by fixed positive multiples of n. For the actual forward process through $j_0$,
$$
 \Pr\{\max_{i\le j_0}|G_i-i/2|>A\sqrt n\}
          \ll e^{-c' A^2}+O_P(n^{-P})\quad(1\le A\le n^{1/8}),     \tag{6}
$$
and all affine intercepts there are polynomially bounded with error $O_P(n^{-P})$ for any specified P, increasing the polynomial accordingly. Constants may depend on the margins.

To verify this, partition the time into finitely many pieces of fixed positive limiting lengths small enough for the one-interval grid of FLOW §2. That proof by the Subspace Theorem and Fejér smoothing gives **exponentially small** cell errors for these fixed margins, also with $O(n^{5/8})$ extra grades and fractional trits in place of $O(\sqrt n)$, since the changes in all exponents are $o(n)$. Alternatively use its one panel at a time and the sequential criterion for uniformity. At a positive cut l the prospective starts $\lfloor 3^g2^{-l}x\rfloor+c'$ for grades g in a panel of width $\sqrt n$ are simultaneously a rectangular family with common Haar binary base, after fixing the fractional trits. The extra offsets from those trits are $O(3^{\sqrt n+1})$. For a polynomial initial offset the residual estimate of FLOW (6) propagates a polynomial through the piece with any prescribed power error by its half-moment bound and a polynomial union over actual candidate integer offsets and grades. Use the two extreme fractional endpoints there. The actual offset at the next cut is nonnegative and within the new bound. The first piece uses only the fair binary prefix by complete periods. To exit the band in (6), some piece must have centered increment larger than $A\sqrt n$ divided by the number of pieces, prior cuts still in the band. Cover that band by $O(1+A)$ panels. On each use the [subgaussian scan][G] with piece length comparable to n, absorbing this linear factor into the exponential. Taking the widest band also proves the residual assertion. These arguments apply to moving intervals and translations.

First use (6) on the whole candidate interval of length $\asymp R$ through j, since $\log_2 R=\mu n+O(\sqrt n)$. We can discard **before testing the hit** all paths leaving $|G_i-i/2|\le n^{3/5}$ or having superpolynomial intercept in the stated sense through j. Their scaled mass is $O(n^{-6})$, taking P large. Thus all remaining upper bounds use only the displayed bins and label families.

Now take $H=\lfloor\sigma n\rfloor$ with $\sigma>0$ sufficiently small, $i=j-H$. On each B-cell (6) applies through i since $\log_2 L=\mu j+O(n^{3/5})$. The constants in (6) here can depend on $\sigma$. Moreover by FLOW
$$
        (G_i-i/2)/\sqrt n\ \Rightarrow\ N(0,(s-\sigma)/4)          \tag{7}
$$
uniformly on the cells, since i is strictly precritical there.

**Restoring the final H steps.** For a panel of prospective initial grades at i of width at most $\sqrt H$, with least grade $g_0=i/2+O(n^{3/5})$, use the prospective real base $X=3^{g_0}2^{-i}x$. Exactly
$$
               \frac{X}{2^H}=\frac{B+\theta}{3^D},\qquad D=k-g_0.
                                                                         \tag{8}
$$
Here $D=H/2+O(n^{3/5})$ is positive and within the limit of (4) for small $\sigma$. In each cell $\theta$ has a shifted mesh of step $M/L\le2^{-c n+o(n)}$. For a fixed $B\bmod 3^D$, replace this mesh by continuous uniform $\theta$ for the purpose of reading $\lfloor X\rfloor\bmod2^H$ and $\lceil\sqrt H\rceil+2$ fractional trits. The error is exponentially small **uniformly over the other digits of B**, since at most $2^{H+\gamma(\sqrt H+3)}+2$ intervals are tested and $\sigma<c/2$. The motion of the integer part by multiples of $2^H$ does not affect the record. Averaging over the independent choice of the $3^D$ residues in (4), the right side of (8) modulo one is now exactly uniform on the circle. Hence the averaged bad fractions for the whole panel obey the [grade scan][G] through all H steps with its original constants, for all polynomial offsets. The same is true for the residual estimate of FLOW §3. No conditional independence between the actual earlier history and this panel is assumed. We use the scan for **all** arms in the panel.

## 4. Discarding the distant bins

First take a **fixed** small $\sigma_0$ allowed in §3 and group the bins outside $|G_j-j/2|\le A\sqrt n$ in bands of width $\sqrt n$, independently of the central bin width that will be used below. For a band at distance $u\sqrt n$ or more from the center, $u\ge2$, either the earlier deviation at $i=j-\lfloor\sigma_0 n\rfloor$ exceeds $u\sqrt n/2$ or the increment on the final H steps deviates by at least $u\sqrt n/2$. In the first case the per-cell bound (6) is $O(e^{-c'u^2}+n^{-10})$. In the second, cover the remaining possibilities at i by $O_{\sigma_0}(1+u)$ panels of width $\sqrt H$. Use (8) on each and the subgaussian scan. The polynomial starting offsets here are guaranteed by the whole-interval trimming. Equations (3)–(5) therefore give at most
$$
                  O_{\sigma_0}\left(\frac{e^{-c''u^2}+n^{-8}}{\sqrt n}
                                       +n^{-8}\right)
$$
scaled mass per such band, decreasing $c''$ if necessary. Summing, the tails cost $o_{A\to\infty}(1)/\sqrt n+o(n^{-1/2})$. One may always partition the distant bands starting at the exact endpoints of the central range. Importantly the constants used to choose A do not depend on the finer bins or on the smaller backoff to come.

## 5. Comparison in the central bins

Fix A large. Use bins of width $\eta\sqrt n$ in the central range, with $O_A(1/\eta)$ bins. Cover a slightly larger range if needed. Write $v=(k-j/2)/\sqrt n$ for a lower endpoint. In each bin use a new, smaller fixed $\sigma>0$. Define
$$
         p_v=\Pr\{N(0,s/4)\in[v,v+\eta)\}.
$$
We show that the sum of the central contributions to the left row $M U_y(n,q,I;z,M)$ is approximated in sum norm over I by
$$
 \boxed{\qquad \sum_{v} p_v\,2^{-h}\sum_{b=0}^{2^h-1}
                   U_y(d,q-k-G_h(b),I).\qquad}                     \tag{9}
$$
This expression is independent of the modulus and the selected class. The binning and dates are chosen **identically** when using the progression of step 1.

Here are the error bounds. In each bin consider the earlier centered grade in (7), and its membership in the enlarged or contracted interval with endpoints moved out or in by $\rho$, with $0<\rho<\eta/4$. On each B-cell both fractions differ from $p_v$ by at most $O_{A,s}(\rho+\sigma)+o(1)$ by (7). If the last H steps have centered displacement at most $\rho\sqrt n/2$, the actual bin is bracketed by these two tests for large n. The factors from the additional conditions can be bounded on the scale of (5) as follows.

* By (7) on every cell, the fraction with earlier normalized grade outside $[-A',A']$ is bounded by a Gaussian tail plus $o(1)$ for any fixed $A'>A+2$. Take $A'$ large after choosing $\eta,\rho$. Also discard earlier paths with intercept above a sufficiently large fixed power of n or count leaving a band of radius $n^{3/5}$ before i, by (6) inside the cell.
* Cover $[-A'\sqrt n,A'\sqrt n]$ about $i/2$ by $O(1+A'/\sqrt\sigma)$ panels as in (8). The error for a maximum centered displacement larger than $\rho\sqrt n/2$ on those H dates, averaged as specified in (5), is
$$
           O\big((1+A'/\sqrt\sigma)e^{-c_3\rho^2/\sigma}\big)+o(1)
$$
for sufficiently small $\sigma$, with absolute constants (fixed panel size in units of $\sqrt H$). Also discard the residual failures in §3 on the same panels. Outside them (5) of JOINT_WINDOW with the new bound $2^{n^{1/3}}$ holds at j. In these uses the supremum for each residue is taken only on the **panel event**, which is read by the finite record in (8) as in FLOW §3. We do not take it on any adaptively selected earlier history.
* For an upper bound include all labels of (3), and for a lower bound use only b with a single label. For this lower bound, any counted cell whose reference label supplies the strict d-word has the required final hit, total count and prefix for **every** x passing the contracted test and the good conditions above. Strictness for the preceding forward steps follows since their score through j is at most $4.5j+O(n^{3/5}+\rho\sqrt n)$, at most $22h$ is added before the remaining d-word, and $22n-35q=4.5n+O_C(\sqrt n)$. Choose $c_1$ small compared to the margin $(n-j)/n$. On the remaining d-word the final strict maximum is part of (4). Distinct bins count disjoint actual x in this lower bound because the contracted test ensures membership in the actual bin.

Thus, compared with using the reference label everywhere, the additional or omitted labels cost $O_{c_1}(\eta)p_v/\sqrt n+o(n^{-1/2})$ per bin, plus the trimming errors just described on the $1/\sqrt n$ scale. This uses (3), the uniform row total in (4) and (5). In the lower bound one subtracts at most the reference contribution from each b with more than one label, also covered by (3). Every estimate is valid for the **sum** of the nonnegative error allowances over I, including the absolute LP errors. It follows that the sum norm error times $\sqrt n$ in (9) can be made arbitrarily small. First choose A to control §4, then shrink $\eta$ for the label term since $\sum p_v\le1$. Next choose $\rho$, then $A'$, then $\sigma$ for the remaining per-bin errors, then let n grow. No uniformity in a vanishing time margin was used.

The proof applies also to step one with precisely the same choices. Subtract the two approximations to (9) and use §4. This proves (1). The argument used only fixed positive margins at each stage and is uniform by taking subsequences.

## 6. Two boundaries

For $a=0$, (2) in particular supplies an actual central strict path at every trit unit with any prescribed terminal string of length $l<(\mu/\gamma)n$ by a fixed margin. At $n=2q$ the available number of trits per odd step is $2/\gamma-1=0.261859\ldots$. This concerns exact raw counts and includes exponentially small target proportions. There is no assertion of prescribed parity bits for a **fixed** forward start. There remain exponentially many prospective sources per class in the interior of the range.

[local_window_check.py](local_window_check.py) checks the independent trit lift in (4), the scale cancellation and the circle identity (8), including negative offsets in the base representation.

