# Cancellation from incompatible count shifts

**PROPOSED written proof.** This supplies an arbitrary inverse-power error for the middle-pair experiment in [the first note, §3](Collatz-Mixing-After-Survival.md). It also works at the critical bias $p=\log_3 2$, where the walk in score has zero drift. The idea of a separate count left random follows [PR 248, Phase §3](https://github.com/GettysburgResearch/collatz/blob/b4dd6c17acdc9a46035e439fe1d63166870002ed/research/complexity-20261220/prediction/PHASE.md). The new argument compares two counts at their own scale of separation. It uses a dyadic covering argument in place of relying on drift. The only Diophantine input is [the p-adic Subspace Theorem, Evertse 11.1.2](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2).

## 1. Objective and arithmetic centers

Use words of length $n$, with independent Bernoulli-$p$ bits $w_j$, $p=\log_3 2$. Fix a band of consecutive disjoint pairs $(2i,2i+1)$ in the interior of the word. Its length and its distances to both ends are at least $\delta n$ for fixed $\delta>0$. Other constants can depend on $\delta$. Write $Q_i$ for the ones **before position $2i$** in this note, $q$ for the word total and $D$ for the numerator of the first note. Take $N=n+s$, $0\le s,K\le C\log_2 n$ and an integer $0<|h|\le n^C$, for arbitrary fixed $C$. At pair $i$ put
$$
b_i=1+K+Q_i,\quad a_i=N-2i,\quad
g_i=[h\,2^{-a_i}]_{3^{b_i}}^{\rm centered},\quad
U_i=2^{a_i}g_i .
$$
Thus $2^{a_i}\mid U_i$ and $3^{b_i}\mid U_i-h$. A date is active if $|g_i|>3^{b_i}/100$. It is mixed if the pair sum is one. We claim that for each fixed $A,L>0$,
$$
\mathbf P_p(\text{at most } L\log n\text{ active mixed pairs in the band})
       \ll_{A,L,C,\delta} n^{-A}. \tag{1}
$$
Here and below $\log$ without a subscript means natural logarithm. Activity is predictable from earlier pair sums. For
$$
\theta=\frac{[2^{-N}D]_{3^{q+K}}}{3^{q+K}},
$$
changing a mixed pair from 10 to 01 changes $h\theta$ by $g_i/3^{b_i}$ modulo one. Conditional on the sums and outside bits, the mixed orientations are independent fair choices. Each active mixed pair therefore contributes a modulus at most $\cos(\pi/100)$ to the conditional Fourier coefficient. This argument retains *all* the pair sums.

On adjacent inactive dates $g_{i+1}\equiv4g_i\bmod 3^{b_i}$, and the two magnitudes on the respective sides are at most $9\cdot3^{b_i}/100$ and $4\cdot3^{b_i}/100$. Equality holds over the integers. Consequently every run of inactive dates has constant center $U$.

We also need a uniform fact about nonadjacent inactive dates. If $i<j$ are separated by at least $\eta n$ for any fixed $\eta>0$, with $Q_i\ge c_0 n$ for fixed $c_0>0$, then $U_i\ne U_j$ for all sufficiently large $n$. Indeed, equality would give a common $U\ne0$ of magnitude at most $2^{a_j}3^{b_j}/100$, divisible by $2^{a_i}$ and congruent to $h$ modulo $3^{b_j}$. On $(U,h)$ the product of the absolute values of the forms $X,Y$ at infinity and 2, and $X-Y,Y$ at 3, is at most
$$
|U h|2^{-a_i}3^{-b_j}\le |h|4^{-(j-i)}/100 .
$$
The height is at most $2^{O(n)}$. The Subspace Theorem puts these pairs on finitely many rational lines. This is impossible since $|U/h|\ge 2^{a_i}/|h|\to\infty$. The threshold is ineffective. This is the sole use of the theorem here. It applies to the whole family of permitted $h,s,K$.

## 2. Two shifts cannot both be sparse at their distance scale

Restrict attention to a subinterval of at least $\delta' n$ pair dates inside the band, with $\delta'>0$ fixed. Freeze all pair sums on that interval. Allow the count at entry to vary, always at least $c_0 n$. Thus the $b_i$ shift by the same additive integer throughout. Assume the frozen sums have the following regularity. Every subinterval of $l\ge n^{1/10}$ pairs has sum at least $l/2$. Its failure probability is $\ll n^2 e^{-c n^{1/10}}$ by Hoeffding.

Use dyadic scales $R=2^r$, $n^{1/10}\le R\le n^{3/5}$. At a given count, call inactive runs of length at least $100R$ long, counting only dates in the frozen interval. Let $E_R$ count all other dates, including active ones. The scale is good at this count when $E_R\le R/1000$.

**Separation lemma.** For all sufficiently large $n$, two entry counts differing by $\Delta\in[R,2R)$ cannot both be good at $R$.

To prove this, first bound the location of a change between distinct long-run centers $U,V$. Let $i$ be the last date of the earlier long run, $j$ the first date of the following long run, with no other long run between them. Write $e=j-i\le1+R/1000$. From divisibility at $i,j$ and the two size bounds we have, for $d_2=v_2(V-U)$ and $d_3=v_3(V-U)$,
$$
d_2\ge a_j,\quad d_3\ge b_i,\qquad
2^{d_2-a_j}3^{d_3-b_i}
\le \frac{|V-U|}{2^{a_j}3^{b_i}}
\le 4^e+9^e\le 36^e .
$$
In particular
$$
0\le d_2-a_j\le6e,\qquad 0\le d_3-b_i\le4e .                  \tag{2}
$$
The same two centers pin both the pair date and the count up to the gap length.

Now work with the lower entry count. There are long runs near both ends of the frozen interval by goodness, and the first and last have different centers by §1. Choose consecutive long runs with distinct centers $U,V$ and dates $i,j$ as above. Inside the first run pick an index $i_0\in[i-10R,i-9R]$ that belongs to a long run for the higher count. Inside the next pick $j_0\in[j+R,j+2R]$ with the same property. Both exist by goodness of the higher count.

At $i_0$ the lower center persists for at least $8R$ further pairs. Thus by regularity it is congruent to $h$ even modulo $3^{b_{i_0}+\Delta}$. Both centers there are divisible by $2^{a_{i_0}}$ and both have size at most $2^{a_{i_0}}3^{b_{i_0}+\Delta}/100$. The Chinese remainder theorem forces equality. Exactly the same argument works at $j_0$, using the long continuation on its right. Hence the higher-count path has centers $U,V$ at these two dates as well.

Since $j_0-i_0<100R$, no third long run fits between the two long runs containing these dates on the higher path. Apply (2) to the higher path at its change $i',j'$, of gap $e'$. Put $M=\max(e,e')$. The two estimates on $d_2$ give $|j-j'|\le3M$, so $|i-i'|\le5M$. The two estimates on $d_3$ give $|b_i-(b_{i'}+\Delta)|\le4M$ in lower-path notation. Since each pair contributes at most two ones,
$$
\Delta\le4M+2|i-i'|\le14M\le14(1+R/1000)<R ,
$$
a contradiction.

## 3. Few active dates give few possible counts

Write $m$ for the number of active dates on the frozen interval. A run of length $u$ contributes at most $200$ to $\sum_R E_R/R$, by summing $u/R$ over dyadic $R>u/100$. Each active date contributes at most two. There are at most $m+1$ inactive runs, so
$$
\#\{\text{bad scales}\}\le 202000(m+1).                       \tag{3}
$$
Choose a sufficiently small absolute $\alpha>0$. If $m\le\alpha\log_2 n$, the set of bad indices has size at most $10^{-4}\log_2 n$ for sufficiently large $n$. There are at most $n^{0.01}$ choices of this set by the binomial entropy bound (there are at most $\lceil\log_2 n\rceil$ indices).

Restrict possible entry counts to an interval of length at most $n^{0.55}$. Group the sparse counts by their exact bad set. Within a group, no two counts have distance in $[2^r,2^{r+1})$ at any good index, by §2. Here is a direct covering argument that avoids any assumption on binary carries. In a group of diameter $D\ge 2^{\lceil(\log_2 n)/10\rceil}$, the index $\lfloor\log_2 D\rfloor$ must be bad, by the extremes. Split the group into two halves at the midpoint of its span. Each child has diameter at most $D/2$, so this bad index cannot recur along a branch. Thus there are at most $2^{\#\mathrm{bad}}$ terminal groups, each with at most $2n^{0.1}+1$ integers. The total number of sparse entry counts is at most $n^{0.13}$ for large $n$, including the choices of bad set.

## 4. Amplify using disjoint subintervals

Divide the band into $J$ consecutive pieces of comparable size for any fixed $J$. In each piece leave the first half free to vary the count, and call the second half the frozen interval. Given all history before this piece with initial count at least $c_0n$, fix the second half. Apart from its negligible irregularity, the entry count for that half is a translate of a binomial on $\asymp_J n$ symbols. The probability of being outside an interval of length $n^{0.55}$ around its mean is exponentially small in $n^{0.1}$, and the maximum point mass is $O_J(n^{-1/2})$. Thus the chance of at most $\alpha\log_2 n$ active dates in the second half is at most $n^{-1/3}$ for all large $n$, uniformly in the earlier history. This is an estimate on activity, without testing the mixed-pair draws yet.

The count at the start of the entire band is at least $c_0 n$ except with exponentially small probability for a suitable $c_0$. It never decreases. If the band has at most $B\log n$ active dates, at least half the pieces must pass the sparse test once $J$ is chosen large in terms of $B,\alpha$. Conditional multiplication in time order and a union bound cost at most $2^J n^{-\lfloor J/2\rfloor/3}$. Increase $J$ to beat any prescribed inverse power.

Finally, the pair sums at active dates can be drawn from a separate independent sequence, using the next draw only after deciding activity. If there are at least $B\log n$ active dates but at most $L\log n$ active mixed pairs, then the first $\lfloor B\log n\rfloor$ draws of that sequence have at most $L\log n$ mixed outcomes. Each draw has mixed probability $2p(1-p)$. Taking $B$ large gives (1) by the binomial tail. There is no conditioning of this binomial estimate on the realized number of active dates.

Only a fixed number of bands is used, though the number may be very large. This proof does not provide polynomially many active dates, nor an effective threshold for (1).
