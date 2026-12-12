# A complete denominator obstruction for the sharp templates

**PROPOSED written theorem.** Take any of the at least
\(3^{(P-24)/5}\) primitive rational cycles of [SHARP §2](SHARP.md#2-templates-with-independent-choices),
with the full range of slopes and all choices in that table. Put
\(X=\max_i x_i\), and let \(q\) be the complete reduced denominator.
Then for all sufficiently large \(P\), uniformly over these choices,
\[
                             \boxed{qX>P^{7.5}} .                    \tag{1}
\]
With the irrationality exponent bound \(\mu(\log_2 3)\le3\) as
stated in [Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11),
one further has
\[
                              \boxed{q>P^{4.5}} .                     \tag{2}
\]
Thus the divisibility at the end of SHARP fails eventually on this
whole family, even though the family attains the exact threshold of
[SPAN](SPAN.md) with loss of denominator order. Along upper convergents
its physical ratio tends to nine. This excludes neither other words
at that threshold nor arbitrary integer cycles.

The key is to add small integers at selected dates to the lifted
states. This restores backward propagation of comparisons of two
pair sums, across a range where the original powers of two permit
failures of propagation.

## 1. Correcting a half-lap

Keep all notation from SHARP. In particular
\[
 \gamma=\log_2 3<\rho=B/P<27/17,\quad (B,P)=1,\quad
 \theta_i=\{(2-i)\rho\},\quad b_i=\rho+\theta_{i+1}-\theta_i .
\]
The first column \(U_i=2^{e_i}x_i\) satisfies
\(2^{b_i}U_{i+1}=3U_i+2^{e_i}\), with \(U_P=U_0+1\).
Use the following integers \(t_i\) for \(0\le i\le P\).

* Take \(t_0=2,\ t_P=1,\ t_{P-5}=-2,\ t_{P-4}=-1\).
* In any middle block with destination string `DEMNOGF`, starting at
  date \(i\) in state F, take
  \((t_{i+3},t_{i+4},t_{i+5})=(-2,-1,-1)\).
* Use zero everywhere else.

The labels \(W_i=U_i+t_i\) now extend periodically with period \(P\),
and so do the corrected tags \(c_i\) in
\[
          2^{b_i}W_{i+1}=3W_i+c_i,\qquad
          c_i=2^{e_i}+2^{b_i}t_{i+1}-3t_i.                           \tag{3}
\]
For clarity the corrected tags are listed below in order of departure.
Each middle list follows the choice order in SHARP.

| Part | Corrected tags |
|---|---|
| First 7 | \(2,4,4,4,4,4,2\) |
| Middle short | \(4,2,2,4,2\) or \(4,4,2,2,2\) or \(4,4,2,4,2\) |
| Middle long | \(4,2,2,2,2,4,2\) or \(4,2,2,4,2,2,2\) or \(4,2,2,4,2,4,2\) |
| Same long, continued | \(4,4,-2,4,2,4,2\) or \(4,4,2,2,2,4,2\) or \(4,4,2,4,2,4,2\) |
| Last 17 | \(4,2,2,2,2,2,2,2,2,1,2,-3,4,4,2,2,3\) |

Here are convenient bounds on the phases of the tags.
\[
 \begin{array}{c|l}
   c_i&\theta_i\\ \hline
    2&[.010,1)\\
    4&[0,.590]\ \cup\ [.823,.831]\\
   -2&[.924,1)\\
    1&[.849,.883]\\
   -3&[.679,.707]\\
    3&[.754,.765]
 \end{array}                                                        \tag{4}
\]
To check the middle, a `22` begins exactly at phases \(<2\rho-3\)
and always has tag 4. A departure of winding two has phase
\(<\rho-1\), accounting for every 4 here. The \(-2\) is two
steps after the start of a long block. The start has phase at least
\(7\rho-11\) since the seven windings sum to 11. Thus the \(-2\)
has phase at least \(5\rho-7\).
For the first and last runs substitute \(i=-17,\ldots,6\) using
periodicity. In particular the exceptional 4, and the \(1,-3,3\),
occur at phases \(4-2\rho,10\rho-15,8\rho-12,3\rho-4\)
respectively. The closest 2 to phase zero from above is at
\(12\rho-19\). These checks use \(1.58496<\gamma\).

We will use that \(W_i>0\) and \(W_i\le 9X\).
For the original \(2P\)-cycle, set \(Y_i=2^{H_i+2\rho}x_i\).
Then \(1\le2^{H_i+2\rho}\le2^{2\rho}<10\) and
\(2^\rho Y_{i+1}=3Y_i+2^{H_i+2\rho}\).
Applying this at dates immediately preceding a minimum and a maximum,
\[
       \frac{1}{10(2^\rho-3)}\le\min x_i\le X\le
                              \frac{10}{2^\rho-3}.                    \tag{5}
\]
Since \(2^\rho<2^{8/5}<3.04\), all original states exceed 2.
The claimed bounds follow from \(0\le e_i\le3,\ |t_i|\le2\).

## 2. An exact pair-sum argument

Let \(I\) consist of \(0\le i<P\) with
\(\alpha_i=\{i\rho\}\le.005\). This gives \(|I|\gg P\)
since the ranks are distinct. For any date \(j\), set
\[
 \begin{split}
   m_{j,i}&=\theta_{j+i}-\theta_j+\alpha_i\in\{0,1\},\\
   Z_{j,i}&=2^{m_{j,i}}W_{j+i},\qquad d_{j,i}=2^{m_{j,i}}c_{j+i}.
 \end{split}
\]
Since \(m_{j+1,i}-m_{j,i}=b_{j+i}-b_j\), we have
\[
                         2^{b_j}Z_{j+1,i}=3Z_{j,i}+d_{j,i}.          \tag{6}
\]
The phases \(\theta_{j+i}\) lie in the interval of length .005
ending at \(\theta_j\), read modulo one. If it wraps, the tags
on the upper side near 1 are doubled, giving \(\pm4\),
and only 4 occurs near zero. Otherwise (4) gives the two usual
values \(2,4\), or \(2\) with one of \(-2,1,-3,3\).
Thus on **every** row the \(d_{j,i}\) have at most two values
distinct modulo three.

Suppose there is an equality of two unordered pair sums of \(Z\)
on one row, with repeated indices allowed. Take the signed sum of
(6) on the preceding row with signs \(+,+,-,-\). The signed tag
sum is divisible by three since the labels have denominator
dividing \(q\) and \(3\nmid q\). Thus the two tag multisets agree,
by the two values property. The label comparison propagates
backwards and by periodicity holds everywhere.

Now multiply the comparison at each \(j\) by \(2^{\theta_j}\)
and sum over \(0\le j<P\). A column \(i\) contributes
\[
                         2^{\alpha_i}\sum_j 2^{\theta_j}W_j .
\]
Cancel the positive common factor. The \(2^{\alpha_i}\) are distinct
members of a rational basis since \(T^P-2\) is Eisenstein at two.
Hence only identical unordered pairs can have equal sums.

Finally let
\[
                          N=\lceil\log_3(200qX)\rceil .
\]
The same uniqueness holds for the length \(N\) words of \(d\)
starting at date zero, taking pair sums coordinatewise. Indeed a tie
implies divisibility of the signed initial label sum multiplied
by \(q\) by \(2^{\sum_{j<N}b_j}>3^N/2\), by iteration of (6).
Its magnitude is at most \(72qX\), forcing it to vanish.
In particular these words are distinct.

## 3. Compressing the corrected words

It suffices to work along any sequence with \(P\to\infty\)
and \(qX\le P^{7.5}\), so \(N=O(\log P)\).
Also \(N\to\infty\) by the word distinctness. Discard the \(O(N)\)
offsets whose windows touch either fixed end run of the template.
There are only \(O(N)\) possible patterns of \(m_{j,i}\)
over the retained windows, by cutting the \(\alpha_i\) interval
at the \(\theta_j\) for \(0\le j\le N+7\).
Fix one pattern, losing at most this factor in the number of words.
Then the \(b_{j+i}\) are common too, and the \(m_{j,i}\) may
be removed by row scaling. Starts of middle blocks are given by
`22`. Fix the tags on the incomplete boundary pieces at bounded
cost. The remaining \(M=P^{1-o(1)}\) distinct words on complete
blocks retain pair-sum uniqueness. Write \(n_3,n_6\) for the
numbers of short and long blocks. Counting lengths and windings,
\[
   5n_3+7n_6=N+O(1),\qquad 8n_3+11n_6=\rho N+O(1),
\]
whence \(n_3/N=7\rho-11+o(1)\), \(n_6/N=8-5\rho+o(1)\).

Use the [cyclic alphabet bound of ALIGN §2](ALIGN.md#2-cyclic-labels-for-the-eight-letter-block),
which follows from [SPECTRAL §§1–2](SPECTRAL.md#1-the-finite-inequality).
Here are the verification and the parameters. Use the three short
choices as \(\mathbb Z/3\), and the six long choices in zero-based
order \((0,5,3,4,2,1)\) as \(\mathbb Z/6\).
The numbers of distinct vectors of actual tag differences at each
group difference are bounded by
\[
                   m_3=(1,3,3),\qquad m_6=(1,6,5,4,5,6).
\]
The second list follows by direct subtraction. Any nonzero actual
word difference has at most one ordered representation by the
pair-sum property. Thus nonzero group differences have multiplicity
bounded by the product of the corresponding \(m\)'s.
The nonconstant Fourier coefficients of \(\log_2 m_6\) are negative.
At frequencies 1, 2 and 3 they are respectively
\(\log_2(6/5)-2,\ 2-\log_2(6\cdot5),\
2\log_2(5/6)-2\), with the others obtained by symmetry.
This verifies the operator sign condition for the shell bound.

For each class of positions of size \(a\), use the two costs
\[
 \begin{split}
   H_a(r)&=-r\log_2(r/(a-1))-(1-r)\log_2(1-r),\\
   J_a(r)&=\tfrac12\left(\log_2 a+\bar d_a
       \frac{a-1-(a-2)r-2\sqrt{(a-1)r(1-r)}}{a}\right),
 \end{split}
\]
where \(\bar d_3=\gamma,\ \bar d_6=\log_2(6^2 5^2 4)/5<2.3628\).
The bound on \(\log_2 M\) is the larger of the two total costs
up to \(o(N)\). We may split an alphabet into two classes of
positions with distinct radii, since the product shell calculation
uses one independent shell test per class. Classes with \(o(N)\)
positions can be fixed at cost \(o(N)\) bits, taking subsequences
for the limiting frequencies.

| \(a\) | \(r\) | \(H\) upper | \(J\) upper |
|---|---|---|---|
| 3 | .038 | .2711 | 1.1680 |
| 3 | \(1/12\) | .5000 | 1.1000 |
| 6 | .667 | 2.4668 | 1.3367 |

At the limiting slope \(\gamma\) take the first and third rows.
Both totals divided by \(N\) are \(<.2112\), using
\(1.58496<\gamma<1.58497\). At \(27/17\) the frequencies are
\(2/17,1/17\). Take the second and third rows, again giving
both totals \(<.2112\). At every intermediate slope use the
convex combination of the two allocations of positions, rounding
to integers. Indeed the frequencies are affine in \(\rho\).
We conclude
\[
 \log_2 P\le(.2112+o(1))N
      \le \left(\frac{.2112\cdot7.5}{\gamma}+o(1)\right)\log_2 P ,
\]
which is impossible. This proves (1). By (5) and the stated
irrationality exponent, \(X\le P^{3+o(1)}\).
To obtain (2), note the strict numerical margin in the last
display. The proof of (1) also works with any fixed exponent
between \(7.5\) and \(\gamma/.2112\).

## 4. Checks

Run `lean -DwarningAsError=true Translate.lean` with Lean 4.36.0
and Std. [Translate.lean](Translate.lean) verifies the nontrivial
tag corrections, the six-letter difference list, the packet
alphabet and divisibility implication from (4), and the numerical
cost comparisons after clearing denominators and powers.
The first three printed theorems use `propext`, `Classical.choice`
and `Quot.sound`. The numerical comparisons use no axioms.
The band derivation, global propagation, spectral application
and asymptotic argument are written proofs.

Run `python -B test_translate.py`. Starting from the uncorrected
paths, the script checks 1,044 constructed cycles at reduced
slopes through \(P=400\) and four larger denominators through
2,027. It compares the periodic solution of (3) to the original
cycle, checks the bands and verifies every packet's tag residues
and exact pair-sum uniqueness, with packet sizes up to 11.
The asymptotic denominator bound is not assumed in the tests.
