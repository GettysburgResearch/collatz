# Below two halvings per odd step at every supplied target

**Proposed written theorem.** For paths with a strict score record at the target there is an open interval of exact entropy exponents on the late side of two. The supremum here is over **all** trit targets. With the supplied-root lower input the infimum over units has the same exponent. The interval can depend on the required score slope. We then apply this to the unconditioned survival tail in [SURVIVAL](SURVIVAL.md).

[PR 231, EXCURSIONS][E] and [DELAY][D] give the ordinary fast side and a strict loss test on the late side. [PR 237, PRESSURE](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/PRESSURE.md) already gives the strict pressure here under the strict version of (1), with stronger information on patterns. Its tangent condition at $p=1-2^{-s},\ \beta=1/h$ is exactly (1) with $>$ in place of $\ge$. See also [TWO_ENTROPIES](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/TWO_ENTROPIES.md) for a larger interval. This section gives another derivation of the bound including the equality case and supplies the inputs to SURVIVAL. In particular DELAY §1 uses the forward bit test at a supporting point. We use this test on *each long excursion*, and clip the remaining blocks by [TILT](TILT.md). The result below gives the exact curved exponent on an interval, including when the target can vary arbitrarily in the ternary integers. No hypothesis on ordinary stopping times enters it.

## 1. A uniform tilted bound

Use [TILT](TILT.md) notation, including binary logarithms and $\gamma=\log_2 3$. Fix any
$$
  \gamma<h<2,\qquad \delta=h-\gamma,\qquad
  \kappa=1-H_2(1/h)>0 .
$$
For every fixed $s>0$ such that
$$
                \log_2 R_s+\delta(s-1+\kappa)\ge0,               \tag{1}
$$
uniformly in the incoming trits $y$,
$$
 \boxed{\displaystyle
   \sum_{\substack{|w|=n,\ w\ {\rm legal\ at}\ y\\
                   T_i\ge hi\ (1\le i\le n)}}
        3^n p_s(w)\le 2^{o(n)} .}                                \tag{2}
$$
In particular (1) is **strict at $s=1$**, so it covers a two-sided neighborhood. When $s>1$ is close to one the factor $R_s^{-n}$ grows exponentially. The unshifted proof in TILT cannot ignore it.

Take a total $t/n\to a>h$ with $s=\log_2(a/(a-1))$ satisfying (1). Then the count in (2) at total $t$ is at most
$$
                         2^{n(F(a)+o(1))},                          \tag{3}
$$
by the common word probability. For $a>1/\theta_*$ this is also a lower bound at every unit, even with strict inequalities throughout and the next trit state required to be a unit. Here $\theta_*$ is the entropy threshold in [TILT §5](TILT.md). The lower bound there works with the additional barrier. In its proof choose $a'>h$ and $a'-\epsilon>h$. Each fixed block has positive net increment at slope $h$, internal loss at most $(h-1)$ times its length, and the final short correction has bounded length. The first gap can be enlarged by a bounded amount to cover all these internal losses strictly. This proves (3) with equality of exponents for every $a$ sufficiently close to two.

## 2. Proof using the shifted score

Take cuts at suffix minima of $T_i-hi$, counting equality as a minimum. Between cuts the score relative to the left cut has final value $l\ge0$, and all intermediate values exceed $l$. For such a piece of $r$ gaps with total $T_r=hr+l$, the unshifted scores satisfy
$$
                   S_r=\delta r+l,\qquad
                   S_r-S_i\le\delta(r-i)\quad(1\le i\le r).
$$
At a common positive odd representative $z$ of the current trits the sources at this total are distinct integers in
$$
    \left[2^{S_r}z-C_\delta 2^{\delta r},\ 2^{S_r}z\right],
$$
by the affine formula of TILT §3. From the **source** forward the total of the first $q$ full gaps is at most $h q$ for every $q<r$, by the intermediate inequalities read backwards. Thus among the first $m=\lfloor\delta r\rfloor$ shortcut parities at the source at least $\lfloor m/h\rfloor$ are odd. Here $\lfloor m/h\rfloor<r$. The interval meets only $O_\delta(1)$ periods modulo $2^m$. The parity bijection and binomial estimate bound the number of choices by
$$
                         O_h((1+r)2^{\delta r(1-\kappa)}).
$$
The parity bijection follows by lifting from $2^j$ to $2^{j+1}$, since at date $j$ the two lifted images differ by an odd number. Multiply by $R_s^{-r}2^{-s(\delta r+l)}$ and sum over totals with $l\ge0$. The resulting cost is at most
$$
           O_{h,s}(1+r)\big[R_s\,2^{\delta(s-1+\kappa)}\big]^{-r}.
$$
Thus a whole long piece again costs only a polynomial, by (1).

For fixed-length blocks of $m'$ gaps use the clipped estimate (3) of TILT, valid for every positive $s$ by its proof. Write $J(v)=T_{m'}(v)-h m'$. Restoration costs at most $s(-J(v))_+$ bits, since
$$
          3^{m'}p_s(v)=[R_s2^{s\delta}]^{-m'}2^{-sJ(v)},
 \qquad R_s2^{s\delta}\ge2^{\delta(1-\kappa)}>1 .
$$
The shifted score increments are bounded below by $1-h$. Apply the finite list of scales in TILT §4 with this shifted score. The restoration bound (7) there holds with the right side multiplied by $\max(1,s(h-1))$ and the long-piece estimate just proved takes the place of (6). This gives (2) by letting the tolerance tend to zero.

## 3. Record prefixes in raw time

Use the shortcut map. For integer $t\ge0$, $u\ge3$ and $p$ sufficiently close to $1/2$ we have, uniformly in $u$,
$$
 \sum_{\substack{T^t x=u\\ t\ \mathrm{a\ strict\ record\ of}\ j-hQ_j}}
             (1-p)^{t-Q_t(x)} (3p)^{Q_t(x)}\le 2^{o(t)}.         \tag{4}
$$
This means fixed $p$ such that $s=-\log_2(1-p)$ satisfies (1). Every full gap in reverse costs $(1-p)^{g-1}3p$ and the strict record makes $T_i>hi$ at every full gap. The leftover inverse even steps cost at most one, their number fixed by the word and $t$. Sum (2) over at most $t+1$ gap counts, including zero. For even $u$ the last gap forward need not be the full valuation, but every actual gap word still passes legality. The same raw estimate applies directly to legal words at any trit target.

Taking $h=35/22$ gives the familiar strict record. Every such path has $x\asymp u\,2^t3^{-Q_t(x)}$ by [PR 231, RECORD_CONES §1][R]. Consequently for **independent real parameters** $b,z$ near $1,0$ respectively, uniformly in $u\ge3$,
$$
  \sum_{\substack{T^t x=u\\t\ \mathrm{a\ strict\ record}}}
        x^{-b}2^{zQ_t(x)}
   \ \le\ u^{-b}\left(\frac{1+2^z3^{b-1}}{2^b}\right)^t 2^{o(t)}. \tag{5}
$$
Indeed take $p/(1-p)=2^z3^{b-1}$ in (4). The estimate holds with $o(t)$ depending on the parameters. No uniform prefactor, local limit, or claim about a growing neighborhood follows from (2).

[E]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/EXCURSIONS.md
[D]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/DELAY.md
[R]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
