% MAKE_FIGURES  All figures. Called by main_germany_energy.m (uses its results).
fprintf('\n15. FIGURES\n');
cal = 2027:2036;                                 % forecast years
two = {'With migration (669,367 a year)','Without migration'};

% 01 starting population
ax = new_figure('Starting point: 83.6 million people, January 2025','Age class','Million people');
hb = bar(ax, 1:5, [x0(1:5) x0(6:10)]/1e6, 0.8);
set(hb(1),'FaceColor',blue,'EdgeColor','w'); set(hb(2),'FaceColor',navy,'EdgeColor','w');
set(ax,'XTick',1:5,'XTickLabel',classNames,'XLim',[0.4 5.6],'YLim',[0 16]);
for i = 1:5
  text(i-0.15, x0(i)/1e6+0.4,   sprintf('%.1f',x0(i)/1e6),  'HorizontalAlignment','center','FontSize',13);
  text(i+0.15, x0(5+i)/1e6+0.4, sprintf('%.1f',x0(5+i)/1e6),'HorizontalAlignment','center','FontSize',13);
end
legend(hb,{'Women','Men'},'Location','northwest'); legend('boxoff');
save_figure(figFolder,'01_starting_population');

% 02 matrix A as a map
ax = new_figure('Matrix A: where the people of each class go in one year','Class this year','Class next year');
lab = {'F1','F2','F3','F4','F5','M1','M2','M3','M4','M5'};
for i = 1:10
  for j = 1:10
    v = A(i,j);
    if v == 0, shade = [0.965 0.972 0.98];
    else, shade = [1 1 1] - v^0.5*([1 1 1]-blue)*0.9; end
    rectangle('Position',[j-0.5 i-0.5 1 1],'FaceColor',shade,'EdgeColor','w');
    if v > 0
      ink = navy; if v > 0.5, ink = [0 0 0]; end
      text(j,i,sprintf('%.3f',v),'HorizontalAlignment','center','FontSize',12,'Color',ink);
    end
  end
end
plot(ax,[5.5 5.5],[0.5 10.5],'-','Color',navy,'LineWidth',1.5);
plot(ax,[0.5 10.5],[5.5 5.5],'-','Color',navy,'LineWidth',1.5);
set(ax,'YDir','reverse','XTick',1:10,'XTickLabel',lab,'YTick',1:10,'YTickLabel',lab, ...
       'XLim',[0.5 10.5],'YLim',[0.5 10.5],'YGrid','off');
save_figure(figFolder,'02_matrix_A');

% 03 natural response
ax = new_figure('Without migration, the population falls','1 January','Million people');
plot(ax,jan,sum(xNat)/1e6,'-o','Color',rust,'LineWidth',2.5,'MarkerFaceColor',rust,'MarkerSize',6);
set(ax,'XLim',[2024.5 2037.8],'YLim',[78 85],'XTick',2025:2:2037);
text(2025.1,84.1,'83.58 (2025)','FontSize',14);
text(2036,80.75,sprintf('%.2f (2036)',sum(xNat(:,i36))/1e6),'FontSize',14,'HorizontalAlignment','center');
save_figure(figFolder,'03_natural_response');

% 04 eigenvalues in the complex plane, with zoom
new_figure('','',''); delete(gca);
a1 = axes('Position',[0.07 0.13 0.40 0.72]); style_axes(a1,'All ten are inside the unit circle','Real part','Imaginary part');
t = linspace(0,2*pi,300); plot(a1,cos(t),sin(t),'-','Color',navy,'LineWidth',1.5);
plot(a1,real(lambda),imag(lambda),'o','Color','w','MarkerFaceColor',blue,'MarkerSize',8);
plot(a1,[0.86 1.02 1.02 0.86 0.86],[-0.09 -0.09 0.09 0.09 -0.09],'-','Color',rust,'LineWidth',1.5);
axis(a1,'equal'); set(a1,'XLim',[-1.15 1.15],'YLim',[-1.15 1.15],'XTick',-1:0.5:1,'YTick',-1:0.5:1);
a2 = axes('Position',[0.57 0.13 0.40 0.72]); style_axes(a2,'Zoom near 1','Real part','Imaginary part');
tt = linspace(-0.12,0.12,100); plot(a2,cos(tt),sin(tt),'-','Color',navy,'LineWidth',1.5);
plot(a2,real(lambda),imag(lambda),'o','Color','w','MarkerFaceColor',blue,'MarkerSize',10);
set(a2,'XLim',[0.88 1.015],'YLim',[-0.08 0.08],'XTick',0.88:0.04:1.0,'YTick',-0.08:0.04:0.08);
text(real(lambda(1))-0.001,0.011,'0.9936','FontSize',14,'HorizontalAlignment','center');
text(0.903,0.050,'0.899 \pm 0.036i','FontSize',14);
text(0.999,-0.068,'unit circle','FontSize',13,'HorizontalAlignment','right','Color',navy);
save_figure(figFolder,'04_eigenvalues');

% 05 dominant mode
ax = new_figure('The slowest mode: population and energy','Years','Size of the mode (starts at 1)');
yy = 0:200;
plot(ax,yy,abs(lambda(1)).^yy,'-','Color',blue,'LineWidth',2.5);
plot(ax,yy,(q*abs(lambda(1))).^yy,'-','Color',green,'LineWidth',2.5);
plot(ax,[0 200],exp(-1)*[1 1],'--','Color',grey,'LineWidth',1.5);
tc = [-1/log(abs(lambda(1))) -1/log(q*abs(lambda(1)))];
plot(ax,tc(1),exp(-1),'o','Color','w','MarkerFaceColor',blue,'MarkerSize',10);
plot(ax,tc(2),exp(-1),'o','Color','w','MarkerFaceColor',green,'MarkerSize',10);
text(tc(1),0.43,'155 years','FontSize',14,'HorizontalAlignment','center');
text(tc(2)+3,0.43,'37.5 years','FontSize',14);
text(198,0.40,'37%','FontSize',13,'HorizontalAlignment','right','Color',[0.35 0.4 0.45]);
text(70,0.72,'Population: 0.9936^k','FontSize',14);
text(75,0.20,'Energy with 2% policy: 0.9737^k','FontSize',14);
set(ax,'XLim',[0 200],'YLim',[0 1.02]);
save_figure(figFolder,'05_dominant_mode');

% 06 conservation example
ax = new_figure('Conservation example: the total never changes','Step','Energy (kWh)');
g1 = plot(ax,0:8,h(1,:),'-o','Color',blue,'LineWidth',2.5,'MarkerFaceColor',blue);
g2 = plot(ax,0:8,h(2,:),'-o','Color',green,'LineWidth',2.5,'MarkerFaceColor',green);
g3 = plot(ax,0:8,sum(h),'-','Color',navy,'LineWidth',2.5);
set(ax,'XLim',[0 8.3],'YLim',[0 112],'XTick',0:8);
legend([g3 g1 g2],{'Total','Store 1','Store 2'},'Location','east'); legend('boxoff');
save_figure(figFolder,'06_conservation_example');

% 07 column sums of A
ax = new_figure('Population is not conserved: column sums of A are not 1','Class this year','Column sum');
cs = sum(A);
plot(ax,[0.4 10.6],[1 1],'-','Color',navy,'LineWidth',1.5);
for j = 1:10
  plot(ax,[j j],[1 cs(j)],'-','Color',blue,'LineWidth',3);
  plot(ax,j,cs(j),'o','Color','w','MarkerFaceColor',blue,'MarkerSize',12);
  up = 0.007; if cs(j) < 1, up = -0.007; end
  text(j,cs(j)+up,sprintf('%.3f',cs(j)),'HorizontalAlignment','center','FontSize',13);
end
text(8.2,1.035,'above 1: births','FontSize',14); text(8.2,1.025,'below 1: deaths','FontSize',14);
set(ax,'XLim',[0.4 10.6],'YLim',[0.93 1.07],'XTick',1:10,'XTickLabel',lab);
save_figure(figFolder,'07_column_sums');

% 08 migration by year
ax = new_figure('Net migration changes a lot from year to year','Year','Thousand people');
bar(ax,flowYears,sum(M)/1000,0.65,'FaceColor',blue,'EdgeColor','w');
plot(ax,[2019.5 2024.5],u/1000*[1 1],'-','Color',navy,'LineWidth',2.5);
for j = 1:10
  text(flowYears(j),sum(M(:,j))/1000+45,sprintf('%.0f',sum(M(:,j))/1000),'HorizontalAlignment','center','FontSize',13);
end
text(2019.5,u/1000+75,'mean 669 (our input)','FontSize',14,'HorizontalAlignment','left');
set(ax,'XLim',[2014.4 2024.6],'XTick',flowYears,'YLim',[0 1700]);
save_figure(figFolder,'08_migration_by_year');

% 09 migration profile
ax = new_figure('Who migrates: average net flow 2020-2024','Age class','Thousand people per year');
hb = bar(ax,1:5,[b(1:5) b(6:10)]/1000,0.8);
set(hb(1),'FaceColor',blue,'EdgeColor','w'); set(hb(2),'FaceColor',navy,'EdgeColor','w');
for i = 1:5
  text(i-0.15,max(b(i),0)/1000+5,  sprintf('%.0f',b(i)/1000),  'HorizontalAlignment','center','FontSize',13);
  text(i+0.15,max(b(5+i),0)/1000+5,sprintf('%.0f',b(5+i)/1000),'HorizontalAlignment','center','FontSize',13);
end
set(ax,'XTick',1:5,'XTickLabel',classNames,'XLim',[0.4 5.6],'YLim',[-10 185]);
legend(hb,{'Women','Men'},'Location','northeast'); legend('boxoff');
save_figure(figFolder,'09_migration_profile');

% 10 natural and total response
ax = new_figure('Migration turns the decline into growth','1 January','Million people');
g1 = plot(ax,jan,sum(xTot)/1e6,'-o','Color',blue,'LineWidth',2.5,'MarkerFaceColor',blue,'MarkerSize',6);
g2 = plot(ax,jan,sum(xNat)/1e6,'-o','Color',rust,'LineWidth',2.5,'MarkerFaceColor',rust,'MarkerSize',6);
plot(ax,[2036 2036],[sum(xNat(:,i36)) sum(xTot(:,i36))]/1e6,'--','Color',navy,'LineWidth',1.5);
text(2035.8,84.2,sprintf('forced response\n%.2f million',sum(xFor(:,i36))/1e6),'FontSize',14,'HorizontalAlignment','right');
set(ax,'XLim',[2024.5 2037.5],'YLim',[78 90],'XTick',2025:2:2037);
legend([g1 g2],two,'Location','northwest'); legend('boxoff');
save_figure(figFolder,'10_forced_response');

% 11 age structure
ax = new_figure('With migration, the 65+ group still grows fastest','1 January','Million people');
cls = xTot(1:5,:) + xTot(6:10,:);
hold(ax,'on');
for i = 1:5
  lw = 2;
  if i == 5, cc = rust; lw = 3; else, cc = navy*(0.4+0.15*i)+[1 1 1]*(0.6-0.15*i)*0.75; end
  plot(ax,jan,cls(i,:)/1e6,'-','Color',cc,'LineWidth',lw);
  text(2037.2,cls(i,end)/1e6,sprintf('%s: %.1f',classNames{i},cls(i,end)/1e6),'FontSize',13);
end
set(ax,'XLim',[2025 2039.6],'YLim',[0 30],'XTick',2025:2:2037);
save_figure(figFolder,'11_age_structure');

% 12 validation errors
ax = new_figure('Test on 2020-2024: January 2023 crosses the new census','1 January','Error (thousand people)');
patch([2022.6 2023.4 2023.4 2022.6],[-640 -640 640 640],[0.93 0.94 0.96],'EdgeColor','none');
plot(ax,[2020.5 2025.5],[0 0],'-','Color',navy,'LineWidth',1);
g1 = plot(ax,testY+1,errMig/1000,'o','Color','w','MarkerFaceColor',blue,'MarkerSize',13);
g2 = plot(ax,testY+1,errNat/1000,'s','Color','w','MarkerFaceColor',rust,'MarkerSize',13);
for j = 1:5
  text(testY(j)+1.1,errMig(j)/1000,sprintf('%+.0f',errMig(j)/1000),'FontSize',13);
  text(testY(j)+1.1,errNat(j)/1000,sprintf('%+.0f',errNat(j)/1000),'FontSize',13);
end
text(2023,-600,'census break','FontSize',13,'HorizontalAlignment','center');
set(ax,'XLim',[2020.5 2025.6],'YLim',[-640 640],'XTick',2021:2025);
legend([g1 g2],{'With average migration 2015-2019','Without migration'},'Location','southwest'); legend('boxoff');
save_figure(figFolder,'12_validation_errors');

% 13 mean absolute error, two ways
ax = new_figure('Without the census step, migration improves the model','','Mean absolute error (thousand people)');
hb = bar(ax,1:2,MAE(:,1:2)/1000,0.7);
set(hb(1),'FaceColor',rust,'EdgeColor','w'); set(hb(2),'FaceColor',blue,'EdgeColor','w');
for i = 1:2
  text(i-0.14,MAE(i,1)/1000+10,sprintf('%.0f',MAE(i,1)/1000),'HorizontalAlignment','center','FontSize',15);
  text(i+0.14,MAE(i,2)/1000+10,sprintf('%.0f',MAE(i,2)/1000),'HorizontalAlignment','center','FontSize',15);
end
set(ax,'XTick',1:2,'XTickLabel',{'All 5 steps','Without January 2023'},'XLim',[0.5 2.5],'YLim',[0 420]);
legend(hb,{'Without migration','With average migration'},'Location','northeast'); legend('boxoff');
save_figure(figFolder,'13_validation_mae');

% 14 census gap
ax = new_figure('Births, deaths and migration cannot explain 2022','Year','Unexplained change (thousand people)');
bar(ax,flowYears,gap/1000,0.65,'FaceColor',grey,'EdgeColor','w');
bar(ax,2022,gap(flowYears==2022)/1000,0.65,'FaceColor',rust,'EdgeColor','w');
for j = 1:10
  if gap(j) < 0, yt = gap(j)/1000-50; else, yt = gap(j)/1000+50; end
  text(flowYears(j),yt,sprintf('%.0f',gap(j)/1000),'HorizontalAlignment','center','FontSize',13);
end
text(2021.5,-1000,'New census: about 1.4 million fewer people','FontSize',14,'HorizontalAlignment','right');
plot(ax,[2014.4 2024.6],[0 0],'-','Color',navy,'LineWidth',1);
set(ax,'XLim',[2014.4 2024.6],'XTick',flowYears,'YLim',[-1500 250]);
save_figure(figFolder,'14_census_gap');

% 15 energy at constant use
ax = new_figure('At constant use per person, energy follows population','Year','Final energy (Mtoe)');
g1 = plot(ax,cal,Ebase(ten),'-o','Color',blue,'LineWidth',2.5,'MarkerFaceColor',blue,'MarkerSize',6);
g2 = plot(ax,cal,Enat(ten),'-o','Color',rust,'LineWidth',2.5,'MarkerFaceColor',rust,'MarkerSize',6);
text(2036,187.6,sprintf('%.1f',Ebase(years==2036)),'FontSize',14,'HorizontalAlignment','center');
text(2036,166.9,sprintf('%.1f',Enat(years==2036)),'FontSize',14,'HorizontalAlignment','center');
set(ax,'XLim',[2026.6 2036.6],'YLim',[160 195],'XTick',cal);
legend([g1 g2],two,'Location','northwest'); legend('boxoff');
save_figure(figFolder,'15_energy_constant_use');

% 16 energy per person, history and scenario
ax = new_figure('A 2% yearly cut continues the trend since 2018','Year','kg of oil equivalent per person');
g1 = plot(ax,energy(:,1),energy(:,2),'-o','Color',navy,'LineWidth',2.5,'MarkerFaceColor',navy,'MarkerSize',6);
g2 = plot(ax,2025:2036,e0*ones(1,12),'-','Color',blue,'LineWidth',2.5);
g3 = plot(ax,2025:2036,e0*q.^(0:11),'-','Color',green,'LineWidth',2.5);
text(2036,e0*q^11-110,sprintf('%.0f',e0*q^11),'FontSize',14,'HorizontalAlignment','center');
text(2036,e0+80,sprintf('%.0f',e0),'FontSize',14,'HorizontalAlignment','center');
set(ax,'XLim',[2009.5 2037],'YLim',[0 2900],'XTick',2010:4:2036);
legend([g1 g2 g3],{'Eurostat data','Constant use','2% less each year'},'Location','southwest'); legend('boxoff');
save_figure(figFolder,'16_energy_per_person');

% 17 efficiency scenario
ax = new_figure(sprintf('A 2%% yearly cut saves %.0f Mtoe in ten years',sum(sav(ten))),'Year','Final energy (Mtoe)');
patch([cal fliplr(cal)],[Ebase(ten) fliplr(Epol(ten))],[0.89 0.95 0.93],'EdgeColor','none');
g1 = plot(ax,cal,Ebase(ten),'-o','Color',blue,'LineWidth',2.5,'MarkerFaceColor',blue,'MarkerSize',6);
g2 = plot(ax,cal,Epol(ten),'-o','Color',green,'LineWidth',2.5,'MarkerFaceColor',green,'MarkerSize',6);
text(2036,189,sprintf('%.1f',Ebase(years==2036)),'FontSize',14,'HorizontalAlignment','center');
text(2036,146,sprintf('%.1f',Epol(years==2036)),'FontSize',14,'HorizontalAlignment','center');
text(2034.3,172,sprintf('%.1f%% saved',100*sum(sav(ten))/sum(Ebase(ten))),'FontSize',15,'HorizontalAlignment','center');
set(ax,'XLim',[2026.6 2036.6],'YLim',[135 200],'XTick',cal);
legend([g1 g2],{'Constant use','2% less each year'},'Location','northwest'); legend('boxoff');
save_figure(figFolder,'17_efficiency_scenario');

% 18 saving per year
ax = new_figure('The yearly saving grows over time','Year','Energy saved (Mtoe)');
bar(ax,cal,sav(ten),0.65,'FaceColor',green,'EdgeColor','w');
st = sav(ten);
for j = 1:10, text(cal(j),st(j)+1.1,sprintf('%.1f',st(j)),'HorizontalAlignment','center','FontSize',13); end
set(ax,'XLim',[2026.4 2036.6],'XTick',cal,'YLim',[0 42]);
save_figure(figFolder,'18_saving_per_year');

% 19 sensitivity, bars from zero
new_figure('','',''); delete(gca);
a1 = axes('Position',[0.08 0.14 0.40 0.70]); style_axes(a1,'Change the migration','Share of the baseline input','Final energy 2036 (Mtoe)');
bar(a1,1:4,Emig,0.6,'FaceColor',blue,'EdgeColor','w');
set(a1,'XTick',1:4,'XTickLabel',{'0x','0.5x','1x','1.5x'},'XLim',[0.4 4.6],'YLim',[0 220]);
for j = 1:4, text(j,Emig(j)+7,sprintf('%.1f',Emig(j)),'HorizontalAlignment','center','FontSize',14); end
a2 = axes('Position',[0.57 0.14 0.40 0.70]); style_axes(a2,'Change the efficiency','Yearly cut per person','');
bar(a2,1:4,Eeff,0.6,'FaceColor',green,'EdgeColor','w');
set(a2,'XTick',1:4,'XTickLabel',{'0%','1%','2%','3%'},'XLim',[0.4 4.6],'YLim',[0 220]);
for j = 1:4, text(j,Eeff(j)+7,sprintf('%.1f',Eeff(j)),'HorizontalAlignment','center','FontSize',14); end
save_figure(figFolder,'19_sensitivity');

% 20 singular values
ax = new_figure('Why the computer finds rank 8 and not 10','Singular value number','Size, relative to the largest');
sR = svd(R); sO = svd(O);
g1 = semilogy(ax,1:10,sR/sR(1),'o','Color','w','MarkerFaceColor',blue,'MarkerSize',12);
g2 = semilogy(ax,1:10,sO/sO(1),'s','Color','w','MarkerFaceColor',rust,'MarkerSize',12);
g3 = semilogy(ax,[0.5 10.5],10*eps*[1 1],'--','Color',navy,'LineWidth',1.5);
text(1,1e-16,'below this line the computer sees zero','FontSize',14);
set(ax,'YScale','log','XLim',[0.5 10.5],'XTick',1:10,'YLim',[1e-19 10],'YTick',10.^(-18:3:0));
legend([g1 g2],{'Reachability','Observability'},'Location','northeast'); legend('boxoff');
save_figure(figFolder,'20_singular_values');

% 21 two populations, same energy
new_figure('','',''); delete(gca);
a1 = axes('Position',[0.08 0.14 0.40 0.70]); style_axes(a1,'Two different populations ...','Class','Million people');
hb = bar(a1,1:10,[x0 x0+dx]/1e6,0.8);
set(hb(1),'FaceColor',navy,'EdgeColor','w'); set(hb(2),'FaceColor',rust,'EdgeColor','w');
set(a1,'XTick',1:10,'XTickLabel',lab,'XLim',[0.3 10.7],'YLim',[0 18],'FontSize',12);
legend(hb,{'Real 2025','Changed'},'Location','northeast'); legend('boxoff');
a2 = axes('Position',[0.57 0.14 0.40 0.70]); style_axes(a2,'... give the same energy','Year','Final energy, no migration (Mtoe)');
En1 = O*x0/1000; En2 = O*(x0+dx)/1000;
plot(a2,2025:2034,En1,'-','Color',navy,'LineWidth',6);
plot(a2,2025:2034,En2,'--','Color',rust,'LineWidth',2.5);
set(a2,'XLim',[2025 2034],'YLim',[160 185],'XTick',2025:3:2034);
save_figure(figFolder,'21_same_energy');

% 22 long run and equilibrium
ax = new_figure('With constant migration: equilibrium after centuries','Year','Million people');
N = 1000; P = zeros(1,N+1); x = x0; P(1) = sum(x);
for k = 1:N, x = A*x + B*u; P(k+1) = sum(x); end
patch([2027 2036 2036 2027],[0 0 200 200],[0.88 0.93 0.97],'EdgeColor','none');
plot(ax,2025+(0:N),P/1e6,'-','Color',blue,'LineWidth',2.5);
plot(ax,[2025 3025],sum(xEq)/1e6*[1 1],'--','Color',navy,'LineWidth',1.5);
text(3010,sum(xEq)/1e6+7,sprintf('equilibrium %.1f million',sum(xEq)/1e6),'FontSize',14,'HorizontalAlignment','right');
text(2050,30,'our forecast: 2027 to 2036','FontSize',14);
text(3010,110,'Mathematical result, not a prediction','FontSize',14,'HorizontalAlignment','right');
set(ax,'XLim',[2025 3025],'YLim',[0 200],'XTick',2025:200:3025);
save_figure(figFolder,'22_equilibrium');

% 23 sustainability: legal limit for 2030
ax = new_figure('Sustainability check: the 2030 limit in German law','Year','Final energy (TWh)');
plot(ax,2030,target,'d','Color','w','MarkerFaceColor',rust,'MarkerSize',16);
g1 = plot(ax,cal,Ebase(ten)*TWh,'-','Color',blue,'LineWidth',2.5);
g2 = plot(ax,cal,Epol(ten)*TWh,'-','Color',green,'LineWidth',2.5);
plot(ax,[2030 2030],[target E2030(1)],':','Color',navy,'LineWidth',1.5);
text(2029.8,target-45,'limit 2030: 1,867 TWh','FontSize',14,'HorizontalAlignment','right');
text(2030.15,E2030(1)+35,sprintf('%.0f',E2030(1)),'FontSize',14);
text(2030.15,E2030(2)+35,sprintf('%.0f',E2030(2)),'FontSize',14);
set(ax,'XLim',[2026.6 2036.6],'YLim',[1600 2350],'XTick',cal);
legend([g1 g2],{'Constant use','2% less each year'},'Location','northwest'); legend('boxoff');
save_figure(figFolder,'23_sustainability_2030_limit');
