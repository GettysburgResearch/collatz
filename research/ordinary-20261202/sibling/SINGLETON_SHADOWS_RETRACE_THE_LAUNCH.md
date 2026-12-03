# Why the singleton fallback retraces the preceding triples

**Elementary obstruction.** The geometric reduction of nonsingleton triples and the two-singleton construction cannot be iterated as a strictly decreasing selector, even if one waits through arbitrarily many singleton exits before applying the reduction. This concerns these two operations on positive ordinary integers. It leaves other paths to a smaller member of a component open.

Use the shortcut map on positive integers. Write a maximal odd-run entry as \(x=2^m a-1\) with \(a\) odd. Its last odd input maps to \(3^m a-1\). When \(3^m a\equiv3\pmod4\), exactly one even input follows. The next entry is then \(F(x)=(3^m a-1)/2\), and the ordinary trajectories of \(x\) and \(2x+1\) merge. The upper neighbor \(2x+1\) has a run one step longer and its exit is nonsingleton, since its crest is \(3^{m+1}a\equiv1\pmod4\). These physical comparisons and the geometric reduction below are proved in the [least-core crossing](../coordinator/LEAST_CORE_CROSSING.md) and [nonsingleton descent](GEOMETRIC_DESCENT_OF_NONSINGLETON_TRIPLES.md) notes.

Let \(x_0=N\) be an odd multiple of three. Suppose \(x_0,x_1,\ldots,x_r\) all have singleton exits, with \(x_{i+1}=F(x_i)\). Write \(x_i+1=2^{m_i}a_i\). For \(0\le i<r\) define
\[
                    P_i=2x_{i+1}+1=3^{m_i}a_i .
\]
These are genuine same-component triples. Here \(3\nmid a_i\), since \(x_0\equiv0\pmod3\) and each later entry is \(1\pmod3\). Thus \(v_3(P_i)=m_i\). Each \(P_i\) has a nonsingleton exit, because its half-neighbor \(x_{i+1}\) has a singleton exit.

Whenever \(m_i\ge2\), apply the geometric reduction to \(P_i\). Its intermediate source \(2^{m_i}a_i-1\) is exactly \(x_i\). For \(i=0\) this is already the triple \(N\). For \(i>0\) this is a ternary unit congruent to one modulo three. Its singleton exit chooses its upper neighbor \(2x_i+1=P_{i-1}\). Consequently every applicable backward reduction on these shadows is exactly
\[
            P_{r-1}\longrightarrow P_{r-2}\longrightarrow\cdots
                 \longrightarrow P_0\longrightarrow N .
\]
In particular taking the first shadow and immediately reducing it makes a two-cycle of proposed comparison **operations** on positive integers. The physical Collatz trajectories of the two integers merely merge. A strict ordering of any kind cannot decrease on both directed operations.

For every prescribed exact ternary valuation \(h\ge1\), initial run length \(m\ge2\), and number \(r\ge1\), arbitrarily large positive triples realize such a chain with \(m_0=m\), and \(m_i=2\) for \(1\le i\le r\). Prescribe the binary shortcut word \(1^{m_0}0\,1^{m_1}0\cdots1^{m_r}01\). Any prescribed word of length \(k\) picks one source residue modulo \(2^k\): changing a lift by \(2^k\) changes the value after its first \(k\) prescribed steps by the odd number \(3^q\), with \(q\) odd steps. Independently prescribe \(N\equiv3^h\pmod{3^{h+1}}\), and apply the Chinese remainder theorem. All admissible positive lifts realize the claimed forward runs.

There is an additional obstruction to waiting for the first nonsingleton exit and charging its lower neighbor to the starting triple. Given any \(h\ge2\), any factor \(B>0\) and any prescribed minimum waiting length, take all singleton runs to have length two and append a length-two nonsingleton run. Prescribe its launching entry \(x_r\equiv3\pmod{16}\) by appending the binary decisions \(1100\). All preceding entries have \(x_{i+1}=(9x_i+5)/8>(9/8)x_i\), so all the shadow cores \((x_i+1)/4\) exceed \(N/3^h\). At the first nonsingleton exit the lower neighbor \(L=(x_r-1)/2\) is an actual odd triple. Since \(x_r=(9a_{r-1}-1)/2\), it has \(v_3(L)=1\). Choosing \(r\) large makes both \(L>BN\) and \(L/3>B N/3^h\). The same CRT argument gives arbitrarily large ordinary examples at that fixed word. Thus the first departure from the singleton chain can produce a triple of arbitrarily larger size and core, even though it is a valid physical merger. No colors or infinite trajectories are asserted for these finite examples.

## Restarting at that first nonsingleton

Consider the stronger rule for an odd triple with a singleton launch. Follow its actual orbit to the first nonsingleton run entry \(x\) and restart from the odd part of \((x-1)/2\). The following holds for **any prescribed number \(K\) of restarts**, factor \(G>1\) and initial exact ternary valuation \(h\ge1\). There are arbitrarily large ordinary inputs for which all \(K\) restarts exist and each new triple, as well as its bare smooth core, exceeds \(G\) times its respective predecessor. Thus even waiting for multiple actual exits does not provide a bounded-stage payment.

Use a native block of \(b\) consecutive length-two singleton runs followed by one length-two nonsingleton with exactly two even inputs. The raw word is \((110)^b1100\), with an odd sentinel after the last block. If the block's entry is \(t\), its first \(b\) run edges act by \(S(t)=(9t+5)/8\). Write \(x=S^b(t)\) for its last run entry. The exit through exactly two evens reaches the next block entry
\[
                D(x)=(9x+5)/16 .
\]
Here \(x\equiv3\pmod{16}\). Its lower neighbor \(L=(x-1)/2\) is odd with \(v_3(L)=1\), because it follows a length-two singleton. To see the restart really follows the subsequent intended block, write \(x=4a-1\), where \(a\equiv1\bmod4\) and \(D(x)\) is odd. Then \(L=2a-1\) has a singleton first exit to \(z=(3a-1)/2\). This \(z\) is odd and \(Tz=(9a-1)/4=D(x)\). In particular the second run from \(L\) adds one initial odd input to the first run of the next block. It has the same exit type. The rest of the forward runs now agree literally, and the first nonsingleton from \(L\) is the terminal one in the next block.

Write \(L_j\) for the lower neighbor in block \(j\), starting with \(t=N\). Since \(S^b(t)>(9/8)^bt\), one has
\[
 L_1>\tfrac12(9/8)^bN-\tfrac12,\qquad
 L_{j+1}>\lambda L_j+(\lambda-1)/2,\qquad
 \lambda=\tfrac9{16}(9/8)^b .
\]
The second inequality follows by applying \(S^bD\) to \(2L_j+1\). Take \(b\) so both \((9/8)^b/2\) and \(\lambda\) exceed \(G\). The first inequality gives \(L_1>GN\) for all sufficiently large lifts. All later ratios exceed \(G\). Each \(L_j\) has core \(L_j/3\), while \(N\) has core \(N/3^h\). Prescribe \(K\) blocks, a final odd sentinel, and \(N\equiv3^h\bmod 3^{h+1}\) by CRT. This proves all the physical and size assertions at once. At fixed \(h,b\) a positive lift of \(O(3^{h+1}2^{(3b+4)K+1})\) suffices, giving failure through a number of restarts of order at least \(\log N\) along an unbounded sequence. An infinite repetition of this expanding word has a negative rational fixed point in the binary integers, so these finite witnesses cannot be identified with one positive integer.

A small actual example of the restart is \(27\longmapsto111\longmapsto159\longmapsto303\). The first nonsingleton run entries in those three comparisons are \(445,319,607\); the odd parts of their lower neighbors give exactly the listed triples. The example eventually reaches 1. The preceding theorem allows growth for every fixed number of restarts, without deciding an unlimited, input-dependent iteration. [Exact positive replay](check_singleton_restart.py)
