needsPackage "GraphicalModels";

G = value scriptCommandLine_1;
R = gaussianRing G;
S = covarianceMatrix R;
t = timing gaussianVanishingIdeal R;
print(t#0);
