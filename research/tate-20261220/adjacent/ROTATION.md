# A finite test on adjacent translates, with both clocks free

**PROPOSED, source-qualified.** The lower bound uses [PR 239, LAW (2)][law] and its assumptions. The upper bound uses the pair estimate in [PR 248][pair]. The rotation inequality is elementary. A proof of the required little-oh saving is **open**.

## 1. The experiment

Use shortcut $T(z)=z/2$ for even $z$ and $(3z+1)/2$ for odd $z$ on positive rationals with odd denominator, by parity of the numerator. At an odd input write $S(z)=(3z+1)/2^{v_2(3z+1)}$. Set $D=3^n$, $n\ge1$. Define $X(u)=a/D$, where $a$ is the unique odd representative in $(0,2D)$ of a unit $u$ modulo $D$. For uniform $u$ and an independent uniform $r\in\{0,1,2,3\}$ put $x=X(u)+2r$. Thus x runs uniformly over odd unit numerators below $8D$ divided by D.

Run both $x,x+2$ through n odd returns. Both land at odd positive integers, since the numerator step at depth $l>0$ is $a\mapsto\operatorname{odd}(a+3^{l-1})$ at depth $l-1$. For any nonnegative integer budget b measure
$$
 M_n(b)=\Pr\!\left[
  \{S^{n+i}x:0\le i\le b\}\cap
  \{S^{n+j}(x+2):0\le j\le b\}=\varnothing
 \right].
$$
The two dates need not agree. The original proposed test is $M_n(n)$. Even $b=\infty$ is allowed in lower bounds.

Let $\pi_*$ be the limiting law of $S^n X(u)$ in [LAW][law]. Label the ordinary positive odd inputs by their component, where two inputs are equivalent if they ever meet under S with free clocks. Put $w_C=\pi_*(C)$, $B=1-\sum_C w_C^2$. Let p be the $\pi_*$-mass of failure to reach 1. Under the indicated inputs, for **every** choice of $b_n$,
$$
 \boxed{\quad
 0\le\frac{2p(1-p)}{2\sqrt{2\pi}}
 \le\frac{B}{2\sqrt{2\pi}}
 \le\liminf_n\sqrt n\,M_n(b_n)
 \le\limsup_n\sqrt n\,M_n(b_n)<\infty .\quad}                       \tag{1}
$$
If any positive integer fails, $p(1-p)>0$ by [LAW §1][law]. Consequently a subsequence saving even an arbitrarily slowly growing factor at the inverse square root scale suffices for **both** cycles and escape. At infinite budget the vanishing is also necessary. At finite budgets a late success may contribute. [Window](WINDOW.md) proves the converse even for an arbitrarily slowly diverging finite budget, under the specified inputs.

## 2. A finite rotation inequality

For any labels f on the positive odd integers with $f(Sy)=f(y)$, put $H(u)=f(S^n X(u))$. For every integer $j\ge0$,
$$
             \Pr[H(u)\ne H(4^j u)]\le 4j M_n(b).                    \tag{2}
$$
Indeed, $4X(u)+1$ and $X(u)$ have the very same first odd return. Also
$$
                4X(u)+1=X(4u)+2h,\qquad 0\le h\le4 .
$$
The left side lies between 1 and 9 and the two odd numerators agree modulo D. Along the chain from $X(4u)$ to $X(4u)+2h$ a change in f after landing requires at least one failed comparison, at any budget. Sum over all four possible links, even the unused ones. Multiplication by 4 permutes the units, giving the bound at $j=1$. Telescope over j changes of address. In fact (2) holds for *any* labels of the landings that agree on pairs certified by that budget, including at budget zero with the identity label.

Apply (2) to component labels with $j=\lfloor c\sqrt n\rfloor$ for fixed $c>0$. By the total variation statement in LAW the left side tends to $B\operatorname{erf}(c/\sqrt2)$. Indeed the exponent of **two** is $2j$. Divide by $4c$ and then let c decrease to zero, giving $B/(2\sqrt{2\pi})$. This uses no rate in the limiting law. The inequality $B\ge 2p(1-p)$ follows by merging all failing labels. At $b=0$ one can instead use $B=1-\sum_y\pi_*(y)^2>0$ for the identity label. For positivity, the unrestricted law has positive mass on each odd integer and the restricted law has positive mass on each odd multiple of three by $\pi_*=\tfrac32\pi-\tfrac12 S_*\pi$. Thus an argument ending at the first integer landing cannot deliver the saving even under full convergence.

## 3. Upper bound up to the integer boundary

After the common first odd departure, the two shortcut states are $z=(3x+1)/2$ and $z+3$. For the next $n-1$ shortcuts, the low $n-1$ bits of z are uniform up to $O(2^n/3^n)$ in total variation. Indeed initial odd numerators in a fixed odd residue modulo $2^n$ have their allowed count up to $O(1)$ by excluding multiples of three. The first step removes the fixed bit and has odd remaining slope. Agreement of states and counts for such a translated pair is determined by the bits read, since the common unread contribution cancels at a count tie. Apply [Pair (P)][pair] with initial count gap zero and displacement three. The exception is $O(n^{-1/2})$.

If the pair synchronizes by shortcut date n, at most n odd departures have been used. Continuing together gives equal integer landings, including when the final halving run has not finished. This proves the last bound in (1) simultaneously for all budgets. In the other direction this early sufficient event does **not** test all possible late mergers.

## 4. What is left

For an invariant label the contribution after the integer boundary is the essential issue. A generic trit mixing estimate, equally valid for indicators of the exact landing, would encounter the positive lower bound at $b=0$. Also a bound $o(1)$ on errors in a limit law for two individual arms need not be $o(1/\sqrt n)$. In (2) no such error is summed over the links.

[law]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/angle/LAW.md
[pair]: https://github.com/GettysburgResearch/collatz/blob/4968953493a9005fb31779d90ebee0fc37fb428e/research/complexity-20261220/logspace_audit/PAIR.md

## 5. Formal scope

[Rotation.lean](Rotation.lean) checks the finite inequality (2) on the actual odd numerator grid. The theorem `rotation` uses an arbitrary label with the lift identity and an edge charge dominating a label change. The specialization `adjacent_bound` defines the odd-part and landing recursions and the free-clock meeting predicate, and proves the unnormalized inequality for every invariant label and finite budget. The harmless extension to zero uses $S(0)=1$ in the formal definition. On positive odds it is the usual return. Theorems use $n+1$ for the positive depth. The sum of the four charges over the short grid is the unnormalized count over the long grid by translation. The asymptotic argument and the cited inputs are written mathematics only.
