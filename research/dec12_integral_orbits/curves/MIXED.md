# Keeping the launch parameter as another Collatz path

**Proposed written theorem.** With the notation and written inputs
of [SAMPLING](SAMPLING.md), observe the **exact** pair
\(C_j(x)=(Q_j(x),T^j x)\) in each of several coordinates on the same
sample of v. We allow the ordinary input **v itself**, arbitrary
bounded errors even there, and polynomial as well as nonpolynomial
analytic functions. This is a comparison with independent sampling
*within a cell*. Discarding the cell does not by itself allow
independent sampling from the entire interval.

Take positive real analytic functions \(F_i\) on a neighborhood
of \([0,1]\), a finite nonempty list, and exponents \(A_i\ge1\).
For each integer \(d\ge1\) assume that
\[
 \boxed{\quad  \{F_i:A_i\ge d\}\text{ is linearly independent
                          modulo polynomials of degree }\le d .\quad} \tag{1}
\]
This is independence of the indexed list over the reals on a connected
neighborhood. An empty list satisfies it. In particular a monomial of
degree d can occur with exponent strictly less than d. In addition
one may use the coordinate \(F_0(u)=u,\ A_0=1\), **exempt** from (1).
Write
\[
     y_i(u)=B_i+M^{A_i} F_i(u),\qquad B_i=B_i(M)\ge0,
               \qquad L=\log M,\quad \nu=\log 2-\tfrac12\log 3.
\]
The translations need not be bounded. Choose arbitrary positive
integer launches \(x_i(v)=y_i(v/M)+O(1)\) for \(0\le v<M\).
Ignore or replace the possible zero at the first cell in continuous
sampling. Fix \(\epsilon>0\), and \(\kappa<1\) sufficiently close
to one depending only on \(\epsilon\). Partition into cells of length
\(\lfloor M^{1-\kappa}\rfloor/M\), with a final shorter cell allowed.

For arbitrary integer dates
\[
                j_i\ge ((A_i-1)/\nu+\epsilon)L                    \tag{2}
\]
the following joint laws of the **cell and all observed pairs** have
total variation distance tending to zero.

* Sample v uniformly. Use the cell of \(v/M\) and the launches \(x_i(v)\).
* Choose the cell proportionally to length. Sample separate independent
  \(u_i\) uniformly inside it and use \(\lfloor y_i(u_i)\rfloor\).

The second rule can equally use one common uniform u in the cell.
The comparison holds simultaneously for all later observations by
continuation. If some \(j_i\le((A_i-1)/\nu-\epsilon)L\), the distance
between the discrete and continuous rules tends to one.

For example use \(w=M+v\) and **all three**
\[
                     w,\quad \lfloor w^2/\sqrt M\rfloor,\quad
                          \lfloor w^3/M\rfloor .
\]
Take \(F_1=(1+u)^2,\ F_2=(1+u)^3\) and \(B_0=M\). This allows any
moving test of the entire later path of w in a joint question about the
other two paths. Neither a terminal mean nor convergence of these
trajectories is required. Compare the rational polynomial results
for invariant labels in
[PR 230](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/POLYNOMIAL.md).
Taking \(F_1(u)=u^2,A_1=2\) is outside (1).

## 1. A derivative order between the two scales

Let \(D\ge1\) be a fixed integer. On the grid of mesh \(M^{-D}\)
consider
\[
   P(u)=b_0+b_1u+\sum_i \theta_i F_i(u),\qquad
     |\theta_i|\le M^{A_i+o(1)},\qquad
     \max_i|\theta_i|\ge M^{\kappa+\delta},
\]
where \(\delta>0\) is fixed. Here and in this section i excludes
coordinate zero. There is **no** size condition on \(b_0,b_1\).
We claim for some \(c>0\) that
\[
    \mathbb E_{\rm cell}
       \left|\mathbb E_{u\mid{\rm cell}} e(P(u))\right|\ll M^{-c},
                    \qquad e(z)=\exp(2\pi i z).                    \tag{3}
\]
We use the same cells on the finer grid.

Take an integer \(J>\max_i A_i+2\), and put
\(R_j=\|P^{(j)}\|_{\infty,[0,1]}\) for \(2\le j\le J\).
By (1) with \(d=1\), \(R_2\gg\max|\theta_i|\).
Also
\[
           R_j\ll R_{j+1}+\max_{i:A_i<j}|\theta_i|
                         \qquad(2\le j<J)                         \tag{4}
\]
with the empty maximum zero. Indeed the \((j+1)\)-st derivatives of
the remaining list are linearly independent, so their coefficients
are controlled by the norm of their sum. Take a fixed small
\(\beta>0\) below one tenth of every positive \(j-A_i\) in this
finite range, and below \(\min(\delta,1-\kappa,1)/20\).
Stop at the first j with \(R_j\le M^{j-4\beta}\).
Such a j exists by the bound at J. Each previous step of (4)
gave \(R_{j+1}\gg R_j\), so at the selected order
\[
                 M^{\kappa+\delta/2}\le R_j\le M^{j-4\beta}.       \tag{5}
\]

The proof permits \(|\theta_i|\le M^{A_i+\xi}\) with any fixed
\(0<\xi<\beta\). Apply the forward averaging and Cauchy–Schwarz
argument of SAMPLING §1 with the number of shifts
\[
          H=\left\lfloor\min(M^{D-\kappa-\beta},
                               M^{Dj-\beta}/R_j)\right\rfloor .
\]
This is at least \(M^{2\beta}\) for large M. Cell end errors and
pairs with shift difference below \(H M^{-\beta}\) cost
\(O(M^{-\beta})\). For the other pairs, let \(t,t'\) be the shifts
in u. Their phase difference has scale
\[
        S=R_j|t-t'|,\qquad M^\beta\le S\le M^{D(j-1)-\beta}.
\]
For the lower bound the two separate terms before rounding H
give \(R_j M^{-\kappa-2\beta}\) and \(M^{D(j-1)-2\beta}\).

Divide the phase difference by S. Its derivative of order \(j-1\)
is, up to sign, a short average of \(P^{(j)}/R_j\). This last
family is contained in a compact unit sphere of analytic functions
in a fixed finite-dimensional space. Thus for some fixed \(K,c_0\),
at every u some derivative of the **normalized difference** of order
\(a\in[j-1,K]\) has absolute value at least \(c_0\), for large M.
Otherwise passage to the limit would give a unit-norm analytic
function with all derivatives, including its value, zero at a point.
All derivatives from order \(j-1\) through any fixed higher order
are uniformly bounded on a slightly enlarged interval.

Use groups of \(\lfloor M^{D-\zeta}\rfloor\) consecutive points,
\(0<\zeta<\beta/(4K)\). Expand the phase difference at the first
point to fixed degree above K high enough for error \(O(M^{-1})\).
For the order a just found, the absolute value of the coefficient
in the index is comparable to \(SM^{-Da}\), at most \(O(M^{-\beta})\),
and its product with the group size to the power a is
\(\gg M^{\beta/2}\). The inverse Weyl bound in SAMPLING §1 gives
power cancellation as there, regardless of the lower coefficients.
After averaging and taking the square root this proves (3).
In the application the continuous version follows by taking D
sufficiently large to approximate the phases, including the
linear coefficient, which there is polynomially bounded.

## 2. The linear coordinate on the discrete grid

Use the interval arrays of SAMPLING §2 with \(A_i-\nu t_i>\kappa\),
allowing index zero. Its short-total-duration grid assertion still
holds. We detail the frequency argument to address aliasing at time
zero. Suppress i as there, putting \(n_s=\lfloor sL\rfloor\).
For each interval the variable on the circle is
\[
                     \{3^{g_s}2^{-n_t}y_i(u)\}.
\]
Use the same truncation \(|b_s|\le 2^{n_t-n_s}M^\xi\) with \(\xi\)
small. The coefficient of \(F_i\), ignoring constant translations, is
\[
                 \theta_i=M^{A_i}\sum_s b_s 3^{g_s}2^{-n_t}.       \tag{6}
\]
Whenever a nonlinear coordinate is active, (6) satisfies the lower
bound of (3) by the rational Subspace Theorem argument of
SAMPLING §2, with \(\delta\) depending only on the fixed horizons.
The bound above is \(O(M^{A_i+\xi+o(1)})\), so we can use (3)
by first allowing a little room in \(\xi<\beta\). This works also
in the presence of an arbitrary linear term.

For pure linear frequencies in continuous sampling the lower bound
\(|\theta_0|\ge M^{\kappa+\delta}\) and direct integration suffice.
On the discrete grid \(u=v/M\), if a zero-start interval for coordinate
zero is present, **do not smooth this one variable**. Its required
index, with no grade spread, is exactly
\[
               (v+\lfloor B_0\rfloor)\bmod 2^{n_t}.
\]
Use finite cyclic Fourier inversion for it with representatives
\(-2^{n_t-1}<b_0\le 2^{n_t-1}\). The difference from its real phase
is only constant. For every positive start s choose \(\xi\)
also below \(\nu s/2\). Each such contribution to
\(\theta_0/M\) is then \(o(1)\), since \(g_s=n_s/2+O(\sqrt L)\).
Consequently for a nonzero pure linear tuple,
\[
    |\theta_0|/M\le1/2+o(1),\qquad
      \|\theta_0/M\|_{\mathbb R/\mathbb Z}\gg M^{\kappa+\delta-1}.
\]
The second assertion follows from the same lower bound in (6).
The geometric sum on a full cell thus has normalized magnitude
\(O(M^{-\delta})\), and the last short cell has mass \(O(M^{-\kappa})\).

The decay exponents here, with the horizons fixed, can all be chosen
before the finite interval list. Choose its allowed total duration
sufficiently small, then \(\xi\) as in SAMPLING §2 with the stated
additional restrictions. The same summation of Fourier errors and
removal of Fejér noise gives its joint grid assertion, using counting
probability on the one finite cyclic variable when present. There is
no smoothing error to remove on that variable.

## 3. Passing to the later paths

SAMPLING §§3–4 now apply without a change of clock. Every coordinate
has an initial fair grid and \(t_i=(A_i-\kappa)/\nu>0\), also when
\(A_i=1\). The linear coordinate has derivative one. The other
derivatives are nonzero outside finitely many points by (1) and
analyticity. As in that proof, use a slightly smaller cell exponent
for the unconditional estimates just beyond the chosen horizons.
The joint coarse grade bins at range \(2^{\lfloor\kappa\log_2 M\rfloor}\)
therefore have the same limiting conditional probabilities under all
sampling rules. The common-date identity and simultaneous meeting
argument there give (2). For early separation project onto the
specified coordinate and use SAMPLING §5. This last case can occur
only for \(A_i>1\).

These are written arguments using all the analytic and probabilistic
inputs specified in SAMPLING. The finite common-date identity is the
one already checked in [Sampling.lean](Sampling.lean).
