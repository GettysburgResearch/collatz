# Many adjacent intercept winners past the binary horizon

[Share](SHARE.md), [Block](BLOCK.md) and [Residues](RESIDUES.md) now give positive proportions, stronger comparisons and prescribed future words. This note supplies the original signed and odd-depth comparisons.

**PROPOSED written theorem.** We apply the same estimates as [Sandwich](SANDWICH.md) to the **other** inverse optimization in the project. A high lower bound on every short incoming history makes a signed comparison decisive. A biased coupling localizes the winning index before we specify a trit of the ordinary input.

## 1. Statement

Use $T(2v)=v,\ T(2v+1)=3v+2$. Write $S$ for the odd return and $A_i(y)$ for the number of shortcut steps used through $i$ odd returns of an odd launch $y$. An odd unit is a positive odd integer prime to three. At odd depth $i$ say $y$ wins if $y/2^{A_i(y)}$ is least among the odd units reaching $S^i y$ after exactly $i$ odd returns, allowing any number of halvings. This minimizes the normalized start, equivalently maximizing the intercept. It differs from being the least ordinary ancestor.

Let $k$ satisfy $\log n=o(k)$ and $k=o(n)$, and let $H,L_*$ be as in Sandwich. There are at least
$$
                     2^{Hn-L_* k-o(k)}                            \tag{1}
$$
distinct $1<y<2^n$ with the following properties.

* $y\equiv5\bmod9$ and $a(y)=v_2(3y+1)=1$. Its first unit predecessor is $P(y)=(8y-1)/3>y$, and $S P(y)=y$.
* $T^i y>y$ for every $1\le i\le n+k$.
* For every $l\ge0$ with $A_l(y)\le n+k$, **both $y$ at depth $l$ and $P(y)$ at depth $l+1$ win**, at the same odd endpoint.

For fixed $k/n\to\delta>0$ sufficiently small the same construction gives a lower rate per input bit of $H-L_*\delta-O(\delta^2)$. Only $y$ is constrained below $2^n$. We do not additionally claim that these same $y$ are least ancestors. In particular (1) is an obstruction to bounded-depth versions of the permanent-pair strategy. It does not produce a pair winning at all depths.

We use the alignment idea of [PR 250, Align §1](https://github.com/GettysburgResearch/collatz/blob/0975ce790877a59bfa4fed416fb190f0e9d79e0c/research/tate-20261220/winners/ALIGN.md), the predecessor test from [PR 251, Winner pairs §1](https://github.com/GettysburgResearch/collatz/blob/738ed839c92ed142c20a1fc18f43d1f605326298/research/inverse-circuits-20261220/Collatz-Winner-Pairs.md) and the signed comparison of [PR 248, Signed](https://github.com/GettysburgResearch/collatz/blob/0c42c2a4bb18fbc5a1ec7d61919f593be9763edb/research/complexity-20261220/incoming/SIGNED.md). We include all three steps needed here. In particular the post-run word can be **much longer** than the initial odd run. Our replacement hypothesis concerns its actual incoming values, established in §5 for the population in (1).

## 2. A deterministic deletion test

For a launch $x=2^r u-1$ set $a=T^r x=3^r u-1$, $Y=T^m a$, $N=r+m$ and $q=Q_m(a)$, where $Q$ counts odd departures. Assume
$$
  T^j z=Y,\quad z>0,\quad 0\le j\le m
        \qquad\Longrightarrow\qquad
                 z\ge B=x\,2^{(\lambda-1)r-\zeta r},              \tag{2}
$$
where $\lambda=\log_2 3$ and $\zeta=1/100$. Suppose $r/\log N$ is sufficiently large and $x$ is large. The $(r+1)$ possible deletions are
$$
         x_h=2^{r-h}u-1,\qquad a_h=3^{r-h}u-1
                    \quad(0\le h\le r).
$$
Call $h$ successful if $x_h>0$, $T^m a_h=Y$, and $Q_m(a_h)=q+h$. This keeps the total count at $q+r$ and advances the arrival by $h$. Zero is successful. Take the **largest** successful $h$, put $R=r-h,\ y=x_h$. From $a_h\ge B$ and $a+1=(3/2)^r(x+1)$,
$$
                       \lambda h\le\zeta r+1.                    \tag{3}
$$
In particular $R\ge2$. The first $R$ steps of $y$ are odd, so they grow strictly. Every state from then through $Y$ is at least $B$ by (2).

We claim that no positive $w$ and integer $j\ge0$ satisfy
$$
    T^{R+m}w=Y,\qquad Q_{R+m}(w)=r+q-j,\qquad w<3^j y.           \tag{4}
$$
There is no unit requirement on $w$.

### Proof

Suppose (4) holds and put $v=3^j(y+1)-w>3^j$. Extend the shortcut to negative integers. Since $y+1$ is divisible by $2^R$, the first $R$ parities of $w$ and $-v$ agree. Write $b$ for their number of zeros. Put $v_i=-T^i(-v)>0$ and $W=T^R w$. Then
$$
 W=3^{j-b}(a_h+1)-v_R,\qquad
        Q_m(W)=Q_m(a_h)+b-j.                                    \tag{5}
$$
In particular for $d=b-j$, subtracting the affine endpoint formulas with offsets $\mathcal R$ as in the first note gives
$$
         3^d v_R=1-\mathcal R(a_h)+3^d\mathcal R(W),              \tag{6}
$$
where the offsets refer to those last $m$ steps. Since all states from $W$ through $Y$ are at least $B$,
$$
  1+\mathcal R(W)/W
        =\prod_{i<m:\,T^i W\ {\rm odd}}(1+1/(3T^i W))
        \le \exp(m/(3B)).
$$
Assume $B\ge m$, which follows in this regime. Thus by (5)
$$
       3^d v_R\le 1+m(a_h+1)/B\le 1+2m\,2^{\zeta r}.             \tag{7}
$$
On a zero the positive magnitude of the negative path halves. On a one it changes from $z$ to $(3z-1)/2$, nondecreasing and at least $4z/3$ when $z>1$ is odd. If the magnitude had never reached one through step $R$, we would have
$$
     3^d v_R > (3/2)^b(4/3)^{R-b}\ge(4/3)^R ,
$$
contradicting (7) and (3) for large $r/\log N$. Hence $v_R=1$, since $-1$ is fixed. Also $1\ge v/2^b>3^j/2^b$, so $b>j$ and $d>0$. Now $h+d\le h+b\le r$ and (5) becomes
$$
                         W=a_{h+d}.
$$
The count in (5) is exactly the extra count needed for another successful deletion. If $x_{h+d}=0$ then $h+d=r$ and $u=1$, implying $W=0$, impossible. This contradicts maximality. This proves the claim.

The dependence on the initial signed offset $v$, which can be very large when $j$ is large, cancels in (7). In particular there is no need to union bound over possible exponents of competing launches in this deterministic argument.

## 3. Recovering both optimization problems at every earlier odd endpoint

Assume in addition $y\equiv5\bmod9$. Its first $R\ge2$ departures are odd, giving $a(y)=1$. The predecessor formula in §1 follows by testing the possible first gaps $1,2,3$ modulo nine. Take $l>0$ with $A=A_l(y)\le R+m$. If $y$ loses at depth $l$, let $z$ be an improving odd unit of clock $C$. When $C\le A$, put $w=2^{A-C}z$. It meets $y$ at $A$ with the same count and $w<y$. When $C>A$, write $z=2^{C-A}y-e$ with $e>0$, and put $w=T^{C-A}z$. With $j=Q_{C-A}(z)$ one has $w=3^j y+T^{C-A}(-e)<3^j y$. It meets $y$ at $A$ with count deficit $j$. Either comparison persists by following the common path to $Y$, contradicting (4). Depth zero for $y$ is automatic.

Now suppose an odd unit $z$ of clock $C$ at depth $l+1$ improves on $P(y)$, with $A=A_l(y)$ also allowing $l=0$. From that improvement and the optimality of $y$ when tested against $S z$,
$$
                2^{-3}<y-3z\,2^{A-C}\le 2^{A-C}.                \tag{8}
$$
If $C\ge A$, multiplying by $2^{C-A}$ gives a positive integer at most one. Thus $3z+1=2^{C-A}y$, with $C-A<3$, contradicting the least unit gap. If $C<A$ put $d=A-C>0$. The difference in (8) is odd and strictly below $2^d$, so $\lfloor y/2^d\rfloor=3z$. For $d\le R$, $3\mid u$ since $3\mid y+1$, hence this floor is $2^{R-d}u-1\equiv2\bmod3$, impossible. For $d>R$ the launch $z<y$ reaches $Y$ by following the common path in $R+m-d<m$ steps. This contradicts (2). The two optimizers therefore win for every indicated $l$.

## 4. Localizing the successful deletion

Use the following variant of Sandwich. Take its $r,s,T_0$ and set $m=T_0-r=n+k$, $N=T_0$. The initial $r$ symbols are forced ones. On the next segment through $a_*=\lfloor9n/16\rfloor$ take independent Bernoulli-$p$ symbols. On the remaining $L=n-a_*$ symbols take independent Bernoulli-$P$ with
$$
   q_*=\lceil pL+(p-1/2+\epsilon)s\rceil,\qquad P=q_*/L .
$$
The actual $s$ subsequent parities are still determined by the ordinary launch below $2^n$. The choices of $\epsilon$ and $J$ are as in Sandwich, allowing smaller fixed saving constants. We work before imposing count or score restrictions.

Except at cost $O_D(n^{-D})$ for every fixed $D$, the entire set of successful deletions is readable by date $\lfloor n/8\rfloor$. For a particular $h\ge1$ compare $U=a$ with $V=a_h=3^{-h}(U+1)-1$ using the coupling of [Flip §2](FLIP.md). The initial gap is $h$ and the initial translation $3^{-h}-1$. Success is precisely fusion by the end, i.e. gap zero and translation zero. This follows from the required terminal count and equality. Before that, fusion is permanent. A zero launch can be ignored here since it cannot give the terminal equality.

We give details to handle the possible delay at zero gap. Until date $\lfloor n/8\rfloor$ after including the initial $r$ steps, the unforced input is iid with parameter $p$. At cost $O(n^{-D-3})$, by the exponential martingale, any visit to gap zero in this segment has both $h$ and the number of mismatches before it bounded by $C_D\log n$. With the same error budget the absolute prefix scores on the unforced portion are bounded by $n^{2/3}$. At any such zero visit the two aligned prefix words therefore have all subinterval scores bounded in magnitude by $2n^{2/3}+O_D(\log n)$. By the affine formula the difference there is an ordinary integer of magnitude at most $2^{O(n^{2/3})}$, since the initial slope has canceled and the initial translation has real size at most one. Integrality also follows by evaluating at the actual $U,V$. Unless zero, the difference permits only $O(n^{2/3})$ agreements. Thus on nonfusion the total number of dates at gap zero is $o(n)$ in this initial segment.

On all other dates apply Flip (8)–(9) and the bounded-valuation prediction argument in Sandwich §5. This gives $\gg n$ jumps by the cutoff on nonfusion outside a stretched exponential exceptional set. The biased martingale then forces gap at least $c n$ for some absolute $c>0$ except with exponentially small additional probability. Until date $n$ the remaining independent symbols have upward probability at least $p$ at jumps, so dropping to $c n/2$ costs exponentially little even through the bias change. Choose $s<c n/2$ as allowed. The last $s$ arbitrary symbols cannot repair that gap. Union over $h\le r$ and increase $D$. All the early tests on $a_h$ use only the prefix, since division by three is defined on each binary residue ring. This proves the asserted localization.

## 5. Producing the barrier and the right residue together

### 5a. Prefix choices

On each of the two unforced segments through $n$, require positive prefix scores starting afresh there, and total counts $\lceil p(a_*-r)\rceil$ and $q_*$ respectively. Their joint mass is $\gg n^{-3}$ by the two binomial and rotation estimates. Reveal the record retaining all letters except orientations of mixed pairs on the interval $[n/3,n/2)$, rounded to whole pairs. Keep the records that admit at least one of these words, allowing all orientations afterwards. On this enlarged event counts do not change and no prefix score decreases by more than $\lambda<2$ relative to an admitted word. In particular $S_d\ge S_r-2$ for $r\le d\le n$, and $S_n\ge S_r+(\mu+\lambda\epsilon)s$. Here $S_r=(\lambda-1)r$ is the score of the forced ones.

Let $\widehat h$ be the greatest deletion with early fusion as in §4, including zero. It is now a function of the revealed record. Require
$$
                       x+1\equiv 6\cdot2^{\widehat h}\pmod9 .    \tag{9}
$$
This keeps a fraction $1/9+o(1)$ of the enlarged event. To check the relative precision needed here, apply [Scales (1)](SCALES.md) at $K=2$ and output parameter zero on the hidden interval. Its proof is unchanged, since all pairs in the band have the iid critical law and the count at entry is $\gg n$ except at exponentially small cost. The counts and letters after the band need no assumption. For every fixed inverse power we thus have the corresponding averaged conditional Fourier bound for all frequencies up to any fixed polynomial. By the discrepancy estimate of [Log §2](LOG.md) the conditional interval errors, averaged over records, are $O_D(n^{-D})$. The phase decodes $x\bmod9$ by (6) of the first note, with $R(W_{[0,n)})/2^n=O(n2^{-n})$ on the enlarged event. Thus one can prescribe the residue depending on the record, even at this polynomial cost. Remove the errors in §4 so that $\widehat h=h$. Then $y+1=(x+1)/2^h\equiv6\bmod9$.

### 5b. Raising the incoming floor

Impose the tail score condition of Sandwich §3. Its failure probability is smaller than any inverse power by Sandwich (4), which holds here since its two bands are entirely in the first unforced segment. Now $S_d\ge S_r-2$ through $N$ for all $d\ge r$. The full score $S_N$ is at least $S_r$. In particular for every $d\ge r$, writing $W=zu$ with $|z|=d$ and using $\mathcal R$ for the word offset,
$$
            \mathcal R(u)\le 4N\,2^{S_d-S_r}.                    \tag{10}
$$
Indeed each term in that offset uses a score relative to the cut and every absolute score after the cut is at least $S_r-2$.

We claim (2) except on a negligible set. If it fails, take the smallest positive launch reaching $Y$ by $m$. Launches smaller than $n$ in this test give only $O(n^2)$ possible endpoints. They will be removed by counting at the end. Otherwise this ancestor stays at least its own launch, so the log correction is less than one bit. Its score is at least $S_N-S_r+\zeta r-1$, by the definition of $B$. As in Sandwich §4 take a maximum-score eligible word $v$ at $Y$ of length at most $m$ with count at most the full count of $W$. It has at least the indicated score, by the same truncation of any excess ones, and has strictly positive prefix scores. With $d=N-|v|\ge r$ the excess $g$ over the aligned suffix $u$ satisfies
$$
        \lambda g\ge S_d-S_r+\zeta r-1\ge \zeta r-3.              \tag{11}
$$
Equation (7) of Sandwich keeps its congruence and its polynomial list bound. The reason, crucial for this higher floor, is that **(10) gives $\mathcal R(u)\le 4N3^g$** for large $r$, and $\mathcal R(v)\le N$. Thus $|c|\le5N3^g$ and only $O(N)$ possible translations per cut and exponent remain.

The probability bounds of Sandwich §§5–6 now apply with smaller absolute constants. For clarity, when $d<3n/4$ and the interval before $n$ crosses the bias change, use the occupation and prediction estimate on a constant-bias subinterval of length at least $n/8$, conditional on its starting coefficients. The biased supermartingales work over the entire interval with the lower bias $p$. At $d\ge3n/4$ the last $2s$ ones before the cut still lie in the retained segment except at exponentially small cost. The transfer (4) of Sandwich applies using the original bands, choosing $J$ to absorb the saving from (11). These probability bounds are obtained **before** any count, score or residue restrictions. They are smaller than every inverse power and hence negligible even compared with $n^{-3}$. This proves (2) up to the small launches already specified.

### 5c. Counting

All retained records have the two prescribed counts. Each resulting ordinary launch has mass
$$
                 2^{-(a_*-r)H-L h_2(P)+O(1)} .
$$
The endpoint multiplicity bound of Sandwich §7 applies because all prefix scores of the full word are positive for large $r$. Thus the polynomial number of endpoints arising from very small launches costs only polynomially many $x$. We retain at least
$$
                 n^{-O(1)}2^{(a_*-r)H+L h_2(P)}
$$
distinct $x$. Each $y$ is produced by at most $r+1$ choices of $x$ since $x=2^h(y+1)-1$. The common path reaches $Y$ after $R+m\ge n+k$ steps from $y$. Sections 2–3 therefore apply. Taylor expansion as in Sandwich §8 gives (1) and the stated linear-fraction version.

**Boundary.** This produces the high barrier by selection among varying finite histories. It does not force (2) on a specified escaping or periodic component. Also the proof buys an initial run of $r$ ones, so it does not give a fixed positive proportion in the bit-horizon asymptotic. The permanence question is open.

## 6. A finite test without asymptotic thresholds

In the deterministic proof take $B$ to be the actual least positive ancestor of $Y$ through $m$. The proof only needs
$$
  R\ge2,\quad B>y,\quad B\ge m,\quad
           (B+m(a_h+1))3^R < B\,4^R .                            \tag{12}
$$
Use (7) with $1+m(a_h+1)/B$ unchanged. For these hypotheses the requirement $r/\log N$ sufficiently large is unnecessary. At an odd $Y$, if $3\mid u$, **every smaller successful deletion index loses** at the same total odd depth. Indeed the largest successful index shortens the clock, and $x_h/2^{N-h}=(2^r u-2^h)/2^N$ strictly decreases with $h$. All the compared launches are odd units for indices at most $h$.

Run **python3 -B check_pairs.py**. It finds $B$ by expanding the entire inverse tree through $m$, checks deletions and (12), and independently calculates the two winners at $Y$ using the prefix update of PR 251. The optimizer itself is compared at 198 small targets and depths to a direct maximizing recursion. For that recursion a gap $b>3l+1$ cannot win, since the remaining intercept at $l-1$ is at most $(3/2)^{l-1}-1$ and a first gap at most four gives at least $1/16$. At $l=1$ the large-gap contribution is at most $1/32$, and for $l\ge2$ use $3(3/2)^{l-1}2^{-3l-2}<1/16$.

| $r,m$ | Multiples of three tested for $u$ | Cases passing the odd endpoint, residue and (12) tests | Largest successful deletion seen |
|---|---:|---:|---:|
| 22, 28 | 100 | 6 | 3 |
| 32, 18 | 1,000 | 168 | 4 |
| 40, 24 | 1,000 | 163 | 6 |

For instance $r=22,\ m=28,\ u=120$ gives $x=503316479$. The successful indices are $0,1,2,3$. The pair $y=62914559,\ P(y)=167772157$ wins at depths 37 and 38 respectively at $Y=201292591943$, with shortcut clocks 47 and 50. The first launch has only 26 bits. Each pair in the table was verified by the finite optimizer and by direct forward iteration. None of these checks establishes permanence.
