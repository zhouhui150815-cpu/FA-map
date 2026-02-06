% Step 1: Read original file
img = imread('0min.tif');
figure('Name','原图 + ROI 热图');
imshow(img, []); hold on;
% Step 2: Read FA strength csv file
roi_data = readmatrix('Results_cell6_FA.csv');
roi_vals = roi_data(:,1);
val_min = floor(min(roi_vals)/10)*10; 
val_max = ceil(max(roi_vals)/10)*10;  
% Normalization
norm_vals = (roi_vals - val_min) / (val_max - val_min + eps);
cmap = jet(256);
% Step 3: Read FA position file: ROI.zip
[rois] = ReadImageJROI('ROIs.zip');
num_roi = min(length(rois), length(roi_vals));
% Step 4: new figure: Color overlaid on FA iamge 
num_roi = length(rois);
figure('Name','FA heatmap','Color','white');
hold on;
axis equal;
set(gca, 'YDir', 'reverse'); 
axis off;
% Go through every ROI assigned with color
for i = 1:num_roi
    R = rois{i};
    if isfield(R, 'mnCoordinates') && ~isempty(R.mnCoordinates)
        xy = R.mnCoordinates;
        patch(xy(:,1), xy(:,2), roi_vals(i), 'EdgeColor','none');
    end
end
% create colormap
colormap(jet);
clim([val_min val_max]);   
c = colorbar;
c.Label.String = 'ROI Value';
% set colormap tick
tickStep = 50;
c.Ticks = val_min:tickStep:val_max;
title('FA strength heatmap(colorbar)');