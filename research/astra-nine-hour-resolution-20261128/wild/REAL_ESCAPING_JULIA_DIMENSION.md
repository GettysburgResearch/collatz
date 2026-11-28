# Full dimension of the escaping real Julia set in high LSW cells

Let \(G\) be the \(h=0\) Letherman–Schleicher–Wood entire map in the
[real capture theorem](../analysis/LSW_REAL_INTEGER_CAPTURE.md). For
every sufficiently large integer \(N\) the open unit interval
\((N,N+1)\) contains a compact subset of Hausdorff dimension one
consisting entirely of real escaping Julia points of \(G\).
Their heights grow between fixed multiples of \(N(5/4)^j\) at every
time \(j\), independently of whether any positive integer escapes.
The real capture theorem gives Lebesgue measure zero to these points.
[Original entire interpolation](https://doi.org/10.1080/10586458.1999.10504402)

Fix \(\lambda=5/4\) and \(\epsilon=1/64\), let \(L_j=N\lambda^j\),
and start from the one cell \([N,N+1]\). At stage \(j\ge1\) allow all
closed integer unit cells \([m,m+1]\subset[L_j,(1+\epsilon)L_j]\).
There are \(M_j\asymp L_j\) choices with constants independent of
\(N,j\), once \(N\) is large enough. Every permitted cell at stage \(j\)
maps monotonically across all the permitted cells at \(j+1\). Indeed on
a source cell, uniformly for \(0\le t\le1\),
\[
 G(n+t)/n=1-\tfrac12(-1)^n\cos(\pi t)+O(1/n).
\]
The cell endpoint images are the integers \(Tn,T(n+1)\).
The ratio of any point in a target cell to the source index \(n\)
belongs to \([1.20,1.30]\) for large \(N\), by the chosen bands.
This places the entire preimage branch a fixed distance from both source
endpoints. On that branch
\[
 c L_j\le |G'(n+t)|\le C L_j,
 \qquad G'(x)=\sin(\pi x)\,[\pi(x/2+1/4)+2\sin(\pi x)].
\]
Here \(c,C>0\) are absolute, and the derivative has fixed sign in the
source cell. These estimates include both endpoints of each chosen
closed branch.

Pull back all such cells for \(k\) steps inside the starting cell.
The resulting closed level-\(k\) intervals have disjoint interiors.
Each maps onto its complete final unit interval, and its length lies
between \(\prod_{j<k}(C L_j)^{-1}\) and
\(\prod_{j<k}(c L_j)^{-1}\) by the derivative bounds.
The intersection of the nested unions is compact and lies strictly
inside \((N,N+1)\). Every point in it follows a permitted cell at
all levels, hence escapes. The branching independent of the prior
word gives a probability on this set by assigning each stage-\(j\)
choice weight \(1/M_j\). Endpoint ambiguities disappear upon a further
interior restriction, and each level-\(k\) cylinder has probability
\((M_1\cdots M_k)^{-1}\).

Let \(\ell_k=\prod_{j<k}(C L_j)^{-1}\). For fixed \(N\), both
\(-\log\ell_k\) and \(\sum_{j=1}^k\log M_j\) are
\(\tfrac12 k^2\log\lambda+O_N(k)\). An interval of length
\(\ell_{k+1}\le r<\ell_k\) meets at most two level-\(k\) cylinder
interiors because each is at least \(\ell_k\) long. Endpoints have zero
mass. For each \(s<1\) its mass is therefore at most
\(2/(M_1\cdots M_k)\le C_{N,s}r^s\). Covering the probability-one set
by small intervals now gives Hausdorff dimension at least \(s\).
This proves dimension one.

Finally at every point \(x\) in this set the spherical derivative of
\(G^k\) is bounded below by
\[
 \frac{\prod_{j<k} cL_j}{1+((1+\epsilon)L_k)^2}\longrightarrow\infty.
\]
Marty's normal-family criterion excludes normality of the iterates
in any complex neighborhood of \(x\), so \(x\in J(G)\). The constructed
points remain in interior transitions at every step and witness no
integer wandering domain. In particular any argument excluding
positive ordinary escape by an upper bound on the Hausdorff dimension
of the entire escaping real set of this particular interpolant would
conflict with its explicit growing interior branches.

## Both microscopic shoulders of every large positive integer

For an absolute \(C_0\), each of \((n-C_0/n,n)\) and
\((n,n+C_0/n)\) contains a compact dimension-one set of escaping real
Julia points for every sufficiently large positive integer \(n\).
Combined with the known trapping disk of radius \(a/(1+n)\), this pins
the distance from \(n\) to the real Julia set on each side between fixed
positive multiples of \(1/n\), uniformly in the entire ordinary orbit.

Let \(k=\lceil\log_2\log n\rceil\) and \(n_j=T^j n\). For \(j\le k\)
one has \(n_j\ge 2^{-j}n\), so every center and adjoining cell is high.
Both sides of \(n_j\) map locally to the same side of \(n_{j+1}\),
determined by the sign of the quadratic coefficient. For large \(m\)
and \(0<u\le 1/4\), the derivative formula above and integration give
\(\lvert G(m\pm u)-Tm\rvert\ge c m u^2\) with a common \(c>0\).
Both one-sided images cover distances from zero through one on the
required side. On either inverse branch the resulting source distance
is at most \(C\sqrt{u_{\rm target}/m}\).

In the unit cell on the required side of \(n_k\), take the compact
escaping Julia set just proved. Work back to \(n\), at stage \(j\ge1\)
choosing the branch on the side of \(n_j\) reachable from \(n_{j-1}\);
at stage zero choose either side freely. Starting with \(u_k\le1\),
the distances after pullback satisfy
\[
 u_0\le \max(1,C)^2\prod_{j=0}^{k-1}n_j^{-2^{-j-1}}
 \le \max(1,C)^2 n^{-1+2^{-k}}\,
                 2^{\sum_{j\ge0}j\,2^{-j-1}}
 \le C_0/n .
\]
The terminal compact set stays strictly inside its unit cell, and each
finite extremal inverse branch is smooth and bi-Lipschitz on the compact
interval spanning the current set, which avoids its critical endpoint.
Therefore dimension one survives the pullbacks. Escape follows from
the finite forward itinerary into the terminal set, and the Julia set
is completely invariant. This proves the two one-sided assertions.

## The normalized distance reads the true parity digits

Write \(d_\pm(n)\) for the distance to the nearest real Julia point
on the specified side, and \(b_j=T^jn\bmod 2\). Uniformly on both sides,
\[
 n d_\pm(n)=\frac8{\pi^2}\,
   3^{-\sum_{j\ge0}2^{-j-1} b_j}\bigl(1+O((\log n)/n)\bigr).
\]
Indeed the preceding two-sided bounds put the nearest Julia point
strictly inside the quarter cell, where the map is monotone. By complete
invariance, its image is precisely the nearest real Julia point on the
reached side \(\sigma(n)\) of \(Tn\). Any closer target would pull back
to a closer source. At the critical integer, the derivative formula gives
\(\lvert G''(n)\rvert/2=\pi^2(n/4+1/8)\). The third derivative is
\(O(n)\) on the quarter cell. Taylor's formula at offset \(O(1/n)\)
therefore gives
\[
 d_{\sigma(n)}(Tn)=(\pi^2 n/4)\,d_\pm(n)^2 (1+O(1/n)).
\]
Set \(u_\pm(n)=\log(n d_\pm(n))\), uniformly bounded at all high centers.
Since \(Tn/n=r_n+O(1/n)\), we obtain
\[
 u_\pm(n)=\tfrac12\bigl(\log(4/\pi^2)-\log r_n+
                                   u_{\sigma(n)}(Tn)\bigr)+O(1/n).
\]
Iterate to \(k=\lfloor\log_2(n/N_0)\rfloor\) with fixed sufficiently
large \(N_0\). The propagated errors are \(O(k/n)\) since
\(T^jn\ge n2^{-j}\), and the bounded terminal term costs \(O(2^{-k})\).
Extending the weighted logarithmic slope sum to infinity costs the
same. Substitute \(\log r_{T^jn}=-\log 2+b_j\log3\) and exponentiate.
The weighted parity sum reads the chronological bits with the first
bit most significant. The estimate alone does not control their
ordinary long-time mean or separate an escaping integer from a cycle.

In particular the empirical law of \(n d_\pm(n)\) for \(1\le n\le X\)
tends to the law of \((8/\pi^2)3^{-U}\) for \(U\) uniform on \([0,1]\)
(omitting finitely many low indices if necessary). For each fixed \(k\)
the first \(k\) shortcut parity bits are a bijective coding modulo
\(2^k\), so their digit-reversed binary fractions are asymptotically
uniform on the \(2^{-k}\) mesh. The omitted parity tail is at most
\(2^{-k}\) uniformly. First take \(X\to\infty\), then \(k\to\infty\),
and apply the continuous function \(u\mapsto(8/\pi^2)3^{-u}\) and the
uniform distance estimate.
