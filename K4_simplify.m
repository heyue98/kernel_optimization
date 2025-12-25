function kernel_add=K4_simplify(kernel_now,result_dimension)
    kernel_add=zeros(result_dimension,result_dimension);
    kernel_add(1:result_dimension/2,:)=kernel_now(1:result_dimension/2,1:result_dimension);
    independent_rows = find_independent_rows(kernel_now(result_dimension/2+1:4,1:result_dimension));
    kernel_add(result_dimension/2+1:result_dimension,:)=independent_rows;
end