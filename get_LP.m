function LP=get_LP(kernel)
size_kernel=size(kernel,1);
LP=zeros(1,size_kernel);
for LP_index=1:size_kernel
    kernel_now=kernel(LP_index:size_kernel,:);
    target_result=zeros(1,(size_kernel+1-LP_index));
    target_result=target_result.';
    target_result(1)=1;
    minimum_erasure_vector=[];
    minimum_erasure_num=0;
    for erasure_index=1:2^size_kernel-1
        erasure_vector=dec2bin(erasure_index,size_kernel)-'0';
        left_column=find(erasure_vector==0);
        kernel_left=kernel_now(:,left_column);
        flag=1;
        for combine_index=1:2^(length(left_column))-1
            combine_vector=dec2bin(combine_index,length(left_column))-'0';
            combine_result=mod(kernel_left*combine_vector',2);
            if sum(abs(combine_result-target_result))==0
                flag=0;
                break;
            end
        end
        if flag==1
            if minimum_erasure_num==0
                minimum_erasure_vector=[minimum_erasure_vector;erasure_vector];
                minimum_erasure_num=minimum_erasure_num+1;
            else
                count=0;
                erased_now=find(erasure_vector==1);
                for vector_index=1:minimum_erasure_num
                    erased_past=find(minimum_erasure_vector(vector_index,:)==1);
                    if isempty(setdiff(erased_past,erased_now))
                        break;
                    elseif isempty(setdiff(erased_now,erased_past))
                        minimum_erasure_vector(vector_index,:)=erasure_vector;
                        break;
                    else
                        count=count+1;
                    end
                end
                if count==minimum_erasure_num
                    minimum_erasure_vector=[minimum_erasure_vector;erasure_vector];
                    minimum_erasure_num=minimum_erasure_num+1;
                end
            end
        end
    end
    LC=0;
    for loop_index=1:minimum_erasure_num
        LC_tmp=max(find(minimum_erasure_vector(loop_index,:)==1));
        if LC_tmp>LC
            LC=LC_tmp;
        end
    end
    LP(LP_index)=floor((LC-1)/2)+1;
end
end