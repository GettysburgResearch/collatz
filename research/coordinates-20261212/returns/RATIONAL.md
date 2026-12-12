# A period bound for the complete denominator below ratio four

**PROPOSED written theorem.** Suppose a positive rational Syracuse
cycle has least odd period $p$, positive odd numerators $n_i$, and
complete reduced denominator $q$ prime to six. Write
\[
  x_i=n_i/q,\qquad 2^{a_i}n_{i+1}=3n_i+q,\qquad a_i\ge1,\qquad
  s=\min_i x_i,\qquad \max_i x_i\le Rs
\]
for fixed $1<R<4$. Put $E_0=0$, $E_{i+1}=E_i+a_i$ on the extended
trajectory, $A=E_p$, $g=\gcd(A,p)$, $P=p/g$, and $\rho=A/p$.
In terms of a word, this $q$ is exactly
\[
 q=\frac{2^A-3^p}{\gcd(2^A-3^p,\ \sum_{i=0}^{p-1}2^{E_i}3^{p-1-i})}
\]
by iterating the recurrence and reducing $x_0$. The denominator
stays reduced around the lap since both 2 and 3 are units modulo $q$.

With $\delta=0.3117$ and $L_*=\min(p,s)$, one has
\[
                L_*^{2/3}\min(P,L_*)^{1/3}
                          \le (qs)^{\delta+o(1)}
                     \qquad(s\longrightarrow\infty).                 \tag{1}
\]
This part is independent of Diophantine approximation inputs.
In particular it uses neither an irrationality exponent nor a
sparse integer recurrence theorem.

With the further hypothesis $\mu(\log_2 3)\le3$ as stated by
[Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11),
the consequences for sufficiently large $p$ are
\[
 q>
 \begin{cases}
       p^{0.208}\,g^{1.93} & (p\le s),\\
       p^{0.5992} & (p\ge s).
 \end{cases}                                                        \tag{2}
\]
Also $q>s^{0.069}$ for sufficiently large $s$. The previous limiting
exponents as $R\uparrow4$ under this approximation hypothesis were
$0.113387\ldots$ on $p$ and $0.042629\ldots$ on $s$ in
[PR 214, MATCHED_RATIONAL_DENOMINATORS](https://github.com/GettysburgResearch/collatz/blob/504d29d399efa941a62006d1ea4635385ce6bb5f/research/astra-critical-rigidity-20261128/cycles/MATCHED_RATIONAL_DENOMINATORS.md).
Here we keep many offsets per reduced rank by separating *all*
collisions of different ranks and bounding the multiplicity of
chords inside a rank. The ratio restriction remains essential to
the binary tags. This does not exclude arbitrary ordinary cycles.

## 1. One packet for the whole lap

Write $\gamma=\log_2 3$, $e_t=\log_2(1+1/(3x_t))$.
The clock identity gives
\[
   0<\rho-\gamma=\frac1p\sum_{t=0}^{p-1}e_t\le1/s .
\]
Hence $s\to\infty$ implies $P\to\infty$, since $\gamma$ is irrational.
Take $0<\kappa,\eta<1/2$ so small that
$\eta+2\kappa<2-\log_2 R$ and use $L=\min(p,\lfloor\kappa s\rfloor)$.
For $0\le i<L$, put
\[
           k_i=\lfloor i\rho\rfloor,\qquad \alpha_i=i\rho-k_i .
\]
Keep all the offsets in one interval $[\theta,\theta+\eta)$ of
fractional parts, choosing a packet of size $\gg_R L$ by partition
or covering. These offsets are fixed for all dates. In fact
\[
 E_{t+i}-E_t-k_i
    =\alpha_i+\log_2(x_t/x_{t+i})+
                      \sum_{u=t}^{t+i-1}(e_u-(\rho-\gamma)).
\]
The sum has magnitude at most $\kappa$. Therefore
\[
 \begin{split}
 B_t&=\lceil E_t+\log_2(x_t/s)+\theta-\log_2 R-\kappa\rceil,\\
 c_{t,i}&=2^{E_{t+i}-k_i-B_t}\in\{1,2\},\qquad
 Z_{t,i}=c_{t,i}x_{t+i},\\
 2^{b_t}Z_{t+1,i}&=3Z_{t,i}+c_{t,i},\qquad b_t=B_{t+1}-B_t.
 \end{split}                                                       \tag{3}
\]
Indeed the integer $E_{t+i}-k_i$ lies in an interval starting at
the argument of this ceiling and of length less than two.
The ceiling argument increases by $\gamma+e_t$ on each step,
so for large $s$ the $b_t$ are 1 or 2 and two consecutive ones
are impossible. The $c,Z,b$ are $p$-periodic. For each $t$ the
labels $Z_{t,i}$ are distinct because their scaled odd parts
$n_{t+i}$ are distinct.

Consider an equality between two unordered pair sums of labels
at date 0, allowing a repeated index on a side. Denote its signed
sum at date $t$ by $H_t$, and the corresponding tag sum by $d_t$.
By (3),
\[
          2^{b_t}qH_{t+1}=3qH_t+qd_t,\qquad |d_t|\le2 .
\]
If $H_{t+1}=0$ then $3\mid d_t$ by $qH_t\in\mathbb Z$ and
$3\nmid q$. Thus $d_t=H_t=0$. Periodicity propagates the initial
equality to all dates.

Conversely, take the words of tags on the first
$N=\lceil\log_3(64qs)\rceil+2$ dates. If their coordinatewise
pair sums agree then $2^{B_N-B_0}\mid qH_0$ since
$2^{B_N-B_0}qH_N=3^N qH_0$. This forces $H_0=0$ by
$2^{B_N-B_0}\ge 3^N/2>32qs>|qH_0|$.

## 2. Different ranks separate exactly

The real sequence
\[
                     Y_t=2^{E_t-t\rho}x_t
\]
has least period $p$. A period $h$ would make $x_{t+h}/x_t$ a
power of two with rational exponent. As a ratio of odd integers it
can only be one, forcing $p\mid h$. Now a pair equality gives
\[
     2^{\alpha_i}Y_{t+i}+2^{\alpha_j}Y_{t+j}
           =2^{\alpha_k}Y_{t+k}+2^{\alpha_l}Y_{t+l}
                    \qquad\text{for all } t,                        \tag{4}
\]
by (3) and propagation. Sum over $t$ and divide by the positive
sum of $Y$. The possible coefficients $2^{\alpha_i}$ are among
$1,2^{1/P},\ldots,2^{(P-1)/P}$, linearly independent over
$\mathbb Q$ by Eisenstein at 2. Hence the two multisets of ranks
$i\bmod P$ agree. This uses the coprimality of $A/g$ with $P$.

If two different ranks occur then after reordering we have
$a(Y_{t+i}-Y_{t+k})=b(Y_{t+l}-Y_{t+j})$ with
$a/b=2^r$, $0<|r|<1/2$ rational. At each nonzero Fourier
coefficient of $Y$ on $\mathbb Z/p$, the same equation holds for
the shifts replaced by the corresponding powers of $\zeta_p$,
a primitive $p$-th root of unity. If either difference of powers
were nonzero, $2^r$ would belong to $\mathbb Q(\zeta_p)$.
Write $r=m/d$ in lowest terms with $d>0$. Bézout would give
$2^{1/d}\in\mathbb Q(\zeta_p)$. This is impossible. All conjugates
of a real element there are real, since embeddings extend to the
splitting field and its abelian Galois group commutes with complex
conjugation. Yet $T^d-2$ is irreducible by Eisenstein and has
nonreal roots for $d>2$. Thus both differences vanish on the
whole Fourier support. Fourier inversion and the least period give
$i=k$, $j=l$.

We have proved that **all nontrivial collisions are inside single
ranks**. No upper bound on the height of the rational labels has
been used in the separation.

## 3. A chord bound inside a rank

Fix a rank $r$ and write its offsets as $r+Pk$ for $m$ consecutive
values $k$ in $[0,g)$. The packet retained the entire rank within
$[0,L)$ because all its fractional parts agree. For every Fourier
frequency $h$ in the support of $Y$, write $z_h(k)=\zeta_g^{hk}$,
where $\zeta_g=\zeta_p^P$. Equality between two ordered differences
of labels in this rank implies equality of their oriented chords
$z_h(k)-z_h(l)$ at every such $h$, by (4) after transposition.

For each prime power $\ell^a\parallel g$, choose a supporting
frequency $h$ with $\ell\nmid h$. Otherwise $p/\ell$ would
be a period of $Y$. The phase $z_h(k)$ determines $k\bmod\ell^a$.
Given a fixed difference from indices $k\ne l$ and lag $d=k-l$,
the following alternatives bound its representations.

* A nonzero chord $u-v$ on the unit circle has at most two
  ordered representations, $(u,v)$ and $(-v,-u)$. For instance
  its conjugate times $uv$ equals $v-u$, so the product $uv$ is
  determined and the first component solves a quadratic.
* A zero chord requires $\ell^a\mid d$ and makes the two residues
  equal, giving at most $\ell^a$ choices.

By the Chinese remainder theorem the number of representations
of this ordered difference is at most
\[
          2^{\omega(g)}
           \prod_{\ell^a\parallel g,\ \ell^a\mid d}\ell^a
             \le 2^{\omega(g)}\gcd(g,|d|),                           \tag{5}
\]
where $\omega$ counts distinct prime divisors. The empty case
$g=1$ has no nonzero lag. There is also no proper three-term
progression in this rank. At every supporting frequency its middle
phase would be the average of two unit phases and have modulus one,
forcing all phases equal. The prime-power choices then identify
the three indices. Distinct labels and this progression exclusion
show that each nontrivial pair equality has four distinct indices.

Since $\sum_{d=1}^{m-1}\gcd(g,d)\le m\tau(g)$ by summing divisor
bounds, (5) gives at most $Wm^2$ ordered nontrivial quadruples,
$W=2^{1+\omega(g)}\tau(g)$, with $\tau$ the divisor count. Retain
each of the $m$ offsets independently with probability
$u=(2Wm)^{-1/3}$ when $m>0$. Deleting one point per surviving
quadruple leaves expected size at least
$um-Wm^2u^4=um/2$. Some subset of this size has unique unordered
pair sums. Do this in every occupied rank. By §2 their union
still has unique pair sums and has size
\[
    M\gg_R L\,\lceil L/P\rceil^{-1/3} W^{-1/3}
      \gg_R L^{2/3}\min(P,L)^{1/3} W^{-1/3}.                         \tag{6}
\]
Here $g\le p\le4qs$ by distinctness of the numerators. Thus
$W\le 2\tau(g)^2=(qs)^{o(1)}$ with the last equality understood
as an upper bound. For every fixed $\epsilon>0$ the estimate
$\tau(g)\ll_\epsilon g^\epsilon$ follows by bounding $a+1$ by
$\ell^{\epsilon a}$ at all large primes, and using a finite
constant at each remaining prime.

## 4. Counting the retained words

By §1 the retained words also have unique pair sums. Pair each
$b_t=1$ date with its successor inside the window when available.
After subtracting one from the tags the only pairs are
$00,01,11$ because $2^{b_t}c_{t+1,i}=2^{a_{t+i}}c_{t,i}$.
These are ternary symbols with six distinct nonzero ordered
differences as bit pairs. The remaining symbols are binary.
Repeated nonzero symbolic differences would give a nontrivial
pair-sum collision. Since $B_N-B_0=\gamma N+O(1+N/s)$, the
symbol counts are $(2\gamma-3)N+o(N)$ binary and
$(2-\gamma)N+o(N)$ ternary, even across many traversals.
[SPECTRAL, §§1–2](SPECTRAL.md) therefore gives
$M\le(qs)^{\delta+o(1)}$. Its proof is unchanged for $o(N)$ errors
in the two counts, since only the limiting proportions enter
the shell estimates. Alternatively, fix the values in $o(N)$
surplus coordinates at a cost $2^{o(N)}$ in size to get the
stated bounded-error proportions for a length $N-o(N)$.
Combining with (6) and $L\asymp_R L_*$ proves (1).

## 5. The period exponents

The approximation hypothesis and $0<\rho-\gamma\le1/s$ imply
$s\le P^{3+o(1)}$ when $s\to\infty$. For $p\le s$ equation (1)
gives $p/g^{1/3}\le(qs)^{\delta+o(1)}$, so
\[
   \log q\ge (\delta^{-1}-3-o(1))\log p+
                         (3-1/(3\delta))\log g .
\]
The main coefficients exceed $0.208$ and $1.93$ respectively.
Also (1) gives $P\le(qs)^{\delta+o(1)}$ in this case, which yields
$q\ge s^{1/(3\delta)-1-o(1)}$.

For $p\ge s\to\infty$, the left side of (1) is at least
$s^{7/9-o(1)}$. Consequently
$q\ge s^{7/(9\delta)-1-o(1)}$ and $p\le4qs$ implies
$q\ge p^{1-9\delta/7-o(1)}$. For bounded $s$ and growing $p$,
the linear bound from $p\le4qs$ suffices. This proves (2) and
the claim in terms of $s$. On the same branch $p\ge s$, even
without the approximation hypothesis one obtains
$q\ge p^{1-3\delta/2-o(1)}$ by dropping the factor involving $P$.

## Replay and scope

[Chord.lean](Chord.lean) checks the complex chord lemma, the
finite multiplicity bound from coordinate encodings with jointly
injective residues, and the strict exponent margins. The support
selection, number field argument, thinning, spectral application
and asymptotics are written proofs. [test_rational.py](test_rational.py)
checks small rational words and synthetic periodic examples with
repeated chords. Use Lean 4.36.0 with Mathlib and Python 3.

~~~sh
lean -DwarningAsError=true Chord.lean
python3 -B test_rational.py
~~~
