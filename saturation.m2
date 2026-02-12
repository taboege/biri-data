needsPackage "GraphicalModels";

G = value scriptCommandLine_1;
R = gaussianRing G;
S = covarianceMatrix R;
t = timing (
  pars = unique select(apply(vertices G, i -> toList parents(G, i)), P -> #P > 0);
  prs = apply(pars, P -> det submatrix(S, P, P));
  J = conditionalIndependenceIdeal(R, globalMarkov G);
  fold(saturate, J, prs)
);
print(t#0);
