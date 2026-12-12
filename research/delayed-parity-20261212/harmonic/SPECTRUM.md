# Hausdorff dimensions of ternary addresses with large rows

**PROPOSED written theorem.** Use the binary paths, legal inverse
words and raw and geometric trit rows \(R_n,W_k\) defined in
[VARIATION §1](VARIATION.md). The address space is the group of
ternary units with distance \(3^{-v_3(z-z')}\), and the dimensions
below are Hausdorff dimensions. Put
\[
       \gamma=\log_2 3,\qquad \alpha=1/\gamma,\qquad
       H_2(s)=-s\log_2 s-(1-s)\log_2(1-s)
\]
with the usual zero terms at endpoints. Define
\[
  \rho(z)=\limsup_{n\to\infty}
      \max_{w\ \mathrm{legal\ at}\ z,\ |w|=n}\frac{q(w)}n .
\]
This is an inverse maximum. It permits unrelated maximizing
words at successive lengths.

## 1. Results

At **every** ternary unit,
\[
 \boxed{\begin{aligned}
   \limsup_n n^{-1}\log_2 R_n(z)&=(\gamma\rho(z)-1)_+,\\
   \limsup_k k^{-1}\log_3 W_k(z)&=(1-\alpha/\rho(z))_+ .
 \end{aligned}}                                                    \tag{1}
\]
The bounds used here compare the linear rows to individual
maximum slopes up to polynomial losses. For
\(\alpha\le r\le1\),
\[
 \boxed{\displaystyle
    \dim\{z:\rho(z)\ge r\}=\frac{H_2(r)}{\gamma r}.}                \tag{2}
\]
The same dimension holds after requiring \(\rho(z)=r\),
**simultaneous limits** in both lines of (1), and
\(R_n(z),W_n(z)\to+\infty\).
In particular
\[
 \begin{split}
 \dim\{z:W_k(z)\to+\infty\}
    &=H_2(\alpha)=0.94995\ldots,\\
 \dim\{z:\limsup_k k^{-1}\log_3 W_k(z)\ge\lambda\}
    &=(1-\lambda)H_2\!\left(\frac{\alpha}{1-\lambda}\right),
                    \qquad 0<\lambda\le1-\alpha .                 \tag{3}
 \end{split}
\]
The first line still holds if only subexponential divergence
is counted. In the second line one may require the limit
to equal \(\lambda\). At \(\lambda=0\) the weak inequality
instead holds on all units. These conclusions concern an
uncountable address space. At every fixed **positive integer**
both rows have a finite limit by [FIRST](FIRST.md) and
[VARIATION](VARIATION.md).

The coding and dimension calculation for \(\rho\) is elementary.
For the linear row comparison from below and the assertions
at zero growth we use [VARIATION](VARIATION.md) and
[FLOOR §2](../slopes/FLOOR.md), requiring the analytic input
in [TAO](TAO.md). No assumption on ordinary trajectories
or numerical irrationality exponent is needed. For context
[PR230, SUPPLIED](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/SUPPLIED.md)
discusses uniform inverse supply **below** a different threshold,
the positive root of \(H_2(s)=\gamma s\).
Our lower dimension argument starts at \(\alpha\), where
a typical normalized intercept can first be kept subexponential
by a simple drift bound.

## 2. Comparison with a maximum

Let \(M_n\) be the largest slope \(a_w=3^{q(w)}2^{-|w|}\)
over legal words of length **at most** n. Define \(N_k\)
similarly for grade at most k. Include the empty word.
Then on the units
\[
 \begin{split}
       M_n\ll R_n\ll (1+n)^5 M_n,\qquad
       N_k\ll W_k\ll (1+k)^5 N_k.                                \tag{4}
 \end{split}
\]
Indeed (1) of VARIATION bounds all earlier rows by a constant
times the corresponding last one. Each legal word occurs in
the row of its own length or, up to a factor two, its own grade.
This proves the lower comparisons.

For the upper bounds use the first maximum cut of VARIATION
with score \(\alpha t-q\), now **exactly at zero slope drift**.
Write a word as a strict prefix u followed by a root v,
using this score. Every suffix of u has slope at most one.
In a word of length t and grade q write
\[
        F_w(x)=a_w(x+V_w),\qquad
        V_w=\sum_{i:\,w_i=1} 2^i 3^{-q_{i+1}(w)}
\]
where indices start at zero and \(q_{i+1}\) is the grade through
that bit. At fixed t, q, z the \(V_w\) of legal words have
spacing at least one. Indeed choose any ordinary positive integer
\(y\equiv z\bmod3^q\). Inversion gives distinct positive integer
starts \(y/a_w-V_w\), by the determinism of the ordinary shortcut.

For the strict prefix of length j, \(a_u V_u\le j/2\)
since each odd letter contributes half the slope of its
following suffix. At fixed grade and endpoint the total
weight of possible strict prefixes is at most \(1+j/2\),
by spacing and \(a_u\le1\). For a root of length l every
prefix has slope at least one. Hence \(V_v\le l/2\) by
the displayed formula, as each term is half the reciprocal
of the slope through that letter. At fixed grade, length and
endpoint there are at most \(1+l/2\) such roots. At total
length n and fixed grade this bounds the full weighted sum
by \(O((1+n)^4)\) times the maximum permitted slope of v:
sum over the cut and its grade and apply the two preceding
bounds. Summing over total grade proves the first upper
bound of (4). At fixed grade k and lengths \(t\le16k\),
the root slopes are at most \(N_k\), giving the second bound
on summing over t. Longer lengths cost \(O(1)\) in total:
for \(k>0\) use
\(\sum_{t>16k} 3^k2^{-t}\binom tk\), whose terms decay
geometrically there and whose first term is \(O(1)\) by
\(\binom{16k}k\le(16e)^k\). Grade zero is immediate.

Now the largest log slope per date has positive part
\((\gamma\rho-1)_+\) in the limit superior. Passing to
the running maximum does not change this rate, since
finitely many short words contribute bounded log slopes.
For positive log slopes the grade tends to infinity with
the length and the rate per grade in base three is
\(1-\alpha/(q/t)\). Taking the maximum through k gives
the second line of (1) by the same reasoning. In detail, for
any \(\epsilon>0\), all sufficiently long words satisfy
\(q/t\le\rho+\epsilon\), and a sequence attains ratios
tending to \(\rho\). The latter is positive on units,
for example by repeating the bounded-gap construction of
VARIATION §2. This proves (1).

We will also need
\[
           \rho(z)<\alpha\quad\Longrightarrow\quad D(z)<\infty,   \tag{5}
\]
where D is the common limit. Choose a fixed
\(\max(1/2,\rho(z))<\beta<\alpha\) and use the cut with
score \(\beta t-q\). There are only finitely many legal
roots now, since all roots have grade at least \(\beta t\).
For any endpoint, the total weight of the strict paths
at a fixed time is uniformly bounded by
[FLOOR §2](../slopes/FLOOR.md), using an ordinary positive
representative for each finite row. Thus \(R_n(z)\) is bounded
by a constant depending on this finite root list. This proves
(5) by VARIATION. In fact the convergence of both rows at
such z is faster than every power of their respective indices.
Use the same finite-root cut in the signed sum (9) there,
with [FLOOR (5)](../slopes/FLOOR.md) for the new strict
prefixes. This gives an arbitrarily rapid bound for the
tail from time n or grade n, since both require prefix
length at least n minus the maximum root length.

## 3. Dimension upper bound

For \(1/2<s<r\), every unit with \(\rho\ge r\) is in
infinitely many cylinders of legal words of length n and
grade at least sn. At each n there are at most
\((n+1)2^{nH_2(s)}\) such words, and each cylinder has
diameter at most \(3^{-sn}\). The covering sum in any
dimension greater than \(H_2(s)/(\gamma s)\) converges.
Take \(s\uparrow r\). This proves the upper half of (2).
By (5) it also proves the upper bound at divergence.

## 4. A Bernoulli coding with subexponential multiplicity

Fix \(\alpha\le r<1\). Draw independent bits \(b_i\) of
mean r in **backwards** reading order. Form
\(w_n=b_n\cdots b_1\), \(Q_n=q(w_n)\). The cylinders
\(F_{w_n}(\mathbb Z_3)\) are nested and their diameters
\(3^{-Q_n}\) tend to zero almost surely. Let z be their
intersection point and \(\mu_r\) its law. It is supported
on units. We claim \(\mu_r\) assigns zero mass to every
Borel set of dimension less than \(H_2(r)/(\gamma r)\).

Fix small \(\epsilon>0\) and restrict the paths to
\[
                   |Q_i-r i|\le\epsilon i\qquad(i\ge m)
\]
for a fixed m. These sets exhaust almost all paths as
\(m\to\infty\) by the strong law. For a large k take the
**first** n with \(Q_n=k\). Then
\(k/(r+\epsilon)\le n\le k/(r-\epsilon)\). Each prefix of
\(w_n\) of length j has grade
\[
             Q_n-Q_{n-j}\ge rj-2\epsilon n-m .
\]
Since \(r\ge\alpha\), this gives
\[
                     V_{w_n}\le n\,3^{2\epsilon n+m}.
\]
Thus for each such n, the number of possible words coding
into any single specified k-trit cylinder is at most
\(1+n3^{2\epsilon n+m}\) by spacing. Each word has probability
\[
      r^k(1-r)^{n-k}\le 2^{-n(H_2(r)-O_r(\epsilon))}.
\]
Summing over \(O_r(k)\) possible n gives a bound on the
restricted measure of each k-trit cylinder by
\[
               C_{m,r,\epsilon}\,
                3^{-k(H_2(r)/(\gamma r)-O_r(\epsilon))} .
\]
This proves the claim by covering a set of strictly smaller
dimension, taking \(\epsilon\) small enough first, then
letting m grow. Covers by trit balls suffice in the ternary
metric.

In particular the upper bound in §3 and strict decrease of
\(H_2(r)/r\) show that almost surely \(\rho(z)\le r\).
Indeed apply §3 at each rational \(s>r\), \(s\le1\).
The sampled paths give the opposite inequality. The linear
row growth limits also follow: at every n use
\(R_n(z)\ge 3^{Q_n}2^{-n}\), and for every k use
\(W_k(z)\ge\tfrac12 3^k2^{-n}\) at its first time n.
By the strong law these attain both rates of (1) as lower
limits. For \(r>\alpha\) they imply divergence.

At \(r=\alpha\), the walk \(\gamma Q_n-n\) has centered
bounded increments and reaches arbitrarily high positive
values almost surely. Indeed stop at the first exit from
\((-N,M)\). The stopping time is finite by runs of ones.
The stopped walk is bounded, so taking expectations gives
probability at least \(N/(N+M+1)\) of exiting upwards.
Let N increase, then take all positive integers M.
Consequently \(R_n\) is unbounded and both rows diverge by
VARIATION. This proves the claimed lower bound even with
simultaneous subexponential divergence. Finally at \(r=1\)
take \(z=-1\), supporting every all-one word. Its exact
growth rates follow from these words and (1). This proves
(2)–(3).

The [finite controls](check_variation.py) verify the cuts,
charges and spacing on short words. They do not address the
infinite coding or the asserted dimensions.
