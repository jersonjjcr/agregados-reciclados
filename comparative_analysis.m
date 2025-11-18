% COMPARATIVA PROPIEDADES BÁSICAS - TOLUVIEJO vs SAN CAYETANO
clear all; close all; clc;

% Datos promedio Toluviejo
toluviejo.PEA = 2.492;
toluviejo.absorcion = 0.026;
toluviejo.densidad = 1489;
toluviejo.resistencia = 272.5;

% Datos promedio San Cayetano  
sancayetano.PEA = 2.616;
sancayetano.absorcion = 0.011;
sancayetano.densidad = 1562;
sancayetano.resistencia = 278.3;

% Gráfico comparativo
figure(1);
propiedades = [toluviejo.PEA, sancayetano.PEA;
               toluviejo.absorcion*100, sancayetano.absorcion*100;
               toluviejo.densidad/1000, sancayetano.densidad/1000;
               toluviejo.resistencia/300, sancayetano.resistencia/300];

subplot(1,2,1);
bar(propiedades');
legend('PEA (g/cm³)', 'Absorción (%)', 'Densidad (t/m³)', 'Resistencia (norm)', 'Location', 'northwest');
set(gca, 'XTickLabel', {'Toluviejo', 'San Cayetano'});
title('Comparación Propiedades por Localidad');
ylabel('Valores Normalizados');
grid on;

% Diferencias porcentuales
subplot(1,2,2);
diferencias = [(sancayetano.PEA - toluviejo.PEA)/toluviejo.PEA*100;
               (sancayetano.absorcion - toluviejo.absorcion)/toluviejo.absorcion*100;
               (sancayetano.densidad - toluviejo.densidad)/toluviejo.densidad*100;
               (sancayetano.resistencia - toluviejo.resistencia)/toluviejo.resistencia*100];

bar(diferencias);
set(gca, 'XTickLabel', {'PEA', 'Absorción', 'Densidad', 'Resistencia'});
title('Diferencias % San Cayetano vs Toluviejo');
ylabel('Diferencia (%)');
grid on;

fprintf('=== COMPARATIVA POR LOCALIDAD ===\n');
fprintf('San Cayetano vs Toluviejo:\n');
fprintf(' - PEA: +%.1f%%\n', diferencias(1));
fprintf(' - Absorción: %.1f%%\n', diferencias(2));
fprintf(' - Densidad: +%.1f%%\n', diferencias(3));
fprintf(' - Resistencia: +%.1f%%\n', diferencias(4));
