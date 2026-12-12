# A dense exceptional set of dimension zero for real dilations

**PROPOSED written corollary with the same source qualifications as
[the joint-label theorem](CURVES.md).** We separate two very different
senses of a typical dilation. Let f and g be bounded marks as defined
there, with ordinary means p and q. For \(N\le x<2N\) sampled uniformly
on the integers, write
\[
                  C_N(\lambda)=
           \mathbb E f(x)g(\lfloor\lambda x\rfloor)-pq .
\]
Only sufficiently large N for each positive \(\lambda\) are used.

1. There is a set \(E\subset(0,\infty)\) of Hausdorff dimension zero,
   **common to all such marks**, outside which
   \(C_N(\lambda)\to0\). We can also exclude every algebraic
   \(\lambda\notin G=2^{\mathbb Z}3^{\mathbb Z}\) from E.
2. For any fixed binary f of positive limiting variance \(V=d(1-d)\)
   and \(g=f\), on a dense \(G_\delta\) set of slopes
   \[
          \liminf_{N\to\infty}|C_N(\lambda)|=0,\qquad
          \limsup_{N\to\infty} C_N(\lambda)=V .
   \]
   In particular the set where independence fails can contain a
   dense countable intersection of open sets even though its
   Hausdorff dimension is zero. The indicator of visiting 5 supplies
   such an f by [Applications §2](APPLICATIONS.md#2-the-jump-at-smooth-ratios).
   For the indicator of missing 1, positive limiting variance would
   be equivalent to a counterexample.

## 1. Counting the exceptional frequency tests

We use the grid proof in CURVES with one base function \(P(t)=t\),
column \(A=(1,\lambda)^\top\), rows \((1,0)\) and \((0,1)\),
\(D=1\), \(I=[1,2]\). Algebraicity is used there only in (4).
The following direct estimate replaces (4).

Fix a compact positive slope interval. Use a countable sequence
\(\kappa\downarrow0\) as in §1 of CURVES and, for each such
\(\kappa\), a countable sequence
\(t_*\uparrow(1-\kappa)/\nu\). Fix one pair of choices for now,
so \(\rho=1-\kappa-\nu t_*>0\). In the notation of CURVES the test
frequency becomes \(B_1+\lambda B_2\), where
\[
            B_l=\sum_{j=1}^m 3^{k_j}2^{-n_{t_j}}u_{j,l},
                       \qquad l=1,2.
\]
For every fixed time configuration with the same smallness and gap
conditions as there, each nonzero column of Fourier coordinates
satisfies \(|B_l|\ge N^{-1+\kappa+\rho/2}\) for all large N, by
CURVES (4) in the scalar case. Thus
\[
               |B_1+\lambda B_2|<N^{-1+\kappa+\rho/3}                \tag{1}
\]
requires \(B_2\ne0\) and places the slope within \(N^{-\rho/6}\)
of \(-B_1/B_2\).

Here is a single cover that permits us to choose the total test
duration as small as needed. Fix a positive rational \(\epsilon\).
For every integer n and fixed m, list all the indicated ratios with
\(0\le k_j,n_{t_j}\le Cn\) integral, \(C>2+2/\nu\) fixed, and
\[
                 \prod_{j,l}(1+|u_{j,l}|)\le \exp(\epsilon n).
\]
There are at most \(\exp(\epsilon n+o(n))\) ratios for fixed m.
Indeed round each factor up to a power of two. There are only
polynomially many choices of the rounded sizes and of the dates
and grades. For each list the bound on the number of signed
integers is the product of the sizes times a constant depending on m.
This cover includes the needed tuples for \(n=\lfloor\log N\rfloor\)
as soon as the total interval duration and the auxiliary exponent
\(\xi\) in CURVES are taken so small that
\(2(\sum h_j\log 2/L +m\xi)<\epsilon/2\) eventually.
There is no factor for the number of different N in one such range.

Take the limsup of the cover by intervals of radius
\(\exp(-\rho n/6)\) around the ratios for each m. The sum of
diameters to any power exceeding \(6\epsilon/\rho\) converges,
so the union of these limsup sets over m has dimension at most
\(6\epsilon/\rho\). Intersect the unions for
\(\epsilon=1,1/2,1/3,\ldots\). The intersection has dimension zero.
Off it there is **one** \(\epsilon>0\) for which every fixed m has
only finitely many hits. Choose the common duration cap in CURVES
accordingly, and for each fixed configuration choose \(\xi\) also
small enough. The scalar separation above then excludes (1) for
every nonzero test eventually. We need no onset uniform in m,
in the dates, or in the sequences of prospective grades.

The upper frequency bound of CURVES (4) is unchanged. In its §2
the weaker lower exponent \(\rho/3\) suffices. For instance take
\(\eta<\min(\kappa/4,\rho/30)\), so the summation by parts estimate
there is still \(O(N^{-\rho/4})\). All subsequent arguments use
only the grid laws and the marginal comparisons. Taking the countable
union over the chosen \(\kappa,t_*\) and compact intervals exhausting
\((0,\infty)\) proves the first assertion. Remove algebraic slopes
outside G using CURVES itself, which establishes the conclusion for
each such slope. The same cover permits arbitrary translations keeping
the scales comparable, since they only occur as floor shifts after
the common grid has been sampled.

## 2. Two different limits in every interval

For every **fixed** smooth slope \(\lambda\in G\),
\(C_N(\lambda)\to V\). Indeed the two coordinates agree up to
a bounded rounding, halving and tripling in the sense of
[PR230, INDEPENDENCE §5](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/INDEPENDENCE.md).
For fixed positive rational slopes outside G, \(C_N(\lambda)\to0\).
Both sets of slopes are dense, by irrationality of \(\log_2 3\)
and density of \(5G\), respectively.
The latter slopes all lie outside G by prime factorization.

Fix a positive integer J. Inside every open slope interval choose
one smooth slope and then a sufficiently large \(N\ge J\) with
\(C_N(\lambda)>V-1/J\). At this N all finitely many rounded arguments
are constant in a nonempty interval immediately to the right of
that slope. Thus the union of interiors of these events for
\(N\ge J\) is open and dense. Using the nonsmooth rational slopes
gives the same conclusion for \(|C_N(\lambda)|<1/J\).
Intersect both families over J and apply the Baire category theorem.
On this dense \(G_\delta\) set the claimed limits follow from
\(C_N(\lambda)\le\mathbb E f(x)-d^2=V+o(1)\). Removing any countable
set is also possible.

This argument provides no decision for a prescribed integer orbit
and no construction of a nonconstant exactly invariant binary mark.
