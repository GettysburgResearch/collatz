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
