# Recovery on short intervals over arbitrary fields

**PROPOSED.** We combine two of the affine identities in [Principia's rigidity work][P] with a rank loss under decimation. The price is cubic in the local order. Unlike [the binary moving-filter decoder][M], the field may have any characteristic and each interval may choose a different field, recurrence and coefficients. Their linear-scale decoder is sharper over the binary field.

For a two-sided sequence $g$ over a field write $Sg(n)=g(n+1)$, $\Delta=S-I$, and $Dg(n)=g(8n)$. Let $r(g)$ be the dimension of the span of **all integer shifts of $\Delta g$**. We use the difference so an arbitrary constant term in an affine predictor costs no extra dimension.

## 1. A halving lemma

If $r(g)<\infty$ and $g(8n+4)=g(8n+5)$ for every integer $n$, then

$$
                         2r(Dg)\le r(g). \tag{1}
$$

Indeed put $h=\Delta g$, $V=\operatorname{span}\{S^j h\}$ and $W=\operatorname{span}\{S^{8j}h\}$ with both indices in $\mathbb Z$. Every shift of $\Delta Dg$ belongs to $D(I+S+\cdots+S^7)W$, so $r(Dg)\le\dim W$. This image also lies in $DV$. But $S^4W\subset\ker D$ by the hypothesis, and $\dim S^4W=\dim W$. Hence $r(Dg)\le\dim V-\dim W$, proving (1). No diagonalization, root order bound, or characteristic restriction is used.

The hypothesis only needs to hold at $r(g)$ consecutive indices. The sequence $DS^4h$ has translate dimension at most $r(g)$ by $S^jD=DS^{8j}$. On its finite translate span the shift is invertible. Its characteristic polynomial has nonzero constant and leading coefficients, hence propagates the zero interval both ways. This is the local extension argument in [Hankel windows §1][H].

## 2. A local decoder for an unknown recurrence

Let $f$ be a Boolean label on positive integers with

$$
                  f(2n)=f(n),\qquad f(8n+4)=f(8n+5).
$$

Every invariant label for the positive shortcut map has these identities. The second pair meets in three steps at $3n+2$. Local use of the displayed identities suffices.

Fix an integer $d\ge 1$, let $J$ be the least integer with $2^J>d$, and set $A=8^J\le8d^3$. Let $y\ge 1$. On the $A+1$ consecutive **row starts** $Ay\le x\le A(y+1)$, suppose a single relation

$$
                    c+\sum_{i=0}^d b_i f(x+i)=0 \tag{2}
$$

holds in a field with $b_0\ne0$. Then

$$
                              f(y+1)=f(y). \tag{3}
$$

**Endpoint convention.** For arbitrary nonzero taps, use the enlarged interval $Ay-d\le x\le A(y+1)$ with $Ay>d$. Moving the first active tap to zero leaves the full required interval of row starts.

To prove it, delete trailing zeros. A relation of order $r\in[1,d]$ extends the observed string to a bi-infinite $g$ by reversible affine recursion, since both extreme coefficients are nonzero. The extension agrees on $[Ay,A(y+1)]$ including the final endpoint, and $r(g)\le r$ by differencing. For order zero all observed values are already equal.

Set $g_j=D^jg$. Inductively $g_j$ agrees with $f$ on $[8^{J-j}y,8^{J-j}(y+1)]$ by the first identity. For $0\le j<J$ it satisfies the second identity on at least $8^{J-j-1}$ consecutive tests. Since $\lfloor d/2^j\rfloor<2^{J-j}$, this suffices when $J-j=1$ or $J-j\ge2$ (use $8^{m-1}\ge 2^m-1$ for $m\ge1$). By (1) and induction $r(g_j)\le\lfloor d/2^j\rfloor$. Thus $r(g_J)=0$ and its values at $y,y+1$ agree.

## 3. Consequences for an adaptive upper bound

Use the inclusive enlarged blocks $[Ay-d,A(y+1)]$. If the two endpoint labels differ, the row vectors

$$
                  (1,f(x),\ldots,f(x+d))
$$

on this block span the whole space over **every** field. In particular every attempted affine recurrence there makes at least one error. The block may even choose its recurrence and field after seeing all the entries. If one global relation is used, each error lies in at most two blocks since $d<A$. On the octave $Y\le y<2Y$, $Y\ge2$, the count of erroneous global rows in $[AY-d,2AY]$ is at least half the count of low adjacent changes.

Apply [the draft comparison](COPY.md#1-inputs-and-normalization) to the **low octave only**, $Y=2^k$. On failure, even for $d=d(k)$ arbitrary, a positive constant times $Y/\sqrt{k}$ of these prescribed high blocks must have full affine rank. No shifted comparison with a growing displacement is required. The statement for visits to 5 uses only identities above the fixed defect, and has the same lower bound. This is an obstruction to local compression. It supplies no saving on the number of full-rank blocks for visits to 1.

[P]: https://github.com/antoshashakov/collatz-atg/tree/8754722b83eb2c9cbaa24c2035f3af4174859690/rigidity
[H]: https://github.com/antoshashakov/collatz-atg/blob/8754722b83eb2c9cbaa24c2035f3af4174859690/rigidity/hankel-windows.md
[M]: https://github.com/antoshashakov/collatz-atg/blob/8754722b83eb2c9cbaa24c2035f3af4174859690/rigidity/moving-filter.md
