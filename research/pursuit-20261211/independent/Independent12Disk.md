# Bounded trit eigenfunctions beyond radius 0.9465

**PROPOSED written theorem.** The input is [the separated word family](Independent12Separated.md), including the positive-drift late-merger theorem specified in [the competition estimate](Independent12Exponential.md). We use the operator and address notation of
[PR 231, kepler/SPECTRUM](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/SPECTRUM.md)
and its trit martingale argument. That note gives an inner radius \(2/3\) for bounded eigenvectors and leaves open the remaining annulus up to radius one. We give a larger disk, including continuous eigenvectors there, and a lower bound on **each sufficiently late** density increment. We do not decide the rest of that annulus.

## 1. Results

Let m be probability Haar measure on \(\mathbb Z_3\).
Use the affine gap maps \(F_g(x)=(3x+1)2^{-g}\) on trits and
\(A_g=3\cdot 2^{-g}\).
On complex functions define P and its Haar adjoint K by
\[
 P f(x)=\sum_{g\ge1}2^{-g} f(F_g x),\qquad
 K v(y)=\sum_{g\ge1} A_g 1_{F_g\mathbb Z_3}(y)v(F_g^{-1}y).
\]
The inverse is evaluated only on the indicated cylinder. All \(L^r\) spaces below use m. These operators are bounded on each \(L^r,\ 1\le r\le\infty\), by the one-step Haar change of variables and summability. Write
\(\rho_n=K^n1\), including \(\rho_0=1\).

Use natural logarithms, \(a=\log 2,\ b=\log3,\ \alpha=a/b\), and
\[
 h(p)=-\log p-\frac{1-p}{p}\log(1-p),\qquad
 q_*=-\log(1-\alpha)/a .
\]
For \(1\le q\le\infty\) define
\[
 B(q)=
 \begin{cases}
   \exp\big((h(\alpha)-b)/q\big),&1\le q\le q_*,\\
   \big(3^{q-1}/(2^q-1)\big)^{1/q},&q_*\le q<\infty,\\
   3/2,&q=\infty .
 \end{cases}                                                     \tag{1}
\]
In particular \(q_*\simeq1.43803\), \(B(1)\simeq0.9465045768\), \(B(2)=1\).

**Theorem A.** Let \(1/r+1/q=1\), including the endpoints. Every \(|z|<B(q)\) is an eigenvalue of P on \(L^r\) with infinite geometric multiplicity. For \(r=\infty\) the vectors can be chosen Hölder continuous on trits. For \(r=3,4,\infty\) the radii in (1) are approximately \(0.96454,0.95960,0.94650\), respectively. The point here is the range \(r>2\). The result for \(r\le2\) is already in SPECTRUM.

**Theorem B.** For every \(1\le q\le\infty\),
\[
            \liminf_{n\to\infty}
             \|\rho_{n+1}-\rho_n\|_q^{1/n}\ \ge\ B(q).             \tag{2}
\]
For \(2\le q\le\infty\) the limit exists and equals \(B(q)\). For \(q=1\), for example, the \(L^1\) error of approximating any limiting density by \(\rho_n\) cannot be \(O(0.94^n)\). The exponential rate below two remains open here.

## 2. A positive sequence with specified size and bounded depth

Choose \(\alpha<p<1\), and abbreviate
\[
 \delta=b-a/p>0,\qquad h=h(p),\qquad \beta=b-h>0,\qquad
 L_r(p)=\beta/q-\delta .
\]
The inequality \(\beta>0\) follows from strict decrease of h and \(h(\alpha)<b\), the latter equivalent to binary entropy at \(\alpha\ne1/2\) being less than \(\log2\).
Write \(E_j\) for conditional expectation given trits modulo \(3^j\), \(E_0\) the mean, and \(D_j=E_j-E_{j-1}\) for \(j\ge1\).

For any \(0<\epsilon<\delta/2\) we construct an integer \(k\ge1\) and nonnegative functions \(T_n\) of depth at most \(n+k\), \(n\ge0\), with
\[
 \begin{split}
       &P T_{n+1}=T_n,\qquad \int T_0\,dm\ge1,\\
       &\|T_n\|_1\ll e^{(-\delta+\epsilon)n},\\
       &\|T_n\|_\infty\ll e^{(\beta-\delta+3\epsilon)n},\\
       &\|T_n-E_n T_n\|_r\gg e^{(L_r(p)-2\epsilon)n}
                                  \qquad(n\ \text{large}).       \tag{3}
 \end{split}
\]
In particular interpolation gives
\(\|T_n\|_r\ll e^{(L_r(p)+3\epsilon)n}\).
Implicit constants may depend on p and \(\epsilon\).

Use the finite words \(\mathcal G_j\), probabilities \(\pi,q_j=\pi(\mathcal G_j)\), constants \(N,C,D\) and forward word notation of [Separated](Independent12Separated.md). For a horizon J let
\[
  \sigma_J=\frac1{q_J}\sum_{w\in\mathcal G_J}
                    \pi(w) A_w^{-1}\delta_{F_w(0)},\qquad
  \nu_{n,J}=(K^*)^{J-n}\sigma_J\quad(0\le n\le J),
\]
where \(K^*\) is the action on finite measures dual to K on continuous tests. Here \(\delta_y\) denotes unit point mass.
We use \(J\ge N\).

Write \(w=uv\) in forward order with \(|u|=n\). Pulling back the last \(J-n\) gaps sends \(F_vF_u(0)\) to
\[
                    F_s^{-1}F_vF_u(0)\qquad(B_s=B_v)
\]
with weight \(A_s\), one term for each \((J-n)\)-letter s. The term \(s=v\) gives \(F_u(0)\). Its contribution to the total mass, summed over w, is
\[
       m_{n,J}=\frac1{q_J}\sum_{uv\in\mathcal G_J}
                                   \pi(u)\pi(v) A_u^{-1}.
\]
All terms together increase this by at most a factor C, since
\(\sum_{s:B_s=B_v}A_s/A_v\le C\) by Separated (3), also for short pieces. Consequently \(m_{0,J}=1\) and
\[
       m_{n,J}\le\nu_{n,J}(\mathbb Z_3)\le C m_{n,J},
       \qquad e^{(-\delta-\epsilon)n}\le m_{n,J}
                         \le e^{(-\delta+\epsilon)n}\quad(n\ge N).   \tag{4}
\]

Fix k large enough that \(CD3^{-k}\le1/2\). Write \(T_{n,J}\) for the density at depth \(n+k\) of \(\nu_{n,J}\), so its value on a cylinder is \(3^{n+k}\) times the mass there.
For fixed v and s in the pullback, \(F_s^{-1}F_v\) is a trit isometry since the slopes have matching 3-adic order and the cylinders agree. Thus prescribing a depth \(n+k\) output cylinder allows at most D prefixes u for \(n\ge N\), by Separated (3rd assertion). We may drop the joint restriction on \(uv\) after bounding each remaining \(\pi(u)A_u^{-1}\) by \(\exp((-h-\delta+2\epsilon)n)\). For each suffix actually occurring, the sum of ratios over s is at most C, and the sum of \(\pi(v)/q_J\) over such suffixes is at most \(e^{\epsilon n}\) by Separated (5). Therefore
\[
        \|T_{n,J}\|_\infty
           \le 3^{n+k}DC e^{(-h-\delta+3\epsilon)n}.             \tag{5}
\]
For \(n<N\) use just the bounded alphabet for u and the mass estimate. No constant for these finitely many n depends on J.

For the opposite bound let \(U_n\) be the union of the depth \(n+k\) cylinders at \(F_u(0)\) for \(u\in\mathcal G_n\), \(n\ge N\). By (2) of Separated the number of these words is at most \(e^{(h+\epsilon)n}\), and at most D occur above each depth n cylinder. Thus
\[
               m(U_n)\le 3^{-k}e^{(-\beta+\epsilon)n},\qquad
                    E_n 1_{U_n}\le D3^{-k}.
\]
All matching terms are in \(U_n\). Hence
\[
     \int_{U_n}(T_{n,J}-E_n T_{n,J})\,dm
                       \ge (1-CD3^{-k}) m_{n,J}\ge m_{n,J}/2 .
\]
Hölder's inequality and (4) give the final lower bound of (3).

The function \(P T_{n+1,J}\) has depth at most \(n+k\). Testing against any function of that depth gives \(P T_{n+1,J}=T_{n,J}\), since K takes such a test to depth at most \(n+1+k\) and \(K^*\nu_{n+1,J}=\nu_{n,J}\). For each n the functions \(T_{n,J}\) lie in a bounded subset of a fixed finite-dimensional space. Extract a diagonal subsequence as J tends to infinity. All bounds pass to the limits, proving (3).

## 3. Eigenvectors from the trit differences

For \(j\ge1\), \(P D_{j+1}=D_j P\). Indeed \(P E_{j+1}=E_j P\) for \(j\ge0\) by the same depth and test argument as above.
By (3) one of the finitely many indices \(1\le l\le k\) has
\[
 H_n=D_{n+l}T_n,\qquad P H_{n+1}=H_n,\qquad
 L_r(p)-2\epsilon\ \le\
    \limsup_{n\to\infty} n^{-1}\log\|H_n\|_r
                         \ \le\ L_r(p)+3\epsilon .                \tag{6}
\]
Use \(\log0=-\infty\). For the lower bound sum these k differences and choose an index attaining at least \(1/k\) of the lower norm infinitely often.

Suppose \(0<|z|< e^{-L_r(p)-3\epsilon}\).
The series \(f=\sum_{n\ge0} z^n H_n\) converges in \(L^r\), and \((P-z)f=P H_0\).
If \(z\ne1\), add the solution g of
\((z-P)g=P H_0\) in the depth \(l-1\) space. Such g exists since P lowers the depth by one down to constants, on which P acts by one. Then \(f+g\) is an eigenvector. Its trit difference at depth \(n+l\) is exactly \(z^nH_n\), so it is nonzero. For \(r=\infty\) the tail after any depth is uniformly bounded by a geometric series with ratio below one, giving Hölder continuity with some positive exponent.

When \(z=1\) satisfies the strict inequality, use \(f\) with \((P-1)f=P H_0\). On the depth \(l-1\) space every function is a sum of a constant and a function killed after \(l-1\) iterations. Correct the latter part as before, leaving a constant defect. An infinite-dimensional space of such vectors contains an infinite-dimensional kernel of the scalar defect.

In both cases infinitely many independent vectors follow by varying p in any open interval where \(\log|z|<-L_r(p)\). Indeed \(L_r\) is nonconstant on each such interval, as also seen in §5. Choose countably many p with different values of \(L_r\) and choose the corresponding \(\epsilon\)'s so the intervals of (6) are disjoint and the strict inequality holds. This choice is possible, for example, with strictly increasing values tending to a larger interior value. The resulting vectors have distinct upper exponential growth rates for their trit difference norms. In any finite linear relation the largest rate dominates on a suitable subsequence, so they are independent.
For \(z=0\), P maps the depth j space of dimension \(3^j\) to one of dimension \(3^{j-1}\), giving unbounded kernel dimension even on locally constant functions.

## 4. A direct lower bound for the density increments

By (3) the means of \(T_j\) tend to zero from an initial mean at least one. Choose a fixed j with different means at j and \(j+1\).
The exact pullback relation gives, for every n,
\[
   \int T_{n+j+1}(\rho_{n+1}-\rho_n)\,dm
                     =\int (T_j-T_{j+1})\,dm\ne0 .
\]
So (3) and Hölder give a lower limit in (2) of at least
\(e^{-L_r(p)-3\epsilon}\).
This argument uses no choice of sign or lower bound on a Fourier coefficient.

For completeness, here is an upper bound when \(2\le q\le\infty\), using the spacing method of
[PR 231, kepler/HARMONIC, §2](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/HARMONIC.md).
Let \(2<q<\infty\), \(R_s=3^{s-1}/(2^s-1)\). At a trit y let \(N_t\) count length-n words legal there with clock t, and put \(A(t)=3^n2^{-t}\).
Choose \(d>0\) small with \(R_{1-d}<R_q\), possible since \(R_q>1\). Then
\[
       \rho_n(y)^q\ll_{q,d}\sum_t A(t)^q N_t^{q+d}.
\]
Indeed, if the q-th root of the right-hand sum is B, nonzero terms have \(A(t)\le B\), and \(A(t)N_t\le B^{q/(q+d)} A(t)^{d/(q+d)}\). Sum the geometric bound.
At fixed t, nonnegative \(V_w\)'s are spaced by at least one, so
\(N_t^{q+d}\ll\sum_w(1+V_w)^{q+d-1}\) over these words.
Integrating using cylinder mass \(3^{-n}\) gives
\[
        \|\rho_n\|_q^q\ll R_q^n\,\mathbb E(1+V_w)^{q+d-1},
\]
where gaps are independent with probabilities \(A_g^q/(3R_q)\).
By the inverse prefix formula in [Exponential (4)](Independent12Exponential.md),
Minkowski bounds the final moment uniformly, since
\(\mathbb E A_g^{-(q+d-1)}=R_{1-d}/R_q<1\).
This proves the upper bound for the differences by the triangle inequality. For \(q=2\) take the upper bounds as \(q\downarrow2\). For infinity use the bound at any finite \(q>2\) on functions of depth \(n+1\), paying a factor \(3^{(n+1)/q}\) to pass to the supremum, then let q increase without bound.

## 5. Optimizing the exponent

The lower limits and open radii obtained above allow the supremum of \(e^{-L_r(p)}\) over \(\alpha<p<1\). Here
\[
            L_r(p)=\frac{a}{p}-\frac{b}{r}-\frac{h(p)}q,\qquad
            L_r'(p)=-\frac{a+q^{-1}\log(1-p)}{p^2}.
\]
For \(q<\infty\) the unrestricted minimum is at \(p=1-2^{-q}\).
When this lies above \(\alpha\) it gives the second formula of (1). Otherwise use \(p\downarrow\alpha\). At \(q=\infty\) let \(p\uparrow1\). This proves Theorems A and B.

All these functions and estimates are on the trit space. The cylinders include ordinary representatives at each finite depth. The construction has no mechanism forcing a prescribed sequence of representatives to be the forward orbit of one positive integer.
