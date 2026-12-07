% Franck-Hertz: minimos de la corriente, potencial de excitacion y longitud de onda
% Fisica Experimental III - UCLM
% Lee un CSV con una fila de cabecera y dos columnas: U_1 (V) e I_A (cualquier unidad)
% (por ejemplo, exportado del PicoScope y pasado a voltios). Haga una curva por temperatura.
% Si no esta, usa la curva de ejemplo: simulada, de un tubo de NEON (no de mercurio).
clear; close all;

suavizado = 1.0;      % anchura del promedio movil (V)
separacion = 5;       % distancia minima entre dos minimos (V)
profundidad = 0.05;   % profundidad minima de un minimo, en fraccion de la corriente maxima

fichero = 'curva.csv';
if ~isfile(fichero)
    fichero = fullfile('..', 'datos', 'curva_neon_ejemplo.csv');
end
fprintf('Datos: %s\n', fichero);
D = readmatrix(fichero);
U = D(:,1);  I = D(:,2);
dU = mean(diff(U));
Is = movmean(I, max(1, round(suavizado/dU)));   % curva suavizada

%% 1. Busqueda de los minimos
w  = round(separacion/dU);
w2 = 2*w;
umbral = profundidad * max(Is);
imin = [];
for i = 2:numel(Is)-1
    a = max(1, i-w);  z = min(numel(Is), i+w);
    if Is(i) == min(Is(a:z))
        izq = max(Is(max(1, i-w2):i));         % maximo a la izquierda
        der = max(Is(i:min(numel(Is), i+w2))); % maximo a la derecha
        if min(izq, der) - Is(i) > umbral && ~any(abs(U(imin) - U(i)) < separacion)
            imin(end+1) = i;
        end
    end
end
Umin = U(imin);
disp('Minimos (V):'); disp(Umin');

figure;
plot(U, I, '-', 'Color', [0.7 0.7 0.7]); hold on;
plot(U, Is, 'b-', Umin, Is(imin), 'rv', 'MarkerFaceColor', 'r');
xlabel('U_1 (V)'); ylabel('I_A'); grid on;
legend('medida', 'suavizada', 'minimos', 'Location', 'northwest');

%% 2. Potencial de excitacion y energia
dUi = diff(Umin);
dUm = mean(dUi);
sU  = std(dUi);
fprintf('Delta U = %s V\n', mat2str(dUi', 3));
fprintf('Media: (%.2f +/- %.2f) V  (desviacion tipica %.2f V, N = %d)\n', dUm, sU/sqrt(numel(dUi)), sU, numel(dUi));
e = 1.602176634e-19;  h = 6.62607015e-34;  c = 299792458;
E = dUm * e;
fprintf('E = %.2f eV = %.3e J\n', dUm, E);
lambda = h*c/E;
fprintf('lambda = h c / E = %.1f nm\n', lambda*1e9);
disp('Referencia: Hg 253,7 nm. (El neon del ejemplo da unos 66 nm, en el ultravioleta lejano.)');
