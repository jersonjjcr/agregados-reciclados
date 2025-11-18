% SIMULACIÓN REEMPLAZO POR LOCALIDAD
clear all; close all; clc;

% Parámetros base por localidad
toluviejo.PEA = 2.492;
toluviejo.absorcion = 0.026;
sancayetano.PEA = 2.616;  
sancayetano.absorcion = 0.011;

% Agregado reciclado típico
reciclado.PEA = 2.35;
reciclado.absorcion = 3.5;

% Simulación
porcentajes = 0:10:100;
resultados_tol = zeros(2, length(porcentajes));
resultados_sc = zeros(2, length(porcentajes));

for i = 1:length(porcentajes)
    p = porcentajes(i);
    
    % Modelo lineal de mezcla
    resultados_tol(1,i) = (1-p/100)*toluviejo.PEA + (p/100)*reciclado.PEA;
    resultados_tol(2,i) = (1-p/100)*toluviejo.absorcion + (p/100)*reciclado.absorcion;
    
    resultados_sc(1,i) = (1-p/100)*sancayetano.PEA + (p/100)*reciclado.PEA;
    resultados_sc(2,i) = (1-p/100)*sancayetano.absorcion + (p/100)*reciclado.absorcion;
end

% Gráficos comparativos
figure(2);
subplot(1,2,1);
plot(porcentajes, resultados_tol(1,:), 'r-o', 'LineWidth', 2); hold on;
plot(porcentajes, resultados_sc(1,:), 'b-o', 'LineWidth', 2);
title('PEA vs % Reemplazo');
xlabel('% Agregado Reciclado');
ylabel('PEA (g/cm³)');
legend('Toluviejo', 'San Cayetano', 'Location', 'best');
grid on;

subplot(1,2,2);
plot(porcentajes, resultados_tol(2,:), 'r-o', 'LineWidth', 2); hold on;
plot(porcentajes, resultados_sc(2,:), 'b-o', 'LineWidth', 2);
title('Absorción vs % Reemplazo');
xlabel('% Agregado Reciclado');
ylabel('Absorción (%)');
legend('Toluviejo', 'San Cayetano', 'Location', 'northwest');
grid on;

% Puntos óptimos (absorción < 2%)
idx_opt_tol = find(resultados_tol(2,:) <= 2.0, 1, 'last');
idx_opt_sc = find(resultados_sc(2,:) <= 2.0, 1, 'last');

fprintf('=== PORCENTAJES ÓPTIMOS POR LOCALIDAD ===\n');
fprintf('Toluviejo: %.0f%% (Abs: %.1f%%)\n', porcentajes(idx_opt_tol), resultados_tol(2,idx_opt_tol));
fprintf('San Cayetano: %.0f%% (Abs: %.1f%%)\n', porcentajes(idx_opt_sc), resultados_sc(2,idx_opt_sc));
