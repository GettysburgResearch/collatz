# A rank obtained by maximizing a context-free derivation score

**PROPOSED written extension.** Let V be an integer-valued function
bounded below on positive integers prime to 3. On their canonical
binary representations, suppose V differs by a bounded amount from
the maximum integral score of a parse in a fixed finite context-free
grammar. Every rule has a fixed signed integer weight. The score sums
the weights of the rules used, with multiplicity. The grammar may be
ambiguous. Assume a finite score exists on every such input.

The two inequalities of the [rank test](README.md) are still
impossible. In particular allowing two repeated blocks, one on each
side of a pending symbol, cannot support this form of descent.

## The highest mean among contexts

Intersect with the regular language of the canonical ternary-unit inputs,
using entry and exit states of the finite automaton as annotations on
each nonterminal. Copy the rule weights, giving any added start rule
weight zero. Each derivation of an accepted word lifts by following
the accepting run across the children of each rule. Forgetting the
annotations gives the converse. Trim to symbols and rules occurring
in successful derivations.

Call a tree simple if no nonterminal repeats along a downward branch.
There are finitely many simple trees. In any nonsimple tree choose
a lowest node whose rooted subtree is nonsimple. Each proper child
subtree is simple. Some strict descendant repeats the chosen
nonterminal. Removing everything in that rooted subtree except
the subtree at the descendant amounts to removing a context from A
to A. Only finitely many removal shapes occur because the original
rooted subtree has bounded depth. Each such removal has a terminal
length l and weight w contributed by the removed material. Each
shape can conversely be pumped in some accepted tree.

If \(l=0\), then \(w\le0\), since otherwise pumping would give
unbounded scores on one word. Some \(l>0\) occurs because input
lengths are unbounded. Write \(c=\max_{l>0} w/l\). Removing contexts
until a simple tree remains proves, uniformly in all accepted x,
\[
                         V(x)\le c\,|x|_{\rm bits}+O(1).
\]
In particular \(c\ge0\). Pump a maximizing context and hold the
rest of the tree fixed. The resulting words
\[
                           p\,u^t\,q\,v^t\,s
\]
encode ordinary ternary units \(y_t\), with
\(|u|+|v|=l>0\), and
\(V(y_t)\ge c\,|y_t|_{\rm bits}-O(1)\). Thus all units
\(x\le y_t\) satisfy \(V(x)\le V(y_t)+O(1)\).

## Why a double pump suffices

By summing the geometric series for a repeated binary block,
\(y_t=P(2^t)\) for a nonconstant polynomial P over the rationals.
Skip any empty repeated block in this calculation. The polynomial
is nonconstant because all words are canonical and their lengths
grow. Choose \(t_0\) with \(P'(2^{t_0})\ne0\).

For clarity, we show directly that the family covers a whole
ternary residue class at all greater precisions. In the expansion
\[
       P(2^{t_0}+3^h z)=y_{t_0}+3^J(az+3Q(z))
\]
choose h sufficiently large. Here
\(J=h+v_3(P'(2^{t_0}))\ge1\), a is a ternary unit and the
coefficients of Q are ternary integral. This is possible since the
higher terms gain at least twice h. The polynomial \(az+3Q(z)\)
is a bijection at every ternary precision, by lifting one trit
at a time with unit derivative. Furthermore \(2^t\) runs through all
units modulo every power of 3. For example the order modulo
\(3^n\) is \(2\cdot3^{n-1}\) for \(n\ge1\) by cubing
\(4=1+3\) successively. Hence every target congruent to
\(y_{t_0}\bmod 3^J\) is attained modulo any prescribed \(3^m\).
When choosing the input precision one adds enough trits to clear
the fixed denominators of P.

Choose e with \(2^e y_{t_0}\equiv-D\pmod{3^J}\).
We have proved that \(2^e y_t+D\) is divisible by arbitrary powers
of three for suitable t, with e held fixed. This is the only place
in the arithmetic argument where the form of the family matters.

## Contradiction

For arbitrarily large m write
\[
               2^e y_t+D=B^{m+H}v,\qquad
                  x=A^m B^H v-D
\]
with fixed H sufficiently large, so every branch parameter is above
the fixed cutoff and \(v\ge1\). Then x is a unit since \(3\mid B\)
and \(3\nmid D\). Also \(x\le y_t\) eventually, since
\(B/A>1\). Applying the second inequality m times and the first e
times gives
\[
                V(x)\ge V(y_t)+m-eL .
\]
This contradicts the bounded excess. The calculation works with
\(A=1\) as well by choosing H large. It applies to nonnegative ranks
with the stated additive score structure. For instance the rank
that counts all remaining steps of a terminating orbit would have
very strong descent, but no such grammar representation is supplied
by this argument.
