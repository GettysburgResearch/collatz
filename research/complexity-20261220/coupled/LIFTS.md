# Where the common high word can and cannot see an incoming change

**PROPOSED.** Two checks against [the padded response test](../response/PAD.md) in this pass. The first concerns the actual positive shortcut map $T(2v)=v,\ T(2v+1)=3v+2$. The second compares T with a finite modification. The exact lift equality is central to telling them apart.

## 1. The actual test is independent of least ancestry

Let y and $y'$ be the one-bit pair of [ANCESTORS](ANCESTORS.md), and use the notation there. Write $Q_t$ for odd departures through t steps. Consider the entire pair of response tables
$$
               T^{k+j}(y+2^k u),\qquad T^{k+j}(y'+2^k u)
                         \qquad (k\ge n,\ u,j\ge0)
$$
with all three integer indices allowed simultaneously. Then this pair is asymptotically independent in total variation of $(I(y),I(y'))$, uniformly over $\xi n\le i\le(1-\xi)n$ for fixed $0<\xi<1/2$. Indeed in the fixed-shift argument of ANCESTORS §3 take
$$
             W=(T^n y,Q_n(y),T^n y',Q_n(y')).
$$
The shift proof there already uses counted joins. Thus the stronger W is unchanged by the common shift with probability tending to one. Since
$$
              T^n(y+2^k u)=T^n y+3^{Q_n(y)}2^{k-n}u,
$$
the complete tables are functions of W. This also holds if independent extra digits are drawn after seeing the two table indices. The conclusion uses no terminal density input, only the counted joining proof in [STREAM §4a](../space/STREAM.md) and the elementary approximation of the unlimited incoming test.

Consequently in the [PAD](../response/PAD.md) experiment with independent random high word, even conditional on **both launches having no smaller ancestor at any incoming depth**, the average disagreement changes by $o(1)$. The conditioning probability is bounded below by $1/12-o(1)$, uniformly in the bit location. The same holds for the other three conditions. In fact the change of the conditional disagreement probability tends to zero in mean absolute value over the high word, since one can integrate any bounded signed test depending on that word against the total variation estimate. This conditioning result concerns the incoming trees of the two low launches, not those of the enlarged launches.

## 2. A finite change invisible to almost every high word

Let U agree with T at all inputs greater than a fixed B. No transition identity at or below B is assumed here. For any positive x and $0\le u<2^{h+1}$ consider the two outputs
$$
                 U^{k+h}(x+2^k u),\qquad T^{k+h}(x+2^k u).
$$
Whenever
$$
                 u>B,\qquad 3^{Q_k(x)}u>2^h B ,                    \tag{1}
$$
they are exactly equal. Indeed T can lose at most a factor two per step and therefore stays above B through the first k steps from the larger launch. At that date its state is $T^k x+3^{Q_k(x)}u$ by the lift identity. The second condition keeps the rest of the trajectory above B even under repeated halving.

For all $1\le x<2^m$ and all $k\ge m+D$ the equality thus holds simultaneously, up to an exceptional fraction
$$
                        O_B(2^{-h}+3^{-D/2})                         \tag{2}
$$
of uniform high words. This follows from $T^k x\le 2^{2Q_k(x)-k}x$, since T can at most double on odd departures, which first gives $Q_k(x)>D/2$.
The sufficient inequalities in (1) then hold regardless of x and k outside a common exceptional interval of u values. In particular for $h=\lfloor n^{3/2}\rfloor$, $m=n+1$ and $k=5n$, on all but an exponentially small fraction of high words the **entire** table of ordinary responses agrees on the $2^n$ low-word inputs.

There is even an exact way to remove the exception for a parity output on a particular completion. Choose any $J\ge1$ with $2^J>B$ and append a bit $2^{k+h+J}$ to the input, assuming no overlap with its written digits. This keeps all states above B through the output date. It preserves the T parity at that date by the ordinary lift identity. Thus U with this completion always gives the uncompleted T parity. A statement that U is itself independent of all high completions would require an additional hypothesis.

## 3. One actual separating edge in the changed map

Take the explicit three-image permutation of [THREE §6](THREE.md), with $B=1915$. The low pair $1818,1819$ differs in one bit. The original T reaches 1 at dates 14 and 103 respectively. The first path avoids all changed inputs and the second start lies on the added 8-cycle for U. Thus the two U labels are different, despite the global agreement of **all** the bit-length descent answers with T.

For $h=k$ and the two launches $1818+2^k u,1819+2^k u$, read just the parity at date $2k$. Their disagreement probability under U is $O(k^{-1/2})$. Indeed the two original counts differ by a bounded amount for $k\ge103$, and the original intercepts are then at most two. The small-gap argument of [PAD §5](../response/PAD.md), using its cited counted-pair input, gives that bound for T. Equation (2) changes it by at most an exponentially small error. The finite edge check is included in [check_swap.py](check_swap.py).

For T an edge between a success and a failure would instead give limiting disagreement $1/2$ under the inputs in PAD §5. The distinction is the ability to copy the exact low orbit into the large launch at **all** depths, including the part after it first encounters one of the three changed inputs. Preserving all short congruence tests up to any preassigned fixed depth, the original 1-cycle basin's terminal dynamics, or the high-word comparisons themselves cannot substitute for that identity.
