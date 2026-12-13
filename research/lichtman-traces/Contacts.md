# Comparing two odd dates without a height cutoff

**PROPOSED written theorem, using [Three](Three.md).** All times
here are shortcut times. Use the actual positive integer map
$T(2j)=j,\ T(2j+1)=3j+2$. An odd date is a date with odd state.
Fix an integer $M\ge 2$ and take the d and P of Three §1.
Choose $1\le m\le M$, prime to P, with probability proportional
to $\varphi(m)$, and set $k=dm$. Write
$$
        b_k(x)\colon z\mapsto\operatorname{Tr}_{2^k/2}(z^x)
$$
for the entire trace function, computed by binary rotation as in
[Short §1](Short.md). We use base-two logarithms.

Let x be **any odd positive integer**, let $t>0$, and put
$y=T^t x$. Choose odd u and any integer $1\le v\le u$.
A comparison with u and v on the two dates satisfies one of
the following alternatives, which can overlap.

* There is an integer $1\le n\le 2t+\log(u/v)$ with
  $T^n u\le v$. In fact the tested word gives a certificate below.
* We have the uniform upper bound
  $$
    \Pr\{b_k(x)=b_k(u),\ b_k(y)=b_k(v)\}
             \ll \frac{1}{M^2}\left(1+\frac{t+\log u}{d}\right).    \tag{1}
  $$

The size of **neither x nor y** enters the bound. In particular
suppose u is an odd integer strictly below its entire forward
tail. Simultaneous agreement with u at two separated dates is
rare on *every* positive orbit when $t+\log u=o(M^2\log M)$.
This compares even unrelated trajectories. A periodic minimum
has the same conclusion through gaps shorter than half its
shortcut period, when $v=u$. When $v<u$, a u with no smaller
forward state has this conclusion at all gaps.

## 1. From a modular comparison to an ordinary descent

Write the true word on the t steps from x as bits $e_i$.
Use the integer affine expression
$$
     2^t y=A x+C,\qquad A=3^q,\qquad
      C=\sum_{j=1}^q 2^{s_j}3^{q-j},
$$
where $0=s_1<\cdots<s_q<t$ are its odd departure positions.
Then $A,C$ are positive odd and $A+C\le 4^t$. If both comparisons
in (1) hold, then at this degree
$$
            Au\,2^{p}+C\equiv v\,2^{r}\pmod{2^k-1}
$$
for some exponents p and r. By Three with $L=O(1+t+\log u)$,
either (1) holds or there are nonnegative p, h, r with the
integer identity
$$
                 Au\,2^p+C\,2^h=v\,2^r.                         \tag{2}
$$
Necessarily $r>p$ since $v\le u$. Comparing valuations gives
$h=p$ as $Au,C$ are odd. Thus
$$
                   Au+C=2^n v,\qquad n=r-p>0.                   \tag{3}
$$
The upper bound for n follows from $A+C\le4^t$.

To see why (3) is a certificate, start on u with the prescribed
word, temporarily ignoring the parity requirement. If $n,t>0$
the very first step has the correct parity because its numerator
must be even. Otherwise the final numerator in (3) would be odd
since all later leading factors are odd. Removing this first step
gives (3) for the suffix with n decreased by one and u replaced
by its actual successor. If t runs out first the remaining
successor is $2^{n-t}v$ and the required halvings are automatic.
If n runs out first then $v=A' T^n u+C'$ for a suffix with
$A'\ge1,\ C'\ge0$. This proves $T^n u\le v$ in all cases.

[Contacts.lean](Contacts.lean) formalizes the existence of the
affine word, its true endpoint and size bound, and the implication
from (2) to (3) and the weak descent. Neither the three-term
lifting theorem nor its probability estimate is assumed to have
been formalized.

## 2. The exception for the test against one is explicit

Set $u=v=1$. For (3) to hold, all odd positions before
$\min(t,n)$ are exactly those of 1. If n runs out first, then
$1=A'T^n 1+C'$ forces $A'=1$, so the suffix has no odd
departures. If t runs out first the true point $T^t 1$ is
$2^{n-t}$ and the rest consists of halvings. Thus the first
q odd positions are exactly
$$
                        0,2,\ldots,2q-2,\qquad n=2q.            \tag{4}
$$
Conversely these positions give (3) with $n=2q$, even with a
long final run of zeros. When y is also odd, **only the last
gap into y can differ from two**. Except on such segments, the
simultaneous bound (1) holds.

Consequently, on any interval of h consecutive shortcut dates
with R the greatest number of odd dates connected by successive
gaps of two in the interval,
$$
  \mathbb E_k\left(\frac1h\sum_{i\ \mathrm{odd\ state}}
          \mathbf1_{\{b_k(x_i)=b_k(1)\}}\right)^2
           \ll\frac{R+1}h+\frac{1+h/d}{M^2}.                    \tag{5}
$$
Here the square is inside the expectation. Indeed each odd
date has at most R later odd dates giving (4), including the
possible first departure from the run. Apply (1) to every
other ordered pair and include the diagonal. This has a
logarithmic scale loss relative to [Windows](Windows.md).
It keeps **all** matches in the pair bound, including
unaligned ones, with no $1/k$ error per pair.

## 3. A power bound along the rising odd states

Take any h consecutive shortcut dates. Retain only the dates i
with $x_i$ odd and $x_{i+1}$ odd, i.e. the true transitions
$x\mapsto(3x+1)/2$ between odd states. Let $N_k$ count the
retained dates with $b_k(x_i)=b_k(1)$. For any two retained
dates in the interval separated by at least two, (4) is
impossible since the first two departure positions are 0 and 1.
If $h\le (dM^2)^{1/3}$, this implies
$$
      \mathbb E_k N_k^2 \le 3\mathbb E_k N_k
                          +O(h^2/M^2+h^3/(dM^2))=3\mathbb E_k N_k+O(1).
$$
Thus the mean number is bounded. For larger h split into pieces,
obtaining $\mathbb E_k N_k\ll1+h/(dM^2)^{1/3}$.
For this particular test the elementary single-degree exclusion
in Windows actually gives a sharper spacing once one checks
the first two bits as above. The advantage of (1) is comparison
with other, possibly growing, anchors and long separations.

## 4. What would close the question

Consider the least positive integer u missing one, if it exists.
It is odd and every forward state is at least u. A **strict**
descent certificate in (1), for example with $v<u$, would
contradict minimality. A certificate with $v=u$ alone could
encode a cycle. The alternative in this paper rules out a large
family of misleading modular comparisons without constructing
comparisons for every u. It does not prove that such a least
integer is impossible.
