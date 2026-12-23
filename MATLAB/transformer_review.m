function results = transformer_review()
% Recalculate design quantities and save an ideal turns-ratio comparison.
% The two OC references describe the same observation.
root = fileparts(fileparts(mfilename('fullpath')));
p = readtable(fullfile(root,'Hardware','design.csv'));
log = readtable(fullfile(root,'Results','reported.csv'));
assert(isequal(string(log.test),["OC_design_context";"OC_test_summary";"SC_test_summary"]));
assert(log.secondary_V(1)==log.secondary_V(2));
assert(all([p.primary_V p.frequency_Hz p.core_cm2 p.primary_turns p.secondary_turns]>0));
assert(round(p.turns_per_V*p.primary_V)==p.primary_turns);
assert(round(p.turns_per_V*p.secondary_V)==p.secondary_turns);
S = p.secondary_V*p.secondary_A;
ratio = p.primary_turns/p.secondary_turns;
B = p.primary_V/(4.44*p.frequency_Hz*p.primary_turns*p.core_cm2*1e-4);
% Conditional equivalent parameters referred to the primary.
Z = log.primary_V(3)/log.primary_A(3);
R = log.input_W(3)/log.primary_A(3)^2;
assert(Z>=R && R>0);
X = sqrt(Z^2-R^2);
loss = log.input_W(2)+log.input_W(3);
results = table(S,S/p.primary_V,ratio,p.primary_V/ratio,B,Z,R,X, ...
    100*(S-loss)/S,100*S/(S+loss), ...
    'VariableNames',{'target_VA','ideal_primary_A','turns_ratio','ideal_secondary_V', ...
    'gross_area_flux_T','SC_Z_ohm','SC_R_ohm','SC_X_ohm','if_140W_in_pct','if_140W_out_pct'});
disp(results)
writetable(results,fullfile(root,'Results','calculated.csv'));
v = [p.primary_V*p.alternate_turns/p.primary_turns,p.primary_V/ratio,log.secondary_V(1)];
fig = figure('Visible','off','Color','w','Position',[50 50 1060 370]);
cleanup = onCleanup(@() close(fig));
ax = axes(fig,'Position',[.26 .19 .70 .64]);
bars = barh(ax,v,.52,'FaceColor','flat','EdgeColor','none');
bars.CData = [.44 .53 .62; .09 .33 .50; .02 .49 .44];
set(ax,'YTick',1:3,'YTickLabel',{'105 turns (alternative)','115 turns (design)','Reported no-load'}, ...
    'YDir','reverse','FontSize',13,'TickLength',[0 0],'XLim',[0 41],'XTick',0:5:40);
ax.XGrid = 'on';
box(ax,'off')
xlabel(ax,'Secondary voltage (V RMS)')
for i=1:3
    text(ax,v(i)+.5,i,sprintf('%.2f V',v(i)),'FontSize',13,'FontWeight','bold');
end
title(ax,{'Turns-ratio check at an assumed 220 V','Two ideal calculations and one historical reading'},'FontSize',15);
exportgraphics(fig,fullfile(root,'Results','voltage-check.png'),'Resolution',145);
end
