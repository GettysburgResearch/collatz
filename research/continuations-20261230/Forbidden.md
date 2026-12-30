# Exact three-arm and short translated patterns

**Proposed written results.** The obstructions below use actual synchronous orbit meetings. They apply even to a label invariant under any fixed power of $T$, where $T(2x)=x$, $T(2x+1)=3x+2$. To realize all other patterns for a nonconstant binary label invariant under $T$ we use the [two-group lemma](Isolated.md) and [directed separation, rStation 225][directed]. The realization conclusions also apply to a binary label invariant off finitely many inputs if both colors have positive lower natural density.

## 1. Exact classification on any three arms

An arm is $X(n)=3^a n+c$ with $a\ge0$ its grade and $c$ integral. Given three distinct arms and any binary assignment, we can find a binary restriction $n=2^h z+w$ on which their endpoints after $h$ steps coincide as affine functions precisely within each label class, **except in the following two cases**, up to reordering and interchanging the labels. The prescribed values are $(0,1,0)$ on one of
$$
  (X,3X+1,9X+4),\qquad (X,3X+2,9X+8).                 \tag{1}
$$
This is also the exact classification of patterns occurring at arbitrarily large common positive inputs for the nonconstant invariant labels above. For an exact invariant the forbidden cases never occur on positive starts.

The passage from a finite restriction to actual occurrences uses [BasinLanguage §3](BasinLanguage.md). For one resulting arm, both colors occur arbitrarily far out. For two, use directed separation. Finite exceptional inputs do not matter along a fixed finite restriction on sufficiently large lifts. No density theorem enters the classification of the finite restrictions themselves.

### Why the exceptions are impossible

For the first triple, $T(X)=T(3X+1)$ if $X$ is odd. If $X$ is even, $3X+1$ is odd and merges with $9X+4$ instead. For the second triple set $z=X+1$. When $z$ is even the whole triple evolves to the same form, replacing $z$ by $3z/2$. When $z$ is odd the next step gives the first form with first arm $(z-1)/2$. Thus one of the adjacent pairs must merge synchronously. If $z=0$ at a signed representative, the three values already agree. The last two steps of the second test follow only growing steps on positive inputs, so finite exceptions cannot create arbitrarily late occurrences either.

At the affine level, for the first triple either parity merges an edge. For the second, each initial odd step keeps the three arms in the second form until they all take an even step, giving the first form. In both forms the outer arms remain distinct affine functions, so one cannot merge them first.

### Isolating an extremal grade

In **any** finite distinct family, a given arm $C$ of weakly highest or weakly lowest grade can be isolated from all the others by a finite restriction, merging the rest to a single arm. By the gap criterion of [Isolated](Isolated.md) it suffices to create an arbitrarily large gap.

If $C$ is lowest, keep it even by following the binary digits of the rational root $C=0$. Every other starting value there is an integer since the relative slope is an integral power of three. Nonzero signed integers never reach zero, so have unboundedly many odd steps. A site with value zero here has strictly larger grade, and at any date the two forms are then $C,3^s C$ with $s>0$. Once all nonzero sites have gained a gap at least one larger than required, take $C$ odd once. The zero sites now relate to the new $C'$ by $3^s C'+(1-3^s)/2$, with nonzero integer offset. Restart the even prescription. The other sites lose at most one in gap at the switch, then never lose more. This isolates $C$.

If $C$ is highest, follow the rational root $C=-1$, forcing it odd. The other symbolic values have odd denominators. A symbolic trajectory not eventually at $-1$ takes unboundedly many even steps. Indeed an all-odd tail from $y$ requires $(3/2)^j(y+1)$ to have odd denominator for every $j$. Any initially tied distinct arm which reaches $-1$ has taken at least one even step first. Thus any arm sharing the root after a sufficiently long prefix is strictly lower. Wait for all remaining arms to develop gaps one larger than required. A shared-root arm $A$ now satisfies $C+1=3^s(A+1)$ with $s>0$. Force $C$ even once, so $A$ is even too. At the new root $C'=-1$ the new value $A'=-(1+3^{-s})/2$ is strictly above $-1$. This interval is preserved by both affine branches. Restart the odd prescription. Every formerly shared-root arm now gains an unbounded gap, and the others were sufficiently far away. All rational roots merely choose finite classes modulo powers of two, since the denominators are odd.

### Moving a middle grade to the outside

A constant pattern follows by ordinary mergers. For a nonconstant pattern let $C$ be the singleton. The only remaining configuration is
$$
 C=3^s A+p,\qquad B=3^t C+q,\qquad s,t>0,
$$
where $A,B$ have the same label. Freely choose the parity of $C$ at each step. Stop successfully when $C$ becomes an extremal grade without a cross-label collision.

The following table gives the updates for either a lower arm $U$ and an upper arm $V=3^j U+d$. Use it for $A,C$ and $C,B$. A tie $j'=0$ is safe exactly when $d'\ne0$.

| Parities of $(U,V)$ | $j'$ | $d'$ |
|---|---:|---:|
| even, even | $j$ | $d/2$ |
| odd, odd | $j$ | $(3d+1-3^j)/2$ |
| odd, even | $j-1$ | $(d-3^{j-1})/2$ |
| even, odd | $j+1$ | $(3d+1)/2$ |

**Top gap one.** If $t=1$ and $q\notin\{1,2\}$, keep $C$ odd. While $q$ is even, $q-2$ is multiplied by $3/2$, so it eventually becomes odd. The odd $q$ cannot then be one since an even-offset update gives a result congruent to two modulo three. A further odd choice gives a nonzero tie. The lower gap never decreases.

For $t=1,q=1$, take $C$ even. Unless the first obstruction $s=1,p=1$ held, the lower pair is safe. If there is no tie, the upper pair has $(t,q)=(2,2)$. Two odd choices give $(2,-1),(1,-2)$, already settled.

For $t=1,q=2$ the top pair stays unchanged while $C$ is odd. If $s=1$, keep $C$ odd until $s$ increases to two, which happens by the same $3/2$ rule for $p-2$ unless $p=2$, the second obstruction. If $s=2$ with odd $p$, take one more odd step to make $s=3$. Now taking $C$ even leaves $s\ge2$ and gives $t=1,q=1$, a safe case.

**Larger top gap.** With $t\ge2$ one can reduce $t$ by one safely. Keep $C$ odd until $q$ is odd, then one more step. This terminates since the difference from $3^t-1$ is multiplied by $3/2$ on each matching step. At the fixed offset $q=3^t-1$ take $C$ even once first to halve $q$. If that would merge the lower pair ($s=1,p=1$), take one odd step before the even one, increasing $s$ without altering the upper pair. A safe lower tie already finishes. This reduces to $t=2$.

At $t=2$ the fixed-offset maneuver from $q=8$ gives $4,2,-1,-2$, ending at $t=1,q=-2$. For other $q$, keep $C$ odd to reach $t=1$. If $s\ge2$ or $p\ne2$ initially, this cannot give either obstruction. Indeed $s$ never decreases and a step keeping $s=1$ gives $p'=(3p-2)/2$, which cannot be one or become two from any other value.

The one remaining case is $t=2,s=1,p=2$. Take $C$ even then odd. This gives $s=2,p=2$ and $1\le t\le3$. If $t=3$ reduce once as above. This reduction keeps $s\ge2$ since even in the fixed-offset case its sole even choice acts on even $p$. The already established cases now apply. This proves (1).

## 2. The first forbidden consecutive words

Every binary word of length at most five is possible under the nonconstant-invariant hypotheses. At length six the only forbidden words are
$$
                     010010,\qquad101101 .
$$
These are forbidden even for labels invariant under any fixed iterate. Here is a direct upper test. If $x\equiv4\pmod8$ then $x,x+1$ merge in three steps. If $x\equiv2\pmod{16}$ they merge in four steps. If $x\equiv8\pmod{16}$ then $x,x+2$ merge in four steps. These statements follow by affine lifting of the representatives. Finally if $x\equiv-3\pmod8$, the triple $x,x+1,x+2$ becomes the second triple in (1) after three steps. For $x=8z-3$ the resulting entries are $3z-1,9z-1,27z-1$.

Use these tests on the indicated zero-based positions of a putative word beginning at $n$.

| Starting class | Positions |
|---|---|
| $0,1,3,4$ modulo 8, respectively | $(4,5),(3,4),(1,2),(0,1)$ |
| $2,5$ modulo 8, respectively | $(3,4,5),(0,1,2)$ |
| $6,7$ modulo 16, respectively | $(2,4),(1,3)$ |
| $14,15$ modulo 16, respectively | $(4,5),(3,4)$ |

In each case a pair prescribed different values has to meet.

## 3. Exact counts through sixteen sites

We used the [minus-basin correspondence](BasinLanguage.md) as a finite source of realizations. A directed two-arm separation gives either orientation from each certificate, including for the minus basin itself. Thus it suffices to find minus occurrences up to reversal and common complement. The upper test is independent of these occurrences.

| Length | Patterns | Largest minus endpoint used | Maximum prefix depth for rejection |
|---:|---:|---:|---:|
| 1–5 | all | 43 | 0 |
| 6 | 62 | 154 | 3 |
| 7 | 120 | 1,850 | 3 |
| 8 | 230 | 1,851 | 3 |
| 9 | 426 | 8,166 | 4 |
| 10 | 792 | 49,117 | 4 |
| 11 | 1,432 | 49,118 | 5 |
| 12 | 2,618 | 477,530 | 5 |
| 13 | 4,506 | 477,531 | 6 |
| 14 | 7,652 | 1,620,226 | 7 |
| 15 | 12,668 | 5,841,667 | 9 |
| 16 | 20,616 | 7,477,447 | 9 |

For rejection, start with the prescribed labels on $n,n+1,\ldots,n+L-1$. Refine both possible binary digits and advance one step on all arms. A branch is rejected when two labels disagree on identical arms or when it has the following obstruction.

Consider an edge $X,3X+2$ with different prescribed labels. If $v=v_2(X+1)$ and $z=3^v(X+1)/2^v$, then after $v$ odd steps followed by one even step the pair becomes $W,3W+1$ with $W=(z-1)/2$. Thus $z\equiv1\pmod4$ is necessary to avoid a merger. If the branch has two such edges beginning at $X_i=3^{a_i}n+c_i$ and $X_j=3^{a_j}n+c_j$ with
$$
    (c_i+1)/3^{a_i}=(c_j+1)/3^{a_j},\qquad
    a_i\not\equiv a_j\pmod2,
$$
their $X+1$ values differ by an odd power of three and the two conditions cannot both hold. A zero value of $X+1$ already makes the two entries of that edge equal. This proves the obstruction. The same test works on reflected signed classes for the minus map. A restriction producing two distinct groups cannot evade these tests since it would yield an actual occurrence in the minus basin by directed separation. For an eventual invariant, the finite prefix steps and ensuing common odd run followed by at most two steps avoid any fixed exceptions for all sufficiently large starts.

Run `g++ -O3 -std=c++17 check_patterns.cpp -o check_patterns && ./check_patterns` with assertions enabled. The checker verifies the cycles through 1, 5 and 17 under the minus map, and follows every minus start through eight million until a previously certified value. For each still missing pattern it explores both children recursively and requires rejection on every branch. It reports zero unresolved words at every length. The computation certifies the table under the stated transfer inputs. It gives no general decision procedure as the length grows.

[directed]: https://rstation.ai/problems/collatz/papers/225
