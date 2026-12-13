# Prime factors of cycle lengths and their linear combinations

**PROPOSED, source-qualified.** We apply the curve-period subspace
theorem from [OpenAI, pinned proof source][oai]. We inspected the
statement and application interface, without rebuilding the Lean
development. All asymptotic results here are ineffective.

Let a primitive positive odd cycle have $p$ distinct states $x_i$,
$2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$. Write
$$
 s=\min x_i,\quad A=\sum a_i,\quad \gamma=\log_2 3,\quad
 \epsilon=A-p\gamma,\quad g=\gcd(A,p),\quad (a,q)=(A/g,p/g).
$$
Thus $p,A,A-p$ count odd departures, total shortcut steps and even
departures respectively. Fix finitely many primes $S$ and finitely
many pairwise nonproportional nonzero integral linear forms $L_j$
in two variables. Use $[m]_S=\prod_{\ell\in S}\ell^{v_\ell(m)}$ for
nonzero integers. As $p\to\infty$ over such cycles, put
$$
       F=\prod_j [L_j(a,q)]_S.
$$
These factors are eventually defined. We obtain
$$
 \boxed{\quad g^2 F \le p^{1+o(1)}\epsilon,\qquad
    0<\epsilon\ll\min(p/s,s^{-\delta}) .\quad}                 \tag{1}
$$
One may take $\delta=1-H_2(\log_3 2)+5\cdot10^{-13}>0$ using
[the visit bound, item 3](../visits/APPLICATIONS.md), with binary
entropy $H_2$. In particular $s g^2 F\le p^{2+o(1)}$.

## Proof

Multiplication around the cycle gives
$$
 0<\epsilon=\sum_i\log_2(1+1/(3x_i))
       \le (3\ln 2)^{-1}\sum_i 1/x_i.
$$
The visit bound gives $O(2^{(1-\delta)k})$ states in each dyadic
shell $[2^k,2^{k+1})$, with small scales absorbed in the constant.
Summing from $\lfloor\log_2s\rfloor$ proves the second part of (1).
Alternatively [LAG §3](LAG.md) suffices with a smaller $\delta>0$.
Distinct primitive cycles are disjoint, hence $s\to\infty$ as
$p\to\infty$. Thus $a/q\to\gamma$, irrational since $3^q\ne2^a$.
In particular $q\to\infty$, and each $|L_j(a,q)|\asymp q$.

For $m=2,3$, use the smooth affine curve with coordinate algebra
$\overline{\mathbb Q}[t,t^{-1}]$ and the path evaluating $t$ at
$m^u$, $0\le u\le1$. The differential module is free of rank one,
each Laurent polynomial restricts to a smooth function, and the
endpoints are algebraic. The one-letter integral of $t^{-1}dt$
equals $\log m$. Thus the field in the [source definition][field]
contains $\gamma$ by division. In particular its [irrationality
exponent theorem][exponent] gives $\mu(\gamma)=2$.

For the stronger assertion apply [the integer subspace theorem][oai]
in dimension two to $(a,q)$. Use $X-\gamma Y,Y$ at infinity.
For each $\ell\in S$ take the form $L_j$ with largest valuation
at $(a,q)$ and any fixed coordinate independent of it. If the list
is empty use both coordinates. There are only finitely many systems.
For distinct forms $L_j,L_k$ the lesser of their two valuations is at
most $v_\ell(\det(L_j,L_k))$ by the adjugate identity and primitivity.
Therefore the product of all local absolute values is at most
$$
   C |a-\gamma q|q/F=C\epsilon p/(g^2 F).
$$
Here $|\ell|_\ell=1/\ell$ and $C$ depends only on the fixed data.
For every $\eta>0$ the theorem bounds that product below by
$\|(a,q)\|_\infty^{-\eta}$ outside finitely many proper rational
subspaces. Their slopes cannot accumulate at $\gamma$, so the
exceptions eventually disappear. Since $\|(a,q)\|_\infty\ll p$,
this proves (1).

## Consequences for fixed prime sets

Let $B_j=|L_j(A,p)|/[L_j(A,p)]_S$ be the factor supported outside
$S$. Then $[L_j(a,q)]_S\asymp p/(B_j[g]_S)$. Thus for distinct
forms, (1) gives
$$
   (g^2/[g]_S)s^\delta \le B_j p^{o(1)},\qquad
   (g/[g]_S)^2 s^\delta p^{1-o(1)}\le B_j B_k .
$$
Two independent combinations cannot both have $B=p^{o(1)}$.
If even one does, for instance $p$ is a power of two, then
$g,s=p^{o(1)}$ and $\epsilon\ge p^{-o(1)}$. In that case for each
fixed $C>0$ all but $p^{o(1)}$ odd states exceed $s^C$ by
distinctness. For any fixed $\kappa>0$ the visit bound leaves
only $o(p)$ odd states below $p^{1/(1-\delta)-\kappa}$.

The estimates allow a very small minimum relative to a long cycle.
They give no unconditional exclusion of a single smooth length.

[oai]: https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Transcendence/CurvePeriods/ApproximationAndSubspace.lean#L184-L199
[field]: https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Transcendence/CurvePeriods/ApproximationAndSubspace.lean#L15-L31
[exponent]: https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Transcendence/CurvePeriods/ApproximationAndSubspace.lean#L59-L64
