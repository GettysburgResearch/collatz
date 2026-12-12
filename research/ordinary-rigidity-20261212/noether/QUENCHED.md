# Collision entropy in stationary block environments

This is the order-two extension of [PADIC](PADIC.md) needed for the
finite-measure part of a random environment. All entropies in this
file are to base three.

Fix \(P=2^t\). Let \(r_i\in\{0,\ldots,t\}\) be a stationary
ergodic sequence. Put \(s_j=\sum_{i\le j}r_i\), \(s_0=0\),
\(\gamma=\mathbb E r_1>0\). At count r use an alphabet of binary
words of length t and weight r. The translation of a word with
ones in positions \(D_1<\cdots<D_r\) starting at one is
\[
             C=\sum_{j=1}^r3^{j-1}2^{t-D_j}.
\]
Allow a finite list of probability laws per count, each of
collision entropy at least \(k_r\). Suppose
\(\mathbb E k_{r_1}>\gamma\).

Given the environment choose **arbitrarily** one law from the
list at each position and take the translations independently.
Write \(\mu_n\) for the law of
\[
                 \sum_{i=1}^n 3^{s_{i-1}}P^{1-i}C_i\bmod 3^{s_n}.
\]
Then almost surely, uniformly over these choices,
\[
                      H_2(\mu_n)=s_n-o(n).                        \tag{1}
\]

## 1. The entropy limit

For the fixed environment \(\omega\) let \(f_n(\omega)\) be the
minimum collision entropy over the permitted choices.
It is superadditive under concatenation. Indeed condition on the
first block's trits; the next block's trits are a mixture of
translations of a common unit multiple of its independent law,
so collision entropy cannot go down. This proves the assertion
by splitting the collision sum as in [PADIC §2](PADIC.md).
Kingman's subadditive ergodic theorem gives
\(f_n/n\to\alpha\le\gamma\) almost surely and in mean, where
\(\alpha=\sup_l\mathbb E f_l/l\).

Fix an integer \(B>1\) with
\(B\gamma>t(1+\log_3 2)+1\). In the rest of the proof the
notation \(o(n)\) is for each environment in one event of
probability one. The limits above and Birkhoff's theorem hold
there, also for the indicators of all finite patterns.
On the segment of length \(m=(B-1)n\) starting after n letters,
the restricted minimum is \(\alpha m+o(n)\). The upper bound
follows by superadditivity applied at Bn. For the lower bound
partition the segment into fixed l-blocks, average over the l
offsets and use the ergodic averages of \(f_l\) on this segment,
then send l to infinity. Similarly the trit length of the
segment is \(\gamma m+o(n)\).

## 2. Flattening on the moving segment

Suppose \(\alpha<\gamma\), and let \(\mu\) be any allowed law of
the segment modulo \(3^{s_{Bn}-s_n}\), using its own initial
coefficients 1 as in (1). For every fixed \(\sigma>0\) there is
\(\epsilon>0\) such that for all large n and all probabilities
\(\rho\) on that same group,
\[
           H_2(\rho)\ge\sigma m
               \ \Longrightarrow\ H_2(\mu*\rho)\ge(\alpha+\epsilon)m.
                                                                    \tag{2}
\]
The constants may depend on the environment. Here are details to
handle zero and varying trit lengths.

If (2) fails, on a subsequence take laws with
\(H_2(\mu*\rho)\le\alpha m+o(m)\). Use the variational principle
of PADIC §§2–3 with \(Z=X+Y,\ q=2\). Equation (3) there and
the segment minimum imply under the minimizing law
\[
       I(X;Y)+I(Z;Y)+D(P_Y\Vert\rho)=o(m),\qquad
                            H(Y)\ge\sigma m-o(m).
\]
The sum of entropies of Y's successive bundles of \(r_i\) trits
given **both** lower prefixes is at least \(\sigma m-o(m)\);
the extra conditioning costs at most \(I(X;Y)\). An empty bundle
contributes zero.

Put \(\Delta=\gamma-\alpha\). Choose
\(0<\xi<\min(\Delta/8,\sigma\Delta/(1000t))\). Take l fixed so
large that \(t/l<\Delta/8\) and all but a proportion
\(<\min(\sigma/(16t),\xi/(2t))\) of length-l patterns in the
stationary law satisfy
\[
                f_l\ge(\alpha-\xi)l,\qquad
                \text{trit count}\ge(\gamma-\xi)l .
\]
This is possible by the ergodic limits. For each offset partition
into l-blocks. Use (4) of PADIC with these blocks, averaging over
offsets. The local X cost \(F_i\) is at least the corresponding
\(f_l\), by conditional mixing of the later independent digits.
The resulting average contribution per letter is therefore at
least \(\alpha-2\xi-o(1)\) before improving any block.

Over all full block starts in the segment and their histories,
a proportion at least \(\sigma/(3t)\) have a good pattern and
first-bundle Y entropy at least \(\sigma/2\), for all sufficiently
large n. Indeed the average is at least \(\sigma-o(1)\), the
maximum t, and the bad-pattern frequency is controlled by
Birkhoff. Both local mutual informations of PADIC (4) tend to zero
on average by the chain rule, since l is fixed.
In a group of length L trits with a first bundle of at most t
trits, exact vanishing and positive first-bundle entropy force
the X law invariant by a difference of valuation less than t.
Its entropy is then at least \(L-t\). Compactness, as in PADIC,
applies uniformly to the finitely many possible lengths. Thus on
at least a proportion \(\sigma/(4t)\) of block starts and histories
the X cost is at least \((\alpha+\Delta/2)l\). Using this instead
of the basic lower bound \((\alpha-\xi)l\) on those good patterns
contradicts \(\alpha m+o(m)\) by the choice of \(\xi\).
This proves (2).

## 3. Separation

At fixed pattern the distinct first n words have distinct
translations modulo \(3^{s_{Bn}}\). Indeed after clearing
\(P^{n-1}\), the numerator is one of the form
\(\sum_{j=1}^{s_n}3^{j-1}2^{nt-D_j}\) for the concatenated word.
It is less than \(3^{tn}2^{tn}\), and successive dyadic valuations
recover the positions, including in the presence of empty blocks.
The zero count gives only the empty choice. Our choice of B and
the ergodic theorem give enough trits.

For any choice of the product laws, group the first n letters by
their translation \(z\bmod3^{s_n}\) with masses \(b_z\), and let
\(\rho_z\) be the conditional law of the higher
\(s_{Bn}-s_n\) digits after undoing the common tail multiplier
\(P^{-n}\). Separation and the source entropy assumption imply
\[
  \sum_z b_z^2\le3^{-f_n},\qquad
  \sum_z b_z^2 S_2(\rho_z)
     \le3^{-\sum_{i\le n}k_{r_i}}
     =3^{-(\mathbb E k_{r_1}+o(1))n}.
\]
Here \(S_2\) denotes the sum of squared atom masses.
Take \(\sigma>0\) with
\(\sigma(B-1)<\mathbb E k_{r_1}-\alpha\). The groups with
\(H_2(\rho_z)<\sigma m\) have total squared mass exponentially
below \(3^{-f_n}\), and the remaining groups obey (2) on combining
with the independent segment. The full collision sum, equal to
\(\sum_z b_z^2 S_2(\rho_z*\mu)\), is exponentially smaller than
\(3^{-\alpha Bn}\), uniformly over the choices. This contradicts
the limit of \(f_{Bn}\) and proves (1).

## 4. Fourier pressure

Let \(M_r=\binom tr\), use all such words uniformly, write
\(w_r(x)=|\mathbb E\exp(2\pi i Cx)|^2\) and put
\(v_r=(1-\lambda)w_r+\lambda\) with \(0<\lambda<1\).
The latter function is the average of squared Fourier moduli for
laws \((1-\sqrt\lambda)\pi_r+\sqrt\lambda\,\delta_W\), where
\(\pi_r\) is uniform and W is sampled uniformly. Their collision
entropy is \(-\log_3[(1-\lambda)/M_r+\lambda]\).
If the expectation of this last number exceeds \(\gamma\),
then for almost every sequence, reading the first n letters in
**reverse order** and writing those counts as \(r'_i\),
\[
 \sup_{y_0\in\mathbb T}
 \sum_{3^{r'_i}y_i=P y_{i-1},\ 1\le i\le n}
                        \prod_{i=1}^n v_{r'_i}(y_i)
                                  \le 3^{o(n)} .                    \tag{3}
\]
For a fixed choice of the perturbed laws the maximum is at zero
by expanding in nonnegative Fourier coefficients, as in
[TRANSFER §1](../pressure/TRANSFER.md). There the sum is
\(3^{s_n}S_2(\mu_n)\) by Parseval. Average the independent
choices of W, using the uniformity in (1). For an ergodic
environment read in the other direction, apply the proof to the
reversed stationary law with the segment ending at a fixed
origin. The prefix and pattern averages used in Sections 1–3
hold also for these segments, including the split into fixed
proportions, by the two-sided ergodic theorem. In the last case
the convergence of the minima at segments ending at the origin
uses Kingman's theorem under the inverse shift.
