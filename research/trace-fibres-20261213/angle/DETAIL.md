# Cancellation in a new trit at two angular positions

**PROPOSED, written.** This is the pair estimate for the spectral
calculation. The analytic input is [PR 230, PAIRS §2 (4)][P],
with its stated dependencies, for four binary affine arms.
We also use its packing and two-arm estimates in §1, or
[PR 231, PAIR (1)][T] for the latter after a preliminary wait.
The strategy follows [PR 230, ANGLES][A]. Here the averaging
space is a finite group of trit units. The cancellation is by
a permutation of the characters on a short *additive* trit
group, without a Diophantine rotation estimate.

## 1. The new trit

Use the notation of [SIGNED](SIGNED.md), now with the physical
density $\frac12 1_{(0,2]}$. At level n and for each unit
$u\bmod3^n$, take the unique odd representative a in
$(0,2\cdot 3^n]$. Define
$$
       H_n(u)=F_0(S^n(a/3^n)),\qquad |F_0|\le1
$$
for any mark of positive odd integers. We always work on
the space of ternary units with uniform measure at each
finite depth. Write $E_r$ for averaging conditional on the
residue modulo $3^r$, $E_0$ for the mean, $D_r=E_r-E_{r-1}$.
Thus $E_r H_n=B_{n,r}^{\varphi}$ in SIGNED. Define
$$
       h=\lceil r^{1/512}\rceil,\quad G_r=D_r H_{r+h},
       \quad c_j=\langle G_r,G_r(2^j\,\cdot)\rangle .
$$
All the following bounds are uniform in the mark, and $r\to\infty$.

**Claim.** For an absolute $\eta>0$,
$$
 \begin{aligned}
 |c_j|&\le c_0\ll h/\sqrt r,\\
 \frac1J\sum_{J\le j<2J}|c_j|&\ll
  \frac{r^{-\eta}}{\sqrt r\,\min(J,\sqrt r)}
           \qquad (r^{1/8}\le J\le r^{3/4}).
 \end{aligned}                                                       \tag{1}
$$
The bounds allow fixed multiplicative changes to the J endpoints.
We will also use the estimate, for $1\le b\le n/1000$,
$$
          \|H_n-E_{n-b}H_n\|_2^2
                       \ll \sqrt{(b+\log n)/n}.                       \tag{2}
$$

## 2. Local coordinates and label lists

Put $p=h$, $b=p+h$ and $L=3^b$. At the base depth $r-p$
write $w=a_0/3^{r-p}$ for the odd unit representative divided
by that power of three, $0<w<2$. The odd representatives
one now tests are exactly
$$
             x_\ell=(w+2\ell)/L,\qquad 0\le\ell<L .
$$
The trit of interest is the last digit of $\ell\bmod3^p$.
Indeed the numerator is $a_0+2\ell 3^{r-p}$. On a function
of the L indices let D average conditional on $\ell\bmod3^p$
and subtract its average conditional on $\ell\bmod3^{p-1}$.
Thus $G_r$ conditional on w is D of the list of marks.

After rotation by $2^j$ let $w'=2^j w-B$ be the new base
representative, with B an odd integer for $j\ge1$. Then
$$
       \ell'\equiv2^j\ell+B/2\pmod{3^p},                            \tag{3}
$$
where division uses the inverse of two. In particular
$w'$ is the *only* real parameter of the second mark list.

We describe the first $H=C_0 b$ binary digits of w and of
$w'$, rounding H upward and using a sufficiently large fixed
$C_0$. Each starts odd. In the Haar comparison all remaining
digits of each individual start are fair. For any fixed $\ell$,
after the initial one the parities of $x_\ell$ are then fair,
by the binary parity dictionary and the odd slope $1/L$.
After $H_1=C_1 b$ digits, with $C_1$ large and fixed first,
except with probability $e^{-c b}$ **all** counts q are at least
b by the binomial tail and a union over L. Writing w as its
low representative plus $2^{H_1}z$, the actual states at that
date have the form
$$
               3^{q-b}z+c,\qquad c\in\mathbb Z,\quad |c|\le e^{O(b)} .
$$
Indeed the ternary denominator has cleared and binary
integrality holds. The bound follows by applying the affine
word to the low representative divided as in $x_\ell$.
For a continued arm record the grade $q-b$ and the integer
intercept for the current unread z. Equal records stay equal.
A join within one family forces the same mark for every lift
because the number of odd departures so far agrees. We only
test dates through $\lfloor r/3\rfloor$, so the endpoint
requiring $r+h$ odd steps is still ahead.

Retain one representative per distinct record at H and
the partition of the indices that it represents. On good
prefixes the expected number of representatives is $O(b)$.
Here and below we can take the list empty on the discarded
event and bound the original integral there by a constant.
For clarity, for an affine arm $3^g z+c$ attach the residual
$c-3^g\beta$, initially with center $\beta=0$ at $H_1$.
After reading digit d of z replace the center by
$(\beta+d)/2$. A residual v updates as $(3^e v+e)/2$
with e marginally fair on a fresh digit. Its conditional
square-root moment is bounded by
$\rho\sqrt{|v|}+1$ with $\rho=(1+\sqrt3)/(2\sqrt2)<1$.
At fixed grade distinct residuals differ by at least one.
Summing $1+\sqrt{|v|}$ over distinct records therefore gives
conditional contraction by a fixed factor below one plus
$O(1)$ per possible grade, separating the bounded residuals.
The initial sum is $\exp(O(b))$ and there are $O(H)$ possible
grades through date H. Taking $C_0$ sufficiently large proves
the expected bound. All residuals at H are also deterministically
bounded by $\exp(O(b))$ on these prefixes.

For later use, with two arms at grade gap a and residuals
at most M in magnitude, a fresh binary tail leaves them
unjoined at t with probability
$$
       \ll (1+a+\sqrt{\log(2+M)})/\sqrt{1+t}.                      \tag{4}
$$
One can first wait $O(\log(2+M))$ dates so the residual
square-root moments are bounded. If this exceeds half the
available time the claim is trivial after increasing the
constant. The expected absolute grade gap then is at most
$a+O(\sqrt{\log(2+M)})$ by the binomial marginals. Relative
to the lower grade the new offset divided by the grade
multiplier has modulus at most the sum of the residual
moduli. Apply [PAIR (1)][T] with exponent $1/2$ to the fresh
tail, absorbing the odd lower slope into the Haar input.

This also proves (2). Represent two independent lifts of the
same class at depth $n-b$ by $x_\ell$ as above with that b
and base depth $n-b$. For each pair use only the two arms.
After $\lceil 10(b+\log n)\rceil$ digits both counts exceed
or equal b except with probability $O(n^{-2})$ by the
binomial bound. The expected grade gap is
$O(\sqrt{b+\log n})$ and the residuals are at most
$\exp(O(b+\log n))$. Apply (4) to a further $\lfloor n/3\rfloor$
digits. All these low digits on the base grid differ from
Haar conditioned on oddness by exponentially little, by
counting residue classes modulo twice a power of two with
the trit-unit restriction. A join forces identical marks.
The conditional variance identity proves (2), and taking
$b=h+1$, $n=r+h$ proves the first line of (1).


## 3. The cost of keeping two pairs distinct

For j in (1) record
$$
       w\bmod 2^H,\qquad w'\bmod 2^H,\qquad
                   \theta=B/2\bmod3^p.                             \tag{5}
$$
The two uniform odd binary records and the last uniform residue
are independent up to $O(e^{-c j})$ in sum norm. The following
comparison applies also to the join tests. Drop the two end
cells of the partition by B, losing $O(2^{-j})$. On a full
cell w runs over an interval of length $2^{1-j}$. Its binary
digits through $\lfloor r/2\rfloor$ are Haar conditioned on
oddness up to $O(e^{-c r})$ by counting odd unit numerators.
The cells have equal mass up to the same total error. Thus
we can use a uniform string of $2^j$ consecutive odd choices
of B, adding or dropping end cells at the preceding cost,
independently of w's binary digits. The low H digits of
$w'=2^j w-B$ come from $-B$. Even prescribing
$w'\bmod 2^{j-D_0}$ for $D_0=\lceil10b\rceil$ leaves
$\theta$ uniform up to $O(3^p2^{-D_0})$ by the Chinese
remainder theorem. In particular the extra digits of
$w'$ after H through $j-D_0$ are conditionally fair to
this accuracy given (5). The relative errors after fixing
(5) are exponentially small in b. Errors $O(e^{-c b})$
can be absorbed in any inverse power of r in a single
probability bound.

Choose any two representatives in each good list using
only (5). We claim the conditional probability of nonjoining
in **both** pairs up to their respective date $\lfloor r/3\rfloor$
is
$$
             \ll_\epsilon\frac{b^2 r^\epsilon}
                                  {\sqrt r\min(j,\sqrt r)}.         \tag{6}
$$
We give the alignment details to specify the use of [PAIRS][P].
Require the $w'$ pair to survive through $\lfloor j/3\rfloor$.
This costs $O(b/\sqrt j)$ by (4) and the preceding independence.
Now expose all of B, keeping w only through H. At dates $H+j$
for $w'$ and H for w the common unread source z is fresh.
Indeed the high part of $w'$ there is the high part of w at
H plus a fixed integer absorbed by translating the center
of that family. No grade shift is made. Require the w pair
to survive j further dates at cost $O(b/\sqrt j)$ by (4).
These costs multiply. In the actual grid these are tests
of finite binary cylinders, with the preceding comparison.

At the alignment the grades in the $w'$ pair are
$j/2+O(\sqrt j\log r)$, and residuals at most $\exp(Cb)$,
outside conditional probability $O(r^{-10})$. Indeed through
$j-D_0$ the increments after H have fair marginals to the
stated accuracy. Use binomial tails and residual contraction
from the H record, then a deterministic bound across
$D_0+H=O(b)$ digits. After the next j common digits and up to
a further $d=\min(r/20,j^2/\log^4 r)$ common digits, all
residuals are polynomially bounded outside the same error,
by contraction and Markov's inequality, since $j\gg b$.
At each further date t in this range the centered grade
increments since alignment are $O(\sqrt{j+t}\log r)$
outside that error by binomial tails and a union bound.
These estimates precede imposing survival. Thus every
cross-pair grade gap stays at least $j/4$ for large r.
Within either pair the gap at the end of the first j common
digits is $O(\sqrt j\log r)$.

Use [PAIRS §2 (4)][P] at scales $u=j,L_0 j,L_0^2 j,\ldots$
ending at the largest $u_*\le d$, with $L_0$ a sufficiently
large fixed integer. Its parameter m is r and its separation
parameter is j. To recall the input, set
$Z_i(u)=1+a_i/\sqrt u$ for the current within-pair grade gaps
$a_i$. From a fresh prefix as above, with $u\ge c r^{1/8}$,
polynomial residual bounds and cross separation at least $j/4$,
advancing $(L_0-1)u$ steps gives
$$
 \mathbb E[1_{\text{both pairs survive this block}}\,
           Z_1(L_0 u)Z_2(L_0 u)]
        \le L_0^{-1+\xi} Z_1(u)Z_2(u)
$$
for arbitrarily small fixed $\xi>0$ and all sufficiently
large r. The slopes are nonnegative powers of three, the
intercepts integral and the grades $O(r)$. Impose only
the prefix restrictions available at each block start.
Iteration bounds the final weighted survival by
$$
            O((b^2/j)\log^2 r\, (j/u_*)^{1-\xi}).
$$
Charge discarded paths by their probability in the original
unweighted test. There remain at least $r/6$ dates. Use (4)
on just one pair at cost $O(Z_1(u_*)\sqrt{u_*/r})$, and
$Z_2(u_*)\ge1$. As $u_*>d/L_0$, this proves (6) on taking
$\xi$ sufficiently small. In [PAIRS §3][P] the alignment
has an extra power of three. Here the head start of j steps
alone supplies the separation.

## 4. Cancellation on the additive group

For fixed binary records take the partition into classes C
at w and classes E at $w'$. On $\mathbb Z/3^p\mathbb Z$
let $A_C=D1_C$, $B_E=D1_E$ as in §2. These functions have
modulus at most one and Fourier support on frequencies
prime to three by the preceding trit subtraction. The lists
depend only on the respective binary records and do not
depend on j. For fixed lists put
$$
        I_{C,E}(j,\theta)=
        \mathbb E_{\ell\bmod3^p} A_C(\ell)
                    \overline{B_E(2^j\ell+\theta)} .
$$
For any one such pair of functions,
$$
       \frac1J\sum_{J\le j<2J}\mathbb E_\theta
                              |I_{C,E}(j,\theta)|\le J^{-1/2}.       \tag{7}
$$
Here J is integral. The mean squared modulus at j is
$\sum_{3\nmid v}|\widehat A_C(2^jv)|^2|\widehat B_E(v)|^2$.
For every such v the indices $2^jv$ are distinct in the
displayed range for large r. The order of 2 modulo $3^p$ is
$2\cdot3^{p-1}$ by binomial lifting from $4=1+3$, and p grows
faster than $\log r$. Sum over j and use Parseval twice,
then Cauchy–Schwarz.

Before taking absolute values perform the full average over
the common high trits $\ell\bmod3^p$ at fixed w. Every index
in C has the same final mark $f_C$, and similarly for E.
Subtract the mark of a reference class from each family's
marks, since D kills constants. Each resulting product
of coefficients has modulus at most four and vanishes
unless **both** selected pairs have survived. Its absolute
contribution is bounded by four times the survival indicator
times $|I_{C,E}(j,\theta)|$. This last factor is known from
(5). A discarded bad record costs a constant in the original
average. Use (6) on the good records. The error in replacing
(5) by the product law costs at most $O(e^{-c j})$ times
the trivial $O(L^2)$ count. By independence the expected
product of the list sizes is $O(b^2)$. Now (7) and (6)
bound the dyadic average of absolute correlations by
$$
       O_\epsilon\left(
          \frac{b^4 r^\epsilon J^{-1/2}}{\sqrt r\min(J,\sqrt r)}
                    \right)+O_D(r^{-D})
$$
for every D. This gives (1), for example with
$\epsilon=\eta=1/64$. No terminal mark was treated as random
after the binary prefix comparison.

[P]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/PAIRS.md
[A]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/ANGLES.md
[T]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md
