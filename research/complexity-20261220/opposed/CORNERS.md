# Counting both clocks under independent limits

**PROPOSED, source-qualified.** A small set of minimum clocks
determines the exponential size of a rectangular search for
partners. We give the finite statement first. Its error is
measured at the **launch height**, even when much larger numbers
and later dates occur. We then apply it to the opposite witnesses
of [PR 249, Clocks][clocks]. A potential failure for unrestricted
merger dates would require both exponentially late meetings and
a polynomially small subsequence of phase minima. This paper does
not exclude either possibility.

## 1. Three budgets

Use the conventions of [Contact](CONTACT.md) for the odd map S,
$\gamma=\log_2 3,\ \kappa=\gamma-1,\ B=1-\kappa$, and binary
entropy h. For a path of r odd returns and u **even** shortcut
departures define
$$
      G(r,u)=u-\kappa r,\qquad
      F(r,u)=(r+u)h(r/(r+u))-\gamma r .
$$
Use $F(0,0)=0$. Its gain from terminal to launch for the purely
multiplicative rule is $2^{G(r,u)}$. For real budgets a,b,c put
$$
 \Psi(a,b,c)=\max\{F(r,u):0\le r\le a,\ r\le u\le b,
                                     \ G(r,u)\le c\},           \tag{1}
$$
taking zero if a budget is negative. The variables in (1) are
real. On this domain $0\le F\le G$ and $G\ge Bu$.
For fixed positive r the best u is $\min(b,c+\kappa r)$
when feasible, since $F$ is increasing in u. When the two
clock budgets both exceed $c/B$ and $c\ge0$, (1) equals c by
taking $r=u=c/B$.

Use the following two inputs, including their dependencies.

* [PR 244, Ladder (1)][ladder] bounds by
  $2^{F(r,u)+o(r+u)}$ the number of histories to a fixed terminal
  if $u\ge r$ and the final multiplier is least on the path.
  The error is uniform.
* [PR 230, Supplied (4)][supply] gives at least
  $2^{F(r,u)-o(r+u)}$ histories of the prescribed clocks from
  **odd units** into every supplied positive odd unit when
  $(r+u)/r$ stays in a compact subinterval of $[2,\infty)$
  and $r\to\infty$. This uses its stated block and
  supplied-state inputs. Only the lower count is needed.
  See also [PR 237, Pressure §5][pressure] and, in the range
  $2\le(r+u)/r\le3$, [PR 244, Every row][every].

Here and below a unit means prime to three.

## 2. One finite tree

Let Y be any positive odd unit, and M a positive real parameter.
For each $j\ge0$ let $e_j$ be the least number of even departures
in j odd returns ending at Y. Use **all** positive odd starts.
In particular $e_0=0$. A legal history at depth j exists by
choosing unit predecessors throughout. Put
$$
         l_j=\log_2 Y+e_j-\kappa j .
$$
Count pairs $(x,d)$ with x positive odd, $S^d x=Y$. Impose
three independent limits on the odd count d, the even count
$u=A_d(x)-d$, and the height at launch corrected to this endpoint
$$
         d\le P,\qquad u\le Q,\qquad
                H_Y(x,d)=2^{G(d,u)}Y\le 2^M .
$$
Let W be the number. The endpoint may be on a cycle. A start
appearing at different depths counts at each depth. Define
$$
 \mathcal E=\max_{0\le j\le P}
                \Psi(P-j,Q-e_j,M-l_j).                           \tag{2}
$$
A maximum over an empty index set is zero. Uniformly in
nonnegative integers P,Q and all stated Y, as $M\to\infty$,
$$
 \boxed{\quad
 \mathcal E-o(M)\ \le\ \log_2(1+W)\ \le\ \mathcal E+o(M)+O(\log_2(2+P+M)).
 \quad}                                                          \tag{3}
$$
One may count only odd **unit** starts with no change in (2)
or (3). In particular the error is $o(M)$ for $P=2^{o(M)}$.
There is no $\log Y$ term in the error. The input clocks are
the same minima as those used in [PR 244, Envelope][env].
That earlier paper treats a single specified depth and excess
in a proportional range, and a weighted generating function.

### Upper bound

At every state on the path use its height corrected to the
same endpoint. Cut the path where this is least. Such minima
are at odd states since each even departure strictly decreases
the height. The cut z has j remaining odd returns and v remaining
even departures, so
$$
             \log_2 H_Y(z,j)=\log_2 Y+v-\kappa j\ge l_j.
$$
The suffix corrected heights are at least $H_Y(z,j)$. Consequently
$$
 0\le H_Y(z,j)-z=\frac13\sum_{i<j}
        \frac{H_Y(z,j)}{H_Y(S^iz,j-i)}\le j/3 .                 \tag{4}
$$
This follows by iterating the one-step affine identity. Thus
fixed j,v give at most $j+1$ ordinary terminals z for the
prefix, independently of Y. Also $v\le M+\kappa P$.

Write r,u for the prefix counts only. Then $r\le P-j$,
$u\le Q-v$ and $0\le G(r,u)\le M-l_j$. If $u\ge r$ apply
Ladder to this prefix with least multiplier at the end. Its
length is at most $2M/B$ since $l_j\ge0$, the last inequality
by $H_Y(x,j)\ge x$ for the cheapest history. Thus the error
in the exponent is $o(M)$, including bounded prefix lengths.
If $u<r$ the ordinary affine interval bound in [Contact §3](CONTACT.md)
gives at most $(r+1)2^{G(r,u)}$ starts. The real pair
$$
           r'=u'=G(r,u)/B
$$
fits the same three budgets since $0\le r'\le u<r$.
It gives $F(r',u')=G(r,u)$. This explains why (1) needs
only one side of the central slope even though we count **all**
histories. The number of choices of j,v,z,r,u and the extra
factor $r+1$ are polynomial in $2+P+M$. This proves the upper
bound.

### Lower bound

It suffices to consider any sequence along which
$\mathcal E\ge\epsilon M$ for fixed $\epsilon>0$. Take a
maximizer j,r,u. Since $r\le u\le M/B$ and
$F(r,u)\ge\epsilon M$, continuity and homogeneity give
$r\gg_\epsilon M$. Start with a cheapest j-step suffix. If
its launch z is a nonunit, replace z by $4z+1$, adding two
even departures and two to the log height. This is possible
because $j=0$ would give a unit. The new suffix has the same
terminal and odd count.

For fixed small $\eta>0$ take the prefix counts
$\lfloor(1-\eta)r\rfloor,\lfloor(1-\eta)u\rfloor$.
They satisfy both clock limits and the height limit even
after the adjustment. Indeed $u,G(r,u)\ge\epsilon M$, and
rounding changes the log gain by at most two. Apply Supplied
to the resulting unit z. The clock ratio stays in a compact
set as required. Concatenation is injective at the fixed prefix
length. This provides exponent
$(1-\eta)\mathcal E-o(M)$. Send $\eta$ to zero. By the
subsequence argument the lower error in (3) is uniform in
all three parameters.

## 3. Two moving clock limits in an escape

Fix an escaping odd reference X and a phase numbering as in
Contact, with X at phase zero. Define the even clock relative to X
by
$$
 E(x)=\log_2(H(x)/H(X))-\kappa i,\qquad i=\mathrm{phase}(x).
$$
If $S^a x=S^b X$ this is
$(A_a(x)-a)-(A_b(X)-b)$ and $i=b-a$. The clock is integral.
For integers J,K count the odd members x of the component with
$$
       \mathrm{phase}(x)\ge J,\qquad E(x)\le K,\qquad H(x)\le2^M .
                                                                    \tag{5}
$$
Write $W_D$ when x must also have met the reference by its odd
date $D\ge1$. Write $W_\infty$ for unrestricted merger dates.
For each phase i through D, let $L_i^{[D]}$ be the log base two
of its least corrected height among the starts merged by D.
This is $\log_2 H(X)+f_i^{[D]}$ in Contact, also for negative
indices with the same definition. Set
$$
 E_i^{[D]}=L_i^{[D]}-\log_2 H(X)-\kappa i,\qquad
 \mathcal E_D=\max_{J\le i\le D}
       \Psi(i-J,K-E_i^{[D]},M-L_i^{[D]}).                         \tag{6}
$$
For infinite D use the actual minima $L_i=\log_2 h_i$,
$E_i=L_i-\log_2 H(X)-\kappa i$. Only finitely many phases
have $L_i\le M$ since all odd starts of those minima are
distinct and at most $2^M$.

For finite D, (3) holds with $W_D,\mathcal E_D$ and
$P=\max(0,D-J)$. Indeed take $Y=S^D X$, $j=D-i$,
$Q=K+A_D(X)-D$, and replace M in the finite tree by
$M+\log_2(Y/H(Y))=M+O(1)$. A negative Q or $J>D$ gives the
empty case directly. There is no double counting because
the escaping paths are nonperiodic. Thus at every moving
deadline with $D+|J|=2^{o(M)}$ the minimum clocks alone
determine the exponent at launch scale.

For the unlimited case put
$$
        R_M=\max(\{0\}\cup\{i\ge0:L_i\le64 M\}).
$$
Then
$$
\begin{split}
  \mathcal E_\infty-o(M)
  &\le\log_2(1+W_\infty)\\
  &\le\mathcal E_\infty+o(M)
               +O(\log_2(2+M+|J|+R_M)).                         \tag{7}
\end{split}
$$
In particular if the phase minima eventually grow faster than
every fixed power of i at the positive end and $|J|=2^{o(M)}$,
the answer is again exact up to $o(M)$. This hypothesis permits
lower exponential speed zero.

The lower bound follows by taking D large enough to have met
a minimizing launch at the maximizing phase in (6). For the
upper bound choose the least corrected height **over the whole
future** of each x, attained at an odd z of phase i. Then
$J\le i\le R_M$. At a fixed phase and log height $\le M$
there are $O(2+|J|+R_M)$ possibilities for such z. To see this,
use the infinite analogue of (4). Through phase $R_M$ every
term is at most one. Beyond that phase the corrected heights
exceed $2^{64M}$, so the ordinary heights are at least a
constant times $2^{64M}$.

Here we use the elementary bound $O(U^{-0.02})$ on the sum
of reciprocals of visits above U on a nonrepeating trajectory.
For completeness, in $[2^a,2^{a+1})$ at most
$2^a\exp(-a/50)$ starts have at least $3a/5$ odd departures
in a shortcuts, by the parity bijection and the binomial tail.
The other visits have distinct images a steps later bounded by
$2^{a+1}(3^{3/5}/2)^a+(3/2)^a$, by summing the affine shifts.
Thus there are $O(2^{0.98a})$ visits in that octave. Summing
proves the bound, so even after multiplication by $2^M$ the
remaining part of (4) costs $O(1)$.

The height lattice gives $O(M+1)$ possible log heights per phase.
For fixed cut phase i, terminal z and prefix counts r,u, repeat
the upper proof of (3). Now $r\le i-J$, $u\le K-E(z)$,
$G(r,u)\le M-\log_2 H(z)$. Replacing the terminal by its
phase minimum only enlarges those budgets. All counts and
multiplicity factors are polynomial in $2+M+|J|+R_M$, proving
(7). The same estimates apply to unit-only counts.

## 4. Consequences for the opposed witnesses

Take the two ordinary launches $x_+,x_-$ of
[Clocks][clocks] on scale $2^M$, in the component of X.
Use [Staircase §1](../orbit/STAIRCASE.md) for the
small-correction alternative to its external cutoff. Write
$i_+,i_-$ for their phases. For any odd member y with
$H(y)\le2^M$ strictly below both launches in ordinary size,
put
$$
      q=i_+-\mathrm{phase}(y),\qquad e=E(y)-E(x_+).
$$
These are the odd and even departure differences in a meeting
of y with $x_+$. The two opposed constraints give
$$
      1\le q<i_+-i_-,\qquad
      0\le e<E(x_-)-E(x_+).
$$
In fact every member counted by the height condition has
$y<H(y)\le2^M$, so the strict size requirement is automatic.
For **any** subrectangle $q\le a,e\le b$ from this corner,
(5) counts it with $J=i_+-a$ and $K=E(x_+)+b$. Thus (6)–(7)
apply directly to simultaneous clocks. The deadline in (6)
uses the original fixed X as reference, not a presumed path
through the successive phase minima.

There is also a restriction without the superpolynomial growth
hypothesis. Suppose $|J|=2^{o(M)}$ and on some sequence
$\log_2(1+W_\infty)\ge\mathcal E_\infty+\epsilon M$.
Then for some $c>0$ and all sufficiently large M in the sequence

* $R_M\ge2^{c M}$, so some positive phase $i\ge2^{cM}$
  has $h_i\le i^{64/c}$,
* all but an exponentially small proportion of the counted
  launches first meet the reference after its odd date
  $\lfloor2^{cM}\rfloor$.

The first assertion follows from (7). For the second apply
the finite bound with that deadline and take c small enough.
We have $\mathcal E_D\le\mathcal E_\infty$ since replacing
a restricted minimum by the unrestricted one relaxes the
budgets. This proves the two assertions simultaneously.

These are restrictions on how a rectangle can be populated.
They do not show that any smaller partner **outside** the
opposed rectangle must occur. Such a forced meeting, or an
independent contradiction to the allowed counts, is still
missing.

[clocks]: https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/CLOCKS.md
[env]: https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/audit/ENVELOPE.md
[ladder]: https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/audit/LADDER.md
[supply]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/SUPPLIED.md
[pressure]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/PRESSURE.md
[every]: https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/audit/EVERY_ROW.md
