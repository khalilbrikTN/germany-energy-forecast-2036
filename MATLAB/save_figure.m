function save_figure(folder, name)
% SAVE_FIGURE  Save the current figure as a PNG (about 2000 x 1120 pixels).
  print(gcf, fullfile(folder,[name '.png']), '-dpng', '-r200');
  close(gcf);
  fprintf('   saved %s.png\n', name);
end
