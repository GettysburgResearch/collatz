# Counting whole grades of exact predecessors

**PROPOSED written theorem.** Here r counts shortcut steps and j
counts odd departures. We obtain an asymptotic for the **number of
positive starts** at prescribed values of both counts, with their
actual target fixed. For an escaping component there is an analogous
formula in which the counts are signed differences from a chosen
orbit. This uses [MARKED §4](../section/MARKED.md) and the elementary
single-orbit estimate in [CLOCK §3](../section/CLOCK.md).
For positivity in the fixed-target and component assertions we
use an additional external theorem specified in §5.

Use the shortcut \(T(2x)=x,\ T(2x+1)=3x+2\) and put
\[
   p_r(j)=2^{-r}\binom rj,\qquad
   \nu=\log 2-\tfrac12\log3 .
\]
The binomial weights vanish outside \(0\le j\le r\).
Logs are natural unless a base is specified.

For a fixed positive odd target y prime to three, let
\(N_y(r,j)\) count positive integers x whose **first** visit to y
takes r steps with j odd departures, including a possible visit
at time zero. There is a constant \(M_y>0\) such that for every
fixed \(B>0\), uniformly as \(r\to\infty\) with
\(|j-r/2|\le B\sqrt r\),
\[
 \boxed{\displaystyle
     N_y(r,j)\sim M_y\, y\, 3^{-j}\binom rj .}                     \tag{1}
\]
In particular, all these counts are eventually positive. More
generally the constants below are allowed to vanish.

## 1. Two choices of labels

Use either of the following systems throughout.

* Choose a set V of positive targets with
  \(\#(V\cap I)=O(N^{1-\eta})\) in every interval I of N
  consecutive positive integers, for some \(\eta>0\).
  Keep the starts hitting V. Their label \((\lambda,r,j)\)
  is the first target hit and the two counts before arrival.
  Put \(a_\lambda=\lambda\).
* Keep the starts on all nonrepeating positive trajectories.
  Equivalence means that the trajectories eventually meet,
  possibly at different times. In each component \(\lambda\)
  choose an arbitrary root \(b_\lambda\) on it.
  Write \(Q_n(x)\) for the odd count through n steps.
  Given \(T^m x=T^n b_\lambda\), put
  \[
        r=m-n,\qquad j=Q_m(x)-Q_n(b_\lambda).
  \]
  Both numbers are independent of the meeting chosen because
  the trajectories do not repeat. Here V is empty. Define
  \[
        a_\lambda=b_\lambda
            \prod_{\substack{t\ge0\\T^t b_\lambda\ {\rm odd}}}
             \left(1+\frac{1}{3T^t b_\lambda}\right).
  \]

For each kept x define \(\xi(x)\) by the same corrected product
starting at x and stopping on arrival in V, or continuing forever
in the component case. The single-orbit estimate in CLOCK gives
\[
                 x\le\xi(x)\le C_0 x                             \tag{2}
\]
for an absolute constant \(C_0\). Indeed the states before
arrival are distinct, and the sum of their reciprocals is
bounded by summing the interval estimate in dyadic octaves.
A nonrepeating positive trajectory escapes to infinity.
In either system the exact height at a label is
\[
           \xi(x)=H_{\lambda rj}=a_\lambda\,2^r 3^{-j}.            \tag{3}
\]
This follows by multiplying the updates. In the component
case apply them through the meeting and then use the same
infinite tail. Prepending a step of parity e to a kept start
increases \((r,j)\) by \((1,e)\), except at a source in V.

## 2. Row masses and a local formula

Let \(N_{\lambda rj}\) be the number of kept inputs at that
label and
\[
                 W_{\lambda rj}=N_{\lambda rj}/H_{\lambda rj}.
\]
Use zero at all empty labels. Then \(0\le W\le1\) by (2),
and W vanishes below height one. There are constants
\(M_\lambda\ge0,\ \sum_\lambda M_\lambda\le\nu\) with
\[
   \sup_{r\in\mathbb Z}\ \sum_{\lambda,j} W_{\lambda rj}<\infty,
        \qquad
   \lim_{r\to-\infty}\sum_{\lambda,j} W_{\lambda rj}=0 ,
\]
\[
       \lim_{r\to\infty}\sum_{\lambda,j}
          |W_{\lambda rj}-M_\lambda p_r(j)|=0.                   \tag{4}
\]
For each fixed \(c>0\) there is also the local statement
\[
       \lim_{r\to\infty}\sqrt r\sum_\lambda
           \sup_{j:H_{\lambda rj}\ge e^{cr}}
           |W_{\lambda rj}-M_\lambda p_r(j)|=0 .                 \tag{5}
\]
In particular every central window of (1) is covered by
taking \(c<\nu\). By Stirling's formula the binomial mass on
this window is bounded below by a positive constant depending on
B times \(r^{-1/2}\).
There is a uniform bound at **all** heights, including for signed r,
\[
             W_{\lambda rj}\ll (1+\log H_{\lambda rj})^{-1/2}
                   \qquad (H_{\lambda rj}\ge1).                 \tag{6}
\]
All sums here count every positive input at most once. The
weights \(H^{-1}\) give no approximation error from rounding
the real height of an integer.

## 3. The source supported on labels

Define
\[
            D_{\lambda rj}
             =\sum_{\text{x at this label}}
                 \frac{3\,1_{x\equiv2\bmod3}-1}{\xi(x)} .
\]
We first claim that for every fixed \(A\ge0\)
\[
        \sum_{\lambda,r,j}
          (1+\log^+ H_{\lambda rj})^A |D_{\lambda rj}|<\infty.    \tag{7}
\]
The absolute values are taken **after** grouping by the
full label.

Here are details of the use of MARKED. On odd inputs in an
octave \([X,2X)\), for any centered bounded function of the
input trit and any function of norm at most one on labels,
the sum of their product times \(X/\xi(x)\), taking zero
on omitted x, is \(O_B(X(1+\log X)^{-B})\) for every B.
To see this, take \(q=\lfloor\delta\log_2 X\rfloor\) full
odd gaps and use the clock t and terminal odd integer Y.
The exponent \(\delta>0\) is fixed sufficiently small in terms
of the sparsity exponent of V. Visits to V strictly before
the epoch cost \(O(X^{1-\epsilon})\) inputs. Indeed, a total
of more than \(4q\) halvings costs this much by the binomial
tail on free bits. For each parity prefix through at most
\(4q\) steps its output is injective on the prescribed inputs,
in an interval of length \(O(X(3/2)^{4q})\).
Sum the sparsity bound over \(O(2^{4q})\) prefixes. This
also covers an intermediate even target.

Outside this exceptional set, both retention and the label
are determined by \((t,Y)\), using the label of Y and adding
\((t,q)\). The weight \(X/\xi\) is then determined by (3).
One may clip it at one in constructing the test. By MARKED §4
the centered input trit has negligible correlation with any
such bounded test. The parameter in MARKED can equally be
chosen using the number of odd inputs, changing q by a bounded
amount, or one may start with that choice. The same proof
works on intervals \([U,2U)\) with nonintegral endpoints.

For all inputs in the octave split \(x=2^h z\) with z odd.
The terms with \(h>(\log_2 X)/2\) cost \(O(\sqrt X)\).
Otherwise use the odd test on z in
\([2^{-h}X,2^{1-h}X)\) with centered trit function
\(3\,1_{2^h z\equiv2\bmod3}-1\). Up to a hit of V in the
initial even steps, add \((h,0)\) to the label of z,
and use \(2^{-h}X/\xi(z)\). For a fixed h and a fixed step
within that initial run, the map is injective in z and its
outputs are at most \(2X\). Thus these extra early hits
cost \(O((1+\log X)^2 X^{1-\eta})\) inputs. Summation over h
gives the same claimed estimate on the whole octave.
Choose the signs on labels to get the sum of absolute
values for the contribution of this octave to D. Divide by X
and sum using (2), with \(B>A+2\), proving (7).

For a source \(x\in V\), put a boundary mass \(1/x\)
at \((x,0,0)\). If \(Tx\) is kept, subtract the mass
\(3^e/(2\xi(Tx))\) at the label of \(Tx\) advanced by
\((1,e)\), where \(e=x\bmod2\). Denote the combined
boundary array by P. These terms obey the estimate (7)
by sparsity of V, since their heights are comparable to x
and their absolute weights at most \(1/x\). They are absent
in the component case.

Every y has predecessor \(2y\) and has predecessor
\((2y-1)/3\) exactly if \(y\equiv2\bmod3\). Therefore
\[
 \begin{split}
 W_{\lambda rj}
   &=\tfrac12 W_{\lambda,r-1,j}+\tfrac12 W_{\lambda,r-1,j-1}
                    +F_{\lambda rj},\\
 F_{\lambda rj}
   &=\tfrac12 D_{\lambda,r-1,j-1}+P_{\lambda rj}.
 \end{split}                                                       \tag{8}
\]
The second term on the first line and the D term together
give the mass of the actual odd predecessors before the boundary
correction. The array F is absolutely summable with every weight
in (7), since the height ratio for the shift is \(2/3\).

## 4. The binomial convolution

At each label iterate (8) n times. The residual from row
\(r-n\) is bounded by
\[
      \Pr\{ H_{\lambda rj}\,2^{-n}3^{J_n}\ge1\},
              \qquad J_n\sim{\rm Binomial}(n,1/2),
\]
since W is bounded by one and vanishes below height one.
This tends to zero by the positive drift \(\nu\).
Consequently
\[
            W_{\lambda rj}
            =\sum_{u\le r}\sum_{v\in\mathbb Z}
                         F_{\lambda uv}\,p_{r-u}(j-v).           \tag{9}
\]
Absolute summability of F gives both row bounds in §2. Take
\(M_\lambda=\sum_{u,v}F_{\lambda uv}\). In counting
\(\ell^1\) over j, the distance between \(p_r\) and
\(p_{r-u}(\cdot-v)\) tends to zero for each fixed \(u,v\).
Indeed a unit shift costs at most twice the maximum mass by
unimodality, and changing the time by one averages two adjacent
shifts. Truncate the absolutely summable source and then
remove the truncation to obtain (4). In particular
\(M_\lambda\ge0\) since the row masses are nonnegative.

For (5), a unit shift costs \(O(1/r)\) in supremum norm,
by Fourier inversion and
\(\int_{-\pi}^{\pi}|t||\cos(t/2)|^r\,dt=O(1/r)\).
Thus a fixed finite part of the source gives the claimed
local estimate. To bound the tail use
\(\sup_j p_n(j)\ll(1+n)^{-1/2}\). For \(r-u\ge\epsilon r\)
this bounds the scaled contribution by a constant times
the total absolute tail. For \(0\le r-u<\epsilon r\), a
nonzero summand at a height in (5) must have
\(H_{\lambda uv}\ge e^{cr}2^{-\epsilon r}\), since
\(j-v\ge0\). Choose \(\epsilon<c/(2\log2)\).
The weighted estimates on F bound this part, even summed
over labels \(\lambda\) after the indicated supremum,
by \(O_A(\sqrt r\,(1+r)^{-A})\). The missing terms
in \(M_\lambda p_r\) are controlled just by the absolute tail.
This proves (5). Splitting (9) instead at
\(r-u=(\log H_{\lambda rj})/(2\log2)\) proves (6).

## 5. Residues and positivity

For real \(s>0\) use (8) with weights \(H^{-s}\) to obtain
\[
 \left(1-\tfrac12\,2^{-s}-\tfrac12(3/2)^s\right)
             \sum_{x\ \text{kept for }\lambda}\xi(x)^{-1-s}
       = \sum_{r,j} F_{\lambda rj} H_{\lambda rj}^{-s}.            \tag{10}
\]
The array F is supported at heights at least \(2/3\).
The sums at positive s are absolutely convergent by
(2) and (7). Hence
\[
      M_\lambda=\nu\lim_{s\downarrow0}
                  s\sum_{x\ \text{kept for }\lambda}\xi(x)^{-1-s}.
\]
Summing (10) first over all labels and using
\(\xi(x)\ge x\) gives \(\sum M_\lambda\le\nu\).
If the set of inputs for a label has positive lower natural
density, partial summation and (2) give \(M_\lambda>0\).

For (1) take \(V=\{y\}\). The
[ProofAtlas fixed-target theorem of Lech Mazur](https://www.proofatlas.ai/proofs/artifact.collatz.predecessors_positive_lower_density.v001.html)
gives positive lower natural density for the ordinary predecessors
of each positive target prime to three. An odd target cannot be
skipped in passing to the shortcut iterations. Thus \(M_y>0\).
The cited theorem is reported as Lean checked there. Its build
has not been replayed here. By the same result every nonempty
escaping component has strictly positive \(M_\lambda\).
Indeed an odd target prime to three occurs on its trajectory by
taking an odd step and then removing factors of two.

For arbitrary first-hit sets, if \(M_\lambda=0\) the mass for
that label is small in a stronger sense. The right side of
(10) extends smoothly to zero from the right by (7).
The factor on the left vanishes simply there. After division
the series has a smooth extension from the right. Its derivatives
at positive s are termwise valid by (2). Monotone convergence
of their absolute values as \(s\downarrow0\) therefore gives
\[
          \sum_{x\ \text{kept for }\lambda}
           \frac{(1+\log x)^A}{x}<\infty
                    \qquad\text{for every fixed }A\ge0.
\]
This uses the lower comparison \(\xi(x)^{-1}\ge1/(C_0x)\).
The constants \(M_\lambda\) are residues for corrected heights.
No identification with uncorrected natural densities is needed
for (1). The binomial profile alone does not preclude an
escaping component.
