# Curved functions of the correction, including deterministic terminal decisions

**PROPOSED written theorem.** The high-digit argument of
[PHASE](PHASE.md) also controls a nonlinear function of a correction.
A new issue is that even after fixing an early integer endpoint the
phase parameter can vary with the high digits. We bound the total
list of parameters available on the *whole octave*, without deciding
a single unbounded forward trajectory.

Use the positive odd map S and all the marks in PHASE. Stop on first
hitting any V satisfying PHASE (1). Write
$$
        P(x)=\prod_{u\text{ before the hit}}\frac{3u}{3u+1},
$$
and label the start by the hit and the marks through it. Omit starts
missing V. Alternatively, take complete infinite products on the
escaping set, label by the component and omit all other starts.
Let $0<p_0<1$ be a fixed absolute lower bound for the products, by
the reciprocal estimate for simple paths in [CLOCK §3](CLOCK.md).
Suppose $\Phi$ is real and $C^3$ on $[p_0,1]$ with
$\inf|\Phi''|>0$. For example use $1/P$, $P^2$, or $\log P$.

There exist $\delta,\epsilon>0$ such that for $t=|\tau|$ large,
$$
 \frac2Y\sum_\lambda
        \left|\sum_{\substack{x\ \text{odd},\,Y\le x<2Y\\
                                    L(x)=\lambda}}
                    \exp(i\tau\Phi(P(x)))\right|
 \ll
 \begin{cases}
        t^{-\epsilon} & t\le Y\le t^{1+\delta},\\
        (\log t)^{-A} & Y\ge t
 \end{cases}                                                        \tag{1}
$$
for any fixed A. The constants may depend on $\Phi$, the marks and
the constants in PHASE (1). The first line is elementary. The second
uses the same analytic input as [MARKED](MARKED.md). The linear
choice $\Phi(P)=P$ is excluded. Curvature here is measured in P,
not in its logarithm.

## 1. Elementary descent on most of a single octave

For any fixed $0<\zeta<1$, outside $O(Y^{1-\sigma})$ odd inputs of
$[Y,2Y)$, there is a date with both gap count and total length at
most $C_\zeta\log Y$ at which the state is at most $Y^\zeta$.
In addition we can insist that V has not been met **before** that
date, after changing $\sigma>0$ depending on V's sparsity parameters.
We only need a sufficiently large onset depending on the constants.
For escape labels take $V=\varnothing$ in this step.

Here is a proof including the moment estimate, to keep the power
bound independent of external inputs. We use the transfer argument
of [CLOCK §3](CLOCK.md), where stronger estimates and the reference
to Weaver's second moment bound are given. For b positive gaps of
total s let the output be $Ax+\beta_w$, with $A=3^b2^{-s}$. For
a fixed trit class z modulo $3^b$, the marks $\beta_w$ of the
words leading to this class are spaced by at least A. Indeed
$2^s\beta_w$ is an integer, fixed modulo $3^b$, and distinct for
these words by successive extraction of the lowest binary power
in the affine numerator. The last contribution to the intercept
when reading from the output is $A/3$, so $\beta_w\ge A/3$.
Thus at most $1+\beta_w/A\le4\beta_w/A$ marks in the class are
at most $\beta_w$. With $N_z$ the number of such words in the
class, counting pairs by their larger mark gives
$$
    3^{-b}\sum_z(A N_z)^2
       \le 8\sum_{w:\,\sum g_i=s} 2^{-s}\beta_w\le 8b/3.          \tag{2}
$$
For the last inequality drop the total restriction. Under the
geometric gap law the expected slope of one step is one and
the expected intercept is $1/3$, so the expected composite
intercept is $b/3$. At zero steps use the bound 1 instead.

Take starts among odd integers in $[W,3W)$ and set
$b=\lfloor(\log_2 W)/8\rfloor$. The totals outside
$[1.9b,2.1b]$ cost a fraction $O(W^{-c})$. Read at most
$\lceil 2.1b\rceil$ free bits, using full periods and the
geometric tails. For each retained total, put $W'=AW$.
Then for large W,
$$
           W^{0.93}<W'<W^{0.97},\qquad W'\ge 3^b .
$$
An output in a prescribed subset E of $[W',4W')$ has at most
$N_{y\bmod 3^b}$ antecedents at that total. Cauchy–Schwarz and
(2) over complete or majorizing periods bound the number of input
points divided by W by
$$
                       O\left(\sqrt{(1+b)|E|/W'}\right).          \tag{3}
$$
The same estimate holds for any intermediate prefix $i\le b$ and
its subtotal $s'\le 2.1b$, using $W'=3^i2^{-s'}W\ge W^{0.73}$
and $W'\ge3^i$. In particular visits to V along retained blocks
have power-small cost by PHASE (1) and summation over $i,s'$.

Start at $W=Y$ and iterate on each retained sequence of totals,
stopping whenever $W'\le Y^{\zeta/2}$. Only a bounded number of
blocks depending on $\zeta$ is needed. The current states lie in
$[W,3W)$ throughout. Dividing the initial state by Y and subsequent
states by their respective W, each step of blocks adds a nonnegative
term at most $(3/2)^b/W'$ since the all-one gaps maximize the
intercept. These errors are $o(1)$ in total as every block starts
with $W>Y^{\zeta/2}$. The same check permits $[W',4W')$ for the
intermediate prefixes. Thus (3) can be applied back to the initial
octave, bounding bad sets at each stage by powers. Taking boundedly
many square roots and summing over polynomially many choices in
$\log Y$ still leaves a power saving. At the stopping epoch the
state is at most $3Y^{\zeta/2}\le Y^\zeta$. This proves the claim.

## 2. The parameter list

If x has the epoch of §1 at y after j gaps and s halvings, then
for every included x,
$$
      P(x)=d x,\qquad
      d=\frac{3^j}{2^s}\frac{P(y)}y .                              \tag{4}
$$
This is the product of the identities $3u/(3u+1)=3u/(2^g Su)$.
Use $P(y)=1$ on V. For fixed Y and the chosen decision rule there
are at most $O_\zeta(Y^\zeta(1+\log Y)^2)$ numbers on the right
for d, irrespective of the future after y. Call their set D.
Retain only $p_0/(2Y)\le d\le1/Y$.

Form the groups of low residues in [PHASE §3](PHASE.md), at
the same $M,m,k,\alpha$. For one group E and high quotient u,
the terminal state after k gaps and the marks to it are common.
Unless the path meets V before k, the same decision, label and
value $P(x)/x$ therefore work throughout that group at u.
Retain a pair $(E,u)$ exactly when it has an included input
satisfying §1 and avoiding V before k. On each retained
pair use the label and parameter d from one such input for the
entire group. This makes at most the errors already counted in
§1 and PHASE §3. For evaluating any artificially added terms,
extend $\Phi$ to $[p_0/2,2]$ with nonvanishing second derivative
and bounded third derivative. For example extend
$\log|\Phi''|$ linearly at each end with matching first derivative,
then restore the sign and integrate twice.

For each fixed d in D the estimate of PHASE (5) holds with
phase $\tau\Phi(d(Mu+r))$. Indeed for different r and s the
derivative of the phase difference has fixed sign and magnitude
comparable to $t M |r-s|/Y^2$ by the mean value theorem. Its
second derivative is $O_\Phi(t M^2|r-s|/Y^3)$ by the third
derivative bound. Thus if $a=tM|r-s|/Y^2$ then the increments
have size comparable to a, which is small, and total variation
$O_\Phi(a)$ over $O(Y/M)$ dates. The reciprocals used in §2 of
PHASE have total variation $O_\Phi(1/a)$, as needed.

Apply Cauchy–Schwarz over groups and u as in PHASE (6), bounding
the square at the selected d by the sum of the squares over D.
The right side of (6) is therefore multiplied by at most
$|D|^{1/2}$, with a change in the constant. Choose
$\zeta=\delta=\alpha/200$. The group fraction in PHASE (7)
is $O(t^{-\alpha/15}(1+\log t)^{C_1})$. The extra factors
inside the square root have size at most
$t^{\delta+(1+\delta)\zeta}(1+\log t)^{O(1)}$, so a strict power
saving remains. This proves the first bound of (1).

## 3. Lifting through the upper range

The signed trit comparison in [PHASE §4](PHASE.md) still applies.
For clarity write the vector at x as
$\exp(i\tau\Phi(P(x)))\mathbf e_{L(x)}$ on included starts and
zero on the others. Away from V the phase differs from the phase
at $Sx$ by $O_\Phi(t/x)$ in the exponential, and the label changes
only by the shift in marks. This gives the one-gap step at the
cost already charged there.

On a block of H odd points at height W in that argument, use
$q=\lfloor(\eta/100)\log_2 H\rfloor$ gaps with total at most $4q$.
All states through these gaps are at least $W2^{-4q}$. Thus
replacing the product by its value at the output costs
$O_\Phi(t q 2^{4q}/W)$ in phase. This is power-small in $W/t$
since $H\le(W/t)^{1/3}$. Early defects and large totals have the
same bounds as in PHASE. After replacement the vector is again a
function of the marks and exact output. Hence the same trit
comparison gives PHASE (8) for the left side of (1). Iterating
as there proves the second bound of (1).

The logarithmic case in PHASE requires no descent argument.
Here descent for most of a single octave supplies the small list
in (4). The exceptional set in that descent estimate can still
contain an entire individual escaping trajectory.
