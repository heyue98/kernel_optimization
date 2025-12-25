function P_cluster_now=P_cluster_calculate_firstlayer(P_cluster_last)

N=4;
P_cluster_now=zeros(N-1,5);
for loop_index=1:N-1
%     P_type_tmp=P_type(ceil(loop_index/4));
%     kernel_now=get_Matrix(P_type);
    kernel_now=[1,0,0,0;1,1,0,0;0,0,1,0;0,0,1,1];
    if mod(loop_index,4)==0
        tmp=loop_index/2;
    else
        tmp=ceil(loop_index/4)*2-1;
    end
    P_cluster_last_tmp=P_cluster_last(tmp,:);
    if (loop_index==1)
        kernel_tmp=kernel_now(1:end,:);
        for DBEC_index=1:25
            index_1=ceil(DBEC_index/5);
            index_2=mod(DBEC_index,5);
            if index_2==0
                index_2=5;
            end
            P_now=P_cluster_last_tmp(index_1)*P_cluster_last_tmp(index_2);
            if index_1==1
                source_matrix_1=kernel_tmp(:,[1,3]);
            elseif index_1==2
                source_matrix_1=kernel_tmp(:,1);
            elseif index_1==3
                source_matrix_1=mod(kernel_tmp(:,1)+kernel_tmp(:,3),2);
            elseif index_1==4
                source_matrix_1=kernel_tmp(:,3);
            else
                source_matrix_1=[];
            end
            if index_2==1
                source_matrix_2=kernel_tmp(:,[2,4]);
            elseif index_2==2
                source_matrix_2=kernel_tmp(:,2);
            elseif index_2==3
                source_matrix_2=mod(kernel_tmp(:,2)+kernel_tmp(:,4),2);
            elseif index_2==4
                source_matrix_2=kernel_tmp(:,4);
            else
                source_matrix_2=[];
            end
            source_matrix=[source_matrix_1,source_matrix_2];
            Wtype_index_now=P_cluster_classify(source_matrix,1);
            P_cluster_now(loop_index,Wtype_index_now)=P_cluster_now(loop_index,Wtype_index_now)+P_now;
        end
    elseif (loop_index==2)
        kernel_tmp=kernel_now(1:end,:);
        for DBEC_index=1:25
            index_1=ceil(DBEC_index/5);
            index_2=mod(DBEC_index,5);
            if index_2==0
                index_2=5;
            end
            P_now=P_cluster_last_tmp(index_1)*P_cluster_last_tmp(index_2);
            if index_1==1
                source_matrix_1=kernel_tmp(:,[1,3]);
            elseif index_1==2
                source_matrix_1=kernel_tmp(:,1);
            elseif index_1==3
                source_matrix_1=mod(kernel_tmp(:,1)+kernel_tmp(:,3),2);
            elseif index_1==4
                source_matrix_1=kernel_tmp(:,3);
            else
                source_matrix_1=[];
            end
            if index_2==1
                source_matrix_2=kernel_tmp(:,[2,4]);
            elseif index_2==2
                source_matrix_2=kernel_tmp(:,2);
            elseif index_2==3
                source_matrix_2=mod(kernel_tmp(:,2)+kernel_tmp(:,4),2);
            elseif index_2==4
                source_matrix_2=kernel_tmp(:,4);
            else
                source_matrix_2=[];
            end
            source_matrix=[source_matrix_1,source_matrix_2];
            Wtype_index_now=P_cluster_classify(source_matrix,2);
            P_cluster_now(loop_index,Wtype_index_now)=P_cluster_now(loop_index,Wtype_index_now)+P_now;
        end
    else
        kernel_tmp=kernel_now(1:end,:);
        for DBEC_index=1:25
            index_1=ceil(DBEC_index/5);
            index_2=mod(DBEC_index,5);
            if index_2==0
                index_2=5;
            end
            P_now=P_cluster_last_tmp(index_1)*P_cluster_last_tmp(index_2);
            if index_1==1
                source_matrix_1=kernel_tmp(:,[1,3]);
            elseif index_1==2
                source_matrix_1=kernel_tmp(:,1);
            elseif index_1==3
                source_matrix_1=mod(kernel_tmp(:,1)+kernel_tmp(:,3),2);
            elseif index_1==4
                source_matrix_1=kernel_tmp(:,3);
            else
                source_matrix_1=[];
            end
            if index_2==1
                source_matrix_2=kernel_tmp(:,[2,4]);
            elseif index_2==2
                source_matrix_2=kernel_tmp(:,2);
            elseif index_2==3
                source_matrix_2=mod(kernel_tmp(:,2)+kernel_tmp(:,4),2);
            elseif index_2==4
                source_matrix_2=kernel_tmp(:,4);
            else
                source_matrix_2=[];
            end
            source_matrix=[source_matrix_1,source_matrix_2];
            Wtype_index_now=P_cluster_classify(source_matrix,3);
            P_cluster_now(loop_index,Wtype_index_now)=P_cluster_now(loop_index,Wtype_index_now)+P_now;
        end
    end
end