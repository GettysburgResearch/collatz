# Prescribing an inverse residue with polynomially many halvings

**PROPOSED written theorem.** The proof in §§1–5 is elementary.
See [Fixed](FIXED.md) for a shorter halving budget and
[Arrivals](ARRIVALS.md) for an application with additional inputs.
No statement about convergence of a given integer
is proved here. Logs are natural unless the base is indicated.

For the odd map
\[
       S(x)=(3x+1)/2^{v_2(3x+1)}
\]
write \(T_q(x)\) for the total exponent of two in q successive
odd steps, including each first halving.

**Theorem.** There are absolute constants \(C,K\) with the following
property. For every positive integer D there are positive integers
\(q,H_0\le C(1+\log D)^K\) such that for **every**
positive odd \(y\) prime to three, every odd residue representative
u and **every** \(H\ge H_0\), some positive odd x satisfies
\[
           S^q x=y,\qquad T_q(x)=H,\qquad x\equiv u\pmod D.       \tag{1}
\]
All intermediate odd arrivals in the inverse construction are
units at three. The final x may be divisible by three. The clock
q and threshold \(H_0\) can be chosen before learning u or y.
One may take \(K=16/5\), with \(q\ll (1+\log D)^{8/5}\).
The implicit constants are not optimized for computation.

**Comparison.** Logarithmic routing cost is already available
with other inputs. [PR 215, Progression floor](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md)
gives that cost, an exact mean gap of two for odd moduli, and
a strong counting lower bound using mixed-modulus estimates.
[PR 231, Logarithmic](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/LOGARITHMIC.md)
and [Masks](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/MASKS.md)
obtain common clocks, including an absolute gap cap for an odd
modulus. Their proof uses variable block clocks and a bound for
two logarithms. Such a clock can also be padded as in
[Arrivals](ARRIVALS.md).

Here we give a separate elementary calculation with independent
exponents in **arbitrarily translated** intervals. It avoids
logarithm estimates and supplies a polynomial-in-precision
replacement for the exponential corrections in
[PR 231, Steering](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/STEERING.md)
and [PR 230, Supplied §3](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/SUPPLIED.md).
For a fixed spacing between intervals [Fixed](FIXED.md)
further improves the elementary exponent.

## 1. Random exponents in disjoint intervals

Let
\[
    \gamma=\log_2 3,\qquad
    E=\sum_{i\ge1}\big(1-\cos(2\pi/2^i)\big),\qquad
    c=\gamma/E .
\]
Fix \(0<\theta<e^{-c}\). In particular \(\theta=5/8\) is allowed.
Indeed \(E>3.39\) by its first six terms, \(\gamma<1.585\), and
\(\log(8/5)>.47\). Take a sufficiently large integer n, an odd
positive integer d and parameters
\[
     k=\max(2,\lceil\log_3 d\rceil)\le n^\theta,
     \quad B=\lceil\tfrac12\log_3(C n)\rceil,
     \quad L=2\cdot3^{2B-1}.
\]
Here C is a sufficiently large fixed constant depending only on
\(\theta\), chosen below. Thus \(B\asymp\log n\) and
\(L\asymp_\theta n\).
For any nonnegative integers \(b_1,\ldots,b_n\) let \(r_j\) be independent uniform
integers in \([0,L)\). Put
\[
       M=3^n d,\qquad
       A=\sum_{j=1}^n 3^{n-j}2^{b_j+r_j}.                       \tag{2}
\]
The following **relative** estimate holds uniformly, with no
restriction on the \(b_j\). We will later separate their intervals
to obtain legal ordered exponents.
\[
       \Pr\{A\equiv a\pmod M\}
       =\frac{3}{2M}\big(1+O_\theta(n^{-\eta})\big)
                       \qquad(3\nmid a).                         \tag{3}
\]
Here \(\eta=\eta(\theta)>0\). Of course \(A\) is always a unit at three.

Write \(e(t)=\exp(2\pi i t)\) and
\[
   \phi_j(h)=\left|\frac1L\sum_{r=0}^{L-1}
             e\left(\frac{h2^{b_j+r}}{3^j d}\right)\right|,
   \quad w_j(h)=-\log\phi_j(h),\quad W(h)=\sum_{j=1}^n w_j(h).
\]
Allow infinite losses. We regard h as an additive frequency
modulo M, with its prefix at row j given by \(h\bmod 3^j d\).
Thus every next row appends exactly one trit. Independence gives
\[
                   |\mathbb E e(hA/M)|=e^{-W(h)} .              \tag{4}
\]
We will control the sum in (4) by separately counting possible
prefixes where one factor is large, and bounding the total
weight of all continuations of any one prefix.

## 2. A uniform bound for the continuations

For every fixed power \(0<\delta<1\) and every prefix through row p,
\[
       \sum_{\substack{h\bmod M\\h\text{ extends the prefix}}}
           \prod_{j=p+1}^n\phi_j(h)^\delta\ll_{\delta}1 .                 \tag{5}
\]
The bound includes \(p=0\), with a residue fixed modulo d.

**Local orthogonality.** For \(1\le s\le\min(j,2B)\),
given h modulo \(3^{j-s}d\), sum over its \(3^s\) lifts at row j.
Then
\[
                         \sum\phi_j(h)^2\le3/2.                   \tag{6}
\]
Indeed \(2^{b_j+r}\) runs uniformly over the units modulo
\(3^s\), since the order of two is \(2\cdot3^{s-1}\) and
this divides L. The order follows by cubing, starting with
\(4-1=3\), to get \(v_3(4^{3^a}-1)=a+1\).
Expanding the squares and summing over the lifts pairs precisely
the exponents with equal residue. The remaining phases have
modulus one. Thus the sum is *at most*
\(3^s/\varphi(3^s)=3/2\), which will suffice.

For distinct lifts h and h' whose difference at row j has
additive order \(3^a\), \(2\le a\le 2B\), we also have
\[
                     \phi_j(h)^2+\phi_j(h')^2\le1.              \tag{7}
\]
The two unit vectors of phases indexed by r, normalized by
\(L^{-1/2}\), are orthogonal. Their inner product is a primitive
character averaged over all units modulo \(3^a\), which is zero
by subtracting the sum over multiples of three from the full sum.
Projecting the unit constant vector onto the two vectors proves (7).

**A block estimate.** Partition the remaining rows into consecutive
blocks of B rows and a possible shorter final piece. For any one
block of length \(l\le B\), with fixed starting prefix, let
\(V(r)\) be the product of the \(\phi_j^\delta\) on the block for
each prefix r at its end. Then
\[
                         \sum_r V(r)^{1/2}\le C_0(\delta).        \tag{8}
\]
Take \(u=\lceil 4/\delta\rceil\). If \(l<u\), count the lifts.
Otherwise drop all but the last u factors and apply Hölder with
exponent u. For the row with i later rows in the block,
\(0\le i<u\), the sum over the block lifts of its amplitudes
raised to power \(u\delta/2\ge2\) is at most \(3^i(3/2)\) by (6).

For a prefix p before a full block let \(s(p)=\max_r V(r)\)
over its one-block extensions. Suppose another full block follows.
For any distinct extensions r and r' in the first block,
\[
                 s(r)^{2/(\delta B)}+s(r')^{2/(\delta B)}\le1 .
\]
In fact, choose maximizing continuations in the following block.
At every row there the two frequencies differ by a character
of order \(3^a\) with \(2\le a\le2B\), by the position of their
first differing trit. Apply the arithmetic-geometric mean bound
to the two lists of squared amplitudes separately, then (7).

Consequently
\[
           \sum_r V(r)\sqrt{s(r)}
                         \le(1+O_\delta(n^{-2}))\sqrt{s(p)} .    \tag{9}
\]
Choose a small fixed \(v>0\) such that
\((1-e^{-2v/\delta})^{\delta B/4}\le n^{-2}\) for large n, using
\(B\gg\log n\). If all \(s(r)\le e^{-v B}\), the sum is at
most \(C_0 e^{-vB/2}\sqrt{s(p)}\) by (8). Otherwise one term
is at most \(s(p)\le\sqrt{s(p)}\), and all the other terms
have \(\sqrt{s(r)}\le n^{-2}\) by the preceding comparison. Apply
(8) again. A last full block costs at most \(C_0\sqrt{s(p)}\)
without a following factor, and a partial block costs at most
\(C_0\). Iterating (9) over at most n blocks proves (5).

## 3. A binary digit bound on one prefix

Write \(D_j=k+j\). For each fixed \(\epsilon>0\) and sufficiently
large C in §1 we have
\[
 \begin{aligned}
  w_j(h)&\ge1/(16D_j)\qquad\text{for every nonzero prefix},\\
  \#\{h\bmod 3^jd:\ h\ne0,\ w_j(h)\le w\}
      &\ll_\epsilon \exp((c+\epsilon)D_j w\log D_j)
                                      \qquad(w\ge0).             \tag{10}
 \end{aligned}
\]
All constants are independent of the exponent shifts in (2).

Fix a row. Put \(m=3^jd\), \(l=\lceil\log_2 m\rceil\le2D_j\)
and \(z_r=e(2^{b_j+r}h/m)\).
For some unit complex number u,
\[
           \sum_{r<L}|z_r-u|^2=2L(1-\phi_j).
\]
As \(z_{r+1}=z_r^2\), we have
\[
     \sum_{r=0}^{L-2}|z_r-1|^2
          =\sum_{r=0}^{L-2}|z_{r+1}-z_r|^2\le8L(1-\phi_j).
\]
A change between two consecutive digits in the first L binary
digits of \(\{2^{b_j}h/m\}\) costs at least two in the left side.
Indeed the corresponding phase has fractional argument between
\(1/4\) and \(3/4\). Hence there are at most \(4Lw_j\) changes.
Partition the digits into \(\lfloor L/l\rfloor\) complete length-l
blocks, omitting any remainder. Every block has a change, since
its shifted fractional argument is a nonzero multiple of \(1/m\)
modulo one and \(2^{-l}<1/m\) by oddness. This proves the first
bound in (10), since \(L\ge2l\).

For the sharper count, use the mean cost
\[
         a=L^{-1}\sum_{r<L}(1-\Re z_r),\qquad
         b=L^{-1}\sum_{r<L}\Im z_r .
\]
The preceding calculation gives \(a\le4w_j+2/L\).
The double angle identity gives
\[
  |b|\le 2a+2/L,
\]
by summing \(2\Im z_r-\Im z_{r+1}=2\Im z_r(1-\Re z_r)\).
When \(w_j\) is small we have \(1-a\ge1/2\) and
\(\phi_j^2=(1-a)^2+b^2\), so
\[
         a\le w_j+O(w_j^2+L^{-2}).
\]
In view of the lower bound for \(w_j\) and \(L\gg D_j\), for
any fixed small \(\xi>0\) this is at most \((1+\xi)w_j\) for
all sufficiently small \(w_j\) and sufficiently large n.
We need only consider \(w\) in this small range. Otherwise
the second bound of (10) follows from the trivial count m for
large \(D_j\), with bounded \(D_j\) absorbed by the constant.

Take C large enough so \(\lfloor L/l\rfloor l\ge(1-\xi)L\).
A fraction \(\gg_\xi1\) of the complete length-l blocks then
have total cost at most
\[
                        U=(1+4\xi) l w
\]
whenever \(w_j\le w\), by averaging. Here the cost per digit
is \(1-\Re z_r\), with the digit indexed by the leading
binary digit of the argument of \(z_r\) modulo one.

**Counting these blocks.** Fix an integer \(R\ge2\). In a
length-l binary word there are at most U changes, each costing
at least one. Number the digits from 1 to l. Mark a change
after position i if \(R\le i\le l-R\) and the following R
digits are all the same. Such changes are separated by at least
R positions. At a marked position the binary fraction starting
there is within \(2^{-R-1}\) of \(1/2\). Moving back \(j-1\)
places, its distance from an integer is at least
\((1-2^{-R})2^{-j}\). Thus the R positions ending at each mark
have total cost at least
\[
               E_R=\sum_{j=1}^R
                  \big(1-\cos(2\pi(1-2^{-R})2^{-j})\big).
\]
These contributions are disjoint. Hence there are at most
\(U/E_R\) marks, and \(E_R\to E\).

Record the initial digit and the changes in decreasing order
of position. At marks, record the position with at most l
possibilities. Any unmarked change is within R places of
one of the two ends or within R places of the already recorded
next change. The type, choice of endpoint where relevant, and
distance in the unmarked case cost \(O_R(1)\) choices per change.
Summing over the number of changes, the number of possible words
is therefore at most
\[
                  O_R(1)\exp\big((U/E_R)\log l+O_R(U)\big).
\]
For a specified block position each word identifies at most
one prefix h, by the mesh inequality and invertibility of two.
Double count the prefixes and their qualifying blocks. This
bounds the number of prefixes by the displayed count times
\(O_\xi(1)\). First take R large and then \(\xi\) small, using
\(l\le\gamma D_j+1\) and \(c=\gamma/E\).
For large \(D_j\) this gives (10), again allowing a fixed
constant for bounded \(D_j\).

## 4. Summing over all frequencies

First take frequencies with nonzero prefix modulo \(3d\).
All their prefixes are nonzero. By (10),
\[
         W(h)\ge\tfrac1{16}\sum_{j=1}^n\frac1{D_j}
                     \gg_\theta\log n.                          \tag{11}
\]
Use
\[
         a_j=1/(D_j\log D_j),\qquad J=\sum_{j=1}^n a_j .
\]
Since \(k\le n^\theta\),
\[
 J\ge\log\log(k+n+1)-\log\log(k+1)
                       \ge \log(1/\theta)-o(1) > c.
\]
Choose fixed small \(\epsilon,\delta>0\) and then C in (10)
so that, for some \(\lambda>0\),
\[
          (1+\epsilon)(c+\epsilon)/J<1-\delta-\lambda
\]
for all sufficiently large n.

For each integer \(K\ge0\) consider the frequencies with
\(K\le W(h)<K+1\). For any such h the rows satisfying
\[
                  w_j(h)\le (1+\epsilon)a_j(K+1)/J
\]
have combined \(a_j\)-weight at least \(\epsilon J/(1+\epsilon)\).
Otherwise the other rows alone would cost more than \(K+1\).
For a fixed j, (10) gives at most
\(O_\epsilon(\exp((1+\epsilon)(c+\epsilon)(K+1)/J))\)
prefixes satisfying the bound. Each such prefix contributes
at most \(O_\delta(e^{-(1-\delta)K})\) to the sum of (4)
in the shell, using a fraction \(1-\delta\) of its total loss
to extract that exponential, dropping the prefix factors in
the remaining fraction and applying (5). Average over rows with
weights \((1+\epsilon)a_j/(\epsilon J)\). The shell thus costs
\(O_\theta(\exp(-\lambda K))\). By (11) this gives some
\(\eta>0\) with
\[
                 \sum_{h\not\equiv0\ (3d)}e^{-W(h)}
                               \ll_\theta n^{-\eta}.              \tag{12}
\]

If the prefix modulo \(3d\) is zero and \(h\ne0\), let j be
the first row with nonzero prefix. The character has order
three there, then order nine at the next row if it exists.
That row has zero average by the uniform unit distribution.
Thus only the frequencies \(0,M/3,2M/3\) remain. Their Fourier
coefficients in (4), before absolute values, are \(1,-1/2,-1/2\)
respectively. Fourier inversion yields (3).

## 5. From the congruence to actual odd steps

Write D as \(2^{b'}d_0\), with \(d_0\) odd, and take
\(b=\max(1,b')\). Use (2)–(3) with \(d=3^b d_0\).
Take \(\theta=5/8\) and \(n=\max(n_0,\lceil k^{1/\theta}\rceil)\)
for a sufficiently large absolute constant \(n_0\), and set
\[
                   q=n+b,\qquad H_0=2b+nL .
\]
These fit the asserted polynomial bounds. For \(H\ge H_0\)
we seek exponents
\[
       H=s_0>s_1>\cdots>s_q=0,\qquad
       C=\sum_{i=1}^q3^{i-1}2^{s_i}
             \equiv 2^H y-3^q u\pmod{2^b3^q d_0}.             \tag{13}
\]
Use the last b positions for the binary condition only. From
the lowest exponent upward, include 0 and then at each exponent
\(1,\dots,b-1\) include it if needed to match the next binary
bit. The next coefficient \(3^{i-1}\) in this increasing order
of exponents is odd and fixed by the number already included.
Supply any unused positions with distinct exponents from
\([b,2b)\). Their total contribution together with the chosen
low powers is denoted \(C_0'\).

The first n positions, in reverse order, use the exponents
\(s_{n-j+1}=2b+(j-1)L+r_j\) from (2). These do not change the
binary condition. They must give
\[
             A\equiv 2^H y-3^q u-C_0'\pmod{3^q d_0}.
\]
This is a unit target modulo \(M=3^q d_0\) in the sense that
it is prime to three. Thus (3) gives
\[
                \frac{3L^n}{2\cdot3^q d_0}
                     (1+O_\theta(n^{-\eta}))                          \tag{14}
\]
choices, in particular a positive number.

Set \(a_i=s_{i-1}-s_i\), and start at y with successive inverse
operations \(v\mapsto(2^{a_i}v-1)/3\). After i steps the putative
value \(v_i\) satisfies
\[
        3^i2^{s_i}v_i=2^H y-\sum_{j\le i}3^{j-1}2^{s_j}.
\]
Modulo \(3^i\) the right side is zero by (13), and it is divisible
by \(2^{s_i}\). All these values are therefore integral. Starting
from a positive odd integer, each is positive and odd because
each numerator is positive and odd. All but the last are prime to
three, as each has a further integral inverse. The divisions
encode the exact forward odd exponents since the preceding
values were odd. Thus \(x=v_q\) gives (1), and distinct choices
in (14) give distinct x by deterministic forward iteration.

## 6. Bounded checks

Run `python -B check_routing.py` here. The checker uses integer
arithmetic for the congruences, the table of exponent choices,
the inverse words and their forward replay. It also checks the
numerical inequalities in §1 by rational bounds. In ten small
cases with n = 4 and L = 54 every target prime to three was
represented. For example, for D = 120 the test used \(q=7\)
and \(H_0=222\). Among the 21,870 unit addresses modulo
\(3^7\cdot15\), each had between 307 and 468 choices in the
box. Across the ten cases, 2,844 forward replays used three
clocks and four arrival targets. The script also checks 83,756
dyadic-order pairs and 67,311 window encodings used in Fixed.
These finite cases do not check the large-parameter thresholds.
