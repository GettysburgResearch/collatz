# Which exact ratios can repeat on a positive fraction of a cycle?

**PROPOSED written argument with a finite integer check.** Suppose every odd state of a positive primitive cycle is in \([s,4s)\), with s the minimum and p the odd period. Let \(2^{a_i}x_{i+1}=3x_i+1\), \(a_i\ge1\). Assume
\[
                         p\ge s^{1/3-o(1)}.                       \tag{1}
\]
For arbitrary such cycles this lower bound uses the external statement \(\mu(\log_2 3)\le3\) in [Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11), by multiplying the cycle equations. No form of Vojta's conjecture is used until the last corollary.

For a positive rational \(q\ne1\) and any nonzero shift h write
\[
             E(q,h)=\{i:x_{i+h}=q x_i\}.
\]
As \(s\to\infty\), uniformly in h the following hold.

1. If \(2/\sqrt[3]{3}<q<3^{4/3}/2\), or the reciprocal lies in this interval, then \(\#E(q,h)=o(p)\) for each fixed q.
2. For each fixed q admitting two hits separated by at most five odd steps at arbitrarily large s, \(\#E(q,h)=o(p)\).
3. Uniformly even over varying q, \(\#E(q,h)\le(1/6+o(1))p\).

The third conclusion uses the first finite list of return tests in §3 below. No general exclusion of recurrent ratios follows.

## 1. A modular test starting at an exact ratio

Pass to the reciprocal and reverse h if needed to assume \(1<q<4\). A ratio outside this range is impossible. Use \(q=A/B\) with positive coprime odd A,B. The same formulas work for **any pair of odd columns** that begin in ratio q, even if the date separation is unknown.

At a hit, index the two columns by \(t=0\) there. Fold each state by a tag \(1+w_t,\ w_t\in\{0,1\}\), into \(Y_t\in[2s,4s)\), and similarly \(Y'_t,w'_t\). Write \(2^{b_t}Y_{t+1}=3Y_t+1+w_t\), and use primes for the second column. The windings b are 1 or 2, and \(w_t\le w_{t+1}\) when \(b_t=1\), by positivity of the native valuation. Use the analogous restriction on the other column.

Put \(\gamma=\log_2 3,\ z_t=\log_2(Y_t/(2s))\), and \(N=\lceil\log_3(16s)\rceil\). One has \(z_{t+1}=z_t+\gamma-b_t+O(1/s)\). At \(t=0\), \(Y'_0=q2^{-k_0}Y_0\), \(k_0=\lfloor z_0+\log_2 q\rfloor\), since the original states were in ratio q and the folding factors are powers of two. Extend \(k_{t+1}-k_t=b'_t-b_t\) forwards and backwards. For \(|t|\le N\),
\[
 z'_t=z_t+\log_2 q-k_t+O(N/s),\qquad k_t\in\{0,1,2\}.
\]
Indeed \(0\le z_t,z'_t<1\), and \(0<\log_2 q<2\) is fixed. Define
\[
 D_t=B2^{k_t}Y'_t-A Y_t,\quad D_0=0,\quad
 2^{b_t}D_{t+1}=3D_t+B2^{k_t}(1+w'_t)-A(1+w_t).                  \tag{2}
\]

For a block of n departures starting at t let u,v be the two winding words and \(k=k_t\). Write \(\mathcal B(u)\) for all binary strings of length n respecting the internal monotonicity restrictions at the ones of u. Put
\[
 C_u(w)=\sum_{j=0}^{n-1}3^{n-1-j}2^{\sum_{l<j}u_l}w_j,\qquad
                   J=A C_u(w)-B2^k C_v(w').
\]
Over all \(w\in\mathcal B(u),w'\in\mathcal B(v)\) define \(m_+\) as the largest multiplicity of a residue of J modulo \(2^{\sum u}\), and \(m_-\) as the largest multiplicity modulo \(3^n\). These are bounds on the number of continuations from a known \(D_t\) or from a known \(D_{t+n}\), respectively. Indeed (2) iterates to
\[
 2^{\sum u}D_{t+n}=3^n D_t-J+\text{a constant fixed by }(q,k,u,v).
\]
In either direction the chosen strings determine the next D. Start at \(D_0=0\) and multiply the bounds over disjoint consecutive blocks in that direction, allowing \(O_n(1)\) leftover bits.

For a fixed choice of starting phase \(z\in[0,1)\) use the **ideal** triple
\[
 \begin{split}
  k&=\lfloor z+\log_2 q\rfloor,\\
  u_j&=\lfloor z+(j+1)\gamma\rfloor-\lfloor z+j\gamma\rfloor,\\
  v_j&=\lfloor z+\log_2 q+(j+1)\gamma\rfloor
                    -\lfloor z+\log_2 q+j\gamma\rfloor.
 \end{split}
\]
Take these as the arguments of \(m_\pm(z)\). Set
\[
                r_\pm(q,n)=\frac1n\int_0^1\log_2 m_\pm(z)\,dz.   \tag{3}
\]
For each fixed n the number of hit dates for the given ratio is bounded by
\[
              2^{N(\min(r_+,r_-)+o(1))}.                          \tag{4}
\]
To see this, use length-N segments in either direction. The ideal block phases \(z_0+t\gamma\bmod1\) at block starts are equidistributed uniformly in \(z_0\) since the step is \(n\gamma\) or \(-n\gamma\). Uniformity for intervals follows by sandwiching them between intervals with endpoints in a fixed fine grid. Only \(o(N)\) of the starts can lie within \(O(N/s)\) of any ideal cut for the two finite lists of floors. This follows by first taking a fixed small neighborhood, then shrinking it. Everywhere else the actual triple agrees with the ideal one. There are \(O_n(N+1)\) lists of ideal triples, by varying \(z_0\) between all translated cuts. The locations and actual triples at the exceptions cost \(2^{o(N)}\) choices by the binomial bound. Thus multiplying the respective maxima costs \(2^{N(r_\pm+o(1))}\).

The first column's tags and calendar recover \(Y_0\). In the forward test, two realizations would have difference divisible by \(2^{\sum b}\ge3^N/2\) by iteration and coprimality, using the positive phase correction. In the backward test the difference would be divisible by \(3^N\). Both yield uniqueness by the size of the folded interval. Distinct launches have distinct odd parts. This proves (4).

In particular a strict bound below \(\gamma/3\) for either rate proves \(\#E(q,h)=o(p)\) by (1).

## 2. A whole interval of ratios

At \(n=1\) the forward multiplicity is at most two, by reducing modulo two and using A odd. If \(b_t=2,\ k_t=1\), the four possible J are all distinct modulo four. The ideal phase interval where this happens has length
\[
  \left|[2-\gamma,1)\cap[1-\log_2 q,2-\log_2 q)\right|.
\]
This exceeds \(1-\gamma/3\) precisely in the stated open range \(2/\sqrt[3]3<q<3^{4/3}/2\). Thus the first assertion follows.

## 3. Testing all possible short returns

Suppose two dates in \(E(q,h)\) are separated by \(1\le t\le5\) odd steps. For their two length-t **native** words u,v the return equations are
\[
       2^{\sum u}x_{i+t}=3^t x_i+C(u),\qquad
       2^{\sum v}q x_{i+t}=3^t q x_i+C(v),
\]
where \(C(u)=C_u(\mathbf 1)\) uses the same carry formula with native inputs. If the multipliers differ, these equations determine \(x_i\) uniquely for the fixed q. Thus for arbitrarily large s at least one of the finitely many word pairs has equal sums and \(q=C(v)/C(u)\).

For the third assertion q can vary, so a single return would not suffice. If \(\#E(q,h)\ge(1/6+\eta)p\) for fixed \(\eta>0\), at least \(\eta p\) of the consecutive gaps between its hits have length at most five, since at most \(p/6\) gaps are at least six. Two of these gaps have the very same pair of words, with distinct starts. Thus the same equal-sum and intercept conditions hold **in that cycle**, fixing q to the finite list.

For a word u set \(d_j(u)=3^j2^{-\sum_{\ell<j}u_\ell}\), \(0\le j\le t\). The width condition also requires
\[
 \max\{d_j(u),q d_j(v):0\le j\le t\}
     \le 4\min\{d_j(u),q d_j(v):0\le j\le t\}.                     \tag{5}
\]
Indeed all states divided by \(x_i\) differ from these numbers by \(O(1/s)\) for fixed t. With finitely many candidates, every strict violation is eventually impossible.

The integer script check_rays.py enumerates the candidates \(1<q<4\) passing (5) and equal sums. At each first appearance it certifies \(\min(r_+,r_-)<0.528<\gamma/3\) for at least one n.

| native return t | new candidate ratios | largest block n needed |
|---|---:|---:|
| 2 | 3 | 6 |
| 3 | 18 | 7 |
| 4 | 110 | 8 |
| 5 | 544 | 11 |

There is no candidate at \(t=1\). To check (3) exactly partition by \(x=2^z\) in \([1,2)\), using all cuts \(2^l/3^j\) and \(2^l/(q3^j)\) there for \(0\le j\le n\). Both words and k are constant on each interval with the left endpoint included. Its phase length is the binary logarithm of the ratio of the two endpoints. For a positive rational \(a/b\ge1\), the upper bound on \(4096\log_2(a/b)\) used for both this length and the log multiplicity is
\[
         \operatorname{bitlength}(a^{4096})-
               \operatorname{bitlength}(b^{4096})+1 .
\]
All tests use integer arithmetic. Equations (4) and (1) now give the second and third assertions.

## Corollary with the additional Vojta hypothesis

Under both (1) and the separate hypothesis in [RAYS](RAYS.md), for every fixed \(\delta>0\) every nonzero shift h has at most \((1/6+o(1))p\) dates with \(R(x_i x_{i+h})\le s^{2-\delta}\). The same holds with the condition \(\gcd(x_i,x_{i+h})\ge s^\delta\). Indeed any sequence violating either bound would have the same excess on one exact ratio per shift up to \(o(p)\) exceptions, by RAYS. Larger-spacing returns at other rational slopes remain possible by this argument.

## Extension to a vanishing proportion of large visits

Under (1) allow \(o(p)\) marked states \(x_i\ge4s\), without bounding their heights. Conclusions 1 and 3, the \(o(p)\) bound for each of the 675 candidate ratios and its reciprocal, and the radical corollary all persist. For conclusion 2 require both short paths to be free of marks. The proof for varying q still uses two short gaps of the same native words, since only \(o(p)\) of the gaps of at most five steps can meet a mark in either column.

Here are the changes to §1. Discard \(o(p)\) potential hit dates to have both columns unmarked at dates \(0,\pm N\) relative to the hit and only \(o(N)\) marks in both full windows together. This follows by averaging the number of marks over **all** p starts and taking the cutoff to zero sufficiently slowly as a fraction of N. The count (4) applies to the retained dates.

On every site fold by a possibly negative integral grade g, with \(Y=2^g x\in[2s,4s)\). The phase updates and bounds on b and k persist. In (2) replace each \(1+w\) by the actual tag \(2^g\). The quantity D may be dyadic at marked dates. Record all marked positions and grades at cost \(2^{o(N)}\) choices. Indeed each run of r marks has first grade \(-1\). Each next grade falls by at most one since \(a_i\ge1,\ b_i\le2\). The nonnegative deficits from a fall of one sum to at most r over a run, yielding at most \(4^r\) choices by the composition bound. The masks have subexponential count by the binomial bound.

Use the modular multiplicity estimates only on n-blocks whose departures and both endpoints are unmarked in both columns. There are \(o(N)\) other blocks for fixed n. Their remaining bits can be given explicitly at cost \(2^{o(N)}\), propagating D by the exact dyadic recurrence across them in either direction. The divisibility test recovering \(Y_0\) still works since equal tags cancel and the full segment has integer endpoints. This proves the extension, using the corresponding [RAYS extension](RAYS.md#extension-to-a-vanishing-proportion-of-large-visits) for the final radical implication.
