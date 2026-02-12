needsPackage "Graphs";

n = value scriptCommandLine_1;
p = value scriptCommandLine_2;
k = value scriptCommandLine_3;

-- Make a list where picking a random element has probability p to be 1
-- and probability 1-p to be 0.
choice = flatten flatten{{(numerator p):1, (denominator p - numerator p):0} / toList};
printerr concatenate{"Choice list: ", toString(choice), "."};

V = toList(0 .. n-1);
allE = flatten for i in 0 .. n-1 list for j in i+1 .. n-1 list (V#i,V#j);
printerr concatenate{"There are ", toString(2 ^ #allE), " topologically ordered DAGs. Getting a random sample of ", toString(k), " = ", toString(numeric_20 ((100*k) / (2 ^ #allE))), "%."};
for i in 1 .. k do
  print concatenate{"digraph(", toString(V), ", ", toString(select(allE, ij -> 1 == first random choice)), ")"};
