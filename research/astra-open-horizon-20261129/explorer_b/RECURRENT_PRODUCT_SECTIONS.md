# A recurrent affine section for a fixed ordinary multiplier

**Written theorem, with a separately replayable finite sharpening.** Fix any integer \(p>1\) coprime to six. Compare the actual shortcut map \(T\) on a binary-Haar input \(x\) and the input \(px+d\), \(d\in\mathbb Z\). There is an integer \(1-p\le d_p\le0\), depending only on \(p\), such that from **every** such initial line there are almost surely infinitely many stopping dates \(t\) with
\[
     a_t(px+d)=a_t(x),\qquad T^t(px+d)=pT^t(x)+d_p.                 \tag{1}
\]
Each successful finite prefix establishes both equalities for **every ordinary positive lift whose two starts are positive**. From the line with initial offset \(d_p\), successive returns give iid finite word blocks. At each return the remaining binary digits are fresh. Every sufficiently late return on a Haar path has strictly contracting ordinary slope \(3^{a_t}/2^t\); this uses \(a_t/t\to1/2\) for its base, not a fresh independent grade law conditioned on a particular return.

For each of the 85 integers \(5\le p\le257\) coprime to six, the finite positive certificates below give \(d_p=0\) as a valid choice. Hence for all these multipliers, including \(5,7,11\), the two actual maps satisfy \(T^t(px)=pT^t(x)\) at infinitely many binary-Haar stopping dates, with matching odd grades. Across all multipliers the argument proves a unique recurrent communicating class and an interval containing one of its offsets. Membership of the origin section in that class for every multiplier is open here.

This concerns the affine relation **between** two distinct endpoints, not the equality of the two endpoints themselves: searching for \(T^i(px)=T^j(x)\) is a separate question. Ordinary inputs are countable in the Haar space. For example, \(x=1,p=5\) has no positive-time return to the origin line despite both ordinary trajectories entering the standard cycle; their bounded values eventually cannot remain in ratio five.

## 1. The countable state chain and its clock

At a binary prefix the second current state \(y\) and first current state \(z\) satisfy the affine identity
\[
       v_r y=u_r z+h,\qquad
       u_r=p3^{\max(r,0)},\quad v_r=3^{\max(-r,0)},\quad h\in\mathbb Z,
\]
where \(r\) is the excess in second-arm grade over the first-arm grade, allowing the displayed initial slope for any initial \(r\). From an integer-offset line the initial state is \((0,d)\). The next first-arm bit \(b\) is fair conditional on the entire exposed history. The second bit \(c\) is \(b+h\bmod2\), since both coefficients are odd. On the chosen physical branches \(z'=(3^bz+b)/2,\ y'=(3^cy+c)/2\), and
\[
 r'=r+c-b,\qquad
 h'=\frac{3^{b+c}h+3^b v_r c-3^c u_r b}
           {2(3^b v_r/v_{r'})}.                                      \tag{2}
\]
Indeed the common multiplier of \(u_{r'},v_{r'}\) before normalization is \(3^b v_r/v_{r'}\). This factor divides the numerator: on scalar ternary valuations split by the signs of \(r,r'\), or substitute the integer affine tail coefficients obtained from a lifted positive prefix. For the direct six cases, if \(b=c=0\) then \(h'=h/2\), and if \(b=c=1\) then \(h'=(3h+v_r-u_r)/2\). When \(b=1,c=0\), the numerator after canceling powers of three is \((h-u_r/3)/2\) for \(r>0\) and \((3h-u_r)/2\) otherwise. When \(b=0,c=1\), it is \((3h+v_r)/2\) for \(r\ge0\) and \((h+v_r/3)/2\) otherwise. Parity gives the final division by two. Thus these states form a countable time-homogeneous Markov chain; future bits of \(z\) are fair also at finite stopping times.

The embedded grade jumps are iid fair signs. At a current level \(r\) the time before the next jump has conditional expectation at most \(V_p(r)+2\), where \(V_p(r)=v_2(p3^r-1)\) for \(r\ge0\), and \(V_p(r)=v_2(p-3^{-r})\) otherwise. Indeed a run of \(k\) identical parities is exactly an equality of the two current states modulo \(2^k\). The odd affine slope difference, after multiplication by an odd denominator, has valuation \(V_p(r)\); a fresh unrestricted dyadic base gives probability at most \(\min(1,2^{V_p(r)-k})\). The two parity bits at a known impending jump are opposite; their two orientations have equal conditional probability. This proves the embedded-walk assertion without independence of its holding times. [Detailed binary-prefix argument](PRODUCT_ORBIT_DESCENT.md)

Let \(H_J\) be the time for \(J\) jumps starting at level zero. Uniformly for \(R\ge1\),
\[
 \sum_{|r|\le R}(1+V_p(r))\ll R+\log(2p).                            \tag{3}
\]
For each \(\ell\ge3\), a level with \(V_p(r)\ge\ell\) lies in at most one residue class modulo \(2^{\ell-2}\), by the order of three modulo \(2^\ell\). There are at most \(1+O(R2^{-\ell})\) such levels. The maximal possible valuation here is \(O(R+\log(2p))\) by the ordinary size of the nonzero integer numerator of \(p3^r-1\). Sum the divisibility counts, with \(\ell=1,2\) treated trivially.

Write \(S_i\) for the level after \(i\) jumps. A binomial law on its parity lattice is symmetric and unimodal with largest atom \(O((i+1)^{-1/2})\). Integrate (3) on the superlevel sets of its masses, which are centered intervals on that lattice. The sum over the containing integer interval is an upper bound, and its length costs at most twice the number of allowed parity points plus a constant. Therefore
\(\mathbb E(1+V_p(S_i))\ll 1+\log(2p)/\sqrt{i+1}\), giving
\[
                     \mathbb E H_J\ll J+\sqrt J\log(2p).              \tag{4}
\]
Unlike the estimate uniform from *arbitrary* initial grades at growing prime multipliers, this bound from grade zero requires no exceptional multiplier removal.

## 2. Occupation at the balanced grade

We first prove existence of a recurrent state for the chain started at \((0,0)\). Let \(D_t\) be its physical grade level. For fixed \(p\) and all large \(N\),
\[
 c\sqrt N\le\sum_{t=0}^{N-1}\Pr(D_t=0),\qquad
 \sum_{t=0}^{N-1}\Pr(|D_t|\le u)
       \ll [u+1+\log(2p)]\sqrt N \quad(u\ge0).                         \tag{5}
\]
For the upper bound, until physical date \(N\) there have been at most \(N\) jumps. Each visit of the embedded walk to \(r\) costs at most \(V_p(r)+2\) physical steps in conditional expectation, including an unfinished final hold by extending it. The expected number of embedded visits to any \(r\) in the first \(N+1\) positions is \(O(\sqrt N)\), by summing the binomial atom bound. Now sum (3), treating \(u<1\) directly.

For the lower bound, \(L_J=\sum_{i<J}1_{S_i=0}\) has \(\mathbb E L_J\ge c_0\sqrt J\) and \(\mathbb E L_J^2\le C_0 J\). The former follows from the lower central binomial bound at even dates; for the latter sum the return probabilities \(O((i+1)^{-1/2}(j-i+1)^{-1/2})\) over \(i\le j<J\). Choose \(J=\lfloor\eta N\rfloor\) with a sufficiently small absolute constant \(\eta>0\). By (4) and Markov, \(\Pr(H_J>N)\le C\eta+o_p(1)\). Cauchy–Schwarz bounds the corresponding discarded expectation of \(L_J\) by \(\sqrt{C_0J(C\eta+o_p(1))}\), at most \(c_0\sqrt J/2\) for this choice and large \(N\). All earlier embedded visits, if \(H_J\le N\), occupy distinct physical dates before \(N\), proving the lower bound.

At a balanced date its state offset is the integer \(h_t=E_t(px)-pE_t(x)\) of the physical affine formulas \(T^t z=3^{a_t(z)}2^{-t}z+E_t(z)\). For the binary-Haar input \(E_t\) is defined from the finite word exactly as on every positive lift. There is a finite \(C_p\) with
\[
        \sum_{t<N}\mathbb E\big[\sqrt{|h_t|}\,1_{D_t=0}\big]\le C_p\sqrt N.    \tag{6}
\]
To verify the needed dependence, on either arm expand
\[
  E_t(z)=\sum_{j=0}^{t-1}\frac{b_j}{2}
               \prod_{j<i<t}\frac{3^{b_i}}2,\qquad b_i=T^i(z)\bmod2 .
\]
After taking square roots, sum the square roots of the individual nonnegative terms. For the term with \(u=t-1-j\) future coefficients, \(D_t=0\) requires \(|D_{t-u}|\le u\). Conditional on the complete history of both arms through that earlier date, each arm's next \(u\) bits separately form a fresh fair word, since its slope in the remaining input is odd. The expectation of the square root of the product is then \(\rho^u\), \(\rho=(\sqrt{1/2}+\sqrt{3/2})/2<1\). Drop the first factor \(b_j/2\), sum over \(t,u\) and use (5):
\[
 \sum_{t<N}\mathbb E[\sqrt{E_t(z)}\,1_{D_t=0}]
       \ll \sqrt N\sum_{u\ge0}\rho^u\,[u+1+\log(2p)] .
\]
Apply this to both arms, with coefficient \(\sqrt p\) for the first, to get (6). An unconditional correction moment at a single date would not justify this conditional-occupation estimate.

For \(K\) large in terms of \(p\), (5) and (6) imply at least \(c\sqrt N/2\) expected visits through time \(N\) to the finite set \(\{(0,h):|h|\le K\}\). A transient state has finite expected total number of visits from any start: after first arrival its number of visits has a geometric upper bound with return probability strictly less than one. If every state of the finite set were transient the expected visits would stay bounded as \(N\to\infty\). Hence some \((0,d_*)\) is recurrent. Moreover every given state is null recurrent if recurrent: the expected visits to a fixed grade up through \(N\) from any fixed grade-zero start are \(O_p(\sqrt N)\) by the same holding-time bound. In particular a recurrent grade-zero state has infinite mean return time; the iid finite return blocks cannot be assigned a finite mean duration.

## 3. A unique class and its bounded ordinary offset

Couple the chains from any two integer offsets \((0,d)\) and \((0,d_*)\) using the **same base** \(x\). Their second arms start at \(px+d\) and \(px+d_*\), which differ by a fixed ordinary integer. Because the multiplier is odd the common source parameter is Haar on \(\mathbb Z_2\). Counted additive fusion says that at an almost surely finite date these second arms reach the same state with equal odd counts. It is enough to let the available fresh-bit horizon grow in the bound \(O((1+\sqrt{\log(2+|d-d_*|)})/\sqrt t)\). The unchanged first arm then gives identical affine sections, including \(h\), at this and all later dates. On the coupled chain started at its recurrent state, visits to that state occur infinitely often almost surely, so they do also from \((0,d)\). From any grade the embedded symmetric walk hits grade zero almost surely; its finite holding times preserve this assertion in physical time. There is consequently exactly one recurrent communicating class. This does not claim every initial state itself is recurrent. [PR146, actual counted additive fusion](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md)

There is deterministic positive-probability steering into \(1-p\le h\le0\) from any balanced section, always returning to balance after one block. If \(h\) is even use both even, giving \(h/2\). For odd \(h\), use first \(b=1,c=0\) to reach grade \(-1\) with offset \((3h-p)/2\ne0\). Use both even until this integer is odd. Then \(b=0,c=1\) returns to balance, with offset
\[
                h'=\frac{\operatorname{odd}(3h-p)+1}2,
 \qquad \operatorname{odd}(m)=m/2^{v_2(m)} .
\]
For positive odd \(h\), if \(3h-p>0\) then \(h'\le(3h-p+2)/4<h\); otherwise \(h'\le0\). For \(h=-k<0\), the new \(k'=(\operatorname{odd}(3k+p)-1)/2\) is nonnegative and at most \((3k+p-2)/4\), strictly below \(k\) for \(k\ge p\) and still less than \(p\) for \(k<p\). Even steps decrease magnitude. Thus a finite steering path reaches the strip. Every finite path from a recurrent state stays in its recurrent class, so the class contains a \(d_p\) in the strip. This proves (1) and the iid return-block assertion by the strong Markov property.

For a supplied \(p\), to certify the origin itself as recurrent it suffices to give **a finite forward path to \((0,0)\) from every \((0,h)\) in this strip**. The target is then accessible from a recurrent state and belongs to its class. A single nontrivial return word from the origin, or its always present pure-even self-transition alone, is insufficient for this inference. The [finite certificate checker](check_recurrent_sections.py) finds actual paths by reverse graph search, then independently replays each saved path forward by finite integer affine traces on two explicit positive input lifts. Only the finite certification step is computer-assisted. For these 85 multipliers the independent ordinary replay checked 11,093 strip offsets on 22,186 two-arm lifts, with maximum certificate length 28. Ordinary and optimized Python agreed on the complete route digest. These finite witnesses do not classify larger multipliers.

Equivalently a return word at the origin consists of equal-length, equal-grade native words \(u,v\) with cleared affine intercepts \(A_v=pA_u\). With \(p\) odd this intercept equality also makes their native input residue classes correspond under multiplication by \(p\). A strict contraction certified this way supplies \(T^t(pn)=pT^t(n)\) with \(T^t(n)<n\) for large positive lifts on its cylinder, giving exact product-preserving descent without lookahead. From (1), even for uncertified \(p\), sufficiently late return prefixes on the recurrent line have negative average log slope by the ordinary fair parity strong law.

**The terminal arithmetic.** On two ordinary starts entering the standard cycle the difference of their native odd counts stays bounded. On a standard first arm and a nonstandard second arm it grows at least linearly: after the second arm's attained odd global minimum \(m\ge3\), its odd fraction has lower limit at least \(\log2/\log(3+1/m)>1/2\), by the exact positive product along the true tail. Thus zero upper linear speed of the grade difference on **postminimum ordinary** standard factor sources would be a closing ingredient for that pair. Finite prefixes drawn from the recurrent Haar process do not supply it. In particular simply requiring origin returns forever would contradict some genuine all-standard pairs. [PR217, deterministic minimum product bound](https://github.com/GettysburgResearch/collatz/blob/3d700eaf6aac6617cab81b59cbeb8f75c5d38aaf/research/astra-collision-factor-bridge-20261128/collision/CRITICAL_TAIL_WITHOUT_PACKING.md)
