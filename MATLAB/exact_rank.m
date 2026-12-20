function r = exact_rank(N, v, p)
% EXACT_RANK  Rank of [v, N*v, N^2*v, ...] without rounding errors.
%   N : square matrix of whole numbers,  v : column of whole numbers
%   p : a prime number
% We do Gaussian elimination with whole numbers "modulo p" (we keep only the
% remainder after dividing by p). Nothing is rounded.
% The rank modulo p can never be larger than the true rank.
% So if the result is 10 for a 10x10 matrix, the true rank is 10.

  n = size(N,1);
  N = mod(N,p);
  K = zeros(n,n);
  K(:,1) = mod(v,p);
  for k = 2:n
    K(:,k) = mod(N*K(:,k-1), p);
  end

  r = 0;
  for col = 1:n
    pivot = find(K(r+1:n,col) ~= 0, 1);      % first non-zero entry
    if isempty(pivot), continue; end
    pivot = pivot + r;
    r = r + 1;
    K([r pivot],:) = K([pivot r],:);         % swap rows
    [g, inverse] = gcd(K(r,col), p);         % inverse of the pivot modulo p
    K(r,:) = mod(K(r,:)*mod(inverse,p), p);  % pivot becomes 1
    for i = r+1:n
      K(i,:) = mod(K(i,:) - K(i,col)*K(r,:), p);
    end
    if r == n, break; end
  end
end
