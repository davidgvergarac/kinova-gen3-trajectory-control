function Angs = cinematicaInversaKinova(X,Y,Z)
    Pfin = [X,Y,Z];
    % Longitudes de los eslabones
    a = [0 0.28 0.48];  % Longitudes de los eslabones (a0, a1, a2)

    % Ajustar la coordenada Z restando el desplazamiento de 0.2433
    Pfin(3) = Pfin(3) - 0.2433;

    % Inicializar vectores C y S
    C = [0 0 0];
    S = [0 0 0];

    % Cálculo de C3 y S3 (tercera articulación)
    C(3) = (Pfin(1)^2 + Pfin(2)^2 + Pfin(3)^2 - a(2)^2 - a(3)^2) / (2 * a(2) * a(3));
    S(3) = sqrt(1 - C(3)^2);

    % Cálculo de C2 y S2 (segunda articulación)
    S(2) = ((a(2) + a(3) * C(3)) * Pfin(3) - a(3) * S(3) * sqrt(Pfin(1)^2 + Pfin(2)^2)) / (Pfin(1)^2 + Pfin(2)^2 + Pfin(3)^2);
    C(2) = ((a(2) + a(3) * C(3)) * sqrt(Pfin(1)^2 + Pfin(2)^2) + a(3) * S(3) * Pfin(3)) / (Pfin(1)^2 + Pfin(2)^2 + Pfin(3)^2);

    % Corregir posibles valores imaginarios
    if all(imag(C) == 0) && all(imag(S) == 0)
        C = real(C);
        S = real(S);
    else
        warning('Haz excedido las medidas del robot, se usarán las partes reales de los valores');
        C = real(C);
        S = real(S);
    end

    % Cálculo de los ángulos en grados
    Angs = zeros(3, 1); % Vector para almacenar los ángulos
    Angs(1) = atan2(Pfin(2), Pfin(1)) * 180 / pi;   % Ángulo de la primera articulación (theta1)
    Angs(3) = atan2(S(3), C(3)) * 180 / pi;         % Ángulo de la tercera articulación (theta3)
    Angs(2) = atan2(S(2), C(2)) * 180 / pi;         % Ángulo de la segunda articulación (theta2)

    % Corrección de theta2
    Angs(2) = Angs(2) - 90;

    % Cálculo adicional para la corrección de theta3
    d = Pfin(2)^2 + Pfin(1)^2;
    b = acos((-d + (a(2)^2 + a(3)^2)) / (2 * a(2) * a(3)));
    Angs(3) = -Angs(3) - 2 * real(abs(b));  % Codo abajo (ajuste de theta3)

end
