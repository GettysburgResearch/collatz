# What survives at the scale of an individual bounded source?

The conditional laws in [Stop](STOP.md) concern a growing threshold $u\le Y^{1/25}$. Here is the opposite regime, squared weights of size $Y^2$. At that scale there is a pointwise classification, although the classification does not tell us if any nonzero masses exist. This argument is elementary and does not assume natural density of any basin.

Use the odd map S and [Ordinary](ORDINARY.md) notation. For an odd start x put
$$
        R_d(x)=\prod_{j<d}\left(1+\frac1{3 S^j x}\right).
$$
For an escaping x the product converges to a finite $R_\infty(x)$ with an absolute upper bound K. Indeed the states are distinct, and [Ordinary (2)](ORDINARY.md) with a single orbit bounds the sum of reciprocal states above B by $O(B^{h-1})$ by dyadic summation, where $h=h_2(\log_3 2)<.95$. A positive deterministic orbit with no repeat tends to infinity.

Group odd escaping starts by their eventual common trajectory, allowing different meeting dates. To each such component E assign the mass
$$
                    a_E=\sum_{x\in E} (x R_\infty(x))^{-2}.
$$
These are finite positive numbers of total sum at most $\pi^2/8$.

## 1. Pointwise classification

At nonperiodic odd y the positive subsequential limits of $G(y)/y^2$ as $y\to\infty$ are **exactly** the distinct $a_E$. Along the forward odd orbit of any fixed escaping source in E the ratio tends to $a_E$. More precisely, for any $\epsilon>0$, outside a finite set, every nonperiodic y with $G(y)/y^2>\epsilon$ lies on one of finitely many escaping trajectories with odd launches at most $\lceil 2/\epsilon\rceil$. If $\epsilon$ differs from all $a_E$, this upper level set agrees up to finitely many states with one forward orbit for each E with $a_E>\epsilon$.

Indeed the exact summand after division by $y^2$ for an arrival $S^d x=y$ is $(xR_d(x))^{-2}$. There is at most one such arrival per source. The launches above M together contribute at most $1/M$. For any fixed finite list of smaller launches, a bounded trajectory cannot reach arbitrarily large y. Along the odd orbit of an escaping launch exactly the launches of its own component eventually contribute, each with the stated limiting summand. Pass to the full sum by the same tail estimate. This proves all assertions, since orbits in the same component coincide after removing finite initial pieces.

## 2. Recovering the multiplicities at finite heights

Fix an integer $Y>1$. At each odd $Y\le y<3Y/2$ count just those terms of $G(y)/y^2$ with $d\ge1$ and with every earlier odd state strictly below Y. Denote the result by $b_Y(y)$. The interval contains all possible first crossings from below since $Sx\le(3x+1)/2$. Every contributing word has distinct earlier states. By (2) of Ordinary its depth is at most $O(Y^h)$, in particular below $Y^{.95}$ for all sufficiently large Y. This sum is finite without a hypothesis about escape, and even a first crossing followed by a return is counted.

List the $b_Y(y)$ in decreasing order with zero padding, and do the same for the component masses, retaining multiplicities. Then
$$
                       \|b_Y^\downarrow-a^\downarrow\|_1\to0 .
$$
To see this first keep only launches at most M. For large enough Y all bounded launches on this finite list have disappeared. Two surviving launches have the same first crossing state exactly when they belong to the same component. Indeed for a fixed merging pair take Y larger than the maximum of both finite initial paths through their first meeting. The crossing indices tend to infinity, so the products converge and this finite list gives convergence in the sum norm. Including the omitted launches costs at most $1/M$ on each side since a launch contributes at most once, and sorting cannot increase the sum of absolute differences. Send M to infinity.

Consequently at this scale the total mass tends to zero if and only if its largest atom does. In fact if the total has positive limit A, some limiting atom is at least $1/(K^2\lceil 2/A\rceil^2)$ by the small-launch bound. This is a concentration statement for first entries. It does not estimate A from above by zero or rule out cycles. It also explains exactly why a frequency estimate with an exceptional fraction tending to zero can miss the entire signal in this regime.
