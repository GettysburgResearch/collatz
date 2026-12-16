# Charge the two children of each merger

**Proposed refinements of [Scale](SCALE.md).** The covering argument
has an elementary improvement using its binary tree. A second
improvement stops the argument with a bounded number of blocks and
uses [the local graph estimate](ADIC_GRAPH.md) there. In the notation
of Scale the conclusions are
$$
 \begin{array}{c|c}
    \text{input} & v_2(h_q(z))\text{ as } n\to\infty \\ \hline
    \text{elementary} &
       \displaystyle \gg \sqrt n\,
       (\log n/\log\log n)^{1/(2(1+\log_2 3))} \\[3pt]
    \text{with the local graph estimate} &
       \displaystyle \gg_\epsilon \sqrt n\,
       (\log n/\log\log n)^{1/4-\epsilon}\quad (\epsilon>0).
 \end{array}                                                     \tag{1}
$$
Here $z\ge1$ is an ordinary integer and
$n=q-\lceil\log_3(2z+1)\rceil$. Both statements hold with the
same right sides for twice the cost $2J$ of **every** reverse
history. They apply with $q$ replacing $n$ at the actual endpoint
$S^q y$ of any fixed positive odd launch $y$.

## 1. Tree accounting

Use [Scale §§1–3](SCALE.md) but replace $D_j$ by $j^\tau$ for
$\tau=\log_2 3$, including $D_0=0$. Then for the same arbitrary
coefficients
$$
              K(c,h)\le(100m)^{20m}X^{1-1/m^\tau},
                 \qquad X=\max(1,N/h).                           \tag{2}
$$
The only step to change in that induction is the bin count (9).
For a fixed record of mergers and finishes write $g_j$ for the
number of blocks at the start of stage $j$. The contribution to
the exponent of $X$ before division by $D_m$ is at most
$$
                  \sum_{j=1}^M(g_j-1)(D_j-D_{j-1})
                     =\sum_{\text{mergers }e}D_{t(e)},           \tag{3}
$$
where $t(e)$ is the stage containing the merger. Indeed $g_j-1$
is exactly the number of mergers still to be made, including at
stage $j$.

All blocks at stage $j$ have size at least $j$, including the
ones produced inside the stage. Thus a merger of sizes $r,s$ costs
at most $\min(r,s)^\tau$ in (3). For $0\le u\le1/2$,
$$
                       2u^\tau+(1-u)^\tau\le1
$$
by convexity and the values at the endpoints. Taking
$u=\min(r,s)/(r+s)$ shows
$$
              r^\tau+s^\tau+\min(r,s)^\tau\le(r+s)^\tau .
$$
Summing over the tree cancels every intermediate block and bounds
(3) by $m^\tau-m\le D_m-1$. The number of records and the constant
factors for subdivisions are unchanged, which proves (2).
Scale §4 with $\sigma$ replaced by $\tau$ proves the first line
of (1).

## 2. Stop at bounded width

Now let $\tau>1$ be arbitrary. Choose an integer $B\ge2$ so large
that
$$
              (B-1)(B+1)^{-\tau}+\sum_{k>B}k^{-\tau}\le1/2 .     \tag{4}
$$
Write
$$
   U=\left\lceil \max(16,B,\lceil\log_2(2N)\rceil)^{B^{CB}}
                                                          \right\rceil ,
$$
with $C\ge1$ as in the local graph estimate. We claim
$$
             K(c,h)\le (100m)^{20m}(2U)^m X^{1-1/m^\tau}.       \tag{5}
$$
For $m\le B$ the number of distinct finite orders is at most
$(2U)^m$. Indeed for a nonzero coefficient list normalize the
minimum order to zero. There are at most $U$ orders below $U$.
For $m\ge2$ all other tuples satisfy one of at most $U$ difference
equations by the local graph estimate, each leaving at most $m-1$
terms of the same kind. Induction from $m=1$ proves the assertion.
All-zero lists have no finite orders.

For $m>B$ use the same covering induction, with $D_j=j^\tau$
and now $M=\lfloor m/(B+1)\rfloor$. Apply the near-subsum test
only through size $M$. After stage $M$ every remaining block has
size greater than $M$, so there are at most $B$ blocks. On each
terminal class the coefficients for their representatives are fixed
and their exponents belong to $[0,N]$. Thus the preceding bound
$(2U)^B$ suffices for this class. All earlier inductions cost at
most the factor $(2U)^m$ in (5), since $N$ stays fixed.

The analogue of the numerator in Scale (9) is bounded by
$$
 \begin{aligned}
   \sum_{j=1}^M(\lfloor m/j\rfloor-1)(D_j-D_{j-1})
        &=\sum_{k=2}^m D_{\min(M,\lfloor m/k\rfloor)}\\
        &=(B-1)D_M+\sum_{k=B+1}^m D_{\lfloor m/k\rfloor}
          \le D_m/2\le D_m-1
 \end{aligned}
$$
by (4). This finishes (5).

For fixed $B$, $\log(2U)=O_B(\log\log N)$ as $N\to\infty$.
With $N=mJ$ and
$m=\lfloor c(\log J/\log\log J)^{1/(1+\tau)}\rfloor$ the extra
log cost in Scale (10) is therefore $O_{B,\tau}(m\log m)$.
Taking $c$ small enough gives $E=o(J/m)$ there, hence
$$
             n\ll_\tau J^2(\log\log J/\log J)^{1/(1+\tau)} .
$$
Inverting as in Scale §4 and taking $\tau>1$ arbitrarily close
to one proves the second line of (1). The constants in this
argument grow with $B$ and it does not include $\epsilon=0$.
