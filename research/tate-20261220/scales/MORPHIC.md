# Exponentially growing substitutions, including unequal rates

**PROPOSED written theorem, pending independent review.** This
uses the [dictionary argument](DICTIONARY.md), with two changes
to handle images of negligible relative length. It allows both
reducible incidence matrices and arbitrary polynomial factors in
the growth, and assumes no coded frequency.

Let $\sigma$ be a nonerasing substitution on a finite alphabet,
prolongable on $a$, with fixed word $u$ beginning in $a$.
Write $h_n=|\sigma^n(a)|$. Assume
$$
                       \liminf h_n^{1/n}>1 .
$$
If a positive rational with odd denominator has shortcut parity
equal to a letterwise binary coding of $u$, its orbit is
eventually periodic. The same conclusion holds after deletion
or addition of a fixed finite prefix of the parity word.

For rational inputs, take the odd or even branch according to
the residue modulo 2. Both preserve an odd denominator dividing
the original one. A repeated state is sufficient. If two starts
have equal infinite parity, their difference is divisible by
$2^N$ in the 2-adic integers for every $N$, by the affine orbit
identity, so the starts agree. For a deletion, invert the deleted
branches in reverse order, using $(2y-b)/3^b$ for bit $b$.
These preserve odd denominator and recover exactly the desired
bits. The resulting start may be signed, which the argument
below permits. Addition of a prefix is handled by advancing
to its end.

## 1. Long and short labels in the fixed word

Choose $1<\gamma<\liminf h_n^{1/n}$. There are arbitrarily
large $n$ with
$$
            h_{n+r}/h_n\ge\gamma^r\quad\text{for all }r\ge0.
$$
Indeed $h_n/\gamma^n$ tends to infinity, so take its minima on
successive tails. If a letter $b$ occurs in $u$ it occurs in
some $\sigma^j(a)$, so $|\sigma^n(b)|\le h_{n+j}\le L^j h_n$,
where $L$ is the largest length of a single image. Pass to a
subsequence of the chosen $n$ for which every ratio
$|\sigma^n(b)|/h_n$ has a limit $\lambda_b\ge0$. Call $b$ long
if $\lambda_b>0$. Extend $\lambda$ to words by addition. Then
$$
       \lambda(\sigma^r(a))=\lim_n h_{n+r}/h_n\ge\gamma^r.        \tag{1}
$$
In particular the cumulative weight in prefixes of $u$ tends
to infinity.

There are repeated factors in $u$ of unbounded weight.
Indeed if $b$ occurs infinitely often, so does $\sigma^j(b)$
as a factor for each fixed $j$ by nonerasure and $\sigma^j u=u$.
Suppose their weights were bounded by $M$ for all such $b,j$.
Letters occurring finitely often occupy at most $F$ positions
in any $\sigma^i(a)$ for a fixed $F$, since these are prefixes.
Furthermore a letter occurring infinitely often has only such
letters in its image. In the expansion tree of $\sigma^r(a)$,
if the root is of infinite occurrence the bound follows at
once. Otherwise at depth $i+1$ at most $FL$ nodes first enter
the infinite-occurrence alphabet from a finite-occurrence
parent. Each contributes at most $M$ to the final weight.
The remaining finite-occurrence leaves contribute at most
$F\max_b\lambda_b$. This would give $O(r+1)$ total weight,
contradicting (1).

## 2. The argument with zero weights

For $h=h_n$ take dictionary entries equal to the binary codings
of $\sigma^n(b)$, one label per letter. Their concatenation in
the fixed order $u$ is the same parity word for each $n$. Use
the notation and the subsequence of Dictionary §§1–2. Here
$0\le\lambda_b\le C$ with some zero weights allowed. A fixed
rational launch can be used by multiplying **every state and
every intercept** by its common odd denominator throughout (1)
of Dictionary. This leaves the multipliers unchanged, makes the
states integers and preserves the required height and denominator
bounds. Zero coefficients are harmless. If the entire span of
coefficients is zero the states are all zero immediately.

The grading proof still holds for every finite collection of
monomials. One only needs a basis for the span of the finitely
many terms in the sum in question. Each polynomial has finitely
many weight parts. In the formal series $G$, only finitely many
positions contribute below any fixed weight because of (1)
above. The first nonzero part is still well defined.

Two adjustments in Dictionary §3 are necessary.

* Replace the valuation gain $mh$ in (2) by
  $(l_m+o(1))h$, where $l_m$ is the sum of the first $m$ letter
  weights of $u$. The quantity $l_m$ tends to infinity. Choose
  $m$ with $l_m$ larger than the same fixed costs there.
* For this fixed truncation use **ordinary total degree** for
  the dimension count. Take $W$ an integer bounding the total
  degrees of polynomial representatives of its entries. Span
  the monomials of total degree at most $L$ and at most $L+W$,
  with dimensions $H(L),H(L+W)$, respectively. Polynomial growth
  of $H$ still gives $H(L+W)\le2H(L)$ for some $L$. These spaces
  have homogeneous monomial bases for the real grading, since
  all relations split by weight. Multiplication by the first
  nonzero part remains injective and maps the smaller space
  into the larger one. Order the pivots by real weight exactly
  as in Dictionary. For each pivot the valuation of the
  multiplying monomial cancels between the new and old forms.

Thus the same contradiction proves $G=0$. Take any repeated
factor from §1 of weight strictly larger than all weights in
$P_*,P_b$. At each of its two ends the terms preceding that
factor vanish after projection to weights at least the total
weight to that end. Formula (3) of Dictionary therefore holds
using the whole repeated factor as suffix, in place of the
fixed number of labels there. The two actual states agree.
The cuts are distinct because each image has positive length.
This proves the result.

## 3. Comparison and limits

The automatic and primitive cases are already treated by
[lyapunov_weaver, rStation collatz_16/v3, Theorems 1 and 1d][LW].
Its Theorems 1e and 1f have additional nonprimitive results
including semisimple peripheral spectrum with a coded frequency
and a coupled block form. The route here is through the rational
Subspace Theorem and exact cancellation by weight. The argument
does not classify all morphic words. For instance polynomial
growth of $h_n$ gives no exponential lower bound in (1). It
does not establish that an arbitrary escaping parity sequence
would admit a substitution description.

[LW]: https://rstation.ai/problems/collatz/papers/16/v3
