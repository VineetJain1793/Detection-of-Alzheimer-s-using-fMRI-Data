function [ent,sd,e_rest,e_task1,e_task2] = calc_stochastic_charac(rest_all,task1_all,task2_all,rest,task1,task2)
% The following function computes entropy of temporal dynamcis matrices
% Last update: 16/07/21
% Author: Nisha Sastry
%
% Input: 
% 2D and 3D temporal dynamics matrices of rest, task1 and task2
%
% Output:
% 1D vector(1 X no_of_conditions)containing entropy averaged across all subjects 
% 1D vector (1 X no_of_conditions) containing standard deviation of entropy
%
% 1D vector (1 X no_subjects) containing entropy of each subject
% corresponding to rest, task1 and task2
%
% AIC plots for rest, task1 and task2

% Stochastic chracterization can be done in two ways 
% i) computing the entropy of TDM ii) Modelling TDM as time -varying AR process

disp('estimating stochastic characteristics of temporal dynamics matrices');
prompt='Input "1" - computing entropy "2" - Modelling TDM as time-varying AR process \n';
option=input(prompt);

% computing entropy
if option==1
    a=zeros(1,3);
    s=zeros(1,3);
    
    % rest
    x_normalized = rest/max(abs(rest));
    a(1,1)=entropy(x_normalized);

    % task1
    x_normalized = task1/max(abs(task1));
    a(1,2)=entropy(x_normalized);

    % task2
    x_normalized = task2/max(abs(task2));
    a(1,3)=entropy(x_normalized);

    for i=1:25
      rest_1=squeeze(rest_all(i,:,:));
      rest_norm=rest_1/max(abs(rest_1));
      task1_1=squeeze(task1_all(i,:,:));
      task1_norm=task1_1/max(abs(task1_1));
      task2_1=squeeze(task2_all(i,:,:));
      task2_norm=task2_1/max(abs(task2_1));
      e_rest(i)=entropy(rest_norm);
      e_task1(i)=entropy(task1_norm);
      e_task2(i)=entropy(task2_norm);
    end
    s(1,1)=std(e_rest);
    s(1,2)=std(e_task1);
    s(1,3)=std(e_task2);

    ent=a;
    sd=s;

end

% Modelling TDM as time-varying AR process 
if option==2
    rest_y=diag(rest,1);
    task1_y=diag(task1,1);
    task2_y=diag(task2,1);
    
    
    % plotting tools
 
    subplot(2,2,1);
    for ii = 1:90; sys_mod=ar(rest_y,ii);AIC(ii)=sys_mod.Report.Fit.AIC; clear sys_mod; end
    plot(AIC,'LineWidth',1.25)
    xlim([0 90]);
    title('rest ');
    xlabel('model order');
    ylabel('AIC');


    subplot(2,2,2);
    for ii = 1:90; sys_mod=ar(task1_y,ii);AIC(ii)=sys_mod.Report.Fit.AIC; clear sys_mod; end
    plot(AIC,'LineWidth',1.25)
    xlim([0 90]);
    title('task1');
    xlabel('model order');
    ylabel('AIC');


    subplot(2,2,3);
    for ii = 1:90; sys_mod=ar(task2_y,ii);AIC(ii)=sys_mod.Report.Fit.AIC; clear sys_mod; end
    plot(AIC,'LineWidth',1.25)
    xlim([0 90]);
    title('task2');
    xlabel('model order');
    ylabel('AIC');
 end
end
