function J = jacobianoAnalitico()
    syms theta1 theta2 theta3
    % Cinemática directa para las coordenadas X, Y, Z
    pe = cinematicaDirectaKinova([theta1, theta2, theta3]);
    J = jacobian(pe, [theta1, theta2, theta3]);
end
