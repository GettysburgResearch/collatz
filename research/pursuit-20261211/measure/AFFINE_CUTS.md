# Which rational affine maps can join two typical ternary addresses?

**Proposed written theorem.** Fix \(\log_3 2<p<1\). Let
\(\sigma_p\) denote the trit address law of independent reverse
shortcut letters of one-probability p. The bit maps are
\(F_e(z)=(3^ez+e)/2\). Thus, for reverse letters \(a_1,a_2,\ldots\),
the address is the almost sure limit
\(Z=\lim_m F_{a_1}\circ\cdots\circ F_{a_m}(0)\).
All words used as subscripts of F below are in **physical**
order, with the first letter applied first. In this note the
subscript on \(\sigma_p\) is a bit probability. In particular
\(\sigma_{3/4}\) is the law called \(\sigma_2\) in
[Maximum tail](MAX_TAIL.md).

For a nonconstant rational affine map \(\phi\), regard the two
laws \(\sigma_p,\phi_*\sigma_p\) as measures on \(\mathbb Q_3\).
We obtain the following classification.

* They have a nonzero common part exactly when
  \(\phi F_a=F_b\) for some finite words a,b. The empty word
  is allowed. Thus the only overlaps are given by replacing a
  finite outer word and keeping the inner address.
* Orient the relation, inverting the map if necessary, so that
  \(\phi(z)=\lambda z+d\) and \(l=-v_2(\lambda)\ge0\). Take
  \(k=\max(0,-v_2(d)-l)\), with k zero for zero d.
  One need only test \(|a|=k,\ |b|=k+l\). Distinct matching
  pairs have mutually singular output laws. At each matched b
  the two measures include exactly
  \[
      P_p(b)(F_b)_*\sigma_p,\qquad
      P_p(a)(F_b)_*\sigma_p,                                        \tag{1}
  \]
  respectively. All unmatched contributions on the two sides
  are mutually singular across sides. In particular nonzero
  translations by rationals integral at two are singular.
* The address determines the entire reverse bit sequence almost
  surely. All rational affine relations between points of a
  suitable full measure set are obtained by replacing outer
  words. One must allow both words to be nonempty. For instance,
  \(F_1F_0^{-1}(z)=3z+1/2\) is such a map.

The proof gives exponential separation at finite depth,
simultaneously for a growing family of maps. It extends the
quiet-block and mismatch argument of
[PR 231, Late](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/path/LATE.md)
and its use in [Competing paths](../independent/Independent12Exponential.md).
We give details for general rational slopes, signed translations
and unequal terminal data. The bias condition is strict.
At the fair bias the conclusion would in particular be incompatible
with an absolutely continuous address law.

## 1. A finite-depth statement

Fix a rational \(\eta\ne0\) with numerator and denominator
coprime to six, and an integer \(D\ge1\) coprime to six clearing
the denominator of \(\eta\). There are \(\epsilon,c>0\) such that
for every sufficiently large n one can discard a set of infinite
reverse words of probability at most \(e^{-cn}\).
Take **any** two remaining words with respective addresses X,Y.
Take any rational map
\[
     \phi(z)=\lambda z+d,\qquad
     \lambda=\eta 3^j2^{-l},\qquad
     |j|\le\epsilon n,\quad 0\le l\le\epsilon n,
                                                                    \tag{2}
\]
with integer j,l. Require
\[
        |d|_\infty\le e^{\epsilon n},\qquad
        D\, 2^l3^{\max(0,-j)}d\in\mathbb Z .
                                                                    \tag{3}
\]
If
\[
                   Y-\phi(X)\in3^{2n}\mathbb Z_3,                   \tag{4}
\]
then \(\phi=F_r\) for the length-l outer word r of Y in physical
order. After deleting these l letters, the two reverse words agree
on at least their first \(\lfloor n/2\rfloor\) positions.

For \(l=0\), the only relation in this conclusion is the
identity. The denominator restriction in (3) is important.
We reduce general rational maps to that case in §5.

## 2. Aligning the two binary clocks

Take the first n and \(n+l\) letters of X and Y, respectively,
and put them into physical order u,v. For a finite word b, write
\[
  F_b(z)=M_b(z+C_b),\qquad M_b=3^{q_b}2^{-|b|},\qquad
  C_b=B_b/3^{q_b},\qquad q_b=\#1(b),
\]
with the numerator of [All clocks](ALL_CLOCKS.md). The rational
affine map \(F_v^{-1}\phi F_u\) is
\[
     z\longmapsto A_0 z+B_0',\qquad
     A_0=\eta3^{s_0},\quad s_0=j+q_u-q_v,\quad
     B_0'=A_0 C_u-C_v+d/M_v .                                      \tag{5}
\]
Primes on \(B_t'\) distinguish these affine intercepts from
the word numerators.

Given a small fixed \(\delta>0\) and \(\epsilon\ll\delta\), outside
events of exponentially small probability, both words satisfy
\[
 \big|q_b-p\cdot |b|\big|\le\delta n,\qquad C_b\le e^{\delta n},
           \qquad M_b\ge e^{c_0 n},\quad b=u,v,                    \tag{6}
\]
for some \(c_0>0\) depending only on p. In the first inequality
the absolute value is that of \(q_b-p\cdot |b|\). Use a binomial
tail and the bounded small positive moment of C from
[All clocks §2](ALL_CLOCKS.md). We use union bounds for all l
in (2).

By (4) and \(q_v\le n+l<2n\), the two outer trit cylinders
intersect after the indicated affine change with precision at
least \(3^{-q_v}\). More precisely, writing
\(X=F_u(X')\), \(Y=F_v(Y')\), equation (4) gives
\(Y'-A_0 X'-B_0'\in3^{2n-q_v}\mathbb Z_3\), where
\(X',Y'\in\mathbb Z_3\). Thus
\(v_3(B_0')\ge\min(0,s_0)\). The formula (5) and (3) imply
\[
       B_0'\in\mathbb Z_2,\qquad
       D\,3^{\max(0,-s_0)}B_0'\in\mathbb Z .
\]
For the first assertion the denominator power of two in d
is canceled by \(2^{n+l}\). For the second, all remaining
denominators prime to six divide D. From (6),
\[
               |s_0|\le4\delta n,\qquad
               |B_0'|_\infty\le e^{O(\delta n)} .
\]
There are only \(e^{O(\delta n)}\) possible initial pairs
\((s_0,B_0')\) at fixed \(\eta,D\). This bound is simultaneous
over the coefficients in (2)–(3).

Choose \(x\in\mathbb Z_2\) with parity word u and
\(y=A_0x+B_0'\). The first n letters of v are exactly the
first n parities of y. To see this, write \(v=v_0r\) with
\(|v_0|=n\). Then \(F_{v_0}(y)=F_r^{-1}\phi F_u(x)\).
The map \(F_r^{-1}\phi\) sends \(\mathbb Z_2\) into itself,
since its slope is \(\eta3^{j-q_r}\) and its intercept is
\((2^l d-B_r)/3^{q_r}\), integral at two by (3).
Thus \(F_{v_0}(y)\) is integral at two. This is the test
for the prescribed parities: iterated inversion over
\(\mathbb Z_2\) yields these same bits. No parity assertion on
the last l letters of v is necessary.

## 3. What a common block reveals

Run the two binary trajectories synchronously through n steps.
At date t write \(x_t=T^t x\), \(y_t=T^t y\). By composing
affine maps on these prefixes we have
\[
 y_t=A_t x_t+B_t',\quad A_t=\eta3^{s_t},\quad
 s_t=s_0+q_v(t)-q_u(t),
\]
where \(q_b(t)\) counts the ones in the first t bits of b. In particular
\(s_n=j-q_r\) is small. The relation is an identity of affine
maps for prescribed words. A time with \(A_t=1,B_t'=0\)
will be called an identity. If it occurs, the parities through
time \(n-1\) agree from then on, and the relation remains the
identity. Thus \(F_r^{-1}\phi\) is the identity. An identity
by \(\lfloor n/2\rfloor\) implies both conclusions in §1.

For \(\eta3^{s_t}=1\) we necessarily have \(\eta=1,\ s_t=0\).
Then \(D B_t'\) is an **ordinary integer**. Indeed
\[
       2^t B_t'=3^{q_v(t)}B_0'+B_{v_{<t}}-A_t B_{u_{<t}},
\]
and \(q_v(t)\ge-s_0\) when \(s_t=0\). The denominator bound
after (5) clears the powers of three and the affine relation
on the binary integers clears the powers of two.
For all nonidentity slopes there is a finite uniform constant
\[
       C_\eta=\sup_{\eta3^s\ne1}
            \frac{1+|\eta3^s|}{|\eta3^s-1|}<\infty,
\]
since the powers are discrete away from zero and infinity.

Let \(u',v'\) be the physical words remaining after t letters,
**including** the l extra letters of v. The equality of
affine maps gives
\[
               B_t'=A_t C_{u'}-C_{v'}+d/M_{v'}.                   \tag{7}
\]
We use a length L block beginning at \(t\le n/2\). Fix
\(1/\gamma<a<a'<p\) with \(\gamma=\log_2 3\). Call the
block regular if each of \(u',v'\) has at least \(a m\)
ones in each initial interval of length \(L\le m\le |u'|\)
or \(L\le m\le |v'|\), respectively. The tails in their
corrections beyond the block are at most
\(E_L=\sum_{m\ge L}(2/3^a)^m\). Also
\(|d|/M_{v'}\le e^{\epsilon n}(2/3^a)^{n/2}=o(1)\)
on reducing \(\epsilon\). Suppose the two L-blocks agree, say
with common word b. Then
\[
         |B_t'-(A_t-1)C_b|
                    \le (1+|A_t|)E_L+o(1).                         \tag{8}
\]
For \(2E_L<1/(2D)\), slope one forces the identity.
Otherwise \(C_b\) lies within \(C_\eta E_L+o(1)\) of
\(B_t'/(A_t-1)\), a target determined by the past for
each prescribed initial pair.

The infinite real correction for independent forward bits is
atomless. Indeed it is finite almost surely by positive drift.
Its law is the mixture with weights \(1-p,p\) of its images
under \(z\mapsto2z\) and \(z\mapsto(1+2z)/3\). An atom of
maximum mass would give a nonempty finite set of such atoms,
closed under both inverse maps. The first inverse alone forces
the set into \(\{0\}\), which the other inverse does not
preserve. By tightness and absence of atoms the largest mass
of an interval of length b tends to zero as \(b\downarrow0\).
Approximation by the first L terms in probability therefore
allows L large enough that the probability of a specified target
interval in (8), after division by \(A_t-1\), is below
\(2^{-10}\), uniformly in the center and for all large n.

## 4. Counting exceptional words

We detail the order of the choices to make the simultaneous
claim in §1 precise. The input in this count is just u, with
independent physical letters \(e_t\) of bias p. For any fixed
initial pair from (5) the second sequence of n letters \(f_t\)
is obtained from the binary process in §2. Choose the binary
lift by the infinite parity bijection, or extend u by fresh
independent bits. Since \(A_t\) is a binary unit,
\(I_t=[e_t\ne f_t]\) is determined before revealing \(e_t\).
For sufficiently small \(\tau>0\),
\(b_\tau=\mathbb E\exp(\tau(1-2e_t))<1\). Thus
\[
  \mathbb E\big[\exp(\tau(s_n-s_0))b_\tau^{-\sum_{t<n}I_t}\big]=1
\]
by conditioning one step at a time. For any fixed small
\(\xi>0\), the probability of at least \(\xi n\) mismatches
together with \(s_n\ge-2\epsilon n\) is exponentially small
if \(\epsilon,\delta\) are sufficiently small relative to
\(\xi\), since \(|s_0|\le4\delta n\).

Test \(m=\lfloor n/(2L)\rfloor\) successive disjoint blocks
starting at \(0,L,\ldots,(m-1)L\). For either sampled word
separately, the probability that at least \(m/8\) block starts
violate its count condition is exponentially small. Indeed
the witnessing intervals have length at least L and cover at
least \(mL/8\) sites. Choosing the longest remaining interval
and deleting all those meeting it gives disjoint intervals
of total length at least \(mL/24\), by triple enlargement.
Every selected interval has fewer than \(a'\) times its length
in ones. For specified disjoint intervals the probability is
at most the exponential of a negative constant times the
total length, by the binomial tail. All choices cost at most
\(\exp(O(n\log L/L))\), by recording at most \(2n/L\) start
positions and as many end positions. Take L large enough
for this estimate and §3 before choosing \(\xi,\delta,\epsilon\).
These two exceptions are discarded separately in the two
marginals. No conditional estimate given the second word is
required.

Now take \(\xi<1/(16L)\). Outside these exceptional sets, if
there is no identity in the first half and the two words obey
(4), at least \(m/2\) blocks must hit the targets in (8).
For the sampled first word at a prescribed initial pair
the conditional probability at each block is at most
\(2^{-10}\), assigning any fixed target at identity slope
where a regular matching block is impossible before the
identity. These are past-measurable tests and we impose no
regularity when estimating their probability. A union bound
over subcollections costs at most \(2^m(2^{-10})^{m/2}\).
Together with the mismatch bound this has an exponentially
small rate independent of sufficiently small \(\delta,\epsilon\).
Choose \(\delta\) small enough to absorb all
\(e^{O(\delta n)}\) initial pairs, then \(\epsilon\) sufficiently
small. Physical-order strings of either length have the stated
independent laws under reversal. Discard the union of all bad
sets for the first role and for the second role at the finitely
many permitted lengths, including the exceptions to (6).
This proves §1.

## 5. Classification and recovery

Take the full measure set of reverse sequences avoiding all
sufficiently late exceptions for each fixed pair \(\eta,D\).
Intersect its shifts so every tail has the same property.
For the identity map, §1 implies that two such words giving the
same trit agree on arbitrarily long prefixes, and hence are equal.
The full measure set may be restricted to a countable union of
compact sets using inner regularity, on which address convergence
is uniform on each compact set by further restriction. Thus its
image and the recovery map there can be taken Borel.

For a rational affine \(\phi(z)=\lambda z+d\) with
\(v_2(\lambda)=-l\le0\) and k as at the start, take the
outer words a,b of lengths \(k,k+l\) for X,Y. The inner
addresses satisfy the relation given by
\(\psi=F_b^{-1}\phi F_a\). Its slope has binary valuation
zero and its translation is integral at two, since
\[
 \psi(z)=
   3^{-q_b}\big(2^l\lambda (3^{q_a}z+B_a)+2^{k+l}d-B_b\big).
\]
If \(\psi\) sends one ternary integer to another, the power
of three in the denominator of its translation is automatically
at most the one in its slope. All remaining denominators are
fixed. Apply §1 at arbitrarily large n to the two inner
sequences with \(l=0\) there. We get \(\psi=\mathrm{id}\)
and equal inner sequences. Conversely a matched pair of
outer words sends the whole inner law identically onto the
same output measure. At given length, slope and numerator
determine the word, so matching is one-to-one. Apply the
full-measure conclusion to independent restrictions to each
of the finitely many outer cylinders to obtain (1).

In particular a nonzero rational translation integral at two
has \(k=l=0\) and fails the test. For a rational translation
not integral at two, nontrivial matches are possible. For
example the physical words 10 and 01 have the same slope
and their translations differ by \(1/4\).

### Checks

[AffineCuts.lean](AffineCuts.lean) checks the cleared identity
from an affine comparison, the exact cancellation of a common
block in (7), and the word constraint after an identity.
It uses the numerator definitions from [Shortest walks](../orbit/Orbit12Clocks.lean).
The probabilistic estimates and the statement about trit laws
are on paper. They do not force the binary and trit coordinates
of an ordinary positive integer to be typical.
