function ax = new_figure(titleText, xText, yText)
% NEW_FIGURE  Open one figure in the common style of the project.
  fig = figure('visible','off','color','w');
  set(fig,'PaperUnits','inches','PaperPosition',[0 0 10 5.6],'PaperSize',[10 5.6]);
  ax = axes('Parent',fig,'Position',[0.095 0.13 0.86 0.74]);
  style_axes(ax, titleText, xText, yText);
end
