# Most well-separated rotations have negligible trit correlation

**PROPOSED written theorem.** We use [RECORDS](RECORDS.md),
[RATIOS](RATIOS.md), [DETAIL](DETAIL.md) and their stated
inputs. In §1 we use a two-logarithm case of Yu's theorem.
The estimates are ineffective. The test mark may be any
function of the final odd integer of modulus at most one.

In the notation of DETAIL use any fixed small $0<\epsilon<1/10$
and replace its buffer h by $\lceil r^\alpha\rceil$ with
$\alpha>0$ sufficiently small in terms of $\epsilon$. Retain
$G_r=D_r H_{r+h}$ and
$c_j=\mathbb E G_r(u)\overline{G_r(2^j u)}$. Put $J_0=\min(J,r)$.

**Theorem.** For $r^{1/8}\le J\le r^C$ with any fixed $C\ge1$,
and any fixed A, we have
$$
 \begin{split}
 \#\{J\le j<2J:|c_j|\ge r^{-A}\}
                  &\ll_{A,C,\epsilon} J J_0^{-1+\epsilon},\\
 \sum_{J\le j<2J}|c_j|
            &\ll_{C,\epsilon}
      \frac{r^\epsilon}{\sqrt r\min(J,\sqrt r)}
                     \max(1,\sqrt{J/r}).                           \tag{1}
 \end{split}
$$
The smallness requirement on $\alpha$ can be independent
of A and C. In particular at shifts comparable to r the
sum of absolute correlations is $O_\epsilon(r^{-1+\epsilon})$.
The same estimates hold on negative reflected intervals.
For the first assertion the exceptional set can be chosen
independently of the final mark. The estimates give no
control of a single specified exception.

## 1. The binary records of two bases

Use the coordinates of DETAIL §2 with a freely chosen p,
$b=p+h$, $m=r-p$. Thus the first base $w=a/3^m$ uses an
odd trit unit $0<a<2\cdot 3^m$, and
$w'=a'/3^m=2^j w-B$ is the corresponding representative.
Take $\theta=B/2\bmod3^p$. We need product uniformity of
$$
                   w\bmod2^l,\quad w'\bmod2^l,\quad\theta           \tag{2}
$$
on two odd residues and one trit residue. For $j\le r/\log^2 r$
and $p+l\le j/100$, the counting by B cells of DETAIL §3
gives exponentially small relative error in j. Indeed w in
each full cell has binary digits through l to that accuracy,
and the low l bits of $w'$ come from $-B$. There are
$2^j+O(1)$ cells and the joint congruences on odd B have
modulus $2^l3^p$.

For $r/\log^2r\le j\le 2r^C$, if
$p+l\le r/\log^3 r$, the relative error in (2) is
$O_C(\exp(-c_C r/\log^2 r))$. To see this use the lattice
$$
 \Lambda=\{(a,a')\in\mathbb Z^2:
                         a'\equiv2^j a\bmod3^{r-1}\}.
$$
Its shortest nonzero vector has length at least
$\exp(c_C r/\log^2 r)$. Indeed for a candidate shorter
vector $(x,y)$ neither coordinate can vanish.
The exact equality $2^j x=y$ is impossible by the size
bound for sufficiently small $c_C$. Cancel any common
power of three, of order $O(c_C r/\log^2 r)$.
Apply [Yu as quoted by Bérczes et al., Lemma 3.1][Y] to
$2^j(x/y)-1$. For this rational nonzero difference it gives
$$
 v_3(2^j x/y-1)
    \ll \log(3+\max(|x|,|y|))\log(3+j)=o(r).
$$
The two canceled coordinates are both trit units by
the congruence. The estimate contradicts that congruence.

For each of the two choices of $a\bmod3$ write a and $a'$
in their prescribed residues modulo $3\cdot2^l$, using
$a'\equiv 2^j a\bmod3$. The condition on $\theta$ is
$a'\equiv 2^j a-2\theta\,3^m\bmod3^r$, hence on the
remaining two coordinates we have a translate of $\Lambda$.
The box has side lengths $2\cdot3^m/(3\cdot 2^l)+O(1)$.
A reduced lattice basis has both lengths
$O(3^{r-1}/\lambda_1)$, with $\lambda_1$ the shortest
length: take a shortest vector, complete it to a basis
and reduce the parallel component of the other vector.
The height of the parallelogram is the determinant divided
by $\lambda_1$, and $\lambda_1^2\ll3^{r-1}$ by the same
reduction. The area comparison, allowing one such diameter
at the boundary, gives the asserted relative error.
The main counts are identical for all choices in (2).
This proves the product comparison including the translations.

## 2. Excluding all large frequency matches

Take $p=\lfloor J_0^{1-\epsilon/10}\rfloor$ and use
$\delta=\epsilon/10$ in RECORDS. Take
$0<\alpha<\epsilon/1000$. For large r we have
$h\le p^{\delta/2}$. Use (2) through $l=H=C_0 b$
with fixed sufficiently large $C_0$ as in DETAIL, rounding
up to an integer. Both ranges of §1 permit these parameters.
The binary laws of w and $w'$ are the only inputs to their
respective early partitions at H. Use the classes C of
indices in the first list, E in the second, with their
additive trit details $A_C,B_E$ from DETAIL §4. Discard
bad records there at cost $O(\exp(-c b))$.

For an additive unit frequency $v\bmod3^p$ put
$$
                 P_v=\mathbb E_w\sum_C|\widehat A_C(v)|^2
$$
for the ideal Haar odd binary record. Take the list empty
on discarded records. These squared quantities sum over
v to at most one by Parseval and contraction of the
projection of the disjoint indicators. Moreover
$P_v\le\mathcal M(v)$ with the sign convention of RECORDS,
by bounding squares by absolute values and taking the
earlier partition there. Indeed the trit subtraction
preserves this Fourier coefficient, and each C is a
union of earlier classes. Conjugating the entire coefficient
does not change its modulus.

Take j outside the exceptional set in RATIOS (1) with
$k=1$ and threshold $p^{-A'}$ in RECORDS, for a large
fixed $A'$. At every v at least one of $P_v,P_{2^jv}$
is below that threshold. Thus, with $I_{C,E}$ of DETAIL (7),
the ideal product law in (2) gives
$$
    \mathbb E\sum_{C,E}|I_{C,E}(j,\theta)|^2
                 =\sum_{3\nmid v}P_vP_{2^jv}\le 2p^{-A'} .
$$
The expected number of pairs of classes is $O(b^2)$ by
the compression estimate of DETAIL §2 and independence.
Cauchy–Schwarz therefore bounds the expected sum of absolute
values by $O(b p^{-A'/2})$. Apply §1 using relative errors
to this nonnegative sum. The actual correlation is bounded
by it up to the discarded error: take the additive average
over the common trits first, with each terminal mark fixed
on its H class. This step imposes **no** independence
assumption on the terminal marks.

Choosing $A'$ sufficiently large gives $|c_j|<r^{-A}$.
RATIOS with error parameter $\epsilon/10$ gives at most
$O(J J_0^{-1+\epsilon/2})$ exceptions. This proves the
first line of (1) with room in the exponent.

## 3. The cost of the exceptional rotations

Use a new decomposition at $p=h$, $b=2h$, with the
same $G_r$ as before. Write $\mathcal E$ for the
exceptional set just obtained, depending on j alone.
The permutation argument of DETAIL (7), for any fixed
pair of early classes, gives
$$
        \sum_{j\in\mathcal E}\mathbb E_\theta
                   |I_{C,E}(j,\theta)|\le\sqrt{|\mathcal E|}.
$$
Indeed the sum of the squared moduli averaged over
$\theta$ is at most one when j ranges over any interval
shorter than $2\cdot3^{p-1}$. Here J is only polynomial in r.

For $j\le r/\log^2 r$ apply DETAIL (6) conditional on (2)
through H. Its proof works in this enlarged range. The
B-cell count holds for the first $\lfloor r/2\rfloor$
binary digits of w because $2^{j+r/2}\ll 3^{r-p}e^{-c r}$.
The time spent through the two initial j blocks is
$o(r)$ and $d=\min(r/20,j^2/\log^4 r)$ still satisfies
$d/j\to\infty$. The count and residual bounds, separation
and final unused time in that proof are unchanged.
All the lower scale requirements hold since $j\ge r^{1/8}$
and the new h is smaller than the original power in DETAIL.

For $j\ge r/\log^2 r$ take
$l=\lfloor r/(2\log^3 r)\rfloor$ in §1. Conditional
on the first H digits of each and $\theta$, we may now
require each selected pair to avoid joining through l,
using independent binary tails for the two families
at cost of a relative $o(1)$ error. By DETAIL (4) the
cost is $O(b^2/l)$ for both together, since the initial
grade gaps are $O(b)$ and the residual bounds are
$\exp(O(b))$. Thus throughout the dyadic interval the
conditional two-pair survival bound is
$$
               O_\xi\left(
                 \frac{b^2 r^\xi}{\sqrt r\min(J,\sqrt r)}
                      \right)
$$
for any fixed $\xi>0$. The tested digits still end before
the terminal odd grade in both families.

Subtracting the reference marks as in DETAIL §4 makes
this survival necessary for each pair term. With the
ideal law on (2) through H, the early lists are functions
of their respective digits alone, with expected product
of sizes $O(b^2)$. The preceding permutation estimate
therefore yields
$$
 \sum_{j\in\mathcal E}|c_j|
         \ll_\xi \frac{b^4 r^\xi\sqrt{|\mathcal E|}}
                            {\sqrt r\min(J,\sqrt r)}
                    + O_D(r^{-D})
$$
for arbitrary fixed D. All exceptional probabilities
that decay faster than any power can be summed through
the polynomial range. Use the count of §2, take
$\xi=\epsilon/10$ and choose A in §2 sufficiently
large compared with C. This proves (1).

[Y]: https://math.unideb.hu/sites/default/files/inline-files/un_eq_sum_factorial_sunit_2023_02_09-reviewed.pdf#page=5
