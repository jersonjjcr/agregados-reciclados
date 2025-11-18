% CORRELACIONES POR LOCALIDAD
clear all; close all; clc;

% Datos de ejemplo (primeras 8 muestras de cada localidad)
% Toluviejo
abs_tol = [0.0284, 0.0274, 0.0170, 0.0169, 0.0273, 0.0300, 0.0203, 0.0315];
dens_tol = [1467.8, 1474.2, 1516.1, 1532.8, 1477.9, 1482.9, 1446.4, 1464.2];
res_tol = [297.1, 306.9, 308.7, 304.4, 258.2, 264.2, 284.4, 276.5];

% San Cayetano
abs_sc = [0.0119, 0.0121, 0.0119, 0.0136, 0.0125, 0.0098, 0.0112, 0.0080];
dens_sc = [1575.1, 1572.5, 1556.7, 1588.4, 1550.3, 1586.1, 1488.1, 1578.5];
res_sc = [316.1, 294.4, 285.1, 293.1, 271.8, 246.8, 290.5, 258.3];

% Cálculo de correlaciones
corr_tol_abs_res = corr(abs_tol', res_tol');
corr_tol_dens_res = corr(dens_tol', res_tol');
corr_sc_abs_res = corr(abs_sc', res_sc');
corr_sc_dens_res = corr(dens_sc', res_sc');

fprintf('=== CORRELACIONES POR LOCALIDAD ===\n');
fprintf('TOLUVIEJO:\n');
fprintf(' - Absorción-Resistencia: %.3f\n', corr_tol_abs_res);
fprintf(' - Densidad-Resistencia: %.3f\n', corr_tol_dens_res);
fprintf('SAN CAYETANO:\n');
fprintf(' - Absorción-Resistencia: %.3f\n', corr_sc_abs_res);
fprintf(' - Densidad-Resistencia: %.3f\n', corr_sc_dens_res);

% Gráficos comparativos
figure(3);
subplot(1,2,1);
plot(abs_tol, res_tol, 'ro', 'MarkerSize', 8, 'LineWidth', 2); hold on;
plot(abs_sc, res_sc, 'bs', 'MarkerSize', 8, 'LineWidth', 2);
xlabel('Absorción (%)');
ylabel('Resistencia (kg/cm²)');
title('Absorción vs Resistencia');
legend('Toluviejo', 'San Cayetano', 'Location', 'best');
grid on;

subplot(1,2,2);
plot(dens_tol, res_tol, 'ro', 'MarkerSize', 8, 'LineWidth', 2); hold on;
plot(dens_sc, res_sc, 'bs', 'MarkerSize', 8, 'LineWidth', 2);
xlabel('Densidad (kg/m³)');
ylabel('Resistencia (kg/cm²)');
title('Densidad vs Resistencia');
legend('Toluviejo', 'San Cayetano', 'Location', 'best');
grid on;
