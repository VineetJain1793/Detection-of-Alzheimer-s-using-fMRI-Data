clc;
clear all;
close all

path = 'C:\Users\soham\OneDrive\Desktop\PJT\Code\';

for sub = 1:80
    disp(['Processing AD subject ', num2str(sub)]);
    
    if sub < 10
        str = [path, 'ROI62\AD\ROI_Subject00', num2str(sub), '_Condition000.mat'];
    else
        str = [path, 'ROI62\AD\ROI_Subject0', num2str(sub), '_Condition000.mat'];
    end

    data = importdata(str);
    data = data.data;
    BOLD_time_series = cell2mat(data(4:123));
    BOLD_time_series = BOLD_time_series(1:140,:);
    ts = detrend(BOLD_time_series);
    AD(sub,:) = {sub,ts};

    PhaseSignal = angle(hilbert(ts));
    PhaseSignal = exp(1i*PhaseSignal);
    order_parameter = mean (PhaseSignal,2); 
    m = std(order_parameter);
    ADD(sub)=m;
end

for sub = 1:80
    disp(['Processing MCI subject ', num2str(sub)]);
    
    if sub < 10
        str = [path, 'ROI62\MCI\ROI_Subject00', num2str(sub), '_Condition000.mat'];
    else
        str = [path, 'ROI62\MCI\ROI_Subject0', num2str(sub), '_Condition000.mat'];
    end
    
    data = importdata(str);
    data = data.data;
    BOLD_time_series = cell2mat(data(4:123));
    BOLD_time_series = BOLD_time_series(1:140,:);
    ts = detrend(BOLD_time_series);
    MCI(sub,:) = {sub,ts};

    PhaseSignal = angle(hilbert(ts));
    PhaseSignal = exp(1i*PhaseSignal);
    order_parameter = mean (PhaseSignal,2); 
    m = std(order_parameter);
    MCII(sub)=m;
end

for sub = 1:80
    disp(['Processing NC subject ', num2str(sub)]);
    
    if sub < 10
        str = [path, 'ROI62\NC\ROI_Subject00', num2str(sub), '_Condition000.mat'];
    else
        str = [path, 'ROI62\NC\ROI_Subject0', num2str(sub), '_Condition000.mat'];
    end
    
    data = importdata(str);
    data = data.data;
    BOLD_time_series = cell2mat(data(4:123));
    BOLD_time_series = BOLD_time_series(1:140,:);
    ts = detrend(BOLD_time_series);
    NC(sub,:) = {sub,ts};

    PhaseSignal = angle(hilbert(ts));
    PhaseSignal = exp(1i*PhaseSignal);
    order_parameter = mean (PhaseSignal,2); 
    sy=mean(abs(order_parameter));
    m = std(abs(order_parameter));
    NCC(sub)=m;
end

NCC = rescale(NCC,0,1);
MCII = rescale(MCII,0,1);
ADD = rescale(ADD,0,1);

metta = [NCC'; MCII'; ADD'];
grp = [ones(size(NCC))'; 2.*ones(size(MCII))'; 3.*ones(size(ADD))'];
box_meta=boxplot(metta, grp, labels={'NC','MCI','AD'})
set(box_meta,'linewidth',2);
fontsize(15,"points")
ylabel('Metastability') 
figure;


[h, pv_mci_nc,ci,stats] = ttest2(NCC, MCII, 'Alpha', 0.05);
[h, pv_mci_ad,ci,stats] = ttest2(ADD, MCII, 'Alpha', 0.05);
[h, pv_ad_nc,ci,stats] = ttest2(ADD, NCC, 'Alpha', 0.05);