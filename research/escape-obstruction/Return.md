# A short erased window can return exactly

**Explore · PROPOSED counterexample to a strengthening.** Use
the positive shortcut $T x=(3^e x+e)/2$, $e=x\bmod2$, binary
logs, $\gamma=\log 3$ and $\alpha=1/\gamma$.
[Erasure](Erasure.md) takes the erased interval to occupy at
least a fixed positive proportion of the full word. One
cannot drop this and uniformly require a fair law on the
scale of the *erased length* just after the word.

The construction uses only ordinary positive representatives
$X<2^m$. For each fixed $p\in(\alpha,1)$ there are input laws
with the following properties as $l\to\infty$, with $l=o(m)$.

* The first $l$ parity letters $W$ have entropy
  $l H_2(p)+o(l)$ and empirical word law converging in
  probability to independent letters of bias $p$.
* Every remaining parity letter through date $m-1$ is fixed
  across the family. In particular the entropy of $W$ is
  unchanged by conditioning on that entire exterior and
  on $\lfloor X/2^m\rfloor$.
* The next $l$ parity letters starting at date $m$ **equal
  $W$ exactly**. We can even arrange $Q_m/m\to\alpha$.

This concerns a scale below the one in Erasure (2). An
$o(m)$ discrepancy in that formula would allow a discrepancy
of order $l$ here. The construction neither proves nor
refutes a version at scale $m$ under a vanishing proportion
of erasures. The long fixed exterior is highly nonstationary.

## 1. Ordinary representatives

Write
$$
 B(W)=\sum_{i:W_i=1} 2^i3^{q-Q_{i+1}},
 \qquad q=\sum_{i<l}W_i,\quad Q_i=\sum_{j<i}W_j .
$$
Each word determines an input residue
$-3^{-q}B(W)\bmod2^l$, by the shortcut identity. Equivalently,
the next input bit always chooses the next parity since the
slope on the unrevealed quotient is odd.

At length $m$, word $V$ and grade $h$, the canonical input
$X\in[0,2^m)$ gives
$$
         0\le T^m X<3^h,\qquad
         T^m X\equiv2^{-m}B(V)\pmod{3^h}.                       \tag{1}
$$
For the strict upper bound use induction in word length.
At the next bit one can add either zero or $3^h$ to the
current canonical endpoint. The result is at most $2\cdot3^h-1$.
Halving or applying the odd shortcut gives the strict bound
with updated grade.

## 2. Prefixes

Take a family of $l$-letter words of fixed grade
$q=p l+o(l)$ with
$$
                         1<B(W)/3^q<5/4 .                       \tag{2}
$$
We check that this permits the claimed entropy and local
statistics. Begin with $K=\lceil l^{3/4}\rceil$ ones and two
zeros. On the remaining $d=l-K-2$ letters take independent
bits of bias $p$, retaining only words with every prefix grade
within $d^{2/3}$ of its mean, and with typical empirical
frequencies for all fixed binary words. For the latter take
a slowly increasing finite list with tolerances decreasing
slowly, by the ordinary law of large numbers. The prefix
restriction holds with probability tending to one by the
maximal inequality for centered independent sums. Fix the
most frequent retained grade at a loss of at most $d+1$.
Every retained suffix has probability $2^{-dH_2(p)+o(d)}$
uniformly by the grade restriction. Thus the uniform law on
this family has the required entropy and statistics.

Write $S=B/3^{\#1}$ on each word. On the suffix $U$,
$$
         1/3\le S(U)\le d\,3^{d^{2/3}},
$$
since a first one occurs, and each term $2^i3^{-Q_{i+1}}$
obeys the upper bound by $\gamma p>1$. Therefore
$$
        S(1^K 00 U)=1+(2/3)^K(4 S(U)-1),
$$
giving (2) for large $l$.

## 3. An exact congruence at the later date

Choose
$$
       \tfrac35 3^q\le j\le \tfrac45 3^q,\quad
            2^l\mid j,\qquad j\equiv(-1)^q\pmod3 .
$$
This is possible since $\gamma q-l$ grows linearly. Choose
an arbitrarily large $r$ satisfying
$$
       r\equiv -q \pmod {2^{l-2}}, \qquad
                          2^{-r}\equiv j\pmod{3^q}.
$$
Indeed two generates the units modulo $3^q$, of order
$2\cdot3^{q-1}$, by $v_3(4^{3^n}-1)=n+1$ from the binomial
formula. The second congruence fixes $r$ modulo that order
with the required parity for the first. In particular
$3^{q+r}\equiv1\pmod{2^l}$ by repeated squaring. Take
$r\ge l\,3^q$ and choose $m$ within $2\cdot3^{q-1}$ of
$\gamma r$ satisfying
$$
                         2^{-m}\equiv-1\pmod{3^q}.
$$
Then $m>l+r$ and $(q+r)/m\to\alpha$.

For each $W$ take the canonical representative of the word
$$
                              V=W\,0^{m-l-r}1^r .
$$
It is positive since the word contains ones. By (1),
$$
 \begin{aligned}
    T^m X
      &\equiv 3^r 2^{-m}B(W)+3^r2^{-r}-1\pmod{3^{q+r}}\\
      &\equiv 3^r(j+3^q-B(W))-1\pmod{3^{q+r}}.
 \end{aligned}
$$
By (2) the last representative displayed is strictly between
zero and $3^{q+r}$, so is the actual endpoint. Thus
$$
             T^m X\equiv -3^r B(W)
                    \equiv -3^{-q}B(W)\equiv X\pmod{2^l}.
$$
This proves the exact repeat. [check_return.py](check_return.py)
verifies finite choices by modular arithmetic and for small
horizons by the ordinary integer shortcut.
