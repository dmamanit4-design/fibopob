% Proyección de Población de Bolivia - Configuración Manual
clear; clc;

% --- Parámetro Fijo ---
P0 = 12332252; % Población base (Censo)

% --- Entradas del Usuario ---
fprintf('--- Configuración de Parámetros Demográficos ---\n');
n = input('1. Ingrese la cantidad de años a proyectar: ');
b_porcentaje = input('2. Ingrese la tasa de natalidad anual (ej: 2.1): ');
m_porcentaje = input('3. Ingrese la tasa de mortalidad anual (ej: 0.7): ');

% Conversión de porcentajes a decimales
b = b_porcentaje / 100;
m = m_porcentaje / 100;
r = b - m; % Tasa de crecimiento neto

% --- Construcción de la Matriz ---
% Basada en el modelo de crecimiento lineal (P_t+1 = P_t * (1+r))
A = [ (1 + r), 0; 
          1,   0 ];

% --- Cálculo ---
poblaciones = zeros(1, n);
estado = [P0; 0]; 

fprintf('\nResultados de la Proyección (Crecimiento Neto: %.2f%%):\n', r*100);
fprintf('Año | Población Estimada\n');
fprintf('-------------------------\n');

for i = 1:n
    estado = A * estado;
    poblaciones(i) = estado(1);
    fprintf('%d   | %.0f\n', i, poblaciones(i));
end

