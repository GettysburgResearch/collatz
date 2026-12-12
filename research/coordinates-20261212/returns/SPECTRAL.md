# A weighted Hamming graph for the fourfold range

**PROPOSED, source-qualified for the application to cycles.** Use
positive ordinary odd states $2^{a_t}x_{t+1}=3x_t+1$ with $a_t\ge1$.
On a cycle write $s$ for the actual minimum, $p$ for the least odd
period, $A=\sum_{t<p}a_t$, $Q$ for the reduced denominator of $A/p$
and $g=p/Q$. Put $\gamma=\log_2 3$ and $\delta=0.3117$.

Fix $c>0$, $\alpha\ge0$ and $\delta+\alpha<1/3$. On distinct
cycles, **each interval of $Q$ consecutive dates** contains at least
\[
           Q^{\,1-3(\delta+\alpha)-o(1)}                             \tag{1}
\]
sites with $x_t>(4-cs^{-\alpha})s$. In particular for every fixed
$R<4$, eventually more than $gQ^{0.0648}$ such sites in a lap
exceed $R s$. Another consequence is more than $g s^{0.0216}$ such
sites. The old $0.0136$ exponent on $s$ in
[PR 229, PREFIX_SPREAD](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/descent/PREFIX_SPREAD.md)
used a prefix selected from one of the two alphabets. We instead
work with both alphabets on a product group, weighting each Hamming
distance by the log of the corresponding alphabet size.

The rate estimate below is independent of Collatz. We use a
Fourier test of the kind employed in linear programming bounds
for codes. Related binary bounds appear in
[Cohen, Litsyn and Zémor (2001)](https://doi.org/10.1006/jcta.2000.3127).
The application imports the backward propagation and recurrence
argument of [PR 229, PARITY_RANK](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/descent/PARITY_RANK.md)
with its [finite segment version in PREFIX_SPREAD, §§2–3](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/descent/PREFIX_SPREAD.md#2-the-local-estimate).
The two external inputs remain
[Dobrowolski's lower bound on logarithmic Mahler measure](https://doi.org/10.4064/aa-34-4-391-401)
and, for (1), the upper bound three on $\mu(\log_2 3)$ stated by
[Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11).
No positive fraction bound, no fixed height cutoff and no general
exclusion of nontrivial cycles follows.

## 1. The finite inequality

Let a code consist of distinct words indexed by $I$ in
$G=\prod_i\mathbb Z/a_i$, $a_i\ge2$, and let $M=|I|$.
Write $\chi_u(y)=\exp(2\pi i\sum_k u_k y_k/a_k)$, and let
$\widehat v(y)=\sum_{u\in G}v(u)\chi_u(y)$ with no normalization.
All logs below are binary. Define
\[
      d(y)=\sum_{k:y_k\ne0}\log_2 a_k .
\]
For ordered words $x,x'$ their **symbolic difference** records
zero in equal coordinates and the ordered pair in each unequal
coordinate. Assume every nonzero symbolic difference has at most
one ordered representation. Then for $y\ne0$,
\[
            \#\{(x,x'):x-x'=y\text{ in }G\}\le 2^{d(y)} .          \tag{2}
\]
Indeed one chooses one symbol at each differing coordinate,
after which the entire symbolic difference is known. In particular
(2) does not require ordinary signed differences in a ternary
alphabet to be recoverable from residues.

Let $v,h:G\to[0,\infty)$, with $v\ne0$ supported in $S\subseteq G$.
Suppose for $D,\epsilon>0$ that
\[
  \widehat h(y)=(D-d(y))\widehat v(y),\qquad
                \sum_u h(u)v(u)\ge\epsilon\sum_u v(u)^2 .
\]
Then
\[
            M^2\epsilon\le D\left(|G|\,2^D+M |S|\right).           \tag{3}
\]

To prove this, sum the test $(D-d(y))|\widehat v(y)|^2$ over all
ordered code differences, repeated with multiplicities. Expanding
$\widehat h\,\overline{\widehat v}$ gives the sum of
\[
               h(u)v(w)\left|\sum_{x\in I}
                          \chi_u(x)\overline{\chi_w(x)}\right|^2
\]
over $u,w$, writing a word for its index. The diagonal alone
contributes at least $M^2\epsilon\sum v^2$. For the upper bound
ignore negative terms. By (2) the nonzero differences contribute
at most $D 2^D \sum_{y\in G}|\widehat v(y)|^2
=D2^D|G|\sum v^2$. The zero terms contribute at most
$DM(\sum v)^2\le DM |S|\sum v^2$. Dividing proves (3).

[The finite Lean statement](Spectral.lean), `ReturnSpectrum.spectral`,
allows any transform satisfying the displayed character properties.
Its difference-count hypothesis uses $B+M1_{y=0}$ in place of
the bound $2^D+M1_{y=0}$ on $d(y)\le D$. Orthogonality,
the difference identity and the unit modulus used there follow
for the indicated $\chi$ from the ordinary geometric series and
the exponential law. The combinatorial implication (2) and the
construction next are written arguments.

## 2. The two shell test

Assume the numbers of coordinates with $a_i=2,3$ are
$n_2=(2\gamma-3)N+O(1)$, $n_3=(2-\gamma)N+O(1)$, with no other
coordinates. We prove
\[
                  \limsup \frac{\log_2 M}{\gamma N}<\delta .        \tag{4}
\]
For $q=2,3$, choose fixed $0<r_q<(q-1)/q$.
In $(\mathbb Z/q)^{n_q}$ take the union $S_q$ of shells of
Hamming weight $k$ with $|k-r_q n_q|\le\sqrt{n_q}$, and
$S=S_2\times S_3$. Then
\[
 \log_2 |S|\le \sum_q n_q H_q(r_q)+o(N),\qquad
 H_q(r)=-r\log_2(r/(q-1))-(1-r)\log_2(1-r).
\]
For example, the binomial theorem bounds a shell of weight $k$
by $2^{n_q H_q(k/n_q)}$, and the number of shells is polynomial.

Define a real symmetric operator on $G$ by
\[
      (Pv)(u)=\sum_i\frac{\log_2 a_i}{a_i}
                    \sum_{t\in\mathbb Z/a_i}v(u+t e_i).
\]
It has entrywise nonnegative matrix, including its diagonal.
Its transform multiplier is $U-d(y)$ where
$U=\log_2|G|=\sum_i\log_2 a_i$. Let $\Lambda$ be its largest
Rayleigh quotient on vectors supported in $S$. A maximizer exists
on the unit sphere and can be taken nonnegative, since replacing
the entries by absolute values cannot decrease the quotient.
Differentiating the quotient on this coordinate space gives
$Pv=\Lambda v$ on $S$ and $Pv\ge0$ elsewhere. Also $\Lambda\le U$
by the row sums and symmetry. Take
\[
          D=U-\Lambda+1,\qquad h=Pv+(D-U)v .
\]
Then $h=v$ on $S$ and is nonnegative globally. The hypotheses of
(3) hold with $\epsilon=1$.

For a lower bound on $\Lambda$, use a product of test vectors
on $S_2$ and $S_3$. On each of these sets sum the unit vectors
constant and positive on each included shell and zero outside
that shell, then normalize to norm one. In the shell basis, the
unweighted sum of the $q$ shifts over each of the $n_q$ coordinates
has entries
\[
         n_q+(q-2)k\quad\text{on shell }k,\qquad
         \sqrt{(q-1)(k+1)(n_q-k)}
                \quad\text{between }k,k+1.
\]
Indeed at weight $k$ there are $n_q$ identity shifts and
$(q-2)k$ other shifts preserving weight. The adjacent entry
is the geometric mean of the numbers of shifts each way,
$(q-1)(n_q-k)$ and $k+1$, by counting the same edges twice.
The limits on the shells are uniform, and the missing end
edges cost $o(n_q)$ in the quotient since the number of shells
tends to infinity. Combining the two contributions gives
\[
        D\le\sum_{q=2,3}n_q\log_2(q)\,\tau_q(r_q)+o(N),\qquad
        \tau_q(r)=\frac{q-1-(q-2)r-2\sqrt{(q-1)r(1-r)}}q .
\]
Thus $D=O(N)$. From (3), either $M\le2D|S|$ or
$M^2\le2D|G|2^D$. This proves the rate bound
\[
 \limsup\frac{\log_2 M}{\gamma N}
 \le\frac1\gamma\max\left\{
 \sum_{q=2,3}\theta_q H_q(r_q),\
 \frac12\sum_{q=2,3}\theta_q\log_2(q)(1+\tau_q(r_q))\right\},       \tag{5}
\]
where $\theta_2=2\gamma-3,\ \theta_3=2-\gamma$.

One simple choice uses quite different relative radii in the two
alphabets.
\[
\begin{array}{c|c|c|c}
 q&r_q&H_q(r_q)\text{ upper}&\tau_q(r_q)\text{ upper}\\ \hline
 2&1/30&0.2110&0.32050\\
 3&4/15&1.1034&0.16086
\end{array}
\]
Using $1.58496<\gamma<1.58497$ in (5) now proves (4).
The Lean theorem `ReturnSpectrum.constants` checks the bounds on
the entropies by exponentiation, the radical bounds using
$\sqrt{29}>5.385$, $\sqrt{88}>9.38065$, and the two cleared
final comparisons. The shell argument itself is outside Lean.

## 3. Transfer to odd states

The input needed in PREFIX_SPREAD §2 is the following. Consider a
terminal window of $N=\log_3 B+O(1)$ dates in a putative long good
run in $[B,(4-cB^{-\alpha})B]$. Use the same narrow angular
packet of width $cB^{-\alpha}/1000$. In the packet the two
normalized tags are 1 and 2, and each winding-one departure is
paired with its successor where possible, giving the ternary
patterns $00,01,11$ after subtracting one. They have six distinct
nonzero ordered differences. The remaining coordinates are
binary. Their counts are exactly of the asymptotic form in (4).
In the absence of a collision of two different unordered pair
sums of tags the words have unique nonzero symbolic differences.
Indeed any repeated nonzero difference gives equal pair sums by
moving the subtracted words to the opposite sides, and the only
trivial equality possible with nonzero difference repeats the
same ordered pair. Thus (4) supplies the collision for every
packet of $\gg B^{\beta-\alpha}$ distinct words when
$\delta+\alpha<\beta<1/3$.

Consequently the finite run estimate of PREFIX_SPREAD §2 applies
with this enlarged range of $\beta$. In detail, set
$r=\lfloor B^\beta\rfloor$,
$D_0=(\min_{1\le n\le4r}\|n\gamma\|)^{-1}$ with distance to the
nearest integer. Its short initial count $L\ll B^{0.523}$ does
not depend on the collision rate. A putative counterexample to
the following estimate would supply the long packet above.
The four-term recurrence, its sign lift and the two final rational
slopes there only require the collision and $2\beta>0.523$,
which still holds here. Their conclusion for the length $L$
of a good run of distinct odd states is
\[
 L\ll\min\{B^{0.523},
       r(\log B)^5+D_0r^3/B+(D_0^2r^4/B)^{1/3}\}.                  \tag{6}
\]
This dependency is substantive. Neither a collision alone nor
(3) gives the recurrence or its consequences without that argument.

For the cycle put $B=s$. The product identity gives
$0<A/p-\gamma\le1/(3s\ln 2)$. By the stated exponent bound,
$Q\ge s^{1/3-o(1)}$. For $1\le n\le4r$ and integers $m$ the
same input gives $|\gamma-m/n|\ge s^{-3\beta-o(1)}$, much greater
than $1/s$. Since $n<Q$, the triangle inequality and
$|A/p-m/n|\ge1/(nQ)$ then give $D_0\le2Q$.

We bound the terms of (6) in units of $Q$, keeping the original
coarse bound for the case $Q\ge s$. If $Q\ge s$ then
$L\ll Q^{0.523}$ already. Otherwise $Q<s$ and the three terms
are at most
\[
 Q^{3\beta+o(1)},\qquad 2 Qs^{3\beta-1}\le2 Q^{3\beta},\qquad
 O\left(Q^{(2+3(4\beta-1))/3+o(1)}\right).
\]
The last exponent is $4\beta-1/3<3\beta$. Thus
$L\le Q^{3\beta+o(1)}$ throughout. Any $Q$ dates with $H$
exceptional sites have at most $H+1$ good runs, so
$H\ge Q^{1-3\beta-o(1)}$. Decrease the fixed $\beta$ to
$\delta+\alpha$ to get (1). The lap is a union of $g$ such
intervals. At $\alpha=0$ the limiting exponents are $0.0649$ on
$Q$ and at least $1/3-0.3117>0.0216$ on $s$.

The obstruction at ratio four remains. [PR 229, SEAM](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/descent/SEAM.md)
gives a finite obstruction to simply allowing a third tag at a
sparse set of dates in the propagation step.

## Replay

Use Lean 4.36.0 with Mathlib and Python 3 in this directory.

~~~sh
lean -DwarningAsError=true Spectral.lean
python3 -B test_spectral.py
~~~

The Python replay checks (2) on small codes by exhaustive word
selection, the shell entries by direct enumerated matrices, and
the arithmetic margins using only integers.
