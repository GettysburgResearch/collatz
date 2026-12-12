# Nested windows at the radical exponent two thirds

**PROPOSED written construction, unconditional.** The exponent margin
in POWERS.md is needed even on honest finite positive orbit segments of
bounded spread. For each fixed \(0<\sigma<1\), there are words of length
N on the alphabet \(\{1,2,3\}\), realized by positive odd states of
maximum less than eight times their minimum, with unboundedly many
nested windows of length at least \(\sigma N\) satisfying
\[
                        R(C)<C^{2/3}.
\]
In fact the ratio on the left to the right tends uniformly to zero
on the selected windows. The spread here concerns the odd states.
These segments can have arbitrarily large launch values relative
to their length. They give no nontrivial cycle or infinite orbit.

## A repeated block

For a word V write its composed affine map, in physical order, as
\[
           x\longmapsto (Sx+K)/B,\qquad
   S=3^{|V|},\quad B=2^{\sum V},\quad K=C(V),
\]
where a letter a acts by \(x\mapsto (3x+1)/2^a\). Increase the
**last** letter of a nonempty V by two to obtain \(V^+\).
This divides the value of the map by four. Direct composition gives
\[
               \boxed{C(V^+VV)=K(S+2B)^2.}                       \tag{1}
\]
If \(V=W^L\), every such window for \(1\le L\le M\) is contained
in the window for M, sharing the same modified letter. Its two
endpoints move in opposite directions.

Take first W equal to the single letter 2. For \(L\ge1\) we have
\[
       C=(4^L-3^L)(2\cdot4^L+3^L)^2 = K D^2,\qquad 2K<D.
\]
Since \(R(C)\le KD\), this gives \(2R(C)^3<C^2\) for every L.
The next construction also bounds the discrepancy and lowers the
maximum letter to three.

## Positive segments with bounded spread

Put \(\gamma=\log_2 3\). Choose unbounded q and corresponding a,
both multiples of four, with
\[
          0<\delta=q\gamma-a<16/q.
\]
For instance multiply the denominator and numerator of successive
continued fraction convergents from below by four. Irrationality
follows from unique factorization. Set \(M=\lfloor q/100\rfloor\).
For large q define W by its cumulative sums
\[
           A_i=\lceil ia/q\rceil,\qquad 0\le i\le q.
\]
Its letters are 1 or 2 and its last letter is 1. Form
\(Y=(W^M)^+ W^M W^M\), with length \(N=3Mq\). This changes
letter number Mq, counted starting at one, from 1 to 3.

Write \(A'_i\) for the cumulative sums on Y. For \(0\le i\le N\),
\[
        i\gamma-A'_i
          = i\delta/q + ia/q -\lceil ia/q\rceil
                            -2\,1_{\{i\ge Mq\}}.
\]
All these values lie strictly between \(M\delta-3\) and
\(M\delta\). Indeed the rounding term belongs to \((-1,0]\)
and \(3M\delta<1\). Thus the linear multipliers have ratio of
largest to smallest strictly below eight.

This spread also holds on actual positive odd states for
sufficiently large launches realizing the word. To see realizability,
take an arbitrarily large odd terminal integer t with
\(2^{A'_N}t\equiv C(Y)\pmod{3^N}\). Such values exist since
2 is invertible modulo \(3^N\). For every i,
\[
     x_i=(2^{A'_N-A'_i}t-C(Y[i:N]))/3^{N-i}
\]
is integral. The suffix congruence follows by reducing the full
congruence modulo \(3^{N-i}\) and cancelling \(2^{A'_i}\), using
\(C(UV)=3^{|V|}C(U)+2^{\sum U}C(V)\).
The oddness of each \(x_i\) follows from the odd suffix numerator
for \(i<N\) and the choice of t. These values satisfy the required
odd-step equations and are positive for large t. With q fixed and
t tending to infinity one has
\(x_i/x_0\to 2^{i\gamma-A'_i}\) at every one of the finitely many
dates, giving the asserted strict bound.

## Removing a small prime repeatedly

Let \(P=3^q\) and \(Q=2^a\), so \(P>Q\) and
\(P\equiv Q\equiv1\pmod5\). For \(V=W^L\) put
\[
       K=C(W)\frac{P^L-Q^L}{P-Q},\qquad D=P^L+2Q^L.
\]
Then (1) is \(C=KD^2\). Since
\(2^{A_i}<2\cdot 3^i\), summing the q terms gives
\(C(W)<(2q/3)P\). Consequently
\[
                         K/D < (2q/3)L.
\]
Let \(5^m\) be the largest power of five at most \(q^{4/5}\).
Take all L in \([\sigma M,M]\) divisible by \(5^m\).
Their count tends to infinity. Each such K is divisible by
\(5^m\). In fact taking five copies of a block of slope data
\(S,B\equiv1\pmod5\) multiplies its numerator by
\(S^4+S^3B+S^2B^2+SB^3+B^4\), a multiple of five, and keeps
the congruences on the slope data. Start with \(W^{L/5^m}\)
and repeat this m times.

The radical is at most \(5(K/5^m)D\). Therefore
\[
      \frac{R(C)^3}{C^2}\le
        \frac{125}{5^{3m}}\frac K D
                  \ll q^{2-12/5}\longrightarrow0 .
\]
Every selected length is \(3Lq\ge\sigma N\). This proves the claim.

## Checks

With Lean 4.36.0 and the indicated mathlib imports, in this directory run

~~~sh
lean -DwarningAsError=true -o Sharp.olean Sharp.lean
lean -DwarningAsError=true Blocks.lean
python -B check_sharp.py
~~~

Sharp.lean proves nesting, the single-letter factorization and the
strict cubic bound for every squarefree divisor. Blocks.lean proves
(1), divisibility under iteration of five copies, and the final
squarefree inequality in integer form. The asymptotics, choice of
approximants and positive realizability are written arguments.
The script tests 3279 affine identities, 100 constant words and 27
nested windows on three actual positive segments.
