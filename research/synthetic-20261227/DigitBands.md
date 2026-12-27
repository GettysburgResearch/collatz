# A joint bound for binary and ternary patterns at different depths

**Proposed result.** We use the integrated rank estimate in [Moving residues, §4](moving_residues.md). A single level of that integral can be read at either 2 or 3. This gives one upper bound even if the choice of base is made separately in several digit ranges after seeing the trajectory.

## 1. Statement

Use the positive shortcut $2x_{t+1}=3^{e_t}x_t+e_t$, $e_t=x_t\bmod2$. Take a prefix with $N$ odd departures of any fixed escaping trajectory, or one lap of a primitive cycle with $N$ odd departures along a sequence with $N\to\infty$. Write $h_t=\log_2 x_t$, $\gamma=\log_2 3$ and $\kappa=\gamma-1$.

In base $b=2,3$, inspect the ordinary expansion of $x_t$ without padding. Choose positive integer period bounds $P_{b,t}=o(h_t)$ uniformly at high dates. Count inclusion-maximal intervals in the digits that admit **some** period $1\le p\le P_{b,t}$. A period means equality at distance $p$ wherever both digits lie in the interval. Maximality is among intervals admitting any of the allowed periods. Each interval counts once, regardless of how many periods it has. Fix $0<\delta<1$ and count only intervals containing at least $\delta\log_b x_t$ digits.

If an interval ends at position $u-1$ with the lowest position numbered zero, its **depth** is the number of digits strictly above it times $\log_2 b$, in bits. At each base we count every qualifying interval, including ones meeting the top or bottom.

Fix an integer $m\ge1$. Choose any union $J$ of at most $m$ intervals of depths. It may depend on the whole observation. Let

* $M_2(J)$ count the binary intervals on **odd** departures with depth in $J$.
* $M_3(J^c)$ count the ternary intervals on **all** shortcut departures with depth outside $J$.

Then uniformly in $J$,
$$
          \boxed{\displaystyle
          \gamma M_2(J)+M_3(J^c)\le\kappa(1-\delta)N+o(N).}         \tag{1}
$$
One may count both bases at the finitely many cutoff depths, since those points contribute $o(N)$. Taking $J$ empty or full gives separate bounds. With $P_{b,t}=1$ these count long maximal constant runs. For binary runs alone the estimate recovers the asymptotic bound in [PR 237, FULL_DIGITS](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/grid/FULL_DIGITS.md) in the stated samples. The uniform period restriction matters. The estimate says nothing about an arbitrary digit block whose least period is comparable to its length.

## 2. Turning a digit interval into an exact local order

Let $x$ be the state and $[l,u)$ the positions of a counted interval, with an allowed period $p$. At high dates the interval length is greater than $p$. Write
$$
        V=\lfloor x/b^u\rfloor,\qquad
        A=\lfloor x/b^{u-p}\rfloor\bmod b^p,\qquad
        Z=((b^p-1)V+A)b^u .
$$
The upper $p$ digits of the interval, read from most significant to least significant with internal zeros retained, form the block $A$. Repeating them indefinitely below $u$ gives the real fraction $A/(b^p-1)$. It agrees with the prescribed digits down to position $l$. This remains a valid series when every digit equals $b-1$. The two tails below $l$ differ in absolute value by at most $b^l$, so
$$
       Z=(b^p-1)x-c,\qquad |c|\le(b^p-1)b^l.                      \tag{2}
$$
If the interval does not reach the top, the digit at $u$ differs from the digit at $u-p$, or else the interval would extend by one with period $p$. Thus $A-V\not\equiv0\bmod b$ and $v_b(Z)=u$. At the top $V=0$ and $A$ begins with a nonzero digit. Hence $Z\ne0$ and $u\le v_b(Z)<u+p$ there. This covers leading repeated blocks with a zero at their low end. Nothing changes when $l=0$, including runs of trailing zeros.

For distinct maximal intervals at the same date and base, the overlap has length less than the sum of their chosen periods $p,q$. Otherwise in the overlap there is a pair of positions at distance $p$ for every residue class modulo $q$ of the first position. By $q$-periodicity, the second interval has period $p$ throughout. The overlap has length at least $p$, so the union has period $p$, contradicting maximality. Neither interval contains the other. Their upper endpoints, and hence their orders in bits, differ by at least $\delta h_t-o(h_t)$ in bit units. In particular the number of intervals per date and base is uniformly bounded at high dates.

## 3. The two local orders on one space

Work first on a window of $L\le KH$ departures where $\mu H\le h_t\le C_0H$ for fixed positive $\mu,C_0,K$ and $H\to\infty$. The threshold and interval cutoffs can vary with the observation through the chosen periods and $J$, keeping $\delta,m$ fixed. Write $Q_t$ for the number of odd departures before $t$ within the window. We show
$$
        \gamma M_2(J)+M_3(J^c)
              \le (1-\delta)(h_0+\kappa Q_L)+o(H).                \tag{3}
$$
For the proof retain exactly the intervals contributing to the left side. Pass to a subsequence with $h_0/H\to h_*$, $Q_L/H$ converging, and Hausdorff limits of the records
$$
   \left(t/H,\ h_t/H,\ \gamma Q_t/H,\
                    (\log_2 b)v_b(Z)/H,\ \text{depth}/H\right)
$$
at each base. An empty family can be omitted. Take limits of the finitely many boundary points of $J$ after division by $H$, allowing infinity and stabilizing their order. Let $(\tau,h,q,F,r)$ denote the limiting records. By (2), the definition of depth and the log recurrence,
$$
  h=h_*+q-\tau,\qquad r=h-F,\qquad
  0\le r\le(1-\delta)h,\qquad
  \limsup H^{-1}\log_2(1+|c|)\le F-\delta h .
$$
The difference between depth and $h_t-(\log_2 b)v_b(Z)$ in bits is at most $(p+1)\log_2 b=o(H)$, even at the top.

For a finite list of limiting records use simultaneous realizations along the subsequence and apply [Moving residues (7)](moving_residues.md) on **one** track, taking $S=\{2,3\}$, the translate set $\{0\}$, and the normalizing shift of test $j$ equal to $h_*-h_j$. Concretely, the rows can be written
$$
                          W_j=2^{t_j}3^{-Q_{t_j}}Z_j.
$$
The ratio to the normalization of that lemma has log height $o(H)$ and is therefore a nonzero scalar in its small field. After reflecting the level and translating by $h_*$ as in §6 there, the active interval of a row contains
$$
                    [r,\ r+\delta h]\ \supseteq\
                    [r,\ r/(1-\delta)] .                          \tag{4}
$$
Indeed the correction allowance is $F-\delta h$ and the total of the orders at 2 and 3 is at least $F$. The integral of the rank of all active rows is at most
$$
             C=h_*+\kappa\lim Q_L/H
$$
by the initial-height and positive-variation estimate. All limits of the finite lists needed for the lemma can be realized by further extraction.

Use the following labels for the records at the two bases,
$$
              E_2=\tau+F,\qquad E_3=q-F .
$$
For $b=2$ this is the scaled order of $W_j$ at 2. For $b=3$ it is the negative of the scaled order in bits at 3. At a fixed level the active rows thus have rank at least the number of distinct active binary labels, and at least the number of distinct active ternary labels. Either assertion follows because different scaled orders imply linear independence over the small field. We take the **maximum** of these two lower bounds.

At each base there are at most $C/(\delta\mu)$ distinct labels, since each record in (4) contributes a full interval of length $\delta h\ge\delta\mu$ and any finite selection is allowed. For label $E$ at base $b$, let $R_{b,E}$ be the compact set of limiting depths $r$ for this label. Put
$$
                    n_b(r)=\#\{E:r\in R_{b,E}\}.
$$
We obtain
$$
                \int_{\mathbb R}\max\{n_2(r),n_3(r)\}\,dr
                           \le(1-\delta)C .                       \tag{5}
$$
To justify the passage to all records, take increasing finite samples dense within each label and first use the full intervals $[r,r+\delta h]$. Their union for each label has length approximated by finite samples. Indeed the open interiors from the dense samples have finitely many components since their lengths are bounded below, and taking the closure adds zero length. There are only finitely many labels, so the integrated maximum obeys the same passage to the limit. Apply (4) at level $r/(1-\delta)$ and then change variables to get (5).

## 4. Counting multiplicity and summing the windows

Within either base, assign each observed interval to its nearest limiting label in that base using the normalized finite formula for $E_b$. The assignment error tends uniformly to zero. By the separation proved in §2, each label occurs at most once per date. The two identities for limiting depths are
$$
       r=h_*+q-E_2\quad (b=2),\qquad
       r=h_*-\tau+E_3\quad (b=3).
$$
In the binary case the observed odd departures have distinct integers $Q_t$. In the ternary case all the dates $t$ are distinct within the class. Thus the count in each label divided by $H$, weighted by $\gamma$ for binary and by 1 for ternary, has limsup at most $|R_{b,E}|$. For example the grid $h_*+\gamma Q_t/H-E_2$ on the first class has spacing at least $\gamma/H$ and approaches the compact set of limiting depths uniformly. Cover that compact set by finitely many intervals of total length arbitrarily close to its measure. The decreasing grid $h_*-t/H+E_3$ works identically at 3.

The two bases can share limiting depths only at the finitely many limiting cut points of $J/H$. Indeed away from them the interval selection is eventually constant in a neighborhood, after taking a subsequence stabilizing membership between successive cut points. Thus $n_2(r)+n_3(r)=\max(n_2(r),n_3(r))$ almost everywhere. Equations (4)–(5) and the grid counts prove (3), uniformly since a subsequence of putative violations could have been used throughout.

Finally use the random height-band partition of [Moving residues, §6](moving_residues.md). The expected sum of the starting heights is $o(N)$ in the successive parameter limits. The odd counts sum to $N$, every digit interval belongs to one departure, and no spanning parity condition is needed across cuts. The local statement is uniform in the depth cuts and in the allowed vanishing relative period bounds. Summing (3) proves (1).

The argument does not justify adding both full counts at the same depths. The two independence tests apply to the same space. Two records may even come from the same normalized row. For example $x_t+1=3^t2^{H-t}$ on the initial all-odd path in [Moving residues, §8](moving_residues.md), giving low binary ones and low ternary twos at the same dates.

[The replay](check_digit_bands.py) tests the finite conversion, upper endpoints, trailing zeros and period overlap on all 2,047 positive binary words through 11 bits and 2,186 positive ternary words through seven trits, with period bounds 1 through 3. It makes no claim to test the asymptotic theorem.
