# Nearly linear peak with separated edits

**Explore · PROPOSED, computer-assisted.** We combine the signed
table in [Separated](Separated.md) with the midpoint method of
[Balance](../grid/Balance.md). We enlarge the table at large
operation counts and use two successive cuts. We measure
a word by its largest prefix multiplier **relative to its full
multiplier**. With this choice a single kind of end removal costs
a factor greater than one.

**Theorem.** Let $x,y$ be positive integers with $3\nmid y$ and
$N=\max(2,x,y)$. There is a route from $x$ to $y$ by $T$ and
$9T+2$ with no two consecutive uses of $9T+2$, of peak
$O(N(1+\log N)^{48})$ and length $O(1+\log^2 N)$ in raw
operations. The same route construction admits the subquadratic
estimate of [Determinant](../grid/Determinant.md). All constants
here can be extremely large. The peak bound uses the C++ certificate
below, independently of the Lean proof for the larger move set.

## 1. Large-clock enlargement

Use the notation of Separated. The two endpoints may be positive
or may both be negative. A retained state prescribes $x\bmod64$,
$y\bmod243$, guards at the two ends and a grid box in
$$
         Q=3^a/2^b,\qquad
         u=2y/Q-(2x+1),\qquad v=Qu/2.
$$
Here $a$ counts multiplications $U$, $b$ counts divisions $D$.
The original table proves the guarded path assertion for every
compatible choice of clocks. In particular $Q=2v/u$ lies between
$1/256$ and $2048$ and hence $a=b\log_3 2+O(1)$.

Start from this table. Add an entry whenever one end can be
removed to leave a known entry on all necessary lifts. Exactly
as in Separated §2 one can peel one to three slots at the front
or one at the back. Test both guards, require the whole image
rectangle to work, and cover the eight possible lifts of $x$
or the required ternary lifts of $y$. The choice of word may
depend on the lift. An outside edit at the right is immaterial
when $y\not\equiv2\pmod9$, since then no nonempty path to $y$
ends in an edit.

The program makes twelve sweeps of additions. An added bit
depends only on earlier bits. Consequently there is an absolute
bound on the number of end removals before reaching the original
table. The bound exists even if every separate addition is
counted as a step. At most seven multiplications and three
divisions are removed in any one step. For $b$ sufficiently
large, both clocks therefore suffice and the remaining problem
has positive clocks as well. The lifts, integrality and sign
checks of Separated apply verbatim. This proves the enlarged
bit assertion for $b\ge b_0$ with some absolute $b_0$. Small
counts of newly added bits play no role.

## 2. The cut

We mark part of the enlarged table using the
[shared midpoint checker](midpoint.hpp). Fix $0<\alpha<1$ and choose
$P=3^A/2^B$ with $B=\alpha b+O(1)$ so that
$3.5\le D_0=Pu/2\le3.5001$. This is possible for large $b$
because every translate of a sufficiently long fixed segment
of the irrational rotation by $\log_2 3$ meets any arc of a
fixed positive length. As in Balance, write
$$
  P(x+1/2)=F+\theta,\qquad F=EC+s,\qquad E=2^r,
  \qquad 0\le\theta<1,\quad 0\le s<E .
$$
For $k$ a product of powers of two and three, try an integer
$z=kC+w$ as the joining point, with
$$
      Q_1=kP/E,\quad Q_2=Q/Q_1,\quad
      H=kD_0/E,\quad V=w-k(s+\theta)/E .
$$
The two children $x\to z$ and $z\to y$ have coordinates
$$
         u_1=uV/H,\qquad v_1=V,\qquad
         u_2=2(H-V)-1,\qquad v_2=v u_2/(2H).
$$
Both must pass in the chosen child table from §3. Test the
first child with external right guard one, forcing it to end
in an ordinary slot. Thus the second child may start freely. The
other two flags are clear. We mark only clear-flag entries, still using the usual
identification at targets outside $2\bmod9$.

The first target $z$ must be a unit. It is positive for positive
$x$ by $V>0$, and negative for negative $y$ by $u_2>0$. For
$k=2^i3^j$ the first clocks are $(A+j,B+r-i)$ and the others
are complementary. The division counts are therefore
$\alpha b+O(1)$ and $(1-\alpha)b+O(1)$, since all candidate
factors come from one fixed finite list.

The finite test uses the following parameters and logic.

* Group five cells on each axis over $105\le i<150$,
  $55\le j<90$. Test 72 equal closed intervals covering
  $[0,1]$ for $\theta$. Use $0\le r\le15$ and $3.5k<34E$.
  The list of minimum factors in the header specifies the
  candidates at each depth. Allow further powers of three and,
  at depth zero only, powers of two.
* Use the closed intervals for $D_0,\theta$ to enclose $H,V$
  with common denominator $720000E$. Require $V,u_2>0$. Use
  the lower $u,V$ with upper $H$ for minimum $u_1$ and reverse
  these choices for the maximum. Both $u_2$ and $u_2/(2H)$
  increase with $H$ and decrease with $V$. Include the cells at
  both endpoints of each coordinate range. The common masks
  intersect every lift of $z\bmod81$ and $y\bmod27$.
* Track each possible seed pair $(x\bmod64,y\bmod27)$ by
  a record. At $C=l\bmod Z$ its mask holds unsettled values
  of $C\bmod64$. Initially $Z=81$ and all possibilities are
  unsettled. The checker requires $81\mid kZ$. Therefore
  $kl+w$ fixes the target group in the first child. When the
  original source residue qualifies there, clear precisely
  the binary residues mapping by $c\mapsto kc+w\bmod64$
  into the qualifying source mask for the second child.
* For each $e=0,1$ replace $C$ by $2C'+e$, updating $s$ to
  $s+eE$. Pull the unsettled masks back by this substitution
  both on binary and on ternary residues. When reducing the
  ternary modulus, take a union over its old lifts. A record
  still unsettled on any branch at depth 15 disqualifies
  that seed pair. The test uses reverse order of the
  $\theta$ intervals and removes failed proposals permanently.
* The inverse image of a mask by $c\mapsto kc+w$ rotates
  away $w$ and uses a byte lookup computed directly from
  $c\mapsto kc$. All scaled geometry uses signed 64-bit integers.
  Here $E\le32768$, $k\le330000$, $w\le330036$ and the common
  denominator is below $2.36\cdot10^{10}$. Products $w$ times
  that denominator stay below $8\cdot10^{15}$. After the positive
  tests $V,H<35$, and the edge products for the cut use
  scaled parent edges below 4,000. Even the numerators for
  $u_2$ times these edges stay below $10^{16}$.

## 3. Returning to marks and charging only zeros

For any word let $Q_j$ be its multiplier through slot $j$, with
$Q_0=1$. Write
$$
                     R=2\max_{0\le j\le b}Q_j/Q .
$$
After removing a nonempty prefix of at most three slots, the
remaining word with value $R'$ gives
$$
        R\le\max(512(27/2)^3,R').
$$
Indeed prefixes ending beyond the removed part have the same
relative multipliers as in the residual word. Earlier prefixes
have bounded absolute multipliers and $Q>1/256$. After removing
a last slot of digit $k$, one has instead
$$
                     R=\max(2,(2/3^k)R').
$$
Only a terminal digit zero charges a factor above one.

Start again at the marked entries only, and add entries of the
enlarged table by the same end test as in §1. This time at
each fixed first cell index visit the second index $j$ in
increasing order. The suffix-zero move doubles $v$ without
changing $u$. It therefore reads only cells **later** in that
sweep, explicitly checked in the code. Every such bit used was
already present before the sweep. Hence at most one suffix-zero
charge per sweep occurs along any chain of dependencies.
All dependency chains have bounded length because additions
are finite.

Write $G$ for the enlarged table. The program does two tests.

* With both children in $G$ mark the parents in $G$ by §2. From
  these marks make 28 return sweeps, retaining a subset $F$ of $G$.
* Mark the parents in $G$ anew, this time insisting that **both**
  children lie in $F$. From these new marks only, the same return
  procedure recovers every entry of $G$ in 61 sweeps.

Thus from any entry of $G$ with large clocks we can spend at
most 61 charges, cut into two entries of $F$, then spend at
most 28 more charges on each branch and cut each of these
into two entries of $G$.

At a cut $R=\max(R_1/Q_2,R_2)$ with $1/Q_2=H/v<80$, since
$v\ge140/320$ and $H<35$. Put $p=48$ and choose
$\alpha=1/(1+80^{1/p})$ at both cuts. The larger factor in front
of a power bound at the limiting fractions is
$$
     \max(80\alpha^p,(1-\alpha)^p)
         =(1+80^{-1/p})^{-p}\le 2^{-p}\sqrt{80}.
$$
The inequality follows by the arithmetic-geometric mean inequality.

We now prove $R\ll(1+b)^p$ on $G$ for $b\ge b_0$ by induction.
The four grandchildren have division counts
$\lambda\mu b+O(1)$ with $\lambda,\mu\in\{\alpha,1-\alpha\}$,
and at least $b_0$ divisions when the induction step is used.
The bounded end removals account for only a constant in the
clock estimates. The factor in front of the common inductive
bound tends to at most
$$
           2^{61+28}(2^{-p}\sqrt{80})^2=80/128<1 .
$$
Constants entering at prefix or suffix removals are multiplied
by bounded factors and can be absorbed into the induction.
On the remaining bounded base range use §1 and the trivial
prefix multiplier bound. This proves the estimate on the
original table too, absorbing all smaller clocks using
Separated directly.

## 4. Height on actual routes

Use the contraction words of [SeparatedTurns](SeparatedTurns.md)
and [SeparatedReverse](SeparatedReverse.md). Each success is
either bounded in length or comes from a single grid path
with boundedly many extra operations. This includes the short
outer pieces of the signed initial loop. The clocks of a grid
path used at current positive integer $n$ have size
$O(1+\log n)$. Select a realization as above with the same
endpoints, counts and required guards.

Consequently all prefix multipliers are
$O((1+\log n)^{48})$, since $Q$ is bounded. This holds in
reverse too, as an inverse prefix multiplier is a forward prefix
multiplier divided by $Q$. The forward normalized additive term
of the whole grid word equals $(1+u)/2<33/2$, and that of a
prefix is no larger by positivity of the individual contributions.
In reverse all translations are nonpositive. These affine
formulas survive transfer from signed or large representatives
by congruence. Bounded extra pieces and the factor two for values
before divisions do not affect the order of the peak. The
successive contractions decrease the positive integer in each
direction, so the peaks take a maximum over the route.
Truncating a forward word at a successful record can only
decrease the peak. This gives the theorem, including compatibility
with the sparse translation estimate of Determinant.

## 5. Reproduction

First generate and validate the table as in Separated. From this
directory run

    c++ -O3 -std=c++17 separated_balance.cpp -o /tmp/separated-balance
    /tmp/separated-balance /path/to/separated.bin

The initial enlargement gives 415,552,087 entries. There are
10,451,241 marks in the first test, yielding 408,600,038 entries
after 28 sweeps. The second test gives 9,842,942 marks and
recovers the entire enlarged table in 61 sweeps.
