# Finite shifts of prime-additive heights cannot prove ordinary descent

**PROPOSED written theorem.** Write `S(x)=(3x+1)/2^e` for the next odd Collatz value, where `e=v2(3x+1)`. Take a finite set of integer shifts J, and for each h in J a real completely additive function f_h on positive integers. Suppose

    f_h(p) = c_h log p + o(log p) as p ranges over the primes.

The coefficients at any finite number of primes are arbitrary. Fix a modulus m and any real function b of the residue modulo m. On large positive odd x coprime to three consider

    V(x) = b(x mod m) + sum_{h in J} f_h(x+h).

If V(S(x)) ≤ V(x) whenever x and S(x) exceed a fixed floor, then **V is constant on all sufficiently large positive odd integers coprime to three**. This excludes a common candidate for ruling out every nontrivial cycle, even when strict decrease is sought on very few edges and the score assigns arbitrary prime weights at 2 and 3. The theorem assumes an inequality on every high physical edge. Adaptive stopping times, unbounded dictionaries of shifts and prime weights without the displayed regularity require other arguments.

Already if the inequality is required only on edges with e in {1,2}, it forces

    f_h(p) = c_h log p  for every h in J and every prime p ≥ 5.

The last statement also holds if b is any bounded function of x. For the all-edge theorem with any such bounded b, V is bounded on its stated domain. The proof below gives the additional constant conclusion for a residue correction.

## 1. Forcing a chosen prime on actual integer edges

Write u_h(p)=f_h(p)−c_h log p. Extend the array of weights to rational centers by U_p(r)=u_h(p) if r=−h for h in J, and zero elsewhere. Write L_e(r)=(3r+1)/2^e, regarded here as a rational affine map.

For a fixed prime p≥5 and either e=1 or e=2, we show

    U_p(L_e(r)) ≤ U_p(r)                                           (1)

at every r in the union of the supports of the two sides. These rational r have denominators dividing three. Choose x in a positive integer progression on which x is odd, is a ternary unit, has v2(3x+1)=e, and v_p(x−r)=k. These conditions are compatible by CRT for every k. Freeze all the valuations at 2 and 3 of the finitely many shifted source and target forms by fixing enough additional binary and ternary digits. Each constraint can be realized in the original open local class by avoiding finitely many individual roots. At p, as k grows, every shifted valuation other than one with its root exactly at r is eventually independent of k. At a root the coefficient of k in the difference of the scores is precisely the left side of (1) minus the right side. The contribution from the ordinary logarithms stays bounded, since each shifted target/source ratio tends to 3/2^e. The bounded correction also costs a fixed amount.

For completeness the other primes cannot mask this test even for unbounded sublogarithmic weights. For fixed k parametrize the progression by x=Mt+d, with M supported on 2,3,p and t≤X. All shifted source and target forms are positive linear forms eventually and have leading coefficients coprime to every prime l outside those three. For each l^j≤CX their counts of divisibility by l^j differ by at most two. Here C is fixed once the progression is fixed and bounds all forms divided by X, up to enlarging it at the first index. The total absolute error in the difference of the mean residual weights for a given shift is at most

    (2/X) sum_{l^j≤CX} |u_h(l)| = o(1).

For j=1 use u_h(l)=o(log l) and the elementary Chebyshev bound sum_{l≤Y} log l = O(Y). The higher powers contribute O(sqrt(Y) log Y) with Y=CX. Taking X to infinity for each fixed k, then k to infinity, proves (1). The constant C may depend on k; the order of limits is essential.

Outside the two finite supports (1) is automatic. Summing over all rational r gives equality, since L_e permutes the rationals. A finite nonempty orbit of L_e can contain only its fixed point. These points for e=1,2 are −1 and 1, respectively. Hence U_p vanishes everywhere for each p≥5. This proves the binary-edge assertion.

## 2. The primes three and two for unrestricted edges

The preceding argument leaves only ordinary logarithms, the two sets of local prime weights and the bounded correction. At three take any rational ternary unit r. For each e≥1, test positive integer inputs approaching r to exact order k at three, and freeze the finitely many binary valuations at both ends in the open class specifying e. At the target the valuation relative to L_e(r) is k+1. Comparing the coefficients of k gives (1) for p=3. Each r has infinitely many distinct L_e(r) because 3r+1≠0. Finite support therefore gives U_3(r)≥0. Conversely each rational ternary unit z has infinitely many distinct predecessors (2^e z−1)/3 that are ternary units. For instance, as e varies, 2^e traverses all six units modulo nine, and two of them give v3(2^e z−1)=1. Thus U_3(z)≤0 as well. The remaining centers divisible by three contribute zero on the domain.

At two take an odd rational r with odd denominator and 3r+1≠0, now with e=v2(3r+1). A high positive odd source x with v2(x−r)=k>e has this same e, and its target has valuation k−e relative to L_e(r). Choose x ternary-unit by CRT. This gives (1) for p=2 along the uniquely legal edge. Every odd rational z with odd denominator has infinitely many distinct odd dyadic-unit predecessors (2^e z−1)/3. Therefore U_2(z)≤0. Only odd integer centers can have nonzero weight on our domain. If such a center has negative weight, its odd successor is an integer and has negative weight by (1). A negative-weight orbit must consequently enter a finite signed integer cycle of negative-weight centers, since the support is finite. The weights are equal on that cycle.

## 3. Long physical copies at signed centers

Let C_0=sum_h c_h. At a signed integer cycle center r of odd period t and total exponent A, take arbitrarily large positive ordinary x with v2(x−r) greater than kA by an arbitrarily large fixed additive margin. Impose x coprime to three independently. Its next k copies of the cycle word are legal: at each step the dyadic valuation of the difference drops by the native exponent, and the multiplier 3 is odd. The endpoint is exactly

    y = r + (3^t/2^A)^k (x−r).

For each fixed k, choose x arbitrarily large so that all its intermediate sites exceed the floor. Every other binary center has the same valuation at x and y if the margin exceeds all the fixed pairwise center valuations. Summing the physical inequalities on this path and taking x to infinity gives

    k [ C_0 log(3^t/2^A) − A U_2(r) ] ≤ 2 sup |b|.                (2)

The center −1 is fixed at exponent one; center 1 is fixed at exponent two. Their weights are both nonpositive, including zero if absent. Applying (2) at −1 excludes C_0>0, and applying it at 1 excludes C_0<0. With C_0=0 any negative weight on any signed cycle contradicts (2). The preceding forward implication now eliminates every negative weight. At even integer centers the binary valuation is zero on odd x. This proves that the score is the bounded correction plus the ordinary logarithmic function F(x)=sum_h c_h log(x+h), where C_0=0. In particular it is bounded at infinity.

## 4. Finite residue corrections

The derivative F'(x)=sum_h c_h/(x+h) is rational. Unless identically zero its sign is fixed and strict eventually. For e=1 use arbitrarily large x=−1+2m q and S(x)=−1+3m q, with q even and divisible by three, to get a strictly increasing physical edge within one residue modulo m and with both values odd ternary units. For e=2 use x=1+4m q and S(x)=1+3m q with the same conditions, to get a strictly decreasing one. These two families contradict either eventual strict sign. Thus F is constant.

To see that b itself is constant on the domain, write m=2^a 3^d m_0 with gcd(m_0,6)=1. Any two represented odd ternary-unit classes can be joined by a high positive ordinary odd-step path. Here are all three congruence requirements. First choose a prefix from a positive odd representative of the source class, with total binary exponent at least a. Any odd source following that prefix agrees with this representative modulo 2^a, by the stepwise parity congruence. Next take a positive odd ternary-unit representative of the target and choose d successive odd predecessors that are themselves ternary units, using the order-six observation modulo nine as above. Reverse this list to give a suffix. Its d forward numerators always multiply differences by 3^d, with only binary units in the denominator, so it fixes the terminal ternary class independently of its input class.

All odd step maps are affine permutations modulo m_0. The maps L_1,L_2 alone generate a transitive group. Indeed L_1 L_2^(-1) is doubling, and composing doubling and L_1 in opposite orders gives maps differing by the unit translation 1/2. Their quotient is that translation up to sign. Since the permutation group is finite, inverses can be implemented by positive words. Insert a word taking the given source residue after the prefix to the required target residue before the suffix. Finally impose the binary codelength of the entire concatenation and the target's terminal binary digits by solving the odd-step equations in reverse modulo powers of two. Each inverse L_e^(-1)(z)=(2^e z−1)/3 is a dyadic integer for odd z and produces exactly the specified e. Taking the initial binary precision to be the sum of the exponents plus max(a,1) suffices. CRT now simultaneously imposes the source residues at three and m_0. When d=0 choose an initial unit modulo three independently. The positive source may be arbitrarily large, so the entire fixed word lies above the floor. This proves reachability in both directions, and edgewise monotonicity gives equal b values.

## A finite all-primes control, and the missing information

All five of the following are literal odd maps with exponents one or two:

    7→11,    121→91,    209→157,    403→605,    785→589.

Their five distinct sources and five distinct targets are disjoint. The products of the two lists agree, so every prime valuation balances exactly. Cancelling the factors uses 121=11^2, 209=11·19, 403=13·31, 785=5·157, 91=7·13, 605=5·11^2, and 589=19·31. This illustrates which information a multiplicative balance loses: no displayed target is even a source.

For unshifted scores on all ordinary odd edges and with no floor, a different, stronger result for unrestricted prime weights follows by projecting Applegate and Lagarias's classification of the wild semigroup to odd parts. Their generators are the physical shortcut ratios T(n)/n; every rational with 3-free numerator and denominator and its inverse belong to the semigroup. Stripping powers of two projects those generators to the odd-step ratios or one. A nonpositive completely additive score on all these generators has to vanish on the whole unit group. The shifted theorem above uses only its own elementary argument and allows an arbitrary finite floor. [Applegate and Lagarias, The 3x+1 Semigroup, Theorem 1.1](https://arxiv.org/abs/math/0411140)

No cycle is excluded by this obstruction. Ordered matching of each actual endpoint with the next source remains available to a different proof.
