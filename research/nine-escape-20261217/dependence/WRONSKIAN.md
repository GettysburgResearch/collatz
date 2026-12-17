# A linear threshold for separated sum collisions

**D13, PROPOSED written proof using elementary algebra.**
Use the hypotheses and notation of [Separation](SEPARATION.md)
with $k=|A|=|B|\ge1$, $m\ge1$, $0<c\le1$. In particular the
phase separation is required **within each side** of the collision.
All ranks and recurrences below use characteristic zero.
No algebraic-height estimate is assumed.

**Theorem.** If
$$
                      L\ge 100(1+S) k^2 m/c,                     \tag{1}
$$
then for some $1\le d\le m$ and integer a,
$$
                              Q_{i+d}-Q_i=a
$$
whenever both indices are in the trimmed list of Separation §1.
At most m entries in all are trimmed. This gives the linear
threshold in [Separation §3](SEPARATION.md) and applies to the
[uninterrupted-visit bounds](../bridge/SLOPES.md).
A general short recurrence with many terms need not meet the
separation hypothesis. No assertion about widely separated returns
to a multiplicative interval follows from this lemma.

We use [Symbolic §1](../bridge/SYMBOLIC.md) for the narrow support
of a minimal recurrence. We then work with **one irreducible
factor at a time**. Its mean slope is localized by a determinant.
A tangent derivation and a Wronskian control which monomials can
be linearly dependent on its curve. This last construction uses
the tangent-derivation observation from the symbolic-clock analysis.

## 1. Localizing the mean slope without classifying the roots

Write $L'$ for the trimmed length, reindexing from zero, and let
$U_i=z^{Q_i}$ on this list. Use f and r of Separation §1,
$1\le r\le m$, and put
$$
          s=L'-2r+1,\qquad \epsilon=rS/s,\qquad \tau=2\epsilon.
$$
We have $s\ge L-3m$ and $\epsilon<1/2$. Assign weight
$\rho j+h$ to $T^j z^h$. Part 1 of
[Symbolic](../bridge/SYMBOLIC.md) shows that f belongs to
$\mathbb Q[z,z^{-1}][T]$ and its weights lie within
$\epsilon$ of $\rho r$. In particular its weight range is
at most $\tau$. The proof there uses column replacements and
a diagonal scaling of exterior powers. We do not use the
specializations or height bound from later sections of that note.

Fix a monic irreducible factor H of f over $\mathbb C(z)$ of
degree $e\ge1$ in T and put $G=f/H$. Both H and G have Laurent
polynomial coefficients by Gauss's lemma. Both constant terms
in T are Laurent monomials since their product is a nonzero Laurent monomial.
Here and below a Laurent monomial may have a nonzero scalar
coefficient. Write $H(0,z)=u z^a$ and $\lambda=a/e$.
Weight ranges add under multiplication, since highest and lowest
forms multiply in an integral domain. Thus each of H and G has
weight range at most $\tau$.

Extend the sequence in both directions by f. Its minimal polynomial
remains f over $\mathbb C(z)$ since the initial order-r Hankel
determinant is nonzero. Let $B_i=(G(T,z)U)_i$.
This is a nonzero sequence with minimal polynomial H. A smaller
annihilator times G would contradict minimality of f. Consequently
$$
      D_i=\det(B_{i+j+l})_{0\le j,l<e}\ne0,\qquad
                    D_{i+1}=(-1)^e u z^a D_i .                  \tag{2}
$$
The determinant relation follows by a companion-matrix step.
A zero determinant would give a relation of degree below e at e
consecutive rows, and therefore everywhere by reversibility.

For $0\le i<L'-r+e$, the Laurent exponents in $B_i$ lie in
$\rho i+[w,w+S+\tau]$ for a fixed w, by the weight range of G.
For $0\le i\le L'-r-e+1$ it follows that the exponents of $D_i$
lie in $e\rho i+[w',w'+e(S+\tau)]$ for a fixed $w'$.
Compare a nonzero monomial at $i=0$ with the corresponding
monomial at $i=L'-r-e+1\ge s$ using (2). This gives
$$
                       |\lambda-\rho|\le (S+\tau)/s .            \tag{3}
$$
This is only a statement about the constant term of H.
No monomial form for its roots has yet been assumed.

## 2. The Wronskian bound for a circuit of monomials

Let $K=\mathbb C(z)[t]$ with $H(t,z)=0$. In this field of degree
e over $\mathbb C(z)$, consider a minimally linearly dependent
set of h monomials
$$
                        M_j=t^j z^{-q_j}
$$
over the constant field $\mathbb C$, for distinct indices j.
Call this a circuit. Necessarily $h\ge2$ since $t\ne0$. Put
$J=(h-1)(h-2)/2$. For every two indices j,l in the circuit
we will show
$$
               |\lambda(j-l)-(q_j-q_l)|\le 2J\tau .             \tag{4}
$$

Use the derivation on Laurent polynomials
$$
              \partial=(T H_T) z\partial_z-(z H_z) T\partial_T.
$$
It annihilates H and induces a derivation on K by the quotient
rule. It is nonzero since $\partial z=z t H_T(t,z)\ne0$ by
separability. Its constant field is $\mathbb C$. Indeed if a
constant y were transcendental over $\mathbb C$, the function
field K of transcendence degree one would be algebraic separable
over $\mathbb C(y)$, forcing the derivation to vanish identically.

If $[u_-,u_+]$ is the weight interval of H, write
$$
                  \partial^n M_j=M_j A_{n,j}(t,z).
$$
One may take $A_{n,j}$ of T-degree at most ne, with only
nonnegative T-powers, and Laurent in z with weights in
$[nu_-,nu_+]$. Start with 1 and use the product rule.
Each logarithmic derivative $T\partial_T$ or $z\partial_z$
preserves the exponents it does not kill. Each new multiplier
has support contained in H.

The matrix with columns $\partial^n M_j$ for $0\le n\le h-2$
has every maximal minor nonzero. This is the Wronskian criterion
in characteristic zero. To see it, divide an independent list
by its first entry. The Wronskian is scaled by the appropriate
power of that entry, by triangular row operations from the
product rule. The new first entry is 1, and the derivatives of
the others are independent over constants since a relation
would integrate to a constant. Induct on the list length.

Let $A_j$ be the signed maximal minor omitting column j of
the matrix $(A_{n,l})$ before evaluation at t. Its T-degree
is at most $D=eJ$ and its weight interval lies in
$[Ju_-,Ju_+]$. Its value at t is nonzero. The corresponding
Wronskian cofactor is $A_j(t,z)\prod_{l\ne j}M_l$.
The cofactor vector is proportional to the constant relation
on the circuit, so
$$
              M_j/M_l=\text{constant}\cdot A_j(t,z)/A_l(t,z).
$$

Take norms to $\mathbb C(z)$. The norm of $A_j(t,z)$ is the
resultant in T of the monic H and $A_j$, padding the latter
to degree D. Padding does not change the value since H is monic.
In the Sylvester determinant each product has D coefficients
of H and e coefficients of $A_j$. The sum of their T-indices
is $eD$, by subtracting the row shifts from the column indices.
Thus all its z-exponents lie in the **same** interval
$$
       [(D+eJ)u_- -\rho eD,\ (D+eJ)u_+-\rho eD]
$$
for every j. Its length is at most $2eJ\tau$. This includes
$J=0$, when all the relevant minors are constants.
The norm of $M_j/M_l$ is a nonzero constant times
$z^{a(j-l)-e(q_j-q_l)}$. The shift between the two nonzero
resultants cannot exceed the length of their common interval.
Divide by e to obtain (4).

## 3. Forcing a matched pair and then a period

The sparse polynomial P of [Separation §1](SEPARATION.md)
is divisible by f, so
$$
                          \sum_j c_j M_j=0
$$
in K after multiplying by $t^l$, with l the smallest active
shift. Every active index lies in a circuit of the displayed
monomials. For example, express it in terms of a minimal subset
of the others. There are at most $2k$ active indices, so
$J\le2k^2$. For j and v in any such circuit, (3)–(4) imply
$$
    |\eta_j-\eta_v|
          \le 4k^2\tau + m(S+\tau)/s < c/2                      \tag{5}
$$
by (1), $s\ge L-3m$ and $\tau=2rS/s$.
The separation on each side makes a circuit of three or
more terms impossible. Therefore a two-term circuit exists.
Its ratio is constant, hence for its two indices
$$
                   t^{j-v}=\text{constant}\cdot z^{q_j-q_v}.
$$
So t is a constant times a rational power of z. The power
must be $\lambda$, by (4) with $J=0$.
This works for every irreducible factor H and hence every root
of f. By (3) the strict bound of Separation (2) also holds.
[Separation §2](SEPARATION.md) now gives the same pairing at
all roots, simplicity and the claimed period.

Run `python3 -B check_separation.py` with SymPy 1.14 for finite checks of the
symbolic identities, determinant localization and period test.
