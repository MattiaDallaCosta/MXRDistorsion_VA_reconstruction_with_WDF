close all
clear
clc

%%
Z_mat = load("/home/host/Sdy/Thesis2/Thesis_Work_VA_implementation_with_WDF/BIGMUFF/Scatter.mat").Z_sol(1:2,1:2);

M = readmatrix("2N5089_bjt_simulation_train.csv", "NumHeaderLines", 1);   % N x 4 : [Vbc Ibc Vbe Ibe]

V = [M(:,3), M(:,1)].';      % 2 x N : [vbe; vbc]  (port 1 = BE, port 2 = BC)
I = [M(:,4), M(:,2)].';      % 2 x N : [ibe; ibc]
%clear M                      % frees ~320 MB

ZI = Z_mat * I;              % 2 x N
a  = V + ZI;
b  = V - ZI;
AB = [a; b];                 % 4 x N : rows are a1, a2, b1, b2

dataset = AB(randperm(size(AB, 1)), :).';

save("dataset.mat", "dataset");