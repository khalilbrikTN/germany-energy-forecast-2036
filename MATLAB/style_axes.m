function style_axes(ax, titleText, xText, yText)
% STYLE_AXES  Same fonts, grid and colours on every plot.
  hold(ax,'on');
  set(ax,'FontName','Helvetica','FontSize',14,'Box','off','YGrid','on', ...
         'GridColor',[0.80 0.84 0.88],'GridAlpha',1,'LineWidth',0.8, ...
         'XColor',[0.25 0.28 0.33],'YColor',[0.25 0.28 0.33],'TickDir','out');
  title(ax,titleText,'FontSize',17,'FontWeight','bold','Color',[8 43 105]/255);
  xlabel(ax,xText,'FontSize',14);
  ylabel(ax,yText,'FontSize',14);
end
