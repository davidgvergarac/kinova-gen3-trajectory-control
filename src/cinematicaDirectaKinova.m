function Pfinal = cinematicaDirectaKinova(theta)
    theta1 = theta(1);
    theta2 = theta(2);
    theta3 = theta(3);
    % Longitudes de los eslabones
    a1 = 0.28; % Longitud del primer eslabón
    a2 = 0.48; % Longitud del segundo eslabón
    
    % Matrices de transformación para cada eslabón usando la función matrizTransformacion
    T1 = matrizTransformacion(theta1, 0.2433, 90, 0);   % Primera articulación
    T2 = matrizTransformacion(theta2 + 90, 0, 0, a1);   % Segunda articulación
    T3 = matrizTransformacion(-theta3, 0, 0, a2);       % Tercera articulación
    
    % Multiplicación de las matrices de transformación
    T_total = T1 * T2 * T3;
    
    % Extraer las coordenadas finales (X, Y, Z) de la matriz T_total
    Pfinal = T_total(1:3, 4); % La última columna de la matriz contiene las posiciones X, Y, Z

end
