params;
out = sim('model.slx');
%Analytics
% After derivation with t0 = 0 and I0 = 0 
% I got I(t) = V0/R * (1 - exp(-(R/L)*t))
I_anal = V0/R * (1 - exp(-(R/L)*out.I_out.Time))

%Plot (I let I_anal have "--" line because they are so close to each other I
%was not sure if I plotted both or not)
plot(out.I_out.Time, out.I_out.Data, 'b', out.I_out.Time, I_anal, 'r--');

%For the read-off, I am too lazy with numbers, that is the job of computers


