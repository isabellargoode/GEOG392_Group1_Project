
%% Correlation Between Two Raster Datasets
clear; clc; close all;

%% 1. Read in rasters
[fvi, R1] = readgeoraster('fvi_modified.tif');
[impervious, R2] = readgeoraster('FractionalImpervious_GCP.tif');

% Set downsampling factor
downsampleFactor = 10;

% Downsample both rasters
fvi_display = fvi(1:downsampleFactor:end, ...
                  1:downsampleFactor:end);

imp_display = impervious(1:downsampleFactor:end, ...
                         1:downsampleFactor:end);

% Plot rasters side by side
figure('Position', [100 100 1200 500]);

% FVI
subplot(1,2,1);
imagesc(fvi_display);
axis image;
set(gca, 'YDir', 'normal');
colorbar;
caxis([0 1]);
title('Flood Vulnerability Index (FVI)');
xlabel('Column');
ylabel('Row');

% Imperviousness
subplot(1,2,2);
imagesc(imp_display);
axis image;
set(gca, 'YDir', 'normal');
colorbar;
caxis([0 1]);
title('Imperviousness');
xlabel('Column');
ylabel('Row');

colormap(parula);

%% 2. Check raster dimensions
disp(size(fvi))
disp(size(impervious))

if ~isequal(size(fvi), size(impervious))
    error('The rasters must have the same dimensions.');
end

%% 3. Identify valid pixels

% Exclude no data values
fvi(fvi == 0) = NaN;
impervious(impervious == 0) = NaN;

valid = isfinite(fvi) & isfinite(impervious);

% Extract corresponding pixel values
x = impervious(valid);
y = fvi(valid);

%% 4. Randomly sample pixels
rng(42);  % Ensure reproducible sampling

sampleSize = 10000;

% Prevent requesting more samples than available pixels
sampleSize = min(sampleSize, length(x));

idx = randperm(length(x), sampleSize);

x_sample = x(idx);
y_sample = y(idx);

fprintf('Number of sampled pixels: %d\n', sampleSize);

%% 5. Calculate Pearson correlation
[r, p] = corr(x_sample, y_sample, 'Type', 'Pearson');

fprintf('Pearson correlation (r): %.4f\n', r);
fprintf('P-value: %.6g\n', p);

%% 6. Create scatter plot
figure

scatter(x_sample, y_sample, 5, 'filled', ...
    'MarkerFaceAlpha', 0.2, ...
    'MarkerEdgeAlpha', 0.2);


%% 7. Format plot
xlabel('Imperviousness');
ylabel('Flood Vulnerability Index (FVI)');

title('Imperviousness vs. Flood Vulnerability Index');

xlim([0 1]);
ylim([0 1]);

hold off;
