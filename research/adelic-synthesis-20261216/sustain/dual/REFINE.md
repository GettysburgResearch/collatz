# A smaller rotation average by retaining the norm of the test

**PROPOSED, conditional on the inputs of [Pair window](../renewal/PAIRWINDOW.md).**
We improve the three exponents in
[Pair rotation](../renewal/PAIRROTATION.md). In the two-label product
one can average over fewer angles. In the two applications the window
can be shorter. The point is to use the small change of the label at
each refinement of the clock bins in the same Cauchy–Schwarz estimate
that controls the joint mask. A separate binary-period argument
removes the loss from weighting a translation error by a trit density.

With notation and ranges as in that paper, the proposed replacements are

| Conclusion in Pair rotation | New range |
| --- | --- |
| (1), averaged correlation of two invariant labels | $U\ge R^{2/3+\eta}$ for any fixed $\eta>0$ |
| (2), local logarithmic means in mean square | $2^{-N^\theta}\le\delta\le1$, any $0<\theta<3/4$ |
| (3), weighted adjacent boundary of a nonconstant Boolean label | $K^\theta\le j\le K$, any $0<\theta<3/4$ |

As there, the correlation and mean assertions are uniform over
bounded invariant labels. We use Leen's pair bound, the joint
clock and trit estimate (J) and the real logarithmic-form estimate
as specified there. Positive predecessor density is used only for
the nonconstant-label conclusion. We work with $0<\eta<1/24$,
which suffices by decreasing it.

## 1. The scale and the two approximations

Use the definitions $d=2-\log_2 3$, $\alpha=\log_2 3$ of Pair window.
We prove a variant of (1) there with
$$
   n=\lfloor cR^{2/3+\eta}\rfloor,\quad
   P=R^{1/3+\eta},\quad H=2^{20P},\quad
   J=2^{dn+P},\qquad J_1=2^{dn+3P}
$$
and per-stage error $O_\eta(R^{-1/3+\eta/2})$. Take c a sufficiently
small absolute constant. Replace the deviations $\sqrt R\log^2 R$
in its hypotheses by $\sqrt n\log^2 R$. Keep $b-a=k\alpha+h$
with $|k|\le U/2$ and the independence from u. The scale assumptions
imply $n\le cU$, $n=o(R/\log R)$ and $\sqrt n\log^2 R=o(P)$.

For a single coordinate of nominal rank $M=R+O(\sqrt n\log^2R)$
and length $q=n+O(\sqrt n\log^2R)$ use the masks $P_v$ and means
$\pi_q(v)$ of Pair window. Keep the same central range
$|v-2q|\le\sqrt q\log R$. Let B be the smallest power of two
at least $R^{1/6}$. In a bin I of B consecutive integers, with
the last one shortened as needed, put
$$
       Z_I(x)=g_H(3^q2^{-v_I}x),\qquad v_I=\min I,\qquad
       e=R^{-1/3+\eta/2}.
$$
On $2^M\le x\le2^{M+1}$ with normalized Lebesgue measure,
$$
 \begin{aligned}
 \mathbb E_x|g(x)-\sum_I P_I(x)Z_I(x)|&\ll e,\\
 \sum_I\sum_{v\in I}\pi_q(v)\mathbb E_x|g(3^q2^{-v}x)-Z_I(x)|
                                                        &\ll e. \tag{1}
 \end{aligned}
$$
The second line uses Pair window (4) and the unit log-shift bound,
since $\sqrt{\log H/R}+B/\sqrt R\ll e$. These same bounds apply
to fixed-factor enlargements of the shells.

For the first line replace the input by $x^*=2\lfloor x/2\rfloor+1$,
as in Pair window §2, at cost $O(R^{-1/2})$. Fix an **individual**
central inverse word of length q and total v. Its launches are a
single odd progression of spacing $2^{v+1}$. Its actual endpoint
$z=3^q2^{-v}x^*+D$ therefore runs through a progression with spacing
$2\cdot3^q$. This word has mass at most $C2^{-v}$ in the shell.
The discarded totals have negligible mass as before, and $D>R^5$
costs $O(R^{-3})$ by the geometric mean-offset bound. In the rest,
$|z-3^q2^{-v}x|\le 2R^5$. The Lipschitz error in replacing $Z_I(x)$
by $g_H(2^r z)$, $r=v-v_I$, is $O(2^B R^5/H)$.

For any fixed integer shift h with $|h|\le H+2$, the event
$f(z+h)\ne f(z)$ is contained in the event of failure to merge
with equal counts by $\lfloor R/3\rfloor$ shortcut steps. The
latter depends only on z modulo $2^{\lfloor R/3\rfloor}$, as in
[Boundary §2](../renewal/BOUNDARY.md). Our progression runs
through the odd residues of this modulus uniformly up to incomplete
end periods, since the step after removing 2 is odd. There are
$2^{R-o(R)}$ positions, and one partial period costs exponentially
little. Restriction to odd residues costs at most a factor two.
By the pair estimate the average absolute label change is thus
$O(\sqrt{(1+\log(1+|h|))/R})$. Negative shifts use translation
before applying the bound. Fractional shifts of the integer z
are handled by taking the floor.

For the remaining comparison we sum the words of each fixed v
before estimating the second smoothing error. First replace $f(z)$ by
$g_{H_0}(z)$ with $H_0=2^{P/4}$ by the progression argument just
given. For $|g_{H_0}(z)-g_H(2^r z)|$ use (5) of Pair window.
Average the trit density down to $l=\lfloor R^{\eta/30}\rfloor$
digits. This costs $O_A(R^{-A})$ after summing v by (J), since
the endpoint shell contains many complete trit periods. The test
has Lipschitz constant $O(1/H_0)$ and is bounded by two. Averaging
on complete blocks of $3^l$ consecutive integers replaces the
density by its mean $\pi_q(v)$ at cost
$O(\pi_q(v)3^l/H_0)$, including endpoint and integral errors.
Its ordinary mean is $O(e)$ by the single-coordinate bounds in the
second line of (1). Summing v proves the first line. In this proof
the binary progression estimate is used for the first smoothing
only. There is no assumption of uniformity of a single word on
intervals shorter than its trit spacing.

## 2. Refinements of the joint clock product

Keep the hierarchy of consecutive aligned bins of widths
$B,2B,4B,\ldots$ in each coordinate starting at the lower end
of the respective retained range. The last bins may be shortened.
Stop at the first width covering both ranges. Each bin I at width
b has one parent $\bar I$ at width $2b$. Here b denotes width
only inside this section. Write $W_{IK}=Z_I(x)Z'_K(\lambda_u x)$
on a fixed wrap piece, and use $p_I,p'_K$ for the masses.

For any of the bins, (14) of Pair window gives
$$
  \left\|\mathcal K_{J_1}\big(P_I Q_K(\lambda_u\,\cdot)\big)
                  -p_Ip'_K\right\|_{L^2(u,x)}
       \ll_\eta \sqrt{p_Ip'_K/U_*}+R^{-20},
       \qquad U_*=\min(U,R^{100}).                             \tag{2}
$$
The x integral here is over the whole first shell with normalized
measure. To see that no previous exponent restriction is being
imported, the low-frequency estimate (8) there uses only
$3^q2^{-v}J=2^{P+o(P)}$, coarse trit depth $l=o(P)$ growing as a
power of R, and polynomially many retained totals. The separation
proof uses $n\le cU$, $n=o(R/\log R)$ and $|\log_2\lambda_u|=o(P)$.
For $U>R^{200}$ the same polynomial chunks apply. The count in
(13) there uses $P/\log R\to\infty$. The Fejér and shell errors
are unchanged, since $n=o(R)$. All these requirements hold here.
The proof of (2) does not sum over the bins.

Replace every finest mask product by its $J_1$ moving average in
the integral against $W_{IK}$, as in Pair window §5. The weights
vary by $O(2^{-10P})$ on those intervals. For any bin the centered
averaged mask product in (2) is exactly the sum of those of its
children, by linearity and additivity of their masses. Thus the
difference between using joint masks and independent masses
telescopes into a coarsest term and, at each finer width b, the
pairing in (2) against
$$
                         W_{IK}-W_{\bar I\bar K}.
$$
Crucially these test differences satisfy, restricted to the wrap
piece with its original normalization,
$$
 \|W_{IK}-W_{\bar I\bar K}\|_{L^2(u,x)}
                   \ll (e+b/\sqrt R)^{1/2}.                    \tag{3}
$$
Indeed the values have absolute value at most one. For each factor
remove the H smoothing at average cost $O(e)$, then use at most
$2b$ unit log shifts at cost $O(b/\sqrt R)$ in normalized absolute
mean. The second coordinate is integrated over a subset of its
own shell with bounded relative density, for every u. The fixed
measure normalization avoids any inverse length of a short wrap
piece. Boundedness converts the first-power estimate to (3).

At width b there are $O(1+\sqrt n\log R/b)$ bins per coordinate.
The sum of $\sqrt{p_Ip'_K}$ over bin pairs is at most this order.
Cauchy–Schwarz in (2)–(3), with the bounded log density, therefore
costs, after summing all widths and the coarsest term,
$$
 \begin{aligned}
 &\ll_\eta U_*^{-1/2}
  +\frac{\sqrt n\log R}{\sqrt{U_*}}
       \sum_{b=B,2B,\ldots}\frac{\sqrt e+\sqrt b\,R^{-1/4}}{b}
       +O(R^{-10})\\
 &\ll_\eta U_*^{-1/2}
       +(\log R)(\sqrt e/B+R^{-1/4}/\sqrt B)
         \ll_\eta R^{-1/3+\eta/2}.
 \end{aligned}
$$
For the first inequality all noncoarsest widths are at most
$O(\sqrt n\log R)$. The second uses $n\ll U_*$. The factor $\log R$ is absorbed since $\sqrt e/B\ll R^{-1/3+\eta/4}$. This argument also
bounds the average of the **absolute values** of the signed
integral errors by the triangle inequality. Applying the second
line of (1) completes the independent comparison.

## 3. Iteration and interval exponents

In Pair rotation §2 use the present n at each reference rank R,
and allow deviations at entry up to $(d/2)\sqrt n\log^2 R$.
The next centered clock stays within this tolerance at the next
rank with superpolynomially small failure probability by Chernoff,
since the new nominal length is asymptotic to the previous one.
The same stopped martingale estimate costs $O(R_{\rm initial}/U^2)$.
There are $O(Y^{1/3-\eta})$ stages in $[Y,2Y]$, so their summed
comparison error is $O_\eta(Y^{-\eta/2})$. Everything at the last
fixed rank is unchanged. This proves the first row of the table.

For the other rows use Pair rotation §§3–4 with
$\theta(2/3+\eta)<\kappa<1/2$ instead of its former constraint.
Such a choice exists for every $\theta<3/4$ by taking $\eta$ small.
The proof first takes $\theta>1/2$ and then includes lower exponents
by monotonicity of the ranges. The slight improvement still does not
cover intervals of size $2^{o(N)}$ in the octave about $2^N$, where
the elementary pair bound can force almost monochromatic samples.
