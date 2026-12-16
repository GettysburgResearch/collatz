# All nearby three-term comparisons at fourfold spread

**PROPOSED.** In the sorted order of [ORDER][O] we compare each
label with the midpoint of **any** two sufficiently close neighbors,
one on either side. The result on rounding is independent of the
central rank. It strengthens the strict convexity comparison
of equal offsets. We use the elementary estimate [LOG][L] for
the asymptotic size of the window. The finite theorem is self-contained.
No exclusion of all cycles is claimed.

## 1. The finite statement

Let $2^{a_t}x_{t+1}=3x_t+1$ be a primitive cycle of $p>1$ distinct
positive odd integers, with $a_t\ge1$, $s=\min x_t$ and $\max x_t<4s$.
Put $A=\sum a_t$, $e=A-p$. Lift each odd state uniquely to
$Y=cx\in[2s,4s)$ with tag $c\in\{1,2\}$. Sort by $Y$, with
ranks $0\le r<p$, and extend **in both directions** by
$$
                    (Y_{r+p},c_{r+p})=2(Y_r,c_r).
$$
In particular the labels at negative ranks may be half-integers.
Suppose $m,W$ are positive integers with
$$
       2^m>4s,\qquad
       \min_{1\le t\le m+1} \operatorname{dist}(te,p\mathbb Z)
                          \ge 2W.                              \tag{1}
$$
For $1\le a,h\le W$ and $0\le r<p$ set
$$
 L_r=Y_{r-a}-2Y_r+Y_{r+h},\qquad
 \lambda=2^{-a/p}-2+2^{h/p}.
$$
Then $\lambda\ne0$ and
$$
 \boxed{\quad
   \lambda>0\ \Longrightarrow\ L_r>0\ \text{for all }r,\qquad
   \lambda<0\ \Longrightarrow\ L_r\le0\ \text{for all }r.
 \quad}                                                        \tag{2}
$$
For **all** the comparisons at once, every equality lies in
$$
    \mathcal E=\bigcup_{j=1}^m
              \big(\{p-W,\ldots,p-1\}+je\big)\pmod p.          \tag{3}
$$
For fixed $h$ we may replace $W$ in (3) by $h$.
In particular the first right offset $h$ for which the right
increment exceeds the left one is exactly
$$
       1+\left\lfloor p\log_2(2-2^{-a/p})\right\rfloor .         \tag{4}
$$
Indeed it is at most $a$, and all smaller offsets give at most the
left increment. At most one offset, precisely the floor in (4)
if positive, can give equality.

## 2. Transport through the two ends of the list

We recall the sorting argument for completeness. For a fundamental
rank $r$, fold the numerator $3Y_r+c_r$ into $[2s,4s)$ by dividing
by $2^{b_r}$. The odd part is the chronological successor. By the
range, $b_r=1$ or $2$. Their sum equals $A$ by telescoping the
powers of two in the tags. The numerators increase strictly and
the last is less than twice the first, since $Y_0=2s$, $c_0=2$.
The final $e$ ranks therefore have winding two and their images
precede all other images. Thus the chronological successor acts
by the transitive permutation $\sigma r=(r+e)\bmod p$, and
$$
 b_r=1+\mathbf1_{r+e\ge p},\qquad
 2Y_{i+e}=3Y_i+c_i\quad(i\in\mathbb Z).
$$
In particular, with $E_r=c_{r-a}-2c_r+c_{r+h}$,
$$
                2^{b_r}L_{\sigma r}=3L_r+E_r .                 \tag{5}
$$

There are two exceptional intervals $J_-= [0,a)$ and
$J_+=[p-h,p)$ of integer ranks. By (1), a departure in either
has no arrival in either for the next $m+1$ steps. For departures
in $J_-$ we have $b_r=1$, and for $J_+$ we have $b_r=2$.

* Outside these intervals $L_r$ is integral and $|E_r|\le2$.
  A nonzero term keeps its strict sign. At zero the two endpoint
  labels have the same parity, so $E_r$ is even. A positive exit
  would require tags $2,1,2$. Both endpoints would be $2\bmod4$
  and twice the center $2\bmod4$, contradicting equality.
* On $J_-$ the first tag is $1/2$ or $1$, and
  $-5/2\le E_r\le1$. A negative $L_r$ is at most $-1/2$ and stays
  strictly negative. From zero, (5) gives at most $1/2$ on arrival,
  hence at most zero since the arrival is integral. From a positive
  value it gives at least $-1/2$, hence at least zero.
* On $J_+$ the last tag is $2$ or $4$ and $-1\le E_r\le4$.
  A positive integer stays positive. A negative one gives at most
  $1/4$ on arrival, hence at most zero.

Thus a positive term can first cease to be positive only by landing
at zero from $J_-$. A negative one can first cease to be negative
only by landing at zero from $J_+$. Zero can exit to a positive
value only from $J_+$.

Neither landing can be followed by $m$ consecutive zero-to-zero
updates. In fact those departures and the final arrival are all
outside $J_-\cup J_+$. On every such update the tag second
difference vanishes by (5), forcing all three tags to be equal.
Then the positive integral difference $Y_r-Y_{r-a}$ is multiplied
by $3/2^{b_r}$. Its value at the landing would have to be divisible
by $2^m$, whereas that value is less than $4s$.

If any positive term and any negative term coexist, follow the
last negative before a positive one. Its landing at zero from
$J_+$ must be followed by the forbidden run of zeros, since it
cannot exit upwards in the next $m$ updates. If there are positives
and zeros but no negatives, the same argument applies to a landing
from $J_-$. Thus either all terms are strictly positive or all
are nonpositive. In the latter case, provided they are not all
zero, every zero run starts from $J_+$ and contains at most $m$
terms, proving the asserted common exception set.

Finally,
$$
  \sum_{r=0}^{p-1}2^{-r/p}L_r
             =\lambda\sum_{r=0}^{p-1}2^{-r/p}Y_r,              \tag{6}
$$
since $2^{-r/p}Y_r$ is periodic. The polynomial
$1-2z^a+z^{a+h}$ has degree less than $p$ by (1), while $2^{1/p}$
has degree $p$ by Eisenstein. So (6) is nonzero and gives (2).
Taking $a=h=1$ recovers strict convexity under (1).

## 3. Simultaneous size and arithmetic progressions

For $m=\lceil\log_2(4s)\rceil+1$ we can take
$$
                     W\gg p/(\log p)^{52}                      \tag{7}
$$
at all sufficiently large minima. Indeed $\gamma=\log_2 3$
satisfies $0<A/p-\gamma<1/(2s)$ by the cycle product, and
[LOG][L] implies $\|t\gamma\|\gg t^{-52}$ by taking the closest
integer to $t\gamma$. At $t=p$ this gives $p\gg s^{1/53}$.
Thus, for $1\le t\le m+1$,
$$
 \|te/p\|\ge \|t\gamma\|-t/(2s)\gg (\log s)^{-52},
$$
which proves (7) and allows $mW=o(p)$ by choosing $W$ of the
displayed order.

There are at most $mW^2$ three-term progressions with central
rank in a fundamental period and both rank offsets at most $W$.
Indeed only $mW$ central ranks are available and (4) gives just
one possible right offset per left offset. Even on the exceptional
ranks the positive comparison in (2) is strict. The argument
does **not** show strict negativity everywhere for negative
$\lambda$. In an ordinary part of the list the tag pattern
$1,2,1$ at a progression allows a negative exit when $b_r=1$.

[O]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md
[L]: https://github.com/GettysburgResearch/collatz/blob/5e44c772f02353a9682e7af53a12a54b722dcb2d/research/pointwise-20261213/sorted/LOG.md
