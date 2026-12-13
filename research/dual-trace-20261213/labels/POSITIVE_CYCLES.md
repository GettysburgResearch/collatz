# Positive support above the geometric slope cannot end in cycles

**Proposed written lemma.** This is a counterpart of the
[negative-address argument](ARC_POLES.md). Here the larger
clock is attached to *positive* addresses. We use a pole of a
coefficient function as a second variable and work with formal
series in W. The relevant sparse positions will have
**nonpositive** 2-adic limits after a fixed multiplication.

Let $k=\overline{\mathbb F}_2$, $m\ge1$ prime to six and
$W=X^{1/m}$. Fix positive integers p,h and put
$\beta=p/h>\gamma=\log_2 3$. For $x\in m^{-1}\mathbb Z$,
$i\ge N$, let $\Xi_{i,x}\in t k[[t]]$ satisfy
$$
 \Xi_{i+h,x}=(\theta\Xi_{i,x})^{2^p},\qquad
 \Xi_{i,2x}=\Xi_{i,x}^2,\qquad
 \Xi_{i+1,2x+1}=\Xi_{i,3x+2}^2,                                  \tag{1}
$$
with $\theta$ taking $2^p$-th roots on coefficients and fixing t.
Call x odd if $mx$ is odd. Suppose

* some coefficient is nonzero,
* all supported negative odd x lie in $(-1/3,0)$, and
* for each phase i the distinct rotations by roots of 3-power
  order of
  $$
                Z_i(W)=\sum_{x\text{ odd}}\Xi_{i,x} W^{mx}
  $$
  have a nontrivial finite polynomial dependence over $k((W))$.

Adding to each rotated series any element of $k((W))$ leaves
this dependence condition unchanged. It suffices to assume it
at phases with positive ternary unit support.

**Conclusion.** There is an unbounded T-trajectory of a supported
positive address. Equivalently, if all supported positive
addresses eventually enter cycles, the rotations at a phase
with a supported positive ternary unit must be algebraically
independent.

## 1. Consequences of eventual periodicity

Zero is unsupported by (1). We may work with the first h phases,
reducing larger ones by (1). A forward odd step decreases the
phase by one, first raising it by h if needed. Every supported
positive address has an infinite supported forward path, and
every negative one eventually reaches a supported positive
address by the negative odd assumption. There is a supported
positive ternary unit $y=a_0/m$, meaning $3\nmid a_0$, since
an odd departure has this property. Fix one such y and its
phase i.

Argue by contradiction assuming every supported positive
address eventually enters a cycle. Define, at supported points,
$$
        w_i(x)=\log_2\operatorname{ord}_t\Xi_{i,x}-\beta(i-N),
               \qquad z_i(x)=2^{w_i(x)}/x\quad(x>0).
$$
Both are unchanged by phase reduction. The value of w changes
by $-1$ on a forward even step and $\beta-1$ on an odd one.
Thus z is unchanged on an even departure and is multiplied by
$$
                       \frac{2^\beta}{3+1/x}
$$
on an odd departure from x. Choose $B>0$ large enough that this
factor is at least a fixed $c>1$ for $x>B$.

Every eventual cycle hits $(0,B]$, since a cycle in larger
addresses, repeated h times to restore the phase, could not
preserve z. Hence only finitely many cycles occur. Moreover
$$
                           2^{w_i(x)}\le Cx\qquad (x>0),          \tag{2}
$$
using the finite maximum of z over supported phases in $(0,B]$
and stopping at first entry. If $2^{w_i(x)}\ge\epsilon x$,
there are at most $O_\epsilon(1)$ odd departures before this
first entry.

Every supported coefficient in the first h phases is a binary
power of one of a finite list S of nonzero elements of $t k[[t]]$.
To prove this, consider a cycle traversed enough times to
restore the phase. Write qh for the number of odd steps and a
for its length. The weight identity gives $a=pq$. The coefficient
upon return is $\theta^q$ of the original, by (1), so it is fixed
by $\theta^q$. There are only finitely many cycle coefficients
and all their $\theta$-iterates form a finite list. For any point
leading there, (1) expresses its value as a binary power, possibly
with negative exponent on two, of one of these entries. All
values are in $t k[[t]]$, so only boundedly many successive square
roots are possible. Include those roots which occur in S.
It also follows that each entry of S is periodic under $\theta$.
In particular if
$$
                    \Xi_{i,x}=b^{2^a},\quad b\in S,\quad a\ge0,
$$
then $2^a$ is comparable to $2^{w_i(x)}$ uniformly in the first
h phases.

## 2. A one-variable specialization

Use a k-algebra homomorphism
$$
                        k[S]\longrightarrow k((u))
$$
taking $\Xi_{i,y}$ to an element with a pole. Here is one
construction. This seed is nonconstant, hence transcendental
over k. Localize the finitely generated domain at the nonzero
polynomials in the seed and take a maximal ideal there. The
residue field is a finite extension of $k(\Xi_{i,y})$ by the
field form of the Nullstellensatz. Complete at a place over the
pole of the seed. Its residue field is k since k is algebraically
closed, and expansion at a uniformizer identifies this completion
with $k((u))$. Write $\bar\Xi$ for the specialized coefficients,
and $g>0$ for the pole order of $\bar\Xi_{i,y}$. This
specialization need not commute with $\theta$. We only use it
after equalities in the original coefficient ring.

All coefficients of the finitely many rotated $Z_i$ belong to
$k[S]$. Any polynomial relation over $k((W))$ still holds after
specialization, by reading it one W-coefficient at a time.
Put
$$
       \mathcal O=\{Y\in k((u))((W)):
                 \max(0,-\operatorname{ord}_u[W^n]Y)=o(n)\}.
$$
Use zero for the pole order of zero. This is a ring by the Cauchy product
rule, and we denote its fraction field by $D_0$.

## 3. An additive relation modulo small poles

Use Hasse derivatives in u, taking the coefficient of $v^q$ in
the substitution $u\mapsto u+v$ in each W-coefficient.
They preserve $\mathcal O$ since each derivative of order q
increases pole orders by at most q. Their common constants in
$k((u))((W))$ are $k((W))$, by testing any nonzero u-exponent
with the derivative of order given by its exact binary divisor.

All positive Hasse derivatives of the specialized rotations
$Y_\xi=\bar Z_i(\xi W)$ are in $\mathcal O$. Indeed a binary
power $b^{2^a}$ is killed by derivatives of positive order
$q<2^a$. For a fixed q this leaves only a finite list of
possible nonzero coefficient derivatives by §1.

Now assume the stated polynomial dependence. The minimal leading
monomial argument of [ARC_POLES §1](ARC_POLES.md#1-a-derivative-criterion)
over $D_0$ gives a nontrivial finite combination
$$
                  f=\sum_{\xi,a} A_{\xi,a}(W)Y_\xi^{2^a}
                           \in D_0,\qquad A_{\xi,a}\in k((W)).
                                                                    \tag{3}
$$
Indeed the Taylor map extends to $D_0$, the translations of the
$Y_\xi$ have all their positive Taylor coefficients in $D_0$,
and the same minimality and differentiation argument applies.
We show $f\in\mathcal O$. The last step in the cited argument
must be adapted because here the differentiation is in the
**coefficient** variable.

Choose nonzero $d\in\mathcal O$ with $df\in\mathcal O$.
The derivative product rule gives
$(\partial_u^{[q]}d)f\in\mathcal O$ for all q, since all the
positive derivatives of f are in $\mathcal O$. For any power
$P'$ of two and any integer b, projection in each coefficient
onto u-exponents $b\bmod P'$ is a k-linear combination of
$u^q\partial_u^{[q]}$, $0\le q<P'$. Indeed the multipliers
$\binom{n}{q}\bmod2$ are periodic modulo $P'$ in n, including
negative n by the formal expansion of $(1+v)^n$, and give an
invertible triangular matrix on $0\le n<P'$.

Multiply d by a W-power so its first exponent is zero and
put $b=\operatorname{ord}_u[W^0]d$. Fix $\epsilon>0$.
For sufficiently large n,
$\operatorname{ord}_u[W^n]d+\epsilon n>b+1$. For the finitely
many smaller n choose $P'$ so large that projection onto
$b\bmod P'$ keeps no exponent below b. For the projection $d'$
we still have $d'f\in\mathcal O$. Its constant W-coefficient
has order b and every positive W-index has strictly larger
weighted order using weight $\epsilon n$. The gap is uniform.
Divide by the constant coefficient and use a geometric series
as in ARC_POLES §1. The inverse has weighted orders tending to
infinity, so $\operatorname{ord}_u[W^n]f+\epsilon n$ tends to
infinity. Since $\epsilon$ is arbitrary, this proves the claim.

## 4. Extracting scalar equations and descending to rational functions

For $e>0$ write
$$
         d_{j,e}=[u^{-g2^j}]\bar\Xi_{i,e/m},\qquad
 Q_{\xi,a,j}(W)=\sum_{e>0,\ v_2(e)=a}\xi^e d_{j,e} W^e .
$$
For large j the coefficient at $u^{-g2^j}$ of $Y_\xi^{2^a}$
is precisely $Q_{\xi,a,j}$ by the doubling rule. There are
only finitely many negative W-exponents in the given rotations
and their fixed powers, so these disappear. Since $f\in\mathcal O$,
$$
          2^{-j}\operatorname{ord}_W
                  \sum_{\xi,a} A_{\xi,a} Q_{\xi,a,j}
                                \longrightarrow +\infty.          \tag{4}
$$
In fact for any fixed $C_0>0$ and $n\le C_0 2^j$ the u-pole
order of the n-th W-coefficient of f is eventually strictly
less than $g2^j$, including the bounded initial range.

The $d_{j,e}$ range over a finite subset of k. To see this,
write the original $\Xi_{i,e/m}=b^{2^v}$ with $b\in S$.
Nonzero extraction requires $v\le j+v_2(g)$ by divisibility,
and $v\ge j-O(1)$ by the bounded pole orders of the specialized
list. Thus only a finite set of coefficients of the list, and
their binary powers, can occur. Each has finite Frobenius orbit
in k. Also nonzero extraction implies
$$
                         w_i(e/m)=j+O(1).                         \tag{5}
$$

For $e\le C_0 2^j$ in this support the number r of odd steps
before hitting $(0,B]$ is bounded in terms of $C_0$ by (2)
and (5). If there are l even steps before this hit, (5) and
the bounded terminal weights imply $l=j+O_{C_0}(1)$.
Composition of these steps gives, writing y' for the terminal
address,
$$
        3^r e=2^{l+r}m y'-m C_*,\qquad
        C_*=\sum_{s=1}^r 3^{s-1} 2^{r-s+k_s},\qquad
                           l\ge k_1\ge\cdots\ge k_r\ge0.         \tag{6}
$$
Here $k_s$ count doublings following the s-th reverse odd step,
as in [VECTOR_ROTATIONS](VECTOR_ROTATIONS.md). Take a common
$D=3^{r_{\max}}$ in this range. Every sequence of such e as
$j\to\infty$ has a subsequence on which $D e$ tends 2-adically
to a **nonpositive ordinary integer**. Fix r and pass to a
subsequence for each $k_s$ so it is either fixed or tends to
infinity in (6). In fact every 2-adic limit of $D e$ has this
property by the same extraction.

We can now replace the A in (4) by rational functions, still
not all zero. Take any $k(W)$-linear map from their finite
span to $k(W)$. We verify preservation of (4). For any desired
cutoff $C_1 2^j$ truncate the Q to $e\le C_0 2^j$ with
$C_0>C_1$. Terms beyond the truncation cannot affect the result
through the desired cutoff, either before or after the map.

In the truncated sums remove exactly vanishing nonempty subsets
of monomial terms times A until none remain. These subsets
still vanish after the map. If the smallest remaining exponent
E is $\le C_1 2^j+O(1)$ infinitely often, pass to a subsequence
with $D E\to -b$ 2-adically, $b\ge0$ an ordinary integer.
For any fixed $d\ge0$ with $Dd>b$, the offset $E+d$ must
eventually be absent, by the limit property above. For the
finitely many other offsets stabilize all their terms by the
finite alphabet and bounded multiplicity at each e. Dividing
by $W^E$, the terms at these offsets give a fixed nonzero
Laurent sum by the removal rule. The remaining terms have
orders tending to infinity. This contradicts (4), since the
discarded tail begins at order $C_0 2^j-O(1)$. Thus even
after the map the order exceeds the desired cutoff eventually.
Taking a nonzero coordinate projection and clearing denominators
we may use polynomials $A_{\xi,a}$ in (4).

## 5. Rotations and the final coefficient test

Take a power of three L including the orders of all the
rotations. Choose r larger than every $a+1$ in (3), divisible
by h, with $\theta^{r/h}\Xi_{i,y}=\Xi_{i,y}$, possible by §1.
For any integer c prime to three and any v modulo L take
arbitrarily large l such that
$$
               N_l=(2^{l+r}a_0-c)/3^r\equiv v\pmod L .
$$
This uses that two generates the units modulo $3^r L$.
Set $j=l+r-pr/h$. The $W^{N_l}$ coefficient in (4) must vanish
for large l, since $N_l=O(2^j)$.

Consider a fixed monomial of degree d in one polynomial A,
and put $x_l=(N_l-d)/m$ and $z=-(c+3^r d)/(m3^r)$.
If $d_{j,N_l-d}\ne0$ infinitely often, (5) holds there.
For each fixed u the parities of $x_l$ then agree with those
of z through u steps for l large. With $q=Q_u(z)$ odd departures,
$$
 T^u x_l=T^u z+3^q 2^{l+r-u}a_0/(m3^r),\qquad
 w(T^u x_l)=j+O(1)+\beta q-u .
$$
The phase on the left follows (1) and the constant in $O(1)$
does not depend on u. Apply (2), divide by $2^{l-u}$ and let l
tend to infinity. This bounds $(2^\beta/3)^q$ uniformly in u.
Hence z reaches zero. Exactly as in
[VECTOR_ROTATIONS §1](VECTOR_ROTATIONS.md#1-isolating-a-finite-residual),
there are exactly r odd departures by the 3-adic denominator,
and
$$
                             c+3^r d=m C_*                       \tag{7}
$$
for the carry of (6) with fixed $k_s$.

Conversely each such carry gives a legal inverse path from y
to $x_l$ with l doublings and r odd steps for all sufficiently
large l in the progression. The $l-k_1$ initial doublings supply
the varying part. By (1),
$$
         \Xi_{i,x_l}=(\theta^{-r/h}\Xi_{i,y})^{2^j}
                         =\Xi_{i,y}^{2^j}.
$$
Thus the extracted scalar is the same nonzero power of the
leading pole coefficient of $\bar\Xi_{i,y}$ for every such term.
The condition $v_2(N_l-d)=a$ is $k_r=a$. After cancelling
the common scalar, the coefficient equation becomes
$$
 [Z^c]\sum_{\xi^L=1}\xi^v\sum_a A_{\xi,a}(\xi^{-1} Z^{-3^r})
    \left(H_r(Z^m)^{2^a}+H_r(Z^m)^{2^{a+1}}\right)=0,
$$
where $H_r$ is the series of [ROTATIONS §1](ROTATIONS.md).
Indeed the sum of successive powers selects exactly $k_r=a$.
All exponents are prime to three by (7). Fourier inversion
in v and [independence of the first r squares](ROTATIONS.md#3-independence-of-the-first-r-squares)
force every inner combination to vanish coefficientwise in
these powers. Starting at the smallest a forces every A to
vanish. This contradicts (3) and finishes the proof.
