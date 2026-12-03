function [q] = planificacionTrayectoria(qi,qf,t,dt,qip,qfp)
    syms a0 a1 a2 a3 a4
    t0 = 0;
    S = solve([qi == a0 + a1*t0 + a2*t0^2 + a3*t0^3, qip == a1 + 2*a2*t0 + 3*a3*t0^2, qf == a0 + a1*t + a2*t^2 + a3*t^3, qfp == a1 + 2*a2*t + 3*a3*t^2], [a0 a1 a2 a3]);
    a0 = double(S.a0);
    a1 = double(S.a1);
    a2 = double(S.a2);
    a3 = double(S.a3);
    
    t = 0:dt:t;
    q = a0 + a1*t + a2*t.^2 + a3*t.^3;
end
