# The giant components of the finite height graph

**Proposed theorem with stated inputs.** Take the shortcut
$T(2n)=n$, $T(2n+1)=3n+2$. At height $Y\ge3$ keep just the
integers $1\le x<Y$. Draw an undirected edge for every $x$ with
$Tx<Y$, from $x$ to $Tx$. Write the component sizes in decreasing
order as $s_1(Y),s_2(Y),\ldots$, padding with zeroes. This graph
requires no iteration outside its vertex set.

For the infinite graph let $d_1\ge d_2\ge\cdots$ be the natural
densities of its connected components in decreasing order, again
with zero padding. This includes *both* escaping and cyclic components.
For independent fair bits let $Q_j$ count ones in the first $j$ and set
$$
 R=\mathbb E\inf_{j\ge0}2^j3^{-Q_j},
 \qquad 0.59298260011018959991<R<0.59298260011018959992.
$$
Then
$$
 \boxed{\quad (s_i(Y)/Y)_i\ \longrightarrow\ R(d_i)_i
               \quad\text{in every }\ell^p,\quad 1<p\le\infty.\quad}       \tag{1}
$$
In particular **$\liminf s_2(Y)/Y=0$ suffices for full Collatz**.
This upper bound is open. Equivalently one can ask for the two-point
connection probability to approach $R^2$, since its actual limit is
$R^2\sum d_i^2$. The fraction $1-R$ missing from the sum of the
limiting masses survives on components of sublinear size. It cannot
be dropped by a sum-norm approximation.

A quantitative geometry statement is available before taking a limit.
For a component $H$ of the height graph write $m(H)=\min H$. Put
$b=22/35$, $\kappa=1-H_2(b)>0$, with $H_2$ binary entropy in bits.
Then
$$
                |H|/Y\ll m(H)^{-\kappa}.                          \tag{2}
$$
With an additional factor $1+\log(Y/m(H))$ this estimate is elementary.
For any fixed $B$, once $Y$ includes connecting paths for every pair
of starts below $B$ which ever meet, all other finite components have
size at most $O(Y B^{-\kappa})$. There is no assumed bound on the
necessary height.

In [PEAKS](../coordinator/PEAKS.md) large nonperiodic fibres have
one selected balanced clock pair. Here the clocks can vary arbitrarily
and the entire connecting path is kept below one cutoff. Compare
[PR 237, MEET](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/MEET.md)
for the connection probability with no height constraint.
[BANDS](../global/BANDS.md) instead detects escape on a specified
time interval by keeping an observation of accumulated loss.

## 1. Inputs and finite geometry

Use [PR 231, RECORD_CONES (3),(5)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md)
with its signed mixing dependencies. Write $D_j=22j-35Q_j$ on
the actual shortcut trajectory. A record at time $t$ means
$D_t>D_i$ for $0\le i<t$, allowing the empty record at zero.
We use its upper bound
$$
   \#\{x<Y:T^t x=u\text{ at some record }t\}\ll Y/u\quad (u\ge3), \tag{3}
$$
and that every nonstandard component has positive natural density,
with the sum giving the natural density of their union. Thus all
densities sum to one. For positivity in the standard component one
can use the lower bound in (3) of that note at the fixed target 4.

We also use the elementary pair estimate
[PR 231, PAIR (1)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md)
just for fixed translation one and zero initial grade gap. It implies
$x$ and $x+1$ lie in the same infinite component outside a set of
density zero. Indeed failure to fuse with equal grades by a fixed
time $n$ depends just on $x\bmod 2^n$: on each parity pair the
grades are fixed and on equal grades the difference at date $n$ is
constant. The density is $O(1/\sqrt n)$, so let $n$ grow.
Consequently in any fixed residue class modulo any fixed integer
every component has its ordinary relative density. Successive classes
give counts differing by $o(Y)$, and the conclusion holds on
subintervals with fixed endpoints after scaling by $Y$.

Each component $H$ of the finite graph either contains a cycle
or has a unique outgoing edge $w\to y$ with $y\ge Y$. Indeed follow
the directed edges until a repeat or exit. The outcome, meaning the
cycle as a whole or the exiting vertex $w$, agrees across every
edge. Conversely a common outcome supplies a connection. An exit
necessarily has $w$ odd and $y=Tw\equiv2\pmod3$, so that even the
external endpoint $y$ specifies $w$ uniquely. Choose target $y$ for
an exiting component, or any cyclic vertex for a cyclic component.
In both cases take paths up to the **first** arrival there.

To prove (2) assume $m=m(H)\ge3$. For every $x\in H$ cut its path
at the first maximum of $D$ including the final date. This is a
record, ending at a vertex $u\ge m$ inside $H$ since the exit step
decreases $D$. On the remaining path of length $j$ from $u$ to $y$,
$D_i(u)\le0$ for all $i\le j$. For each $u$ only one such $j$ is
possible by first arrival. Thus (3) bounds $|H|/Y$ by a constant
times the sum of $1/u$ over those $u$.

For $2^k\le u<2^{k+1}$ and $j\ge k$ we need $Q_k(u)\ge bk$.
The parity dictionary and the binomial upper tail bound the number
by $2^{kH_2(b)}$. For $j<k$ there are $O(\varphi^k)$ possibilities,
where $\varphi=(1+\sqrt5)/2$. Indeed each target has a doubling
predecessor, and only a target congruent to 2 modulo 3 can have a
second predecessor. In this case the doubling predecessor is
congruent to 1 and has just one predecessor. Thus the maximal counts
at successive exact depths obey the Fibonacci upper recurrence,
with bounds 1 and 2 at depths zero and one. As $\varphi<2^{H_2(b)}$,
summing over octaves proves (2).

For the elementary variant of (3) write $\gamma=\log2-b\log3>0$,
$A=3^{Q_t}/2^t$. At a record $A\le e^{-\gamma t}$ and
$$
            Ax\le u\le Ax+C_0,\qquad C_0=1/(2(1-e^{-\gamma})).
$$
This follows by expanding the affine offsets, since every nonempty
suffix has odd fraction below $b$. For $u>2C_0$, necessarily
$1/A\le 2Y/u$, so $t\le\log(2Y/u)/\gamma$. For fixed $t,Q_t$
the interval for $x$ has at most $1+C_0/A$ integers. For fixed $t$
the admissible $1/A$ sum to $O(Y/u)$ by geometric spacing.
This proves (3) with the claimed logarithm, covering bounded $u$
trivially. No analytic estimate is needed for this variant.

## 2. A uniform estimate on delayed exits away from the bottom

Let $\tau=\min\{j:T^j x\ge Y\}$, possibly infinite. For all $M\ge3$
and integers $N\ge0$, some absolute $c>0$ gives
$$
 \frac1Y\#\{x<Y:\tau>N,\ T^i x\ge M\text{ for all }i<\tau\}
                 \ll M^{-\kappa}+e^{-cN}.                        \tag{4}
$$
Here and below $x$ is positive. The event at $\tau=\infty$
means the orbit remains in $[M,Y)$ forever.

It suffices to consider $M>2C_0+200$. If the trajectory stays
forever it is eventually periodic. Over any lap of this cycle the
odd fraction is at least $\log2/\log(3+1/M)>b$ by multiplying the
step factors, so $D$ has a first global maximum. Use its record $u$.
There is no later increase above that maximum, so the preceding
binomial bound with $k=\lfloor\log_2 u\rfloor$ and (3) give
$O(M^{-\kappa})$ in total.

For finite $\tau$ cut again at the first maximum of $D$ through
the exit, with record date $t$, value $u$ and remaining length
$j=\tau-t$. The bounds
$$
    u\le Ye^{-\gamma t}+C_0,\qquad
    Y+1\le(3/2)^j(u+1)
$$
give $t\le\log(2Y/u)/\gamma$ and $\log(Y/u)\le j\log(3/2)+\log2$.
Hence $j\ge c_1(N+\log(Y/u))-C_1$ for absolute positive constants.
In octave $[2^k,2^{k+1})$, use $r$ equal to the smaller of $k$ and
the nonnegative part of
$\lfloor c_1(N+\log(Y/2^{k+1}))-C_1\rfloor$.
Then $r\le j$, and the condition $Q_r(u)\ge br$ allows at most
$2^k 2^{-\kappa r}$ values of $u$ there. By (3) that octave costs
$O(2^{-\kappa r})$ after division by $Y$. For $r=k$ sum from
$k=\lfloor\log_2 M\rfloor$ upward. On the other octaves sum a
geometric series from the largest octave downward to get
$O(e^{-cN})$. This proves (4).

## 3. The height profile

Use a uniform input in $[1,Y)$, and fix an infinite component $C$.
For any fixed $N$, the probability that $x\in C$ and $\tau>N$
tends to
$$
                d_C R_N,\qquad
 R_N=\mathbb E\min_{0\le j\le N}2^j3^{-Q_j}.                    \tag{5}
$$
Indeed on each residue modulo $2^N$ the parities are fixed,
the slope at $j$ is $3^{Q_j}/2^j$ and the affine term is bounded
in terms of $N$ alone. The inequality on the scaled start $x/Y$
therefore cuts at the indicated minimum up to $O_N(1/Y)$.
Use the residue law in §1 and average over the words. Restricting
the source to a fixed subinterval $I\subset(0,1)$ after scaling
simply replaces $R_N$ by
$\int_I\Pr(\max_{j\le N} 3^{Q_j}2^{-j}<1/v)\,dv$,
with normalization by the whole $Y$.

Let $H_C(Y)$ contain the least member of $C$, for $Y$ large enough.
For fixed $M$ above that member, every vertex in $C$ below $M$ lies
in $H_C(Y)$ for all sufficiently large $Y$. Only finitely many
connecting paths are needed. By (4), among the inputs counted by
(5) at most an upper limiting fraction
$O(M^{-\kappa}+e^{-cN})$ can miss $H_C(Y)$. In the other direction,
at most $O(\varphi^N)$ vertices of any one component can exit by
date $N$, by the inverse count in §1. Let $M,N$ grow in the resulting
bounds. This proves $|H_C(Y)|/Y\to d_C R$ and likewise the
subinterval statement. The estimate is for one *exact* component
even when the escaping path makes arbitrarily slow progress.

For fixed $M$ the finitely many $H_C(Y)$ represented below $M$
eventually account for all components with minimum below $M$.
The supremum of all remaining normalized sizes is $O(M^{-\kappa})$
by (2). The unrepresented infinite densities also tend to zero
uniformly as $M\to\infty$ by summability. Matching the finitely many
components and then sorting proves supremum convergence. The sum
of the absolute differences is bounded by two, giving (1) for all
$p>1$. The stated criterion uses positivity of every nonempty
infinite component.

## 4. Finite checks and an elementary sufficient test

Let $A_j=3^{Q_j}/2^j$ for independent bits. For the calculation in
(5) the maximum of $A_j$ is unique, since $3^q=2^k$ requires
$q=k=0$ for nonnegative exponents. At a maximum at date $i$, reverse
the first $i$ bits. Their partial products are all above one and
those of the remaining $N-i$ bits all below one. Thus $R_N$ is
the convolution at $N$ of
$$
   a_i=\mathbb E[A_i^{-1}; A_j>1\ (1\le j\le i)],\qquad
   b_i=\Pr(A_j<1\ (1\le j\le i)).
$$
These are computed with integer path counts by length and grade,
including $a_0=b_0=1$. The error is bounded by
$$
   0\le R_N-R\le\sum_{j>N}\Pr(A_j>1)
        \le\rho^{N+1}/(1-\rho),\qquad
   \rho=0.966>(1+\sqrt3)/(2\sqrt2),
$$
by the square-root moment. [check_exit.py](check_exit.py) certifies
the displayed interval at $N=1600$, compares the convolution with
all words through $N=11$ and checks the outcome partition for
$3\le Y\le256$. The union-find check gives:

| $Y$ | Size containing 1 | Largest other size | Its least vertex |
|---:|---:|---:|---:|
| 1,024 | 439 | 226 | 27 |
| 32,768 | 19,432 | 252 | 703 |
| 1,048,576 | 624,807 | 1,748 | 4,255 |

There is also a weaker test independent of every cited result.
Any component of the infinite graph contains a ternary unit $z$,
by taking one odd step. At each unit $y$ there are at least two
distinct unit predecessors four shortcut steps back. One is
$16y$. For the other take $a\in\{1,2,3,4\}$ so that
$2^a y\equiv1\pmod3$ but $2^a y\not\equiv1\pmod9$.
Of the two exponents of the required parity at most one fails the
second condition. Use $(2^a y-1)/3$ followed backwards by $4-a$
doublings. The odd numerator after division is positive, and the
two predecessors are distinct. Different parents have disjoint
predecessor sets at a common depth by determinism, even on cycles.
All intermediate states are at most $16y$. Iterating shows that the
component of $z$ in the height graph has at least
$2^{\lfloor\log_{16}((Y-1)/z)\rfloor}$ vertices for $Y>z$.
Consequently $\liminf s_2(Y)/Y^{1/4}=0$ would already imply
Collatz by taking $z=1$ and a fixed failing unit. This stronger
size estimate is open as well.
