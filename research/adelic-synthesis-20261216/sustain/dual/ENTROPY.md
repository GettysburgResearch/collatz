# Nearly linear logarithmic cost over every finite residue ring

**PROPOSED, conditional on [Middle](MIDDLE.md),
[Dissociated](DISSOCIATED.md), [XOR §1](XOR.md) and
[Arcsine](../renewal/ARCSINE.md), with their outside inputs.**
One can charge a modular approximant by the **entropy of its
coefficient lists** instead of their cardinality. This gives a
much larger lower bound, including for unrelated approximants
at different moduli. All logarithms in entropy are natural.

## 1. A common tensor and two conclusions

Take a fixed invariant Boolean label f of natural mean
$p\in(0,1)$ and $X\to\infty$ integral. Put $R=\log_2 X$ and
$F(i)=f(X+i)$ for representatives $0\le i<X$. Use the same
tensor and slice convention as [Label rank](LABELRANK.md),
$$
         T(i,j,k)=F(i+j+k),\qquad i,j,k\in\mathbb Z/X\mathbb Z.
$$
There is a fixed $\delta_f>0$ with the following properties
for **every** fixed $\epsilon>0$ and all sufficiently large X.
The threshold on X may depend on $\epsilon$.

* Any real or complex slice approximation of squared mean
  error at most $\delta_f$ has at least $R^{3/2-\epsilon}$
  slices.
* For any modulus $m\ge2$, possibly depending on X, consider
  a slice approximation over $\mathbb Z/m\mathbb Z$ that is
  wrong on at most a fraction $\delta_f$ of entries.
  On leg i, write $C_i(i)$ for the list of all isolated
  i-coefficients at i, and similarly on the other two legs.
  For a uniform index on each leg and **any** choice of j as the
  distinguished leg,
  $$
     \boxed{\qquad
          r\log m\ \ge\ \mathsf H(C_i)+r_j\log m+
                        \mathsf H(C_k)\ \ge\ R^{1-\epsilon}.
        \qquad}                                                 \tag{1}
  $$
  Here $\mathsf H$ is Shannon entropy and r is the total
  number of slices, with $r_j$ isolated on j. The empty list has entropy zero.

The second conclusion means $R^{1-o(1)}$ as a lower bound on
the information cost. It leaves open a lower bound by a positive
constant times R. It is not a statement about the description
length of an algorithm for evaluating f.

For the first conclusion fix $0<s<t<1$, put
$J_a=\lfloor X^a\rfloor$, and apply $E_{J_s}-E_{J_t}$ on
the k leg, with forward averages as in Packets. The new
one-variable target has squared norm tending to
$$
  p(1-p)\frac2\pi\left(\arcsin\sqrt{1-s}-\arcsin\sqrt{1-t}\right)>0 .
$$
This is the ordinary-window case of Arcsine (2) applied to the
three terms in the square, since the larger width controls the
cross term. Equivalently the cross term equals the second moment
of $E_{J_t}F$ up to $o(1)$ by transferring the shorter average,
then using [Packets (1)](PACKETS.md) to transfer the longer one.
Cyclic edge costs vanish. The largest squared Fourier coefficient
is $O_\epsilon(R^{-3/2+\epsilon/2})$ by Dissociated (6) with
constant weight. The projection proof of Label rank §2 works
unchanged since the filter has operator norm at most two.
Choosing the squared error below one eighth of this positive
limit proves the first assertion.

## 2. A lacunary entropy bound, including short intervals

Let I be an interval of N consecutive indices, unwrapped if
necessary. Write
$$
       m_C(\xi)=|C|^{-1}\sum_{k\in C}e(k\xi)
                    \quad (\varnothing\ne C\subset I).
$$
Consider the dyadic bands $[2^j/N,2^{j+1}/N)$ in absolute
frequency for $j\ge0$, truncated at $1/8$. On any finite frequency
grid we have
$$
     \sum_{\text{bands }B}\ \max_{\xi\in B}|m_C(\xi)|^2
                                  \ll 1+\log(N/|C|).            \tag{2}
$$
Maxima on empty sets are zero. To prove it choose a maximizing
frequency in each nonempty band and split j modulo three.
In each list of selected frequencies the absolute values grow
by factors at least four. Every nonempty signed sum with signs
$\pm1$ has absolute value between $2/3$ and $4/3$ times the
largest used frequency in absolute value, hence at most $1/6$.

In one list $\xi_l$, $l=1,\ldots,L$, use factors $1+v_l(k)$ with
$$
      v_l(k)=\tfrac12\operatorname{Re}(
                       \overline{m_C(\xi_l)}\,e(k\xi_l)).
$$
The normalized sum of their product over I is $O(1)$. Indeed
the constant term contributes one. Group nonconstant terms by
largest used index l. The sum of absolute coefficients is at
most $2^l$ and each character has normalized mean on I of size
$O((N|\xi_l|)^{-1})=O(4^{1-l})$. This also proves boundedness
when I is a strict subinterval of the period. The factors are
positive, so their product averaged over C is $O(N/|C|)$.
By Jensen and $\log(1+v)\ge v-v^2$ on $[-1/2,1/2]$,
the logarithm of that average is at least
$\sum_l |m_C(\xi_l)|^2/4$. This proves (2).

In a partition of I with cell label C the average of
$\log(N/|C|)$ over a uniform index is exactly $\mathsf H(C)$.
Consequently, if a cyclic function V has squared Fourier mass
at most b in each of the indicated bands, the contribution of
these bands to
$$
      \sum_C\frac{|C|}N\left\|\frac1{|C|}
                  \sum_{k\in C}V(\cdot+k)\right\|_2^2
$$
is $O(b(1+\mathsf H(C)))$ by Parseval. The same bound applies
after subtracting the I-average of translates, by orthogonal
projection. This is a form of the large-spectrum argument
on lacunary sets, with the interval length kept in the bound.

## 3. Averaging on the isolated k-list

Assume $\mathsf H(C_i)+r_j\log m+\mathsf H(C_k)$ is at most $R^{1-\epsilon}$
on an unbounded sequence, with $0<\epsilon<1$. Put
$$
       G=1-2F,\qquad H=\lfloor\sqrt X\rfloor,\qquad M=E_H G.
$$
Partition k into intervals I of length H and discard the last
incomplete one. Then refine each I by its k-list, calling the
nonempty cells C. Sample k uniformly on the retained set and
$k'$ uniformly within the cell of k. Both marginals are uniform
there. The average within-interval entropy of the k-list is
at most $\mathsf H(C_k)/(1-H/X)$ since conditioning on the
interval cannot increase entropy on average, including the
discarded interval in the initial calculation.

For $M_C(y)=|C|^{-1}\sum_{k\in C}G(y+k)$ and similarly $M_I$,
we claim
$$
                     \mathbb E_{I,C}\|M_C-M_I\|_2^2=o(1)       \tag{3}
$$
using the induced size weights. At $|\xi|<\eta/H$ for fixed
$0<\eta<1$, the difference of multipliers has size $O(\eta)$.
Between $\eta/H$ and $1/H$ use the finitely many middle bands.
From $1/H$ to $X^{-a}$ for any fixed $0<a<1/4$, apply (2) with
$N=H$ and [Middle (2)](MIDDLE.md) with loss $\epsilon/2$.
The cost here is $O_{a,\epsilon}(R^{-\epsilon/2})$. The omitted
frequencies above $X^{-a}$ have total energy $O(\sqrt a)+o(1)$.
Indeed $G-E_{J_{2a}}G$ has at most this squared norm by the
pair bound through $\lfloor R/4\rfloor$ for every shift up to
$J_{2a}$, Jensen, and the negligible cyclic edge. On the
omitted range its multiplier on G is bounded below for large X.
Let X tend to infinity first, then let $\eta,a$ decrease to
zero. This proves (3).

## 4. The real test against the modular fit

Write $D=M(G-M)$. By [XOR (3)](XOR.md),
$$
              c_f=\liminf_X\mathbb E_y M(y)^2(1-M(y)^2)>0 .
$$
As in XOR §3, with $y=i+j$ for independent uniform i,j,
$$
        \mathbb E_{i,j,k,k'}D(y+k)G(y+k)G(y+k')
                       =\mathbb E_y M^2(1-M^2)+o(1).            \tag{4}
$$
Indeed replace the conditional mean $M_C(y)$ by $M_I(y)$
using (3), then by $M(y+k)$ using Packets (1). In the resulting
integral of $M^2-GM^3$ one may replace G by M by moving the
shifts onto $M^3$ and using the same estimate.

We need a possibly different partition of the **whole i period**
for each fixed $k,k'$. If $\mathcal P$ is any such partition of
entropy at most $R^{1-\epsilon}$, then uniformly in the partition
and k,
$$
     \mathbb E_j\big\|\mathbb E_i[D(i+j+k)\mid\mathcal P]\big\|_2^2=o(1).
                                                                    \tag{5}
$$
Here the inner norm is over i. To prove this replace D by
$$
       D_{s,t}=M(E_{J_s}G-E_{J_t}G),\qquad 0<s<t<1/2.
$$
The $L^2$ error can be made arbitrarily small in upper limit
by taking $s\downarrow0$ and $t\uparrow1/2$, by the same pair
estimate for the first term and Arcsine (2) for the second.
For fixed s,t the energy of $D_{s,t}$ outside
$$
           X^{-(t+1/2)/2}\le|\xi|\le X^{-s/2}
$$
tends to zero. Here a uniform bound on **individual** coefficients
would not suffice. For the high end use
$\|D_{s,t}(\cdot+1)-D_{s,t}\|_2=O(X^{-s})$ and Parseval.
For the low end take a unit $L^2$ test V on those frequencies.
A shift by $l\le J_t$ changes $M V$ in $L^2$ by
$O(l/H+lX^{-(t+1/2)/2})=o(1)$ by the Lipschitz bound on M
and Parseval. Transfer the difference of averages onto $MV$
to obtain $o(1)$ uniformly over such V.

Each band meeting the remaining range has squared energy
$O_{\epsilon,s,t}(R^{-1+\epsilon/2})$. In fact apply the filter
$E_J-E_{2J}$ of Packets §2 at the reciprocal band scale.
Freeze M, losing $O(J/H)$ pointwise, exponentially small since
$J\ll X^{(t+1/2)/2}$. The other averages commute and have norm
at most one, so [Middle (1)](MIDDLE.md) and the band multiplier
give the asserted estimate. Apply §2 with $N=X$ to obtain (5)
first for $D_{s,t}$, then for D by contraction and the indicated
limits.

Finally for each pair $k,k'$ subtract the two fitted matrices
over the ring. All isolated k terms cancel. Lift residue zero
to $+1$ and **every** other residue to $-1$. Wherever both
fits hold this gives $G(i+j+k)G(i+j+k')$ for all $m\ge2$.
The resulting real matrix has each row determined by the
isolated i-list and the list of differences of the matrices
paired with the isolated j-coefficients, evaluated at i and
these fixed $k,k'$. The latter list has
at most $m^{r_j}$ values. Thus the row partition has entropy
at most $\mathsf H(C_i)+r_j\log m$, uniformly in $k,k'$.
This explains the asymmetric expression in (1). The coefficients
on j alone need not record the complexity of those differences.

For fixed j the lift is constant on that row partition and has
modulus one. By (5) and Cauchy–Schwarz its inner product with
$D(i+j+k)$ is $o(1)$, averaged over i,j. The cost of replacing
the true sign product in (4) by the lift is at most
$8\delta_f/(1-H/X)$ since $|D|\le2$ and both k marginals
are uniform on the retained set. Taking $\delta_f<c_f/16$
contradicts (4) for large X. Decrease this constant if needed
for the real claim. The argument is symmetric in the tensor
legs and the proof holds uniformly in m.

## 5. What an arithmetic upper bound would need to do

Even if every modulus uses a different set of exceptional
cells, the lower bound holds separately at each one. In fact
the only properties of a putative description used in the
modular proof are a low-entropy k partition and a low-entropy
row partition for each matrix difference within its cells.
The rows may be decoded by arbitrary functions on their partition
and the column. The proof tolerates any such encoding with the
same error guarantee.

For the indicator of reaching one, the positive predecessor
density input of [Boundary](../renewal/BOUNDARY.md) would give
$0<p<1$ upon failure of Collatz. A construction at one modulus
with vanishing error and cost $O(R^{1-\eta})$ for some fixed
$\eta>0$ along any unbounded sequence would therefore settle
both types of failure under the inputs used here. No such
construction follows from having a short description of the
shortcut map. The same bound applies to nonconstant labels
invariant above a fixed finite cutoff, by the fixed-cutoff
forms of the input estimates. Any upper construction must
distinguish these from true invariant labels.
