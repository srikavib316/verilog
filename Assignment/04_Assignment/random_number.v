module random_number;
  integer i,j,k;

  initial begin
    j=1;
    for(i=0;i<5;i=i+1)
      begin
        k={$random(j)}%5;      
      $display("Odd random number %0d=%0d",i,2*n+1);
    end
  end
endmodule
