# How far a high ternary multiple must travel to change to a smaller smooth core

**Written theorem, using the classical linear-forms theorem cited below.** Use the ordinary shortcut map on the positive integers, with edges from an even integer to its half and from an odd integer to half of three times that integer plus one. An edge can be traveled in either direction. Write `core(x)` for the integer left after removing all powers of two and three from \(x\).

If a bad positive orbit exists, its least smooth core \(q\) would contradict minimality as soon as an actual path from a bad multiple of \(q\) reached any smaller core. There is a lower bound on the length of such a proposed certificate which applies even to inputs known to reach one.

## The distance theorem

There is an absolute effective constant \(C\) with the following property. Let \(x\ge2\) have smooth core \(q\). Every path of \(m\) ordinary edges from \(x\) to an integer of core \(u<q\) satisfies

\[
 m\ \ge\ \log_2 x-C(1+\log q)\log(2+\log x).                       \tag{1}
\]

More generally \(u\ne q\) is allowed on replacing \(q\) in the error by \(\max(q,u)\). There are no restrictions on the powers of two and three at either end, on the number of inverses, or on the intermediate heights. An absent path has infinite distance.

For fixed \(q\), a walk of length \(o(\log x)\) therefore cannot get from \(3^kq\) to *any* smaller core as \(k\to\infty\). Even a walk of length \((1-\epsilon)\log_2 x\) fails for all sufficiently large \(k\), for every fixed \(\epsilon>0\). The conclusion also applies to growing cores with \((1+\log q)\log\log x=o(\log x)\). It gives no comparable uniform conclusion in the region where \(q\) grows nearly as fast as \(x\).

### Proof

Write \(n_0=x,n_1,\ldots,n_m=y\) for the path. Each step changes the value by a factor between \(1/2\) and \(2\), including an inverse odd step whenever legal. Thus

\[
 x2^{-i}\le n_i\le x2^i.
\]

On an even edge the logarithmic change is \(\pm\log2\). On an odd edge with positive odd source \(w\), the change is

\[
 \pm\left(\log3-\log2+\log(1+1/(3w))\right).
\]

The source belongs to one of the two path positions of that step, so at step \(i\to i+1\) it is at least \(x2^{-(i+1)}\). Summing the errors without assuming their signs gives integers \(A,B\), with \(|A|,|B|\le m\), such that

\[
 \left|\log(y/x)-A\log2-B\log3\right|
    \le\frac{2^{m+1}-2}{3x}.                                         \tag{2}
\]

Write \(x=2^r3^s q\) and \(y=2^a3^b u\). The expression on the left is the absolute value of

\[
 \Lambda=(a-r-A)\log2+(b-s-B)\log3+\log(u/q).                      \tag{3}
\]

This form is nonzero. Equality would make \(u/q\) a product of integral powers of two and three, impossible for unequal positive cores prime to six. One may assume \(m\le\log_2 x\), since otherwise (1) holds directly. Then \(y\le x^2\), and the two variable integer coefficients in (3) have absolute value at most \(4\log_2 x\).

The real linear-forms theorem of Baker and Wüstholz applied to the three positive rationals \(2,3,u/q\) gives

\[
 \log|\Lambda|\ge -C_0(1+\log\max(q,u))\log(2+\log x)
\]

for an absolute effective \(C_0\). Indeed, the first two logarithmic heights are constants, and the height and absolute real logarithm of the reduced rational \(u/q\) are each at most \(\log\max(q,u)\). The coefficient of this logarithm is one. Combine this with (2) and enlarge the absolute constant. [Baker and Wüstholz, *Logarithmic forms and group varieties*, 1993](https://doi.org/10.1515/crll.1993.442.19).

The leading coefficient in (1) is sharp across smooth lifts. For \(x=5\cdot2^r\), \(r\) halvings reach five and one odd shortcut reaches eight, of core one. Thus the distance to a smaller core is at most \(r+1=\log_2x+O(1)\) on an infinite family in the ordinary basin of one. Sharpness on the ternary family is open.

### A short path between different fixed cores must visit a small integer

There is a second implication of the same nonzero logarithmic form. For different fixed cores \(q,u\), put \(h=\min_{0\le i\le m}n_i\). Since each logarithmic error is at most \(1/(3h)\), (3) also gives

\[
                  |\Lambda|\le m/(3h).
\]

Here the exponents in (3) are \(O(m+\log(2x))\) even when \(m>\log_2 x\), because \(y\le 2^m x\). Applying the same linear-forms theorem gives a constant \(D_{q,u}\) such that

\[
           h\le m\,[2+m+\log(2x)]^{D_{q,u}}.
\]

In particular, any path of polylogarithmic length connecting large representatives of these two fixed cores must visit an integer of size at most a power of \(\log(2x)\). This applies to a path through a common forward meeting with different arrival times as well. A low visit can belong to either arm.

## Bounded runs connect only finitely many different prime-supported cores

Fix a finite set \(\mathcal P\) of primes, a finite dictionary of nonempty shortcut parity words, and a number \(H\). Consider positive **odd** endpoints whose prime factors lie in \(\{3\}\cup\mathcal P\). Only finitely many ordered pairs of these endpoints with **different smooth cores** can have a common ordinary forward meeting in which each arm uses at most \(H\) powers of dictionary words. The powers may have arbitrary nonnegative integer exponents and the two arrival times may differ. For the dictionary consisting of the two single bits, this includes bounded numbers of maximal odd runs with unrestricted lengths and unrestricted intervening halvings.

The [powered-word comparison theorem](../global-induction/UNBOUNDED_PERIODIC_COMPARISONS.md) treats a fixed finite list of shifted ternary power families, and also controls chains between convergent members of the same family. Here the input and output cores may range over the **infinite** set of \(\mathcal P\)-smooth numbers. The claim concerns individual edges between different cores, without assuming convergence. We use its powered-word expansion and nondegenerate subsum argument with the following additional prime-valuation step.

Write the endpoints as \(x=3^kq,\ y=3^b u\), with \(q,u\) prime to six and \(q\ne u\). If the first trajectory uses \(i\) raw steps and \(M\) odd steps, and the second uses \(j,N\), their meeting equation has two distinguished terms
\[
                         2^j3^{M+k}q,\qquad -2^i3^{N+b}u .
\]
All remaining terms have the form \(c2^v3^w\) with \(0\le w\le M\) on the first arm and \(0\le w\le N\) on the second. The same fixed finite set contains all possible nonzero rational coefficients \(c\); the number of terms is bounded in terms of \(H\). This is the linked expansion obtained by summing a geometric series for each powered word.

Partition the signed equation into minimal vanishing subsums. All terms belong to the fixed finitely generated multiplicative group obtained by adjoining to \(\{2,3\}\cup\mathcal P\) the prime factors of the numerators and denominators of the coefficients. Normalizing by one term in each subsum gives a nondegenerate signed unit equation. Hence ratios of any two terms in one subsum belong to a finite set, uniformly over all the endpoint choices. Two-term subsums have ratio of absolute value one. [Evertse, Schlickewei and Schmidt, *Linear Equations in Variables which Lie in a Multiplicative Group*, Theorem 1.1](https://doi.org/10.2307/3062133)

Each distinguished term shares its subsum with at least one correction term. Otherwise the two distinguished terms would cancel by themselves, which would force \(q=u\). At any prime \(\ell\ne2,3\), the valuation of the ratio of the first term to a correction is \(v_\ell(q)-v_\ell(c)\). The finite ratio list and coefficient list therefore restrict \(q\) to a **finite** set. The same holds for \(u\). This step permits the infinitely many input cores.

Let \(K\) bound all possible differences of 3-adic valuations in one subsum, also allowing the finitely many coefficient valuations. The larger of \(M+k,N+b\) shares a subsum with a correction of valuation at most \(\max(M,N)+\max_c v_3(c)\). Enlarging \(K\) gives \(\min(k,b)\le K\). One of the two literal odd endpoints now belongs to a finite set. From each such endpoint only finitely many physical meeting vertices can be reached under the powered-word budget. Indeed if a fixed word repeats forever from a fixed integer, the integer and its image after one copy have identical infinite parity sequences and hence are equal. Otherwise only finitely many repeat counts are possible. Induction on the factor budget proves the assertion.

For a fixed meeting vertex \(z\), equate the other arm's expanded endpoint to \(2^i z\). Its distinguished term shares a minimal vanishing subsum either with this fixed-height term or with a correction from its own arm. In the former case the source's 3-adic valuation plus its odd count is bounded. In the latter case its source valuation is bounded because the correction's valuation exceeds the odd count by at most a fixed coefficient valuation. The same unit-equation argument applies after adjoining the finitely many prime factors of \(z\). Thus the other literal odd endpoint belongs to a finite set as well.

For a fixed tower \(3^kq\), take \(\mathcal P\) to contain the prime factors of \(q\) and all its candidate smaller cores. Outside finitely many \(k\), a connection to *any* of those cores requires more than the prescribed run budget. For a target with an initial power of two, remove its initial halvings if they precede the meeting. If the meeting occurs during those halvings, extend both arms to the odd target by one all-even block. In the general dictionary one can also adjoin the finitely many suffixes needed when a cut falls inside a word copy. This rules out a uniformly bounded-run shortcut, even with unbounded raw time. The proof gives no largest exceptional exponent.

## The tower supplied by a persistent right boundary

Let \(f\) be any binary ordinary component mark and \(q\) an odd positive integer. Say the right side of the dyadic point \(q\) has a persistent opposite mark if \(f(2^h q+1)=R\ne f(q)\) for every sufficiently large \(h\). Each of the identities below follows from the ordinary trajectories. The underlying power-of-four exchange and its fixed-terminal formula appear in the [earlier exponent packet](https://github.com/GettysburgResearch/collatz/blob/e681fbf8d39e8454d25c3719c3269460642c1f29/research/psi-closure-20261121/routes/pow3/NOTES.md).

For every \(k\ge0\), starting at \(4^{k+1}q+1\), \(k\) odd-even pairs give \(4\cdot3^k q+1\). For odd \(z\), the inputs \(4z+1\) and \(z\) meet at \((3z+1)/2\) after three and one steps respectively. In particular

\[
                         f(4^{k+1}q+1)=f(3^kq).                        \tag{4}
\]

At odd depths, \(2\cdot4^kq+1\) reaches \(2\cdot3^kq+1\) after \(2k\) steps and \(3^{k+1}q+2\) one step later. Together the two parities give an exact criterion for this right-hand corner. It occurs if and only if \(R\ne f(q)\) and for every sufficiently large \(k\),

\[
                   f(3^kq)=f(3^{k+1}q+2)=R.                           \tag{5}
\]

In particular the first tower has the opposite mark at **every** sufficiently high power, strengthening the density-one conclusion at this particular corner. If one hopes to turn these exact tower marks into the smaller-core contradiction from a least core, (1) sets an unavoidable clock for that argument. There is no known theorem forcing a member of (5) to return to \(q\)'s color. Left-hand corners and irrational boundary points have separate conditions. [Previous rational-boundary result](https://github.com/GettysburgResearch/collatz/blob/79051a1af320d1a81721fac334bc94061f13a171/research/astra-second-pursuit-20261129/a/RATIONAL_PERSISTENT_BOUNDARIES.md)
