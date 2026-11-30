# A rational-base language detects escape from one prescribed integer

**Proposed written theorem and elementary finite controls.** Start at a specified positive integer \(n\), encoded in rational base \(3/2\). Allow the two formal moves \(J:z\mapsto(3z+1)/2\) and \(H:z\mapsto z/2\) independently of parity. Keep a path as long as its values have finite rational-base digit words over \(\{0,1,2\}\). These may represent nonintegers. Denote its prefix-closed drive language by \(L_n\), and let \(A_n(N)=|L_n\cap\{J,H\}^N|\). Then the following are equivalent.

1. The ordinary shortcut orbit of \(n\) eventually enters a cycle.
2. \(A_n(N)=O_n(N^{C_n})\) for some finite \(C_n\).
3. \(L_n\) is regular.
4. \(L_n\) is context-free.

In the escaping case \(A_n(N)/N^k\to\infty\) for every fixed \(k\). The unique infinite accepted drive with infinitely many \(H\) is always the genuine ordinary orbit. These are fixed-integer statements. Proving even context-freeness or polynomial growth for all \(n\) would exclude escape. The theorem allows nonstandard positive cycles. The final section gives an independent, cycle-sensitive stopping criterion.

**Prior project result.** PR222 already gives the identical three-state halver and reset, a \((9/5)^h\) upper budget on a noninteger, uniqueness of the honest infinitely-halving drive, the stopped relative-termination equivalence, and the finite carry code with erasure on each honest input. We use those as prior results and reproduce the local formulas to support the refinements. The additions here are the two-sided sharp logarithmic budget including every placement on the lower side, the exact attainable maximum and numerical-semigroup description, the regular/context-free/polynomial-growth classification, the generating series and the source-uniform obstruction. The six local Lean roots check the earlier carry kernel in this branch. [PR222, *A positive finite carry code in rational base \(3/2\)*](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/RATIONAL_BASE_CARRIES.md).

The accompanying PR222 finite-bridge note already proves the success criterion at a projected small positive source, the source-free scalar output identity, the real sufficient and necessary size tests (1), and an almost-complete native-prefix estimate. PR223 independently gives the same halver, including a sharper two-date extinction law for each honest high prefix. The radius tests and original-suffix erasure are not new here. [PR222, *Finite carry acceptance forces an almost complete native prefix*](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/FINITE_CHARGED_BRIDGES.md) · [PR223, *Rational-base halving and the disappearance of an earlier prefix*](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/arithmetic/RATIONAL_BASE_CARRY_FRONT.md).

The primary background is Akiyama–Frougny–Sakarovitch's rational-base finite-digit conversion, and Eliahou–Verger-Gaugry's shortcut map and question 20 asking for halving in this representation. The three-state table below is a specialization of carry arithmetic. The strengthened estimates and drive-language classification have the priority split just stated. [Akiyama, Frougny and Sakarovitch, *Powers of rationals modulo 1 and rational base number systems*](https://perso.telecom-paristech.fr/jsaka/PUB/Files/RBNS-abs.html) · [Eliahou and Verger-Gaugry, *Comptes Rendus Mathématique* 363 (2025), 329–336, Proposition 7 and question 20](https://doi.org/10.5802/crmath.662) · [Marsault, *On p/q-recognisable sets*, LMCS 17(3) (2021)](https://doi.org/10.46298/lmcs-17(3:12)2021).

## Finite rational words and the three carries

Put \(\beta=3/2\). Write digits least significant first throughout. A word \(a_0\ldots a_{L-1}\) represents \(V(a)=\tfrac12\sum a_i\beta^i\). Denote all these values by \(D\), with zero included and terminal zero padding ignored. Each finite representation is unique up to padding: its low digit is determined by \(a_0\equiv 2V(a)\bmod3\) in the dyadic rationals, after which one recovers the tail value \((2V(a)-a_0)/3\). Every nonnegative integer \(m\) has a finite word, since its successive tails are \(\lfloor2m/3\rfloor\).

\(J\) prepends the digit \(1\). To apply \(H\), start in state \(r=0\), read input digits least significant first, and output \(b\) while going to \(r'\). The table entries are \((b,r')\).

| \(r\) | input 0 | input 1 | input 2 |
|---|---|---|---|
| 0 | (0,0) | (2,1) | (1,0) |
| 1 | (2,2) | (1,1) | (0,0) |
| 2 | (1,2) | (0,1) | (2,2) |

The rule is \(b\equiv-r-a\bmod3,\ 3r'=2r-a+2b\). Summing \(a-2b=2r-3r'\) with weights \(\beta^i/2\) telescopes. Terminal state zero gives \(V(b)=V(a)/2\). From either nonzero terminal state, zero padding eventually enters state 2 forever, emitting 1 forever. Uniqueness of low digits therefore prevents any finite representation of \(V(a)/2\) in that case (the reconstructed tail of the putative output after the original word would be \(-r/2\), hence negative). This is a promised even-integer halver. On arbitrary finite inputs its finite output may itself represent a noninteger.

For a positive dyadic \(z\) of reduced denominator \(2^s,\ s\ge1\), the two elementary tests are
\[
 z\in D\ \Longrightarrow\ z\ge\tfrac12\beta^{s-1},\qquad
 z\ge 2(\beta^s-1)\ \Longrightarrow\ z\in D.                 \tag{1}
\]
The first follows because word length is at least \(s\) and its high digit is at least one. For the second, extract \(s\) low digits as above. The remaining value is an integer, since each step cancels one power of two in the denominator and ternary integrality is preserved. Iterating \(z'\ge(2z-2)/3\) bounds it below by \((z+2)\beta^{-s}-2\ge0\). Encode that integer and attach the \(s\) recovered digits.

## A sharp uniform budget after the first incorrect parity choice

From a true ordinary state \(x>0\), exactly one move stays integral. The other gives a positive half-integer \(z_0\in D\): this follows from (1) when \(z_0\ge1\), and \(1/2\) is the one-letter word \(1\). More generally start from any representable noninteger of reduced denominator \(2^s\). At subsequent date \(i\), either move gives exact reduced denominator \(2^{s+i}\), because the numerator remains odd upon multiplying the update by that new denominator. Let \(u_i=z_i+1\) and let \(h\) count occurrences of \(H\) in a proposed finite drive after the chosen starting point.

* Every drive satisfying \(3^h\le z_0/(2\beta^s)\) is admissible, with arbitrary positions and number of \(J\)'s. Both steps give \(z_{i+1}\ge\beta z_i/3^{1_H}\). Apply (1) to every prefix.
* Every admissible drive satisfies \(3^h\le 2e^6(z_0+1)\beta^{1-s}\). Indeed \(J\) sends \(u\) to \(\beta u\), while \(H\) sends \(u\) to \(\beta u(1+1/u)/3\). By (1) the sum of the \(1/u_i\) through all surviving prefixes is at most \(2\beta^{1-s}\sum_{i\ge0}\beta^{-i}\le6\). Multiplying the exact updates and using the necessary lower bound (1) at the last value gives the claim.

For the first parity-wrong move at \(x\), one has \(s=1\) and \(x/2\le z_0\le(3x+1)/2\). Thus there is an absolute \(C\) such that every subsequent script with \(h\le\log_3(x+1)-C\) survives, and none with \(h>\log_3(x+1)+C\) survives. In particular the maximum number of possible subsequent \(H\)'s differs from \(\log_3(x+1)\) by \(O(1)\), including small \(x\). The lower bound holds with all \(H\)'s consecutive, or with any spacings whatsoever. An arbitrary number of \(J\)'s always survives.

Consequently the infinite accepted drives are the genuine orbit and at most countably many eventually all-\(J\) alternatives. The genuine orbit has infinitely many \(H\): otherwise a positive integer \(x\) would satisfy \(J^i(x)+1=\beta^i(x+1)\in\mathbb Z\) for all \(i\), forcing \(2^i\mid x+1\) for all \(i\).

## Exact maximum for every parity-wrong child

There is a sharper arithmetic existence test, which also describes every dyadic denominator. For each \(z\in D\) and integer \(h\ge0\),
\[
 \exists\ \hbox{admissible drive from \(z\) with exactly \(h\) halves}
 \quad\Longleftrightarrow\quad z\in\mathbb N_0+2^hD.                 \tag{4}
\]
For necessity, keep the original digit word as a distinguished high suffix, with zero padding allowed. Moves \(J\) insert low digits. Each half scan splits into a prefix of inserted digits followed by the current image of the original suffix. Write \(r_i\in\{0,1,2\}\) for the carry entering this suffix at the \(i\)-th half. The terminal carry is zero by finite representability. Applying the table balance to just the suffix, a suffix of relative value \(v\) becomes one of value \((v-r_i)/2\). Thus after \(h\) halves its value is \((z-m_w)/2^h\in D\), where
\[
                        m_w=\sum_{i=1}^h2^{i-1}r_i.
\]
In particular, along any surviving script from an integer \(n\), once \(2^{h-1}>n\) the original high suffix is all zeros and \(m_w=n\), since every positive member of \(D\) is at least \(1/2\). On the unique honest infinite drive, every later carry into that original suffix is zero.

For sufficiency, write \(z=m+2^h d\) with \(m\in\mathbb N_0,\ d\in D\). Use the ordinary orbit of this particular \(m\) until its \(h\)-th half, treating zero as fixed by \(H\). Every positive integer orbit has infinitely many halves by the divisibility proof above. At a prefix with \(j\) odd moves and \(k\le h\) halves, the actual value from \(z\) is its integer counterpart plus \(2^{h-k}\beta^j d\). All such values belong to \(D\): multiplying by \(\beta\) inserts a low zero and \(D\) is closed under addition. For the latter, add two words digitwise and carry every three units of a digit as two units at the next higher place. Beyond the last original digit the nonnegative carry decreases until it is a legal digit. This proves (4).

In particular for \(z=a/2,\ a\) positive odd, the maximum number of subsequent halves over all placements and numbers of \(J\)'s is **exactly**
\[
                              \lfloor\log_3 a\rfloor.                  \tag{5}
\]
For necessity in (4), \(d=(a-2m)/2^{h+1}\) has exact denominator \(2^{h+1}\); hence \(a-2m\ge3^h\) by (1). Conversely, for \(a\ge3^h\) take \(m=(a-3^h)/2\) and \(d=3^h/2^{h+1}\), represented by the single nonzero high digit 1 at index \(h\). At a parity-wrong child, \(a=x\) if the ordinary parent \(x\) is odd, and \(a=3x+1\) if \(x\) is even. Placing all halves consecutively need not attain the maximum: from \(11/2\) it gives only one; an interspersed script attains two. The earlier lower bound valid for *every* spacing is a separate property.

For a general denominator the finite numerical semigroup is \(S_s=\{a\in\mathbb N_0:a/2^s\in D\}=\langle 2^{s-1-i}3^i:0\le i<s\rangle\), for \(s\ge1\). Indeed the first \(s\) low digits give these generators, and the high remainder is an integer contributing a multiple of \(3^s\); the reverse inclusion follows from additive closure. Formula (4) gives \(h\) attainable from \(a/2^s\) precisely when \(a\in 2^s\mathbb N_0+3^h S_s\). To see this, \(2^{s+h}d\in S_{s+h}\). Its generators of index below \(h\) are multiples of \(2^s\); the others are \(3^h\) times the generators of \(S_s\). These familiar geometric numerical semigroups have published Apéry and Frobenius formulas; the drive reachability identification uses (4). [Kiers, O'Neill and Ponomarenko, *Numerical semigroups on compound sequences*](https://doi.org/10.1080/00927872.2015.1087013).

## Polynomial growth, regularity, and context-freeness

If the prescribed orbit is bounded, there is a uniform upper bound \(M_n\) on \(H\)'s after the first incorrect move. Its location has \(N\) possible dates, and the rest of the drive has at most \(M_n\) positions for \(H\). Thus \(A_n(N)=O_n((N+1)^{M_n+1})\). On an escape, choose a fixed date whose genuine value is large enough that every wrong continuation with \(k+1\) further \(H\)'s survives. At each total length \(N\) these contribute \(\binom{N-O_{n,k}(1)}{k+1}\) words. This proves both growth directions.

For any fixed seed word and bound \(M\), its admissible continuations restricted to at most \(M\) moves \(H\) form a regular language. For a word with \(k\le M\) such moves, write its runs as \(J^{a_0}H J^{a_1}\cdots H J^{a_k}\). Capping each run at \(M\) leaves its acceptance unchanged (when \(M=0\), every all-\(J\) drive survives). To see this, compare two working strings \(p\,1^a\,q\) and \(p\,1^{a'}\,q\) with \(a,a'\) at least the number \(m\ge1\) of remaining halves. Any further \(J\) merely changes their common prefix. At a half, the two carries reach the run in the same state, the first digit 1 gives the same output and sets the carry to 1, and each remaining 1 emits 1 with that carry unchanged. Thus the suffix \(q\) is processed identically, including terminal success or failure. A successful result again has the same form, with run lengths \(a-1,a'-1\). Terminal padding can be kept throughout since the successful terminal state fixes zeros. Induct on the remaining halves. Inserting a run \(J^{a_i}\) creates exactly such a block at the low end, so all cappings follow. A finite list of accepted capped tuples describes the language by regular expressions. In fact each capped-tuple language is star-free.

If the genuine orbit is eventually cyclic, the words which follow it up to a specified ordinary state on it form a regular set. At each of its finitely many states, append the one parity-wrong letter and the regular bounded-half language from that resulting half-integer. Add all honest prefixes. The finite union is the full language. This proves (1) implies (3); (3) implies (4) by definition. A single application of the three-state halver scans the entire stored word. Chaining unboundedly many scans does not by itself give a one-stack pushdown recognizer. Indeed the full language of integer representations in this rational base is non-context-free in the cited rational-base work; our fixed-seed drive language is a different object.

Suppose \(L_n\) is context-free. Use a trimmed Greibach-normal grammar for its positive-length words. Every derivation step in leftmost order reads exactly one letter, and every remaining nonterminal is productive. Its infinite leftmost derivations read precisely the infinite words in the adherence of \(L_n\): one implication extends every finite derivation to a terminal word, the other extracts a consistent infinite derivation by the finitely branching tree lemma from derivations of arbitrarily long prescribed prefixes. Thus a real-time nondeterministic pushdown automaton recognizes these infinite drives with every state accepting under the Büchi condition. Require also infinitely many input \(H\)'s by one extra finite-state Büchi test.

For completeness, any nonempty Büchi pushdown language has an ultimately periodic member in this setting. In an accepting run choose infinitely many positions at which the stack will never later be shorter (take successive suffix minima, whose occurrences go arbitrarily far). Among them one finite-state and top-symbol pair recurs infinitely. Choose two such positions bracketing a visit to an accepting state. Between them the stack below the first top is untouched, and the second configuration has the same state and top. The finite interval can therefore be repeated indefinitely on the resulting lower stack, preserving the Büchi visit and reading a nonempty input word each time. By uniqueness of the drive with infinitely many \(H\), the genuine drive is ultimately periodic.

Two nonnegative integers sharing \(k\) consecutive shortcut choices starting at their own date zero agree modulo \(2^k\): under matching branches their difference is multiplied by \(3^{\#J}/2^k\), and the endpoints are integral. Compare two phases separated by the eventual parity period. Agreement for all \(k\) implies equality of the ordinary states. This proves (4) implies (1).

Equivalently one may use the classical omega-Kleene characterization. The pushdown pumping argument above avoids requiring it as an analytic input. [Cohen and Gold, *Theory of omega-languages I*](https://doi.org/10.1016/S0022-0000(77)80004-4).

## A generating series recovers the exponential growth rate

Let \(x_t=T^t(n)\) be the genuine values. For every \(1/2<z<1\) one has, including possible infinity,
\[
 \sum_{N\ge0} A_n(N)z^N
 \asymp_z \sum_{t\ge0}z^t(x_t+1)^{\log_3(z/(1-z))}.          \tag{2}
\]
Indeed decompose a drive by the date of its first parity-wrong choice, plus one honest prefix at every length. For a suffix with exactly \(h\) half moves the sum of weights of all unconstrained scripts is \(z^h/(1-z)^{h+1}\). By the two uniform budget bounds, the full admissible tail is between the geometric partial sums with cutoffs \(\log_3(x_t+1)\pm O(1)\); the all-\(J\) tails supply a uniform lower bound at small cutoffs. The ratio \(z/(1-z)>1\) gives (2).

Put \(b=\limsup_{t\to\infty}\log(x_t+1)/(t\log3)\), so \(0\le b\le\log_3(3/2)\). The exponential rate \(\lambda=\limsup_N A_n(N)^{1/N}\) is 1 if \(b=0\). For \(b>0\) it is the unique \(\lambda>1\) solving
\[
                         \lambda-1=\lambda^{-1/b}.
\]
This follows from the root test in (2), since the radius is between \(1/2\) and 1 and the contribution at the radius is unnecessary. Subexponential escape would have \(\lambda=1\), but remains exactly separated by the polynomial growth test.

## A uniform grammar already fails on starts that provably reach 1

Supply the source separately, in ordinary binary, followed by a separator and the drive. Even on the regular input pattern \(10^k\#JH^h,\ k\ge1\), the joint accepted language is not context-free. Each source is \(2^k\) and its first \(J\) is parity-wrong. By the two-sided budget bound, the largest possible \(h\) at each \(k\) is
\[
                         k\log_3 2+O(1).                              \tag{3}
\]
Prefix closure makes the fiber of eligible \(h\)'s an initial interval.

For a direct use of Parikh's theorem, project the letter counts onto \(k,h\). In any semilinear subset of \(\mathbb N^2\) with finite fibers, every nonzero period in a linear component has positive first coordinate (discard the zero vector). The asymptotic upper slope \(\limsup_{(k,h),\,k\to\infty} h/k\) is the largest of the finitely many rational period slopes, because nonnegative combinations give weighted averages and any one period may be repeated. Formula (3) gives the irrational slope \(\log_3 2\), a contradiction. All the individual sections used here are regular by the theorem, since powers of two reach 1. Consequently a single context-free machine taking both inputs cannot establish fixed-section regularity even for this family. The discovery of a separate grammar for each fixed initial word remains logically possible. [R. J. Parikh, *On context-free languages* (1966)](https://doi.org/10.1145/321356.321364).

## A stopping version that also sees cycles

Prune every path immediately on reaching the specific rational-base value 1, preserving the prefix ending there. The total number of \(H\)'s in accepted finite paths from \(n\) is bounded if and only if the ordinary orbit reaches 1. If it reaches 1, the true prefix has finite length and only finitely many possible first wrong sites, each with the uniform finite budget above. If it misses 1, its own surviving trajectory has infinitely many \(H\). A parity-wrong trajectory can never subsequently hit 1, since its dyadic denominator strictly increases. This exact stopping criterion leaves the uniform finite bound for each initial word open.

The finite carry table and numerical sample are checked in [check_rational_base_language.py](check_rational_base_language.py). The Std-only [RationalBaseDrive.lean](RationalBaseDrive.lean) compiles locally with Lean 4.36.0. Its six roots cover the reset letter, carry balance, telescoping on an arbitrary input word, exact value on success, overshoot on failure, and the prepending move. The reset needs no axioms; the other five use only propext, Classical.choice and Quot.sound. The infinite-language and semigroup results are written proofs. No grammar for all fixed \(n\) and no Collatz resolution are claimed.
