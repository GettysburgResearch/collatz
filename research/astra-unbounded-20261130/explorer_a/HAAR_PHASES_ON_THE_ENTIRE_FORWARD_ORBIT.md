# Haar phases at all raw dates of a positive escaping orbit

Suppose a positive odd ternary unit \(a\) has an escaping orbit. Sample one natural or canonical incoming ray at \(a\), with its fixed positive real residual \(L_a\), and append the whole ordinary forward trajectory \(y_t=T^t(a)\). Put \(j_t=J_t(a)\), \(B_t=3^{j_t}2^{-t}\). At every raw date the carried residual is \(L_{y_t}=B_tL_a\). The solenoid phase of the marked site is \(P_t=\pi(y_t-L_{y_t},y_t)=\pi(-B_tL_a,0)\), where \(\pi:\mathbb R\times\mathbb Q_3\to(\mathbb R\times\mathbb Q_3)/\Delta\mathbb Z[1/3]\).

**Written theorem.** Almost surely along **all forward raw dates**, the empirical law of \(P_t\) is solenoid Haar. More precisely, for any prescribed deterministic \(|w_t|\le1\) and fixed real \(\xi\ne0\),
\[
                    \frac1N\sum_{0\le t<N}w_t
                      \exp(2\pi i\xi B_t L_a)\longrightarrow0.         \tag{1}
\]
Countably many such weights and ordinary real frequencies may be imposed simultaneously. In particular the assertion holds on any prescribed positive-lower-density dates with normalization by their own count. It permits zero escape speed, arbitrarily deep nonmonotone excursions, and arbitrarily sparse new height records. Previously the pathwise forward conclusion used a lacunary record list. Its proof by itself does not control the density of the omitted dates. [Earlier record result and priority](ESCAPING_FORWARD_RECORD_PHASES.md) · [Earlier crossing-list theorem, 87be3aa8](https://github.com/GettysburgResearch/collatz/blob/87be3aa8837ecc64e83075d7571c6ab9e1646c2b/research/astra-global-rigidity-20261128/mass/ORDINARY_SOLENOID_SECTIONS.md)

On the incoming part of this same path the raw-date empirical limit is the particular singular stationary solenoid law. For an odd root the all-raw incoming derivation from the prior odd-date theorem is in the cited source. Thus the switch of time directions changes the full empirical law without selecting a zero-density outgoing record sequence. Formula (1) also gives the fair relative frequencies of any fixed raw parity words of \(\lfloor B_tL_a\rfloor\) at integer sites, jointly against any fixed bounded native-orbit observable. The ordinary positive native \(y_t\) already determines that observable. [Incoming raw-date law, equation (4)](RATIONAL_MULTIPLIER_RIGIDITY.md)

## Two scales for the same prefix average

The fixed-root ordinary residual law is absolutely continuous with respect to Hausdorff measure for the increasing gauge
\[
                  g(r)=r\sqrt{\log(1/r)}(\log\log(1/r))^3
\]
at small \(r\). The residual has compact support. Along a positive escaping path all vertices \(y_t\) are distinct. The true affine formula, or the uniform bound on the simple-path correction product, gives \(B_t\ge c_a y_t\) for a fixed \(c_a>0\), while \(B_t\le (3/2)^t\). [PR222, ordinary fixed-root gauge, df768cc7](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_REAL_FIBRE_DIMENSION.md)

Use the two-logarithm lower bound for 2 and 3. In particular there are absolute \(c>0,\kappa\ge1\) such that
\[
             \|h\log_3 2\|_{\mathbb R/\mathbb Z}
                       \ge c(1+|h|)^{-\kappa}\qquad(h\ne0).           \tag{2}
\]
Indeed take the nearest integer to \(h\log_3 2\) in the nonzero integral linear form in \(\log2,\log3\), whose coefficients are \(O(1+|h|)\). No optimized exponent is needed. [Baker and Wüstholz, *Logarithmic forms and group varieties*, J. Reine Angew. Math. 442 (1993), 19–62](https://doi.org/10.1515/crll.1993.442.19)

Fix \(N,\xi\) and put \(K=\kappa+4\). Split its normalized weighted phase sum into the terms \(B_t\ge N^K\) and \(B_t<N^K\). The two sums are each normalized by the original \(N\). For any \(s<t<N\),
\[
      \log_3(B_t/B_s)=j_t-j_s-(t-s)\log_3 2.                          \tag{3}
\]
Thus any two distinct high frequencies differ by at least \(c'N^{K-\kappa}\) in absolute physical size. This follows directly from (2)–(3) and \(|e^u-1|\gg |u|\) near equality; frequencies differing by a factor two or more are already further apart. For the high part \(H_N\), integrating on any fixed compact interval \(I\) gives
\[
                    \int_I |H_N(x)|^2\,dx\ll_{I,\xi}N^{-1}.
\]
Here and below the variable \(x\) replaces \(L_a\) in (1). The diagonal costs \(O_I(1/N)\), and an off-diagonal integral costs at most \(1/(\pi|\xi||B_t-B_s|)\) before normalization.

For the low portion discard \(B_t<N^{1/2}\): the distinct positive integers \(y_t\le c_a^{-1}N^{1/2}\) leave at most \(O_a(N^{1/2})\) such dates. In the remaining range \(N^{1/2}\le B_t<N^K\), a physical difference at most \(N^{1/4}\) implies by (3)
\[
                         \|(t-s)\log_3 2\|\ll N^{-1/4}.
\]
Partition the difference indices \(1,\ldots,N\) into consecutive blocks of length \(\lfloor N^{1/(8\kappa)}\rfloor\). Within one block (2) separates any two rotation points by at least a constant times \(N^{-1/8}\) on the circle. At most one can lie in the indicated arc for large \(N\). Hence there are \(O(N^{1-1/(8\kappa)})\) possible small-gap differences and at most \(O(N^{2-1/(8\kappa)})\) associated ordered pairs of dates. Bound their integrals trivially and all remaining ones by \(O_\xi(N^{-1/4})\). The normalized middle-frequency sum \(M_N\) consequently satisfies
\[
               \int_I |M_N(x)|^2\,dx\ll_{I,\xi} N^{-\delta},
                  \qquad\delta=\min(1/4,1/(8\kappa))>0.              \tag{4}
\]
This polynomial saving need not reach \(1/2\).

To pass to the singular original-root law, fix a threshold \(\eta>0\) and use the elementary mesh covering from the lacunary proof, **at a different precision for each frequency range**. The derivative of \(H_N\) costs \(O_\xi((3/2)^N)\). Cover its \(\eta\)-superlevel on \(I\) by the grid intervals of length \(r=c_{\eta,\xi}(3/2)^{-N}\) meeting that set. Their union lies in the \(\eta/2\)-superlevel on a fixed enlarged interval. Their combined \(g\)-cost is \(O_{\eta,\xi,I}(N^{-1/2}(\log N)^3)\) by the high-part integral and the ratio \(g(r)/r\). The derivative of the middle sum is only \(O_\xi(N^K)\), so choose \(r'=c_{\eta,\xi}N^{-K}\) for that part. By (4) its cover costs
\[
             O_{\eta,\xi,I,K}(N^{-\delta}\sqrt{\log N}
                                      (\log\log N)^3).
\]
Choose a sufficiently large fixed integer \(D\) and take \(N=\lfloor k^D\rfloor\), making both costs summable. The limsup over these \(N\) is \(g\)-Hausdorff null. Let \(\eta\) decrease over a countable positive sequence. The full average converges to zero on this subsequence at almost every original residual. For the full normalized sum the summands are bounded and the consecutive subsequence endpoints have ratio tending to one, which proves (1) at every intermediate \(N\).

The solenoid characters on \(\pi(-B_tL_a,0)\) have exactly the real frequencies in \(\mathbb Z[1/3]\), with the sign absorbed into \(\xi\). For a prescribed modulus \(m\), use the real characters of \(\mathbb R/m\mathbb Z\) and approximate the interval indicators determining \(\lfloor B_tL_a\rfloor\bmod m\); their boundaries have zero Haar mass. To mix with signed weights, sandwich the approximation error by the unweighted boundary-neighborhood frequency. The parity-word statement uses the usual bijection between input classes modulo \(2^h\) and length-\(h\) raw itineraries.

For any fixed window of future native symbols one can also recover the joint limiting laws of the phase history in that window. On occurrences of a fixed native word, every earlier \(P_t\) in the window is a fixed continuous function of the last phase by \(P_t=3^{-(y_t\bmod2)}\,2P_{t+1}\). Taking the word indicator as a deterministic weight identifies the joint law along every subsequence with a limiting word frequency. This uses one real residual sampled once for all dates. No new independent random variable is inserted at the forward end. A full outgoing Haar limit is compatible with an individual nonstationary bilateral history and does not on its own exclude the escaping component.
