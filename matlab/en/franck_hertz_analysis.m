% Franck-Hertz: current minima, excitation potential and wavelength
% Experimental Physics III - UCLM
% Reads a CSV with one header row and two columns: U_1 (V) and I_A (any unit)
% (for example, exported from the PicoScope and converted to volts). Use one curve per temperature.
% If it is not there, it uses the sample curve: simulated, for a NEON tube (not mercury).
clear; close all;

suavizado = 1.0;      % width of the moving average (V)
separacion = 5;       % minimum distance between two minima (V)
profundidad = 0.05;   % minimum depth of a minimum, as a fraction of the maximum current

fichero = 'curva.csv';
if ~isfile(fichero)
    fichero = fullfile('..', '..', 'datos', 'curva_neon_ejemplo.csv');
end
fprintf('Data: %s\n', fichero);
D = readmatrix(fichero);
U = D(:,1);  I = D(:,2);
dU = mean(diff(U));
Is = movmean(I, max(1, round(suavizado/dU)));   % smoothed curve

%% 1. Finding the minima
w  = round(separacion/dU);
w2 = 2*w;
umbral = profundidad * max(Is);
imin = [];
for i = 2:numel(Is)-1
    a = max(1, i-w);  z = min(numel(Is), i+w);
    if Is(i) == min(Is(a:z))
        izq = max(Is(max(1, i-w2):i));         % maximum on the left
        der = max(Is(i:min(numel(Is), i+w2))); % maximum on the right
        if min(izq, der) - Is(i) > umbral && ~any(abs(U(imin) - U(i)) < separacion)
            imin(end+1) = i;
        end
    end
end
Umin = U(imin);
disp('Minima (V):'); disp(Umin');

figure;
plot(U, I, '-', 'Color', [0.7 0.7 0.7]); hold on;
plot(U, Is, 'b-', Umin, Is(imin), 'rv', 'MarkerFaceColor', 'r');
xlabel('U_1 (V)'); ylabel('I_A'); grid on;
legend('measured', 'smoothed', 'minima', 'Location', 'northwest');

%% 2. Excitation potential and energy
dUi = diff(Umin);
dUm = mean(dUi);
sU  = std(dUi);
fprintf('Delta U = %s V\n', mat2str(dUi', 3));
fprintf('Mean: (%.2f +/- %.2f) V  (standard deviation %.2f V, N = %d)\n', dUm, sU/sqrt(numel(dUi)), sU, numel(dUi));
e = 1.602176634e-19;  h = 6.62607015e-34;  c = 299792458;
E = dUm * e;
fprintf('E = %.2f eV = %.3e J\n', dUm, E);
lambda = h*c/E;
fprintf('lambda = h c / E = %.1f nm\n', lambda*1e9);
disp('Reference: Hg 253.7 nm. (The neon of the example gives about 66 nm, in the far ultraviolet.)');
