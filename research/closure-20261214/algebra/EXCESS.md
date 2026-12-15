# Exact growth and typical competitors in each excess layer

**Proposed written theorem, source-qualified.** We use the setup and elementary cut in [UNIFORM](UNIFORM.md) together with [PR 237, PRESSURE (1)–(4)](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/PRESSURE.md), including its entropy and inverse supply hypotheses. The critical shortcut estimate used in [WIDTH §2](../coordinator/WIDTH.md) suffices for the upper exponent on that clock. We include the argument to keep the word-frequency conclusion and the conversion between clocks explicit.

Take a family $\mathcal W$ as in UNIFORM, closed under factors, containing arbitrarily long words, and satisfying condition 2 there. Recall $N_w(d)$ counts all competitors v at the given terminal with the given number of steps or gaps, for which $A_v=b^{-d}A_w$. In particular no constraints from the reference language apply to v.

## 1. Result on either clock

Define
$$
    L(d)=\sup_{w\in\mathcal W}N_w(d),\qquad
    a=\lim_{n\to\infty}\frac1n\min_{|w|=n}\log_2 A_w>0,\qquad
    \gamma=\log_2 3.
$$
The minimum exists because the possible values at fixed length have bounded integral bit counts or clocks. The limit is the supremum over n by superadditivity. We have $0<a\le\gamma-1$ on either clock.

Put
$$
 \begin{array}{c|c|c|c}
 & b & r(s) & p(s)\\ \hline
 \text{shortcut} &3&\log_2(1+3^{s-1})-s&3^{s-1}/(1+3^{s-1})\\
 \text{odd gaps} &2&\gamma(s-1)-\log_2(2^s-1)&1-2^{-s}.
 \end{array}
$$
The functions r strictly decrease on $0<s\le1$ to zero. There is a unique $\sigma\in(0,1)$ with $r(\sigma)=a\sigma$. Then
$$
                  \boxed{ L(d)= b^{(\sigma+o(1))d}
                          \quad(d\to+\infty). }                    \tag{1}
$$
This holds at **every** sufficiently large integer excess, even though the family need not be closed under extending words. In particular $\sigma$ is the abscissa for uniform boundedness of $R_s(w)$ in UNIFORM, without deciding boundedness at equality.

The high-count part of a layer has a specific structure. In any sequence $w=w_d$ with $N_w(d)=b^{(\sigma+o(1))d}$, sample a competitor uniformly from this layer. Let j be the first index minimizing its prefix multiplier, on the chosen clock. Write p for $p(\sigma)$. Then in probability
$$
 \begin{array}{ll}
 \text{shortcut:}&
         j/d\ \longrightarrow\big((1+a)/\gamma-p\big)^{-1},\\[2pt]
 \text{odd gaps:}&
         j/d\ \longrightarrow\big(1/p-(\gamma-a)\big)^{-1}.
 \end{array}                                                       \tag{2}
$$
Its suffix after the cut accounts for $o(d)$ excess and the reference prefix to the cut has $\log_2 A_{w[:j]}=a j+o(d)$. In the competitor prefix, read as shortcut bits on either clock, **all macroscopic segments** have every fixed binary word frequency approaching that of independent bits with probability p of one. More precisely, fix a binary word and $\epsilon>0$. The probability that some contiguous segment of at least $\epsilon$ times the prefix bit length has frequency error above $\epsilon$ tends to zero. Occurrences are overlapping and counted within the segment. Each fixed positive tolerance in these assertions has exponentially small error probability.

One example has no unknown parameter. Take the entire odd gap language in [SEPARATED](SEPARATED.md), so $a=\gamma-3/2$. Then the exact excess exponent solves
$$
                     2^\sigma-1 = 2^{3\sigma/2}/3.
$$
The shortcut family of segments from those separated realizations has $a=2\gamma/3-1$, since one may repeat 110 finitely many times. These examples illustrate that pressure estimates and typicality of **alternative** histories can coexist with complete optimization of the reference on every factor. They impose no requirement of typicality on that reference.

## 2. A uniform critical estimate on both clocks

For a binary word f of length t ending at a fixed positive target and with q odd departures, put $A_f=3^q2^{-t}$. As in UNIFORM, call it strict if all its nonempty suffixes have multiplier less than one. Let $r_T$ denote the shortcut r. For $0<\tau<1$,
$$
       \sum_{f\ {\rm strict}} A_f^\tau
                 \le 2^{t(r_T(\tau)+o(1))}.                         \tag{3}
$$
Restricting to words violating the macroscopic frequency conclusion at $p_T(\tau)$ gives a power saving in $2^t$, uniformly in the target. We verify both assertions here.

Take $\kappa=1/\gamma$. First impose the smaller cone in which all nonempty suffixes have odd fraction below $\beta$, for fixed $1/2<\beta<\kappa$. PRESSURE (1) applies at $p=p_T(\tau)$, since for its tangent
$$
 J_p(z)=-\log_2(1-p)-\tau\gamma z
$$
we have $J_p(\beta)\ge1-\gamma\beta>(1-\gamma\beta)H(\beta)$, with H binary entropy. The first inequality holds because the tangent value at $\beta$ decreases as p increases up to $\beta$, and $p<1/2$. Multiplying by $A_f^\tau$ cancels the grade term, giving (3) for this cone. Grades $|q/t-p|>\delta$ for any fixed $\delta>0$ have a strict exponential saving, by taking the tangent at a nearby p on the appropriate side and using strict concavity, or by applying the bound at $\tau\pm h$ since $r_T'(\tau)=\gamma p-1$. On the remaining grades use PRESSURE (4) and choose $\delta$ small enough to compare the frequency targets. This proves both assertions for the smaller cone.

Now cut any strict word at the first maximum of $\beta i-Q_i$ where $Q_i$ counts odds through i bits. The prefix belongs to the smaller cone. If the tail has length h and grade k, its source u for target y satisfies
$$
                u=2^h3^{-k}y-V_{\rm tail},\qquad
                  0\le V_{\rm tail}\ll_\beta 2^{(1-\gamma\beta)h},
$$
because all its prefixes have odd fraction at least $\beta$. At most $O_\beta(2^{(1-\gamma\beta)h})$ integers occur per k and the tail multiplier is at most one. Choose $\beta$ close enough to $\kappa$ that $1-\gamma\beta<r_T(\tau)$. The smaller-cone bound on each prefix now gives (3) with an exponential saving on all $h\ge\delta t$ for any fixed $\delta>0$. On shorter tails a macroscopic violation implies a violation on the prefix for a smaller fixed tolerance. Indeed deleting at most $\delta t$ final bits loses at most that many starting positions in the tested segment, so one may first take $\delta<\epsilon^2/10$ and then take t large. This proves the assertions for (3).

A gap word of length j and total t is strict on gaps precisely when its binary expansion is strict. Any binary suffix starting within a zero run simply prepends zeros to a gap suffix or is entirely zeros. To pass from (3) to the gap estimate at $s\in[\sigma,1)$ set
$$
       \tau=1+\log_3(2^s-1),\qquad
       r_T(\tau)=s-\tau,\qquad r_{\rm gap}(s)=\gamma(s-\tau).
$$
Here $\sigma$ uses the gap clock. Its smallest possible value is $\log_2(3/2)$ at $a=\gamma-1$, so $0<\tau<1$. Also $p_T(\tau)=1-2^{-s}$. At fixed t,j we have
$$
       A_f^s=A_f^\tau\,2^{-r_T(\tau)t+r_{\rm gap}(s)j}.
$$
Use (3) for $j\le t\le Cj$ with large fixed C. The tail $t>Cj$ costs an exponentially small amount even before imposing strictness. Indeed the number of words is at most $2^{H(1/C)t}$ and each weight is $3^{sj}2^{-st}$. Take C sufficiently large. Thus on either clock the quantity of UNIFORM (2) satisfies
$$
               H_s(j)\le2^{j(r(s)+o(1))}\quad(\sigma\le s<1),      \tag{4}
$$
and at $s=\sigma$ any macroscopic frequency violation saves an exponential factor in j.

## 3. Upper bound and concentration

For any $\sigma<s<1$ we have $r(s)<as$. Insert (4) into UNIFORM (2), using $\log_2 A_{w[:j]}\ge (a-o(1))j$ uniformly by definition. This gives $\sup R_s<\infty$ and the upper bound in (1).

For the concentration take a sequence attaining the rate in (1). Its layer at weight $b^{-\sigma d}$ has mass $2^{o(d)}$. We detail how to discard exceptions in the cut, even when the entire reference is much longer than d. Write $d_j$ for the suffix excess as in UNIFORM. For fixed $j,d_j$ the upper bound on this mass before summation is
$$
        O(1+d_j+L)b^{-\sigma d_j}
                          A_{w[:j]}^{-\sigma} H_\sigma(j),         \tag{5}
$$
where $d_j\ge-L$. Restricting the prefix to a subfamily of strict competitors allows its own supremum in place of $H_\sigma(j)$.

* The range $j>Cd$ is exponentially small for large C by UNIFORM (2)–(3) at $s=1$, multiplying by $b^{(1-\sigma)d}$ to restore the layer weight.
* For $j\le Cd$ the last two factors of (5) are at most $2^{o(d)}$ uniformly by (4). Thus $d_j>\delta d$ or $\log_2 A_{w[:j]}>aj+\delta d$ cost exponentially little for every fixed $\delta>0$.
* Away from those exceptions the competitor's prefix has bit length at least $(1-\delta)d$. On shortcuts this follows from $j\ge d-d_j$. On gaps its bit length is the reference prefix total plus $d-d_j$. In the gap case $j<c d$ for sufficiently small c is exponentially negligible as well. Use the $t>C'j$ binomial bound from §2 with $t\ge(1-\delta)d$ and $C'$ large, giving an exponential saving in t. The factor $A_{w[:j]}^{-\sigma}$ is bounded and $d_j$ can be summed.
* Hence $j\asymp d$ with exponentially small exceptions. Apply the frequency saving after (4) in (5). For the one-bit test, the competitor grade divided by bit length tends to p. On the reference prefix $\log_2 A_{w[:j]}=aj+o(d)$ by the upper exclusion and the uniform lower bound. Subtracting grades on shortcuts, or totals on gaps, now gives (2).

All these estimates are for fixed tolerances and do not require the extrema in (1) to converge at a specified rate.

## 4. Lower bound at each exact excess

Let $G(u)=H(u)-\gamma u$. In the shortcut case choose n to be the nearest integer to $d/((1+a)/\gamma-p)$. Use a reference of length n attaining the smallest multiplier. It has $q=n(1+a)/\gamma+o(n)$ odd bits. At its unit endpoint take the smaller strict cone of §2 with $q-d$ odd bits. Since $(q-d)/n\to p$, PRESSURE (3) gives
$$
                  2^{n(G(p)+o(1))}=3^{\sigma d+o(d)}
$$
histories. Indeed $G(p)=\log_2(1+3^{\sigma-1})-\gamma\sigma p=\sigma(1+a-\gamma p)$.

For odd gaps take n nearest to $d/(1/p-(\gamma-a))$ and a reference of **maximum** total at n. Its total plus d is $t=(\gamma-a)n+d+o(n)$ with $n/t\to p$. We need exactly t bits, n odd departures and an odd launch. Apply PRESSURE (3) at the reference terminal y with $t-9$ bits and $n-2$ ones, giving
$$
                  2^{t(G(p)+o(1))}=2^{\sigma d+o(d)}
$$
binary words. Here $-\log_2(1-p)=\sigma$ and the tangent slope is $-\gamma-\log_2(2^\sigma-1)=-\sigma(\gamma-a)$, proving the identity.

To fit both the total and the launch parity, remove the initial run of zeros. This leaves an odd source z. If $3\mid z$, increase its first gap by two, making the new source $4z+1$ a unit. We have at least seven bits still to add. Into any such unit we can prepend **two odd gaps of any prescribed total $m\ge7$**. Choose the second gap h among 1 through 6 so that the predecessor $u=(2^h z'-1)/3$ at the current unit $z'$ is a unit of the required residue $u\equiv(-1)^{m-h}\bmod3$. Indeed among those h satisfying $2^h z'\equiv1\bmod3$, the parity is fixed and both nonzero residues for u occur by reducing modulo nine. Then $m-h$ is a positive legal first gap. The padded history has exactly n gaps and t bits. Its multiplicity is at most $2(t+1)$, by specifying the deleted zero count and the possible two-bit correction. Hence the rate survives. [uniform.py](uniform.py) includes a finite replay of this construction.

The lower bound uses changing finite words. Even when all of them are realizable as segments of one given path, the maximizing segment may move as d changes. No positive ordinary realization of an infinite prescribed code follows.

