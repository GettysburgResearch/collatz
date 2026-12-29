# A single balanced count determines the full cone spectrum

**Explore · PROPOSED.** We reduce a continuum of inverse pressure
bounds to one number at each slope. The core step is a recentering
of the last-minimum blocks of [Cone][cone]. We can then describe
the whole upper spectrum at that slope, including a possible
linear segment ending at an explicit tangent. The upper argument
uses [Cone][cone] §§3–5 and [AboveFair][af] §2. The exact lower
spectrum uses [OptimalSupply][sup] (1) with its analytic dependencies.

This leaves two distinct arithmetic questions. The first concerns
the multiplicity of nearly balanced paths, even at arbitrary trit
sources. The second concerns the existence of a single very cheap
path at a positive target. A subexponential upper bound in the
first problem still allows one such path in the second.

## 1. Statement

Use natural logs and put
$$
 L=\log 2,\quad D=\log 3,\quad\gamma=D/L,\quad
 g(v)=vL-D,\quad H(v)=v\log v-(v-1)\log(v-1).
$$
Let $a_*>1$ solve $H(a_*)=D$. For $s>0$ write
$$
  \psi(s)=\log(2^s-1)-(s-1)D,\quad a(s)=1/(1-2^{-s}),\quad
  s_v=\log_2(v/(v-1)).
$$
Then $a(s_v)=v$, $\psi'(s)=g(a(s))$ and
$s_v g(v)-\psi(s_v)=H(v)-D$.

For a word of positive gaps $w=(g_1,\ldots,g_n)$ write
$$
        S_i=\sum_{j=1}^i g_j,\qquad Z_n=\sum_{i=1}^n3^{i-1}2^{-S_i}.
$$
Fix $\gamma\le\beta<2$. A cone word at $y$ satisfies
$S_i\ge\beta i$ for all prefixes and $Z_n\equiv y\bmod3^n$.
The latter is integrality of the inverse steps
$v\mapsto(2^{g_j}v-1)/3$ by successive reduction modulo three.
Let $N_{\beta,n}(u)$ be the maximum over $y\bmod3^n$ of the number
of such words with $S_n=u$. Define
$$
   C(\beta)=\limsup_n\frac1n\log N_{\beta,n}(\lceil\beta n\rceil).
$$
These are the *balanced* words at slope $\beta$. We have
$$
 \max\{0,H(\beta)-D\}\le C(\beta)
     \le h_2(1/\beta)g(\beta),                                    \tag{1}
$$
where $h_2$ denotes entropy in bits. Define $b=b(\beta)$ as
the unique $s\in[1,s_\beta]$ with
$$
                        s g(\beta)-\psi(s)=C(\beta),
$$
and let $v_0=a(b)$. Existence and uniqueness follow from (1)
and the derivative formula. We claim that for $v\ge\beta$
$$
 \boxed{
 \limsup_n\frac1n\log N_{\beta,n}(\lceil v n\rceil)
  =
 \begin{cases}
   C(\beta)+bL(v-\beta),&\beta\le v\le v_0,\\
   H(v)-D,& v\ge v_0 .
 \end{cases}}                                                    \tag{2}
$$
The two pieces agree and have equal derivatives at $v_0$.
Thus the count at a *single* cost determines the whole upper
exponential spectrum under this prefix bound. For $v\ge v_0$
there is a limit. We make no such assertion on the linear piece
in general.

For the tilted law of independent gaps of probabilities
$p_s(k)=(2^s-1)2^{-s k}$, define the normalized maximum pressure
$$
 F(s,\beta)=\limsup_n\frac1n\log
   \left(3^n\max_{y\bmod3^n}\Pr_s(w\text{ is a cone word at }y)\right).
$$
Without the supplied-tail theorem needed for the lower bound
in (2), we obtain for **all** $s>0$
$$
 \boxed{
 F(s,\beta)=
 \begin{cases}
      0,&s\le b(\beta),\\
      C(\beta)+\psi(s)-s g(\beta),&s\ge b(\beta).
 \end{cases}}                                                    \tag{3}
$$
The second branch may become negative.

## 2. Elementary bounds on the balanced count

For any $v\ge\beta$ there are $\exp(n H(v)+o(n))$ compositions
of $\lceil v n\rceil$ into $n$ positive gaps. Rotating after
a minimum of $S_i-iS_n/n$ puts every composition into the cone,
at loss at most $n$ in count. Averaging over trit residues gives
the lower bounds in (1) and (2) where the answer is $H(v)-D$.
There is always at least one word at some residue.

For the upper bound in (1) fix a positive odd lift $y$ and
$u=\lceil\beta n\rceil$. The corresponding odd ancestors are distinct
since forward valuations recover the inverse letters. Each equals
$$
       2^u3^{-n}y-\frac13\sum_{i=1}^n 2^{u-S_i}3^{i-n}.
$$
The subtracted term is $O_\beta(e^{n g(\beta)})$ for $\beta>\gamma$
and $O(n)$ at $\beta=\gamma$. In the strict case take
$k=\lfloor n g(\beta)/L\rfloor$. Every suffix of $l$ gaps costs at
most $\beta l+1$. Thus when $k\ge1$ the first $k$ shortcut departures
of each ancestor contain at least $\lfloor(k-1)/\beta\rfloor$ odds.
As in [AboveFair][af] §2 each parity word occurs at most
$O_\beta(1)$ times in the translated interval, giving (1).
At equality $\beta=\gamma$ the polynomial width suffices.

## 3. Recentering and normalized pressure

At length $j$ the probability of a word with $S_j=u$ is exactly
$$
         3^{-j}\exp\{j(\psi(s)-s g(\beta))-sL(u-\beta j)\}.
$$
Fix $M\ge2$. For a single block of $j\ge M$ gaps impose
$R_i=S_i-\beta i\ge0$ for all prefixes and
$R_j\le R_i$ for $M\le i\le j$. Group words by total $u$ and the
first $M$ gaps. In each group and at any fixed trit residue there
are at most
$$
                        N_{\beta,j}(\lceil\beta j\rceil)          \tag{4}
$$
words. Indeed replace those first $M$ gaps by a common prefix
of total $S'_M=S_M-\lfloor R_j\rfloor\ge\beta M$, putting all
but $M-1$ of its cost in the first gap and using ones thereafter.
Its own prefixes are in the cone, and from index $M$ on all excesses
are reduced by $\lfloor R_j\rfloor$, so they stay nonnegative.
The new total is $\lceil\beta j\rceil$. The suffix code modulo
$3^{j-M}$ was fixed by the original residue and the original prefix.
Thus the replacement words all have the same new residue modulo $3^j$.
No equality of the old and new sources is required. Distinct suffixes
still give distinct words, proving (4).

Let $f=\max\{0,C(\beta)+\psi(s)-s g(\beta)\}$. Multiply every
block mass by $e^{-f j}$. A renormalized block is a subprobability
and each word has mass at most $3^{-j}$ by $C(\beta)\ge0$.
Its maximum trit atom is at most $3^{-j+o(j)}$. Indeed totals
above $Kj$ cost $O(3^{-2j})$ by an exponential moment for large
fixed $K$. Otherwise there are polynomially many groups and (4)
applies.

All list hypotheses of [Cone][cone] §§3–5 now hold. To specify the
application, the blocks are multiplied independently and their
list mass is decreased from ordinary product probabilities by the
common factor $e^{-fn}$ at total length $n$ and by restrictions.
The same geometric tail cutoff applies. The single-block bound
and word bound above are exactly the two size inputs. The affine
numerator and distinct carry argument at a short list cut use
unchanged integer words. Thus the trit-tree estimate there gives
maximum atom $3^{-n+o(n)}$ for every such list at fixed $M,s,\beta$.
As there, cut a cone word at the last minimum over indices $M$
through its length and repeat on the remaining suffix to a remainder
of length $<M$. The remainder costs at most $3^M$ after normalization
and the list count is bounded by $\sum_{i\le n/M}\binom ni$.
Taking $n$ large then $M$ large gives $F(s,\beta)\le f$.

Balanced words give $F(s,\beta)\ge C(\beta)+\psi(s)-s g(\beta)$.
If $s\le s_\beta$ the rotation and average argument of §2 at
$v=a(s)$ also gives $F(s,\beta)\ge0$ using the displayed word
probability. This proves (3) up to $s_\beta$. Above $s_\beta$,
divide normalized word weights at $s$ by those at $s_\beta$.
Since $S_n\ge\beta n$, this ratio is at most
$$
       \exp\{n[\psi(s)-\psi(s_\beta)-(s-s_\beta)g(\beta)]\}.
$$
Applying the result at $s_\beta$ gives the second branch of (3)
without taking a positive part, proving (3) everywhere.

## 4. Counts away from balance

At a fixed cost $\lceil vn\rceil$, (3) bounds the upper exponent
by $F(s,\beta)+s g(v)-\psi(s)$ for any $s>0$. Take $s=b$ up to
$v_0$ and $s=s_v$ thereafter to get the upper bound in (2).
The lower bound beyond $v_0$ was proved in §2.

Suppose $\beta<v<v_0$, so in particular $v_0>\beta$ and
$H(v_0)-D=C(\beta)+bL(v_0-\beta)>0$. Put
$t=(v_0-v)/(v_0-\beta)\in(0,1)$. Along a subsequence of lengths
$n$ attaining the limsup in $C(\beta)$, take a maximizing source
and all its balanced words. Choose one lift of that source by one
more trit so that at least two thirds of the words end at ternary
units. This is possible since for each word the three lifts shift
the final inverse state over all three residues modulo three. We
may use a common positive odd integer lift of the selected source.

Put $N=\lceil n/t\rceil$, $d=N-n$. Extend each retained word by
$d$ letters of total
$$
       U=\lceil vN\rceil-\lceil\beta n\rceil=v_0d+O(1),
$$
maintaining the cone. We detail why every unit endpoint admits at
least $\exp(d(H(v_0)-D-o(1)))$ such extensions at the exponential
scale. Fix $\eta>0$ small enough that $v_0-2\eta>\max\{\beta,a_*\}$.
Take a sufficiently large fixed block size $l$ in [OptimalSupply][sup]
(1), supplying at each unit at least
$\exp(l(H(v_0-3\eta/2)-D-\eta/2))$ legal words with average costs
in $(v_0-2\eta,v_0-\eta)$. Here legal means all states remain units.
Start the extension with a legal gap in
$[\lceil\beta(l+1)\rceil,\lceil\beta(l+1)\rceil+5]$.
Such choices exist since two generates the units modulo nine.
Repeat the supplied blocks $\lfloor(d-3)/l\rfloor$ times. The
opening buffer covers all intermediate prefixes and each completed
block raises that buffer. Use individual legal gaps between two and
seven for the remaining positions except the last two. This costs
$O_l(1)$ outside the supplied blocks.

The remaining total $R$ is now at least $\eta d/2$ for large $d$.
At the current unit $z$, choose a gap $g\in[2,7]$ giving
$(2^g z-1)/3$ a prescribed residue one or two modulo three.
The parity of $g$ is forced by $z$, so we may prescribe the
residue that makes the last gap $R-g$ integral. Both gaps are at
least two for large $d$. Terminal divisibility by three is allowed.
This proves the extension claim by sending $\eta\downarrow0$ after
$d\to\infty$. Counting the combined words gives lower exponent
$$
      t C(\beta)+(1-t)(H(v_0)-D)=C(\beta)+bL(v-\beta),
$$
as required. The subsequence in this argument is why (2) uses
a limsup.

## 5. One unknown value at the entropy threshold

The function $C$ is nondecreasing on $[\gamma,2)$. Indeed for
$\beta'<2$ larger than $\beta$, prepend one gap of cost
$\lceil\beta'(n+1)\rceil-\lceil\beta n\rceil$ to a balanced family
at slope $\beta$. At every prefix of length $i+1$ the new total
is at least
$$
              \beta'(i+1)+(\beta'-\beta)(n-i)-1 .
$$
For a bounded number of final prefixes the error one could spoil
the new cone. To avoid this, first give the prepended gap **one
extra** unit of cost, obtaining a cone family of total
$\lceil\beta'(n+1)\rceil+1$ with a common new source. The proof of
the upper bound of (2) at $s=b(\beta')$ is unchanged for this
total, which proves monotonicity.

Conversely the stronger cone at $\beta'$ is contained in the one
at $\beta$, so the upper bound from (3) at $s=b(\beta)$ gives
$$
       0\le C(\beta')-C(\beta)
                    \le b(\beta)L(\beta'-\beta).
$$
In particular $C$ is Lipschitz. Once $C(\beta)=H(\beta)-D$, the
same equality holds for every larger slope below two, by (2).
This happens on a whole interval below two since already
$b(1.64)\ge1.005$ by [AboveFair][af] (1)–(2) and (3) here.
Consequently the following are equivalent.

* $C(a_*)=0$.
* $C(\beta)=\max\{0,H(\beta)-D\}$ for every $\gamma\le\beta<2$.
* $F(s_{a_*},a_*)=0$.

Indeed monotonicity handles $\beta<a_*$ and the equality principle
just proved handles $\beta>a_*$. At $s_{a_*}$ formula (3) gives
$F(s_{a_*},a_*)=C(a_*)$.

If $C(a_*)>0$, let $u$ be the first slope where $C(u)=H(u)-D$.
Then $u>a_*$, and already (2) gives $u\le v_0(a_*)$ where
$v_0(a_*)=a(b(a_*))$. Below $u$, positive multiplicity above
the entropy prediction persists at every slope in $(a_*,u)$.
No value or sign beyond (1) for $C(a_*)$ is established here.

## 6. Outstanding obstruction

The trit source in (1)–(3) may vary with $n$. The balanced family
is counted at an *exact* total, including an ordinary word if its
ancestor happens to be divisible by three. At $a_*$ a single such
word costs exactly the critical exponential weight up to a bounded
factor. Even verifying $C(a_*)=0$ would allow isolated words
at smaller total costs in the weaker cone of any $\beta<a_*$.
In particular the result alone does not exclude a sequence of
ordinary first visits of superlogarithmic duration, an escape,
or an additional cycle.

## 7. Bounded checks

Run [check_bridge_envelope.py](check_bridge_envelope.py) with
Python 3. It enumerates restricted compositions through length
eleven for selected parameters. It tests the cyclic lower count,
the common residue and injectivity in (4), and the final two-letter
cost adjustment. These are finite checks of the recentering and
extension steps.

[af]: AboveFair.md
[cone]: ../../exceptions/Cone.md
[sup]: ../../exceptions/OptimalSupply.md
