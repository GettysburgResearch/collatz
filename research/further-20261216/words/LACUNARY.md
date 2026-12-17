# A logarithmic count with no exceptional launch

**Proposed written theorem.** Assume the arithmetic inputs of
[Band](../states/BAND.md) and [Curve4](CURVE4.md), in particular
the reduction of [Mixed](../offsets/MIXED.md) to a polynomial curve.
For **every** fixed odd positive launch X there exist $\delta_X>0$
and a finite number of lists with the following property. Use
$2^{a_i}x_{i+1}=3x_i+1$ with all states odd,
$A_n=\sum_{i<n}a_i$ and $2^{A_n}x_n=3^n X+C_n$.
Every sufficiently late positive quadruple
$n_0<n_1<n_2<N$ satisfying
$$
         \log_2\operatorname{sf}(C_{n_0}C_{n_1}C_{n_2} C_N)
                                    <\delta_X N                  \tag{1}
$$
belongs to one of the lists. Within a list successive terminal
dates satisfy $N'>7N/5$. Here sf is the squarefree part, retaining
primes of odd order. Thus through terminal date T the number of
quadruples satisfying (1) is $O_X(1+\log T)$. One can remove the
primes of $6X$ from the test by decreasing $\delta_X$.

The proof uses two visits to one curve. A short interval of clock
time would make their terminal coordinates very close in the real
metric. But their parameters are already close at two, and their
denominators and the ramification of the polynomial at the real
limit leave too little room for both. For the analogous six-date
bound with a finite exceptional set of launches see
[Sparse](SPARSE.md). That proof uses a different argument.

## 1. The required data of a visit

Eventually periodic trajectories satisfy a stronger result by
[Private §2](../offsets/PRIVATE.md). Hence suppose the orbit is
simple. Put $\gamma=\log_2 3$,
$z_n=2^{A_n}x_n/3^n$, and let $\xi>X$ be its finite limit
as in Curve4 §1. Use binary logs. We recall the precise data
we need from the earlier results.

On any sequence of quadruples with $N\to\infty$ and the left
side of (1) equal to $o(N)$ there is a subsequence with
$$
       z_{n_i}=P_i(t)\quad (0\le i\le3),\qquad n_3=N,
$$
where the $P_i$ are fixed rational polynomials vanishing at
zero and $t\in\mathbb Q$ varies. Indeed [Triples](../offsets/TRIPLES.md)
excludes a negligible first date by dropping it. Mixed gives
the common curve after passage to the generic locus, and Curve4
then gives this parameter. Use $P=P_3$, $b=\deg P\ge18$,
$m=\operatorname{ord}_0 P$, $e=b-m$. Write q for the number
$q_{33}$ of loops at label 3 from Band, so that
$$
                          e\ge q>b/8 .                           \tag{2}
$$
In particular $q\ge3$ and $b\le8q-1$. Each loop uses a pair of
root occurrences of $P-X$. A root of multiplicity a costs $a-1$
zeros of the derivative and contributes at most $\lfloor a/2\rfloor$
loops. Thus at least q zeros of $P'$ counted with multiplicity occur
over X.

The parameters approach a real $\tau\ne0$ with $P(\tau)=\xi$.
Use one side of this limit. Set $k=\operatorname{ord}_{\tau}(P-\xi)$.
Besides the $m-1$ zeros at 0 and the q above X, the derivative
has $k-1$ zeros at $\tau$. Hence
$$
                   1\le k\le e-q+1 .                            \tag{3}
$$
On a sufficiently small one-sided neighborhood of $\tau$ the
polynomial P is strictly monotone and
$$
      |P(t')-P(t)|\ \gg_P\ |t'-t|^k .                           \tag{4}
$$
This follows by integrating the lower bound for the absolute
derivative, a constant times $|t-\tau|^{k-1}$.

Finally set $H=\gamma N/b$ and $V=v_2(t)$. On these visits
$$
  -\gamma v_3(t)=H+O(1),\qquad A_N=mV+O(1),\qquad
                      .63 H\le V\le H+O(1).                     \tag{5}
$$
The denominator away from three is bounded. Indeed
$v_3(z_N)=-N$ since $3\nmid x_N$, giving the leading-term
formula at three. At every other prime the denominator of
$P(t)$ is trivial, so local leading-term dominance bounds
the denominator of t by a constant depending only on P.
The parameter from Curve4 approaches zero at two, giving
the second formula, since $v_2(z_N)=A_N$. The lower bound
follows from $A_N\ge N$ and $m\le b$, the upper from
bounded real size and the denominator estimate.

## 2. Two visits

Take distinct quadruples with the same data (polynomials,
choice of neighborhood, bounds in (5) and denominator bound)
and $N'\ge N$. Equality would force equal parameters by
monotonicity, and then all dates coincide since $z_n$ is
strictly increasing. Thus $N'>N$. Use primes for the data
of the second visit and put $\Delta=H'-H$. Since $A_{N'}>A_N$,
we have $V'\ge V-O(1)$. The nonzero difference of parameters
has denominator at most $2^{H'+O(1)}$, because the powers of
three require the maximum of their exponents. Its order at two
is at least $V-O(1)$. Consequently
$$
   -\log |z_{N'}-z_N|\le k(H'-V)+O(1)
                              \le k(\Delta+.37H)+O(1).           \tag{6}
$$
On the actual path
$$
  z_{N'}-z_N=\sum_{l=N}^{N'-1}2^{A_l}3^{-l-1},\qquad
                      A_l\le A_{N'}-(N'-l).
$$
Bound the resulting geometric series of ratio $2/3$, using
$A_{N'}\le mH'+O(1)$, to obtain
$$
  -\log |z_{N'}-z_N|
        \ge \gamma N+(N'-N)-A_{N'}-O(1)
        \ge eH-(m-b/\gamma)\Delta-O(1).                         \tag{7}
$$
Combining (6) and (7) gives
$$
  (q-.37)H
  \le(e-.37k)H
  \le(m+k-b/\gamma)\Delta+O(1)
  \le(1.96q+.63)\Delta+O(1).
$$
The last inequality uses (3) and
$.37 b-q+1\le1.96q+.63$. For $q\ge3$ one has
$q-.37>.4(1.96q+.63)$. Therefore $\Delta>.4H$ for
sufficiently late visits with these fixed data.

[Lean](Lacunary.lean) checks this last comparison, allowing the
sum of the fixed errors to be as large as $H/40$. It also checks
that four dates with these successive gaps cannot fit in one
doubling interval.

## 3. A finite number of lists

There are countably many choices of the data in §1. Use rational
endpoints for the external ends of the one-sided neighborhoods,
and integer upper bounds on the constants. For fixed X and P
the possible $\tau$ are among finitely many roots of $P-\xi$.
Enumerate these lists. If no finite initial segment and no
positive $\delta_X$ worked, for each j choose a quadruple
outside the first j lists at $N\ge j$ with left side of (1)
below $N/j$. By §1 a subsequence lies in one fixed list,
a contradiction. Trim finitely many initial terms of each
selected list using §2. This proves the claim.

This argument does not bound the number of lists effectively.
It leaves open whether a single list could have infinitely
many visits.
