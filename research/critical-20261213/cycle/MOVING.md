# Polynomial separation with a moving third rational number

**Proposed proof conditional on the curve-period Subspace Theorem.**
Use the same external assumptions and field F as [NEAR](NEAR.md).
No verification of the cited results is claimed here. Write
$\gamma=\log 3/\log 2$ and $\delta=A\log 2-p\log 3$ with A and p
positive integers.

**Theorem.** Fix $0<a\le1$ and $C\ge1$. For all sufficiently
large p, if $|\delta|\le p^{-a}$, then
$$
   \boxed{\quad
    \left|\frac{3^p}{2^A}-\frac P Q\right|> p^{-10^{10} C/a^3}
    \qquad (1\le P,Q\le p^C,\quad P,Q\in\mathbb Z).
    \quad}                                                        \tag{1}
$$
The base $P/Q$ may depend on both exponents. The threshold can
depend on $a,C$ and need not be effective. Equivalently one obtains
a power bound on the linear form $p\log 3-A\log 2-\log(P/Q)$
in this range, with a constant factor allowed. Merely inserting
a height of order $\log p$ for the third number in a standard
three-logarithm estimate does not directly give this scale.

The main extra step is to exclude a polynomial relation between
the rational target and the integers p and A. Such a relation
would make a nonzero analytic function of $(1/p,\delta)$ unusually
small. Jets modulo that function in two variables have dimension
linear in the order. This permits many simultaneous savings in the
subspace product even when $p|\delta|$ is large.

## 1. A local analytic bound

Use $T_D=(D+1)(D+2)/2$. Let $G(z,u)$ be a fixed nonzero convergent
power series near $(0,0)$ with coefficients in F and order of
vanishing at most $r\ge1$. For $N=\lceil1000r/a\rceil$ we claim
that eventually
$$
                    |G(1/p,\delta)|>p^{-80N}.                    \tag{2}
$$
If $G(0,0)\ne0$ this is immediate. Otherwise put
$J=\lceil64N/a\rceil$. In the ring of polynomials over F truncated
modulo $(z,u)^J$, the quotient by G has dimension at most $rJ$.
Indeed if its first nonzero homogeneous term has degree $s\le r$,
multiplication by the truncated series embeds the polynomials of
degree less than $J-s$ in the ideal. The first homogeneous term
of any nonzero product survives. The resulting codimension is at
most $T_{J-1}-T_{J-s-1}\le sJ$.

Consequently among polynomials in $z,u$ of degree at most N there
are at least $T_N-rJ\ge N^2/4$ linearly independent ones of the
form
$$
             D(z,u)=B(z,u)G(z,u)+O((|z|+|u|)^J)
$$
near zero, with B polynomial. Choose these polynomials once.
If (2) fails, all the corresponding quantities
$$
                  p^N D(1/p,\delta)
$$
are $O(p^{-63N})$. They are independent F-linear forms on the
integer vector of all monomials in p and A of degree at most $2N$.
Indeed each monomial becomes $p^{N-i}\delta^j$ for $i+j\le N$,
and replacing A by $\delta$ is invertible.

Complete the forms to a basis using coordinate forms. Each added
value is $O(p^{2N})$ since $A\asymp p$. As $T_{2N}<3N^2$, their
total cost is dominated by the saving from $N^2/4$ forms.
The product is bounded by a negative power of p, hence by a
negative power of the vector sup norm. The assumed integer-vector
Subspace Theorem with no finite places gives finitely many proper
rational subspaces. An infinite subsequence in any one of them
would give a nonzero rational polynomial in p and A vanishing
infinitely often. Its top homogeneous part at $(1,\gamma)$
would vanish since $A/p\to\gamma$, contradicting transcendence.
This proves (2).

## 2. Exponential jets

For integers $m,L\ge1$, the map
$$
 (V_0,\ldots,V_m)\ \longmapsto\
      \sum_{i=0}^m V_i(u)e^{-iu}\pmod {u^{(m+1)L}},
                    \qquad \deg V_i<L
$$
is bijective over $\mathbb Q$. Throughout, i is an integer index.
Indeed the functions $u^j e^{-iu}$, $0\le j<L$, are linearly
independent, by letting real u tend to positive infinity after
removing the least exponential index in a purported relation.
Their combinations solve the monic differential equation
$\prod_{i=0}^m(\partial_u+i)^L f=0$. Zero initial jet of length
$(m+1)L$ forces every subsequent coefficient zero by recursion.
The dimensions agree.

For each $1\le i\le m$ we can therefore choose a polynomial
$$
          B_i(u,Z)=Z^i-1+u\sum_{h=0}^m V_{ih}(u)Z^h,
                  \qquad\deg V_{ih}<L,
$$
with rational coefficients such that
$$
                 B_i(u,e^{-u})=O(|u|^{(m+1)L+1}).                 \tag{3}
$$
Use the jet of $(1-e^{-iu})/u$ in the bijection.

## 3. A rational relation

Take
$$
 m=\lceil100/a\rceil,\quad L=\lceil100C/a\rceil,\quad D=2L,\quad
 r=D+(m+1)(D+1),\quad N=\lceil1000r/a\rceil .
$$
We have $100N<10^{10}C/a^3$ by direct substitution. Suppose (1)
fails along a sequence, and write $Z=P/Q$. Then
$|Z-e^{-\delta}|\le p^{-100N}$ and (3) gives
$$
                 B_i(\delta,Z)=O(p^{-a(m+1)L}).
$$

Consider all the integer coordinates
$$
      p^{d-j} A^j P^i Q^{m-i},
           \qquad 0\le j\le d\le D,\quad 0\le i\le m .
$$
First replace A by $\delta$ in this basis, using forms over F.
Whenever $d\le D-L$ and $1\le i\le m$, replace the resulting
coordinate by
$$
                   p^{d-j}\delta^j Q^m B_i(\delta,Z).
$$
These are still independent forms. The constant terms in
$\delta$ of the multipliers replace $Z^i$ by $Z^i-1$ and retain
the coordinate with $i=0$. The remaining terms use strictly
higher degrees $d'\le d+L$, so the transformation is block triangular.

Every output has size $O(p^{D+mC})$, and the replaced ones save
the additional factor $p^{-a(m+1)L}$. Their proportion
$mT_{D-L}/((m+1)T_D)$ exceeds $1/8$. Hence the mean exponent
is at most
$$
               2L+mC-a(m+1)L/8<0
$$
by the choice of m and L. As in §1 the Subspace Theorem now
gives, after passing to an infinite subsequence, a nonzero integer
polynomial H satisfying
$$
             H(p,A,Z)=0,\qquad
             \deg_{p,A}H\le D,\quad \deg_Z H\le m .
$$
Here the third argument is Z because the common factor $Q^m$
has been divided out.

## 4. Eliminating the relation

Define
$$
      G(z,u)=z^D H\left(1/z,\ \gamma/z+u/\log 2,\ e^{-u}\right).
$$
This has no negative powers of z and is analytic with coefficients
in F. It is nonzero. Before putting $Z=e^{-u}$ the rational
substitution is invertible, and the independent exponential
polynomials of §2 cannot cancel identically. More explicitly, at
some power $z^j$, $0\le j\le D$, the coefficient is a nonzero
combination of $u^h e^{-iu}$ with $0\le h\le D$ and $0\le i\le m$.
Its order is less than $(m+1)(D+1)$ by §2. Thus the order of G
is at most r.

At the sampled points, $G(1/p,\delta)=p^{-D}H(p,A,e^{-\delta})$.
Because $H(p,A,Z)=0$ and $A/p$ and Z stay bounded, this value
is $O(p^{-100N})$. This contradicts (2) and proves (1).

The argument is intended to cover the clock range $|\delta|\le p^{-a}$
without requiring $p|\delta|=p^{o(1)}$. In the latter regime the
much sharper rough-part estimate of [NEAR](NEAR.md) is available.
Neither estimate forces descent or excludes all cycles.
