# Power-of-four returns on arithmetic progressions

**Proposed theorem.** Take a simple segment of the positive odd map
$$
 2^{a_i}x_{i+1}=3x_i+1,\qquad a_i\ge1.
$$
Thus all states, including the last, are distinct positive odd integers.
For sufficiently large $U$ suppose that $x_i\le U$ throughout the
segment and there are at least $\lfloor U^{.49}\rfloor$ departures.
For **each** integer $1\le v\le U^{.001}$ there
are more than $U^{.001}$ different positive lags $d$ with the
following property. For some start $i$ and some **nonzero**
integer $k$ one has
$$
 \begin{gathered}
    v\mid d,\qquad v\mid \operatorname{nint}(d\log_2 3),\\
    |\log_2(x_{i+d}/x_i)-2k|\le U^{-.001},\\
    \big\|\log_2(x_{i+jd/v}/x_i)\big\|\le 2U^{-.001}
                               \qquad(0\le j\le v).
 \end{gathered}                                                     \tag{1}
$$
The entire progression lies in the segment.
Here $\operatorname{nint}$ means nearest integer and
$\|\cdot\|$ means distance to the nearest integer. The witnesses
for different lags may share endpoints.
There is no lower bound hypothesis on the states. The number $k$
may be negative. For example any escape eventually bounded above by
$C n^\alpha$, $0<\alpha\le2$, has such returns in every sufficiently
late interval $[n,n+O(n^{.49\alpha})]$, by taking $U=2C n^\alpha$.
For a two-sided envelope $c n^\alpha\le x_n\le Cn^\alpha$, $C<16c$,
this forces $|k|=1$. No exact power-of-four ratio is possible by
oddness. The argument leaves open orbits with many such near returns.

Only a weak irrationality measure for $\gamma=\log_2 3$ is used.
The other external input is the uniform bound for the two-variable
unit equation. In contrast to a fixed fourfold strip, different
angles can permit entirely different pairs of octaves, at arbitrary
separations subject to their parity. The short difference alphabet
is related to [PR 237](https://github.com/GettysburgResearch/collatz/pull/237),
research/delayed-parity-20261212/period/PERIOD.md.

## 1. An angular interval with many starting dates

Fix $v$ as in the statement, put $\eta=.001$, and use binary logs
throughout. Suppose at most $U^\eta$ positive lags have property
(1). Denote the set of all these lags by $H$.
The correction at each date is
$e_i=\log(1+1/(3x_i))<1/x_i$. Since all states are distinct,
the sum of corrections is $O(\log U)$. On the first
$\lfloor U^{.49}\rfloor$ departures split off consecutive intervals
of length $L=\lfloor U^{.49-2\eta}\rfloor$. At least one such
interval has correction sum below $.01U^{-\eta}$ for large $U$,
by averaging. Renumber this interval from zero.

Write $A_i=\sum_{t<i}a_t$, $Z_i=2^{A_i}x_i$. Then
$$
           \log(Z_j/Z_i)=(j-i)\gamma+\sum_{t=i}^{j-1} e_t
                         \qquad (j\ge i).                        \tag{2}
$$
Select a set $I_0$ of at least $U^{.49-4\eta}=U^{.486}$ starting
dates in $[L/2,3L/5]$ whose $\log x_i$ modulo one lie in an
interval of length $.1U^{-\eta}$. This is possible by partition
and pigeonhole. For $a_0=\min I_0$ put
$n_i=\operatorname{nint}((i-a_0)\gamma)$. By (2),
$|n_i-(i-a_0)\gamma|<.12U^{-\eta}$.

Keep a largest class on which $i$ and $n_i$ are both fixed
modulo $v$, retaining at least $U^{.484}$ dates. Join two dates
if their absolute difference is in $H$. The degree is at most
$2U^\eta$, so greedy selection gives an independent set $I$ with
$|I|\ge U^{.4829}$ for large $U$. Put
$$
  a=\min I,\qquad r_i=i-a,\qquad m_i=n_i-n_a,\qquad
  B=\lfloor L/8\rfloor .
$$
For $i\in I$,
$$
       0\le r_i\le B,\qquad |m_i-r_i\gamma|<.24U^{-\eta}.         \tag{3}
$$
For any $i<j$ in $I$, $d=j-i$ and $m_j-m_i=\operatorname{nint}(d\gamma)$
are multiples of $v$, and $d\notin H$. At any translate $i+t,j+t$
inside the renumbered interval, the intermediate comparisons of
(1) hold automatically. Indeed $h d\gamma/v$ is within
$.24 U^{-\eta}$ of an integer for every integer $0\le h\le v$
by the inequalities for $n_i,n_j$, and (2) adds at most
$.01 U^{-\eta}$ to this error. Hence no such translate can obey
the endpoint comparison of (1).

For $-a\le t\le0$ choose the unique integer $J_t$ putting
$Y_{a,t}=2^{J_t}x_{a+t}$ in $[U,2U)$. Define aligned labels and tags
by
$$
      Y_{i,t}=2^{J_t-A_{a+t}-m_i} Z_{i+t}=c_{i,t}x_{i+t}
            \qquad (i\in I).
$$
By (2)–(3) these labels are within $.26U^{-\eta}$ in log of
$Y_{a,t}$. All tags are nonnegative integral powers of two since
$Y_{i,t}>U/2$ and $x_{i+t}\le U$. At each date the labels are
distinct across $I$ by oddness and simplicity.

At any fixed date the tag exponents take at most two values, and
if two then one is even and one odd. Two different exponents of
the same parity would give (1). Thus the tags are either a singleton
or two different residues modulo three. Writing $Y,c$ for one
label and tag, primes for the next date, we have
$$
   2^{b_t}Y'=3Y+c,\qquad b_t=a_{a+t}+J_t-J_{t+1},
      \qquad c'\ge 2^{1-b_t}c .                                   \tag{4}
$$
Indeed $2^{b_t}c'/c=2^{a_{i+t}}$. On any $u$ consecutive dates
the sum of $b_t$ is $\gamma u+O(1)$ by the reference label and (2).
Also $b_t\in\{1,2\}$ for large $U$.

## 2. Few integer differences

Let $l_t$ be the smallest occupied tag exponent at $t$.
Consider all ordered gaps $D_{ij,t}=Y_{i,t}-Y_{j,t}$.
Their symbols $v_{ij,t}=c_{i,t}-c_{j,t}$ at a fixed $t$ take
at most three values. These have distinct residues modulo three.
By (4),
$$
                   2^{b_t}D_{ij,t+1}=3 D_{ij,t}+v_{ij,t}.          \tag{5}
$$
In particular **equal gaps at zero stay equal throughout the past**.
Reduce (5) modulo three to recover the actual symbol and then the
preceding gap.

Take $T=\lceil\log_3(10U 2^{-l_0})\rceil$. The last $T$ symbols
determine $D_{ij,0}$ modulo $3^T$ by (5). They determine the
integer gap itself since $2^{l_0}$ also divides it and
$|D_{ij,0}|<3U$.

Among the $T-1$ edges joining these symbols, call an edge full if
both dates have two tags and a transition from the higher exponent
to the lower next exponent occurs. Then
$$
                    1\le l_{t+1}-l_t+b_t-1
$$
on full edges by (4). The right side is always nonnegative since
a trajectory reaches the lower next exponent. Thus the number of
nonfull edges is at least $(2-\gamma)T-l_0-O(1)$. Each allows
at most seven of the nine consecutive symbol pairs. Indeed a
singleton tag makes the symbol zero, and a forbidden high-to-low
transition excludes the two opposite nonzero signs in succession.

Selecting disjoint nonfull edges greedily from the left keeps at
least half. Put $c_*=\tfrac12\log_3(9/7)$. The number $D$ of
different terminal gaps therefore satisfies
$$
 \begin{aligned}
 \log_3 D
 &\le (1-c_*(2-\gamma))T+c_* l_0+O(1)\\
 &\le (1-c_*(2-\gamma))\log_3 U+O(1),
 \end{aligned}
$$
since $T=\log_3 U-l_0/\gamma+O(1)$ and $2c_*<1$.
In particular $D\le U^{.953}$ eventually.

## 3. Common roots

For $i\in I$ put $z_i(X)=2^{-m_i}X^{r_i}$. Whenever two distinct
ordered pairs of different indices give the same terminal gap,
form the nonzero polynomial
$$
                    z_i-z_j-z_k+z_l .                            \tag{6}
$$
Each has degree at most $B$. There exist such pairs since
$|I|^2\gg U^{.965}$ and $D\le U^{.953}$. By backward propagation
and the definition of the labels every polynomial in (6)
annihilates $Z$ at dates $0,\ldots,a$ under the forward shift $S$.

We show all nonzero common roots are simple as roots of the gcd
and satisfy **one** equation $X^h=2^m$, $1\le h\le B$, $m$ integral.
Use the following two inputs.

* For $\lambda\in\mathbb C^*$ and $c\ne0$ there are at most
  an absolute constant $C_0$ distinct pairs $z,z'$ in
  $\langle 2,\lambda\rangle$ with $z-z'=c$. Apply
  [Evertse–Schlickewei–Schmidt, Theorem 1.1](https://arxiv.org/abs/math/0409604)
  with rank at most four and coefficients $1/c,-1/c$.
* For any reduced $u/d$ with $d\ge1$,
  $|\gamma-u/d|\gg d^{-53}$. This follows from
  [PR 241](https://github.com/GettysburgResearch/collatz/pull/241),
  research/pointwise-20261213/sorted/LOG.md, by the mean value
  theorem when $|u-d\gamma|\le1$, using trivial separation outside
  that range. No sharp irrationality exponent is involved.

Let $\lambda$ be any nonzero common root, $\alpha=\log|\lambda|$,
and $w_i=\log|z_i(\lambda)|=\alpha r_i-m_i$. A repetition
of $w_i$ forces $\alpha=u/d$ rational in lowest terms.
Each level of $w$ then has size at most
$$
  1+\min(B/d,\ O(U^{-\eta}d^{52}))=O(U^{.482}).                   \tag{7}
$$
Indeed its indices agree modulo $d$ and have diameter
$O(U^{-\eta}/|\alpha-\gamma|)$ by (3). For the final bound
split at $d=U^{.49/53}$.
Thus almost all ordered pairs have different $w$ values.
For two common roots the same holds simultaneously.

Choose $\ge U^{.01}$ such pairs with the same terminal gap,
possible from the bound on $D$. At each common root in question
the difference of the two evaluations is fixed and nonzero.
The unit equation bound leaves a subfamily of size at least
$U^{.01}/C_0^2$ with both evaluations fixed for each of the
one or two roots. The first indices are all distinct since the
gap is fixed and labels distinct. Their common $w$ forces
$\alpha$ rational, and two roots with different slopes $\alpha$
are impossible by subtracting the two equations for $w$.
Thus all nonzero common roots share the same $\alpha=u/d$.

Assume there is a nonzero common root. Each has the form
$\lambda=2^\alpha\zeta$ for a root of unity $\zeta$, since two
of its evaluations coincide at distinct indices. Now choose
$\ge U^{.01}$ ordered pairs with a common terminal gap and
$$
                 w_i-w_j\notin\mathbb Z\cap[-\log B,\log B].
$$
Indeed for each $i$ only $O(U^{.482}\log U)=o(|I|)$ choices of
$j$ fail this condition, by (7). The evaluation differences are
nonzero at every root. Also the ratio $z_i(\lambda)/z_j(\lambda)$
cannot be a quotient of two nonzero integers of absolute value
at most $B$. Its magnitude $2^{w_i-w_j}$ is either irrational
if the rational exponent is nonintegral, or outside $[1/B,B]$.

At any one nonzero common root two such pairs have the same two
evaluations by the unit equation bound. If this root were multiple
in the gcd, differentiating (6) and multiplying by $\lambda$ would
give $(i-k)z_i(\lambda)=(j-l)z_j(\lambda)$ for these two pairs.
Both index differences are nonzero and bounded in magnitude by $B$,
a contradiction.

Keep a subfamily of size at least $U^{.01}/C_0$ with both
evaluations fixed at one root. The two magnitudes are therefore
fixed for **every** nonzero common root. At each such root the
difference is fixed and nonzero, so there are at most two possible
first evaluations by intersection of two circles. Thus the first
indices occupy at most two classes modulo the order of each
$\zeta$. These orders are all at most $B$ since there are more
than two distinct first indices.

Let $Q$ be their least common multiple. Modulo every divisor $Q'$
of $Q$ the first indices occupy at most $2^{\omega(Q')}$ classes
by the Chinese remainder theorem, where $\omega$ counts distinct
prime factors. If $Q>B$ take a product $Q'$ of its maximal prime
powers with $B<Q'\le B^2$, stopping as soon as the product exceeds
$B$. Each prime power is at most $B$. But $2^{\omega(Q')}=U^{o(1)}$
by $\omega(Q')!\le Q'$, impossible. Hence $Q\le B$, and two first
indices agree modulo $Q$ by the same estimate. Their positive
difference $h\le B$ has $\alpha h=m\in\mathbb Z$ by their equal
$w$ values, and every nonzero common root satisfies
$\lambda^h=2^m$, as claimed.

## 4. Contradiction

The monic gcd $G$ over the rationals of (6) can be written as
a linear combination with polynomial multipliers of degrees at
most $2B$. Indeed start with any Bézout representation and
reduce every multiplier except the first modulo the first
polynomial, absorbing the multiples into its multiplier.
The degree bound on that multiplier follows by subtraction.
Since $a\ge4B$, $G(S)Z=0$ at dates $0,\ldots,B$.

Write $G=X^e G_0$ with $G_0(0)\ne0$. If $G_0=1$ then $Z_e=0$,
impossible. Otherwise $G_0$ divides $X^h-2^m$ by §3. Applying
the quotient of degree at most $B$ gives $Z_{e+h}=2^m Z_e$.
Oddness gives $x_{e+h}=x_e$, contradicting simplicity.
