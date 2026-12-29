# Repeated patterns in the ordinary parity word force a fall

**Explore · PROPOSED, source-qualified.** This applies the
[Subspace Theorem argument of FixedWindows §1](FixedWindows.md)
to actual ordinary paths. No relaxed move, supply theorem or
average over starting integers is used. All size cutoffs below
are ineffective. In particular this is a restriction on possible
counterexamples. We have no proof that all words satisfy the
hypothesized pattern bounds.

Use $T(2v)=v$, $T(2v+1)=3v+2$. The length-$B$ word from $x$
records the parities of the departures at $0,\ldots,B-1$. A
piece is either a free binary word or a power $w^r$ of a
nonempty binary word, $r\ge1$. Its description length is its
full length in the free case and $|w|$ in the power case.
A decomposition is a concatenation of such pieces.

## 1. A power-sized fall for arbitrary repeated words

Fix $\epsilon>0$, $0<\beta<1$ and an integer $k\ge1$. Put
$$
   B=\lceil(1+\epsilon)\log_2 x\rceil,\quad
   \gamma=\log_2 3,\quad
   \delta=\min\left\{\frac{\epsilon}{2(2k+3)\gamma},
                          \frac{\beta}{2\gamma}\right\}.
$$
For all sufficiently large positive integers $x$, if the
length-$B$ word has a decomposition into at most $k$ pieces
of **total description length at most $\delta\log_2 x$**, then
$$
                        \min_{0\le i\le B}T^i x<x^\beta .        \tag{1}
$$
The words being repeated can vary with $x$, including their
lengths. For example any fixed bound on the number of runs of
ones and zeros is enough for (1). The estimate permits arbitrary
fragments charged at their full lengths.

Consequently a sufficiently large least counterexample to ordinary
Collatz must fail every such decomposition test for these fixed
parameters. The same applies at the minimum of a sufficiently
large positive cycle and at every sufficiently large minimum of
a forward tail of an escaping orbit. An escape would have infinitely
many such tail minima.

### Affine calculation

Write $x_i=T^i x$ and $Q_i$ for the number of odd departures
before date $i$. Set $\alpha_i=2^i/3^{Q_i}$, including
$\alpha_0=1$. Let a word $w$ have length $l$ and $q$ ones.
Its affine action, where legal, is $(3^q z+D_w)/2^l$, with
$$
 D_w=\sum_{i=0}^{l-1} w_i 2^i 3^{w_{i+1}+\cdots+w_{l-1}},
                  \qquad 0\le D_w\le3^l-2^l .
$$
The upper bound follows by using all ones. A piece from date
$i$ to $j$ contributes $\alpha_j x_j-\alpha_i x_i$ to the
total affine shift. A free piece $w$ gives one term
$\alpha_i D_w/3^q$. For a power $w^r$ put
$\xi_w=D_w/(3^q-2^l)$, whose denominator is nonzero.
The contribution is exactly two terms
$$
                    \xi_w\alpha_i-\xi_w\alpha_j,
$$
since $z+\xi_w$ is multiplied by $3^q/2^l$ on each copy.
Thus there are at most $2k$ nonzero terms $v_i$ in
$$
                 x+\sum_i v_i=2^B3^{-Q_B}x_B .                  \tag{2}
$$
Indices on $v_i$ enumerate terms, not dates.

### Proof of (1)

Suppose all $x_i\ge x^\beta$. We have
$$
   \alpha_i x_i=x\prod_{j<i:\,x_j\ {\rm odd}}
                     (1+1/(3x_j))\le x e^{B/(3x^\beta)}
                     \le 2x
$$
for large $x$. Every $\alpha_i$ is at most $2x^{1-\beta}$.
If $h$ is the total description length, every term of (2)
has real absolute value at most $2x^{1-\beta}3^h\le2x^{1-\beta/2}$.

Clear the denominators of all $\xi_w$ by
$R=\prod_{\rm powers}|3^q-2^l|\le3^h$, using each base once
per piece. Apply [FixedWindows (1)](FixedWindows.md) with
$S=\{\infty,2,3\}$, $p=2$, first coordinate $Rx$ and remaining
coordinates $Rv_i$. These are $S$-integers of projective
height at most $\exp(O_k(B))$ by the formulas above.
Equation (2) gives the first inequality of that lemma.
For the second, multiplication by powers of two and three
leaves the $S$-product unchanged. Thus a free term costs at
most $R D_w$, and each of the two terms for a power costs
at most $R D_w$ as well, omitting zero terms. Therefore
$$
  Rx\prod_i [Rv_i]_S
       \le x R^{2k+1}3^{2h}
       \le x 3^{(2k+3)h}\le x^{1+\epsilon/2}
       \le 2^B \exp(-\eta B)
$$
for some fixed $\eta>0$ and all large $x$.
The domination conclusion would give $x\ll\max_i |v_i|=o(x)$.
This contradiction proves (1), also when the path may repeat.

## 2. A test for every late start on an escaping trajectory

Fix a finite list of base words allowed in powers, an integer
$k\ge1$ and $\eta>0$. Choose any finite set of primes $P$
containing two, three and the primes of all denominators of
$\xi_w$ on the list. For a positive integer $D$, let $D^{(P)}$
be the result of dividing out all prime factors in $P$.
Assign cost zero to a power piece and to a free piece with
$D_w=0$. Assign cost $\log(D_w^{(P)})$ to any other free
piece.

**Claim.** Suppose $x_0,\ldots,x_B$ are distinct. For any
decomposition into at most $k$ pieces as above, if
$$
             \log x+\sum_{\rm pieces}\text{cost}
                                  \le B\log2-\eta B,             \tag{3}
$$
then the segment contains a state at most a fixed constant
depending only on $P,k,\eta$ and the list.

Thus on **every sufficiently late tail** of a hypothetical
escaping path, (3) fails for every length and every such
decomposition. For instance if $R_0$ is the combined length of
all free pieces, then necessarily
$$
                   B\log 2<\log x+R_0\log3+\eta B
$$
by the bound on $D_w$. Unlike §1, the tail need not have a
minimum at its starting position.

### Proof

The terms in (2) are $S$-integers with $S=P\cup\{\infty\}$.
The product of the $[v_i]_S$ is at most a fixed constant times
the exponential of the total cost, using that the list of
powers is fixed. The projective height is at most $\exp(O(B))$
by (3). Thus for sufficiently large $B$ the domination lemma
applies with $\eta$ replaced by $\eta/2$. It gives
$x\ll \max_i |v_i|$. Bounded $B$ in (3) already bounds $x$.

Write $m=\min_{0\le i\le B}x_i$. Uniformly over segments of
distinct states we have
$$
                      \sum_{i=0}^B\frac1{x_i}=o_{m\to\infty}(1).
$$
Indeed on $[2^t,2^{t+1})$ the proof of
[Calibration §3](Calibration.md) applies. Discard at most
$t$ positions near the end of the segment before using the
distinctness of $t$-step images. The remaining regular positions
number at most $2\cdot3^{3t/5}+(3/2)^t$, and there are
$O(2^t e^{-t/50})$ irregular inputs by the binary word count.
The reciprocal sum is bounded by a convergent tail.

If $m\to\infty$, we obtain $\alpha_i x_i=x(1+o(1))$
uniformly over all dates. Hence each $\alpha_i=o(x)$.
Each term from a power is $o(x)$ since $\xi_w$ is fixed.
Every free term is also $o(x)$, by subtracting the two
endpoint products $\alpha_j x_j-\alpha_i x_i$. This
contradicts the domination estimate and proves the claim.
