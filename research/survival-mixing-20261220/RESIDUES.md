# Which synchronous blocks can also have unlimited least ancestry?

**PROPOSED written theorem.** This completes the residue split for the intersection of the finite block of [Block](BLOCK.md) and the unrestricted ordinary ancestor test. It uses the earliest-arrival sieve of [PR 250, Late](https://github.com/GettysburgResearch/collatz/blob/f1ea8b229fcedd8c88293a5a30dff4c848c1f7ed/research/tate-20261220/synchronous/LATE.md) and the order of choices in [Density](https://github.com/GettysburgResearch/collatz/blob/f1ea8b229fcedd8c88293a5a30dff4c848c1f7ed/research/tate-20261220/synchronous/DENSITY.md). That branch treats residue 1. We include residue 7 and the exclusions, use Block for the longer optimizer comparisons and rederive the tail needed for counting.

## 1. Precise split

At length $n$ require $y\in G_n$, the same-deadline exclusion and the whole unit block of Block §1 with $m=n$. Put $V=T^n y$. For each $v\in\{1,4,5,7\}$, require $y\equiv v\bmod9$. Then for $b+s\le\delta n$ and **each fixed** pair of strings of $b$ leading input bits and $s$ shortcut parities after date $n$, the count is $\asymp 2^{-b-s} M_n$. Adding the condition $y\in A_n$, i.e. no smaller positive launch reaching $V$ at any clock, gives this split.

| $v$ | Block length including the odd predecessor | Count with unlimited least ancestry |
|---:|---:|---|
| 1 | 3 | $\asymp 2^{-b-s}M_n$ |
| 4 | 3 | zero |
| 5 | 4 | zero |
| 7 | 5 | $\asymp 2^{-b-s}M_n$ |

Here $\delta>0$ is sufficiently small and absolute for the displayed orders. In each nonempty case a sufficient subset, the same for every choice of strings, has size $\gg M_n$ with relative cell error $O_A(n^{-A})$ for every fixed $A$ on shrinking the allowed fraction. We do not assert that relative estimate for the whole intersection. The prescribed future word is read after the tests end.

For $v=5$ the smaller integer $(2y-1)/3$ maps to $y$ in one step. For $v=4$ the smaller integer $(8y-5)/9$ reaches $y$ in three, through $(4y-1)/3$ and $2y$. Both contradict the unrestricted condition. The remaining two unit classes $2,8\bmod9$ also have a smaller immediate predecessor, so $1,7$ exhaust the possibilities among odd units for the unrestricted test. The statement addresses **finite** blocks only.

## 2. Protecting the two surviving residues for any fixed delay

Use Share §2 with fixed $r,D$, suffix length $n$, $t=n+R$, endpoint $Y=T^t y$ and full count $q=Q_t(y)$. The choice of constants is made below. We have $R\ge1024$, all arrivals through $n$ bigger than $y$, the capped comparison of Share §2a with nonunits included, and
$$
        \frac{2^tY}{3^q}
          =y+1+(2/3)^R(\mathcal R(a_h)-1)<y+1+(8/9)^R            \tag{1}
$$
by (3) there and $(4/3)^R>1+6D$. No positive arrival at $Y$ at time $t$ has count above $q$. Indeed if one did, run through its surplus odd departures and prepend as many even steps as the removed length. This gives an even count-$q$ launch at time $t$. By the capped comparison and (1) it equals $y+1$, impossible since $T^R(y+1)=(y+1)/2^R\le y$ would arrive in $n$ steps.

Fix any $K\ge1$. Suppose $d\le K$ is the first positive excess over $t$ allowing a smaller arrival $z$. The deadline result in Share implies $T^i z\ge y$ for $1\le i\le d$. Write $w=T^d z$, $a=Q_d(z)$, $j=q-Q_t(w)\ge0$, $g=a-j$. Then
$$
                y\le w/3^j<y+1+(8/9)^R .
$$
For the first $d$ parities of $z$ let $\mathcal D$ be their affine numerator, so $2^d w=3^a z+\mathcal D$. For fixed $K$ and sufficiently large $y$, $z<y$ forces $3^g>2^d$. Indeed $z=2^d3^{-g}(y+O(1))-O_K(1)$, with the first parenthesis at least $y$, excluding $g\le0$ first. For $1\le i\le d$ the same formula on the remaining suffix and $T^i z\ge y$ imply $3^{g-Q_i(z)}\le 2^{d-i}$. In particular the constraint at $i=1$ gives
$$
     F_i=\lfloor\log_3(2^i)\rfloor,\qquad
     g=1+F_d,\qquad Q_i(z)\ge g-F_{d-i}\quad(1\le i\le d).         \tag{2}
$$

For each word in (2) put $e=3^j(y+1)-w$. Then
$$
 -3^j(8/9)^R<e\le3^j,\quad
 2^de+\mathcal D\equiv0\bmod3^j,\quad
 2^d(y+1)\equiv(2^de+\mathcal D)/3^j\bmod3^g.                    \tag{3}
$$
Thus at most two residues modulo $3^g$ are forbidden by each word. When $d\le100$ the lower bound for $e$ is greater than $-1$, and $e=0$ would give $T^R w=3^j(y+1)/2^R\le y$ for large $y$, impossible at remaining length $n$. Thus there is only one candidate, obtained in $(0,3^j]$.

### Exact mass calculation

Run **python3 -B check_residues.py**. This is a separate implementation of the Late certificate, with backward counts of possible completions and a tree of forbidden low trits. The mass is relative to **all** residues. Through $d=22$ enumerate the words and remove only new forbidden cylinders from each initial residue. The live masses are $412942/4782969$ for residue 1 and $473759/4782969$ for residue 7. For $23\le d\le512$ use the number of words satisfying (2) divided by $3^g$, doubled after $d=100$. Their sum is below $0.066$. Beyond 512, $g>5d/8$ and $\sum_{\text{all words}}2^{Q_d}=3^d$, so the undoubled cost is at most $(3/2^{13/8})^d<(39/40)^d$. The doubled remaining sum is below $0.0002$. The exact combined lower bounds, rounded **down** in millionths, are 20624 and 33340 respectively. Each exceeds $1/50$.

In particular for **every fixed** $K$, each initial residue has a set of good residues modulo $3^{\max(2,K)}$ of mass at least $1/50$, ensuring no smaller arrival through $t+K$ for large enough $y$ as above. Use just the exclusions through $K$ if $K$ is shorter than the enumeration. The mass bound is independent of $K$, while the starting threshold may depend on it.

## 3. Retaining positive mass and removing the deadline

Use Share §3 with $N=n+r$ and the $r$ leading zero bits imposing $X<2^n$. Choose $D$ large enough for failure of its profile (2) to remove less than $1/200$ of the forced-run population for every fixed $r$ and sufficiently large $n$, by [Floor §4](FLOOR.md). Next choose $r$ large in terms of $D$ for all the fixed comparisons of Share and Block and $R_0=r-\lceil\log_3(2D)\rceil\ge1024$. Ensure the same comparisons hold with $h=0$ for any run length from $R_0$ through $r$. Then $R\ge R_0$ on the good profile.

For $v=1,7$ impose the good trits of §2 for any fixed $K$, using the early deletion $\widehat h$ of Share §3. The map $X\mapsto(X+1)/2^{\widehat h}-1$ permutes trit strings at each fixed record. Thus by Relative (1) at least $1/50-o(1)$ of this population remains before the profile failures, and the error in $\widehat h$ costs $o(1)$. For the cases without unrestricted ancestry just impose the requested residue with mass $1/9+o(1)$. After bounded multiplicity there are $\gg M_n$ distinct $y<2^n$, with a common lower constant independent of fixed $K$. Append $R$ steps at $V$ to see that the delay exclusion through $t+K$ at $Y$ gives the exclusion through $n+K$ at $V$.

For completeness, the bit-horizon estimate needed to remove the deadline is
$$
 \#\{0<z<2^n:\ T^i z\ge z\ (i\le n+d)\}
              \ll M_n e^{-c\min(d,n)}.                           \tag{4}
$$
Here exclude $z=1$ or absorb it by choosing $c$ small. Apply Relative (1) at length $n+d$ with $d$ leading zeros for $d$ up to a fixed small fraction of $n$. Use weak growth and the bit-horizon count from the first note. Beyond this range use monotonicity. This gives (4) without the tail estimate on any other branch.

The map $y\mapsto V$ is injective on the retained set by the deadline exclusion. For arrivals by $2n$ missed by the $n+K$ test, take the least launch. It stays above or at its starting height. Sum (4) over $K<d\le n$ since the start and clock determine $V$. This costs $O(M_n e^{-cK})$. For even later arrivals use the last entrance argument of [Ancestors §3](ANCESTORS.md) with its fixed proportional extension: the missed set after checking through $2n$ is contained in the missed set after the shorter check and is exponentially small relative to $M_n$. Choose $K$ sufficiently large and fixed only after the common positive lower constant has been obtained. This proves positive mass at the bit horizon in each surviving case.

## 4. Reading a sufficient subset in the table

Require $y\in G_n$ of the indicated residue with no smaller arrival at $V$ by $n$, and the unlimited flag when required. Require for **some** $R_0\le R\le r$ an initial run of $R$ ones and
$$
 b_l(V)\ge (3/2)^R y(1+\min(l,n-R-l))^2/D\qquad(0\le l\le n-R),
$$
where $b_l$ is the minimum over all positive incoming launches at length $l$. This holds on the retained set by appending $R$ steps to test the profile at $Y$ and using $(3/2)^R y\le (3/2)^r X$.

Conversely these tests give the hypotheses of Share §2 with $X=y$, run length $R$, suffix length $n-R$ and maximal successful deletion zero. Indeed a positive deletion would give a smaller start arriving by $n$, and a zero start could not reach $V$. For the deterministic comparisons discard all $y<2^{0.8n}$ as an exponentially small counting error, including in each prescribed cell. Block gives the full synchronous comparison. The finite thresholds are rational with polynomial numerator and denominator, so the event before that final size discard is visible in [Profile (2)](PROFILE.md). This proves the uniform cell assertions of §1, using Relative for the upper bound.

### Dependency order

These arguments give a packet-internal lower bound $|A_n|\gg M_n$. There is no normalization loop. Use Relative, the **unnormalized** exceptional-set arguments of Ancestors, Profile on $G_n$, Floor, Share and Block first. The only new ingredient for the lower bound here is the Late sieve reproduced above. Then normalize Ancestors. This does not provide a density for any fixed infinite orbit.
