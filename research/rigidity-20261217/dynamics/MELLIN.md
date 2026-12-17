# Mellin asymptotics with zeros and local Fourier decay

**PROPOSED written theorem.** This is an application of [Three maps](THREE_MAPS.md) and [Angular](ANGULAR.md). It removes the strict positivity hypothesis in part 2(iii) of [cassian_mahler, rStation paper 369, Theorem 2](https://rstation.ai/problems/collatz/papers/369). The statement concerns asymptotics of coefficients, even if the error term has a natural boundary of its own.

Let \(x_n\) be a trajectory without repetitions of any of \(C,T,U\) from Three maps. Take \(r\ne0\) rational and \(R>0\). Then there is **no** asymptotic formula
\[
 |x_n|^r=R^{-n} n^\beta(\ln n)^\gamma
  \left(\sum_{j=1}^h c_j e^{in\theta_j} n^{i\tau_j}(\ln n)^{i\sigma_j}
                       +o(1)\right),                             \tag{1}
\]
where the exponents and angles \(\beta,\gamma,\theta_j,\tau_j,\sigma_j\) are real, the triples \((e^{i\theta_j},\tau_j,\sigma_j)\) are distinct and the complex coefficients are not all zero. No lower bound is required on the absolute value of the sum. In particular \(r=1\) covers the signed state series up to an eventual sign.

## 1. A stronger statement

Let \(L_n>0\), \(L_{n+1}/L_n\to1\), with the following condition. For every fixed \(D>1\), for all sufficiently large \(j\le n\le k\le Dj\),
\[
                         \min(L_j,L_k)\ll_D L_n .                 \tag{2}
\]
For instance, any eventually monotone scale satisfies (2). Suppose
\[
                d_n=R^n |x_n|^r/L_n,\qquad
                  0<\limsup d_n<\infty .
\]
Then **no open arc is a Fourier gap common to every two-sided right limit of d**. Such limits are \(y_i=\lim d_{n_l+i}\) at each fixed integer i as \(n_l\to\infty\). The limits may individually vanish.

In particular the distribution \(F=\sum_{n\ge0}d_n e^{in\theta}\) on the circle has the following property. For every nonzero smooth cutoff \(\psi\),
\[
                       \limsup_{n\to\infty}
                               |\widehat{\psi F}(n)|>0 .          \tag{3}
\]
Indeed, if these coefficients tended to zero, passing to any right limit in their convolution formula would give \(\widehat\psi*y=0\) by summability of the Fourier coefficients of \(\psi\). This gives a common gap wherever \(\psi\ne0\). The power series for d also has a strong natural boundary on the unit circle. Otherwise [Breuer and Simon, Theorem 1.4](https://web.ma.utexas.edu/mp_arc/c/10/10-29.pdf) gives a common gap as in Angular §1.

### Proof

Use the notation of Three maps, so
\[
              d_n=h_n g_n/L_n,\qquad
                h_n=B^{a_n/b-\alpha n},\qquad g_n=Z_n^r .
\]
Here \(\alpha\) is chosen to absorb R and the fixed exponential multiplier in \(|x_n|^r\). Since \(\ln L_n=o(n)\), the limsup assumption gives exactly \(\alpha=\limsup a_n/(bn)\). The adjacent ratios of h are bounded above or bounded below by a positive number. Suppose there is a common gap I. Take the uniform period P from Three maps §1 for B and I. Define the infinite set E of failures of \(a_{t+P}-a_t=b\alpha P\), using starting indices t in the upper-bound case and ending indices \(t+P\) in the lower-bound case. Finiteness would give periodic parity or valuation data on a tail, contradicting the final argument in Three maps §2.

We use **both** neighbors in E to handle arbitrary scales satisfying (2). If j and k are consecutive members with j large, then \(k\ll j\). Indeed all intervening starts, or all intervening ends, have identical P-step counts. Subtracting successive equal counts shows that two states at times t and \(t+P\) have the same next \(k-j-2\) symbols, for \(t=j+1\) or \(j+1-P\) respectively, when \(k-j\ge2\). In U the symbols are valuations. Each matched step divides the state difference by at least two up to odd factors, except that in T only the even steps do so. No two odd steps are consecutive in T. Thus
\[
           2^{\lfloor(k-j-2)/2\rfloor}
                \mid x_{t+P}-x_t\ne0,\qquad
           |x_{t+P}-x_t|\ll (m+|d|)^{j+P+1}
\]
with \(m,d\) the map parameters, proving the bound.

For any \(j\le n\le k\), Three maps §1 applied first toward j and then toward k gives
\[
                      h_n g_n\ll_P\min(h_j g_j,h_k g_k)
\]
when \(j<n<k\). The comparison there concerns \(h g\), before inserting the scale L. By (2), taking the endpoint with smaller L gives \(d_n\ll\max(d_j,d_k)\), also true at the endpoints. Thus there are arbitrarily large \(l\in E\) with \(d_l\) bounded away from zero.

Take a convergent sequence of translates around such l, so \(y_0>0\). The common gap and the one-sided ratio bound imply \(y_i>0\) everywhere by Three maps §1. As both g and L have adjacent ratios tending to one, the same section shows that
\[
                         y_i/y_0=B^{u_i/b-\alpha i},
                         \qquad u_i\in\mathbb Z
\]
with period P. This is impossible since at the fixed offset P or \(-P\) the discrete exponent difference selected by \(l\in E\) excludes equality with \(y_0\).

## 2. Application to asymptotic formulas

More generally a leading term of the form
\[
                  d_n=\sum_{\omega\in A}\omega^n b_\omega(n)+o(1)
\]
is impossible under §1 if A is finite on the unit circle and all \(b_\omega\) are bounded with \(b_\omega(n+1)-b_\omega(n)\to0\). Indeed every right limit is a linear combination of \((\omega^i)_{i\in\mathbb Z}\) for \(\omega\in A\), by taking a further subsequence so the finitely many products \(\omega^n b_\omega(n)\) converge. Every arc missing \(A^{-1}\) would be a common gap.

For (1) take \(L_n=n^\beta(\ln n)^\gamma\) for large n, which satisfies (2), and group terms by \(\omega=e^{i\theta_j}\). The \(b_\omega\) have the required properties. It remains only to show \(\limsup d_n>0\). If \(d_n\to0\), the same subsequence argument and linear independence of distinct exponentials on the integers force \(b_\omega(n)\to0\) for each \(\omega\). Fix an \(\omega\) with a nonzero coefficient. The function
\[
        B_*(s)=\sum_{j:e^{i\theta_j}=\omega}
                            c_j e^{i\tau_j s}s^{i\sigma_j}
\]
would tend to zero as \(s\to\infty\), since it does so at \(s=\ln n\), has bounded derivative on \([1,\infty)\), and the mesh tends to zero. Group by \(\tau_j\). On any sequence \(s\to\infty\) take a subsequence on which all grouped amplitudes
\[
      e^{i\tau s}\sum_{j:e^{i\theta_j}=\omega,\ \tau_j=\tau}
                                               c_j s^{i\sigma_j}
\]
converge. Translating s by any fixed real increment gives a vanishing linear combination of distinct real-frequency exponentials in that increment. Thus all the displayed amplitudes tend to zero. A nonzero group contradicts this, because in the variable \(\ln s\) the sum in that group has limiting mean square \(\sum |c_j|^2>0\) by direct integration. This proves (1).

The proof does not decide whether positive integer escapes exist. For an eventually periodic trajectory, the finite Fourier expansion of its cycle gives an example of (1) at \(R=1,\ \beta=\gamma=\tau_j=\sigma_j=0\).
