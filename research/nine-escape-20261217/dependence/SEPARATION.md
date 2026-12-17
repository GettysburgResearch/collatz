# A separated collision permits only a single period

**D12, PROPOSED written proof.** This supplies a step from a
short sum collision to an actual repeat of the observed symbols.
Sections 1 and 2 are elementary. [Wronskian](WRONSKIAN.md) gives
the hypotheses needed for a linear threshold in §3 using only
part 1 of [Symbolic](../bridge/SYMBOLIC.md) and elementary algebra.

Let $Q_0,\ldots,Q_{L-1}$ be integers with $Q_i-\rho i$ of range
S. Use a real slope $\rho$, and set
$q_j=\lfloor j\rho\rfloor$, $\eta_j=j\rho-q_j$.
Take two distinct sets A and B of equal positive cardinality
in $[0,m]\cap\mathbb Z$. Assume their phases together are in
an interval of length less than $2-S$. More generally allow arbitrary
integers $q_j$ with $\eta_j=j\rho-q_j$ meeting the same conditions.
Within **each** set separately, require the phases to have pairwise distance at
least $c>0$. Shared shifts between the two sets are allowed.

Suppose for a fixed real $u>0$, $u\ne1$, we have
$$
     \sum_{j\in A}u^{Q_{i+j}-q_j}
        =\sum_{j\in B}u^{Q_{i+j}-q_j}\qquad(0\le i<L-m).           \tag{1}
$$
The conclusion, under the root assumptions below, is a common
period $d\le m$ for the differences $Q_{i+1}-Q_i$ on the
observed list after trimming at most m entries from the ends.
The separation within each set is the key choice. The argument does not require all entries of A and B
to have separated phases from one another.

## 1. An identity over a function field

Put $c_j=\mathbf1_{j\in A}-\mathbf1_{j\in B}$, let l be the
smallest shift with $c_l\ne0$, and define
$$
                P(T,z)=\sum_j c_j z^{-q_j}T^{j-l}.
$$
All terms with zero coefficients are omitted. For each i the
integers $Q_{i+j}-q_j$ lie in an interval of length less than
two, since they equal $Q_{i+j}-\rho(i+j)+\rho i+\eta_j$.
Thus at most two consecutive integers occur. Since $\sum c_j=0$,
(1) forces the coefficient sum at **each** exponent to vanish.
Consequently for an indeterminate z the sequence $U_i=z^{Q_i}$
satisfies
$$
                    (P(T,z)U)_{i+l}=0\quad(0\le i<L-m)
$$
under forward shift T.

Take $L\ge3m$. Discard the first l and last $m-l-\deg P$ terms
of the list. On the trimmed list take a monic reversible
annihilator f of U of least degree r over $\mathbb Q(z)$, valid
on all contained windows. The trimmed length is
$L'=L-m+\deg P\ge L-m$ and the **same** P acts there from row zero.
The range of $Q_i-\rho i$ cannot increase, and the
reindexing only multiplies U by a possible constant if the
clock is reset. The polynomial P has nonzero constant and leading
terms. It is therefore a valid recurrence on every contained
window of the trimmed list. In particular $1\le r\le m$.

The polynomial f divides P. Indeed extend in
both directions by f. The filtered sequence $P(T,z)U$ is also
annihilated by f and vanishes on at least r consecutive observed
rows, so it vanishes identically. The least two-sided polynomial
is f by minimality on the list, proving divisibility.

## 2. A common pairing of the exponents

Assume each root of f is of the form $\omega z^\lambda$, where
$\lambda\in\mathbb Q$, $\omega\in\mathbb C^*$ and
$$
                         m|\lambda-\rho|<c/2.                    \tag{2}
$$
No bound on the order of $\omega$ is needed.
At any such root, after multiplying by the root to power l,
$$
             \sum_j c_j\omega^j z^{\lambda j-q_j}=0.             \tag{3}
$$
The terms must cancel separately at each exponent of z, by
taking a common denominator of $\lambda$. If j and t have
equal exponent, then
$$
              |\eta_j-\eta_t|=|\rho-\lambda|\,|j-t|<c/2 .
$$
Every class in (3) therefore contains exactly one index in
$A\setminus B$ and one in $B\setminus A$. Each j has at most
one possible partner within distance $<c/2$ in the opposite set.
It follows that **every root gives the same pairing**.

For each pair $(j,t)$, all roots thus satisfy
$$
                \lambda=\frac{q_j-q_t}{j-t},\qquad
                         \omega^{j-t}=1.
$$
In particular the slope is common. Also every such root is
simple in P. Otherwise differentiating $T^lP$ in T and multiplying
by T would give (3) with an extra factor j in each term. Inside
each of the same two-term groups the coefficient sum is now
nonzero.

Let d be the positive gcd of the absolute paired gaps. Then
$1\le d\le m$, $a=d\lambda\in\mathbb Z$ and all roots satisfy
$(\omega z^\lambda)^d=z^a$. Simplicity now gives
$$
           f(T,z)\mid T^d-z^a,\qquad Q_{i+d}=Q_i+a               \tag{4}
$$
on the observed list for f, by the two-sided extension.
This argument uses the sparse polynomial P itself. Bounding
the number of frequencies of f is unnecessary.

## 3. Applying the result to a shortcut orbit

Let $k=|A|=|B|$. By the [Wronskian theorem](WRONSKIAN.md), if
$L\ge C_{k,S,c}m$ then the hypotheses in §2 hold. Thus (4) follows
on the trimmed list. The [general symbolic theorem](../bridge/SYMBOLIC.md)
would also give this for $L\ge C_{S,c}m\log^5(2m)$ using its
external height input. The Wronskian argument avoids that input.

In the shortcut application $Q_{i+1}-Q_i$ is the departure
parity, with $T(y)=(3^e y+e)/2$, $e=y\bmod2$.
Take positive distinct states through the observed list, bounded
by M. Relation (4) makes the first state of the trimmed list
and the state d steps later have the same first $L'-1-d$ parity
bits. Two such integers agree modulo $2^{L'-1-d}$ by iterating
the affine formulas with identical branch choices and odd
initial multiplier. Distinctness forces
$$
                 L\le L'+m\le 2m+1+\log_2 M.
$$
Together with the threshold this gives, for fixed k,S,c,
$L\ll_{k,S,c}m+\log(2M)$ whenever the collision is supplied.

To retain $\gg m^k$ candidate k-element sets when $\rho$ is
irrational and all phases are required in one fixed open arc,
choose k smaller open intervals inside the arc with positive
pairwise separation. Take one shift in each. Each interval has
$\gg m$ hits by bounded gaps for irrational rotation. This
ensures separation separately in the two colliding sets without
limiting a collision to disjoint sets.

See the [shortcut construction](../bridge/SHORTCUT.md) for
propagation of an endpoint sum. It has additional phase and
width requirements. This lemma alone does not produce a collision
on an arbitrary escape.

Run `python3 -B check_separation.py` with SymPy 1.14 for finite checks.
