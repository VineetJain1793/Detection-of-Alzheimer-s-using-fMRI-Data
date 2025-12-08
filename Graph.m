clc; 
clear all; 
close all;

% Define number of subjects for each group
numAD = 80; 
numNC = 80; 
numMCI = 80;

path = 'C:\Users\soham\OneDrive\Desktop\PJT\Code\';
% Process AD group (80 subjects)
for sub = 1:numAD
    disp(['Processing AD subject ', num2str(sub)]);
    
    if sub < 10
        str = [path,'ROI62\AD\ROI_Subject00', num2str(sub), '_Condition000.mat'];
    else
        str = [path,'ROI62\AD\ROI_Subject0', num2str(sub), '_Condition000.mat'];
    end
    data = importdata(str);
    data = data.data;
    BOLD_time_series = cell2mat(data(4:123));
    ts = detrend(BOLD_time_series);
    [fc1, pfc] = corrcoef(ts);
    
    fc = pfc<0.05;
    
    [Ci,q] = modularity_und(fc);
    mod_AD(sub, :, :) = q;
    eff_AD(sub, :, :) = efficiency_wei(fc);
    beff_AD(sub, :, :) = efficiency_bin(fc);
    asrt_AD(sub, :, :) = assortativity_wei(fc,0);
    btrans_AD(sub, :, :) = transitivity_bu(fc);
end

% Process NC group (80 subjects)
for sub = 1:numNC
    disp(['Processing NC subject ', num2str(sub)]);
    
    if sub < 10
        str2 = [path,'ROI62\NC\ROI_Subject00', num2str(sub), '_Condition000.mat'];
    else
        str2 = [path,'ROI62\NC\ROI_Subject0', num2str(sub), '_Condition000.mat'];
    end
    
    data_nc = importdata(str2);
    data_nc = data_nc.data;
    BOLD_time_series2 = cell2mat(data_nc(4:123));
    ts2 = detrend(BOLD_time_series2);
    [fc1, pfc] = corrcoef(ts2);
    fc_nc = pfc<0.05;

    [Ci,q] = modularity_und(fc_nc);
    mod_NC(sub, :, :) = q;
    eff_NC(sub, :, :) = efficiency_wei(fc_nc);
    beff_NC(sub, :, :) = efficiency_bin(fc_nc);
    asrt_NC(sub, :, :) = assortativity_wei(fc_nc,0);
    btrans_NC(sub, :, :) = transitivity_bu(fc_nc);
end

% Process MCI group (80 subjects)
for sub = 1:numMCI
    disp(['Processing MCI subject ', num2str(sub)]);
    
    if sub < 10
        str3 = [path,'ROI62\MCI\ROI_Subject00', num2str(sub), '_Condition000.mat'];
    else
        str3 = [path,'ROI62\MCI\ROI_Subject0', num2str(sub), '_Condition000.mat'];
    end
    
    data_mci = importdata(str3);
    data_mci = data_mci.data;
    BOLD_time_series3 = cell2mat(data_mci(4:123));
    ts3 = detrend(BOLD_time_series3);
    [fc1, pfc] = corrcoef(ts3);
    fc_mci = pfc<0.05;
    [Ci,q] = modularity_und(fc_mci);
    mod_MCI(sub, :, :) = q;
    eff_MCI(sub, :, :) = efficiency_wei(fc_mci);
    beff_MCI(sub, :, :) = efficiency_bin(fc_mci);
    asrt_MCI(sub, :, :) = assortativity_wei(fc_mci,0);
    btrans_MCI(sub, :, :) = transitivity_bu(fc_mci);
end

%~asrt
asrt_NC = rescale(asrt_NC,0,1);
asrt_MCI = rescale(asrt_MCI,0,1);
asrt_AD = rescale(asrt_AD,0,1);

asrt = [asrt_NC; asrt_MCI; asrt_AD];
grp = [ones(size(asrt_NC)); 2.*ones(size(asrt_MCI)); 3.*ones(size(asrt_AD))];
box_asrt=boxplot(asrt, grp, labels={'NC','MCI','AD'})
set(box_asrt,'linewidth',2);
fontsize(15,"points")
ylabel('Assortativity') 
figure;

[h, pv_ad_nc,ci,stats] = ttest2(asrt_AD, asrt_NC, 'Alpha', 0.05);
[h, pv_mci_nc,ci,stats] = ttest2(asrt_MCI, asrt_NC, 'Alpha', 0.05);
[h, pv_mci_ad,ci,stats] = ttest2(asrt_AD, asrt_MCI, 'Alpha', 0.05);

%~mod
mod_NC = rescale(mod_NC,0,1);
mod_MCI = rescale(mod_MCI,0,1);
mod_AD = rescale(mod_AD,0,1);

mod = [mod_NC; mod_MCI; mod_AD];
grp = [ones(size(mod_NC)); 2.*ones(size(mod_MCI)); 3.*ones(size(mod_AD))];
box_mod=boxplot(mod, grp, labels={'NC','MCI','AD'})
set(box_mod,'linewidth',2);
fontsize(15,"points")
ylabel('Modularity') 
figure;

[h, pv_ad_nc,ci,stats] = ttest2(mod_AD, mod_NC, 'Alpha', 0.05);
[h, pv_mci_nc,ci,stats] = ttest2(mod_MCI, mod_NC, 'Alpha', 0.05);
[h, pv_mci_ad,ci,stats] = ttest2(mod_AD, mod_MCI, 'Alpha', 0.05);

%~beff
beff_NC = rescale(beff_NC,0,1);
beff_MCI = rescale(beff_MCI,0,1);
beff_AD = rescale(beff_AD,0,1);

beff = [beff_NC; beff_MCI; beff_AD];
grp = [ones(size(beff_NC)); 2.*ones(size(beff_MCI)); 3.*ones(size(beff_AD))];
box_beff=boxplot(beff, grp, labels={'NC','MCI','AD'})
set(box_beff,'linewidth',2);
fontsize(15,"points")
ylabel('Efficiency') 
figure;

[h, pv_ad_nc,ci,stats] = ttest2(beff_AD, beff_NC, 'Alpha', 0.05);
[h, pv_mci_nc,ci,stats] = ttest2(beff_MCI, beff_NC, 'Alpha', 0.05);
[h, pv_mci_ad,ci,stats] = ttest2(beff_AD, beff_MCI, 'Alpha', 0.05);

%~trans
btrans_NC = rescale(btrans_NC,0,1);
btrans_MCI = rescale(btrans_MCI,0,1);
btrans_AD = rescale(btrans_AD,0,1);

btrans = [btrans_NC; btrans_MCI; btrans_AD];
grp = [ones(size(btrans_NC)); 2.*ones(size(btrans_MCI)); 3.*ones(size(btrans_AD))];
box_btrans=boxplot(btrans, grp, labels={'NC','MCI','AD'})
set(box_btrans,'linewidth',2);
fontsize(15,"points")
ylabel('Transitivity') 
figure;

[h, pv_ad_nc,ci,stats] = ttest2(btrans_AD, btrans_NC, 'Alpha', 0.05);
[h, pv_mci_nc,ci,stats] = ttest2(btrans_MCI, btrans_NC, 'Alpha', 0.05);
[h, pv_mci_ad,ci,stats] = ttest2(btrans_AD, btrans_MCI, 'Alpha', 0.05);
