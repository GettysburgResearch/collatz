# A fractional local order rules out a compact machine for the incoming limit

**PROPOSED.** This uses the leading-trit identity of
[Ternary](Ternary.md), the Banach-space criterion in
[CompactMachines](CompactMachines.md) and elementary facts about
formal series in characteristic three. The input and output primes
are both three. The output is the 3-adic limit
$H(y)=\lim_n h_n(y)$ of the ordinary rational trit densities.
Although this H is 1-Lipschitz, the infinite-matrix model suggested by
[the GL source map](GLSources.md) cannot realize it.

## 1. The claim

For $0\le u<3^n$ put
$$
             B_n(u)=(-1)^n\frac{H(u+3^n)-H(u)}{3^n}\bmod3 .
$$
The family of values $B_n(u)$ on all words of n trits, retaining
padding, is **not** a finite-state function of the word. Consequently
no family of compactoid digit operators as in CompactMachines,
over $\mathbb C_3$, with continuous bounded endpoint data, gives
the values $H(m)$ for all nonnegative integers m read in base three.
This also rules out the particular infinite digit machines in the
GL definitions for the full H.

Here is why the implication holds. On words of length n take the
difference of terminal outputs after adjoining high digit 1 and
high digit 0, and multiply each digit operator by $-1/3$.
The scalar series is bounded on every word by the Lipschitz bound.
If the original machine was defined only on canonical expansions,
first allow arbitrary high zero padding. For most-significant-first
reading one can add a waiting state looping at zero and entering
the old machine on the first nonzero digit. For least-significant-first
reading retain the old row and a scalar. On digit zero apply the
old operator to the row and preserve the scalar. On any other digit
apply its operator and replace the scalar by evaluation on the new
row. Start the scalar at $H(0)$ and return it. These are finite-rank
augmentations and preserve compactoidness. For most-significant-first
digits one changes the initial row rather than the terminal column
to take the difference. CompactMachines then makes the output
modulo three finite-state since the three possible residue classes
are separated. A finite-state output function may be read in either
direction by retaining transition maps. We therefore only need the
claim about $B_n$.

## 2. What crossing the last trit does

Extend $B_n(u)$ by the displayed difference formula to all
$u\in\mathbb Z_3$. Write
$$
 V_i(u)=\mathbf1_{3^{i+1}\mid u+1}
                 -\mathbf1_{3^{i+1}\mid2u+1},\qquad
 U_n(u)=\sum_{i=0}^{n-1} V_i(u).
$$
Then for every $n\ge1$, including above both exceptional centers,
$$
                    B_n(u+3^n)=B_n(u)+U_n(u).                   \tag{1}
$$
In the second difference of H at step $3^n$, divided by $3^n$,
only $d_{n+1},d_{n+2}$ of Ternary can contribute modulo three.
The first contributes $-D_{n+1}$ by its exact zero lift sum.
The second contributes $-(-1)^n V_{n-1}$, since the second
difference modulo three is the sum over three lifts and only the
last term $V_n$ of that leading-trit formula survives. Multiplying
by $(-1)^n$ gives
$\sum_{i=0}^{n-2}V_i-2V_{n-1}=U_n$ in $\mathbb F_3$, proving (1).

Difference the equation $2H(u)-H(2u)=3JH(u)$ with
$Jf(u)=\mathbf1_{2u\equiv1\bmod3}f((2u-1)/3)$. By (1) the
doubled step at $2u$ costs $2 B_n(2u)+U_n(2u)$ and the right
side also has a doubled step, now with opposite sign after decreasing n.
Thus
$$
 2B_n(u)-2B_n(2u)-U_n(2u)=-J(2B_{n-1}+U_{n-1})(u).
$$
Since $J U_{n-1}(u)=U_n(u)+U_n(2u)$ by the identity for $V_i$ of
Ternary §3, we obtain for $n\ge2$
$$
        B_n(2u)=B_n(u)-U_n(u)+J B_{n-1}(u).                     \tag{2}
$$

Let $M=3^n$, $0\le u<M$, $v=2u\bmod M$ in the same interval
and $c=(2u-v)/M=v\bmod2$. At $v\equiv1\bmod3$ the lower-level
argument in (2) is $(v-1)/3+cM/3$. Thus
reducing the arguments in (2) gives
$$
 B_n(v)= B_n(u)+\mathbf1_{v\equiv1\bmod3}B_{n-1}((v-1)/3)
                +R_n(v),
 \quad R_n(v)=(c-1)U_n(u).                                       \tag{3}
$$
Indeed the right correction is initially
$-U_n(u)+cJ U_{n-1}(u)-cU_n(v)$.
Define indicator functions $I_{s,l}(v)=\mathbf1_{v\equiv s\bmod 3^l}$
for trit integers s. The two centers of $U_n(u)$ become $-2,-1$
in the v coordinate. Inserting $c=(1-(-1)^v)/2$ into (3) gives
$$
 R_n(v)=(1+(-1)^v)\sum_{l=1}^n
                        (I_{-2,l}(v)-I_{-1,l}(v)).               \tag{4}
$$

## 3. The polynomial identity near one

Use polynomials $S_n(z)=\sum_{u<M}B_n(u)z^u$ and
$R_n(z)=\sum_{v<M} R_n(v)z^v$, using argument z to distinguish
the second polynomial from the array. Equation (3) gives
$$
 S_n(z^2)\equiv S_n(z)-z S_{n-1}(z^3)-R_n(z)
                                   \pmod{(z-1)^{3^n}},           \tag{5}
$$
since $z^M-1=(z-1)^M$. All following limits are coefficientwise
in $t=z-1$ over $k=\overline{\mathbb F}_3$. Set
$T=z/(1+z)$. Along any residue class j of n modulo a multiple
of three put
$$
 X_j=\lim\sum_{l=1}^n T^{3^l}.
$$
This limit exists since each high power is eventually its constant
term at every fixed precision. Passing to the limit gives
$$
                  X_j-X_j^3=T^3-T(1).                            \tag{6}
$$
The limit of $R_n(z)$ on this class is
$$
         R^{[j]}(z)=z^{-2}-z^{-1}+(z^{-1}+z^{-2})X_j .            \tag{7}
$$
For the unweighted difference in (4), summing over a cylinder of
level $l<n$ contributes its initial monomial times
$(z-1)^{3^n-3^l}$, invisible at fixed precision. At $l=n$ the
residues give $z^{-2}-z^{-1}$ in the limit. With the alternating
weight the cylinder of first representative a has sum
$(-1)^a z^a(1+z^{3^n})/(1+z^{3^l})$.
The representatives $3^l-2,3^l-1$ have signs $-1,1$.
The factor $-(1+z^{3^n})$ tends to $-2=1$.
This gives (7).

## 4. What finite states would imply

If the arrays were finite-state on words read from the low trit,
there would be a row vector v, a column w and matrices $M_0,M_1,M_2$
over $\mathbb F_3$ with
$$
 S_n(z)=v M(z) M(z^3)\cdots M(z^{3^{n-1}})w,
               \qquad M(z)=M_0+zM_1+z^2 M_2 .
$$
Use transition matrices of a deterministic machine with its output
column. Choose p a multiple of three and of the eventual period of the
powers of the finite matrix $M(1)$. All column products without v
converge along each residue class j modulo p in $k[[t]]$ since
every sufficiently late factor equals $M(1)$ at fixed precision.
Write $W_j$ for the limiting columns, $S^{[j]}=v W_j$. They satisfy
$$
                W_j=M(z)W_{j-1}^{(3)}
$$
with entrywise cubes and cyclic indices. All entries are algebraic
over $k(z)$. Indeed the field L generated by z and all these
entries satisfies $L=L^3(z)$, so $[L:L^3]\le3$. For a field
finitely generated over the perfect field k, this degree equals
$3^r$ where r is transcendence degree. To see this first use a
transcendence basis and the monomials with exponents below three,
then observe that a finite extension has the same degree after
cubing. As z is transcendental, r is one.

Write $S_j^*=S^{[j]}$ to simplify the next argument. Passing to
the limit in (5) now forces a **finite cyclic family of algebraic
series**
$$
     S_j^*(z^2)= S_j^*(z)-z S_{j-1}^*(z)^3-R^{[j]}(z).           \tag{8}
$$
The substitution $z\mapsto z^2$ is continuous on the formal series
at 1, and the coefficients of the limiting $S_j^*$ lie in
$\mathbb F_3$.

## 5. The obstruction at minus one

We record the precise local feature of every branch of (7).
By a branch at a nonzero point $z_0$ we mean an embedding of the
algebraic functions over $k(z)$ into an algebraic closure of the
Laurent series at $z_0$. Use the extension of the valuation with
$v(z-z_0)=1$. Away from $-1$ all branches of (7) are ordinary
power series. Indeed the right side
of (6) is regular there. A root of the equation for regular
right hand side is regular, by choosing a constant root in k and
lifting coefficients using the nonzero linear term. This accounts
for every root.

At $z_0=-1$ **every branch** of $R^{[j]}$ equals a regular power
series plus a term of valuation exactly $2/3$. Put $X'=X_j+T$.
Then $X'-X'^3=T-T(1)$, so $v(X')=-1/3$ by the simple pole of T.
Also $(z^{-1}+z^{-2})T=z^{-1}$. Thus the nonregular part in
(7) is
$$
                         (1+z) z^{-2} X' .
$$
This has valuation $1-1/3=2/3$. A test for poles alone would
overlook this fractional order.

## 6. Pulling the local feature through roots of unity

A finite family of algebraic power series in $k[[z-1]]$ has all
branches regular away from finitely many points. For this assertion
one can first check separability. If a series f has $f^{3^r}$
separable, the field $k(z,f^{3^r})$ contains f by the basis argument
in [Contact §2](Contact.md), using $1,t,t^2$ and Laurent expansions
in t for each successive cube root. Such r exists by stripping
inseparable powers from the irreducible polynomial. Avoiding zeros
of leading coefficients and discriminants, every specialized root
is simple and lifts to a power series by coefficient recursion.

Suppose (8) holds and put $K=k(z,(S_j^*(z))_j)$ of finite degree d.
Take a large power $q=2^m$ and form
$$
      K_q=k(z^q,(S_j^*(z^q))_j)\subset k((z-1)).
$$
It has degree d over $k(z^q)$ by substitution. The extension
$K_q(z)/K_q$ has degree at least $q/d$ by the tower law and is
Galois, since it splits $X^q-z^q$ and contains all q-th roots of
unity. Its automorphisms act by $z\mapsto\zeta z$ for a subgroup
of q-th roots of unity of that size. Choose a generator of this
subgroup, so $\zeta$ has order $2^L$ tending to infinity with m.
In particular $\zeta$ avoids the finitely many exceptional points
of the $S_j^*$.

Apply this automorphism fixing $K_q$ to the identities (8) at
$z,z^2,\ldots,z^{2^{m-1}}$. More precisely extend the embedding
to the finitely many intermediate algebraic functions into an
algebraic closure of $k((z-1))$. Such an extension is obtained by
adjoining roots of their successive minimal polynomials. At the
start the images of the $S_j^*(z)$ are regular power series in
$t=z-1$, since the new coordinate $\zeta(1+t)$ is centered at
$\zeta$. At the end the images of $S_j^*(z^q)$ are still the
original regular series, since they were fixed.

There is exactly one stage $i=L-1$ at which the new coordinate
$\zeta^{2^i}(1+t)^{2^i}$ is centered at $-1$. Its linear
coefficient is nonzero, as for every other stage, so local
valuations are unchanged. Before this stage all quantities in (8)
are regular. At this stage §5 inserts a term of valuation exactly
$2/3$ modulo regular power series into **each** updated entry.
At every subsequent stage the forcing is regular and the cubed
entry contributes, beyond its regular part, a term of valuation at
least two. The uncubed entry retains its term of order $2/3$.
No cancellation at that order is possible. This contradicts the
regular terminal series and proves §1.

The conclusion is an obstruction to a compact representation of
a specific local limit. It does not preclude other analytic
representations of the real trit law or a compact description of a
different observable such as the eventual basin label.

[Finite replay](ramification_check.py) checks (1)–(4) at every trit
word through depth eight from the original table and verifies the
simple zero of the coefficient in §5.

[Order](Order.md) obtains the limiting series independently of the
finite-state hypothesis and proves quantitative lower bounds for
finite representations.
