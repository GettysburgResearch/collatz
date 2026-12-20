# A single clock for testing all incoming intercept competitors

**PROPOSED.** This elementary test links [PR 251, Winner pairs][wp], [PR 248, Product][prod] and [PR 249, Clocks][cl]. It applies at every positive odd depth, without an initial run assumption. [PR 248, Signed][signed] gives a different short test after a sufficiently long odd run. We use the unrestricted test in [Slope](SLOPE.md) to force agreement between two optimizers.

Use $T(2x)=x,\ T(2x+1)=3x+2$, and let $Q_t$ count odd departures through t steps. On odd inputs let $S$ be the next odd return, $a(x)=v_2(3x+1)$ and $A_l$ the total of the first l gaps. A unit is an integer prime to three, with parity specified separately. Compare only positive launches.

For an odd unit x fix $l\ge1$, $A=A_l(x)$ and $v=S^l x$. The winner among odd units z with $S^l z=v$ minimizes $z/2^{A_l(z)}$. Equivalently it maximizes the intercept $v-3^l z/2^{A_l(z)}$. There are no ties between distinct odd launches.

## 1. The synchronized test

The launch x **loses** if and only if there is a unit w, even allowed, with
$$
       \boxed{\quad T^A w=T^A x,\qquad j=l-Q_A(w)\ge0,\qquad
                                  w<3^j x .\quad}                 \tag{1}
$$
One may always take $j<l$. This is a finite comparison using just the actual shortcut clock A. There is no search over possible arrival dates of a competitor. It need not be the fastest implementation, since [Winner pairs][wp] gives a polynomial-time algorithm for a specified endpoint.

**Proof.** If z is better at clock $B\le A$, use $w=2^{A-B}z$. The extra steps are initial halvings and $j=0$. If $B=A+k$ with $k>0$, take $w=T^k z$ and $j=Q_k(z)\ge1$. Write $z=2^k x-e$ with $e>0$. Using the same integer shortcut also on negatives,
$$
                  w=3^j x+T^k(-e)<3^j x .
$$
Indeed congruence modulo $2^k$ forces the same k parities, so the input difference is multiplied by $3^j/2^k$. Both shortcut branches preserve strict negativity on negative integers. A unit stays a unit. If $j=l$, all A remaining steps would be even, giving $w=2^A v>3^l x$ by the positive intercept, a contradiction.

Conversely at $j=0$ strip the initial factors of two of w. All are used by date A, since v is odd and the count is positive. One gets an odd unit with normalized launch $w/2^A<x/2^A$. For $j>0$ prepend j successive one-odd-departure segments to w. For every positive unit y there is $1\le b\le4$ such that $u=(2^b y-1)/3$ is a positive odd unit, by the six residues modulo nine. Then $T^b u=y$ with exactly one odd departure, including when y is even. The new z has $T^k z=w$ in some $j\le k\le4j$ and $Q_k(z)=j$. Hence $3^j z<2^k w<2^k3^j x$. Since the final endpoint v is odd, $S^l z=v$ at clock $A+k$, and z strictly improves on x.

**Example.** At $l=2$ the launch 19 uses four shortcuts to reach 11. It has the shortest clock and is least at that clock. But $w=56=3\cdot19-1$ reaches 11 in four shortcuts with one odd departure. Prepending one step gives 37 and $37/32<19/16$.

The criterion for **permanent** loss can use any common date t in (1), with $j=Q_t(x)-Q_t(w)$. Extend a meeting to the next odd state (and beyond if needed for a positive count). This preserves j and the launch inequality. In particular it suffices to study
$$
   T^t x=T^t w,\qquad 3^{Q_t(w)} w <3^{Q_t(x)}x,\qquad
                                 Q_t(w)\le Q_t(x).
$$
The extra inequality on counts matters. The result turns the permanent-pair test of PR 251 into a synchronous collision question. It leaves t unbounded.

## 2. Corrected heights and two different objectives

For an escaping component use only odd units in each equal-odd-depth phase i, numbered so S advances i by one. As in [Incoming §4][in], put
$$
   H(x)=x\prod_{t\ge0}(1+1/(3S^t x)),\quad h_i=\min_{x\in C_i}H(x),
   \quad D(x)=1-x/H(x).
$$
The minimum exists. Within a phase the heights differ by powers of two. For any common depth l ending at v,
$$
                    H(x)=2^{A_l(x)} H(v)/3^l .
$$
Thus the least launch m attaining $h_i$ wins at **shortest clock, then smallest launch** for every future endpoint of its own path. The reverse holds by comparing with every fixed member of the phase after meeting. The permanent intercept winner $z_i$ instead minimizes $x/H(x)$ and may a priori have $H(z_i)=2^{k_i}h_i$ with $k_i>0$. This is why the deficit $j>0$ in (1) matters even at a minimum. See Slope for a regime where it cannot give a win.

[wp]: https://github.com/GettysburgResearch/collatz/blob/ec2fe24dcfd3870ef579f813bc02d95d527fbae0/research/inverse-circuits-20261220/Collatz-Winner-Pairs.md
[prod]: https://github.com/GettysburgResearch/collatz/blob/53e2364c888d9e88967a981e0a744b37adb21180/research/complexity-20261220/incoming/PRODUCT.md
[cl]: https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/CLOCKS.md
[in]: https://github.com/GettysburgResearch/collatz/blob/53e2364c888d9e88967a981e0a744b37adb21180/research/complexity-20261220/incoming/README.md
[signed]: https://github.com/GettysburgResearch/collatz/blob/53e2364c888d9e88967a981e0a744b37adb21180/research/complexity-20261220/incoming/SIGNED.md

## 3. Formal scope

[Align.lean](Align.lean) proves **IncomingClock.aligned** over the natural numbers. Its E and Q are the shortcut iterate and odd count. It uses B and z as existential variables, with odd unit z and the strict comparison cross-multiplied over the naturals. It proves both directions of (1) for every A with positive odd count, even allowing an arbitrary endpoint. At an odd endpoint of an odd start this is exactly the test above, by grouping each odd step with the following halvings. The formal proof of the strict shift uses an inequality on nonnegative integers in place of the negative extension. The auxiliary theorem **prepend** checks the bound of four shortcuts per prepended odd departure. The slope argument and the existence of permanent phase winners are separate written inputs. Use Lean 4.24.0 and the mathlib revision specified in [Checks](../adjacent/CHECKS.md).
