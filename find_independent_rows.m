function independent_rows = find_independent_rows(A)


    if isempty(A)
        independent_rows = A;
        indices = [];
        return;
    end


    A2 = logical(mod(A, 2));
    [m, n] = size(A2);


    B = false(0, n);   
    pivcols = [];      
    indices = [];      

    for i = 1:m
        w = A2(i, :);

     
        for k = 1:numel(pivcols)
            c = pivcols(k);
            if w(c)
                w = xor(w, B(k, :));
            end
        end

       
        if any(w)
            
            B = [B; w];                               
            pivcols = [pivcols, find(w, 1, 'first')]; 
            indices = [indices, i];                   
        end
    end


    independent_rows = double(A2(indices, :));
end