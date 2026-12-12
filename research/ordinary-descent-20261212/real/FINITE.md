# Finite-mass bound for real Fourier paths

**Proposed written lemma.** Use the notation of [SPARSE](SPARSE.md).
Let \(\lambda=Q/M\). For an integer digit law D of finite
support set
\[
 f(x)=|\mathbb E e^{2\pi i D x}|^2,\qquad
       Z_n=\sum_{j=0}^{n-1}\lambda^j D_j
\]
with independent copies of D. We assume the IFS has no exact
overlaps (distinct support words of equal length have distinct
values of \(Z_n\)), and
\[
                  \kappa=\sum_d\Pr(D=d)^2<\lambda .
\]
Choose an integer \(L\ge2\) with \(\kappa^{L-1}<\lambda^L\).
Write \(w=f^{1-1/L}\). Then
\[
 \sup_{N\in\mathbb Z}\quad
 \sum_{a_{[0,n)}}\ \sup_{\substack{u:\ N_0(u)=N\\
                           a_{[0,n)}(u)=a_{[0,n)}}}
           \prod_{i=0}^{n-1} w(x_i(u))=\exp(o(n)).               \tag{1}
\]
The sum uses feasible words only. The same bound holds at
any specified value of \(N_0\bmod Q^n\), since the phase
and label sets agree for all such integers by SPARSE §2.
One may take the closed phase sets for each feasible label
word by continuity.

## 1. A periodic omission

Fix a residue \(r\bmod L\) and let
\[
      P(x)=\prod_{\substack{i<n\\i\not\equiv r\ (L)}} f(\rho^i x).
\]
Write this as \(|\mathbb E\exp(2\pi i \rho^{n-1} x V)|^2\),
where V has the distribution of \(Z_n\) with the corresponding
one residue class of indices omitted, after reversing the
indices. The omitted residue in this order can vary with n.
For every \(c>0\), with \(V'\) an independent copy,
\[
               \Pr(|V-V'|\le c\rho^{-n})
                          \le \rho^{-n}\exp(o(n)).               \tag{2}
\]
Indeed extend each such sum to infinity. This changes V by
\(O(\rho^{-n})\). The infinite law groups into L-letter
blocks with contraction \(\lambda^L\) and digit collision
probability \(\kappa^{L-1}\). The reduced words remain
distinct since one can restore any common digit at each
omitted position. They are exponentially separated since
the reduced rational sums of k blocks lie on the grid
\(M^{-kL}\mathbb Z\). By
[Shmerkin, Theorem 6.2](https://annals.math.princeton.edu/wp-content/uploads/annals-v189-n2-p01-s.pdf)
at \(q=2\) this law has \(L^2\) dimension one. Thus the sum
of squares of interval masses on a dyadic mesh comparable
to \(\rho^{-n}\) is at most \(\rho^{-n}\exp(o(n))\).
A bounded number of neighboring intervals suffices for (2)
by Cauchy–Schwarz. There are only L omitted residues to
consider. This use concerns a dimension, with no absolute
continuity assumption.

For every real z this gives
\[
                       \int_z^{z+1}P(x)\,dx
                              \le\rho^{-n}\exp(o(n)).            \tag{3}
\]
Majorize the interval by a constant times a translated
squared sinc with bounded, compactly supported Fourier
transform. Expansion and absolute values bound the
integral by a constant times (2). For instance one may use
\((\sin(\pi x/2)/(\pi x/2))^2\) centered at the midpoint.

## 2. Sampling near zeros of the mask

It matters that the product can vanish. The finite Fourier
sum P has frequencies in \([-C\rho^n,C\rho^n]\) for a
fixed C. Choose a Schwartz function K with Fourier transform
one on \([-C,C]\), so \(P=P*K_n\) with
\(K_n(x)=\rho^n K(\rho^n x)\). Divide the unit cell for N
into intervals I of length \(\rho^{-n}\), shortening the
last if necessary. Nonnegativity gives
\[
 \sum_I\sup_I P
  \le \int_{\mathbb R}P(y)
           \sum_I\sup_{x\in I}|K_n(x-y)|\,dy
  \ll \rho^n\int P(y)(1+|y-N|)^{-2}\,dy
  \le\exp(o(n)).
\]
The kernel bound follows by summing the decreasing fourth
power in distances in mesh units, first within distance
two of N and then outside. The last step sums (3).
On each I there are at most \(2n+3\) possible label
words, since at each date through n the unrounded points
span length at most one. Thus (1) holds as an upper bound
for the products P. Taking their geometric mean over the
L omission choices and using Hölder on the word sum gives
(1) itself, with lower bound one at \(u=0\). This step
does not require dividing by f near its zeros.

## 3. Stationary form

Let \(\mathbb Z_Q=\varprojlim \mathbb Z/Q^k\mathbb Z\)
and let a stationary probability on two-sided paths
\((N_i,x_i,a_i)\) with \(N_i\in\mathbb Z_Q\) be supported
locally on limits of the rounded paths above. Precisely,
every finite window of phases, labels and residues can be
approximated by such windows, with labels and any prescribed
finite residue test matched exactly. Then
\[
             H(a_0\mid a_{i<0},N_0)
                          +\int\log w(x_0)\le0.                 \tag{4}
\]
The case of a negative infinite integral is immediate.
Otherwise condition on the indicated data and compare the
law of n labels to the weights in (1) at the specified
residue. Its entropy plus the expected sum of log weights
is at most the log of (1), by nonnegativity of relative
entropy. The first term equals n times the entropy in
(4), since each specified label and either of its adjacent
Q-adic states determine the other. Division by n proves
(4). Local approximation avoids any need to assign extra
rounding choices to points on the boundary of a cell.
