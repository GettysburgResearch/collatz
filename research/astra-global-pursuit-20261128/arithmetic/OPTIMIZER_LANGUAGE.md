# The anchored optimizer language has no finite-state recognizer

Use the [ordinary fixed-depth inverse-intercept test](ORDINARY_OPTIMAL_REPRESENTATIVES.md). A finite input consists of an initial ternary unit \(r\in\{1,2\}\) and a word of positive forward odd exponents \(w=(e_1,\ldots,e_d)\). Choose any ordinary odd source \(x\equiv r\bmod 3\) with this prefix. Accept if \(x\) is the optimizing source at \(U^ix\) for each \(1\le i\le d\).

This definition depends only on the stated input. Indeed the forward word pins one odd binary cylinder, and all its positive lifts with the specified trit give the same terminal congruence modulo \(3^{i+1}\) at every prefix \(i\). The legal length-\(i\) inverse words with unit terminal source depend only on that congruence. The maximizing real intercept is determined by these words. Every input has positive ordinary realizations by the Chinese remainder theorem, irrespective of acceptance. The language is prefix closed.

**Theorem.** Every finite word of positive exponents occurs arbitrarily far from the start inside arbitrarily long accepted ordinary inputs. No deterministic finite-state machine recognizes this language exactly, even when given the initial trit. The same conclusion holds for a bit machine reading each gap as \(1\,0^{e-1}\) and tested at the ends of gaps.

## Positive ordinary prefixes from rational negative cycles

Given a desired finite word, append enough exponents one to obtain a word of length \(q\) and total \(S<q\log_2 3\). Its periodic affine fixed point is a negative rational
\[
    b=\frac{\sum_{j=0}^{q-1}3^{q-1-j}2^{e_1+\cdots+e_j}}
              {2^S-3^q}.
\]
The successive rotated numerators are all odd and ternary units. With the positive reduced denominator \(Q\), every state is in the same lattice \(Q^{-1}\mathbb Z\), and \(Q\) is prime to six. Rotating the expression or reducing its affine closure modulo the powers of two proves the prescribed exact valuations. Each cycle vertex is less than \(-1/3\), since its next vertex is negative. A smaller primitive period is harmless.

At any such rational target the same congruence modulo \(3^{d+1}\) defines its legal depth-\(d\) unit inverse paths. All their actual states are still negative rationals with denominator dividing \(Q\). Each nonempty inverse departure \(x\) satisfies \(3x+1<0\) and
\[
 P_h(v)=\prod_{j<h}\frac{3U^jv}{3U^jv+1}>1.
\]
At a negative endpoint \(y\), the exact intercept is \(y(1-P_h(v))\), so maximizing it maximizes \(P_h(v)\). Around the full cycle this product is \(\rho=3^q/2^S>1\).

For clarity, on *simple* incoming segments in this fixed lattice there is a bound \(P_h(v)\le C_Q\), independent of the source and of the segment length. Here is the signed packing argument. Write \(x=-a/Q\) with positive integer \(a\). The raw shortcut sends odd \(a\) to \((3a-Q)/2\), and even \(a\) to \(a/2\). Its length-\(t\) parity words still biject with residues modulo \(2^t\), since \(Q\) is odd. With \(t=\lceil\log_2 X\rceil\), sources in \([1,X]\) with at most \(3t/5\) odd symbols have images of absolute size \(O_Q(3^{3t/5}+(3/2)^t)\). All remaining words have at most \(O(2^{H_2(3/5)t})\) input representatives. Accordingly there are \(O_Q(X^\eta)\) possible images for an absolute \(\eta<1\). The \(t\)-step images on a simple finite trajectory are distinct, apart from the last \(t\) sites which may be dropped. This gives a uniform bound on \(\sum 1/a\) on such a path by dyadic summation. At \(a\ge 2Q/3\) each logarithmic factor is \(O(Q/a)\), and the finitely many other allowed \(a>Q/3\) appear at most once. First cycle entry in odd time can include an initial shared even tail of the incoming and cyclic raw paths. Before this first odd arrival, no raw state can repeat, since two equal raw states force their next odd states to coincide.

In phase \(i\) write \(h(v)\) for a rational source's first cycle entry and \(b_i\) for the cycle representative of that synchronous phase. Maximize
\[
                         \frac{P_{h(v)}(v)}{P_{h(v)}(b_i)} .
\]
The cycle source gives one. A competitor giving at least one has \(\rho^{\lfloor h(v)/q\rfloor}\le C_Q\), hence bounded first-entry depth. All contenders can therefore be compared at one finite common synchronous cycle endpoint, where the maximizing word exists by the usual finite exponent cap in the intercept recursion. Its negative rational source \(z\) wins at every later and earlier depth along its own native orbit: any strict competitor at any endpoint stays strict on continuing both paths to a common cycle phase, contradicting its global ratio. This is the signed analogue of the ordinary phase argument; the signed packing bound above supplies its extra hypothesis. The trajectory from \(z\) eventually traverses the prescribed periodic word indefinitely.

Each finite prefix from \(z\), including its own initial trit, can now be realized by positive odd integers with the same forward exponents. The affine recursion modulo \(3^{i+1}\) makes every finite intercept test identical. This proves the factor assertion using ordinary positive integers at every finite horizon.

## A positive ordinary obstruction to a complete machine

Suppose a finite machine recognizes the language. Keep its accessible live states, consisting of states reached by accepted inputs after the initial trit. Prefix closure means that on a rejection the path can be killed permanently. Fix \(L\ge1\). Some live state accepts all continuations on \(\{1,\ldots,L\}\). Otherwise, start with the finite set of all live states, choose one state and apply a word that kills it. The number of remaining live images strictly decreases, since transitions are deterministic. Repeat until obtaining a word that cannot be read from any live state. That word cannot occur as an internal factor, contradicting the first assertion. A single live state consequently accepts all continuations on \(\{1,\ldots,L\}\) for arbitrarily large \(L\), hence every finite continuation.

Fix any accepted prefix \(w\) and initial \(r\) reaching that state. Its endpoint imposes one specific residue \(y_0\bmod 3^{|w|+1}\), so that reversing \(w\) gives a unit with initial trit \(r\). Choose an arbitrarily large positive odd
\[
                     y=(4^j-1)/3\equiv y_0\pmod {3^{|w|+1}}.
\]
Such \(j\) exist because \(4\) generates the subgroup \(1+3\mathbb Z\) modulo \(3^{|w|+2}\), by \(v_3(4^{3^h}-1)=h+1\). This \(y\) goes to one in a single odd step. The inverse word at \(y\) gives an arbitrarily large positive ordinary source \(x\ne1\) with the specified trit and prefix. The machine would accept all the prefixes of its actual continuation. But one is the sole all-depth optimizer of its genuine basin, so \(x\) fails some finite test. This contradiction proves nonrecognizability. A bit automaton would induce a finite gap machine by composing its specified bit transitions.

The obstruction concerns exact recognition of this particular set of finite prefixes. It leaves open unrestricted algorithms, a sufficient state-dependent certificate, and direct arithmetic exclusion of nonstandard positive all-depth optimizers.
