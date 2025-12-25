function Wtype_index_now=P_cluster_classify(source_matrix,cluster_location)

Wtype_index_now=5;
achievable_type=zeros(1,3);
possible_result_matrix=zeros(size(source_matrix,1),2^size(source_matrix,2)-1);
for index=1:2^size(source_matrix,2)-1
    source=dec2bin(index,size(source_matrix,2))-'0';
    possible_result_matrix(:,index)=mod(source_matrix*source',2);
    if sum(possible_result_matrix(cluster_location+2:end,index))==0
        one_index=find(possible_result_matrix(cluster_location:cluster_location+1,index)==1);
        if sum(one_index)==1
            achievable_type(1)=1;
        elseif sum(one_index)==2
            achievable_type(2)=1;
        elseif sum(one_index)==3
            achievable_type(3)=1;
        end
    end
end
if sum(achievable_type)==3
    Wtype_index_now=1;
elseif achievable_type(1)==1
    Wtype_index_now=2;
elseif achievable_type(2)==1
    Wtype_index_now=4;
elseif achievable_type(3)==1
    Wtype_index_now=3;
elseif sum(achievable_type)==0
    Wtype_index_now=5;
end
