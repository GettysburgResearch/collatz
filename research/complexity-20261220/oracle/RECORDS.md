# Verifying arbitrary states and finding every lower record by first descent

**PROPOSED.** Every launch in the queries is an ordinary positive integer. No termination, separation bound for logarithms, or program simulation is assumed. Let $T(2a)=a$, $T(2a+1)=3a+2$. Let $Q_t$ count odd departures among the first $t$ steps. The single Boolean oracle is
$$
 G(X)=[T^iX<X\text{ for some }1\le i\le\ell(X)],
$$
where $\ell$ is binary length. We give deterministic uniform $\mathrm{TC}^0$ truth-table reductions. This means the encoder sends all questions at once and processes their answers with constant-depth polynomial-size threshold circuits. The time horizon is in unary or bounded by a fixed polynomial in the input length.

**Results.**

1. For any $x,y\ge1$, $t\ge1$ and $0\le q\le t$, test the exact pair $(Q_t(x),T^t x)=(q,y)$ by an AND of $\ell(y)+2$ answers. Each query has $O(t^2+\ell(x)+\ell(y))$ bits. OR over $q$ tests the state alone. Thus visits to any specified target, even an exponentially large one, can be detected and dated. In particular one can decide whether $T^t x=x$ and find the first return to the launch by a given deadline.
2. With $O(P^3)$ queries, recover all the running minima and their first dates through step $P$, including first drop below any specified floor and first visit to one. This part uses just the first of the queries for each candidate. It works even when the trajectory rises far above the launch in between records.
3. If all multipliers on subintervals through $P$ are at most a supplied polynomial bound, recover **every state** by the same method with polynomially many queries. Only the endpoint being reconstructed needs such a bound on windows ending there.

[PR 249, Equivalence §§1–5](https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/EQUIVALENCE.md) supplies the initial ascent and a randomized uniform or deterministic nonuniform reduction for arbitrary trajectory recovery. Here exact verification of a proposed output has a deterministic uniform construction. The unrestricted **search** for an unknown state of exponential magnitude still needs an idea.

## 1. Construct the questions

Write $h=\ell(x)$, $k=\ell(y)$ and $R=h+k+4t+10+2(t+2)^2$. Choose
$$
  2R+4t\le a\le 2R+4t+4,\quad b=\ell(3^a),\quad
            7/10\le B=3^a/2^b\le19/20.
$$
This always succeeds. The ratio in $[1/2,1)$ advances by multiplication by $3/2$ if below $2/3$, or by $3/4$ otherwise. A point above $19/20$ enters the target interval on the next step. A point in $[2/3,7/10)$ goes below $0.525$ and enters on the following step. A point below $2/3$ first goes to $[3/4,1)$.

All queries have length $b+1$. The initial test uses $m=0$, $v=0$. The others use $m=1$ with $v=-2^i/3$ separately for $0\le i\le k$. Fractions with odd denominator denote residues modulo powers of two when used in a congruence. Put
$$
 r=a-q-m,\qquad L=b-r-t>R+t-1 .
$$
Use the positive representative $1\le u\le 2^t$ with $3^r u\equiv x+1\pmod{2^t}$ and put
$$
 X=2^r(u+2^t H)-1,\qquad
 J=(3^r u-1-x)/2^t+3^r H .
$$
Choose $2^L\le H<2^{L+1}$ so that
$$
                       y+3^q J\equiv v\pmod {2^L}.                 \tag{1}
$$
This has a unique solution in the indicated interval because the coefficient of $H$ is odd. Even the endpoint $u=2^t$ gives the specified bit length, thanks to the subtraction of one. The first $r$ steps are odd. They give $T^r X=x+2^t J$. Consequently the next $t$ departures are copied exactly from $x$, ending at
$$
                   w=Y+3^{Q}J,\qquad (Q,Y)=(Q_t(x),T^t x).
$$
There is no descent in these two stages, since $(3/2)^r 2^{-t}>1$ and every additive contribution is nonnegative.

The encoder uses only uniform threshold arithmetic, [Hesse, Allender and Barrington](https://doi.org/10.1016/S0022-0000(02)00025-9). For instance an inverse of 3 modulo $2^L$ is $(1+2^{2L+1})/3$. Take the appropriate powers and truncate. All candidate indices, bit lengths and powers have polynomial bounds and can be tried in parallel, filling unused oracle lengths with dummy queries if required.

If the proposed pair is true, the next $L$ departures have exactly $m$ ones, at date $i$ in the second test. Indeed $-2^i/3$ halves to $-1/3$ and then takes one odd step to zero. Residues modulo $2^L$ suffice and $i<L$. At date $b$ the multiplier from launch is $B$. If no drop had occurred the state would be at most $BX(1+1/(3X))^b<X$ because $X\ge 2^b$ and $b\ge 10$. Hence all queries answer yes.

## 2. A long suffix with very few odd departures

Suppose the first query answers yes. Write $d=q-Q$. At a drop after $j\le L+1$ additional steps with $p$ odd departures the full multiplier is
$$
                 B\,2^{L-j}3^{p-d-m}<1 .
$$
In particular $p\le d+m$ since $3B/2>1$. Thus $d\ge0$ in the first test. In **each** accepting query the first $H_*=\min(j,L)$ suffix steps contain at most $D=d+m$ odds and $H_*\ge L-2D-1$. Here we used $B>1/2$ and $3<4$. This handles the last, uncontrolled bit at the exact length deadline.

By (1), these $H_*$ steps match the parity word of the rational
$$
           W=Y-y/3^d+v/3^d=Z_0/3^D,
$$
with integer numerator. On rationals with odd denominator use the usual affine branches, choosing parity by reduction modulo two. Congruence loses at most one bit per step. After $j$ steps with $p_j$ odds keep denominator $3^{D-p_j}$. As long as the odd budget lasts the integer numerator updates by
$$
 Z_{j+1}=Z_j/2\quad\text{or}\quad (Z_j+3^{D-p_j-1})/2
$$
according to parity. No forcing by negative ordinary launches is used.

**An accepting query forces $W$ to hit zero with at most $D$ odd departures.** Indeed $Y\le 2^t x$, so $|Z_0|<2^{h+k+3t+4}$. After $h+k+3t+5$ steps the integer magnitude is at most $3^D$ by summing the geometric series of half-sized updates. This bound persists. Unless zero has been reached, no $2(t+1)$ consecutive halvings are possible since $3^D<2^{2(t+1)}$. With at most $t+1$ odds, the rest has length less than $2(t+1)(t+2)$, by grouping runs of zeros followed by one, and the final run of zeros. This contradicts $H_*\ge L-2D-1$ and the choice of $R$.

For the initial test, positivity is preserved by the rational dynamics. Consequently
$$
        G(X)=1\quad\Longrightarrow\quad q\ge Q,\qquad
                                      y\ge 3^{q-Q}Y.               \tag{2}
$$
In particular a proposed $y=1$ cannot pass this test spuriously.

## 3. Exposing a false positive

Assume that all queries answer yes. The initial rational $W_0=Y-y/3^d$ hits zero with $p\le d$ odd departures. If $d=0$ this requires $Y=y$. If $d>0$ we show one of the other queries must reject.

If $W_0$ has a last odd departure at date $j$, the affine formula gives
$$
 y-3^dY=3^{d-p}C,\qquad C=\sum_{l=0}^{p-1}2^{a_l}3^{p-1-l}\ge 2^j
$$
where $a_{p-1}=j$. Therefore $j<k$. The state just before the last odd is $-1/3$, since any subsequent halvings cannot turn a nonzero rational into zero.

Adding the perturbation $-2^i/3^{d+1}$ to $W_0$ leaves its first $i$ departures unchanged and subtracts $1/3^{d+1-p_i}$ from the state at $i$.

* If $p<d$, take $i=j+1$, or $i=0$ if $p=0$. At this date $W_0$ has reached zero, and the perturbed state is $-1/3^e$ with $e\ge2$. Its next step is positive.
* If $p=d>0$, take $i=j$. The perturbed state there is $-1/3-1/9=-4/9$. Its next three values are $-2/9,-1/9,1/3$.

In either case the perturbed trajectory cannot have hit zero at any date, as zero is absorbing. This contradicts §2. The elementary obstruction to using only the initial test is real. For $x=2,t=1$ the answer is $(0,1)$, yet the pair $(1,4)$ gives $W_0=-1/3$ and passes. The test with $i=0$ rejects it.

## 4. Search where candidate lists suffice

At date $t$ let $\lambda_t=3^{Q_t(x)}2^{-t}$. As in [the uniform simulator](../space/RECORDS.md),
$$
 T^t x=\lambda_t x+
 \frac12\sum_{j<t}(T^jx\bmod 2)\frac{\lambda_t}{\lambda_{j+1}} .
$$
The quotient $T^i x/\lambda_i$ is nondecreasing. A new record low thus makes all ratios in the sum at most one. At every date $1\le t\le P$, try every $0\le q\le t$ and positive integer
$$
 y=\left\lfloor3^q x/2^t\right\rfloor+e,\qquad 0\le e\le t .
$$
Issue **only** the first test. At each new low the correct pair appears and passes. Every passing candidate at any date overestimates or equals the actual height there by (2). Taking prefix minima of these numbers with $x$ therefore gives the exact running minima. Their strict changes give the first dates, including a correct test for first entry below any floor. For a window multiplier cap $A\ge1$, use $e\le\lceil tA\rceil$ instead. The same argument gives the state at each qualifying endpoint by minimizing over that date alone. The promise is needed only for including the true candidate.

[check_records.py](check_records.py) constructs genuine bit-length questions and uses direct iteration for the oracle. Of 4,545 pair claims, 210 false ones pass the initial test and none passes the full test. It checks 240 prefix minima and seeded larger instances, including deliberately planted last odd steps. Finite evidence is separate from the unbounded argument.
