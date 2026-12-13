# The first coefficient outside a perfect field

**Proposed written theorem.** Use [MAXIMAL](MAXIMAL.md),
[the inverse arc](INVERSE_ARC.md) and [the pole bound](MAXIMAL_POLES.md).
The perfect field generated over $k=\overline{\mathbb F}_2$ by the
individual coefficients of the maximal deformation is the perfect
closure of a **finitely generated** field. Thus the additional finite
generation assumption in [the pole estimates](EIGENHEIGHT.md) holds.
We use no hypothesis about whether positive trajectories eventually
enter cycles.

## 1. The coefficients and their shifts

Write $P=2^p$, $\ell=3^h$, $W=X^{1/m}$ with m prime to six, and
take the phases $i\ge N$ for which MAXIMAL (9) holds. Put
$$
     \Xi_{i,x}=[X^x]R_i\in t k[[t]],\qquad x\in m^{-1}\mathbb Z .
$$
Let $\theta$ take P-th roots of the coefficients of a series in t,
fixing t, and extend it to the perfect closure of $k((t))$. We have
$$
 \Xi_{i+h,x}=(\theta\Xi_{i,x})^P,\quad
 \Xi_{i,2x}=\Xi_{i,x}^2,\quad
 \Xi_{i+1,2x+1}=\Xi_{i,3x+2}^2 .                                  \tag{1}
$$
Use the first identity to extend the indices i to all integers in
the perfect closure. The other two identities then hold there too.
An odd address means $mx$ is odd. Zero has no support, and all
supported negative odd addresses lie in $(-1/3,0)$ by the pole bound.
Thus the series
$$
               Z_i(W)=\sum_{x\ {\rm odd}}\Xi_{i,x} W^{mx}
$$
are Laurent series in W over that perfect closure.

We use these two finite transcendence degree consequences of the arc.

* For any fixed $i\ge N$ the rotations of $Z_i$ by roots of unity
  of 3-power order generate a field of transcendence degree at most
  d over $k((W))$.
* For the same i there is a polynomial relation over $k((W))$ on
  $Z_{i+jh}(W^{\ell^j})$, $0\le j\le d$.

Indeed add $DF$ in the corresponding spatial variable to recover
the series of [THREE §1](THREE.md). Their shifted versions come from
applying $\Phi$ to $DF_i$ and its rotations or dilations, by
[MAXIMAL §6](MAXIMAL.md). All the original generators lie in the
field of transcendence degree d there. For the rotations lift the
desired roots through $\sigma^i$. Relations pass to the W ordering
since the odd series are bounded below in both exponents. Undoing
$\sigma^i$ if needed amounts to splitting the coefficients over
$k((W^{3^i}))$ and using a nonzero component. Adding or subtracting
the fixed $DF$ has no effect on either assertion.

Let K be the perfect closure of the field generated over k by
$\Xi_{i,x}$ for $N\le i<N+h$ and all x. In fact K is generated up
to perfection by the **positive odd** addresses of phase N alone.
To see this, membership in any perfect field is unchanged by either
legal step of (1), with a forward odd step decreasing the phase
and an even step leaving it unchanged. A nonzero value at a negative
odd address moves to a positive address on the next forward step.
At a positive address taking all available halvings leads to an
odd address. A forward odd step from there gives a positive
ternary unit, meaning $3\nmid mx$ at the new address.

From any such unit y one can take as many inverse odd steps as
desired, each time first doubling e times with $6\le e\le11$ so
that
$$
               2^{e+1}my\equiv 4m\pmod 9 .
$$
This is possible since two generates the units modulo nine.
The next address $(2^{e+1}y-1)/3$ is again a positive unit for
large y. For small positive y one may first take a bounded
additional number of doublings, a multiple of six depending only
on m, to ensure positivity. Each inverse odd step increases the
phase by one. Consequently one can move from **any** integer phase
and any nonzero coefficient to a positive odd address at phase N,
using sufficiently many forward odd steps first and then inverse
steps. In this statement and below one may first strip all
halvings, also at a negative address. Each nonzero coefficient at
any integer phase therefore belongs to K. In particular
$\theta K=K$ by (1).

## 2. Detecting the first coefficient outside a field

For a perfect field $E\supset k$ consider a finite list of Laurent
series $Y_j(W)$ in a common overfield. Suppose the first exponent
of a coefficient outside E in $Y_j$ is $n_j$, with $+\infty$
permitted. Assume a fixed polynomial relation over $k((W))$ with
nonzero evaluated first partials on the variables actually used.
Write $c_j$ for the W-orders of those evaluated partials. If
$\min_j n_j$ is finite and sufficiently large, then
$$
                \min_j(n_j+c_j)\quad\text{is attained twice}.    \tag{2}
$$
Here the cutoff depends on the relation and the fixed series,
independently of E. Truncate each series before its first outside
coefficient, keeping the whole series if there is none. Expand the
polynomial about this tuple. All truncated coefficients belong to E.
The linear coefficients retain their orders and leading scalars.
Every nonlinear term starts no earlier than $2\min_j n_j-O(1)$,
since the W-orders of all polynomial coefficients and inputs are
bounded below. At a unique minimum in (2), the first outside
coefficient of that variable, multiplied by a nonzero scalar in E,
would have to lie in E. This is impossible.

For any dependent list we may take a minimal dependent sublist
and an irreducible relation on it. Write the relation in the
separate powers $Y_j^{2^{b_j}}$ with each $b_j$ maximal possible.
The partials in these variables do not vanish on the tuple by
the minimal polynomial argument of [algebraic slopes §3](ALGEBRAIC_SLOPES.md).
The new first outside exponents are $2^{b_j}n_j$ by perfection
of E. This convention will be used in applying (2).

Here is one consequence for **rotations**. Consider any sequence
of perfect subfields $E_q\supset k$ such that the first outside
exponent $m_q$ of $Z_N$ is finite and tends to infinity. Then
$$
       (m_q)\text{ has at most d limit points in }\mathbb Z_3.     \tag{3}
$$
Indeed fix $L=3^a$. Project $Z_N$ to the L residue classes of W
exponents by averaging its rotations. These projections generate
a field of transcendence degree at most d. The projections for
the classes visited infinitely often by $m_q$ must be algebraically
independent over $k((W))$. Otherwise use a relation as above among
some of them. Choose a variable v minimizing first $b_j$, then
$c_j$. On the infinite subsequence with $m_q$ in class v, the
first outside exponent of every other projection is strictly
larger. The minimum in (2) after taking the powers is therefore
unique for large q, a contradiction. This proves (3), since any
$d+1$ distinct 3-adic limits separate at some finite level.

## 3. A finite list up to shifts

For each $0\le e<h$ choose a relation from §1 at $i=N+e$, in
the separate powers just described. For a sufficiently large
integer B let A consist of all nonzero $\Xi_{N+e,x}$ at odd
addresses with $mx\le B$ in these h phases. This is finite by
the negative bound. Then
$$
                 K=\big(k(\theta^a A:a\in\mathbb Z)\big)^{\rm perf}.
                                                                    \tag{4}
$$
Indeed for the perfect field on the right, which is invariant
under $\theta$ in both directions, if $Z_{N+e}$ has first outside
exponent n, the first outside exponents in its relation are
$$
                       D_j n,\qquad D_j=\ell^j 2^{b_j}
$$
by (1). The $D_j$ are distinct. Thus (2) fails for large n,
with a cutoff independent of B. Taking B larger than all these
cutoffs proves (4).

Consider either sign $s=1$ or $s=-1$ and the increasing fields
$$
               E_q=\big(k(\theta^a A:sa\le q)\big)^{\rm perf},
                               \qquad q\in\mathbb Z.
$$
They satisfy $\theta^s E_q=E_{q+1}$. Suppose the chain does
not stabilize. Then every inclusion is strict, so every $E_q$
is proper in K. By generation from phase N alone, the first
outside exponent $m_q$ of $Z_N$ is finite. It tends to infinity
by (4) and the lower bound on the W-exponents, and it is
nondecreasing. Discard finitely many initial q so $m_q>0$.
The path rules also give
$$
 \begin{aligned}
     m_{q+1}&\le (3/2)^h m_q+O(1) &&\text{if }s=1,\\
     m_{q+1}&\le C m_q+O(1)       &&\text{if }s=-1.                 \tag{5}
 \end{aligned}
$$
For the first, from $m_q/m$ take h forward odd steps, using
halvings as necessary to reach odd addresses including at the
end. Each odd step multiplies by $3/2$ and adds $1/2$. At phase
$N-h$ the coefficient is still outside $E_q$, hence at phase N
it is outside $E_{q+1}$ by (1). For the second, take one forward
odd step, then $h+1$ inverse odd steps with the bounded doublings
of §1. At phase $N+h$ the coefficient is outside $E_q$, and at
phase N outside $E_{q+1}$.

Apply (2) to the dilation relation at phase N. Its consequence is
$$
          \min_j\{D_j m_{q-sj}+c_j\}
                     \quad\text{is attained at least twice}       \tag{6}
$$
for all large q. Indeed $\theta^j\Xi_{N,x}\in E_q$ exactly when
$\Xi_{N,x}\in E_{q-sj}$. The rest of the proof shows that (3),
(5) and (6) cannot all hold.

## 4. A growth lemma for the minimum recurrence

Reindex (6) by $j\mapsto sj$, so that for a finite set of
integer indices J, possibly negative, the recurrence reads
$$
        \min_{j\in J}\{D_j m_{n-j}+c_j\}\quad\text{attained twice},
             \qquad D_j=\ell^{sj}2^{b_j}.                          \tag{7}
$$
Put
$$
    \Lambda=\liminf_{n\to\infty}m_n^{1/n},\quad
    y_n=m_n/\Lambda^n,\quad g_j=D_j\Lambda^{-j}.
$$
The number $\Lambda$ is finite by (5) and at least one.
The smallest $g_j$ occurs at least twice. To see this, take
$\epsilon\downarrow0$ and arbitrarily large t with
$\log y_t\le\epsilon t/2$. Minimize
$\log y_n+\epsilon|n-t|$ over n from a fixed starting index
onward. A minimum exists by the liminf, and its index can be
made arbitrarily large since every fixed finite initial segment
loses to t if t is large enough. At such an index n the
neighboring $y_{n+a}$ are at least $e^{-\epsilon|a|}y_n$.
A unique minimizer j for $g_j$ would give a unique minimum in
(7) at $n+j$, since the additive errors are bounded and
$m_n\to\infty$. This proves the tie. In particular $\Lambda>1$
since the $D_j$ are distinct.

Let $j_L,j_R$ be the least and greatest tied indices,
$w=j_R-j_L>0$ and $g=\min g_j$. At $n+j_R$ divide (7) by
$\Lambda^{n+j_R}$ to compare
$$
              g_j y_{n+j_R-j}+O(\Lambda^{-n}).                    \tag{8}
$$
Both endpoints n and $n+w$ have factor g. All indices outside
$[n,n+w]$ have a strictly larger factor. Define
$$
                 V_n=\min_{0\le a<w} y_{n+a}.
$$
We claim that for a fixed large C,
$$
                         |V_{n+1}-V_n|\le C\Lambda^{-n}             \tag{9}
$$
for all large n.

Call a pair violating (9) bad and put $B_n=\min(V_n,V_{n+1})$.
At a bad pair the lesser endpoint of the full window in (8)
has value $B_n$, and every other value **in that window** is
larger by more than $C\Lambda^{-n}$. For instance, if
$V_n<V_{n+1}$ it is $y_n$ that must give $V_n$. Choose C
larger than twice the bound for the errors in (8) divided by g.
A tie then requires an index outside the window. Thus for some
a within fixed distance of n we have
$$
                         V_a\le y_a\le \tau B_n
$$
with a fixed $\tau<1$, for all sufficiently late bad pairs.
Indeed the strict gap of factors gives this with an additive
$O(\Lambda^{-n})$ which can be absorbed by increasing $\tau$
slightly, since $\Lambda^n B_n\to\infty$.

Walk from the smaller of $V_n,V_{n+1}$ to $V_a$ in steps of one.
The total possible change on good steps is $O(\Lambda^{-n})$.
Thus there must be a bad step. Taking the last one along this
walk gives another bad pair $n'$ with
$$
          |n'-n|\le D,\qquad B_{n'}\le \tau' B_n
$$
for fixed D and $\tau<\tau'<1$. This rule holds past a fixed
starting index. An infinite sequence of such successors would
have distinct indices tending to infinity, growing at most
linearly in the number of steps. The geometric decrease would
contradict $\liminf(\log B_n)/n=0$, which follows from the
same property for $y_n$ by taking a finite window. Thus every
chain must go back to the fixed initial range. In particular
every late bad pair would satisfy $B_n\gg(\tau')^{-n/D}$ by
counting the required steps. Yet there are arbitrarily late
intervals of length $D+1$ with all $B_n$ subexponential, by
taking n with $\log y_n=o(n)$ and using (5) for the next D
indices. Such an interval contains no bad pair and a successor
chain cannot jump across it. This proves (9).

Consequently $V_n=L+O(\Lambda^{-n})$ with $L>0$. A zero limit
would contradict $\Lambda^n V_n\to\infty$. We need the same
approximation on a set of indices in one residue class. Let
r be the least positive integer for which $\Lambda^r$ is rational.
It exists by a tie, and all tied indices are congruent modulo r
by the definition of $g_j$. In particular $r\mid w$.
Set
$$
                 U_n=\min_{0\le a<w/r}y_{n+ar}.
$$
For some residue class there is a subsequence in that class
with $U_n\to L$, by the definition of $V_n$ and
$y_n\ge L-O(\Lambda^{-n})$. Whenever $U_n$ is sufficiently
close to L and n is large, (8) yields
$$
                     |U_{n+r}-U_n|\le C\Lambda^{-n}.               \tag{10}
$$
Indeed a larger difference requires some $y_b$ with a strictly
larger factor than g to be at most
$\tau\min(U_n,U_{n+r})$ by precisely the endpoint argument
above, now ignoring positions of the wrong residue class.
This violates the uniform lower bound $y_b\ge L-O(\Lambda^{-b})$.
Starting sufficiently late on the subsequence, the total possible
change in (10) is smaller than half the chosen neighborhood of L.
Thus the estimate continues indefinitely in that class, giving
$U_n=L+O(\Lambda^{-n})$ there by the subsequence limit.
Choosing an index attaining each such minimum gives an unbounded
set S with bounded gaps, all in this residue class, such that
$$
                         m_n=L\Lambda^n+O(1)\qquad(n\in S).        \tag{11}
$$

## 5. The 3-adic contradiction

The rational number $\Lambda^r$ has denominator greater than one
in lowest terms. Indeed for a positive difference a of two tied
indices, $\Lambda^a$ is $\ell^{sa}$ times an integral power
of two. For $s=-1$ its denominator is divisible by three.
For $s=1$, (5) gives $\Lambda\le(3/2)^h<\ell$, so it has an
even denominator. In either case $\Lambda^r$ cannot be an integer.

Let $\mathcal C$ be the finite set of 3-adic limit points in (3).
Choose $\alpha_n\in\mathcal C$ nearest to $m_n$ for $n\in S$.
Then $m_n-\alpha_n\to0$ 3-adically by compactness. For successive
$n,n+a\in S$, (11) implies that
$$
                          m_{n+a}-\Lambda^a m_n
$$
ranges over a finite set of rational numbers, since a is bounded
and divisible by r. Its difference from
$\alpha_{n+a}-\Lambda^a\alpha_n$ tends to zero 3-adically.
Both expressions range over finite sets, so they agree exactly
for all sufficiently large n in S. Hence
$$
            m_{n+a}-\alpha_{n+a}=\Lambda^a(m_n-\alpha_n).          \tag{12}
$$
Some $\alpha$ recurs. Between two recurrences, (12) implies
$\alpha\in\mathbb Q$ since $\Lambda^a>1$ for the total gap.
All subsequent $\alpha_n$ are rational as well. The denominators
of $m_n-\alpha_n$ are then bounded by finiteness of $\mathcal C$.
Iteration of (12) contradicts this at any prime dividing the
denominator of $\Lambda^r$, unless $m_n=\alpha_n$ eventually.
That is impossible since $m_n\to\infty$. This finishes the proof
that both chains in §3 stabilize.

For clarity, stabilization of both chains gives the claimed finite
generation up to perfection. From the chain bounded above in shift
index, a finite interval of shifts generates the next positive
shift up to perfection, by taking finite expressions for all
members of the finite list. From the other chain a finite
interval generates the next negative shift in the same sense.
Enlarge one interval to cover both lengths and translate the two
expressions to its endpoints. Its perfect field then contains
all further shifts in both directions by induction, hence is K
by (4).
