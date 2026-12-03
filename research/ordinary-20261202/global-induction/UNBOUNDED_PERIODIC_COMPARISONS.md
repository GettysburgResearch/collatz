# Arbitrarily long repeated comparison words still reach only finitely many convergent crests

**Proposed written theorem using nondegenerate S-unit finiteness.** Use the ordinary positive shortcut map \(T(2z)=z,\ T(2z+1)=3z+2\). Fix finitely many families \(x_r(n)=a_r3^n+b_r>0\), where \(n\ge0,\ a_r>0,\ b_r\) are integers. Fix a finite dictionary of nonempty parity words and a positive integer \(R\). Join two family members if their forward paths meet, at possibly different clocks, and each path up to the meeting is a concatenation of at most \(R\) factors \(W^k\), where \(W\) is any dictionary word and \(k\ge0\) is arbitrary.

**The comparison graph component of every vertex that reaches 1 is finite.** This allows infinitely many possible words per edge, arbitrarily many odd departures, arbitrarily many even departures, and arbitrary chains that visit larger exponents. Allowing a partial final copy of a word leads to the same conclusion by adding its prefixes to the finite dictionary and increasing \(R\) by one.

In particular, starting from finitely many known convergent Mersenne crests \(3^n-1\), comparisons of this kind cannot certify infinitely many further exponents. Those exponents already occur in the first layer of a putative proof of \(C(q)\Rightarrow C(3q)\) by induction on the length of a convergence certificate. This extends the [bounded-odd-step graph theorem and rank-one reduction](BOUNDED_ODD_COMPARISONS.md). For example, the physical word \(110\) repeats \(k\) times from \(2^{3k}-5>0\) and ends at \(9^k-5\), by lifting the signed cycle from \(-5\). Such a factor contains \(2k\) odd departures.

## A bounded number of terms for each arm, with different bounds on their powers of three

For a fixed word of length \(\ell>0\), with \(u\) odd departures and offset \(A\), write its formal endpoint \((3^u x+A)/2^\ell\). After \(k\) repetitions its offset in this numerator convention is
\[
     \frac{A}{3^u-2^\ell}(3^{ku}-2^{k\ell}).
\]
The denominator is nonzero by unique factorization, including for an all-even word. On composing successive factors, a term from the current factor is multiplied by \(2\) to the power of the total preceding length and by \(3\) to the power of the total following odd count. If the full path uses \(p\) odd departures in \(i\) clocks, it therefore has
\[
  2^iT^i(x_r(n))=a_r3^{n+p}
          +\sum c\,2^k3^h,\qquad 0\le h\le p.
\]
There are at most \(2R+1\) correction terms, including the shifted constant \(b_r3^p\). The nonzero rational coefficients \(c\) come from a fixed finite set. Retain separate terms if their values happen to coincide.

A meeting with \(x_s(m)\) at clock \(j\) with \(q\) odd departures gives a vanishing sum after clearing the powers-of-two denominators. The distinguished terms are \(L=2^j a_r3^{n+p}\) and \(-M=-2^i a_s3^{m+q}\). The left corrections retain \(h\le p\) and the right ones have \(h\le q\). All terms are S-units in one fixed finitely generated rational group. Partition the terms into minimal nonempty vanishing subsums. Their arities are bounded. The ratios of any two terms in one subsum belong to a fixed finite set, by normalization and the nondegenerate S-unit equation theorem, treating two-term subsums directly. In particular, the absolute difference of their 3-adic valuations is bounded by a uniform constant. Include the valuations of all fixed coefficients in this constant \(C\). [Evertse, Schlickewei and Schmidt, Theorem 1.1](https://annals.math.princeton.edu/2002/155-3/p04)

Suppose \(n,m>C\), increasing \(C\) if necessary. The subsum containing \(L\) cannot contain a correction from its own arm, since their valuations differ by at least \(n-O(1)\). The same restriction applies to \(M\) on the right. If the two distinguished terms are in the same subsum it contains no correction from either side, hence \(L=M\). If they are in different subsums, each must have a correction from the opposite arm. The upper bounds on the powers of three then give simultaneously
\[
                   n+p\le q+C,\qquad m+q\le p+C,
\]
which contradict \(n+m>2C\). Thus every comparison between sufficiently high exponents matches the two leading terms exactly.

## A bounded exponent cannot provide infinitely many exceptional contacts

For a fixed positive integer \(x\), the set of physical endpoints reachable with at most \(R\) powered dictionary words is finite. For one word \(W\) there are only finitely many repeat counts unless \(x\) follows \(W\) forever. In that case \(x\) and \(T^{|W|}x\) have identical infinite parity sequences, so they are equal. Indeed, two integer inputs with identical first \(t\) parities differ by a multiple of \(2^t\), by subtracting the two endpoint formulas. All repeat counts then give the same endpoint. A finite union over possible first words, followed by induction on the remaining number of factors, proves finiteness.

For a fixed positive endpoint \(z\) apply the same S-unit argument to one path ending at \(z\). Its right-hand side has just the term \(2^j z\), with bounded 3-adic valuation. The distinguished left term must share a subsum either with that term or with a correction of exponent at most \(q\), where \(q\) is this path's odd count. Comparing valuations bounds the starting exponent. Consequently the finitely many vertices with exponent at most \(C\) have only finitely many neighbors. Together with the high-exponent argument, this proves that only finitely many vertex pairs admit a comparison with unequal leading terms.

For a comparison with equal leading terms the proof of the bounded-odd theorem applies without a clock or odd-count restriction. The preserved integer on every convergent edge is \(E(x_r(n))+2(n+v_3(a_r))+v_2(a_r)\), where \(E\) is twice the odd count minus elapsed time to 1. It is at least \((2-\log_2 3)n-O(1)\); each of its levels is finite. Only finitely many exceptional edges allow a change of level. This proves the stated finite-component theorem. [Invariant and proof of its bound](BOUNDED_ODD_COMPARISONS.md#balanced-links-preserve-a-quantity-that-grows-on-every-convergent-family)

## The same obstruction includes the complete Mersenne ascents and their known antecedents

The comparison may use intermediate vertices of the more general form
\[
          X=a_r2^u3^v+b_r,\qquad u,v\ge0,\quad X\in\mathbb N_{>0}.
\]
Here the list \((a_r,b_r)\) is finite, \(a_r>0\), and odd denominators are allowed. Assume each signed pilot \(b_r\) has an eventually periodic shortcut trajectory. Parity on these rationals is the residue modulo two. This hypothesis is verified directly for \(0,1,-1,-5,-1/3\), among others. If the allowed words on a comparison edge still have bounded powered-factor complexity as above, any family of known convergent seeds whose normalized vertices form a finite set can certify only finitely many Mersenne exponents by these comparisons.

For the proof, the original pure-power theorem also holds for rational \(a_r,b_r\) upon retaining only positive integer members. All coefficient lists in the S-unit proof remain finite rational lists; \(v_2(a_r),v_3(a_r)\) and the leading-term comparison still give exactly the same invariant. All physical trajectories in that argument start at positive integers.

Write \(p_i(b)\) for the number of signed odd departures before clock \(i\). Since \(X-b_r\) is a multiple of \(2^u\) amongst odd-denominator rationals, the two paths share their first \(u\) parities. Subtraction of the two ordinary branch formulas gives the *actual positive integer*
\[
            T^uX=a_r3^{v+p_u(b_r)}+T^u b_r.
\]
Use this as the normalized vertex. The possible terminal offsets \(T^u b_r\) form a finite set. Each of these initial words and any of its contiguous segments decomposes into boundedly many powered factors from a fixed finite enlarged dictionary, using the preperiod, the periodic block, and the possible partial copies.

Suppose two original paths meet at clocks \(i,j\), and their normalization dates are \(u,u'\). Append \(\max(0,u-i,u'-j)\) common ordinary steps. When this number is positive, the appended word is a segment of the known pre-normalization word on a side attaining the maximum. On both paths remove the portion before their own normalization dates. The two remainders give an actual comparison of the normalized vertices. Each remainder is a suffix of a bounded-factor word, which adds at most one partial dictionary word at the cut. Thus one fixed enlarged dictionary and factor bound works for every normalized edge, independently of the exponents, clocks and locations of the meetings. Projecting a full comparison chain gives a chain in the pure ternary graph.

For \(X=2^e-1\) the pilot is the fixed signed point \(-1\), so the normalized vertex is \(3^e-1\). These vertices are distinct and the accessible convergent normalized set is finite. In particular one may visit **any** intermediate \(2^u3^v-1\) on any Mersenne ascent. One can also use **all** known first-layer antecedents \((2^{2k}-1)/3\) as seeds at once: their pilot \(-1/3\) takes one odd step to zero, so every one normalizes to the single ordinary vertex 1. Adding all powers of two as seeds likewise adds just the normalized value 1. In contrast to the pure ternary statement, the expanded graph itself can have infinite seed components, because simple dyadic lifts can share a normalized vertex. It is the finiteness of the accessible Mersenne exponents that survives.

## Consequence for a finite-state certificate search

Suppose a fixed finite automaton accepts the words allowed on an arm. If the number of distinct accepted words through length \(t\) is subexponential in \(t\), the same finite-component conclusion holds. To see this, determinize the automaton and retain only states reachable from the initial state and able to reach an accepting state. If a strongly connected component has two internal exits at one state, their labels differ. Complete them to two loops and repeat each loop separately to the same positive length. Arbitrary concatenations of those two choices give exponentially many distinct accepted words after a fixed entry and exit. Thus every component is a directed simple cycle or a singleton without a loop. An accepting path visits each component at most once, doing a number of whole turns plus one of finitely many remainders before exiting. The finite automaton therefore supplies a fixed finite dictionary and a uniform bound on the number of powered factors. A regular search language supporting certification of infinitely many crests from finitely many seeds must have exponential word growth. Exponential growth alone supplies no merger.

Consequently even allowing unlimited repetition of a finite collection of ordinary patterns cannot complete this induction with a bounded number of factors on every comparison. The proof gives no control when the number of successive factors grows, the dictionary grows, or the induction uses intermediate ordinary points from outside the stated power families. [Exact finite checks of the repeated-word expansion and positive controls](check_periodic_comparisons.py)
