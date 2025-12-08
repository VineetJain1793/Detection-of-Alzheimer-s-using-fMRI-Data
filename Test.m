clc; 
clear all; 
close all;

% Define number of subjects for each group
numAD = 62; 
numNC = 62; 
numMCI = 62;

% Process AD group (30 subjects)
for sub = 1:numAD
    disp(['Processing AD subject ', num2str(sub)]);
    
    if sub < 10
        str = ['D:\PJT\ROI62\AD\Corrected_ROI_Subject00', num2str(sub), '_Condition000.mat'];
    else
        str = ['D:\PJT\ROI62\AD\Corrected_ROI_Subject0', num2str(sub), '_Condition000.mat'];
    end
    
    data = importdata(str);
    data = data.data;
    BOLD_time_series = cell2mat(data(4:123));
    ts = detrend(BOLD_time_series);
    [fc, ~] = corrcoef(ts);
    fcz = atanh(fc);
    fcz(isinf(fcz)) = 0;
    
    AD(sub, :, :) = fcz;
end

% Process NC group (31 subjects)
for sub = 1:numNC
    disp(['Processing NC subject ', num2str(sub)]);
    
    if sub < 10
        str2 = ['D:\PJT\ROI62\CN\Corrected_ROI_Subject00', num2str(sub), '_Condition000.mat'];
    else
        str2 = ['D:\PJT\ROI62\CN\Corrected_ROI_Subject0', num2str(sub), '_Condition000.mat'];
    end
    
    data_nc = importdata(str2);
    data_nc = data_nc.data;
    BOLD_time_series2 = cell2mat(data_nc(4:123));
    ts2 = detrend(BOLD_time_series2);
    [fc_nc, ~] = corrcoef(ts2);
    fc_ncz = atanh(fc_nc);
    fc_ncz(isinf(fc_ncz)) = 0;
    
    NC(sub, :, :) = fc_ncz;
end

% Process MCI group (13 subjects)
for sub = 1:numMCI
    disp(['Processing MCI subject ', num2str(sub)]);
    
    if sub < 10
        str3 = ['D:\PJT\ROI62\MCI\Corrected_ROI_Subject00', num2str(sub), '_Condition000.mat'];
    else
        str3 = ['D:\PJT\ROI62\MCI\Corrected_ROI_Subject0', num2str(sub), '_Condition000.mat'];
    end
    
    data_mci = importdata(str3);
    data_mci = data_mci.data;
    BOLD_time_series3 = cell2mat(data_mci(4:123));
    ts3 = detrend(BOLD_time_series3);
    [fc_mci, ~] = corrcoef(ts3);
    fc_mciz = atanh(fc_mci);
    fc_mciz(isinf(fc_mciz)) = 0;
    
    MCI(sub, :, :) = fc_mciz;
end
% Calculate p-values for each pair of ROIs using a t-test
fcdis = zeros(120);
p_values = [];

for i = 1:119
    for j = i+1:120
        disad = squeeze(AD(:, i, j));
        disnc = squeeze(NC(:, i, j));
        dismci = squeeze(MCI(:, i, j));
        
        % Perform pairwise t-tests
        [~, pv_ad_nc] = ttest2(disad, disnc, 'Alpha', 0.001);
        [~, pv_ad_mci] = ttest2(disad, dismci, 'Alpha', 0.001);
        [~, pv_nc_mci] = ttest2(disnc, dismci, 'Alpha', 0.001);
        
        % Store minimum p-value in fcdis and collect for FDR correction
        min_pv = min([pv_ad_nc, pv_ad_mci, pv_nc_mci]);
        fcdis(i, j) = min_pv;
        fcdis(j, i) = min_pv;
        p_values = [p_values; pv_ad_nc; pv_ad_mci; pv_nc_mci];
    end
end

% Apply FDR correction
[h, crit_p, adj_ci_cvrg, adj_p] = fdr_bh(p_values, 0.001, 'pdep', 'yes');

% Create logical mask based on FDR-corrected p-values
gh_vector = adj_p < 0.05;

% Initialize 120x120 mask with zeros
gh = zeros(120, 120);

% Fill upper triangle based on gh_vector
index = 1;
for i = 1:119
    for j = i+1:120
        gh(i, j) = gh_vector(index);
        %gh(j, i) = gh_vector(index);  % Symmetrically fill the lower triangle
        index = index + 1;
    end
end

% Visualize the mask
imagesc(gh);

% Element-wise multiply each subject's FC matrix by the mask
for sub = 1:max([numAD, numNC, numMCI])
    if sub <= numAD
        masked_ad(sub,:,:) = squeeze(AD(sub,:,:)) .* gh;
    end
    if sub <= numNC
        masked_nc(sub,:,:) = squeeze(NC(sub,:,:)) .* gh;
    end
    if sub <= numMCI
        masked_mci(sub,:,:) = squeeze(MCI(sub,:,:)) .* gh;
    end
end

% Display example masked data for NC group
squeezed = squeeze(masked_nc(30,:,:));
binnn = squeezed>0
%imagesc(squeeze(masked_nc(30,:,:)));