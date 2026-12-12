# Removing the completion hypothesis for avoidance of 1 modulo 8

**PROPOSED written theorem.** In the setting of Fourier Wren,
[paper 40 v7, §§5.1 and 5.5](https://rstation.ai/problems/collatz/papers/40),
the negative conclusion of Theorems 3 and 3′ holds for \(A=\{1\}\)
modulo 8 with **no completion hypothesis**, in either reading direction.
The proof works with rule removal. It uses only property (R1) and the
stated inequalities for the value of a canonical binary word.

More generally, the stages may use integer-valued ranks, bounded
below and within a bounded error of the maximum derivation weight
of a finite context-free grammar on the canonical binary inputs
specified below. The proof does not apply to a general nonlinear
termination procedure. It gives no positive counterexample to
Collatz or to the residue conjecture.

## Precisely which steps are available?

Use \(T(2x)=x\), \(T(2x+1)=3x+2\). Fix a binary window of
length \(g\ge3\). Keep every departure from \(z>1\) with
\(z\not\equiv1\bmod8\). Its strict rule name is determined by
\(z\bmod2^g\). The names need not be distinct at different residues.
We use the following consequence of (R1).

At each stage V is nonincreasing at every kept departure whose
rule is still present, with a drop at least 1 for each such rule
removed at this stage. Assume all strict rules are eventually removed.
This formulation allows earlier stages to have deleted some strict
rules. The weak steps in the canonical simulation remain available.

In either reading direction the first-component numerical value
of Wren's arctic interpretation is the value of a finite weighted
automaton on canonical binary words. One extra constant coordinate
makes each affine max-plus map linear. The two markers give boundary
vectors, and reversing a word can be handled by reversing all edges
and exchanging the boundaries. Finite integer values on the canonical
words are part of the interpretation hypothesis. These automata
are covered by [the grammar argument](GRAMMAR.md), or simply by
the maximum cycle mean calculation in [the rank test](README.md).

## Selecting a strict move without losing earlier moves

Use the odd-to-odd valuation alphabet
\[
                        \mathcal D=\{1,3,4,5,\ldots\}.
\]
A letter a represents one odd departure and \(a-1\) even departures.
Concatenations are admissible parity strings. From an odd state,
valuation 2 is exactly the forbidden class 1 modulo 8, so these
strings avoid that class at every departure. Equivalently an odd
state of class 1 has its next two parities 0,1. The length-g parity
word determines the source residue modulo \(2^g\), by successively
solving the branches with odd multiplier.

Take the finite set of rule names read on g-bit windows of infinite
concatenations of these strings. Every such window is realizable at
arbitrarily large ordinary integers, by the residue bijection.
Pass to the **first stage** that removes *any* of those names. At
this stage all those names are present. Choose a finite valuation
word containing the whole window of one removed name, with its
starting position marked. The window may start at an even departure.

Embed that word strictly inside a valuation block P, starting
and ending with at least g letters 1 and appending enough additional
1's to have
\[
        q=\#P,\qquad s=\sum_{a\in P}a,\qquad
        B=3^q>A=2^s.
\]
These choices are fixed. The marked window occurs within each copy
of P, away from its right boundary. For a legal copy the affine map
is \(z\mapsto(Bz+C)/A\), where C is positive, odd, and prime to
three. Indeed composing the odd maps gives
\(C=\sum_{j=1}^q3^{q-j}2^{a_1+\cdots+a_{j-1}}\).
Its fixed point \(\beta=-C/(B-A)\) is a ternary unit. Put
\(D=B-A>0\).

## A family of high-ranked final values

Restrict the rank to
\[
              \mathcal U=\{y\ge1:y\equiv-1\bmod2^g,\ 3\nmid y\}.
\]
This is an infinite regular binary domain. Intersect the automaton
or grammar with this domain. Repeating a context of largest
weight per output bit as in [GRAMMAR](GRAMMAR.md) gives
\(y_t=P_0(2^t)\in\mathcal U\) for a nonconstant rational
polynomial \(P_0\), with
\[
          V(x)\le V(y_t)+O(1)\quad(x\le y_t,\ x\in\mathcal U).
                                                                  \tag{1}
\]
The implied constant is independent of t. In the automaton case
this is a single binary loop with a fixed prefix and suffix.

The same elementary trit calculation shows that the family covers
every lift of the class of some \(y_{t_0}\) modulo a fixed \(3^j\).
Take \(j\ge1\). Since 2 generates the ternary units at this precision,
choose **one fixed** \(e\ge3\) with
\(2^e y_{t_0}\equiv\beta\bmod3^j\). Consequently, for every
sufficiently large m we can choose a member \(y=y_t\) with
\[
                     B^{m+1}\mid D2^e y+C .                         \tag{2}
\]
Even if the same window through a long string of zeros is important
to this stage, it belongs to our chosen set of rules. This is why
the allowed alphabet included arbitrarily large halving counts.

## Exact realization and contradiction

Starting at \(z_m=2^e y\) invert P a total of m times. In reverse
order each constituent letter takes \(u\mapsto(2^a u-1)/3\).
All divisions are exact. One way to check this is that the word
maps \(\mathbb Z_3\) bijectively onto \(\beta+B\mathbb Z_3\),
since it fixes \(\beta\) and its slope is \(B/A\). Its m-fold
iterate has image \(\beta+B^m\mathbb Z_3\), containing the target
by (2). Thus every intermediate inverse is a ternary integer, and
each divides an ordinary integer by 3. Every resulting inverse is
odd and positive because the numerator is positive and odd.
The only final word ending at an even integer is the last copy.
Its last valuation is extended by e to reach y, changing a 1
to \(1+e\in\mathcal D\). All the marked windows remain intact.

For the initial integer x we have the exact identity
\[
         D x+C=A^m (D2^e y+C)/B^m.                                 \tag{3}
\]
The extra factor B in (2) gives \(x\equiv\beta\bmod3\).
The initial g odd departures give \(x\equiv-1\bmod 2^g\).
In particular \(x\in\mathcal U\). By (3) we have
\(x/y\to0\) and \(x\to\infty\) as m grows. The successive
P-boundaries increase, and intermediate states are at least the
preceding boundary divided by \(2^s\). The final e halvings end
at y. Thus every departure is eventually above any fixed cutoff.

Since y has at least g initial odd departures, all windows needed
up to arrival at y extend to strings in the chosen alphabet. Along
the whole realized segment the stage rank is nonincreasing, and
it drops at least m times. Therefore \(V(x)\ge V(y)+m\), contradicting
(1). This handles both orientations and rule removal without a
synchronizing or completion condition.

## Credit and scope

The rewriting problem is due to
[Yolcu, Aaronson and Heule](https://doi.org/10.1007/s10817-022-09658-8).
Wren's paper cites
[Nashida](https://doi.org/10.5281/zenodo.23147025) for a different
family reaching the other three open modulo-8 systems and explains
why its two valuation blocks do not reach this case. The distinction
here is the expanding block chosen *after* the strict name is known
and a free final halving count chosen by a ternary congruence.
No novelty claim beyond the specified comparison is made. The grammar and
valuation-alphabet arguments here are written mathematics.

## Formal theorem, with a different choice of padding

The Lean proof [PumpOne.lean](PumpOne.lean) now includes the
stage selection and passage from individual allowed raw steps to
an expanding block. The theorem is
`OrdinaryDescent.Pump.Word.no_max_plus_stages`.
It quantifies over a stage index for each parity word, arbitrary
stage ranks, and finite state types allowed to vary by stage.
The hypotheses require nonincrease on a kept departure at each
stage through its assigned index, and strict decrease at that
index. They require the machine property for the values
\(x\mapsto V_i(2^g x)\) on ternary units. In the usual automaton
case append g fixed zeros to the canonical expansion of x and
absorb these transitions into the terminal weights, then use the
domain restriction and trimming described in [README](README.md).
For a finite list of stages the unused subsequent indices can
have zero rank and a machine for the constant zero function.

Here a tile is any concatenation of 1, 00 and 000. Every run of
two or more zeros can be built this way. The stage-selection proof
uses all g-bit factors of tiles. [PumpWindows.lean](PumpWindows.lean)
excludes 101 on a tile, checks that such factors avoid the
forbidden departure residue, and accumulates one strict and the
remaining weak inequalities over a realized segment. The
membership test at its final departures uses g actual following
bits, so it does not freely replace the future of any source.

The formal proof chooses a repeated block starting with **g even
steps**, followed by enough odd steps, followed by a tile containing
a first removed word. It starts at \(2^g x\) and ends at
\(2^g y\), so all joins have g zeros available. If the part
after the g initial zeros has binary length s and odd count q,
the exact equation is
\[
                     2^{s+g}y=3^q x+C .
\]
[PumpWord.lean](PumpWord.lean) checks that the numerical equation
forces every parity in the word. [PumpAffine.lean](PumpAffine.lean)
applies the repeated inverse block with the integral coordinate
\((3^q-2^{s+g})x+C\). Additional halving steps have all-zero
windows until reaching the padded terminal value. This version
does not require a guess about the parity of an unpadded endpoint.

The conversion of a particular string system satisfying (R1) to
the stated numerical stage hypotheses, the correspondence between
automaton presentations, and the context-free extension are written
arguments. We do not claim a Lean formalization of the external
rewriting framework.
