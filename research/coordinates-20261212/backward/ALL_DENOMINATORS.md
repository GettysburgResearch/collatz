# A cubic logarithm from the two denominator factors

**PROPOSED written theorem, conditional only on the strict
estimate (S) in [DENOMINATORS §1](DENOMINATORS.md).** The
denominator in this test is any positive integer. No arithmetic
orbit on a rational with even denominator is presumed. Allowing
all terminal numerators in the test makes the inverse dyadic
steps unrestricted. This supplies an additional independent
factor in the sum from [THREE_FACTORS](THREE_FACTORS.md).

For every word of N positive gaps in physical order put
\[
 \begin{split}
  t&=g_1+\cdots+g_N,\qquad D=2^t,\qquad L=3^N,\\
  I&=\sum_{i=1}^N 3^{N-i}2^{g_1+\cdots+g_{i-1}},\qquad V=I/L,\\
  1\le a_w&\le D,\qquad L a_w+I\equiv0\pmod D.
 \end{split}
\]
In particular \(a_w\) is odd. Write \([b]_D^+\) for the
representative in \(\{1,\ldots,D\}\). The finite sum is
\[
 R_N(q)=\sum_{w:\ t\le6N}
           \frac{1}{[q a_w]_D^+ + q V} .                         \tag{1}
\]
Thus q only multiplies a fixed argument inside the residue
and rescales the same word's positive real offset.

If **any** positive rational of odd denominator escapes under
the usual odd map, then for a constant \(c>0\) and all
sufficiently large N,
\[
     \boxed{\displaystyle
                \sum_{q=1}^{N} R_N(q)
                      \ \ge\ N^2\log3+cN(\log N)^3 .}            \tag{2}
\]
A zero lower limit of the centered sum at this scale would exclude
all such escapes. We leave the upper estimate open. Cycles, even
if there are additional positive integer cycles, are not tested
by this implication.

## 1. A full terminal period

The variable D in (1) is half the period from BINARY_GRID.
Here put \(A=L/D,\ \beta=I/D\), so that the affine map of
the word is \(v\mapsto\beta+Av\). In this section we also
allow words of length \(t>6N\). For the least positive input
numerator \(b=[q a_w]_D^+\), the terminal numerator
\[
                            m=(L b+q I)/D
\]
is integral. Conversely, every positive integral pair
\((b,m)\) with this relation is obtained from the least b and
its m by adding \(D n,L n\), respectively, for a nonnegative
integer n. In particular when \(m\le L\) the positive input
has to be the least. Its contribution to (1) is \(A/m\).

The sum over all words with \(t>6N\) costs at most
\[
      \sum_{w:\ t>6N} A
        =3^N\Pr\{\operatorname{Bin}(6N,1/2)<N\}
        \le \big(15(3/5)^6\big)^N .
\]
The inequality is the first-moment bound with
\(5^{-\operatorname{Bin}(6N,1/2)}\). Its base is less than one.
We can therefore lower bound (1), up to an exponentially small
error, by the unrestricted sum of \(A/m\) over words and
positive pairs with \(m\le L\).

## 2. Real inputs after removing two denominator factors

Factor \(q=2^k3^d r\) with \((r,6)=1\), and assume \(q\le N\)
and N sufficiently large. In reverse order first expose k fair
bits e, with maps \(F_0(v)=v/2,\ F_1(v)=(3v+1)/2\)
composed outermost first. Write
\[
                  F_e(v)=\beta_e+A_e v,\quad
        b_e=\#1(e),\qquad h=N-d-b_e .
\]
We always have \(h\ge N/2\). For \(z=m'/r\) positive, allowing
all \(m'\ge1\), set
\[
 K_h^{[d]}(z)
      = \sum_{\substack{u:\ h\ {\rm ones},\ {\rm legal\ at}\ z\\
                                  \beta_u<z}}
           A_u G_d((z-\beta_u)/A_u),                             \tag{3}
\]
where u is stopped at its h-th one in reverse order. Legality
means \((z-\beta_u)/A_u\) has denominator dividing r. This
is the trit test in DENOMINATORS since r is prime to three.
The function \(G_d(v)=\Pr(B_d<v)\) is the real cumulative of
THREE_FACTORS, with \(G_0(v)=1_{v>0}\).
In particular \(G_d(v)\ge1-C/\sqrt v\) for \(v>0\), uniformly
in d by the bounded square-root moment of the fair series.

We have
\[
 R_N(q)\ \ge\
 \mathbb E_e\left[
  \frac1r\sum_{\substack{z=m'/r>0\\qF_e(z)\le L}}
      \frac{K_h^{[d]}(z)}{z}\,\frac{A_e z}{F_e(z)}
            \right]-O(e^{-cN}).                                \tag{4}
\]
To prove this use just the following pairs in §1. After e take
one of the words u in (3), then an inner word v of d ones,
stopped at its d-th one or empty if d is zero. Keep
\(\beta_v<(z-\beta_u)/A_u=x\). Since \(rx\) is integral,
the real preimage \((x-\beta_v)/A_v\) multiplied by
\(3^d r\) is a positive integer. Multiplying it by \(2^k\)
gives the input numerator b. The corresponding terminal
numerator is
\[
                    m=q F_e(z)
                      =q\beta_e+3^{d+b_e}m',
\]
also integral since \(2^k\beta_e\) is integral. Hence this
is an eligible pair. Splitting a word after k bits and then
at the h-th additional one is unambiguous. Given e and m,
\(m'\) is unique, so no pair is used twice. The inner v weights
sum to \(3^d G_d(x)\), and
\[
          \frac{A_e A_u 3^d}{q F_e(z)}
                =2^{-k}\frac{A_u}{r z}\frac{A_e z}{F_e(z)} .
\]
This proves (4).

## 3. Uniform background

First take \(N^4\le z\le3^N/N^4\). For all words e,
\(A_e\ge N^{-1},\ A_e,\beta_e\le N\). Hence
\(qF_e(z)\le L\) and \(A_e z/F_e(z)\ge1-N^{-2}\) there.
On each complete octave \(2^l\le z<2^{l+1}\) in this interval
put \(n=\min(\lfloor h/2\rfloor,\lfloor l/8\rfloor)\).
The lower estimate (10) of THREE_FACTORS gives a profile g
depending on n trits of mean at least \(1-O((1+n)^{-3})\)
and at most one, bounded above by \(3^n\). In (3) it gives
\[
                       K_h^{[d]}(z)\ge (1-O(2^{-\eta l}))g(z)     \tag{5}
\]
for some absolute \(\eta>0\).
Indeed the retained terms in that lower estimate have an outer
piece of grade at most \(n/2\), followed by a strict suffix.
Their total slopes are at most \((3/2)^{n/2}\) and their
marks at most \(C(3/2)^{n/2}\). Thus each x in the preceding
paragraph on those terms is at least
\(c\,2^l(3/2)^{-n/2}\). The bound for \(G_d\) gives (5)
before making the short-column comparison of THREE_FACTORS.
That comparison only uses trit legality and is valid on all
numerators here.

Since the m' range uses every numerator, with trit periods
\(3^n\), summing \(g(z)/(r z)\) over a complete octave gives
at least
\[
            \log2-O((1+n)^{-3}+3^n/(r2^l)).
\]
Sum over the complete octaves. The errors in (5) and the
last display are summable uniformly in N, since \(h\ge N/2\).
The factor \(1-N^{-2}\) costs \(O(1/N)\) in this lower bound.
Allowing for the ends of the interval proves
\[
                        R_N(q)\ge N\log3-O(\log N)               \tag{6}
\]
uniformly through \(q=N\).

## 4. Adding a rational escape

As in THREE_FACTORS, an escape supplies a fixed odd
denominator \(r_0\) prime to six, and a positive odd unit
\(x_0\in X_{r_0}\) on the escape above any prescribed
constant. Write \(y_i=S^i x_0\). For every r divisible by
\(r_0\) in (4), these are also odd targets on \(X_r\),
with the same physical paths. For every \(d\ge0\) and all
\(0\le i\le h-C_0\) we have
\[
                     K_h^{[d]}(y_i)/y_i\ge c_0'>0 .              \tag{7}
\]
Indeed at \(x_0\) use strict columns of grade \(h-i\) with
their uniformly bounded marks and slopes at most one.
Choosing \(x_0\) large enough gives \(G_d\ge1/2\) at every
one of their real preimages, and the strict mass is bounded
below for \(h-i\ge C_0\) by (S). Prepend the reverse of the i
actual odd transitions. The slope divided by \(y_i\) is
\(c_i(x_0)/x_0\), bounded below by the rational simple-path
estimate in RATIONAL_FLUX §2. This proves (7).

Now use the subrange
\[
                  k\le(\log_2 N)/5,\qquad r_0\mid r .
\]
Every e still has \(h\ge N/2\). Among \(0\le i<N/3\), at most
\(O_{r_0}(\sqrt N)\) states lie below \(\sqrt N\), by
distinctness on the fixed grid. All states in this range of i
are below \(3^N/N^4\) for large N by
\(y_i+1\le(3/2)^i(x_0+1)\). On those with \(y_i\ge\sqrt N\),
the factor \(A_e y_i/F_e(y_i)\) is at least
\(1/(1+N^{2/5}/\sqrt N)\ge1/2\). The terms counted in (5)
as background at these states cost \(o(1)\) per state before
division by r, by \(3^n/2^l\to0\). Outside the background
octaves that assigned cost is zero. Thus (7) adds at least
\(c_1 N/r\) to the lower estimate (6) throughout this subrange.

Sum over all \(q\le N\), retaining this extra term when
\[
     0\le k\le(\log_2 N)/5,\qquad
     0\le d\le(\log_3 N)/5,\quad
     r\le N^{1/2},\quad (r,6)=1,\quad r_0\mid r.
\]
All these distinct q satisfy the cutoff. There are order
\((\log N)^2\) pairs \((k,d)\) and the harmonic sum over r is
\(\gg_{r_0}\log N\). The error in the background (6) summed
over all q is \(O(N\log N)\). This proves (2).

The proof uses the two powers for different reasons. The trit
factor allows all innermost positive inverses, while the dyadic
factor permits arbitrary outer bits. The numeral
\([q a_w]_D^+\) in (1) is the only remaining arithmetic
sampling instruction. Controlling its small values in this
weighted mean is the outstanding problem.
