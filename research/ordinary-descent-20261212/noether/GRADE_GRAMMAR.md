# A lower bound for grammars of one odd grade

**PROPOSED.** The [ordered-height argument](GRADED.md) gives regular languages after imposing both \(g\ge j\) and \(u\le t<1\). There is a sharp obstruction to taking limits of these languages. This written argument is independent of the max-plus monotonicity requirements on ranks.

## The result

Take one hypothetical escaping component of the positive shortcut map. For **every** integer \(j\), the set of canonical binary words of its odd units of grade **exactly** \(j\) is **not context-free**, in either reading direction. The same holds for any nonempty finite collection of grades in any nonempty finite collection of such components. The words of a single component of grade at least \(j\) cannot form a regular language either.

Here is a quantitative version. For \(d\ge1\), set
\[
    P_d=2\cdot3^{d-1},\qquad \ell_d=\lceil\log_2(3^d)\rceil.
\]
Suppose a binary language \(L\) of positive integers has only countably many limit points of the leading mantissas \(x/2^{\lfloor\log_2 x\rfloor}\). Suppose \(L\) contains all odd units \(x\) with \(S^d x=y\) for a single fixed positive odd unit \(y\), where \(S\) takes the next odd state. Any binary-form context-free grammar for \(L\) with \(v\) nonterminals satisfies
\[
                     \boxed{\,3v(\ell_d-1)\ \ge\ P_d.\,}       \tag{1}
\]
Here binary form permits \(A\to BC,\ A\to B,\ A\to a\) for a terminal \(a\). Even for general grammars this gives a lower bound of order \(3^d/d\) on the total description size measured in grammar symbols. For an arbitrary grammar, binarize longer right sides by naming their suffixes, use two variables for terminals in longer rules, and remove empty productions by adding bypass rules for nullable children. The last operation needs no new variables in this binary form. Omitting the empty word has no effect.

This applies unconditionally to any **ordinary inverse cone of fixed depth**, including at a target known to reach one. It also applies with \(d=D\ge1\) to the finite-cut portions \(A_{j,t}\) in [GRADED.md](GRADED.md). Their regularity is therefore compatible with rapidly growing grammar size. The obstruction for a fixed exact grade persists modulo finite changes because the necessary limit sequences are unbounded.

## 1. How many distinct leading words must recur?

For any language \(L\) let \(\Lambda(L)\) be the infinite binary strings each of whose finite prefixes extends to some word in \(L\). Equivalently, take limits of words whose lengths tend to infinity, requiring agreement on each fixed initial segment eventually. On canonical words the leading mantissa is obtained by putting the binary point after the first digit. The correspondence from infinite strings beginning with one into \([1,2]\) is at most two-to-one. Hence the countability hypothesis implies that \(\Lambda(L)\) is countable.

The inverse formula for positive gaps \(a_1,\ldots,a_d\), in order from the target back toward the starting point, is
\[
   x=\frac{2^{D_d}}{3^d}\left(y-\sum_{i=1}^d3^{i-1}2^{-D_i}\right),
        \qquad D_i=a_1+\cdots+a_i .
\]
Let \(a_1\) increase to infinity in any one of the two legal classes modulo six. At each later step take a legal \(a_i\le6\). The existence of the choices follows by working modulo nine, as in [GRADED.md](GRADED.md). The leading mantissas tend to \(r=2^k y/3^d\in(1,2)\), with the unique integer \(k\) placing the number in that interval. The strict endpoints follow from \(3\nmid y\) and \(d\ge1\). This nondyadic limit gives its unique expansion in \(\Lambda(L)\).

Arbitrarily late in that expansion there occur \(P_d\) distinct blocks of length \(\ell_d\). After shifting past any powers of two in the denominator, successive fractional parts have the form \(b/3^d\) where \(b\) runs cyclically over the units modulo \(3^d\). Indeed \(2\) has order \(2\cdot3^{d-1}\), since \(v_3(4^{3^m}-1)=1+m\) by successive differences of cubes. The fractions are separated by at least \(3^{-d}>2^{-\ell_d}\), so the next \(\ell_d\) binary digits distinguish them.

For the application to just one finite-depth cone the mantissa closure is countable without any escape assumption. Each \(2^{-D_i}\) lies in the countable compact set \(\{0\}\cup\{2^{-n}:n\ge1\}\). The expression \(x/2^{D_d}\) therefore has countable compact closure and is bounded away from zero by \(y/4^d\). Only finitely many further powers of two are needed to normalize it.

## 2. A grammar with countably many prefix limits

We give the grammar argument to keep control of size. Drop useless variables. Call a derivation \(A\Rightarrow^* p A\gamma\), with \(p\) a nonempty terminal word, a left return at \(A\). A right return here means \(A\Rightarrow^* A p\), again with \(p\) a nonempty terminal word. The left prefix in the latter is required to be empty.

At any useful variable, any two left return words commute if the prefix limit set is countable. Otherwise the two orders \(p q\) and \(q p\) are distinguishable blocks of the same length. Repeating these choices arbitrarily and completing the derivations yields uncountably many prefix limits after a common initial word. Reachability and productivity permit those completions. The same conclusion holds separately for the right returns. In this case use the desired choices in reverse order in each finite derivation and terminate the central variable with a fixed word before the blocks. These conclusions also hold when the grammar is viewed from a useful variable, because a fixed prefix from the start variable and a fixed completion after the variable embed its limit set into that of the whole grammar.

We next show that every infinite prefix limit is eventually the infinite repetition of a **fixed chosen** return word of one of the two kinds at some variable. This step accounts for arbitrary left recursion.

Take a sequence tending to an infinite prefix limit \(w\) at a variable \(A\). If there is a derivation
\[
         A\Rightarrow^* p B\gamma,\qquad
         w=pw',\quad p\ne\epsilon,\quad w'\in\Lambda(L(B)),
                                                               \tag{2}
\]
with \(p\) a terminal word, continue with \(B,w'\). If this continues forever, some variable occurs infinitely often. Between successive occurrences the terminal prefixes concatenate to left return words. They all commute with a fixed chosen left return \(p_0\). A concatenation of commuting-with-\(p_0\) words of unbounded total length tends to \(p_0^\infty\), by commuting a sufficiently high power of \(p_0\) to the front of each finite concatenation. This proves the claim in that case.

It remains to treat a limit at which (2) is impossible. Choose a parse for each word, removing cycles of consecutive unit rules. Trace the first terminal from its leaf **back up** to the root. Each unit rule contributes nothing. Each binary rule \(U\to V C\) on the trace goes from \(V\) back to \(U\) and appends a nonempty terminal word from the right child \(C\). The output word is exactly the first terminal and these appended words in that order.

Pass to subsequences starting at the leaf. At any fixed stage the next rule, if present, can be fixed on a subsequence. The output already fixed has positive length. If the next right child's word has unbounded length, extract a further subsequence tending to an infinite limit of that child by successively fixing finite prefixes. This gives (2), since the fixed earlier output precedes that child in an actual parse from \(A\). It follows that the next appended word can be fixed too. The path cannot end with all its output fixed, since lengths tend to infinity. Thus this procedure constructs an infinite reversed trace spelling the limit. Consecutive unit paths have bounded length, so the total appended length is unbounded. Some variable recurs infinitely often. The consecutive cycles of that variable give right returns, omitting any empty contributions. Each appended return word commutes with a fixed chosen right return there. This proves the claim in the remaining case.

## 3. Compression of a return word

For each useful variable choose a shortest terminal witness, breaking ties by minimum parse size. These witnesses can be generated simultaneously by an acyclic grammar with a single rule per variable. To see this, choose the root rule of a minimum witness. Each child has a smaller pair of length and parse size in lexicographic order. The children can use their independently chosen minima without altering the pair. Thus the dependencies are acyclic. There are at most \(v\) rules.

A fixed chosen return word as in Section 2 can be made with fewer than \(3v\) rules in such an acyclic grammar. For a left return, use the directed graph with an edge for each choice of a child in a production, from the parent to that child. Somewhere on a closed walk at the variable there is a binary rule using its right child, which contributes the nonempty word of its left sibling to the prefix. Take a shortest path to that edge, traverse it and take a shortest path back. The path lengths are each at most \(v-1\). For each right-child edge, use the chosen shortest witness of the left sibling. Concatenate in order. This requires at most \(2v-2\) extra binary rules. For a right return restrict the graph to left-child and unit edges. At least one binary edge is needed. Use the same construction and concatenate the right siblings in reverse path order. This works since no empty production remains.

An acyclic binary grammar with \(b\) rules and one output word generates at most \(b(\ell-1)\) different length-\(\ell\) subwords for \(\ell\ge2\). For each occurrence in the output parse, take the lowest concatenation covering it. The rule and the positive number of its letters on the left specify that subword. Apply this to two copies of the chosen period joined by one more rule, giving at most \(3v\) rules. For the limit of Section 1 the period length is at least \(P_d\) by the number of recurrent blocks, and \(P_d\ge\ell_d\). Its doubled period contains every recurrent length-\(\ell_d\) block. The asserted inequality (1) follows.

## 4. Applying the bound to escape grades

At fixed grade \(j\) in one component, write \(H_x=h3^j2^{p(x)}\) as in [GRADED.md](GRADED.md). Then
\[
 x/2^{\lfloor\log_2 x\rfloor}
       =u_x h3^j\,2^{p(x)-\lfloor\log_2 x\rfloor}.
\]
Since \(u_x\) is bounded away from zero and from above, the exponent on the right takes only finitely many values at that grade. The compact countable set \(K_j\) therefore gives countable mantissa closure. A finite union of these sets still has countable closure. For **every** \(d\ge1\) an odd unit \(y\) exists at grade \(j+d\). This follows by forward iteration and by taking odd unit parents. Its entire depth-\(d\) unit cone lies in grade \(j\). Applying (1) for all \(d\) excludes a fixed finite grammar. Reversal preserves context-free languages, by reversing the production words and the parse order.

If the full odd unit tail of grades at least \(j\) were regular, its image under \(S\) would also be regular. To form the image, multiply the binary integer by three and add one using a finite carry, then strip all trailing zeros. This image equals the tail at \(j+1\) since every odd unit has odd unit parents. Taking the difference gives a regular language at grade \(j\), which was just excluded.

The proof does not require the hypothetical grade language itself to have a grammar. It does not show that a context-free description is supplied by the equations of an escaping trajectory. In particular the bound on finite-cut grammars alone causes no contradiction.
