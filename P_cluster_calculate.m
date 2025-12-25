function P_cluster_now=P_cluster_calculate(kernel_4_now,P_cluster_last)

N=2*(size(P_cluster_last,1)+1);
P_cluster_now=zeros(N-1,5);
kernel_2=[1,0;1,1];
for loop_index=1:N-1
    if (loop_index==1)
%         kernel_4_now=get_Matrix(P_type(1));
        P_cluster_last_tmp=P_cluster_last(1,:);
        kernel_add=K4_simplify(kernel_4_now,2);
        kernel_tmp=[kernel_2,zeros(2,2);zeros(2,2),kernel_add];
%         kernel_tmp=kernel_tmp(layer_sequence(1:4),:);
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
        P_cluster_last_tmp=P_cluster_last(1,:);
        kernel_add=K4_simplify(kernel_4_now,2);
        kernel_tmp=[kernel_2,zeros(2,2);zeros(2,2),kernel_add];
%         kernel_tmp=kernel_tmp(layer_sequence(1:4),:);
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
    elseif (loop_index==N-2)
        P_cluster_last_tmp=P_cluster_last(end,:);
        kernel_tmp=[kernel_4_now(3:4,3:4),zeros(2,2);zeros(2,2),kernel_2];
%         kernel_tmp=kernel_tmp(layer_sequence(N-3:N)-(N-4),:);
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
    elseif (loop_index==N-1)
        P_cluster_last_tmp=P_cluster_last(end,:);
        kernel_tmp=[kernel_4_now(3:4,3:4),zeros(2,2);zeros(2,2),kernel_2];
%         kernel_tmp=kernel_tmp(layer_sequence(N-3:N)-(N-4),:);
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
    elseif mod(loop_index-2,4)==1
%         if (loop_index==layer_sequence(loop_index))
            kernel_tmp=kernel_4_now;
%             sequence_tmp=[];
%             for i=1:N
%                 if ismember(layer_sequence(i),loop_index:loop_index+3)
%                     sequence_tmp=[sequence_tmp,layer_sequence(i)];
%                 end
%             end
%             kernel_tmp=kernel_tmp(sequence_tmp-(loop_index-1),:);
            P_cluster_last_index=(loop_index+1)/2;
            P_cluster_last_tmp=P_cluster_last(P_cluster_last_index,:); 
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
%         else
%             kernel_tmp=[kernel_2,zeros(2,2);zeros(2,2),kernel_2];
%             sequence_tmp=[];
%             for i=1:N
%                 if ismember(layer_sequence(i),loop_index-1:loop_index)
%                     sequence_tmp=[sequence_tmp,layer_sequence(i)];
%                 end
%             end
%             kernel_tmp(2:3,:)=kernel_tmp(sequence_tmp-(loop_index-3),:);
%             P_cluster_last_index=(loop_index-1)/2;
%             P_cluster_last_tmp=P_cluster_last(P_cluster_last_index,:); 
%             for DBEC_index=1:25
%                 index_1=ceil(DBEC_index/5);
%                 index_2=mod(DBEC_index,5);
%                 if index_2==0
%                     index_2=5;
%                 end
%                 P_now=P_cluster_last_tmp(index_1)*P_cluster_last_tmp(index_2);
%                 if index_1==1
%                     source_matrix_1=kernel_tmp(:,[1,3]);
%                 elseif index_1==2
%                     source_matrix_1=kernel_tmp(:,1);
%                 elseif index_1==3
%                     source_matrix_1=mod(kernel_tmp(:,1)+kernel_tmp(:,3),2);
%                 elseif index_1==4
%                     source_matrix_1=kernel_tmp(:,3);
%                 else
%                     source_matrix_1=[];
%                 end
%                 if index_2==1
%                     source_matrix_2=kernel_tmp(:,[2,4]);
%                 elseif index_2==2
%                     source_matrix_2=kernel_tmp(:,2);
%                 elseif index_2==3
%                     source_matrix_2=mod(kernel_tmp(:,2)+kernel_tmp(:,4),2);
%                 elseif index_2==4
%                     source_matrix_2=kernel_tmp(:,4);
%                 else
%                     source_matrix_2=[];
%                 end
%                 source_matrix=[source_matrix_1,source_matrix_2];
%                 Wtype_index_now=P_cluster_classify(source_matrix,3);
%                 P_cluster_now(loop_index,Wtype_index_now)=P_cluster_now(loop_index,Wtype_index_now)+P_now;
%             end
%         end
    elseif mod(loop_index-2,4)==2
        kernel_tmp=kernel_4_now;
%         sequence_tmp=[];
%         for i=1:N
%             if ismember(layer_sequence(i),loop_index-1:loop_index+2)
%                 sequence_tmp=[sequence_tmp,layer_sequence(i)];
%             end
%         end
%         kernel_tmp=kernel_tmp(sequence_tmp-(loop_index-2),:);
        P_cluster_last_index=loop_index/2;
        P_cluster_last_tmp=P_cluster_last(P_cluster_last_index,:); 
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
    elseif mod(loop_index-2,4)==3
        kernel_tmp=kernel_4_now;
%         sequence_tmp=[];
%         for i=1:N
%             if ismember(layer_sequence(i),loop_index-2:loop_index+1)
%                 sequence_tmp=[sequence_tmp,layer_sequence(i)];
%             end
%         end
%         kernel_tmp=kernel_tmp(sequence_tmp-(loop_index-3),:);
        P_cluster_last_index=(loop_index-1)/2;
        P_cluster_last_tmp=P_cluster_last(P_cluster_last_index,:); 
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
    elseif mod(loop_index-2,4)==0
        kernel_add=K4_simplify(kernel_4_now,2);
        kernel_tmp=[kernel_4_now(3:4,3:4),zeros(2,2);zeros(2,2),kernel_add];
%         sequence_tmp=[];
%         for i=1:N
%             if ismember(layer_sequence(i),loop_index:loop_index+1)
%                 sequence_tmp=[sequence_tmp,layer_sequence(i)];
%             end
%         end
%         kernel_tmp(2:3,:)=kernel_tmp(sequence_tmp-(loop_index-2),:);
        P_cluster_last_index=loop_index/2;
        P_cluster_last_tmp=P_cluster_last(P_cluster_last_index,:); 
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
    end
end
% for loop_index=1:N-1
%     if mod(loop_index-1,4)==0
%         kernel_tmp=kernel_4_now;
%         P_cluster_last_index=(loop_index+1)/2;
%         P_cluster_last_tmp=P_cluster_last(P_cluster_last_index,:); 
%         for DBEC_index=1:25
%             index_1=ceil(DBEC_index/5);
%             index_2=mod(DBEC_index,5);
%             if index_2==0
%                 index_2=5;
%             end
%             P_now=P_cluster_last_tmp(index_1)*P_cluster_last_tmp(index_2);
%             if index_1==1
%                 source_matrix_1=kernel_tmp(:,[1,3]);
%             elseif index_1==2
%                 source_matrix_1=kernel_tmp(:,1);
%             elseif index_1==3
%                 source_matrix_1=mod(kernel_tmp(:,1)+kernel_tmp(:,3),2);
%             elseif index_1==4
%                 source_matrix_1=kernel_tmp(:,3);
%             else
%                 source_matrix_1=[];
%             end
%             if index_2==1
%                 source_matrix_2=kernel_tmp(:,[2,4]);
%             elseif index_2==2
%                 source_matrix_2=kernel_tmp(:,2);
%             elseif index_2==3
%                 source_matrix_2=mod(kernel_tmp(:,2)+kernel_tmp(:,4),2);
%             elseif index_2==4
%                 source_matrix_2=kernel_tmp(:,4);
%             else
%                 source_matrix_2=[];
%             end
%             source_matrix=[source_matrix_1,source_matrix_2];
%             Wtype_index_now=P_cluster_classify(source_matrix,1);
%             P_cluster_now(loop_index,Wtype_index_now)=P_cluster_now(loop_index,Wtype_index_now)+P_now;
%         end
%     elseif mod(loop_index+1,4)==0
%         kernel_tmp=kernel_4_now;
%         P_cluster_last_index=(loop_index-1)/2;
%         P_cluster_last_tmp=P_cluster_last(P_cluster_last_index,:); 
%         for DBEC_index=1:25
%             index_1=ceil(DBEC_index/5);
%             index_2=mod(DBEC_index,5);
%             if index_2==0
%                 index_2=5;
%             end
%             P_now=P_cluster_last_tmp(index_1)*P_cluster_last_tmp(index_2);
%             if index_1==1
%                 source_matrix_1=kernel_tmp(:,[1,3]);
%             elseif index_1==2
%                 source_matrix_1=kernel_tmp(:,1);
%             elseif index_1==3
%                 source_matrix_1=mod(kernel_tmp(:,1)+kernel_tmp(:,3),2);
%             elseif index_1==4
%                 source_matrix_1=kernel_tmp(:,3);
%             else
%                 source_matrix_1=[];
%             end
%             if index_2==1
%                 source_matrix_2=kernel_tmp(:,[2,4]);
%             elseif index_2==2
%                 source_matrix_2=kernel_tmp(:,2);
%             elseif index_2==3
%                 source_matrix_2=mod(kernel_tmp(:,2)+kernel_tmp(:,4),2);
%             elseif index_2==4
%                 source_matrix_2=kernel_tmp(:,4);
%             else
%                 source_matrix_2=[];
%             end
%             source_matrix=[source_matrix_1,source_matrix_2];
%             Wtype_index_now=P_cluster_classify(source_matrix,3);
%             P_cluster_now(loop_index,Wtype_index_now)=P_cluster_now(loop_index,Wtype_index_now)+P_now;
%         end
%     end
% end