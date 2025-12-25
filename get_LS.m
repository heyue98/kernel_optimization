function LS=get_LS(kernel)

LS=zeros(1,2);
for LM_index=1:2
    one_Rowindex1=find(kernel(:,2*LM_index-1)==1);
    one_Rowindex2=find(kernel(:,2*LM_index)==1);
    maxindex1=max(one_Rowindex1);
    maxindex2=max(one_Rowindex2);
    if isempty([maxindex1,maxindex2])
        LS(LM_index)=0;
    else
        LS(LM_index)=max([maxindex1,maxindex2]);
    end
end