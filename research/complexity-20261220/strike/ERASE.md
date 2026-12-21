# An explicit range for erasing the initial trits

**PROPOSED.** This combines [Bands §4](BANDS.md) with the stronger [linear phase estimate](LINEAR.md). It uses the p-adic Subspace Theorem. Time is counted in shortcut steps. Put
$$
  \gamma=\log_2 3,\qquad \theta=1/\gamma-1/2,\qquad
                     \eta_*=\frac{\gamma\theta^2}{1+\gamma\theta}.
$$
Numerically $\eta_*$ is about $.02250$, whereas $\theta$ is about $.13093$.

## 1. Uniform total variation on a translated interval

Let l tend to infinity. Choose any $0<\eta<\eta_*$, and prescribe a **single** residue modulo $3^a$ for $0\le a\le\eta l$. Take X uniform in any interval of H consecutive positive integers. For every $A>0$, conditioning X on that residue changes the law of
$$
                     (Q_l(X),T^l X)                               \tag{1}
$$
by total variation at most
$$
      O_{\eta,A}\big(l^{-A}+3^a2^l/H\big),
$$
provided the class is represented. The same holds for arbitrary nonempty unions of these classes and for the whole subsequent trajectory as a function of (1). This is a uniform error for each class, with no charge proportional to the reciprocal of its density. For example, take $l=\lfloor .95\log_2 H\rfloor$ and any $3^a\le H^{.033}$. The conclusion holds with error smaller than each inverse power of $\log H$.

Here are the changes to Bands §4. Choose sufficiently small $\zeta>0$ and keep $|q-l/2|\le\zeta l$. For the primitive-frequency estimate at $q<r\le q+a$, split off a suffix of length $s=\lceil\gamma r\rceil$. This still has $2^s\ge3^r$, exactly what the suffix norm bound uses. The prefix length $n=l-s$ is at least
$$
                     \gamma(\theta-\zeta-\eta)l-1.
$$
The choice $\eta<\eta_*$ means $\eta<\theta\gamma(\theta-\eta)$. Thus $0<j=r-q\le\eta l$ satisfies $j\le(\theta-\epsilon)n$ for some fixed $\epsilon>0$ when $\zeta$ is small enough. Apply Linear (1) at any required power F on the prefix. The rest of the proof of Bands §4 is unchanged, with the end-block cost shown explicitly.

This assertion concerns a full transition law and arbitrary translations. For fixed invariant marks on proportional intervals [PR 230, Flow](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md) gives a different comparison allowing much larger multipliers.

## 2. A concrete consequence for rare endpoints

In [Memory §1](MEMORY.md), using this stronger input, take
$$
    u\le Y^{1/100},\quad L=\log_2 Y,\quad l=\lfloor .95 L\rfloor,\quad
    d=\lfloor .0200 L\rfloor,\quad t=\max(1,\lfloor .0003 L\rfloor).
$$
Then conditionally on $G(y)>u$ the joint law of the sampled incoming word W and
$$
   \left( (T^i y\bmod2)_{0\le i<t},\ Q_l(y),\ (T^{l+j}y)_{j\ge0}\right)
$$
differs by $o(1)$ in TV from the product of the conditional law of W and the **unconditional** law of this displayed tuple on the odd interval. The incoming word may be replaced by the pair of W and the first d trits. No mean or regularity assumption is made on an observable of the future.

Indeed $d>\log u/m$ by a fixed proportional margin, because $.01\log 2/m<.0200$. The [Clock §5](CLOCK.md) truncation therefore applies. Given any initial t-bit tape with q ones the image interval has length $H=Y3^q/2^t+O(1)$ and we compare residues of precisions $d+q$ and q, exactly as in Memory §2. We have
$$
             (d+q)/(l-t)<.022<\eta_*,
            \qquad 3^{d+q}2^{l-t}/H\ll 3^d 2^l/Y=o(1).
$$
Use §1 for $l-t$ and mix over tapes. The trit test and sampler can now be imposed with the same error by the argument of Memory. For a fixed bounded cutoff the future tuple determines whether it is ever reached for sufficiently large Y, since $y/2^l\to\infty$. Thus this statement also compares **all** eventual decisions at such a cutoff, unconditionally and conditionally, without presuming a limiting fraction.

## 3. A limitation from counting

There is an upper obstruction at $\theta$ for the same fixed-l experiment, even with no partial-block error. This does **not** claim that the gap between $\eta_*$ and $\theta$ has been filled.

Take a single block $1\le X\le3^a 2^l$. In each fixed residue class (1) has support of size at most $2^l$. In the unconditional law discard words with $D(w)/2^l>l^4$ or $q>.55l$, at cost $o(1)$ as in Bands. At any retained atom $(q,z)$ the word must satisfy
$$
                   D(w)\equiv 2^l z\pmod{3^q}.
$$
The D values are distinct at fixed q. Each can give at most one X for the specified z. The retained mass at the atom is at most
$$
             (1+2^ll^4/3^q)/(3^a2^l)\ll l^4/3^{q+a}.
$$
Consequently on the counts $q+a\ge l/\gamma+l^{1/4}$ the whole conditional support has unconditional mass $o(1)$. If $a\ge(\theta+\epsilon)l$, those counts have unconditional probability $1-o(1)$, so the distance tends to one, uniformly over the prescribed residue. Even for $a=\lfloor\theta l\rfloor$ these counts have probability tending to one half, giving a TV lower limit of at least one half.

The sharpness of the **phase** estimate and the support obstruction here concern different objects. A single primitive coefficient is insufficient to control the sum over all frequencies.
