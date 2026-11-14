// Candidate primes in the proof of the final theorem
Q:=Rationals();
primes:=PrimesInInterval(3,19999);

// R(10^7)>3/20 and the resulting upper bound q_*<20000
assert (Q!89/5000)^4*10^7 gt 1 and 3162^2 lt 10^7;
assert (2*10^7)^5 lt 3^77;
assert 4*(89/5000)+(10+(41/10)*(77/5))/3162+12/Q!10^7 lt 19/200;
assert (4*(Q!3163/3162)^2/(3/20))^3 lt 20000;
print "Finite search bounds: PASS";

function Certifies(p,a,b)
	// Test the counting bound for Frobenius a+bi, where p=a^2+b^2
	N:=p+1-2*a;
	n1:=GCD(a-1,b);
	if n1 eq 2 then return true; end if;
	qs:=[f[1] : f in Factorization(n1) | f[1] ne 2];
	cofactor:=N div 4;
	for q in qs do
		assert cofactor mod q^2 eq 0;
		cofactor div:=q^2;
	end for;
	k:=0;
	while cofactor ge 3 do
		cofactor div:=3;
		k+:=1;
	end while;
	S:=Isqrt(p)+1;
	loss:=Ceiling(37*S/4)+12+Ceiling(81*S*k/20);
	for q in qs do
		// Least integer c >= 4N/q^(1/3), computed without floating point.
		c:=Iroot((64*N^3+q-1) div q,3);
		if c^3*q lt 64*N^3 then c+:=1; end if;
		assert (c-1)^3*q lt 64*N^3 and c^3*q ge 64*N^3;
		loss+:=Minimum(Ceiling(81*S*(q+1)/20),c);
	end for;
	return 49*(p+1) gt 200*loss;
end function;

// Check both signs of a for every split prime below 10^7, starting at 11
smallPrimes:=Seqset(PrimesInInterval(11,10^7));
candidates:={Integers() |};
smallCases:=0;
for a in [1..Isqrt(10^7) by 2] do
	for b in [2..Isqrt(10^7-a^2) by 2] do
		p:=a^2+b^2;
		if p notin smallPrimes then continue; end if;
		smallCases+:=2;
		if not Certifies(p,a,b) or not Certifies(p,-a,b) then
			Include(~candidates,p);
		end if;
	end for;
end for;
assert smallCases eq 664358 and #candidates eq 2743;
print "Below 10^7: 664358 twist cases; 2743 candidate primes.";

// Above 10^7 the bounds give a=1+2hq and b=2jq in these ranges
seen:={};
largeCases:=0;
for q in primes do
	for h in [-18..17] do
		a:=1+2*h*q;
		for j in [1..17] do
			b:=2*j*q;
			p:=a^2+b^2;
			if p lt 10^7 or p ge 10^10 or <p,a> in seen then continue; end if;
			Include(~seen,<p,a>);
			if not Certifies(p,a,b) and IsPrime(p) then
				largeCases+:=1;
				Include(~candidates,p);
			end if;
		end for;
	end for;
end for;

// Pass the candidate list to generation.m
CMCandidatePrimes:=Sort(Setseq(candidates));
assert largeCases eq 7150;
assert #CMCandidatePrimes eq 9893 and Maximum(CMCandidatePrimes) eq 5177589553;
printf "Enumeration: %o primes; maximum %o. PASS\n",
	#CMCandidatePrimes,Maximum(CMCandidatePrimes);
