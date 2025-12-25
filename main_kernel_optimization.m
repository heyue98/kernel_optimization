clear all

save_Index=[];
for i=1:2^16
    kernel_now=zeros(4,4);
    a=dec2bin(i-1,16)-'0';
    kernel_now(1,1:4)=a(1:4);
    kernel_now(2,1:4)=a(5:8);
    kernel_now(3,1:4)=a(9:12);
    kernel_now(4,1:4)=a(13:16);
    if gfrank(kernel_now,2)==4
        LS_now=get_LS(kernel_now);
        if LS_now(1)<LS_now(2)
            save_Index=[save_Index,i];
        end
    end
end

Index=save_Index;
Candidate_num=length(Index);
save_index=[];
for Candidate_index=1:Candidate_num
    kernel_now=zeros(4,4);
    a=dec2bin(Index(Candidate_index)-1,16)-'0';
    kernel_now(1,1:4)=a(1:4);
    kernel_now(2,1:4)=a(5:8);
    kernel_now(3,1:4)=a(9:12);
    kernel_now(4,1:4)=a(13:16);

    LP_now=get_LP(kernel_now);
    flag=1;
    for loop_index=1:3
        sum_LP=max(LP_now(1:loop_index));
        if (2*(sum_LP-1)+1)<=(loop_index-1)
            flag=0;
            break;
        end
    end
    if flag==1
        if flag==1
            flag_2=1;
            LS_now=get_LS(kernel_now);
            for loop_index=1:1
                sum_LP=max(LP_now(1:loop_index));
                if (loop_index+3)>max(LS_now)
                    phi=2;
                elseif (loop_index+3)>max(LS_now(1))
                    phi=1;
                else
                    phi=0;
                end
                if sum_LP>phi
                    flag_2=0;
                    break;
                end
            end
            if flag_2==1
                save_index=[save_index,Index(Candidate_index)];
            end
        end
    end
end

n=9;
N=2^n;

m=0.5;

var_W=zeros(1,length(save_index));
sum_W=zeros(1,length(save_index));



for loop_index=1:length(save_index)
    if mod(loop_index,100)==0
        fprintf('\rProgress: %4d/%4d (%.1f%%)\n', loop_index, length(save_index), 100*loop_index/length(save_index));
    end
    P_cluster_last=[(1-m)^2,0,m*(1-m),m*(1-m),m^2];
    P_cluster_last=P_cluster_calculate_firstlayer(P_cluster_last);

    kernel_now=zeros(4,4);
    a=dec2bin(save_index(loop_index)-1,16)-'0';
    kernel_now(1,1:4)=a(1:4);
    kernel_now(2,1:4)=a(5:8);
    kernel_now(3,1:4)=a(9:12);
    kernel_now(4,1:4)=a(13:16);
%     kernel_now=[1,0,0,0;1,1,0,0;1,1,1,0;0,0,1,1];
    
    for loop_layer_index=2:n-1
        P_cluster_last=P_cluster_calculate(kernel_now,P_cluster_last);
    end
    W=zeros(1,2^n);
    for loop_w_index=1:length(W)
        if mod(loop_w_index,2)==1
            W(loop_w_index)=P_cluster_last(loop_w_index,1)+P_cluster_last(loop_w_index,2);
        else
            W(loop_w_index)=P_cluster_last(loop_w_index-1,1)+P_cluster_last(loop_w_index-1,3)+P_cluster_last(loop_w_index-1,4);
        end
    end
    var_W(loop_index)=var(W);
    sum_W(loop_index)=sum(W);
end

%ABS+
kernel_now=[1,0,0,0;1,1,0,0;1,1,1,0;0,0,1,1];
P_cluster_last=[(1-m)^2,0,m*(1-m),m*(1-m),m^2];
P_cluster_last=P_cluster_calculate_firstlayer(P_cluster_last);

for loop_layer_index=2:n-1
    P_cluster_last=P_cluster_calculate(kernel_now,P_cluster_last);
end
W=zeros(1,2^n);
for loop_w_index=1:length(W)
    if mod(loop_w_index,2)==1
        W(loop_w_index)=P_cluster_last(loop_w_index,1)+P_cluster_last(loop_w_index,2);
    else
        W(loop_w_index)=P_cluster_last(loop_w_index-1,1)+P_cluster_last(loop_w_index-1,3)+P_cluster_last(loop_w_index-1,4);
    end
end
var_ABS_plus=var(W);

kernel_now=[1,0,0,0;0,0,1,0;1,1,0,0;0,0,1,1];
P_cluster_last=[(1-m)^2,0,m*(1-m),m*(1-m),m^2];
P_cluster_last=P_cluster_calculate_firstlayer(P_cluster_last);

for loop_layer_index=2:n-1
    P_cluster_last=P_cluster_calculate(kernel_now,P_cluster_last);
end
W=zeros(1,2^n);
for loop_w_index=1:length(W)
    if mod(loop_w_index,2)==1
        W(loop_w_index)=P_cluster_last(loop_w_index,1)+P_cluster_last(loop_w_index,2);
    else
        W(loop_w_index)=P_cluster_last(loop_w_index-1,1)+P_cluster_last(loop_w_index-1,3)+P_cluster_last(loop_w_index-1,4);
    end
end
var_ABS=var(W);



v = var_W(:);                         
v = v(isfinite(v));                     


dec = 3;
vq = round(v, dec);


[xu, ~, ic] = unique(vq);
cnt = accumarray(ic, 1);
[xu, idx] = sort(xu);
cnt = cnt(idx);


index=find(ic==max(ic));
best_kernels=cell(1,length(index));
for loop_index=1:length(index)
    kernel_now=zeros(4,4);
    a=dec2bin(save_index(index(loop_index))-1,16)-'0';
    kernel_now(1,1:4)=a(1:4);
    kernel_now(2,1:4)=a(5:8);
    kernel_now(3,1:4)=a(9:12);
    kernel_now(4,1:4)=a(13:16);
    kernel_tmp=zeros(4,4);
    kernel_tmp(:,1)=kernel_now(:,1);
    kernel_tmp(:,2)=kernel_now(:,3);
    kernel_tmp(:,3)=kernel_now(:,2);
    kernel_tmp(:,4)=kernel_now(:,4);
    kernel_now=kernel_tmp;
    best_kernels{loop_index}=kernel_now;
end


nTotal = length(index);
perRow = 8;            


assert(iscell(best_kernels) && isequal(size(best_kernels), [1 nTotal]), 'best_kernels must be a 1x64 cell array.');
for k = 1:nTotal
    A = best_kernels{k};
    assert(isequal(size(A), [4 4]), 'best_kernels{%d} must be 4x4.', k);
    
    if ~islogical(A)
        assert(all(A(:)==0 | A(:)==1), 'best_kernels{%d} must contain only 0/1.', k);
    end
end

fprintf('Printing %d best 4x4 matrices \n', nTotal);

for k0 = 1:perRow:nTotal
    ks = k0:min(k0+perRow-1, nTotal);

    
    for t = 1:numel(ks)
        fprintf('M%02d        ', ks(t));
    end
    fprintf('\n');

    
    for t = 1:numel(ks)
        fprintf('-------    ');
    end
    fprintf('\n');

    
    for r = 1:4
        for t = 1:numel(ks)
            A = best_kernels{ks(t)};
            A = logical(A); 

                
                fprintf('%d %d %d %d    ', A(r,1), A(r,2), A(r,3), A(r,4));
        end
        fprintf('\n');
    end

    fprintf('\n');
end


figure('Color','w');
b = bar(xu, cnt, 1.0);                 
b.FaceColor = [0.3010 0.7450 0.9330];
b.EdgeColor = 'k';


title('variance result of P(2,4)');
xlabel('variance of channel capacities');
ylabel('number of P(2,4)');
box on;


hold on;
if numel(xu) >= 2
    v_new = var_ABS;
    v_new_q = round(v_new, dec);
    
    idx_ABS = find(xu == v_new_q, 1);
    x_abs  = xu(idx_ABS); y_abs  = cnt(idx_ABS);
   

    text(x_abs-0.010,  y_abs+20,  'ABS');
    plot([x_abs-0.006, x_abs], [y_abs+15, y_abs], 'k-');

    
    v_new = var_ABS_plus;
    v_new_q = round(v_new, dec);

idx_ABSP = find(xu == v_new_q, 1);
x1 = xu(idx_ABSP);     y1 = cnt(idx_ABSP);       
x2 = xu(idx_ABS);   y2 = cnt(idx_ABS);     


xt = x1 - 0.004;
yt = max(y1,y2) + 30;

text(xt, yt, 'ABS+');


plot([xt+0.001, x1], [yt-5, y1], 'k-');
plot([xt+0.001, x2], [yt-5, y2], 'k-');
end
hold off;
