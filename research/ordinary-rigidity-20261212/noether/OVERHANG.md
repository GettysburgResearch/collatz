# Extra trits in a finite word

This proposed theorem concerns the *unsmoothed* numerator on a
finite word, including digits **beyond** the number of ones.
It uses [QUENCHED](QUENCHED.md) and the paired-count Fourier
estimate of [GEOMETRIC §1](GEOMETRIC.md). The infinite-measure
arguments for absolute continuity are unnecessary here.

Use bits for logarithms and entropies and put \(\gamma=\log_2 3\).
Let \(0<p<1\) satisfy \(h_2(p)>p\gamma\). On a binary word of
length N, read outermost letter first and put
\[
 s=\#\text{ones},\quad
 C=\sum_{j=1}^s 3^{j-1}2^{N-D_j},\qquad
 Z_m=(s,C\bmod 3^{s+m})
\]
where \(D_j\) are the successive positions of the ones beginning
at one. Let \(\pi\) denote iid Bernoulli of parameter p.

**Claim.** For laws \(\nu_N\) of binary words whose local
statistics tend in probability to \(\pi\) on every fixed
block lattice, and \(m/N\to f>0\), one has
\[
 \limsup_{N\to\infty}
 \frac{\gamma\,\mathbb E_{\nu_N}(s+m)-H_{\nu_N}(Z_m)
                 -2D(\nu_N\Vert\pi_N)}{m}
 \ \le\ \omega(f),\qquad \omega(f)\longrightarrow0
                                            \quad(f\downarrow0). \tag{1}
\]
The lattice condition means convergence of empirical frequencies
of each finite binary pattern on each fixed arithmetic progression
of starting sites. It suffices to assume ordinary empirical
convergence in probability to \(\pi\). Indeed any subsequential
limit of the tuple of aligned empirical laws is almost surely
stationary under the corresponding power of the shift, with
average \(\pi\). Ergodicity of \(\pi\) under each power forces
every entry to be \(\pi\). In particular relative entropy
\(o(N)\) from \(\pi_N\) suffices by exponential concentration
of every fixed frequency and the two-set divergence inequality.
One may replace C by its multiple by any unit given s.

## 1. Fourier sum at an extra depth

Choose the fixed odd binary block size t, the paired-count
alphabet D, \(P=2^t,\ M=P/4\), and positive \(\lambda,\eta\)
as in GEOMETRIC §1. We use
\[
 \mathbb E\min_{r\in\{D-1,D\}}
       [-\log_3((1-\lambda)/{\textstyle\binom tr}+\lambda)-r]>0,
 \qquad t-\gamma\mathbb E D>0.
\]
At first let \(N=nt\). Fix a deterministic D-word of length n,
using the posterior of \(\pi\) given D. For each count list
\(r_i\in\{D_i-1,D_i\}\) consider circle paths in **reverse**
order, reindexing the reversed counts by \(i=0,\ldots,n-1\):
\[
    y_0\in3^{-m}\mathbb Z/\mathbb Z,\qquad
                  3^{r_i}y_{i+1}=P y_i \pmod 1 .
\]
Write \(x_i=M y_i\bmod1\) centered in \([-1/2,1/2)\), and set
\[
 Z(r,m)=\sum_{\rm paths}
       \prod_{i=0}^{n-1}v_{r_i}(y_{i+1})\,
                                \exp(-\eta |x_{i+1}|^2).
\]
Here \(v_r=(1-\lambda)|\phi_r|^2+\lambda\) as in GEOMETRIC,
and the displayed exponential has natural base. If \(p_D(s,z)\)
is the posterior mass of the indicated output, then
\[
        \sum_s 3^{s+m}\sum_z p_D(s,z)^2
                                \ \le\ \max_r Z(r,m).              \tag{2}
\]
In fact one may use \(P^{-n}C\) in place of C. For a prescribed
s and character of conductor dividing \(3^{s+m}\), insert the
indicator of that total into the Fourier expectation in GEOMETRIC
(3). The first Cauchy–Schwarz factor with power \(\lambda\)
is bounded by one, dropping this indicator and integrating
the counts in reverse chronological order of the word. Each
frequency at a block depends only on its **earlier** counts in
word order. The second factor retains the indicator. For each
fixed count list of total s the characters in Parseval are in
bijection with the displayed paths, because the successive
denominators lose \(r_i\) trits in word order and P is a unit.
Summing in s and averaging over the count lists proves (2).

## 2. Uniform estimates for a typical list of pairs

Take any sequence of D-words with empirical law tending to
the iid pair law, and any possible count choices. Uniformly in
those choices,
\[
  \sup_{y_0}\sum_{3^{r_i}y_{i+1}=P y_i}
                   \prod_i v_{r_i}(y_{i+1})\le 2^{o(n)} .          \tag{3}
\]
To see this, the log of the supremum is nonnegative, bounded
linearly in the length and subadditive on adjacent intervals.
Take a subsequential limit of empirical pair-and-count processes
in traversal order. Its ergodic components project almost surely
to the iid D law, by extremality. On each such component
the mean of the perturbed collision entropy exceeds the mean
count by the choice of t and \(\lambda\). Apply QUENCHED §4,
in reverse as needed. Hence the expectation of the log
supremum on l letters divided by l tends to zero on each
component and on the mixture by bounded convergence.
Subadditivity, averaged over the l offsets of a fixed-length
partition of each finite word, proves (3) by taking n and
then l to infinity.

For every fixed \(\varepsilon>0\) each traversal interval I of
length at least \(\varepsilon n\) satisfies
\[
               \sum_{i\in I}(t-\gamma r_i)\ge a|I|                \tag{4}
\]
eventually, for some fixed \(a>0\). Indeed the iid D empirical
limit on the whole list forces the same limit on any such
subinterval by extremality. Use \(r_i\le D_i\).

## 3. The initial entropy has to recur

We prove that for every \(\epsilon>0\), if \(m/n\) tends to
a sufficiently small **fixed positive** number, then
\[
                \limsup_n m^{-1}\log \max_r Z(r,m)
                                       \le\epsilon .               \tag{5}
\]
Suppose along a subsequence \(Z(r,m)\ge 2^{\epsilon m}\).
Give the paths their normalized weights and put
\(B=\sum_i\mathbb E|x_{i+1}|^2\). By (3) and the entropy
inequality for each starting point,
\[
 \epsilon m\le\log Z(r,m)
       \le H(y_0)+o(n)-(\eta\log_2 e)B.
\]
Thus \(H(y_0)\ge\epsilon m/2\) eventually and \(B=O(m)\)
with an absolute constant once the parameters have been fixed.
For the integer carries
\[
               e_i=3^{r_i}x_{i+1}-P x_i
\]
we have a fixed finite alphabet, and
\(\sum_i\Pr(e_i\ne0)\le C(1+B)\), since a nonzero carry
requires an adjacent phase of magnitude at least \(1/(P+3^t)\).

Take an interval \([i,i+l)\) of traversal steps. If
\(al>\gamma(m+ti)+1\) and (4) holds on this interval, its
carry word **alone recovers the initial phase**. In fact,
iterating the real recursion shows that two possible \(x_i\)
with these carries differ by at most \(2^{-al}\). Both are
on the grid of denominator \(3^{m+r_0+\cdots+r_{i-1}}\).
They coincide. The projected phase at i gives \(y_i\)
since M is a unit on this grid. Working backwards with P
a unit gives \(y_0\).

Use consecutive intervals starting at zero, each of length
\(l=\lceil K(m+i)\rceil\) for a sufficiently large fixed K.
The j-th length is at most \(K_1^j m\) for a fixed \(K_1\),
beginning at \(j=1\). For any fixed J the first J intervals
fit if the limiting ratio \(m/n\) is sufficiently small,
and (4) then applies on all of them. On each such interval,
writing b for the expected number of nonzero carries, the
alphabet bound and concavity imply
\[
        \epsilon m/2\le H(e_{i:i+l})\le b\log_2(C l/b).
\]
Consequently \(b\ge c_\epsilon m/j\), since
\(\sup_{j\ge1}j^{-1}\log_2(C K_1^j j/c)=O(1+\log(1/c))\)
as \(c\downarrow0\). Summing in j contradicts the previous
bound on total pulses for J sufficiently large. This proves
(5). In particular one must first fix the desired precision
and the finite geometric list before sending n to infinity.

## 4. Entropy comparison

Conditional on D let \(q_D\) denote the actual output law
under \(\nu_N\). On any D, Jensen gives
\[
 \gamma\,\mathbb E_{q_D}(s+m)-H(q_D)-2D(q_D\Vert p_D)
              \le\log\sum_s3^{s+m}\sum_z p_D(s,z)^2 .
\]
Drop conditioning for the output entropy, and use data
processing and the chain rule for divergence. The averaged
right hand side is bounded by \(\epsilon m+o(m)\) for small
fixed \(m/N\), by (2), (5) and the empirical hypothesis.
Indeed along subsubsequences one may realize the empirical
convergences almost surely and use the trivial \(O(n+m)\)
bound off typical lists, with \(m/N\) fixed. This proves (1)
on block multiples. Otherwise append independent \(\pi\) bits
to reach the next multiple of t, leaving m unchanged. The
new output is determined by the old one, the appended bits
and at most t extra trits of the old numerator. The divergence
is unchanged, the empirical condition persists, and the
bounded log cost does not affect (1).
