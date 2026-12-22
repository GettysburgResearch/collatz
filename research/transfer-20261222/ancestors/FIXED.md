# A fixed lower integer and a growing binary cube

**PROPOSED.** There is a reduction to approximation of ordinary finite Boolean functions over the binary field. It uses no preceding density or discrepancy conjecture. The only input from Anthropic is for the optional majority and query statements, not the equivalences.

## 1. Two tests

Use $T(2a)=a,\ T(2a+1)=3a+2$. Fix any integer $m\ge32$. For $t=\lfloor n/20\rfloor$, $v$ uniform in $[2^n,2^{n+1})$, put
$$
                         X=m+2^t v .
$$
For large $n$ there are $n$ free literal bits and a fixed lower word of length $t$. There is **no conditioning on ternary digits**. Consider either of the following bits.

* **Ordinary least ancestor** $L_m(v)$. It equals one if no smaller positive start reaches $T^t X$ in at most $2t$ steps. The statements also hold for unlimited incoming time.
* **Two-coordinate first passage** $A_m(v)$. In [Anchor §1](ANCHOR.md) use marks through time $t$ and inverse paths of length at most $2t$. Replace each marked pair by $(T^s m,T^s X)$ for mark $s$. Require ordinary integer inverses on the second coordinate and use the same stopping rules. The bit equals one if there is no hit. This test uses the actual lower integer and its real affine inverses. It is different from ordering ancestors by their size at $X$.

For either test, the mean has a limit $\alpha_m$. The following equivalences concern **existence of one fixed $m$** for the indicated row. They allow the approximating polynomial to vary with $n$ and $m$.

| Test | What is equivalent to $\exists m$ with $\alpha_m>0$? |
|---|---|
| $L_m$ | An escaping positive orbit exists. |
| $A_m$ | An orbit failing to hit 1 exists, including a nontrivial cycle. |

For any $m$ with $\alpha_m>0$, vanishing error over $\mathbb F_2$ is possible at degree $d=d(n)$ **if and only if** $d/\sqrt n\to\infty$. For $\alpha_m=0$ the constant zero suffices. If the indicated orbit in the table does not exist, for each $m$ the corresponding function is identically zero for all large $n$.

Hence, for example, Collatz is equivalent to degree $\lfloor\sqrt n\rfloor$ approximations with vanishing error to $A_m$ for **every fixed** $m\ge32$. The same holds with vanishing error just on an unbounded subsequence for each $m$. There is no proof here of those approximations at this critical scale.

## 2. Why a fixed number of trits suffices at fixed accuracy

In §3 of [Escape](ESCAPE.md) and §1 of [Anchor](ANCHOR.md) also allow $J=0$. The respective limiting no-hit probabilities are
$$
           \alpha_m=1-E_0(m)\quad\hbox{and}\quad\alpha_m=1-P_0(m).
$$
Indeed for Anchor take finite restrictions of the two clocks on the same uniform ternary tape. The event of a hit increases to the countable union. For finite clocks through $t,2t$, legality uses only $U\bmod3^{2t}$. On ordinary lifts the same test uses $U=2^t v$ since $T^s X=T^s m+3^{Q_s(m)}2^{t-s}v$. The change in probability is at most $3^{2t}2^{-n}$. This proves the assertion and shows that a fixed finite pair of clock bounds approximates the actual bit at arbitrarily small fixed error for large $n$.

For Escape, if a prefix multiplier of $m$ ever drops below one, the empty word outranks that prefix, and on large lifts a strict drop is forced at that fixed date. Both probabilities of a loss are then one. Otherwise use [Prefix §§1–3](PREFIX.md) with $r=\lfloor n/4\rfloor$. Except for exponentially small error, an ordinary loss at time $t$ is contained in a finite union of outranking congruence tests on $U=2^t v\bmod3^r$ at that date. On the uniform ternary tape their union is contained in the event defining $E_0(m)$. The probability cost of replacing the tape by these binary samples is at most $3^r2^{-n}$. Conversely **each fixed** finite set of outranking congruence tests, at possibly different dates $s$, implies an actual loss on large lifts. A legal integer rival at $T^s X$ starts at an affine function of $X$ whose slope is below one or whose slope is one with negative shift. The rival follows the common tail to $T^t X$ in $t+O(1)$ steps. Finite subunions approximate $E_0(m)$ from below. This proves convergence and, by the same containment, approximation by a fixed trit table at any fixed error.

On eventually periodic orbits $L_m$ vanishes identically for large $n$ by the negative log multiplier. If $m$ reaches 1 then $A_m$ also vanishes identically eventually by the mark at the first drop. Conversely the distinguished start on an escaping component has $E_J(m)\to0$ by Escape. The minimum of any component outside the one containing 1 has $P_J(m)\to0$ by Anchor. Such starts are at least 32 by the direct small check there. For either test choose a fixed $J$ with hit probability at most $1/2$. Restricting the $J=0$ experiment to $3^J\mid U$ shows $\alpha_m\ge 3^{-J}/2>0$. In fact by [Anchor §3](ANCHOR.md) one can take $J=O(m^H/(1+\log m)^{3/2})$ for these starts.

## 3. Polynomial consequences

Either no-hit set excludes $X\equiv2\bmod3$. For $L_m$ start from $(2X-1)/3$ and follow the common tail. For $A_m$ take the odd inverse of the initial pair $(m,X)$, whose first coordinate drops to $(2m-1)/3$. Thus the positive-density lower bound of [Residue §2](RESIDUE.md) applies whenever $\alpha_m>0$. The matching upper bound by [Trits §4](TRITS.md) follows from the fixed trit approximations just proved.

Using [note 207's every-frequency theorem](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000207-mod-three-correlation-bound/lean/ModThree/Statements.lean), at $d=o(\sqrt n)$ even adaptive degree-$d$ polynomial questions with expected budget $o(n/d^2)$, $d\ge1$, attain at most majority accuracy plus $o(1)$. Indeed for a fixed trit table and each nonconstant character, restriction outside a positive fraction of equal coefficients gives correlation $\exp(-\Omega(n/d^2))$ with any degree-$d$ sign, as in Trits §4. A decision leaf is a product of affine combinations of those signs with total absolute coefficient sum one. Products of signs are again degree-$d$ signs. Sum over at most $2^q$ leaves for a worst-case cap $q=o(n/d^2)$ chosen much larger than the expected budget. Markov's inequality handles truncation. Then increase the fixed trit depth to remove its approximation error. This last paragraph uses the stated external theorem, while the square-root dichotomy above does not.
