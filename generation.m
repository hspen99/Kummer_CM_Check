// Generation at the candidate primes computed by bounds.m
SetSeed(1);
assert assigned CMCandidatePrimes;

function Generates(E,pts,n1,n2)
	// E has invariants n1,n2. Check generation on each q-primary part.
	for f in Factorization(n2) do
		q:=f[1];
		m:=q^f[2];
		a:=Valuation(n1,q);
		ps:=[(n2 div m)*P : P in pts];
		if not exists(i){i : i in [1..#ps] | (m div q)*ps[i] ne E!0} then
			return false;
		end if;
		// Use a point of order m=q^b and a pairing of order q^a
		if a gt 0 and not exists{P : P in ps |
			WeilPairing(ps[i],P,m)^(q^(a-1)) ne 1} then
			return false;
		end if;
	end for;
	return true;
end function;

function Certificate(p,d)
	// Search for a parameter t whose three images generate with E[2]
	F:=GF(p);
	d:=F!d;
	E:=EllipticCurve([F|0,0,0,-d^2,0]);
	A,mp:=AbelianGroup(E);
	n2:=Exponent(A);
	n1:=#A div n2;
	if n1 eq 2 then return true,0; end if; // procyclic case
	tors:=[E![0,0,1],E![d,0,1]];
	for ti in [2..Minimum(p-1,25)] do
		t:=F!ti;
		g:=6*(t^12-33*t^8-33*t^4+1);
		if t*(t^4-1)*g eq 0 then continue; end if;
		ok,w:=IsSquare(g/d);
		if not ok then continue; end if;
		xs:=[-(t^4-6*t^2+1)/(3*(t^2+1)^2),
			-(t^4+6*t^2+1)/(3*(t^2-1)^2),(t^4+1)/(6*t^2)];
		ys:=[2*w/(9*(t^2+1)^3),2*w/(9*(t^2-1)^3),w/(36*t^3)];
		pts:=[E![d*xs[i],d^2*ys[i],1] : i in [1..3]] cat tors;
		if Generates(E,pts,n1,n2) then return true,ti; end if;
	end for;
	return false,0;
end function;

// Check both unit squareclasses at every candidate prime
failures:=[];
max_t:=0;
procyclic:=0;
certificates:=0;
for p in CMCandidatePrimes do
	assert IsPrime(p);
	d0:=2;
	while IsSquare(GF(p)!d0) do
		d0+:=1;
	end while;
	for d in [1,d0] do
		ok,t:=Certificate(p,d);
		if not ok then
			Append(~failures,<p,d>);
		elif t eq 0 then
			procyclic+:=1;
		else
			certificates+:=1;
			max_t:=Maximum(max_t,t);
		end if;
	end for;
end for;
assert failures eq [<17,1>,<37,2>,<41,1>];
assert max_t eq 25 and procyclic eq 6468 and certificates eq 13315;
printf "Generation: %o point certificates; %o procyclic cases; max t=%o. PASS\n",
	certificates,procyclic,max_t;

// The twist D=154 supplies points for the three remaining cases
E:=EllipticCurve([Rationals()|0,0,0,-154^2,0]);
pts:=[E![242,2904,1],E![350,5880,1],E![0,0,1],E![154,0,1]];
for p in [17,37,41] do
	assert IsSquare(GF(p)!154) eq (p ne 37);
	Ep:=ChangeRing(E,GF(p));
	A,mp:=AbelianGroup(Ep);
	ps:=[Ep![GF(p)!P[i] : i in [1..3]] : P in pts];
	H:={Ep!0};
	for P in ps do H:={R+k*P : R in H,k in [0..Order(P)-1]}; end for;
	assert #H eq #A;
	// The multiple [#A]P generates the formal group when v_p(-x/y)=1
	R:=#A*pts[1];
	z:=-R[1]/R[2];
	assert Valuation(z,p) eq 1;
	printf "D=154: p=%o, N=%o, v_p(z([N]P))=1. PASS\n",p,#A;
end for;
