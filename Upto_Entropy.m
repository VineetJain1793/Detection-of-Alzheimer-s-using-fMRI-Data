clc;
clear all;
close all

numAD = 61;
numMCI = 61;
numNC = 61;

window_size = 10;

TDM_eig_AD = zeros(61,(140-window_size),(140-window_size));
    
for sub = 1:numAD
    disp(['Processing AD subject ', num2str(sub)]);
    
    if sub < 10
        str = ['C:\Users\soham\OneDrive\Desktop\PJT\Code\ROI62\AD\Corrected_ROI_Subject00', num2str(sub), '_Condition000.mat'];
    else
        str = ['C:\Users\soham\OneDrive\Desktop\PJT\Code\ROI62\AD\Corrected_ROI_Subject0', num2str(sub), '_Condition000.mat'];
    end
    
    data = importdata(str);
    data = data.data;
    BOLD_time_series = cell2mat(data(4:123));
    ts = detrend(BOLD_time_series);
    AD(sub,:) = {sub,ts};

        
    T_max = 140;
    N = 120;
    
    for i = 1:(140 - window_size) % 135 time slices
        [fc, pval] = corrcoef(BOLD_time_series(i:i+window_size, :));
        [coeff, score, ~] = pca(fc);
        reduced_data = fc*coeff(:, 1:3); % reduced_data is 3 x 120
        stream_fc(i,:,:)=reduced_data; % 135 x 3 x 120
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
    
    % figure
    % imagesc(TDM_eig)
    % set(gca,'ydir','normal')
    % colormap(hot)
    % colorbar
    
    % figure
    % imagesc(TDM_maha)
    % set(gca,'ydir','normal')
    % colormap(flipud(hot))
    % colorbar
    entropy_AD(sub) = entropy(TDM_eig);
    TDM_eig_AD(sub,:,:) = TDM_eig;
    

end


TDM_eig_MCI = zeros(61,(140-window_size),(140-window_size));
    
for sub = 1:numAD
    disp(['Processing MCI subject ', num2str(sub)]);
    
    if sub < 10
        str = ['C:\Users\soham\OneDrive\Desktop\PJT\Code\ROI62\MCI\Corrected_ROI_Subject00', num2str(sub), '_Condition000.mat'];
    else
        str = ['C:\Users\soham\OneDrive\Desktop\PJT\Code\ROI62\MCI\Corrected_ROI_Subject0', num2str(sub), '_Condition000.mat'];
    end
    
    data = importdata(str);
    data = data.data;
    BOLD_time_series = cell2mat(data(4:123));
    a = num2cell(BOLD_time_series);
    AD(sub,:) = {sub,BOLD_time_series};

        
    T_max = 140;
    N = 120;
    
    for i = 1:(140 - window_size) % 135 time slices
        [fc, pval] = corrcoef(BOLD_time_series(i:i+window_size, :));
        [coeff, score, ~] = pca(fc);
        reduced_data = fc*coeff(:, 1:3); % reduced_data is 3 x 120
        stream_fc(i,:,:)=reduced_data; % 135 x 3 x 120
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
    
    % figure
    % imagesc(TDM_eig)
    % set(gca,'ydir','normal')
    % colormap(hot)
    % colorbar
    
    % figure
    % imagesc(TDM_maha)
    % set(gca,'ydir','normal')
    % colormap(flipud(hot))
    % colorbar
    entropy_MCI(sub) = entropy(TDM_eig);
    TDM_eig_MCI(sub,:,:) = TDM_eig;
end



TDM_eig_NC = zeros(61,(140-window_size),(140-window_size));
    
for sub = 1:numAD
    disp(['Processing NC subject ', num2str(sub)]);
    
    if sub < 10
        str = ['C:\Users\soham\OneDrive\Desktop\PJT\Code\ROI62\CN\Corrected_ROI_Subject00', num2str(sub), '_Condition000.mat'];
    else
        str = ['C:\Users\soham\OneDrive\Desktop\PJT\Code\ROI62\CN\Corrected_ROI_Subject0', num2str(sub), '_Condition000.mat'];
    end
    
    data = importdata(str);
    data = data.data;
    BOLD_time_series = cell2mat(data(4:123));
    a = num2cell(BOLD_time_series);
    AD(sub,:) = {sub,BOLD_time_series};

        
    T_max = 140;
    N = 120;
    
    for i = 1:(140 - window_size) % 135 time slices
        [fc, pval] = corrcoef(BOLD_time_series(i:i+window_size, :));
        [coeff, score, ~] = pca(fc);
        reduced_data = fc*coeff(:, 1:3); % reduced_data is 3 x 120
        stream_fc(i,:,:)=reduced_data; % 135 x 3 x 120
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
    
    % figure
    % imagesc(TDM_eig)
    % set(gca,'ydir','normal')
    % colormap(hot)
    % colorbar
    
    % figure
    % imagesc(TDM_maha)
    % set(gca,'ydir','normal')
    % colormap(flipud(hot))
    % colorbar
    entropy_NC(sub) = entropy(TDM_eig);
    TDM_eig_NC(sub,:,:) = TDM_eig;
    

end
save('entropy_AD.mat','entropy_AD');
save('entropy_MCI.mat','entropy_MCI');
save('entropy_NC.mat','entropy_NC');

data = [entropy_NC'; entropy_MCI';];
group = [ones(size(entropy_NC')); 2*ones(size(entropy_MCI'));];

[pval,tbl,stats] = anova1(data, group,'on');

data = [entropy_NC'; entropy_AD'];
group = [ones(size(entropy_NC')); 2*ones(size(entropy_AD'));];

[pval,tbl,stats] = anova1(data, group,'on');

data = [entropy_MCI'; entropy_AD'];
group = [ones(size(entropy_MCI')); 2*ones(size(entropy_AD'));];

[pval,tbl,stats] = anova1(data, group,'on');

fcdis(i, j) = pval;
fcdis(j, i) = pval;
p_values =  pval


