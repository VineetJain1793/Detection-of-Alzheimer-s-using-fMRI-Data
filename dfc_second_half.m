clc; 
clear all; 
close all;

entropy_AD = importdata('C:\Users\soham\OneDrive\Documents\MATLAB\entropy_AD.mat');
entropy_MCI = importdata('C:\Users\soham\OneDrive\Documents\MATLAB\entropy_MCI.mat');
entropy_NC = importdata('C:\Users\soham\OneDrive\Documents\MATLAB\entropy_NC.mat');

entropy_AD = rescale(entropy_AD,0,1);
entropy_MCI = rescale(entropy_MCI,0,1);
entropy_NC = rescale(entropy_NC,0,1);

[h, pv_ad_nc,ci,stats]  = ttest2(entropy_AD, entropy_NC, 'Alpha', 0.05);
[h, pv_ad_mci,ci,stats] = ttest2(entropy_AD, entropy_MCI, 'Alpha', 0.05);
[h, pv_nc_mci,ci,stats] = ttest2(entropy_NC, entropy_MCI, 'Alpha', 0.05);


ent = [entropy_NC'; entropy_MCI'; entropy_AD'];
grp = [ones(size(entropy_NC))'; 2.*ones(size(entropy_MCI))'; 3.*ones(size(entropy_AD))'];
box_ent=boxplot(ent, grp, labels={'NC','MCI','AD'})
set(box_ent,'linewidth',2);
fontsize(15,"points")
ylabel('Entropy') 
figure;

%~~~~~~~~~~~~~~~~~~~~~~~~~~~NC vs MCI~~~~~~~~~~~~~~~~~~~~~~~~~~~
data = [entropy_NC, entropy_MCI];
group = [ones(size(entropy_NC)), 2*ones(size(entropy_MCI))];
% box1 = boxplot(data, group);
% xticklabels({'NC', 'MCI'});
% title('NC vs MCI');
% ylabel('Entropy');

[pval,tbl,stats] = anova1(data, group,'on');

% set('linewidth',2);
% fontsize(15,"points")
%~~~~~~~~~~~~~~~~~~~~~~~~~~~NC vs AD~~~~~~~~~~~~~~~~~~~~~~~~~~~~
data = [entropy_NC, entropy_AD];
group = [ones(size(entropy_NC)), 2*ones(size(entropy_AD))];
% box1 = boxplot(data, group);
% xticklabels({'NC','AD'});
% title('NC vs AD');
% ylabel('Entropy');

[pval,tbl,stats] = anova1(data, group,'on');

%~~~~~~~~~~~~~~~~~~~~~~~~~~~MCI vs AD~~~~~~~~~~~~~~~~~~~~~~~~~~~
data = [entropy_MCI, entropy_AD];
group = [ones(size(entropy_MCI)), 2*ones(size(entropy_AD))];
% box1 = boxplot(data, group);
% xticklabels({'NC','AD'});
% title('NC vs AD');
% ylabel('Entropy');

[pval,tbl,stats] = anova1(data, group,'on');

