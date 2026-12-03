# The first possible smaller ancestor at exact ternary depth

Let \(T\) be the ordinary positive shortcut Collatz map. Fix \(h\ge1\). Among the odd \(x>1\) with \(v_3(x-1)=h\), the following gives the **exact least number of odd departures at which a smaller ordinary ancestor is possible**. Every source on the ring obeys the lower bound. A directly constructed ternary progression of sources attains it. For every \(h\ge2\) that progression contains an entire exponent class of PR205 candidate sources \(x=2^k-1\), \(M=2x+1\). Each such \(M\) is excluded as the least bad multiple.

Start a reverse word at the positive integer 1, using \(E(y)=2y\) and \(O(y)=(2y-1)/3\), the latter allowed only at \(y\equiv2\bmod 3\). Stop just after its \(h\)-th odd inverse, at the positive odd integer \(p\). For raw length \(L\) give it the cost
\[
             L+\epsilon(p),\qquad \epsilon(p)={\bf1}_{p\equiv2\bmod3}.
\]
Let \(B_h\) be the least cost and put
\[
 j_h=\min\{j\ge1:2^{B_h+j}<3^{h+j}\}.
\]
The minimum is finite and constructive. Repeating the two-step loop through 1 gives \(B_h\le2h\). At every \(h\),
\[
  j_h\le 1+\left\lfloor
       \frac{h\log(4/3)}{\log(3/2)}\right\rfloor ,
       \qquad \lim_{h\to\infty}j_h=\infty .
\]
A smaller positive ancestor of any odd \(x\) on the ring needs **at least \(h+j_h\) odd departures**, with no restriction on its raw clock. This statement concerns an ancestor ending at \(x\) itself. The [earlier all-ascent theorem](https://github.com/GettysburgResearch/collatz/blob/486b0421f34f332645c46a723033eda480718d69/research/lean-global-resolvent-20261121/overview/INVERSE_ODD_BUDGET.md) gives the surplus \(h+1\) at every date in the initial odd ascent. Terminal minimum division clocks and their unit conditions have also been studied in [the physical sibling-clock analysis](https://github.com/GettysburgResearch/collatz/blob/6758aa3e72a27882c1ee41e75bf84b0b57b7c025/research/astra-nine-hour-20261128/machinery/phase3/SIBLING_MINIMUM_CLOCK.md). The [companion ternary-cylinder construction](../edits/TERNARY_CYLINDER_DESCENT.md) already introduces the method of spending prescribed ternary digits and steering an all-odd inverse tail on a selected subcylinder. Here the one-even charge enforces exact contact depth and proves the precise minimum odd budget, with an attaining positive source on every ring.

## Every ordinary start obeys the bound

Strip trailing reverse doublings \(E\) from a putative smaller ancestor. This can only reduce its magnitude and preserves its number of odd departures. Thus a nonempty candidate can be taken odd. Write \(x=1+3^h u\) with \(3\nmid u\). Through the first \(a\le h\) odd inverses of any word of raw length \(l\), the physical state minus its companion started at 1 is \(2^l3^{h-a}u\). All these companions are positive integers by induction. At \(a=h\) the physical point is \(w=p+2^L u\). At a shorter prefix the same formula with its unspent power of three applies. The endpoint \(p\) of any such prefix satisfies \(1\le p\le 2^l/3^a\), since each odd inverse subtracts \(1/3\) from its homogeneous expression. This already gives physical height at least \(x\) through \(h\) odd departures.

At \(a=h\), \(w-p\) is a ternary unit. When \(p\equiv2\bmod3\), the next inverse cannot be \(O\). At least one \(E\) must be paid before any further odd departure. Put \(\epsilon=\epsilon(p)\). Among reverse words with \(j\ge1\) more odd departures the endpoint \(z\) satisfies
\[
 z+1\ \ge\ (2/3)^j(2^\epsilon w+1)
 \ >\ \frac{2^{L+\epsilon+j}}{3^{h+j}}(x-1)
 \ \ge\ \frac{2^{B_h+j}}{3^{h+j}}(x-1).
\]
Indeed \(O(y)+1=(2/3)(y+1)\), and \(E\) increases a positive point. If the last coefficient is at least one, the odd integers \(z,x\) obey \(z>x-2\), hence \(z\ge x\).

## Actual sources attaining the optimum

Choose a minimizing \(p,L\) and \(j=j_h\). The same construction works at any \(j\ge j_h\). Specify the one unit class
\[
 u\equiv -(2^\epsilon p+1)2^{-L-\epsilon}\pmod{3^j}.
\]
Its numerator is a ternary unit by the definition of \(\epsilon\). Any positive even \(u\) in this class gives an odd \(x=1+3^h u\). Follow the word for \(p\) from \(x\), then exactly \(\epsilon\) reverse doublings and \(j\) consecutive odd inverses. All are physically legal. The resulting positive odd integer is
\[
 z=(2/3)^j(2^\epsilon(p+2^L u)+1)-1 .
\]
It reaches \(x\) in \(B_h+j\) raw ticks with exactly \(h+j\) odd departures. Its homogeneous factor is \(\alpha=2^{B_h+j}/3^{h+j}<1\). The inequality \(p\le2^L/3^h\) gives \(z<\alpha x<x\). Thus the threshold is attained, and arbitrarily large height savings are possible as further exact ternary digits are supplied.

For \(x=2^k-1\), the displayed unit congruence prescribes \(2^k\equiv2+3^h u\bmod 3^{h+j}\). Since 2 generates the units modulo powers of three, there is one exponent class modulo \(2\cdot3^{h+j-1}\). Its exponents are odd. For \(h\ge2\) they are \(1\bmod6\), because \(2^k\equiv2\bmod9\). All positive exponents in the class have \(v_3(x-1)=h\). The candidate \(M=2^{k+1}-1\) shares an ordinary orbit with \(x\). After their initial odd strings, \(3^{k+1}-1\) and \(3^k-1\) both reach \((3^{k+1}-1)/4\) in two steps. The [global floor of PR195](https://github.com/GettysburgResearch/collatz/blob/ec633e973dd28fb14d120cddf1abb62d4f55c21d/research/astra-unconventional-20261126/cycle/GOOD_NEIGHBORS.md) would make every bad integer at least \((M-1)/2=x\). The constructed \(z<x\) contradicts that bound on the same component. Any independently prescribed dyadic exponent class of odd \(k\) is compatible by CRT.

For a simple closed family, take \(p=1,L=2h,j=h\). The two inverse phases consist of \(h\) legal gaps of length two and \(h\) gaps of length one. They pass through \(w=1+4^h u\) and reach
\[
 z=(8/9)^h(x-1)+2(2/3)^h-1
 \qquad \big(4^h u\equiv-2\bmod3^h\big).
\]
The intermediate ratio \(w/x\) tends to \((4/3)^h\) on large positive lifts. The final ratio tends to \((8/9)^h\). Both phases grow unboundedly. A different uniform choice saves 61 clocks for every \(h\ge195\). Run \(h-195\) reverse loops at 1 and then reverse the actual first-hit path of \(837799\), which has 329 ticks and 195 odd departures. Its endpoint is \(1\bmod3\), giving \(B_h\le2h-61\).

## Computing the exact threshold and its growth

If an odd \(p\) first hits 1 at raw time \(t\) with \(q\) odd departures, its path with exactly \(h\) odd departures into 1 has \(L=t+2(h-q)\) when \(q\le h\). It suffices to enumerate the odd \(p\le4^h/3^h\) through \(2h\) forward ticks, since any charged word improving on the standard loop has \(L\le2h\), hence \(p\le2^L/3^h\). This procedure is effective even without assuming that every positive start ever reaches one.

Suppose \(2^{B_h}/3^h\) were bounded on an unbounded set of \(h\). Some fixed positive odd \(p\) would realize infinitely many of the minima, since \(p\le2^{B_h}/3^h\). Its first visit to 1 is fixed, and every extra circuit there multiplies \(2^L/3^h\) by \(4/3\). This contradicts the bounded ratio. Consequently \(2^{B_h}/3^h\) and \(j_h\) both tend to infinity.

The exact result optimizes over the sources on each ring. An arbitrary specified exponent may miss the attaining congruence. Its direct ancestors can then require more odd departures or all exceed the source. [Exact integer replay](check_optimal_ancestor.py)
