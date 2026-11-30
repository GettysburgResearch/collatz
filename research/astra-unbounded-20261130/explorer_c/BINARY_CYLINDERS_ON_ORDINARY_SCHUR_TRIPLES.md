# Every binary product cylinder contains ordinary synchronized inverse Schur triples

Let \(n,m,n+m>0\) all be ternary units. Prescribe arbitrary and independent binary classes \(u\bmod2^t,v\bmod2^t\), and arbitrary ternary classes \(u,v\bmod3^L\). There are genuine positive integers \(u,v,u+v\) whose three paths first enter \([1,n],[1,m],[1,n+m]\) simultaneously at \(n,m,n+m\) with the same number of odd departures. For each fixed prefix and ternary precision all sufficiently late common raw dates work, with one fixed common grade. The proof uses two independent binary parameters, together with the [two-odd ordinary Schur predecessor](ORDINARY_SCHUR_TRIPLES_WITH_SYNCHRONIZED_FIRST_LANDINGS.md). In particular the three observations are made on one genuine additive triple of integers, at its literal three physical dates.

There is also a uniform real-window version. Fix \(0<\epsilon<1/2\). At every sufficiently large magnification \(X\), even with \(n,m\) varying arbitrarily, one can impose the same joint first entrances with
\[
 u=\lambda n+O_\epsilon(e^{C_\epsilon\sqrt{\log X}}),\qquad
 v=\lambda m+O_\epsilon(e^{C_\epsilon\sqrt{\log X}}),\qquad
                   |\lambda/X-1|<\epsilon ,
\]
uniformly for \(t,L\le c\log\log X\) for an absolute \(c>0\). The third coordinate is their exact sum. The common grade is \(O_\epsilon(1+\log\log X)\). The common raw date is \(\log_2 X+O_\epsilon(1+\log\log X)\). The estimate is a subpower absolute error from **some point on the terminal ratio line**, with a relative window around the prescribed magnification. For fixed \(t,L,\epsilon\), the error from that line is bounded independently of \(X,n,m\).

## Restore exact addition after an arbitrary finite prefix

On a binary product cylinder of depth \(H\), write \(z_1,z_2,z_3\) for the current states of the two input coordinates and their sum. Their possible states on uncommitted high digits \(p,q\) are
\[
        A_1+3^{g_1}p,\quad A_2+3^{g_2}q,\quad
                         A_3+3^{g_3}(p+q)
\]
for ordinary \(A_i\), using ordinary representatives of the input residues and their actual sum. Here \(g_i\) are the three native grades. The next eleven steps can have any three independently assigned grades in \(\{4,5,6,7\}\). Indeed fix the third residue modulo 2048 to any with its specified grade. The relation on the other two residues now has the form \(x+3^a y=M\bmod2048\), \(a\) allowed negative. The [exact opposite-slope grade table](INDEPENDENT_OPPOSITE_GRADE_CALENDARS.md) solves it for the two chosen grades, since every power of 3 modulo 2048, including its inverses, is in the table. Both high-digit parameters remain free after the block on the new product subcylinder.

Thus raise every previously lower total grade toward the largest: assign four new odds to a largest arm and \(4+\min(3,g_{\max}-g_i)\) to each arm. After \(O(1+t)\) raw steps beyond the prescribed \(t\) bits the totals are equal. At a tie the current exact state plane is
\[
                           z_3=z_1+z_2+D
\]
for an ordinary integer \(D=A_3-A_1-A_2\). The representatives of the full selected depth-\(H\) subcylinder can be taken below \(2^H\) on each free input. Its three \(A_i\) are at most exponential in \(H\), by the elementary upper bound \(T(z)\le(3z+1)/2\) on nonnegative inputs. Hence \(\log(2+|D|)=O(1+t)\).

Continue with eleven-tick blocks of equal grade four on all arms. If \(C_i\) are their ordinary carries, the new integral displacement is
\[
            D'=(81D+C_3-C_1-C_2)/2048.
\]
The largest possible carry is \(3^3 2^7+3^2 2^8+3\cdot2^9+2^{10}=8320\). Therefore \(|D'|\le(81/2048)|D|+8.125\). Iteration takes \(O(1+t)\) further raw ticks to reach \(|D|\le9\). For each of the nineteen integers in that range, actual four-odd, eleven-tick words exist with \(C_1+C_2-C_3=81D\). The [small exhaustive witness](check_ordinary_schur_triples.py) builds the 330 individual carries by listing their four odd dates, makes their pair sums, and checks each of the nineteen equalities exactly. The final word triple is jointly legal: for arbitrary terminal binary states \(X,Y,X+Y\), inverse substitution gives initial states obeying the prescribed displacement, and the two input parameters at that frontier range freely. Equivalently, reducing the carry equality modulo 2048 gives the required plane of initial binary residues for these words.

We have found, after \(H=O(1+t)\) total ticks and common grade \(k=O(1+t)\), a product subcylinder where the resulting three affine states have **exact additive identity** and equal coefficient. Its concatenated ordinary carries \(B_i\) satisfy \(B_1+B_2=B_3\). This follows by substituting the common length, grade and initial sum into the affine parity formula. The two free terminal states still parameterize the entire binary plane.

## Select ordinary starting integers and true first arrivals

To make the initial two starts integral with chosen residues \(r_1,r_2\bmod3^L\), their terminal states at date \(H\) must satisfy
\[
       U_i\equiv 2^{-H}(B_i+3^kr_i)\pmod {3^{k+L}}\quad (i=1,2).
\]
Use the two-odd ordinary predecessor theorem at precision \(\max(1,k+L)\), sending \(U_1,U_2,U_1+U_2\) to the desired three positive targets. It accepts arbitrary ternary classes even when a requested class is a multiple of three. Its total-sum state already satisfies the third integrality test since \(B_1+B_2=B_3\). Invert the entire original symbolic prefix. This gives exactly the required original binary cylinders by construction and genuine integers by these congruences. As the final two-odd date increases with fixed original prefix, each starting coordinate tends to infinity proportionally to its own target, and all states up to \(H\) exceed that target since each decreases by at most a factor two per tick. The strict first-entry property of the two-odd stage then gives all three first entrances. Only this last stage fixes the target and the raw date.

## Place the same integer triple at every large real scale

At the restored plane one may prepend further known words to the terminal-selection stage. Use \(j\) consecutive two-tick, grade-one blocks with carries \(1,1,2\): both summands have their odd date at zero, the sum at one. These preserve exact additive identity and equal grade, with the same inverse-plane argument. Thus the prefix length becomes \(h=H+2j\) and common grade \(k'=k+j\), with new carries \(B'_1+B'_2=B'_3\).

Given \(\epsilon\), the residues \(j\log_2 3\bmod1\), \(0\le j\le J_\epsilon\), form an arbitrarily fine fixed net when \(J_\epsilon\) is sufficiently large, by irrational rotation. Choose \(j\) and an integer total raw date \(s\) so
\[
           \lambda=2^s3^{-(k'+2)},\qquad |\lambda/X-1|<\epsilon .
\]
In particular \(s=\log_2X+O_\epsilon(t+1)\). The two-odd connector now needs ternary precision \(k'+L\); its last odd date \(D\) relative to its own start is \(O(3^{k'+L+2})\). Constants in \(H,k=O(t+1)\) are absolute. For small enough absolute \(c\) and \(t,L\le c\log\log X\), this gives \(D=O_\epsilon(\sqrt{\log X})\), and the same bound holds for its sufficient raw-date onset. Hence the needed duration \(s-h\) is available for all sufficiently large \(X\), uniformly.

Writing \(C_i\) for the three two-odd carries, each original coordinate at terminal label \(n_i\) is exactly
\[
       \lambda n_i - \frac{2^h C_i+9 B'_i}{3^{k'+2}} .
\]
Each \(C_i=O(2^D)\), and \(B'_i=O(3^{k'}2^h)\) by the defining geometric sum. The resulting absolute error is \(O_\epsilon(\exp(C_\epsilon\sqrt{\log X}))\), independent of the ordinary targets themselves. This error is \(o(X)\). The positive input divided by \(2^h\) still exceeds its own target, uniformly for \(n_i\ge1\) and the stated \(h\). This verifies the first-visit claim along the entire prefix in the window version. All choices of \(j\) are from a finite set depending on \(\epsilon\), so for fixed \(t,L,\epsilon\) the errors are uniformly bounded.

A hypothetical least positive counterexample therefore produces standard summands with a nonstandard sum in every prescribed binary and ternary product class at every sufficiently large magnification of one fixed ordinary terminal triple, in the stated window and tube. Inverting these witnesses moves the source. The integer \(u+v\) at the upper cut is chosen from a genuine inverse tree of the bad terminal; this construction does not prescribe that upper integer to be the original least exception or an arbitrary fixed point on its forward trajectory.

[Exact finite witnesses and replay](../../../reports/astra-unbounded-20261130/explorer_c/ORDINARY_SCHUR_REPLAY.md).
