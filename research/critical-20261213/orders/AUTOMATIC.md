# Any automatic relation covering high trajectories has infinite paths

**PROPOSED theorem.** Use the shortcut Collatz map
$T(2u)=u,\ T(2u+1)=3u+2$ on positive integers. The proof uses
finite automata, arithmetic progressions and elementary Fourier
sums. No known convergence range is needed.

Fix **any** integer base $b\ge2$. Use canonical strings with no
leading zeros. A relation $R(x,y)$ is automatic here if a finite
automaton recognizes the two strings in parallel, padding the
shorter with a special symbol. Either align the least significant
digits or align the most significant digits. Reading the padded
pair backwards preserves regularity, so either reading direction
is allowed within either convention. Write $D_x=\{y:R(x,y)\}$.

Suppose that for every fixed $n\ge1$,
$$
               R(x,T^n x)\quad\text{outside a set of upper
                      natural density zero}.                      \tag{1}
$$
The exceptions may depend on $n$. Then for some $\eta>0$ all
but $O(X^{1-\eta})$ starts $x\le X$ begin an infinite chain
$$
                 x=x_0<x_1<x_2<\cdots,\qquad R(x_i,x_{i+1}).
$$
The chain is in the **proposed comparison**, with no assertion
that its edges are actual Collatz paths. Transitivity is unnecessary
in the theorem.

**Application.** No automatic transitive relation can be
well-founded in the direction $x\to y$ and contain
$(x,Tx)$ for every sufficiently large $x$. More generally the
edge test may even fail on a set of upper density zero. Indeed
the preimage under any fixed number of shortcuts of such a set
has upper density zero, since the forward map has bounded growth
and bounded multiplicity for a fixed time. Therefore transitivity
implies (1). This excludes automatic strict comparisons of
well-founded ranks, even when the ranks themselves are computed
by unrestricted means.

## 1. A regular set of full growth

Call a language large if its number of words of length $m$ divided
by $b^m$ has positive limsup. For a regular language over $b$ digits
the alternative is an $O((b-\epsilon)^m)$ count for some $\epsilon>0$.
Indeed use a complete deterministic automaton. A reachable closed
strongly connected component containing a final state suffices for
largeness. After reaching it, every free word can be completed to
acceptance in bounded additional length. If no such component
exists, from every state some bounded length word leads to a closed
component from which acceptance is impossible. In each block of
that bounded length one loses at least a fixed fraction of the
remaining words. For a fixed small language the set of all length-$k$
prefixes, or of all length-$k$ suffixes, of its words is also
$O((b-\epsilon')^k)$. The same counting argument applies on the
states reachable from the start and able to reach acceptance,
allowing any such state as start and end. All these assertions
are invariant under reversal.

**Residue lemma.** Let $S$ be a large regular set of canonical
base-$b$ strings viewed as positive integers. There are fixed
$d\ge0$, a residue $r\bmod 2^d$ and $\delta>0$ such that for
**every** $l\ge d$ and every lift $v\bmod2^l$ of $r$, arbitrarily
large $m$ satisfy
$$
  \#\{x\in S:b^{m-1}\le x<b^m,\ x\equiv v\bmod2^l\}
                     \ \ge\ \delta b^m/2^l.                       \tag{2}
$$
Only the witnessing lengths $m$ may depend on the finer residue.

Read the strings from the least significant end. For even $b$,
fix a low word of length $a$ entering a closed accepting component,
and let $r$ be its value modulo $2^d$ for $d=a\nu_2(b)$.
Choose $j\ge a$ with $2^l\mid b^j$. Among length-$j$ low words
extending the chosen low word exactly $b^{j-a}/2^{l-d}$ give the
desired lift. Indeed division by $2^d$ leaves an invertible odd
factor. Follow each by any $h$ digits and then a word of length
at most a fixed $K$ reaching acceptance. The resulting words
are distinct. Some length $m\in[j+h,j+h+K]$ works in (2), with
$\delta=2^d b^{-a-K}/(K+1)$, and $h$ is arbitrary.

For odd $b$, choose a block length $j$ with $b^j$ larger than the
number of states, and $d$ with $2^d>b^j$. For a character of
order $2^u$ with $u>d$, the normalized character sum over accepted
length-$m$ words tends to zero for each fixed character. To see
this, the normalized block matrix has entry from $i$ to $i'$
equal to the sum of the character values of the block integers
leading there, divided by $b^j$. Scale the character argument by
$b^a$ for a block beginning in position $a$. From any state two
distinct blocks end at the same state. Their phases differ since
the order exceeds $b^j$ and $b$ is odd. Every absolute row sum
is strictly below one, uniformly over the finitely many scalings
modulo $2^u$. Multiplying the block matrices and a final partial
block proves the claim. Now fix $r$ with a positive proportion
of all words accepted in that residue along a subsequence.
By Fourier inversion the accepted count in each fixed lift is
$2^{d-l}$ times that in $r$, up to $o(b^m)$, as all the remaining
characters have order greater than $2^d$. This gives (2).

## 2. The tails after the shorter input ends

Let $A$ be the set of $x$ for which $D_x$ is large. Then $A$
is regular. Read from the aligned end. While reading $x$, guess
all the simultaneous digits of $y$. Keep track also of the
canonical-string test for $y$. When $x$ ends, the possible strings
remaining on the $y$ tape belong to one of finitely many regular
languages determined by the current state, with the $x$ tape
padded. For fixed $x$ there are only finitely many guesses, so
$D_x$ is large precisely when some guess reaches a state with
a large continuation language. This is a finite automaton test.

If $x\notin A$, the unmatched digits of any longer $y$ satisfying
$R(x,y)$ belong to a fixed finite union of small languages.
Consequently if the length difference is at least $k$, there
are at most $O((b-\epsilon)^k)$ possibilities for the **top**
$k$ digits of $y$ in the least significant alignment, or its
**bottom** $k$ digits in the most significant alignment, uniformly
over all such $x$ together. Use §1 on prefixes or suffixes,
reversing when necessary.

Suppose for contradiction that the complement of $A$ is large.
Apply (2) to this complement. On the first $d$ steps the low
bits $r$ fix all departure parities. After them prescribe $L$
consecutive odd steps followed by $M$ even steps. This fixes one
residue $v\bmod 2^l$, $l=d+L+M$. Indeed the unread integer after
any number of steps has odd multiplier, so either next parity
can be chosen uniquely. On that progression the output satisfies
$$
      y=T^l x=\lambda x+c,\qquad
      \lambda=\frac{3^{p+L}}{2^{d+L+M}},\qquad c\ge0,              \tag{3}
$$
where $p$ counts the ones in the first $d$ steps. The slope in
the parameter $(x-v)/2^l$ is $3^{p+L}$.

Fix a large $k$ first. We may choose $L,M$ as large as needed
depending on $k$. Once fixed, (1) discards at most half the
count in (2) for sufficiently large witnessing lengths $m$.
Take $\lambda\ge b^{k+1}$ so $y$ is longer than $x$ by at least $k$.

**Least significant alignment.** Take $M=0$ and $L$ minimal
giving that slope, so $\lambda<(3/2)b^{k+1}$ for large $k$.
For large $m$ the outputs have only boundedly many possible
lengths, all at most $m+k+O_b(1)$.
Fixing their top $k$ digits therefore restricts $y$ to boundedly
many intervals of lengths $O_b(b^m)$. By (3) this costs at most
$O_b(1+b^m/(2^l b^k))$ inputs on the progression. Thus
$\gg_{b,\delta} b^k$ different top strings occur for $x\notin A$,
a contradiction.

**Most significant alignment.** Write $b^k=3^h B$ with $3\nmid B$.
For $h>0$, prescribe any unit residue $z$ modulo $3^h$. Choose
$M\ge0$ with $-2^{-M}\equiv z\bmod3^h$. This is possible since 2
generates the units there, by $\nu_3(4^{3^i}-1)=i+1$ from binomial
expansion. For $h=0$ use one choice $M=0$ and no condition.
Now take $L\ge h$ sufficiently large to meet the slope requirement.
After $L$ odd steps the current value plus one is divisible by
$3^L$, so after the $M$ halvings we have forced $y\equiv z\bmod3^h$
when $h>0$. On the other hand the slope in the progression parameter
is invertible modulo $B$. Each residue of $y$ modulo $B$ accounts
for at most $1+b^m/(2^l B)$ inputs. Thus $\gg_\delta B$ residues
occur for the chosen $z$, allowing $m$ to be arbitrarily large.
Over all $z$ this produces $\gg_\delta b^k$ distinct bottom strings,
again a contradiction.

## 3. Infinite chains

We proved the regular complement of $A$ is small. Summing over
lengths gives $O(X^{1-\eta})$ exceptions up to $X$ for some
$\eta>0$, reducing $\eta$ if needed. For every $x\in A$ the
difference between its large set $D_x$ and this small exceptional
set is large. Choose any larger element of $D_x\cap A$ and continue
inductively. This proves the theorem.

The proof makes essential use of synchronously reading two positional
expansions in one fixed base. Arbitrary computational comparisons
and arguments using unbounded intermediate storage remain open.
