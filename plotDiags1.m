function plotDiags1(A)
   r=size(A,1);
   c=size(A,2);

   m = min(r, c);
   if r <= c
     sgn = 1;
     is_r_min = 1;
     is_c_min = 0;
   else
     sgn = -1;
     is_r_min = 0;
     is_c_min = 1;
   end

   for i = 1 : m-1
     %plot the subdiagonals
     plot(i * is_r_min + 1 : m - is_c_min * i, diag(A, - sgn * i));
     hold on
   end

   for i = 0 : sgn * (c-r)
     %plot the diagonals
     plot(i * is_c_min + (1 : m), diag(A, sgn * i))
     hold on
   end

   for i = 1 : m-1
     %plot the superdiagonals
     plot((r - c + i) * is_c_min + (1 : m-i), diag(A, c - r + i * sgn))
     hold on
   end
end
