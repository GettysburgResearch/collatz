# A stable inverse for the parity-folding step

**Explore · PROPOSED.** The coalescence observation of
[Signed](../cutoff/Signed.md) has a quantitative form. We
pay nine extra binary digits per step. A fixed contraction
factor then applies to arbitrary signed input measures,
allowing an error for failure of invariance. The proof
uses a dual inequality on just 256 residue classes and
does not need uniqueness of the finite lifts in Signed.

On $\mathbb Z_2$ define $T(2x)=x$, $T(2x+1)=3x+2$,
$\Omega(2x)=6x+1$, $\Omega(2x+1)=2x+1$.
For a finite signed Borel measure $\mu$ put
$$
 M_j=\|\pi_j\mu\|,\quad V_j=\|\pi_j\Omega_*\mu\|,\quad
 E_j=\|\pi_j(\mu-T_*\mu)\|.
$$
Here $\pi_j$ projects modulo $2^j$ and the norm is total
variation with no factor of one half. We claim that for
**every** $j\ge8$,
$$
 \boxed{128M_j\le127M_{j+9}+329V_{j+9}+560E_{j+8}.}               \tag{C30}
$$
In particular on finite signed invariant laws,
$$
                 \|\mu\|\le329\|\Omega_*\mu\|.                 \tag{C31}
$$
For any $n\ge1$ the finite-resolution version is
$$
 M_j\le(127/128)^nM_{j+9n}+329V_{j+9n}+560E_{j+9n-1}.             \tag{C32}
$$
Thus subtraction of two empirical laws can be handled
directly, with the error of invariance on the right. The
coefficient 329 is a witness. We have no optimality claim.

## 1. The finite dual certificate

Use the three maps $D(x)=2x$, $B(x)=6x+1$, $\phi(x)=9x+2$.
Let $C$ be the union of the eleven classes
$$
     30,46,59,110,118,158,174,187,190,219,238\pmod{256}.
$$
On all of $C$ one has $T^8x=T^8\phi(x)$. Indeed for each
displayed representative $x$, the two eight-step endpoints
coincide and the first path has exactly two more odd departures.
Adding $256z$ to $x$ preserves both lists of parities up to
those departures. With $r$ odd departures on the first path,
both endpoints change by $3^r z$.

The explicit function $g$ given by the tuple `G` in
[check_stability.py](check_stability.py), indexed from zero
and extended modulo 256, has $0\le g\le37$ and satisfies
$$
 1\le54\mathbf1_C(x)+g(x)+g(\phi(x))-g(D(x))-g(B(x))            \tag{C33}
$$
for every $x$. The proof by finite enumeration is included
in the script. Run `python3 -B check_stability.py`. It computes
the two itineraries at every representative, prints the eleven
merger residues and verifies all 256 inequalities by integer
arithmetic. The minimum of the right side is one. To find
such a table one can search the integer linear inequalities
(C33) with coefficients $A,G_0$ in place of $54,37$,
minimizing $A+2G_0$. Only the displayed table and the
finite verification are needed.

## 2. Using variation at different precisions

Set $L=j+8$ and abbreviate $H=M_j$, $V=V_{L+1}$,
$E=E_L$. Let $\alpha$ be the pullback of the even restriction
of $\mu$ under $D$, and put $\nu=\Omega_*\mu$,
$\omega=\mu-T_*\mu$. As $\Omega D=B$, $TD=I$, $TB=\phi$,
we have
$$
 \mu=D_*\alpha-B_*\alpha+\nu
    =\alpha-\phi_*\alpha+T_*\nu+\omega.                          \tag{C34}
$$
Write $\lambda=|\pi_L\alpha|$,
$N=\|\pi_L\alpha\|$. All pushforwards of this positive
finite vector are taken at precisions where the maps are
well defined. At level $L+1$ the images of the $L$-bit
residues under $D,B$ are bijections to the two disjoint
parity classes. The first equality of (C34) gives
$$
                           2N\le M_{L+1}+V.                       \tag{C35}
$$

The merger supplies
$$
                 2\lambda(C)\le2N-H+V+9E.                        \tag{C36}
$$
To see this, the second equality in (C34) yields
$$
 \mu=(T^8)_*\alpha-(T^8\phi)_*\alpha
          +(T^9)_*\nu+\sum_{i=0}^8 (T^i)_*\omega .
$$
Project to level $j$. The two main terms cancel on $C$
and have combined norm at most $2(N-\lambda(C))$
elsewhere. A shortcut step costs just one input digit,
so the remaining terms have total norm at most $V+9E$.

The other terms in (C33) satisfy
$$
 \langle g,\lambda+\phi_*\lambda-D_*\lambda-B_*\lambda\rangle
                 \le37(2N-H+2V+E).                              \tag{C37}
$$
Here and in the verification of (C37) all vectors can be
projected to level $j$ after taking the indicated absolute
values. For clarity let $\sigma=|\pi_j\mu|$. From the second
equality in (C34), the projection to $j$ of
$$
    \lambda+\phi_*\lambda+T_*|\pi_{L+1}\nu|+|\pi_L\omega|
$$
dominates $\sigma$. The excess has mass $2N-H+V+E$.
Since $0\le g\le37$, the integral of $g$ against
$\lambda+\phi_*\lambda-\sigma$ is at most 37 times that
mass. By the first equality in (C34), the projection of
$D_*\lambda+B_*\lambda+|\pi_{L+1}\nu|$ also dominates
$\sigma$. The integral of $g$ against
$\sigma-D_*\lambda-B_*\lambda$ is therefore at most $37V$.
This proves (C37). In particular no equality between
the variation of a projection and the projection of the
variation was used.

Integrate (C33) against $\lambda$ and use (C36) and (C37)
to obtain
$$
 N\le 27(2N-H+V+9E)+37(2N-H+2V+E)
      =128N-64H+101V+280E .
$$
Twice this inequality and (C35) give (C30). Iteration,
using monotonicity of the projected norms, gives (C32).
For (C31) pass to the limit in (C30), using that projected
norms increase to total variation. For example, continuous
functions are uniformly approximable by functions of finitely
many digits, so the variation norm can be tested using just
those functions.

## 3. Scope

This gives an additional way to use the observations of
[Torsion](../cutoff/Torsion.md) when **the parity-folded
input** can be bounded. For example, (C32) bounds the difference
of two empirical laws using the sum norm of their difference
after folding, plus their invariance errors. For two copies
of Torsion (6) the latter are each bounded by $2p_{N1}W$.
For two invariant laws at fixed total variation, observing
the fold up to $j+O(\log(1/\epsilon))$ digits with sum-norm
error $\epsilon$ thus gives $O(\epsilon)$ error at level $j$.
The constants in this statement are large.

The additional averages $P_1,\ldots,P_{l-1}$ in the original
$J_l$ have **not** been inverted stably by (C30). Even (C31)
does not show that the ordinary nonconvergent family has zero
mass. An upper bound on an actual observation remains OPEN.
