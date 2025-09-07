%% PRÁCTICA 8: 
clear all; close all; clc;

%% SISTEMA 3x3 
A3 = [0 1 0;
      0 0 1;
      0 5 -2];
B3 = [0; 0; 1];
lambda3 = [-2, -3, -4];

% SOLUCIÓN CORRECTA
K_correcto = acker(A3, B3, lambda3);
disp('=== SOLUCIÓN CORRECTA ===');
disp('Ganancias K:');
disp(K_correcto);
disp('Autovalores lazo cerrado:');
disp(eig(A3 - B3*K_correcto));

% VERIFICACIÓN MANUAL
poly_original = poly(A3);    % [1, 2, -5, 0]
poly_deseado = poly(lambda3); % [1, 9, 26, 24]

% K = [a0_deseado - a0_original, a1_deseado - a1_original, a2_deseado - a2_original]
K_manual = [poly_deseado(4)-poly_original(4), ...
            poly_deseado(3)-poly_original(3), ...
            poly_deseado(2)-poly_original(2)];

disp('Verificación manual:');
disp(K_manual);