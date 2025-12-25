function kernel_now=get_Matrix(i)
kernel_now=zeros(4,4);
a=dec2bin(i-1,14)-'0';
kernel_now(1,1:4)=a(1:4);
kernel_now(2,1:4)=a(5:8);
kernel_now(3,1:4)=a(9:12);
kernel_now(4,3:4)=a(13:14);