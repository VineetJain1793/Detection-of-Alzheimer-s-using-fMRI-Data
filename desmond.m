clc;
clear all;
close all

numAD = 61;
numMCI = 61;
numNC = 61;
path = 'C:\Users\soham\OneDrive\Desktop\PJT\Code\';
window_size = 10;

TDM_eig_AD = zeros(61,(140-window_size),(140-window_size));
% TDM_maha_AD = zeros(61,(140-window_size),(140-window_size));
    
for sub = 1:numAD
    disp(['Processing AD subject ', num2str(sub)]);
    
    if sub < 10
        str = [path, 'ROI62\AD\Corrected_ROI_Subject00', num2str(sub), '_Condition000.mat'];
    else
        str = [path, 'ROI62\AD\Corrected_ROI_Subject0', num2str(sub), '_Condition000.mat'];
    end
    
    data = importdata(str);
    data = data.data;
    BOLD_time_series = cell2mat(data(4:123));
    ts = detrend(BOLD_time_series);
    AD(sub,:) = {sub,ts};
    T_max = 140;
    N = 120;
    
    for i = 1:(140 - window_size) % 135 time slices
        [fc, pval] = corrcoef(ts(i:i+window_size, :));
        [coeff, score, ~] = pca(fc);
        reduced_data = fc*coeff(:, 1:3); % reduced_data is 3 x 120
        stream_fc(i,:,:)=reduced_data; % 135 x 3 x 
        stream_fc_AD(i,:,:)=fc;
    end
    
    TDM_eig = zeros(size(stream_fc,1));
    % TDM_maha = zeros(size(stream_fc,1));

    for i = 1:size(stream_fc,1)
        for j = 1:size(stream_fc,1)
            t1 = squeeze(stream_fc(i,:,:));
            t2 = squeeze(stream_fc(j,:,:));
            TDM_eig(i,j)=subspace(t1,t2);
            % TDM_maha(i,j)=mean(mahal1(t1,t2));
        end
    end
    
    entropy_AD(sub) = entropy(TDM_eig);
    TDM_eig_AD(sub,:,:) = TDM_eig;
    % entropy_maha_AD(sub) = entropy(TDM_maha);
    % TDM_maha_AD(sub,:,:) = TDM_maha;
end

TDM_eig_MCI = zeros(61,(140-window_size),(140-window_size));
% TDM_maha_MCI = zeros(61,(140-window_size),(140-window_size));

for sub = 1:numMCI
    disp(['Processing MCI subject ', num2str(sub)]);
    
    if sub < 10
        str = [path, 'ROI62\MCI\Corrected_ROI_Subject00', num2str(sub), '_Condition000.mat'];
    else
        str = [path, 'ROI62\MCI\Corrected_ROI_Subject0', num2str(sub), '_Condition000.mat'];
    end
    
    data = importdata(str);
    data = data.data;
    BOLD_time_series = cell2mat(data(4:123));
    ts = detrend(BOLD_time_series);
    MCI(sub,:) = {sub,ts};

    T_max = 140;
    N = 120;
    
    for i = 1:(140 - window_size) % 135 time slices
        [fc, pval] = corrcoef(ts(i:i+window_size, :));
        [coeff, score, ~] = pca(fc);
        reduced_data = fc*coeff(:, 1:3); % reduced_data is 3 x 120
        stream_fc(i,:,:)=reduced_data; % 135 x 3 x 120
        stream_fc_MCI(i,:,:)=fc;
    end
    
    TDM_eig = zeros(size(stream_fc,1));
    % TDM_maha = zeros(size(stream_fc,1),size(stream_fc,1),120);
    for i = 1:size(stream_fc,1)
        for j = 1:size(stream_fc,1)
            t1 = squeeze(stream_fc(i,:,:));
            t2 = squeeze(stream_fc(j,:,:));
            TDM_eig(i,j)=subspace(t1,t2);
            % TDM_maha(i,j)=mean(mahal1(t1,t2));
        end
    end
    entropy_MCI(sub) = entropy(TDM_eig);
    TDM_eig_MCI(sub,:,:) = TDM_eig;
    % entropy_maha_MCI(sub) = entropy(TDM_maha);
    % TDM_maha_MCI(sub,:,:) = TDM_maha;
    
end

TDM_eig_NC = zeros(61,(140-window_size),(140-window_size));
% TDM_maha_NC = zeros(61,(140-window_size),(140-window_size));
    
for sub = 1:numNC
    disp(['Processing NC subject ', num2str(sub)]);
    
    if sub < 10
        str = [path, 'ROI62\CN\Corrected_ROI_Subject00', num2str(sub), '_Condition000.mat'];
    else
        str = [path, 'ROI62\CN\Corrected_ROI_Subject0', num2str(sub), '_Condition000.mat'];
    end
    
    data = importdata(str);
    data = data.data;
    BOLD_time_series = cell2mat(data(4:123));
    ts = detrend(BOLD_time_series);
    NC(sub,:) = {sub,ts};

        
    T_max = 140;
    N = 120;
    
    for i = 1:(140 - window_size) % 130 time slices
        [fc, pval] = corrcoef(ts(i:i+window_size, :));
        [coeff, score, ~] = pca(fc);
        reduced_data = fc*coeff(:, 1:3); % reduced_data is 3 x 120
        stream_fc(i,:,:)=reduced_data; % 130 x 3 x 120
        stream_fc_NC(i,:,:)=fc;
    end
    
    TDM_eig = zeros(size(stream_fc,1));
    % TDM_maha = zeros(size(stream_fc,1),size(stream_fc,1),120);
    for i = 1:size(stream_fc,1)
        for j = 1:size(stream_fc,1)
            t1 = squeeze(stream_fc(i,:,:));
            t2 = squeeze(stream_fc(j,:,:));
            TDM_eig(i,j)=subspace(t1,t2);
            % TDM_maha(i,j)=mean(mahal1(t1,t2));
        end
    end
    
    entropy_NC(sub) = entropy(TDM_eig);
    TDM_eig_NC(sub,:,:) = TDM_eig;
    % entropy_maha_NC(sub) = entropy(TDM_maha);
    % TDM_maha_NC(sub,:,:) = TDM_maha;
    

end
save('entropy_AD.mat','entropy_AD');
save('entropy_MCI.mat','entropy_MCI');
save('entropy_NC.mat','entropy_NC');

%~~~~~~~~~~~~~~~~~~~~~~~~~~~NC vs MCI~~~~~~~~~~~~~~~~~~~~~~~~~~~
data = [entropy_NC; entropy_MCI;];
data = data';
arg={'NC','MCI'};
box1 = boxplot(data,'Labels',arg);

set(box1,'linewidth',2);
fontsize(15,"points")

data = [entropy_NC'; entropy_MCI';];
group = [ones(size(entropy_NC))'; 2*ones(size(entropy_MCI))';];

[pval,tbl,stats] = anova1(data, group,'on');

%~~~~~~~~~~~~~~~~~~~~~~~~~~~NC vs AD~~~~~~~~~~~~~~~~~~~~~~~~~~~~
data = [entropy_NC; entropy_AD;];
data = data';
arg={'NC','AD'};
box1 = boxplot(data,'Labels',arg);

set(box1,'linewidth',2);
fontsize(15,"points")

data = [entropy_NC'; entropy_AD'];
group = [ones(size(entropy_NC')); 2*ones(size(entropy_AD'));];

[pval,tbl,stats] = anova1(data, group,'on');

%~~~~~~~~~~~~~~~~~~~~~~~~~~~MCI vs AD~~~~~~~~~~~~~~~~~~~~~~~~~~~
data = [entropy_MCI; entropy_AD;];
data = data';
arg={'MCI','AD'};
box1 = boxplot(data,'Labels',arg);

set(box1,'linewidth',2);
fontsize(15,"points")

data = [entropy_MCI'; entropy_AD'];
group = [ones(size(entropy_MCI')); 2*ones(size(entropy_AD'));];

[pval,tbl,stats] = anova1(data, group,'on');



for t=1:140
    x=TDM_eig_AD(t,:,:);
    x=squeeze(x);
    imagesc(x);
    pause(0.1)
    clf
end
