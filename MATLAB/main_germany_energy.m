%% GERMANY: POPULATION MODEL AND FINAL ENERGY CONSUMPTION
%  Sustainable Systems Modelling, oral project.
%
%  Model:   x(k+1) = A x(k) + B u(k)     population on 1 January
%           E(k)   = C x(k) + D u(k)     final energy of the year (ktoe)
%  k = 0 is 2025. One step is one year.
%  x has 10 states: women in 5 age classes, then men in 5 age classes.
%  u is net migration in people per year.
%
%  How to run: open this folder in MATLAB (or Octave) and run this file.
%  Only base MATLAB functions are used, no toolbox.
%  It reads the folder "data" and writes figures to "../Visualizations"
%  and numbers to "results".

clear; close all; clc;
here = fileparts(mfilename('fullpath'));
if isempty(here), here = pwd; end
figFolder = fullfile(here,'..','Visualizations');
resFolder = fullfile(here,'results');
if ~exist(figFolder,'dir'), mkdir(figFolder); end
if ~exist(resFolder,'dir'), mkdir(resFolder); end

% Colours: the same thing always has the same colour.
blue  = [  0 141 204]/255;     % with migration / baseline
rust  = [180  91  42]/255;     % without migration (natural response)
green = [ 23 132 102]/255;     % 2% efficiency scenario
navy  = [  8  43 105]/255;     % dark text and neutral marks
grey  = [150 160 172]/255;     % reference lines
classNames = {'0-14','15-24','25-49','50-64','65+'};

%% 1. READ THE EUROSTAT DATA
% dlmread(file, separator, 1, 0) skips the header line.
pop    = dlmread(fullfile(here,'data','population.csv'), ',',1,0);
deaths = dlmread(fullfile(here,'data','deaths.csv'),     ',',1,0);
births = dlmread(fullfile(here,'data','births.csv'),     ',',1,0);
immig  = dlmread(fullfile(here,'data','immigration.csv'),',',1,0);
emig   = dlmread(fullfile(here,'data','emigration.csv'), ',',1,0);
energy = dlmread(fullfile(here,'data','energy_per_person.csv'),',',1,0);

popYears = 2015:2025;                       % January counts
X = zeros(10,numel(popYears));
for j = 1:numel(popYears)
  X(:,j) = class_counts(pop, popYears(j));
end
flowYears = 2015:2024;                      % migration during the year
M = zeros(10,numel(flowYears));
for j = 1:numel(flowYears)
  M(:,j) = class_counts(immig,flowYears(j)) - class_counts(emig,flowYears(j));
end
x0 = X(:,popYears == 2025);
fprintf('\n1. DATA\n   Population January 2025: %d\n', sum(x0));
fprintf('   Net migration %d: %9d\n', [flowYears; sum(M)]);

%% 2. CALIBRATION ON 2015-2019
calYears = 2015:2019;
exposure = zeros(10,1);  dead = zeros(10,1);
for y = calYears
  now      = X(:,popYears == y);
  next     = X(:,popYears == y+1);
  exposure = exposure + (now + next)/2;     % person-years lived in the class
  dead     = dead + class_counts(deaths,y);
end
m = dead ./ exposure;                       % death rate
s = exp(-m);                                % probability to survive one year

% Births per woman and per year, in classes 2 (15-24) and 3 (25-49)
inCal = births(:,1) >= 2015 & births(:,1) <= 2019;
ageM  = births(:,2);
f2 = sum(births(inCal & ageM >= 15 & ageM <= 24, 3)) / exposure(2);
f3 = sum(births(inCal & ageM >= 25 & ageM <= 49, 3)) / exposure(3);
allBirths = births(inCal & ageM == 999, :);
r = sum(allBirths(:,4)) / sum(allBirths(:,3));     % share of girls

% Babies live on average half a year before the next 1 January
sb = zeros(1,2);                            % newborn survival: girls, boys
for sex = 1:2
  d0 = 0;  e0pop = 0;
  for y = calYears
    d0    = d0 + deaths(deaths(:,1)==y & deaths(:,2)==0, 2+sex);
    e0pop = e0pop + (pop(pop(:,1)==y   & pop(:,2)==0, 2+sex) + ...
                     pop(pop(:,1)==y+1 & pop(:,2)==0, 2+sex))/2;
  end
  sb(sex) = exp(-0.5*d0/e0pop);
end
fprintf('\n2. CALIBRATION\n   class     women s     men s\n');
for i = 1:5
  fprintf('   %-6s  %.6f   %.6f\n', classNames{i}, s(i), s(5+i));
end
fprintf('   births per woman: 15-24 %.6f, 25-49 %.6f\n', f2, f3);
fprintf('   share of girls %.6f, newborn survival %.6f (girls) %.6f (boys)\n', r, sb);

%% 3. MATRIX A
width = [15 10 25 15];                      % class width in years
p = [1./width 0];                           % share that moves up each year
T = cell(1,2);
for sex = 1:2
  ss = s((1:5) + 5*(sex-1));
  T{sex} = diag(ss .* (1-p')) + diag(ss(1:4) .* p(1:4)', -1);
end
f = [0 f2 f3 0 0];                          % births per woman in each class
L = zeros(5);  L(1,:) = r     * sb(1) * f;  % girls enter women 0-14
H = zeros(5);  H(1,:) = (1-r) * sb(2) * f;  % boys enter men 0-14
A = [T{1}+L, zeros(5); H, T{2}];
fprintf('\n3. MATRIX A\n');  disp(round(A*1e5)/1e5);
fprintf('   Column 3 (women 25-49): stay %.6f, move up %.6f, girls %.6f, boys %.6f, sum %.5f\n', ...
        A(3,3), A(4,3), A(1,3), A(6,3), sum(A(:,3)));

%% 4. INPUT: NET MIGRATION
b = mean(M(:,flowYears >= 2020),2);         % average 2020-2024
u = sum(b);                                 % people per year
B = b/u;                                    % age and sex profile, sums to 1
fprintf('\n4. MIGRATION\n   u = %.1f people per year\n', u);

%% 5. NATURAL AND FORCED RESPONSE
K = 12;                                     % steps: January 2025 to January 2037
jan = 2025 + (0:K);
xNat = zeros(10,K+1);  xNat(:,1) = x0;      % u = 0
xFor = zeros(10,K+1);                       % x(0) = 0
for k = 1:K
  xNat(:,k+1) = A*xNat(:,k);
  xFor(:,k+1) = A*xFor(:,k) + B*u;
end
xTot = xNat + xFor;                         % superposition (linear system)
i36 = find(jan == 2036);
fprintf('\n5. RESPONSES, January 2036 (million)\n');
fprintf('   natural %.4f, forced %.4f, total %.4f\n', ...
        sum(xNat(:,i36))/1e6, sum(xFor(:,i36))/1e6, sum(xTot(:,i36))/1e6);

%% 6. ENERGY OUTPUT
c  = ones(1,10);
e0 = energy(energy(:,1)==2025,2);           % kg oil equivalent per person
C  = e0*c*(eye(10)+A)/2e6;                  % ktoe, uses average of two Januaries
D  = e0*c*B/2e6;
years = 2025 + (0:K-1);
Ebase = (C*xTot(:,1:K) + D*u)/1000;         % Mtoe, constant use per person
Enat  = (C*xNat(:,1:K))/1000;               % Mtoe, no migration
q     = 0.98;                               % 2% less per person every year
Epol  = Ebase .* q.^(0:K-1);
sav   = Ebase - Epol;
ten   = years >= 2027 & years <= 2036;
fprintf('\n6. ENERGY (Mtoe)\n   year  constant  efficiency  saving  no migration\n');
fprintf('   %d   %7.2f   %7.2f   %6.2f   %7.2f\n', ...
        [years(ten); Ebase(ten); Epol(ten); sav(ten); Enat(ten)]);
fprintf('   total  %.2f   %.2f   %.2f  (%.2f%% saved)\n', sum(Ebase(ten)), ...
        sum(Epol(ten)), sum(sav(ten)), 100*sum(sav(ten))/sum(Ebase(ten)));

%% 7. EIGENVALUES AND STABILITY
lambda = eig(A);
[~,order] = sort(abs(lambda),'descend');
lambda = lambda(order);
fprintf('\n7. EIGENVALUES\n');
for i = 1:10
  fprintf('   %.6f %+.6fi   |lambda| = %.6f\n', real(lambda(i)), imag(lambda(i)), abs(lambda(i)));
end
if max(abs(lambda)) < 1
  fprintf('   All inside the unit circle: asymptotically stable.\n');
end
fprintf('   time constant: %.1f years (population), %.1f years (energy, 2%% policy)\n', ...
        -1/log(abs(lambda(1))), -1/log(q*abs(lambda(1))));
pair = lambda(abs(imag(lambda)) > 1e-9);
fprintf('   complex pair: period %.0f years, time constant %.1f years\n', ...
        2*pi/abs(angle(pair(1))), -1/log(abs(pair(1))));
% Daughters per woman over life (below 1 means the population shrinks)
R0 = max(abs(eig(L/(eye(5)-T{1}))));
fprintf('   surviving daughters per girl (R0): %.3f\n', R0);

%% 8. CONSERVATION EXAMPLE
Q = [0.8 0.1; 0.2 0.9];                     % two stores, no losses
h = zeros(2,9);  h(:,1) = [100;0];
for k = 1:8, h(:,k+1) = Q*h(:,k); end
fprintf('\n8. CONSERVATION\n   store: column sums %.1f %.1f, eigenvalues %.1f %.1f, total always %.1f\n', ...
        sum(Q), sort(eig(Q)), sum(h(:,end)));
fprintf('   population: column sums of A from %.4f to %.4f, so not conserved\n', ...
        min(sum(A)), max(sum(A)));

%% 9. TRANSFER FUNCTION AND STEADY STATE
% G(z) = C (zI - A)^-1 B + D.  In discrete time the steady gain is G(1).
G    = @(z) C*((z*eye(10)-A)\B) + D;
gain = G(1);
xEq  = (eye(10)-A)\(B*u);                   % equilibrium for constant u
fprintf('\n9. TRANSFER FUNCTION\n   G(1) = %.4f ktoe per extra person per year\n', gain);
fprintf('   same energy as %.0f people\n', gain*1e6/e0);
fprintf('   equilibrium: %.2f million people, %.2f Mtoe\n', sum(xEq)/1e6, gain*u/1000);

%% 10. REACHABILITY AND OBSERVABILITY
R = zeros(10);  O = zeros(10);
for k = 0:9
  R(:,k+1) = A^k*B;
  O(k+1,:) = C*A^k;
end
% Exact test: A written with 8 decimals as whole numbers, migration as the
% five-year sum (whole people). Scaling does not change the rank.
prime  = 10000019;
Aint   = round(A*1e8);
bint   = round(5*b);
cint   = ones(1,10)*(1e8*eye(10) + Aint);   % c(I+A), proportional to C
exactR = exact_rank(Aint , bint , prime);
exactO = exact_rank(Aint', cint', prime);
fprintf('\n10. STRUCTURE\n   reachability:  numerical rank %d, exact rank %d\n', rank(R), exactR);
fprintf('   observability: numerical rank %d, exact rank %d\n', rank(O), exactO);
fprintf('   det(A) = %.4f, not zero, so A is invertible\n', det(A));
% Two different populations with (almost) the same energy history
[~,~,V] = svd(O);
dx = V(:,end);  dx = 1e6*dx/max(abs(dx));   % largest change = 1 million people
dE = max(abs(O*dx))/1000;                   % largest energy difference, Mtoe
fprintf('   hidden change of up to 1 million people per group changes energy by %.1e Mtoe\n', dE);

%% 11. VALIDATION ON 2020-2024 (not used for calibration)
b1519  = mean(M(:,flowYears <= 2019),2);    % migration known before 2020
testY  = 2020:2024;
errNat = zeros(1,5);  errMig = zeros(1,5);  errTrue = zeros(1,5);
for j = 1:5
  now  = X(:,popYears == testY(j));
  seen = sum(X(:,popYears == testY(j)+1));
  errNat(j)  = sum(A*now) - seen;                             % no migration
  errMig(j)  = sum(A*now + b1519) - seen;                     % 2015-2019 average
  errTrue(j) = sum(A*now + M(:,flowYears==testY(j))) - seen;  % real migration
end
clean = testY+1 ~= 2023;                    % leave out the census step
MAE   = [mean(abs(errNat)) mean(abs(errMig)) mean(abs(errTrue)); ...
         mean(abs(errNat(clean))) mean(abs(errMig(clean))) mean(abs(errTrue(clean)))];
% What births, deaths and migration cannot explain in each year
gap = zeros(1,10);
for j = 1:10
  y = flowYears(j);
  nb = births(births(:,1)==y & births(:,2)==999,3);
  nd = sum(class_counts(deaths,y));
  gap(j) = sum(X(:,j+1)) - sum(X(:,j)) - (nb - nd) - sum(M(:,j));
end
fprintf('\n11. VALIDATION, error in people (prediction minus count)\n');
fprintf('   January %d: no migration %8.0f, average migration %8.0f, real migration %8.0f\n', ...
        [testY+1; errNat; errMig; errTrue]);
fprintf('   mean absolute error, all 5 steps:      %.0f, %.0f, %.0f\n', MAE(1,:));
fprintf('   mean absolute error, without Jan 2023: %.0f, %.0f, %.0f\n', MAE(2,:));
fprintf('   unexplained change in 2022: %.0f people (new census)\n', gap(flowYears==2022));

%% 12. SENSITIVITY OF THE 2036 RESULT
scale = [0 0.5 1 1.5];
Emig  = zeros(1,4);
for j = 1:4
  x = x0;
  for k = 1:11, x = A*x + B*u*scale(j); end           % January 2036
  Emig(j) = (C*x + D*u*scale(j))/1000;
end
rates = [0 0.01 0.02 0.03];
Eeff  = Ebase(years==2036)*(1-rates).^11;
fprintf('\n12. SENSITIVITY, 2036 energy (Mtoe)\n');
fprintf('   migration x %.1f: %.2f\n', [scale; Emig]);
fprintf('   reduction %.0f%%: %.2f\n', [100*rates; Eeff]);

%% 13. SUSTAINABILITY INDICATOR
% German Energy Efficiency Act, section 4: final energy at most 1867 TWh in 2030.
TWh       = 11.63;                          % 1 Mtoe = 11.63 TWh
target    = 1867;
E2030     = [Ebase(years==2030) Epol(years==2030)]*TWh;
needed    = 1 - (target/E2030(1))^(1/5);    % yearly cut needed 2025-2030
fprintf('\n13. SUSTAINABILITY\n   2030: constant %.0f TWh, 2%% scenario %.0f TWh, legal limit %d TWh\n', E2030, target);
fprintf('   cut needed to reach the limit: %.2f%% per person per year\n', 100*needed);
i18 = energy(:,1)==2018;
past = 1-(e0/energy(i18,2))^(1/7);
fprintf('   observed cut 2018-2025: %.2f%% per year\n', 100*past);

%% 14. SAVE NUMBERS
fid = fopen(fullfile(resFolder,'forecast.csv'),'w');
fprintf(fid,'year,pop_jan_natural,pop_jan_with_migration,energy_natural_mtoe,energy_constant_mtoe,energy_efficiency_mtoe,saving_mtoe\n');
fprintf(fid,'%d,%.1f,%.1f,%.6f,%.6f,%.6f,%.6f\n', ...
        [years; sum(xNat(:,1:K)); sum(xTot(:,1:K)); Enat; Ebase; Epol; sav]);
fclose(fid);
dlmwrite(fullfile(resFolder,'matrix_A.csv'), A, 'delimiter',',','precision','%.12f');
fid = fopen(fullfile(resFolder,'key_numbers.csv'),'w');
fprintf(fid,'name,value\n');
names  = {'lambda_max','pair_abs','u','gain_ktoe','x_eq_million','E_eq_mtoe','rank_R_num','rank_O_num','rank_R_exact','rank_O_exact', ...
          'mae_nat','mae_mig','mae_nat_clean','mae_mig_clean','mae_true_clean','E36_mig0','E36_mig05','E36_mig15','E36_1pct','E36_3pct','E2030_const_TWh','E2030_pol_TWh','R0','gap2022'};
values = [abs(lambda(1)) abs(pair(1)) u gain sum(xEq)/1e6 gain*u/1000 rank(R) rank(O) exactR exactO ...
          MAE(1,1) MAE(1,2) MAE(2,1) MAE(2,2) MAE(2,3) Emig(1) Emig(2) Emig(4) Eeff(2) Eeff(4) E2030 R0 gap(flowYears==2022)];
for j = 1:numel(values), fprintf(fid,'%s,%.8f\n', names{j}, values(j)); end
fclose(fid);

%% 15. FIGURES
make_figures;
fprintf('\nDone.\n');
