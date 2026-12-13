# Each reduced slope carries at least its denominator in parameters

**Proposed written lemma.** Use either the field in
[algebraic slopes §4](ALGEBRAIC_SLOPES.md) or the field in
[maximal slope §3](MAXIMAL.md), with its own reduced fraction
$p/h$. Write $P=2^p$, $\delta=\sigma^h$, and s for the length of
the relative p-basis of the field. Then the stable rank R of the
leading products in that construction satisfies
$$
                   h\mid R,\qquad h\le R\le s\le d.               \tag{1}
$$
There are simultaneous equivariant arcs in R formal variables whose
matrix of linear coefficients has rank R. This is a property of the
formal construction. It does not on its own exclude mixed slopes.

## 1. A filtration by phases

Write J for either field. We use subfields $J_t$ indexed by
integers $t\ge0$ such that
$$
                 J=J_0\supset J_1\supset\cdots,
                   \qquad J_{t+h}=J_t[1].
$$
As in the cited notes $J[1]=AJ^2$, and $E_n J=A\sigma^n J$
acts invertibly on the rotation-stable fields for $n\in\mathbb Z$,
with the inverse defined there.

* In the forward case put
  $$
   J_t=\{y\in M:\sigma^n y\in M[\lfloor(np+t)/h\rfloor]
                                      \text{ for every }n\ge0\}.
  $$
  Here $J_{t+h}=J_t[1]$ follows by the same binary decomposition as
  in algebraic slopes §4. Explicitly any $y\in J_{t+h}$ lies in $M[1]$
  by $n=0$. Split $y=y_0^2+Xy_1^2$. After applying $\sigma^n$ the
  two terms have different parity of exponents, so
  $\sigma^n y_0,\sigma^n y_1\in M[\lfloor(np+t)/h\rfloor]$ after
  discarding a monomial. The reverse inclusion follows by squaring.
  We have $\sigma^n J_t\subset J_{t+np}$ by definition.
* In the reverse case put
  $$
     J_t=\bigvee_{n\ge0}E_{-n}(N[C+\lceil(np+t)/h\rceil])
  $$
  with $C,N$ as in MAXIMAL. The shift by h follows by commutation
  of binary powers with $E_{-n}$ and composita. We have
  $J_{t+np}\subset E_n J_t$ term by term, using the term with
  index increased by n on the right.

Choose a relative p-basis G of J adapted to the flag
$J_0\supset\cdots\supset J_h$. Starting with $J_h=J[1]$, move in
descending order of t and enlarge the independent list so as to
generate $J_t$ over $J[1]$. Assign phase t to all entries added at
that stage. This works by the square-basis argument of algebraic
slopes §1. Write $\nu(b)$ for the phase of entry $G_b$.

For any field $E_n J$ use the expansion $\Theta_n$ in its basis
$\sigma^n G$ and formal variables T, as in MAXIMAL. For
$y\in E_n J_{kh+t}$, $0\le t<h$, the expansion uses only
$$
                         T_b^{\,2^{k+\mathbf1_{\nu(b)<t}}}.         \tag{2}
$$
In fact for $k=0$ this follows from the generating sets of
$E_n J_t$ over $(E_n J)[1]$. For general k use $J_{kh+t}=J_t[k]$.

## 2. Leading maps between phases

In the forward case set
$$
     c=p,\qquad W_n=\Theta_0(\sigma^n G)-\sigma^n G .
$$
In the reverse case set $q=\lceil p/h\rceil$ and
$$
     c=hq-p,\qquad
     W_n=\Theta_n(G^{[2^{qn}]})-G^{[2^{qn}]} .
$$
Square brackets on powers denote full entrywise powers, parentheses
on powers denote powers of the coefficients only. In both cases
$c\ge0$ and $\gcd(c,h)=1$. For $0\le t<h$ put
$$
       t_n=(t+nc)\bmod h,\qquad k_n(t)=\lfloor(t+nc)/h\rfloor.
$$
The row of $W_n$ at any entry of phase t uses only (2) with
$k=k_n(t)$ and threshold $t_n$. In the forward case this is
$\sigma^n J_t\subset J_{t+np}$. In the reverse case use
$$
                  J_{t+hqn}\subset E_n J_{t+nc}.
$$

Define $L_n(t)$ to be the matrix whose rows come from phase t of
$W_n$ and whose columns are the coefficients of $T_b^{2^{k_n(t)}}$
for $\nu(b)=t_n$. These rectangular matrices satisfy
$$
 \begin{aligned}
    L_{n+m}(t)
       &= (\sigma^m L_n(t)) L_m(t_n)^{[2^{k_n(t)}]}
                                        &&\text{in the forward case},\\
    L_{n+m}(t)
       &= L_n(t)^{[2^{qm}]}(\sigma^n L_m(t_n))^{[2^{k_n(t)}]}
                                        &&\text{in the reverse case}.
 \end{aligned}                                                     \tag{3}
$$
Indeed the series compose according to
$$
    W_{n+m}=(\sigma^m W_n)\circ W_m,\qquad
    W_{n+m}=W_n^{(2^{qm})}\circ(\sigma^n W_m),
$$
respectively, by uniqueness on a relative p-basis. In the reverse
case apply $\Theta_{n+m}$ after the $2^{qm}$ power on $E_n J$.
On the basis $\sigma^n G$ its displacement is $\sigma^n W_m$,
giving the stated composition on $G^{[2^{qn}]}$.

To check which terms contribute, a factor of the allowed type (2)
with intermediate phase e has after substitution total degree at
least
$$
                 2^{k_n(t)+\mathbf1_{e<t_n}+k_m(e)}
                        \ \ge\ 2^{k_{n+m}(t)}.
$$
This last inequality is the carry rule for addition modulo h.
Thus no product of two or more such factors contributes.
For the final column of phase $r=t_{n+m}$ the exponent in the
bound must be increased by another $\mathbf1_{r<e_m}$. Its excess
over $k_{n+m}(t)$ is now
$$
 \mathbf1_{e<t_n}
 +\left\lfloor\frac{r+e-t_n}{h}\right\rfloor
 +\mathbf1_{r<((r+e-t_n)\bmod h)}
                 =\mathbf1_{e\ne t_n}.
$$
Only intermediate phase $t_n$ survives. This proves (3).

## 3. The stable rank

Order the basis by increasing phase. For $n=ah$ the leading matrix
of $W_n$ at degree $2^{ac}$ is block upper triangular by (2),
with diagonal blocks $L_{ah}(t)$. In the forward case it is $u_a$
of the forward arc lemma. In the reverse case it is
$(b_a')^{[2^{ac}]}$ with $b_a'$ from MAXIMAL (7), since
$W_{ah}=B_a^{[2^{ac}]}$ there. In either case the total matrix
is nonzero for every a by the respective leading product argument.

The total ranks and the diagonal block ranks are nonincreasing
with a. Moreover their eventual values R and $r_t$ satisfy
$$
                       R=\sum_t r_t .
$$
For details, work over the union of $k((X^{1/(2^i3^j)}))$ for
$i,j\ge0$, where $\delta$ and squaring are automorphisms.
In the forward case use the semilinear map
$x\mapsto\delta^{-1}(u_1x^{[P]})$, whose a-th iterate is
$\delta^{-a}(u_a x^{[P^a]})$. In the reverse case use
$x\mapsto(b_1'\delta x)^{[1/P]}$, with a-th iterate
$(b_a'\delta^a x)^{[1/P^a]}$. Thus the total and diagonal ranks
above are ranks of iterates on a vector space and its successive
quotients in an invariant flag. The eventual rank is additive
through an invariant subspace. Indeed the stable image I maps
onto the stable image in the quotient. The intersection of I
with the subspace maps injectively to itself, hence bijectively
by finite dimension and the automorphism on scalars. It is
therefore exactly the stable image on the subspace.

For any fixed $j<h$, split $ah=j+(a-1)h+(h-j)$ in (3).
The rank of $L_{ah}(t)$ is bounded by that of
$L_{(a-1)h}(t_j)$, so $r_t\le r_{t_j}$. Since c is coprime to h,
all these eventual ranks agree. Their sum is positive, proving (1).
The result does not depend on the adapted choice of basis, since a
change of basis conjugates the formal maps by series with invertible
linear parts, with the appropriate substitutions or powers on the
coefficients.

## 4. Simultaneous parameters

In the leading normalization of either
[the forward](FROBENIUS_ARC.md) or
[the inverse](INVERSE_ARC.md) arc lemma, the invertible block
has size R. Use $R$ variables $t_1,\ldots,t_R$ and take the first
order column of H to be the column of these variables on that
block, zero on the quotient. The normalized linear identities
hold. At each higher total degree every monomial gives a separate
copy of the same affine problem in the cited lemmas. In the forward
case all terms in U use P-th powers of the variables, so one reads
the coefficient of $t^{P\alpha}$ for the unknown at multi-index
$\alpha$. In the reverse case coefficient powers do not change
the multi-index. Thus the degree induction applies without any
new compatibility equations. The fixed denominator argument of
the inverse lemma applies one coefficient at a time with the same
homogeneous solution space. Undoing the linear changes preserves
rank R.

Equivalently $\Phi G-G$ has Jacobian of rank R at the parameter
origin. Some R components are algebraically independent over the
constant coefficient field, by the formal inverse theorem, or
directly by substituting in a lowest nonzero homogeneous part.
