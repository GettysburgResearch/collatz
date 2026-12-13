# Eight differences and a finite transfer for the period

**PROPOSED written theorem with an integer certificate.** For distinct
primitive cycles of positive odd integers
$$
             2^{a_i}x_{i+1}=3x_i+1,\qquad a_i\ge1,
$$
let s denote the minimum and p the least odd period. As $s\to\infty$,
$$
 \boxed{\quad
  \#\{i:x_i\ge4s\}=o(p)
      \quad\Longrightarrow\quad
      \limsup\frac{\log p}{\log s}<0.38887 .\quad}                 \tag{1}
$$
The implication concerns a sequence of such cycles. It also applies
with a threshold $(4+o(1))s$ by phase equidistribution in
[FREQUENCIES §4](../cycles/FREQUENCIES.md#4-applying-the-bounds-to-cycles).
We impose no condition on the frequency of divisions by eight.
This improves [GROUPED](../cycles/GROUPED.md) from $0.38997$.
The gap to $1/3$ remains.

The counting framework is [PR 233, AXES](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/returns/AXES.md).
We rely on its written proof, including the classical rational
Subspace Theorem. No numerical irrationality bound enters (1).
The new step controls arbitrarily long groups by a positive transfer
on a **finite** set of carry vectors. This avoids starting from the
worst possible residue at each new group. Eight successive differences
are then affordable. Throughout use binary logs and $\gamma=\log_2 3$.

## 1. The family and the moments

Use the cycle reduction of AXES §4 or the equivalent folding of
FREQUENCIES §4. We recall what the counting argument uses.
For $N=\lfloor\log_3s\rfloor$ and large fixed L we get a family
of $M\ge p\,2^{-o(N)}$ paths on $LN$ departures. Their integer
states X are distinct across paths at each date, bounded by
$8s$ in magnitude. They have binary tags w with
$$
 2^{b_i}(X_{i+1}-Y_{i+1})=3(X_i-Y_i)+w_i(X)-w_i(Y)
$$
for each pair. The shared windings are the increments of
$\lfloor u+i\gamma\rfloor$ on each of boundedly many intervals.
We may take a single such calendar using classical finite type
as in AXES §4. Alternatively the boundedly many pieces suffice
since all the winding sums have uniformly bounded discrepancy.

Apart from $o(N)$ exceptional dates a path uses the following
letters. Pair each winding one with its successor to form
a letter R. Take each remaining winding two alone as a letter T.
A letter touched by a marked date can be treated as exceptional
and frozen in the original family at cost $2^{o(N)}$ by keeping
a largest class. Write $a_c$ for the number of choices, $b_c$
for the power of two accumulated, $m_c$ for the power of three,
and $D_c$ for the nonzero signed carries of a difference.
$$
\begin{array}{c|c|c|c|c|c}
 c&\text{choices}&a_c&b_c&m_c&D_c\\\hline
 R&00,01,11&3&8&9&\{\pm2,\pm3,\pm5\}\\
 T&0,1&2&4&3&\{\pm1\}
\end{array}
$$
At R the carry of a difference is $3d_0+2d_1$, where the d's
are signed bit differences. Nonzero carry specifies **both**
letters, so subsequent differences among the first members of
the same fibre are zero there. The full signed word in the past
of each difference is read backwards by reduction modulo three.

At stage j take the vector letters of AXES §2, now for
$1\le j\le8$. Each is either zero with weight $w_{c,j,0}$ or
$d e_r$ with $d\in D_c$, $1\le r\le j$ and weight $w_{c,j,r}$.
For each word U of letters let $\mathcal M_j(U)$ count four
independent copies of its vector string, with product weights,
whose sum of carries is zero in every coordinate modulo
$m_U=\prod_{c\in U}m_c$. Here a carry for one copy is obtained
by accumulating the digit vector d on each letter,
$$
       C_{\varnothing}=0,\qquad C_{Uc}=m_c C_U+b_U d,\qquad
                    b_U=\prod_{c\in U} b_c .
$$
These are products over occurrences. The grouped substitution
of [GROUPED §1](../cycles/GROUPED.md#1-a-substitution-in-the-joint-estimate)
works even with one group covering the whole unmarked part of
a Fourier segment. For each prescribed sum of four carries,
its residue in a group costs at most $\mathcal M_j(U)$.
This is the maximum because the two-copy histogram is symmetric
and we can apply Cauchy to two translates. Subtract the chosen
carries and divide by the modulus to continue through earlier
groups. Only maximal consecutive regular stretches are needed.
The exceptional positions can always be charged at a bounded
cost per date.

## 2. An upper transfer that retains the incoming carry

For $v\in\mathbb Z^j$ define $F_U(v)$ by the same weighted count
except that the sum of the four carries must equal $-b_Uv$
modulo $m_U$. Then
$$
       F_U(0)=\mathcal M_j(U),\quad F_U(v)\le F_U(0),\quad
       F_U(v)=F_U(|v_1|,\ldots,|v_j|).                              \tag{2}
$$
The last identity uses independent sign symmetry on each axis.
Let $H_c(d)$ be the weighted histogram of **integer** sums d of
four vector letters at c. Appending that letter gives
$$
 F_{Uc}(v)=\sum_{d:\ m_c\mid b_c v+d} H_c(d)
                   F_U\big((b_c v+d)/m_c\big).                    \tag{3}
$$
Indeed the congruence is
$m_c\sum C_U+b_U(d+b_c v)\equiv0\bmod m_U m_c$ and $b_U$ is
a unit. The divisibility test is coordinatewise.

Choose a limit $l_j$ and retain nonnegative vectors with
$\sum v_i\le l_j$. For an upper vector on those states, form
a positive homogeneous map $P_c$ as follows.

1. Use (3) at every retained v. Take absolute values of the new
   coordinates. Replace any untracked argument by zero, meaning
   use the **component at the zero vector**.
2. Replace each output by the smaller of itself and the output
   at the zero vector.

These operations preserve upper bounds by (2). The maps are
monotone in all entries. Negative weights are never used.
The implementation takes limits $10,10,10,7,7,5,5,5$.
Beginning with the all-ones vector, a string of these maps in
chronological order bounds the corresponding counts at all
retained arguments.

## 3. Return words and pressure

Use the return decomposition of
[FREQUENCIES §3](../cycles/FREQUENCIES.md#3-transition-counts-in-the-actual-block-alphabets).
The phases in $[29\gamma-45,20-12\gamma)$ and
$[20-12\gamma,1)$ have returns after 12 and 41 windings,
respectively, to $[29\gamma-45,1)$. Move every endpoint of the
partition one date earlier so that each block starts with a
winding one. Indeed the preceding phase is in
$[29\gamma-45+1-\gamma,2-\gamma)$, within the winding-one
interval. The words in the letter notation above are
$$
     U_{12}=\mathrm{RTRRTRR},\qquad
     U_{41}=\mathrm{RTRRTRRTRRRTRRTRRRTRRTRR}.
$$
The check recomputes them from the floor sums. Each calendar
interval has only bounded initial and final fragments because
the rotation enters the return set in bounded time. Per date the
counts of the two words are $65-41\gamma$ and $12\gamma-19$ up
to bounded total error on any interval, by length and winding
sums. The windings of the two words sum to 19 and 65.

At each dimension j form the vector $V=P_{U_{41}}\mathbf1$.
The certificate checks
$$
                  P_{U_h}V\le 2^{E_{j,h}} V\qquad (h=12,41)        \tag{4}
$$
componentwise for the rational upper logs $E_{j,h}$ computed
there. To start the bound use the **first actual** long
return and apply (4) to subsequent returns. Consecutive short returns increase
phase by $12\gamma-19>0$, so only boundedly many can occur before a
long return. Before that long return, (2) gives a bounded multiple
of $\mathbf1$ as an upper vector. Applying the long return gives
a bounded multiple of V. This also handles zero entries of V
without any division by zero. Words with no long return cost
only a bounded factor. Thus on h consecutive dates,
$$
         \log\mathcal M_j\le h E_j+O(1),\qquad
   E_j=(65-41\gamma)E_{j,12}+(12\gamma-19)E_{j,41}.               \tag{5}
$$
The same estimate over all the regular stretches has error
$o(N)$ since at most $o(N)$ stretches are cut by marks and
a bounded number of additional cuts by a Fourier segment.

## 4. Adjusted parameters in the counting proof

Put $\lambda=63/100$ and $\sigma=4(1-\lambda)/3=37/75$.
At a new anchor use equal prefixes of $\lfloor\lambda N\rfloor$
dates. In the Fourier estimate of AXES §2 the four segments
thus each have $\lfloor(1-\lambda)N/3\rfloor$ dates. The arithmetic
list estimate is unchanged. In its notation the two exponents
$(1-\lambda)N-n$ and $\ell+(1-\lambda)N-n$ are now
$-37N/300+O(1)$ and $O(1)$ respectively. The latter has the
additional negative term $-\epsilon N$ in the spacing proof.
It applies to any fixed number of coordinates by taking the
product of the corresponding lists. The window and geometric
mean argument there gives, with (5),
$$
  \frac1N\log\sum_{\mathbf H}
       2^{N\sigma\overline{\log w_{c,j,r}}}
        \le \frac{\sigma E_j}4+O(1/L)+o(1).                       \tag{6}
$$
Here the bar is the date average on the current common past,
with the letter charge at its first date, $r=0$ when no axis is
active and otherwise r the active axis. Original exceptional
letters have zero charge and weight one. The sum ranges over
distinct j-tuples of anchored differences as in AXES. No
independence of the actual differences is used.

For clarity, the terminal estimate on the paths remaining after
eight differences is still **the original** AXES (3) on arbitrary
masks. Its per-letter cost is
$c_*=(7/15)\log v_c$, with $v_R=5746/1000$ and $v_T=3215/1000$.
Only letters unused by any of the eight axes need this charge.
The new induction has finite depth and does not use (1) itself.

Here are all the weight rules. At either letter type let the
row $y_j$ of length j be row j of the table AUX in
[check_period.py](check_period.py) divided by 10000, with row
zero empty. For $1\le j\le8$ put $x_j=(y_{j-1},1)$ and set
$\psi_j(0)=0,\ \psi_j(r)=\sigma\log x_{j,r}$ for positive r.
The zero weights are the two entries in ZERO divided by 100000,
the first used at stages below eight and the second at stage
eight. Nonzero weights are
$$
    w_{c,j,r}=
       \begin{cases}
       x_{j,r}^2/y_{j,r}&j<8,\\
       x_{j,r}&j=8
       \end{cases}
$$
rounded **up** to a multiple of $1/100000$. For either letter,
$u_c=\log a_c$, the tests ensure
$$
\begin{split}
 2\psi_j(r)+\lambda u_c\,1_{r=0}-\psi_{j+1}(r)
       &\le\sigma\log w_{c,j,r}\qquad(j<8),\\
 \psi_8(r)+c_*1_{r=0}&\le\sigma\log w_{c,8,r}.
\end{split}
$$

In particular the Cauchy step of AXES (11) gives the normalized
log costs
$$
 d_8=\sigma E_8/4,\qquad d_j=\sigma E_j/8+d_{j+1}/2\quad(j<8).
$$
To recall why, at stage j count the paths remaining at each tuple
with weight $2^{N\bar\psi_j}$. Cauchy on the equal-prefix pairs
costs at most the product of alphabet sizes at unused letters of
the prefix. Each extension to a new active axis uses weight one
there because $x_{j+1,j+1}=1$. Thus when averaging in the anchor
we can insert the next weight and its reciprocal, independently
of which new difference is taken. After Cauchy on tuples one
factor is bounded by (6) via the first pointwise inequality.
The other factor is bounded by the next stage. The terminal
stage uses (6) and the second inequality. Choose nested past
lengths as in AXES §3, from the terminal length outward, so that
all the errors from the end margins and the terminal bound are
arbitrarily small. All exceptional positions and cut letters
cost $o(N)$ in log counts for fixed lengths.

The initial Cauchy step uses the unrestricted prefix and gives,
up to arbitrarily small error,
$$
 \frac{\log M}{N}\le
 \frac{\lambda}{2}\big((2-\gamma)\gamma+2\gamma-3\big)
     +\sigma\sum_{j=1}^8\frac{E_j}{2^{3+j-1_{j=8}}}.              \tag{7}
$$
Here $2-\gamma,2\gamma-3$ are the asymptotic letter counts per
date. Dividing (7) by $\gamma$ proves (1) by the strict rational
certificate and $\log M\ge\log p-o(N)$.

## 5. Finite checks

Run with Python 3.10 or newer, assertions enabled.

~~~sh
python3 -B check_period.py
~~~

For each letter the script builds the full integer histogram of
quadruples through their unordered choices with permutation
multiplicities. Each step uses denominator $100000^4$ and the
code restores all such denominators when bounding (4).
It tests every component, including those with zero test value.
For the log of a positive ratio, round up to an integer n,
take $h=\max(0,\operatorname{bitlength}(n)-24)$ and use
$$
      h+\operatorname{bitlength}((\lfloor n/2^h\rfloor+1)^{10000})
                   /10000
$$
as an upper bound. For (7) it uses
$1.584962<\gamma<1.584963$ by integer powers, rounds the
inner $\gamma$ in $(2-\gamma)\gamma$ upward, and checks both
endpoints of the resulting linear inequality after multiplication
by $\gamma$. The tests establish these finite comparisons.
The counting and number-theoretic steps remain written proofs.
