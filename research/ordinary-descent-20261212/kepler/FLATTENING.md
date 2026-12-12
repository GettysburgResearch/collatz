# All Rényi dimensions for separated affine series over the p-adic integers

**Proposed written results.** We give a direct entropy proof
for all real orders above one. The application is to the
full geometric family of ternary Syracuse measures and to
the numbers of legal inverse words at fixed grade and clock.
No absolute continuity is inferred from full dimension.

The comparison in the real setting is
[Shmerkin, Annals 2019, Theorems 6.2 and 6.6](https://doi.org/10.4007/annals.2019.189.2.1)
and the [survey on self-similar measures](https://arxiv.org/abs/1907.07121).
For entropy of the ternary family see Leen's
[Tilted 3-adic Syracuse laws](https://doi.org/10.5281/zenodo.23268832)
and [PRELUDE §1](../riemann/PRELUDE.md).
We use no real or p-adic inverse theorem as an input. On finite
cyclic prime-power groups a single unit generates the entire
group. The proof uses this fact on blocks of a fixed large length
after a relative entropy variational identity.

## 1. A variational identity and a flattening lemma

In this section all groups are finite. Use counting-measure norms,
natural logs, Shannon entropy H, relative entropy D and mutual
information I. For a probability vector u and \(1<q<\infty\)
put
\[
                u^{[q]}(x)=u(x)^q/\|u\|_q^q.
\]
For independent addition as an operator on probability laws
u,v on a finite abelian group, we claim
\[
\boxed{\displaystyle
 \log\frac{\|u\|_q^q}{\|u*v\|_q^q}
  =\min_{X,Y}
   \big[D(X\Vert u^{[q]})+qD(Y\Vert v)
                   + I(X;Y)+(q-1)I(X+Y;Y)\big].}              \tag{1}
\]
The minimum allows **arbitrary joint laws** of X and Y. To verify,
put \(Z=X+Y\), use the Gibbs variational formula first on Z and
then on its fibers. This gives
\[
 \log\|u*v\|_q^q
  =\max_{X,Y}\big[ qH(X,Y)-(q-1)H(Z)
           +q\mathbb E\log u(X)+q\mathbb E\log v(Y)\big].
\]
The maximizing law puts \(Z\sim(u*v)^{[q]}\) and takes the
ordinary product law u times v conditioned on the sum. Substitute
\(H(Z)-H(X)=I(Z;Y)-I(X;Y)\) to obtain (1). Infinite relative
entropy excludes incompatible supports throughout.

Fix a prime p. Write \(\mu_j\) for the projection of a
probability \(\mu\) on \(\mathbb Z_p\) to \(\mathbb Z/p^j\),
and \(a_j=\|\mu_j\|_q\). Suppose that given any prefix of i
low digits of positive probability, the next l digits have
conditional law with q-norm at most \(a_l\). Then
\(a_{i+l}\le a_i a_l\), and
\(\rho=\lim a_j^{1/j}\) exists. Suppose
\[
                           \rho>p^{1/q-1}.                       \tag{2}
\]
For any fixed \(\delta>0\), there is \(c>0\) such that for
large N and **all** probabilities v on \(\mathbb Z/p^N\)
with \(\|v\|_\infty\le e^{-\delta N}\),
\[
                        \|\mu_N*v\|_q\le e^{-c N} a_N .           \tag{3}
\]
The estimate also holds after applying any translation and
unit multiplier to \(\mu_N\), by conjugating the convolution.

Suppose otherwise and take a sequence \(N\to\infty\) on
which the left side of (1) is \(o(N)\), with \(u=\mu_N\).
For the optimizing pair every term on the right is \(o(N)\).
In particular
\[
  H(Y)\ge\delta N-o(N),\qquad
  H(X)+q\mathbb E\log\mu_N(X)=N q\log\rho+o(N).                    \tag{4}
\]

Split the N low-to-high digits into disjoint consecutive blocks
of length l with possible shorter end blocks. This can be done
in each of the l offsets. For a block J write X',Y',Z' for its
digits viewed as one residue. The past consists of the lower
digits, before J. By the chain rule the second expression of (4)
is the sum over blocks of
\[
          \mathbb E\big[H(P)+q\textstyle\sum_x P(x)\log U(x)\big],
\]
where P is the law of X' given the X past and U is the
conditional law in \(\mu_N\) at the same past. The inner
expression is at most \(q\log a_{|J|}\) by the hypothesis
and the variational formula. It is also at most
\(-(q-1)H(P)\) by \(D(P\Vert U)\ge0\). By (2) we can choose
\(\epsilon>0,\gamma>0\) such that
\[
                -(q-1)(\log p-\epsilon)<q\log\rho-\gamma .
\]
Thus on a full block, whenever \(H(P)\ge l(\log p-\epsilon)\),
at least \(\gamma l\) is lost against \(q\log a_l\).
For fixed l the sum of probabilities of these events, divided
by the number of full blocks, has limsup at most
\[
                \frac{q\log a_l/l-q\log\rho}{\gamma}.
\]
It tends to zero as l grows, uniformly in the choice of offset.
Conditioning P also on the Y past gives a law \(P'\). The
average relative entropy \(D(P'\Vert P)\) summed over the
blocks is at most \(I(X;Y)=o(N)\) by the chain rule.
For fixed l this allows us to replace P by \(P'\) and the
entropy threshold by \(l(\log p-\epsilon/2)\), up to
\(o(N)\) in the sum of probabilities, by continuity of entropy
and Pinsker's inequality.

Condition now on both pasts. X and Z pasts are interchangeable
given the Y past. The sum of the within-block conditional
mutual informations of X',Y' is at most \(I(X;Y)\).
Indeed expand \(H(X)+H(Y)-H(X,Y)\) in blocks and further
condition the individual entropies on both pasts.
The analogous sum with Z',Y' is at most \(I(Z;Y)\).
Both are \(o(N)\). Given the pasts, Z' is X'+Y' plus a
known carry modulo \(p^l\).
If these two within-block informations both vanish, then
X' and Y' are independent and their sum is independent of Y'.
If the first digit of Y' has positive entropy, two possible
translations differ by a unit modulo p. Hence X' must be
uniform by invariance under this unit. By compactness, for
each \(\eta>0\) there is a strictly positive lower bound on
the sum of the two informations when the entropy of the first
Y' digit is at least \(\eta\) and that of X' is at most
\(l(\log p-\epsilon/2)\).

Consequently the fraction, averaged over pasts, of full
blocks at which the first Y' digit has entropy at least
\(\eta\) given both pasts is bounded in limsup by a quantity
tending to zero as l grows. Summing over offsets accounts for
every position except at most l final digits. Conditioning
the successive Y digit entropies also on the X past costs
at most \(I(X;Y)=o(N)\) in total. As \(\eta\) is arbitrary
this forces \(H(Y)=o(N)\), contradicting (4). This proves (3).

## 2. Separated p-adic addresses

Let \(\mu\) be the law of the infinite address of independent
maps
\[
                 F_i(x)=b_i+p u_i x,\qquad
                 b_i\in\mathbb Z_p,\quad u_i\in\mathbb Z_p^\times
\]
of probabilities \(w_i>0\) on a finite or countable alphabet.
The first map is outermost. At word length n write
\(F_v(x)=b_v+p^n u_v x\). The following hypothesis suffices.
For infinitely many n there is a set of good words with:

* total discarded probability at most \(p^{-2n}\),
* at most \(e^{o(n)}\) different \(u_v\) on the good words,
* for some fixed integer \(C\ge2\), distinct \(b_v\bmod p^{Cn}\)
  among good words having the same \(u_v\).

For finite alphabets the middle condition is automatic by
commutativity. Then for every \(1<q<\infty\),
\[
 \boxed{\displaystyle
       \lim_{n\to\infty}\|\mu_n\|_q^{1/n}
          =\max\left(p^{1/q-1},
                       \left(\sum_iw_i^q\right)^{1/q}\right).}    \tag{5}
\]
At \(q=\infty\) use \(\sup_i w_i\) for the second entry.
One can group a fixed number of levels into a prime-power
base, as explained below.

Indeed a prefix of n digits is determined by the first n maps.
Conditioning on that prefix, the upper part is a mixture of
translates and unit multiples of \(\mu\), so the conditional
norm hypothesis of §1 holds. Each lower bound in (5) follows
by comparison with uniform measure on \(p^n\) residues, or by
keeping the individual word powers before summing coincidences.

Suppose the limiting norm base \(\rho\) exceeds both entries
on the right of (5), and put \(N=(C-1)n\). Group the good words
by their unit u and their length-n cylinder z. Write \(m_{u,z}\)
for the group mass and \(\theta_{u,z}\) for the conditional
law, modulo \(p^N\), of \((b_v-z)/p^n\) in that group, using
integer representatives for z. The conditional upper digits
from that group have law \(\theta_{u,z}*(u\mu_N)\), where
\(u\mu_N\) means the pushforward by multiplication.
For each fixed u the cylinder supports are disjoint, so
the q-th norm power of this contribution at depth Cn is
\[
                       \sum_z m_{u,z}^q
                       \|\theta_{u,z}*(u\mu_N)\|_q^q.
\]
Always \(\sum_{u,z}m_{u,z}^q\le a_n^q\).
On groups with \(\|\theta_{u,z}\|_\infty>e^{-\eta n}\),
separation gives an individual word of probability greater
than \(m_{u,z}e^{-\eta n}\). Hence their group masses satisfy
\[
       \sum_{\rm such\ groups}m_{u,z}^q
               \le e^{q\eta n}\left(\sum_iw_i^q\right)^n
               \le e^{-c n}a_n^q
\]
for sufficiently small \(\eta,c>0\). Use the trivial
convolution bound \(a_N\) there. On all other groups (3)
gives an exponential saving against \(a_N\). Summing over
the subexponentially many units by the triangle inequality,
and restoring the discarded mass, gives
\[
             a_{Cn}\le p^{-2n}+e^{-c' n}a_n a_N                 \tag{6a}
\]
with the first term improvable to \(p^{-2n}a_N\): every
discarded prefix carries an isometric copy of \(\mu_N\) on
its own cylinder. Use this improved bound. Since
\(a_j=\rho^j e^{o(j)}\) and \(a_n\ge p^{-n}\), the result is
impossible. This proves (5). At infinity use
\(\|\mu_n\|_\infty\le\|\mu_n\|_q\) and let q tend to infinity
for the upper bound.

The same proof works with \(p^r\) in place of p for any
fixed \(r\ge1\), using base-\(p^r\) digits and the corresponding
replacement in (5). In the block argument, two different first
digits now give a subgroup containing the multiples of \(p^r\),
so invariance forces entropy at least \((l-1)\log(p^r)\)
on the block, still enough for large l. All other estimates
are unchanged.

## 3. Syracuse measures and their sharp exponential norms

Return to \(p=3\), use \(0<a<1\), and take
\[
                F_g(x)=(3x+1)2^{-g},\qquad
                  w_g=(1-a)a^{g-1},\quad g\ge1.
\]
For good n-gap words impose a fixed large upper bound \(L n\)
on total clock d. The discarded probability is at most
\(3^{-2n}\) by an exponential moment, and the number of
distinct units \(2^{-d}\) is \(O(n)\). At fixed d the
intercepts have the form
\[
       b_v=2^{-d}\sum_{i=1}^n 3^{i-1}2^{d-(g_1+\cdots+g_i)} .
\]
Their numerators are distinct ordinary integers. This is the
increasing-exponent argument of
[INVERSE §1](../trit/INVERSE.md). Their magnitudes are
at most \(3^n 2^{Ln}\), giving separation at depth Cn for
sufficiently large C. Thus for the cylinder densities
\(W_n^{(a)}(y)=3^n\mu_n(y\bmod3^n)\), with norms now taken
under trit Haar probability unless specified otherwise,
\[
 \boxed{\displaystyle
 \lim_{n\to\infty}\|W_n^{(a)}\|_q^{1/n}
       =\max\left(1,
           \frac{3^{1-1/q}(1-a)}{(1-a^q)^{1/q}}\right).}          \tag{6}
\]
At infinity the second entry is \(3(1-a)\).
At \(a=1/2\), [HARMONIC](HARMONIC.md) and
[SPECTRUM](SPECTRUM.md) give stronger constant-factor bounds,
with [COLLISION](COLLISION.md) for the critical second moment.
Formula (6) concerns the entire family at exponential scale.

## 4. The exact legal-word count exponents

For a trit y let \(N_{n,k}(y)\) be the number of legal n-gap
words of clock \(n+k\), requiring the divisions to be integral.
No condition is imposed on the final trit. Equivalently
\(y\in F_v\mathbb Z_3\). For \(\eta\ge0\) put
\[
    C(\eta)=(1+\eta)\log(1+\eta)-\eta\log\eta-\log3 ,
\]
with \(0\log0=0\). For any sequence \(k/n\to\eta<\infty\)
and \(1<q<\infty\),
\[
 \boxed{\displaystyle
 \lim_{n\to\infty}\frac1n\log\|N_{n,k}\|_q
   =\inf_{0<a<1}
       \left[\max\left\{-\log(3(1-a)),
                    -\tfrac1q\log(3(1-a^q))\right\}
                                      -\eta\log a\right].}        \tag{7}
\]
At \(q=1\) the answer is \(C(\eta)\). At infinity it is
\[
             \begin{cases}
             \eta\log(3/2),&0\le\eta\le2,\\
             C(\eta),&\eta\ge2.
             \end{cases}                                       \tag{8}
\]
The same exponents apply when the final trit must also be
a unit. In particular (8) improves the elementary spacing
bound \(2^k\) at positive linear excess up to twice the grade.

The upper bounds follow from
\[
              (3(1-a))^n a^k N_{n,k}\le W_n^{(a)}
\]
and (6). The mean is exactly
\(A_{n,k}=3^{-n}\binom{n+k-1}{k}\), multiplied by \(2/3\)
under the extra final-unit requirement. Thus its exponential
rate is \(C(\eta)\). For all q there are lower bounds with
rates \(C(\eta)\) and \(C(\eta)/q\), from the mean and the
integer-valued count. These two bounds may also be concatenated.
In outer-first order use \(n_1\) gaps with excess \(k_1\),
then \(n_2=n-n_1\) gaps with excess \(k_2=k-k_1\).
For \(1<q<\infty\) keep only these words, then raise to
q keeping the powers separately for each outer word. On its
cylinder the inverse image is Haar, giving the lower bound
\[
                \|N_{n,k}\|_q
               \ \ge\ A_{n_1,k_1}^{1/q}\ \|N_{n_2,k_2}\|_q .
\]
The final-unit convention if used applies to the second
factor only. At infinity one can fix a single outer word
and choose its input to maximize the second count.

For clarity, the two entries in the maximum in (7) cross at
the unique \(a_0\in(0,1)\) satisfying
\[
                   (1-a_0^q)/(1-a_0)^q=3^{q-1} .
\]
The ratio is strictly increasing. Write
\(\eta_- =a_0^q/(1-a_0^q)\) and
\(\eta_+=a_0/(1-a_0)\).
Differentiating in \(\log a\) gives (7) as \(C(\eta)/q\)
for \(\eta\le\eta_-\), \(C(\eta)\) for
\(\eta\ge\eta_+\), and the line joining these values in
between. Realize this line by the concatenation bound with
\(k_i/n_i\) tending respectively to \(\eta_-,\eta_+\),
rounding the split at a bounded cost in lengths.
At infinity the corresponding endpoints are 0 and 2,
using \(a_0=2/3\), and the same argument gives (8).
This proves all the asserted exponents.

These are norm estimates over all trit targets. A large norm
can be supplied by rare cylinders. It does not by itself give
an upper bound at a specified ordinary target better than
the supremum exponent.
