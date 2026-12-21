# An exact large-deviation rate and a zero-or-sharp alternative

**PROPOSED, SOURCE-QUALIFIED.** This note uses the recent [PR 248, Fourier (13) and (17)][fourier] at 115c956643a5cb21435eee5f069cd200be97cdb9. The latter in particular invokes the supplied-state entropy transfer, including its external dependencies. We use those results as written inputs, with no independent verification here. We also use [Flux](../records/FLUX.md) and [Octaves (1)](../records/OCTAVES.md). This sharpens the small fixed displacement estimate of [Pressure §3](../records/PRESSURE.md) in this branch. It is separate from the Catalan law.

Take the ordinary positive shortcut $T(2v)=v,T(2v+1)=3v+2$, uniform $X\in[2^n,2^{n+1})$ on integers, and first hitting time $\tau$ of 1 with infinity on misses. Let $J,Y$ be the last strict record time and its terminal integer using $11t-20Q_t,L=2$ in Flux. Write $\gamma=\log_2 3,\ \mu=1-\gamma/2$. With natural logs in the rate, set
$$
    p_A=(1-1/A)/\gamma,\quad I(p)=p\log(2p)+(1-p)\log(2(1-p)),
                   \qquad F(A)=A I(p_A).
$$

## 1. Results

For some $\delta>0$ and each fixed $1/\mu<A<1/\mu+\delta$,
$$
 \boxed{\displaystyle
 \lim_n-\frac1n\log\Pr(J>An)
      =\lim_n-\frac1n\log\Pr(J>An,\ Y=4)=F(A).}                  \tag{1}
$$
Here 4 has next strict record 2. In particular the second lower probability counts only successful starts.

For the actual shortcut time, put $e_n(A)=\Pr(\tau(X)>An)$ and use $-\log0=+\infty$. Under the stated inputs there are just two possibilities.

* If $\tau(x)\ll 1+\log x$ on all positive integers, for every fixed A in some nonempty right neighborhood of $1/\mu$ we have
$$
                 \lim_n-\frac1n\log e_n(A)=F(A).                 \tag{2}
$$
* Otherwise for **every** fixed $A>1/\mu$ we have
$$
                 \liminf_n-\frac1n\log e_n(A)=0.                 \tag{3}
$$

The same alternatives hold using just successes on both sides, without conditioning the octave probability on success. A positive liminf at even one linear deadline above $1/\mu$ forces the full explicit rate curve in a right neighborhood. The existence of such a positive liminf for all inputs is unknown. No numerical width of either neighborhood is asserted, in particular no assertion that 5 belongs to it.

## 2. Converting the gap estimate to a shortcut row

Use the weight
$$
        w_p(t,j)=(2p)^j(2(1-p))^{t-j}.
$$
For a terminal y let $M_t(p,y)$ sum $w_p(t,j)y/z$ over all launches z with a strict score record at y at time t, where $j=Q_t(z)$. Write $M_t^*$ to require also $3\nmid z$. For each fixed p in a neighborhood of $1/2$, any $\epsilon>0$ and every $t\ge0$,
$$
                       M_t(p,y)\le C_{p,\epsilon}e^{\epsilon t}  \tag{4}
$$
uniformly over terminals. The corresponding neighborhood for a geometric gap is obtained by $p=1-2^{u-1}$ with $u$ the parameter in Fourier (13),(17).

Indeed every terminal is odd except 4, since an even integer has first positive score after one step. At odd y delete the initial r halvings of a contributing launch. The remaining path consists of j odd returns ending at y, with each gap a taking one odd departure followed by $a-1$ halvings. In reverse order the strict record condition is $S_i>(20/11)i$ for every nonempty prefix of gaps of total $S_i$. Intermediate suffixes within the runs of halvings have positive score automatically from the previous boundary. By Flux (6) the weight is within constant factors of
$$
               (1-p)^r\prod_{i=1}^j 3p(1-p)^{a_i-1}.
$$
The product is precisely the tilted gap weight of Fourier. Drop the total condition to bound the sum at fixed $j,r$ by (13) and sum $r,j\le t$, absorbing polynomial factors by reducing the exponent. Nonunit y permits no odd departure. For $y=4$ append two halvings to 1, still ending at a strict record. The product comparison uses Flux (6) before appending, and the ratio of the tilted weights is a constant. The gap estimate at the odd unit 1 needs no cutoff. This proves (4).

For the lower bound we need the following slightly different assertion. Given fixed p sufficiently close to $1/2$ and $\epsilon>0$, for every large d there is mass $\exp(-o(d))$ or greater in the tilted gap row at 5 with d odd returns, **unit launches** and total length in $[d/p-\epsilon d,d/p+\epsilon d]$. Indeed the unrestricted total in this cone is $\exp(o(d))$ by (13),(17). The same lower bound with unit launches follows by using depth $d+1$ and dropping the final inverse gap. Its continuation mass is at most 3 and a nonunit cannot continue. For the length restriction, compare with $p'$ slightly larger on the short side and slightly smaller on the long side. The log of the weight ratio of $p'$ to p at total length l is
$$
             d\log(p'/p)+(l-d)\log((1-p')/(1-p)).
$$
At $p'=p$ its derivative is $(d/p-l)/(1-p)$. A sufficiently small fixed change makes the ratio exponentially large at the appropriate boundary and everywhere farther out. Using (13) at the two neighbors costs only $\exp(o(d))$. This deletes only exponentially small mass. Append $5\to8\to4$, a strict-record suffix, to the retained paths. This yields the desired local band of incoming unit launches at 4, with two additional dates and one additional odd count.

## 3. Costs on an octave

Write $p=p_A,\ r=I'(p)/\gamma>0,\ \lambda=I(p)+(1/\gamma-p)I'(p)>0$. The identity
$$
                  \lambda A-r=F(A)
$$
will keep track of the terminal size. For a launch on the octave, at its record $J=t,Y=y$ with grade j, Flux (6) gives $j=(t-n+\log_2 y+O(1))/\gamma$. Therefore
$$
                  \log w_p(t,j)=\lambda t-rn+r\log_2 y+O(1).    \tag{5}
$$
Each launch contributes at most $2/z$ to octave probability. Sum (4) and (5) over $t>An$, using $t=O(n)$ and $\sum_{\mathcal T}1/y<\infty$. Let $\epsilon$ decrease. This proves the upper probability bound in (1).

For the converse fix $A'>A$ nearby and take $p'=p_{A'}$. For a small $\xi>0$ take $d=\lfloor p'(1-\xi)A'n\rfloor$. Use the length band of §2 at parameter $p'$, with width fraction $\epsilon$ small compared to $\xi$. The paths to 4 have $t=(1-\xi)A'n+O(\epsilon n+1)$, $j=d+1$ and $t-\gamma j=(1-\xi)n+O(\epsilon n+1)$. Choose $\xi$ sufficiently small that $t>An$. The initial unit z has $\log_2 z\le (1-\xi/2)n$ by the affine identity. Dividing out its tilt gives combined reciprocal weight at least
$$
              \exp\big(-(1-\xi)F(A')n-O(\epsilon n)-o(n)\big).
$$
Attach all incoming strict prefixes from the required octave to z. [Octaves (1)](../records/OCTAVES.md) gives probability $\gg 1/z$ uniformly at this separation, by the same count proof as for terminal z. An incoming record at z is unique along the path. Concatenation ends at 4 at the last record above 2. To make disjointness immediate, first retain a **single** length t with at least the reciprocal sum divided by $O(n)$. Then z is determined by the state t dates before the last record. This costs a subexponential factor. Let $\epsilon,\xi$ decrease and then $A'\downarrow A$ to prove (1).

## 4. The actual time

For the event $\tau(X)>An$ use $J+\tau(Y)=\tau(X)$. Under a logarithmic bound, say $\tau(y)\le D(1+\log y)$, (4) and (5) bound its probability by
$$
   C_{\epsilon,p}\,(1+n)\exp(-F(A)n+O(\epsilon n))
       \sum_{y\in\mathcal T}y^{-1}\exp(\lambda\tau(y)-r\log_2 y).
                                                                    \tag{6}
$$
Use only successful y for the version on successes. The terminal sum converges for A close enough to $1/\mu$ because $\lambda\to0$ there and the terminal weight has a power tail by Flux (3). Apply (1) for the lower probability bound. This proves (2). If any positive lower rate occurs instead, [Deadlines (1)](../records/DEADLINES.md) gives the uniform logarithmic bound, proving (3) by contraposition.

For another expression of the same transition, put
$$
        f(v)=-\log((1+3^v)/2^{1+v}).
$$
For each sufficiently small $v>0$, weight starts by $x^{-1-v}$. On the successful set, $\sum x^{-1-v}\exp(u\tau(x))$ converges if $u<f(v)$ and
$\sum_{y\in\mathcal B} y^{-1-v}\exp(u\tau(y))$ converges. It diverges if $u>f(v)$ or the terminal series diverges. In fact at $p=3^v/(1+3^v)$ the factor $(2^t/3^j)^{-v}e^{ut}$ equals $w_p(t,j)e^{(u-f(v))t}$. Use (4) and Flux (6) for convergence. Use just the length bands at 4 in §2 for divergence above the curve, and the terminal launches themselves for the other necessary condition. We do not classify the boundary $u=f(v)$.

[fourier]: https://github.com/GettysburgResearch/collatz/blob/115c956643a5cb21435eee5f069cd200be97cdb9/research/complexity-20261220/strike/FOURIER.md
