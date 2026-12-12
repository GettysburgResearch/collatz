# No bounded-error max-plus rank for odd paths avoiding 5 modulo 8

**PROPOSED written theorem.** Work only with odd positive integers.
Allow just the odd-to-odd moves
\[
        x\mapsto (3x+1)/2^a\qquad (a=1,2),
\]
where the result must be odd. Thus the excluded departures are
exactly 5 modulo 8. The theorem also works with any fixed finite set
of distinct positive a containing 1 and at least one other index
whose first inverse digit differs from that of 1 modulo 3, i.e. at
least one even a.

Let V be integer-valued and bounded below. Suppose on all odd inputs
it is within bounded distance of a signed-integer max-plus automaton
reading their binary representations. For fixed constants K and L the
following two conditions are incompatible.

* At every allowed departure from \(x\ge K\) with \(a=1\),
  the rank drops by at least one.
* On every other allowed departure from \(x\ge K\), the rank
  increases by at most L.

The even-step inequality used in [the first proof](README.md) is
absent. Instead we must arrange an allowed history in a thin set of
trit residues, which requires a second loop in the argument.

## Eligible residues and a stable set of states

Use the maps \(F_a(z)=(3z+1)/2^a\) on ternary integers. Let
\(R_j\) be the possible residues after j allowed moves, namely the
union over words of length j of
\(F_{a_1}\cdots F_{a_j}(\mathbb Z_3)\).
The leftmost letter is the last forward move. Each image is a
full residue class modulo \(3^j\). The sets are nested, and every
cylinder of the union admits two different refinements because
the residues of \(F_1\) and \(F_a\) for even a differ modulo 3.
All statements about these sets can be read at finite precision.

Intersect the automaton with the regular domain of canonical odd
words. A state is active at j when it occurs somewhere on an accepting
path spelling an integer in \(R_j\). These state sets are nested,
hence stabilize at some J. Run the maximum cycle mean calculation on
the graph induced by the stable state set. Every successful walk for
\(R_J\) lies inside that graph. There are arbitrarily long such
inputs, for example odd integers congruent to \(-1\bmod3^J\).
The last example follows from \(F_1(-1)=-1\).

Let c be the largest cycle mean. Deleting cycles leaves a bounded
simple path, so
\[
            V(x)\le c\,|x|_{\rm bits}+O(1)
                 \qquad(x\text{ odd},\ x\in R_J).
\]
Thus \(c\ge0\). Fix an optimal simple loop C and a vertex q of
that loop. An accepted path through q exists at every depth, by
activity and stabilization. We will choose a *fixed* such path,
possibly modifying a bounded prefix once, so that pumping C can
realize all the required target residues. All words it accepts
after insertion are still odd canonical representations. Inserting
a loop is allowed even if the new path has not yet been checked for
membership of its integer in \(R_J\).

## Opening a ball by a binary loop

For a path with a loop of length l and binary block value w,
insert that loop t times just after a prefix of value p, keeping
the suffix fixed. Include the leading one in p. We may take the
loop in the automaton reading only the tail after this one. If the
suffix length is f, consecutive resulting numbers differ by
\[
             2^f\big((2^l-1)p+w\big)\,2^{lt}.
\]
The parenthesis is positive. Varying through even t covers, at
every ternary precision, the whole class of the original word
modulo \(3^h\), where
\[
           h=v_3\big(((2^l-1)p+w)(1+2^l)\big).
\]
Indeed the successive differences on the even subsequence equal
a fixed number of valuation h times powers of \(4^l\). The
difference across a gap of \(3^k\) indices has valuation \(h+k\),
by summing three consecutive gaps and using
\(1+r+r^2\equiv3\bmod9\) for \(r\equiv1\bmod3\).
This gives all successive lifts. This is also the calculation of
[PumpLift.lean](PumpLift.lean).

Let N be the number of automaton states. Choose a fixed \(H\ge1\)
strictly bounding all those h for a prefix of at most N tail bits
and loops of length at most N. The suffix makes no contribution to h.
Take a path through q spelling a number in \(R_H\).
If the prefix before q has at most N tail bits, C already covers
the associated depth-H cylinder.

Otherwise some vertex repeats within the first N tail transitions,
giving a loop B before q. Inserting B an even number of times
can attain every lift of this depth-H cylinder. To ensure the
subsequent *optimal* loop has bounded opening precision, let
\(l,w\) refer to C and let p be the prefix value just before q
after adjusting B. If the suffix from q has length f and value b,
then the unpumped target is \(y=2^f p+b\). Of the two eligible
refinements modulo \(3^{H+1}\) choose one with
\[
                     (2^l-1)p+w\not\equiv0\pmod{3^{H+1+v_3(2^l-1)}}.
\]
Indeed the two prefixes determined by the refinements differ
with valuation exactly H, so at most one can fail this test,
regardless of the higher trits. Choose a continuation of this
refinement obtained by using only 1 for the deeper letters. Use B
once and for all, possibly many copies of it, so y agrees with
the continuation through depth
\(H+1+v_3(2^l-1)+v_3(1+2^l)\).
Then the opening precision of C is at most that depth, so C can
attain every further precision of this same continuation. This fixes
the path to and from q independently of the remaining precision.

In either case we now have a fixed admissible composition G of
length h' (which may be taken at least J by adding 1's at the
deep end) and a fixed accepted context for the optimal loop.
For every m the pumped number y can be chosen to satisfy
\[
                y\equiv G(-1)\pmod{3^{h'+m+J}}.
\]
Its pumped run gives \(V(y)\ge c\,|y|_{\rm bits}-O(1)\), uniformly
in m. The initial choice of B may have been expensive, but that
cost is fixed.

## Inverting the history on positive integers

Invert G on y in order by \(u\mapsto(2^a u-1)/3\).
Each required divisibility holds by the congruence, and each
result is odd and positive, since the numerator is positive and
odd. The result z is \(-1\bmod3^{m+J}\).
Now set \(x=2^m(z+1)/3^m-1\). This is odd for \(m\ge1\), is
in \(R_J\), and starts a run of m allowed moves with \(a=1\)
ending at z. It then reaches y by the fixed word G. All states
are arbitrarily large for large m, since \(z+1\ge3^{m+J}\)
and the final word has fixed length. Also \(x/y\to0\).
Consequently
\[
        V(y)+m-h'L\le V(x)\le c\,|x|_{\rm bits}+O(1)
                             \le V(y)+O(1),
\]
impossible. L may be enlarged to be nonnegative.

This argument does not use an infinite orbit avoiding 5. It uses
arbitrarily long *finite* segments with carefully chosen final
trits. The active-state argument and the two-loop selection are
written proofs. The one-loop arithmetic is checked separately.
