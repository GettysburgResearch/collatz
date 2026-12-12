# When the late-arrival upper bound has exponent one

**Proposed written results.** We use the maps, clocks and
notation of [EXCURSIONS](EXCURSIONS.md). Thus
\(\lambda=\log_2 3\), \(D(a)=(a-\lambda)\log2\),
\(B(a)=a\log a-(a-1)\log(a-1)\), \(f(a)=B(a)-\log3\).
Write
\[
                 J(a)=D(a)-f(a)=a\log2-B(a).
\]
Take a fixed ordinary positive root y prime to three. Let
\(m_n(y)\) be the least total clock of a legal n-gap inverse
path with final arrival a unit. Put
\[
     b_y=\liminf_{n\to\infty} m_n(y)/n,\qquad
              \lambda\le b_y\le a_* =1/\theta_*<2.
\]
The bounds follow from positivity and
[UNIVERSAL](UNIVERSAL.md). Omitting the terminal unit
requirement gives the same liminf by truncating one gap.
Let \(N_n(y,a)\) count legal n-gap words of clock at most
\(an+o(n)\), with any given sequence of integer budgets.
The final unit requirement is optional and one can also
use the exact budgets in place of the upper budgets.
Define
\[
           s_y(a)=\limsup_n n^{-1}\log(1+N_n(y,a)).
\]

**Theorem.** At every \(\lambda<a<2\),
\[
                 s_y(a)=D(a)\quad\Longleftrightarrow\quad
                              b_y=\lambda.                    \tag{1}
\]
In particular the equality is independent of which a
in the interval one uses. For \(b_y\le a< h<2\),
\[
 \boxed{\displaystyle
      s_y(a)\le D(a)-
      \frac{(h-a)(b_y-\lambda)}{h(h-b_y)}J(h).}                 \tag{2}
\]
For \(a<b_y\) there are eventually no words. At root one,
the condition on the right of (1) is equivalent to the
existence of terminating integers x with arbitrarily large
ratio \(\tau(x)/\log x\), where \(x>1\) and \(\tau\)
is the first shortcut arrival at one.

This identifies the obstruction to any strict upper power
saving on the late side of [RATES](../trit/RATES.md).
It leaves open which alternative holds. The proof uses
a supporting line of a finite path to select a point
admitting both a polynomial control of multiplicity on
one side and a large-deviation test on the other.

## 1. The two bounds at a single selected date

Write \(x_0=y,x_1,\ldots,x_n\) for the inverse odd arrivals,
\(L_i\) for their accumulated clocks, and
\(S_i=L_i\log2-i\log3\). We may even take \(y=y_n\)
with \(\log y_n=o(n)\) in this section. Positivity gives
\[
       1\le x_i\le y e^{S_i},\qquad
                    L_i\ge\lambda i-\log_2 y.
\]
Fix \(a<h<2\), \(a>\lambda\). On a word under the given
budget choose the first index j maximizing \(hi-L_i\)
over \(0\le i\le n\). Then
\[
 \begin{split}
   hj-L_j&\ge (h-a)n-o(n),\\
   L_k-L_j&\ge h(k-j)\quad (k\ge j),\\
   L_j-L_{j-q}&\le h q\quad (0\le q\le j).
 \end{split}                                                    \tag{3}
\]

Fix j, \(L_j\) and \(L_n\). Given \(x_j\), at most
\[
                 (n-j+1)e^{S_n-S_j}                            \tag{4}
\]
words on the suffix \([j,n)\) are possible. Indeed
\[
         x_n=e^{S_n-S_j}x_j-
                  \tfrac13\sum_{t=j+1}^n e^{S_n-S_t}.
\]
By (3) all \(S_t\ge S_j\) in the sum, so the real interval
has length at most \((n-j)e^{S_n-S_j}/3\).
Use integer spacing, \(e^{S_n-S_j}\ge1\), and the fact
that at fixed clock each \(x_n\) determines the word.
This is also the estimate in [Killed.lean](Killed.lean),
`Fiber.bound`, since the suffix gain tests are needed
only at odd departures.

Now set \(M=y e^{S_j}\) and
\[
         q=\left\lfloor\frac{\log M}{h\log2}\right\rfloor,
         \qquad t=\lfloor h q\rfloor .
\]
By (3), \(0\le q\le j\) for large n. In the first t
forward shortcut steps from \(x_j\) there are at least q
odd departures, by the last line of (3). This remains true
if t extends beyond the recorded end. A full binary period
of length \(2^t\) gives each parity string once. One proof
is induction, since adding \(2^s\) preserves the first s
parities and changes the next one by an odd multiple of one.
By the exponential moment test with
\(z=1/(h-1)>1\), the fraction passing the test is at most
\[
    z^{-q}((1+z)/2)^t\le z^{-q}((1+z)/2)^{h q}
                              =e^{-qJ(h)} .
\]
Since \(M\ge2^t\) and \(x_j\le M\), at most
\(2M e^{-qJ(h)}\) different \(x_j\) can occur. Each
determines the prefix at fixed clock. With (4), the size
of this whole class of words is bounded by
\[
            2(n-j+1)y\, e^{S_n}\exp(-qJ(h)).                    \tag{5}
\]
There are only polynomially many triples used to form classes.

## 2. Strict saving and sharp equality criterion

At \(a=b_y=\lambda\), (2) is just (1) of EXCURSIONS.
For a fixed root and \(a>\lambda\), (3) implies \(j\gg n\) and thus
\(L_j\ge b_y j-o(n)\). When \(j=n\) and the terminal unit
was optional, this uses the truncated definition with the
same liminf. Substitution in (3) gives
\[
     j\ge \frac{h-a}{h-b_y}n-o(n),\qquad
     q\ge \frac{(b_y-\lambda)j}{h}-o(n).
\]
This proves (2) using \(S_n\le n D(a)+o(n)\) in (5).
The subtracted term in (2) is at most D(a), since
\(J(h)\le h\log2\) and \(b_y\le a\). This handles
the \(1+N_n\) convention as well.

For the converse there is a general concatenation bound.
If \(b_y<a<c\) and \(c>a_*\), then
\[
            s_y(a)\ge \frac{a-b_y}{c-b_y} f(c).                 \tag{6}
\]
Take minimizers of length m with \(m\to\infty\) on a
subsequence approaching the liminf. Choose n nearest to
\(m(c-b_y)/(c-a)\), so the leftover clock after m gaps
divided by \(n-m\) tends to c. Apply
[MULTIPLICITY](../trit/MULTIPLICITY.md) at the arriving
unit with this exact leftover clock. This gives (6) under
all the stated conventions. With \(b_y=\lambda,c=2\) it
matches \(D(a)\), proving (1).

## 3. Ordinary stopping times

From \(b_1=\lambda\) choose minimizers as in §2. Their
endpoints satisfy \(\log x_m=o(m)\). At root 1, each initial
inverse lap on the standard cycle is one gap of clock two.
If there are r such laps, the remaining cost is at least
\(\lambda(m-r)\) by positivity. Thus
\((2-\lambda)r=o(m)\). The forward arrival of \(x_m\)
at 1 after the remaining \(m-r\) gaps is its first, since
after any earlier one all subsequent odd states would
equal 1. Therefore \(\tau(x_m)\ge m-r\), as required.

Conversely suppose \(\tau(x)/\log x\to\infty\) on terminating
integers. Remove the initial even steps, at most \(\log_2 x\).
For the resulting forward odd path let L denote the clock
and n the grade. All states up to the first arrival are
distinct, so
\[
    0\le L\log2-n\log3
        \le \log x + O(\log(2+L))=o(L).
\]
Indeed the additive correction is bounded by one third of
the harmonic sum on distinct positive states. Here
\(L\to\infty\) and \(n/L\to1/\lambda\). Reversing these
odd gaps supplies the required words, allowing a nonunit
final arrival.

More explicitly fix \(\lambda<a<2\), \(t=a/D(a)\).
Then \(b_1=\lambda\) is equivalent to the following statement.
For some \(X_j\to\infty\), at a single common date
\(T_j=(t+o(1))\log X_j\), the octave \([X_j,2X_j)\)
contains \(X_j^{1-o(1)}\) first arrivals at 1 on date
\(T_j\). To see sufficiency of \(b_1=\lambda\), use the
concatenated families of (6) with c equal to 2. The removed
initial cycle laps are fixed across each such family and
cost \(o(n)\). Hence the time is common and
\(\log x=nD(a)+o(n)\) uniformly by the distinct-state
correction above. Pigeonhole among the polynomially many
dyadic octaves. In the other direction pigeonhole the
number of initial even steps and grade at date \(T_j\).
The grade is \((1/D(a)+o(1))\log X_j\) by the correction,
and the odd word has clock at most \((a+o(1))n\).
With the initial even count given this word determines x.
Thus (2) excludes \(b_1>\lambda\).

## 4. Where an extremizing family spends its extra time

Fix \(\lambda<a<2\). From any common roots \(y_n\) with
\(\log y_n=o(n)\), let families of legal n-gap words of
clock at most \(an+o(n)\) have sizes
\(\exp(nD(a)-o(n))\). Sample a uniform word. There is
a cut j, selected from the word, with the following limits
in probability:
\[
    \frac jn\to\frac{2-a}{2-\lambda},\qquad
    S_j/n\to0,\qquad
    \max_{0\le k\le n-j}
             |L_{j+k}-L_j-2k|/n\to0.                          \tag{7}
\]
The empirical gap law **after** the cut tends to iid
geometric gaps of mean two, in the sense of every fixed
finite pattern. The initial part has net mean
\(\lambda+o(1)\) and subexponential endpoint, without
any assertion on its internal excursions.

Indeed choose the maximizing j of §1 with \(h=h_n\)
approaching 2 sufficiently slowly. For every fixed
\(a<h<2\), (5) gives \(S_j/n\to0\) in probability
because \(J(h)>0\), and the lower bound follows from
\(S_j\ge-\log y_n\). A diagonal choice preserves this
conclusion. Restrict to \(|S_j|\le\epsilon_n n\) for
some \(\epsilon_n\to0\) at a cost tending to zero in
probability. Equations (3) force
\(j/n\ge r_0-o(1)\) where \(r_0=(2-a)/(2-\lambda)\).

Suppose a positive fixed deviation in any of the asserted
tests persists with probability bounded below on a
subsequence. Fix its sign if necessary and take a largest
class with the same j, \(L_j,x_j\), passing to a further
subsequence where \(j/n\to r\ge r_0\). There are only
subexponentially many such classes and each prefix in a
class is the same. If \(r=1\) the number of suffixes is
subexponential by the composition bound
\(\binom{O(n)}{o(n)}=e^{o(n)}\), impossible. If \(r<1\)
their clock per gap is at most
\[
          c+o(1),\qquad c=(a-\lambda r)/(1-r)\ge2.
\]
By EXCURSIONS at the subexponential root \(x_j\),
\[
            D(a)\le(1-r) f(c)\le(1-r)D(c)=D(a).
\]
This forces \(c=2\), \(r=r_0\), and the suffix rigidity
in EXCURSIONS gives the asserted pattern convergence and
total suffix cost.

For the uniform clock statement in (7), take a further
subclass having the same offending k and sign, with
\(k/(n-j)\) tending to a constant. Its size still attains
the same exponent. The empirical distributions averaged
over each of the two pieces of positive limiting proportion
have stationary subsequential limits by the mean bound
and telescoping at the boundaries. Their mixture is the iid
geometric law of mean two, by the suffix rigidity. Since
this law is ergodic, each limit agrees with it. The limiting
mean on each such piece is at least two by truncation, so
the total suffix mean forces equality on each, with negligible
cost left on any piece of vanishing proportion. This
contradicts either sign of the selected clock deviation and
proves (7).
