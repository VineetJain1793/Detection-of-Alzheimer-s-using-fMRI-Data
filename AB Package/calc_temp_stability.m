function ts=calc_temp_stability(data_var,T,leading_subspace)
% The following function computes angular distance/ mahalanobis distance between
% dominant dFC subspaces 
% Last update: 16/07/21
% Author: Nisha Sastry
%
% Input: 
% Data-variable (data_var) format: A cell array of dimension no_of_subjects X 2.
% Each cell contains {(subject_ID,time series)}. 
% timeseries matrix is of the dimension (timepoints X ROIs)
%
% T: timepoints
%
% leading_subspace: 4D matrix containing dominant dFC subspaces estimated per subject
% at every timepoint
% 
% Output:
% 2D Temporal dynamics matrix, where each entry is the angular 
%             distance/mahalanobis distance between dominant dFC subspaces,
%             averaged across all subejcts of dimension timepoint X timepoint
%
% 3D temporal dynamics matrices of every 
%     subject of the dimension no_of_subjects X timepoints X timepoints
%



% Temporal stability is deduced from the the temporal dynamics matrix that
% can be constructed using two alternative measures - Principal angle / 
% Mahalanobis distance b/w dominant dFC subspaces
disp('estimating temporal stability of dominant dFC subspaces');
prompt='Input "1" - angular distance "2" - mahalanobis distance\n';
option=input(prompt);

% initialise the variables 
N_sub=length(data_var);
Tmax=T;

% angular distance
if option==1
  for s=1:N_sub
     %Compute the principle angle between dominant dFC subspaces for each subject 
      %temporal dynamics matrix (TDM)
       disp('computing principle angle between dominant dFC subspace');
       for t=1:Tmax
          %dominant dFC at tx
           Mat1=squeeze(leading_subspace(s,t,:,:));
            for t2=1:Tmax
              %dominant dFC at ty
               Mat2=squeeze(leading_subspace(s,t2,:,:));
               TDM_eig(s,t,t2)=subspace(Mat1,Mat2);    
            end
       end
  end

  % change the variale names appropriately to
  % pa_restyoung_all,pa_movieold_all
  % correspongind to the cell array loaded to datavar
  pa_restyoung_all=TDM_eig;
  save('pa_restyoung_all.mat','pa_restyoung_all');
 
  % TDM averaged across all subjects
  TDM=squeeze(mode(TDM_eig,1));
  pa_restyoung=TDM;
  save('pa_restyoung.mat','pa_restyoung');

  ts=TDM;
end


%mahalanobis distance
if option==2
   for s=1:N_sub
      %Compute the mahal distance between dominant dFC subspaces for each subject 
      %temporal dynamics matrix
      disp('computing mahal distance between dominant dFC subspace');
      for t1=1:Tmax
        %dominant dFC at tx
        Mat1=squeeze(leading_subspace(s,t1,:,:));
          for t2=1:Tmax
            %dominant dFC at ty
            Mat2=squeeze(leading_subspace(s,t2,:,:));
            TDM_eig(s,t1,t2,:)=mahal1(Mat2,Mat1);
          end
      end
   end

   % change the variale names appropriately to
   % mahal_smtyoung_all,mahal_restyoung
   % correspongind to the cell array loaded to datavar

   % temporal dynamics matrix averaged across all subjects
   TDM=squeeze(mean(TDM_eig,4));
   mahal_restyoung_all=TDM;
   save('mahal_restyoung_all.mat','mahal_restyoung_all');
   TDM_mean=squeeze(mean(TDM,1)); % used to find entropy 
   mahal_restyoung=TDM_mean;
   save('mahal_restyoung.mat','mahal_restyoung');
   TDM_mode=squeeze(mode(TDM,1));

   ts = TDM_mode;
end