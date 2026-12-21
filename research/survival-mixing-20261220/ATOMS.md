# A one-sided bound at every trit address and the escape collision law

**PROPOSED, SOURCE-QUALIFIED.** Use the positive shortcut, finite tables, constants, and written inputs of [One grade](ONEGRADE.md). Put $D_t=A(t,h+2)-A(t,h)$, $h=m^2$, $t=m^3$. This signed measure is unrelated to the intercept numerator called $D$ there. The sign is essential. Use $N_t(z)=(-D_t(z))_+$, the **loss** at an address when the grade increases by one. Let $\mathcal E$ be the collection of nonrepeating components, where two integers belong to one component when their trajectories ever meet, with no clock constraint. Write $d_C$ for their natural densities.

## 1. Statement

We obtain the following bounds and sharp alternatives, all for the **unmodified** tables with no removal of repeated paths:
$$
 \|N_t\|_\infty=O(1/t),\qquad
 \lim t\|N_t\|_\infty=2L\varphi(1)\max_{C\in\mathcal E}d_C,          \tag{1}
$$
$$
 \boxed{\displaystyle
 \lim t^{3/2}\sum_z N_t(z)^2
           ={L^2\over 2\sqrt\pi}\sum_{C\in\mathcal E}d_C^2.}          \tag{2}
$$
An empty maximum is zero. The maximum is attained in the nonempty case by summability. Here $L=\log(4/3)$ and $\varphi$ is the standard normal density. More generally for $1\le b<\infty$,
$$
 \lim t^{b-1/2}\sum_z N_t(z)^b
     =\tfrac12(2L)^b\int_{\mathbb R}|\varphi'(u)|^b\,du
                                   \sum_{C\in\mathcal E}d_C^b.     \tag{3}
$$
The answers are unchanged at the trit precision (2) in One grade.

For the collision interpretation of (2), keep only addresses whose weight is strictly smaller in the higher grade table. Form the two within-table sums of $1/(x_1x_2)$ over pairs of words with identical retained address and subtract twice the between-table sum. Include the diagonals. The contributions from **all** finite cycles disappear on this scale, without bounding their transients. Thus a uniform lower bound $D_t(z)\ge-o(1/t)$, even along a subsequence, excludes every escape. The result does not exclude other cycles. We give the order bound and the precise obstruction to improving it. We have no corresponding uniform upper bound of order $1/t$ for $D_t$.

## 2. The simple and the repeating parts

Keep the notation of [One grade §§2–3](ONEGRADE.md) and work with the actual incoming weights. The contribution of $y$ is
$$
 \sum_{h/2\le k\le2h}
    \Delta H_{J_k,j_k}(y)\,\delta_{z_y(k)},\qquad
 J_k=t-s_k,\quad j_k=(J_k+h-k)/2 .                                \tag{4}
$$
Omit unattained $k$. The total truncation error is $O_A(t^{-A})$ for each fixed $A$. By (4) there and the binomial bounds, with $w_k=(1+|k-h|/\sqrt t)^{-4}$, for each fixed $a\ge0$
$$
       |\Delta^a H_{J_k,j_k}(y)|\ll_a
                           w_k/(y\,t^{(a+1)/2}).                  \tag{5}
$$
In particular the sum norm of (4) is $O(1/(y\sqrt t))$. We prove that its **negative part** has supremum norm $O(1/(yt))$ uniformly.

If no address is used twice for this $y$, that is immediate. Otherwise the repeated address lies on a cycle. Successes have no repeated first passages at high levels on the usual cycle. In detail, from entry to 2 the future centered count never exceeds its value there, and from entry to 1 it can set just one more record, at 2. Thus two different first passages at the same state require a positive gain cycle. Let $P$ be the least period, $Q$ its grade, $d=2Q-P$. We have
$$
                    1\le d\le P\le C d
$$
by the grade bound for paths at least three in One grade §4. The record addresses themselves follow a deterministic partial map. From a record state run until the centered count first reaches $+1$, stopping the sequence if this never happens. Thus from the first repeated record address onward the sequence is periodic, including the earlier copy. The time from the earlier copy to its first return **as a record** is one minimal lap. Indeed it is a positive number of laps. If a first return after two or more laps is a record, then the end of the first lap is also a record. The last lap before return, translated back by whole laps, shows the earlier partial sums within the first lap are strictly below its final sum. Before that first lap the initial address itself was a record. This proves the claim. In particular for each repeated address its levels in the window are consecutive in a progression with step $d$ that runs to the upper edge. Along that progression
$$
                    J_{k+d}=J_k-P,\qquad j_{k+d}=j_k-Q.           \tag{6}
$$
If $d>\sqrt t$, the sum of $w_k$ there is bounded absolutely and (5) suffices. We handle the smaller steps without losing a factor $\sqrt t/d$.

## 3. Telescoping on a lap

Let $S$ shift the grade argument forward by one, $\Delta=S-1$, and $B=(1+S^{-1})/2$. For an adjacent pair on the progression write $J=J_k,\ j=j_k$, $F=H_{J-P,\cdot}(y)$. The incoming recurrence of One grade §2 gives
$$
 H_{J,\cdot}(y)=B^P F+O_A(t^{-A}/y)
$$
in sum norm for $d\le\sqrt t$, increasing the error exponent in Flux first. The difference between the next and current weights is thus $(S^{-Q}-B^P)F(j)$ up to this error. For $0\le l\le P$, discrete summation twice gives
$$
       F(j-l)=F(j)-l\Delta F(j)+O(l(l+1)t^{-3/2}w_k/y).
$$
Here (5) applies also to all these shifted indices at time $J-P$, since $P=O(\sqrt t)$ and the center shift in units of $\sqrt t$ is bounded. Average over a fair binomial $l$ of length $P$ and compare to $l=Q$. Replacing $\Delta F(j)$ by $\Delta H_{J,j}(y)$ costs $O(Pt^{-3/2}w_k/y)$ plus the recurrence error. Consequently
$$
 H_{J_{k+d},j_{k+d}}(y)-H_{J_k,j_k}(y)
   =-\tfrac d2\Delta H_{J_k,j_k}(y)
                   + O(d^2t^{-3/2}w_k/y)+O_A(t^{-A}/y).          \tag{7}
$$
Sum over adjacent pairs and divide by $d/2$. The sum of $w_k$ is $O(1+\sqrt t/d)$.
The boundary contribution to the sum of the **signed** differences is
$$
        {2\over d}\big(H_{J_{\rm first},j_{\rm first}}(y)
                    - H_{J_{\rm last},j_{\rm last}}(y)\big).
$$
The last level lies within $d$ of $2h$. Its weight is smaller than any inverse power divided by $y$, by increasing the exponent in (5) since $h/\sqrt t=t^{1/6}$. The first weight is **nonnegative**, even for a terminal entering a short cycle after an arbitrarily long delay. Dropping it gives a lower bound. The omitted final difference in (7) is negligible too. The errors cost $O(1/(yt))$ after division. This proves the uniform one-sided estimate per terminal. Simply bounding the first weight in modulus would give $O(1/(dy\sqrt t))$ and would not prove the result.

### Fixed cyclic terminals

For a fixed terminal tending to a cycle, (4) contributes $O_{A,y}(t^{-A})$ in sum norm for every $A$. For a successful one it is empty eventually. Otherwise on each recurrent progression the first and last levels in the window are within a bounded distance of its edges. Put $C(S)=S^{-Q}-B^P$. It vanishes simply at $S=1$ with derivative $-d/2$. For any integer $l\ge2$ choose a polynomial $V(S)$ by Taylor expansion there so
$$
       (S-1)B^P= V(S)C(S)+(S-1)^l U(S)
$$
with $U$ a Laurent polynomial. All their coefficients and shifts are fixed as $t$ varies. Apply this equality at grade $j$ to $F$ as above. The left side gives $\Delta H_{J,j}$ up to a rapidly decreasing error. The $V C$ part telescopes between the same shifted rows at successive levels by (6) and the recurrence. Edge terms are rapidly decreasing. The remaining differences cost $O_{l,y}(t^{-l/2})$ after summation by (5) with the fixed shifts. Include the last level separately and increase $l$. This proves the assertion for a fixed terminal. The constants here must not be summed over unknown cycles or transients.

## 4. Taking the norm

The sum norm bound, the one-sided supremum bound and (3) of One grade let us discard the loss on all cyclic components at once. To see this, keep finitely many terminals first. Their cyclic contributions vanish faster than every power. For the rest the negative part of their sum is bounded by the sum of their negative parts. Its scaled sum and supremum norms are bounded respectively by $C\sum_{\rm tail}1/y$ after multiplying by $\sqrt t$ and $t$. Interpolate or apply $\sum |v|^b\le\|v\|_\infty^{b-1}\|v\|_1$. Truncation errors in (4) are harmless.

On escaping components the same two bounds hold even in absolute value, because the record addresses never repeat. Here taking a fixed finite list of terminals and adding the rest back costs arbitrarily little in both scaled norms, using the Lipschitz property of the negative part. Choose a reference record sequence $z_C(k)$ in each retained component as in One grade §4. For the retained terminals of total weight $H_C$ its signed profile is
$$
          {4H_C\over t}\varphi'((h-k)/\sqrt t)
                              \quad\text{at }z_C(k).
$$
The approximation errors tend to zero in both scaled norms. For the supremum this follows directly from (4) of One grade with $a=1$, uniform Gaussian approximation on compact ranges, (5) outside them and the bounded integer shifts of the levels. The sum norm was proved there. Components are disjoint, so large **positive** terms from cyclic transients cannot hide any of this loss. The same is true after (2) of One grade up to rapidly decreasing sum error. Indeed keep $|k-h|\le\delta h$ and $y\le2^{\delta h}$ for sufficiently small fixed $\delta$ depending on $\epsilon$. The tail estimates in One grade §3 with arbitrarily high polynomial exponent remove the rest at that cost. All remaining addresses are below $3^r$ by the same product bound. Thus there are no new identifications among them.

Finally send $H_C$ to $c\,d_C$ by (3) of One grade. Take the maximum of the negative half of $\varphi'$ or use Riemann sums of its powers. Its absolute maximum there is $\varphi(1)$ and the full integral of $\varphi'^2$ is $1/(4\sqrt\pi)$. This proves (1)–(3).

The moments determine the entire multiset of positive escaping component densities. Indeed the finite measure $\sum_{C\in\mathcal E}d_C\,\delta_{d_C}$ on $[0,1]$ has as moments precisely the sums in (3) at positive integral exponents shifted by one. Polynomial approximation gives uniqueness. This is an asymptotic statement with no algorithmic rate for deciding whether that measure vanishes.
