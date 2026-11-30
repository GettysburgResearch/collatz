# Directed tripling failures on every nondyadic ordinary cut

Let \(f\) be a binary function on the positive ordinary integers invariant
under the shortcut Collatz map. An unlike edge has exactly one unlike child
under dyadic refinement, with the same orientation. Let \(\beta>0\) be a
nondyadic real address selected in this way. For all sufficiently large
\(k\), its ordinary endpoints \(m_k=\lfloor 2^k\beta\rfloor,m_k+1\) have
fixed distinct colors \(L,R\) respectively.

**Claim.** There are infinitely many \(k\) for which the actual integer
\[
             u_k=\lfloor 2^k\beta/3\rfloor
\]
is odd, prime to three, and has \(f(u_k)=R,\ f(3u_k)=L\). At these dates
\(3u_k=m_k\). More quantitatively, phase the eventual address bits as
pairs \(\mathtt{10},\mathtt{11}\), using the earlier forbidden-factor
result. In any sufficiently late finite string of such pairs let \(Z\)
be the number of \(\mathtt{10}\) pairs. Among the two dates per pair at
least \((2Z-10)/9\) yield the indicated odd, ternary-unit failures.
In particular every nondyadic address has them on its own nested sequence
of actual spatial scales. [Binary address language](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/DYADIC_BOUNDARY_ADDRESSES.md)

## Transport through a single dyadic bracket

Put \(\gamma=\beta/3,\ u=\lfloor 2^k\gamma\rfloor,\
r=m_k-3u\in\{0,1,2\},\ a=2^{v_2(u)}\). At every large enough date,
\[
\begin{array}{c|c}
 r<a & f(3u)=L,\quad f(u)=R\\
 r\ge a & f(u)=L,\quad f(u+1)=R .
\end{array}
\]
Thus division by three at one date either exposes a directed ordinary
failure or transfers the oriented edge to the canonical bracket at the
divided center.

To see this, write \(m_k+\delta=2^k\beta\), \(0<\delta<1\). If an integer
\(z\) is below this real number by less than \(2^{v_2(z)}\), then \(z\)
is a rescaling of the canonical left endpoint at its reduced dyadic
date \(k-v_2(z)\). The corresponding statement holds above for the
right endpoint. We use it only when the reduced date tends to infinity.
Indeed \(u/2^k,(u+1)/2^k\to\gamma\), a nondyadic number; hence
\(a/2^k,b/2^k\to0\) for \(b=2^{v_2(u+1)}\). The normalized integers
\(3u,\ 3u+a,\ 3(u+1)+b\) therefore converge after division by \(2^k\)
to \(\beta\). Their reduced dyadic dates must tend to infinity as well:
dyadic numbers of bounded reduced denominator are locally discrete.

Writing \(u=a o\) with \(o\) odd gives \(f(u)=f(3u+a)\), and \(3u+a\)
is a multiple of \(2a\). When \(r<a\), \(3u\) is below the center by
\(r+\delta<a\), whereas \(3u+a\) is above by \(a-r-\delta<2a\).
When \(r\ge a\), the same \(3u+a\) is below by
\(r+\delta-a<2a\). For the upper endpoint use
\(f(u+1)=f(3(u+1)+b)\), at a multiple of \(2b\). Its excess
\(3+b-r-\delta\) is positive and less than \(2b\): if \(u\) is odd,
then \(b\ge2,r\ge1\); otherwise \(a=2,r=2,b=1\). This proves the table.

## Counting odd ternary units

For the stated subfamily one can avoid all asymptotic mesh comparisons.
At any date where \(m=3q\) is odd with \(v_3(m)=1\), the positive
integer \(q\) is odd, prime to three and is exactly \(\lfloor2^k\beta/3\rfloor\).
The odd Collatz branch gives \(f(q)=f(3q+1)=R\), while \(f(3q)=L\).

For one aligned pair \(\mathtt{1}b\), let \(n\) be the initial left
endpoint, \(y=2n+1\) the intermediate endpoint, and \(z=2y+b\) the
final one. Let \(w\) count \(y\), and if \(b=1\) also \(z\), whenever
the candidate is \(3\) or \(6\bmod9\). These candidates are automatically
odd. With residues indexed from 0 to 8 put
\[
             P=(6,10,8,0,4,2,3,7,5).
\]
The 18 possible transitions satisfy
\[
             P(z\bmod9)-P(n\bmod9)\ \ge\ 2(1-b)-9w.                  \tag{1}
\]
Here are the left-hand side minus the right-hand side, in increasing
order of \(n\bmod9\), for a transparent finite check:

| Pair | Recomputed nonnegative slack at each input modulo nine |
|---|---|
| \(\mathtt{10}\) | \(0,0,0,0,0,0,0,0,0\) |
| \(\mathtt{11}\) | \(3,6,0,12,6,0,3,6,0\) |

Summing (1) telescopes, with total endpoint contribution at most ten.
It gives \(9H\ge2Z-10\) for the count \(H\) of marked dates. A nondyadic
binary address cannot end in all ones, so it has infinitely many
\(\mathtt{10}\) pairs. The corresponding positive integer endpoints and
the marked \(q\)'s tend to infinity. Cycling the all-\(\mathtt{10}\)
transition takes all nine input residues and sees two marks in nine
steps, which explains the coefficient in this residue calculation.

The two scales in each mark actually give the same next state for \(q\)
and \(3q+1\); the odd count differs by one. The conclusion concerns
actual directed failures attached to a specified cut. Earlier results
already supply many tripling failures globally under nonconstancy.
The earlier local decoder extracts an odd tripling witness from any
given cut, either on its first eleven children or via an explicitly
rerouted scaled endpoint. The mod-nine count here locates ternary-unit
witnesses repeatedly on the specified unrerouted path. The local conclusion
alone does not preclude such a cut.
[Earlier local witness theorem](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/arithmetic/LOCAL_TRIPLING_WITNESS.md) · [Lean Assurance Lab, Paper 227](https://rstation.ai/problems/collatz/papers/227/v1)
