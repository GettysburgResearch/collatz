# A formal parameter from the inverse correspondence

**Proposed written lemma.** This is the inverse counterpart of
[the forward arc lemma](FROBENIUS_ARC.md). It applies when the
known estimate is on the inseparability exponent of the inverse
correspondence. During the construction we take roots of Laurent
series coefficients, potentially increasing the binary denominators
at every degree. Rotation equivariance gives a uniform bound on
all these denominators at the end.

Use $k=\overline{\mathbb F}_2$, $L=k((X))$ and
$\delta X=X^\ell$ with $\ell=3^h$ and $P=2^p$ for positive
integers h,p. Use $\rho_\zeta X=\zeta X$ for roots of unity of
3-power order. On exponents with denominator prime to three, use
the unique roots in this same group. All substitutions fix k.
On formal power series in parameters the superscript $(P)$
raises **coefficients** to P, leaving parameter exponents fixed.
The superscript $[P]$ takes full P-th powers entrywise.

Let $V_\zeta(T)$ and $B(T)$ be columns of s formal series over L
with zero constant terms and linear matrices $v_\zeta,b$, with
$v_\zeta$ invertible. Assume
$$
 \begin{aligned}
 V_{\eta\zeta}&=(\rho_\eta V_\zeta)\circ V_\eta,\\
 (\rho_\zeta B)\circ(\delta V_{\zeta^\ell})
            &= V_\zeta^{(P)}\circ B .                              \tag{1}
 \end{aligned}
$$
On $L_*=\bigcup_{a\ge0} k((X^{1/2^a}))$ use the semilinear map
$$
                   D x=(b\,\delta x)^{1/P}
$$
taking roots of entries. Assume $D^n$ is nonzero for every n.

**Conclusion.** There are m prime to six, an integer $a\ge0$
and a column $H(t)\in t k((X^{1/(m2^a)}))[[t]]^s$ with nonzero
linear term such that
$$
       \rho_\zeta H=V_\zeta(H),\qquad H^{(P)}=B(\delta H).           \tag{2}
$$
If in addition U is a column of series with
$U^{(P)}\circ B=T^{[P]}$, then $U(H)=(\delta H)(t^P)$.
Indeed taking coefficient powers on both sides of that desired
equation gives the same series by (2). The coefficient power map
is injective.

## 1. The leading block

On columns set $Q_\zeta x=v_\zeta^{-1}\rho_\zeta x$. The
linearization of (1) says
$$
          Q_\eta Q_\zeta=Q_{\eta\zeta},\qquad
          Q_\zeta D=D Q_{\zeta^\ell} .
$$
Take the $L_*$-linear spans of the images of $D^n$. They decrease
and stabilize at a nonzero space J. Indeed the next span is
the span of the D-image of the previous one, by semilinearity.
J is stable under every $Q_\zeta$. Choose a basis G of columns
starting with a basis of J. This involves only a bounded binary
denominator as there are finitely many entries. Replace
$$
 V_\zeta(T)\ \text{by}\ (\rho_\zeta G)^{-1}V_\zeta(GT),\qquad
 B(T)\ \text{by}\ (G^{[P]})^{-1} B((\delta G)T).
$$
These are the same changes as writing the unknown H as G times
a new column. They preserve (1) and give block upper triangular
linear matrices. The top blocks of $v_\zeta,b$ are invertible,
and the induced D on the lower quotient is nilpotent.

Temporarily restrict to the top blocks, keeping the same letters.
The second linear identity in (1) is equivalent to
$$
       (\delta v_{\zeta^\ell}) b^{-1}
                         =(\rho_\zeta b^{-1}) v_\zeta^{[P]} .
$$
Thus [forward arc §2](FROBENIUS_ARC.md#2-removing-the-rotations-on-this-block)
applies verbatim to $u=b^{-1}$ in the variable $X^{1/2^a}$
for a sufficiently large fixed a. The transformation rule for u
is $(\delta G)^{-1}uG^{[P]}$ as required there. It gives a
further linear change, with a fixed additional denominator m prime
to six, making the top blocks $v_\zeta=b=I$. Extend this change
by the identity on the lower quotient. From here on all given
series have coefficients in one common $k((X^{1/(m2^a)}))$.
We allow a to grow temporarily during lifting.

A linear coefficient for H can now be chosen as any nonzero
column on the top block over $\mathbb F_P$, zero in the lower
quotient. This solves (2) through degree one.

## 2. The affine equation at the next degree

Suppose H has been chosen through degree $n-1$, $n\ge2$, and
take its higher coefficients temporarily zero. Write
$$
    a_\zeta=[t^n](\rho_\zeta H-V_\zeta(H)),\qquad
    c=[t^n](H^{(P)}-B(\delta H)).
$$
The required coefficient x at degree n obeys
$$
       \rho_\zeta x=v_\zeta x+a_\zeta,\qquad
                     x^{[P]}=b\,\delta x+c,                        \tag{3}
$$
where signs coincide in characteristic two. Equivalently it
must be fixed by the affine maps
$$
   Q_\zeta' x=v_\zeta^{-1}(\rho_\zeta x+a_\zeta),
                      \qquad D'x=(b\,\delta x+c)^{1/P}.
$$
The identities $Q_\eta'Q_\zeta'=Q_{\eta\zeta}'$ and
$Q_\zeta'D'=D'Q_{\zeta^\ell}'$ still hold. Indeed at this degree
(1) on the truncation gives
$$
  a_{\eta\zeta}=\rho_\eta a_\zeta+(\rho_\eta v_\zeta)a_\eta,
  \qquad
  \rho_\zeta c+a_\zeta^{[P]}=
      v_\zeta^{[P]}c+(\rho_\zeta b)\delta a_{\zeta^\ell}.
$$
All defects below degree n are zero, so each defect enters
these identities through a linear matrix only.

Pass first to the lower quotient. Some iterate of $D'$ is
constant there by nilpotence of its linear part. Its constant
value is fixed by $D'$ and by all $Q_\zeta'$ by the identities
just proved. It only uses a fixed finite number of P-th roots.
Lift this value arbitrarily and subtract the lift from the
unknown column, translating the affine system accordingly.
We may solve the remaining top equations with the lower
component zero. Omitting primes on the translated defects,
the equations are
$$
             \rho_\zeta x=x+a_\zeta,\qquad x^{[P]}=\delta x+c .
$$

All the defects at this step lie in one field
$k((X^{1/(m2^d)}))$, uniformly in $\zeta$, for some finite d.
For each nonzero exponent q in that lattice, commuting rotations
give a unique column $x_q$ with
$$
              [X^q]a_\zeta=(\zeta^q-1)x_q .
$$
Indeed some such character value differs from one. The constant
terms of $a_\zeta$ vanish by odd torsion. The second defect
identity implies at every nonzero q
$$
                  x_{q/P}^{[P]}=x_{q/\ell}+[X^q]c,                 \tag{4}
$$
taking off-lattice entries zero. This follows by comparing the
coefficients in $\rho_\zeta c+c=a_\zeta^{[P]}+\delta a_{\zeta^\ell}$
and using a rotation with $\zeta^q\ne1$.

The negative exponents of x are bounded below. At $q<0$ compute
$x_q$ from (4) at $\ell q$, following the chain $q\mapsto\ell q/P$
until it leaves the lattice. The chain is finite by divisibility
by two. If it lasts j divisions within the lattice, all sampled
moduli before exit are at least
$\min(|q|,\ell^j|q|/P^j)$. The latter endpoint is at least
$\ell^j/(m2^d)$ since $P^j$ divides the initial lattice numerator.
This lower bound on the minimum tends to infinity with $|q|$:
for bounded j use the original expression, for unbounded j the
divisibility bound. Thus for sufficiently negative q every
sampled c-coefficient vanishes and $x_q=0$. At zero solve
$x_0^{[P]}=x_0+[X^0]c$ over k. This completes the affine lift.

## 3. A fixed denominator at every degree

The preceding induction and reversal of the linear changes give
a solution in
$$
          t\left(\bigcup_{a\ge0} k((X^{1/(m2^a)}))\right)[[t]]^s .
$$
Return to the **original** $v_\zeta,V_\zeta$ over L.
The homogeneous solutions to
$$
                         \rho_\zeta w=v_\zeta w
$$
in this union form a k-vector space of dimension at most s.
Indeed the scalar invariants under the rotations in the union
are k, by reading individual Laurent exponents. A shortest linear
dependence of k-independent solutions over the union, normalized
to have one coefficient one, must have invariant coefficients
by applying each rotation and using invertibility of $v_\zeta$.
This is impossible. Hence all homogeneous solutions have one
common denominator $m2^a$ by taking a basis.

Now suppose the coefficients of H up to degree $n-1$ use this
same denominator. At degree n the first part of (3) has
inhomogeneous term with this denominator. Split x into exponent
classes modulo $(m2^a)^{-1}\mathbb Z$, using its temporarily
larger finite denominator. Rotations preserve each class, and so
does multiplication by $v_\zeta$ since its entries lie in L.
Every nonzero class therefore solves the homogeneous system,
and must vanish by the common denominator just proved. This
gives the induction, including the homogeneous linear term.
It proves (2) in the claimed fixed field.
