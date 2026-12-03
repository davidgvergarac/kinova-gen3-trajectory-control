# Kinova Gen3 Kinematics & Trajectory Planning | Cinemática y Planeación de Trayectorias

![MATLAB](https://img.shields.io/badge/MATLAB-R2020a%2B-orange)
![Simulink](https://img.shields.io/badge/Simulink-Control%20%26%20Simulation-blue)
![Robotics](https://img.shields.io/badge/Robotics-Kinova%20Gen3-green)

## English

MATLAB and Simulink implementation of **forward kinematics, inverse kinematics, analytical Jacobian, homogeneous transformation matrices, and trajectory planning** for a Kinova Gen3 robotic manipulator, including integration templates with the Kinova Kortex MATLAB API.

### Features
- **Forward & Inverse Kinematics:** cinematicaDirectaKinova.m and cinematicaInversaKinova.m computing end-effector pose (X, Y, Z) from joint coordinates and vice versa.
- **Analytical Jacobian & Transforms:** jacobianoAnalitico.m and matrizTransformacion.m for velocity mapping and Denavit-Hartenberg / spatial transformations.
- **Trajectory Planning & Simulation:** planificacionTrayectoria.m and simulacion.slx for joint-space / Cartesian path verification.
- **Hardware Bridge:** Live Scripts (conexion.mlx, prueba.mlx) configured for the Kinova Kortex MATLAB adaptor.

### Repository Structure
- src/ — Core kinematics, Jacobian, trajectory planning MATLAB scripts, Live Scripts (.mlx), and Simulink model (simulacion.slx).
- docs/kinova_api/ — Reference setup documentation for the Kortex MATLAB wrapper.

### Prerequisites (External SDK)
Prebuilt Kinova Kortex C++/MEX binaries (> 300 MB) are intentionally excluded from this repository. To run hardware communication scripts (conexion.mlx), download the official **KINOVA KORTEX MATLAB Simplified API (v2.2.1)** from Kinova Artifactory (see docs/kinova_api/setup.md) and add mex-wrapper/ and simplified_api/ to your MATLAB path.

---

## Español

Implementación en MATLAB y Simulink de **cinemática directa, cinemática inversa, Jacobiano analítico, matrices de transformación homogénea y planeación de trayectorias** para un manipulador robótico Kinova Gen3, junto con scripts de conexión mediante la API Kortex de Kinova.

### Qué incluye
- **Cinemática directa e inversa:** cinematicaDirectaKinova.m y cinematicaInversaKinova.m.
- **Jacobiano analítico y transformaciones:** jacobianoAnalitico.m y matrizTransformacion.m.
- **Planeación y simulación:** planificacionTrayectoria.m y modelo Simulink simulacion.slx.
- **Conexión con robot real:** Live Scripts conexion.mlx y prueba.mlx.

### Requisitos externos
Los binarios compilados del SDK de terceros Kinova Kortex (> 300 MB) fueron excluidos intencionalmente del repositorio. Para ejecutar comunicación con hardware real, descarga la **KINOVA KORTEX MATLAB Simplified API (v2.2.1)** siguiendo docs/kinova_api/setup.md.

---
**Author / Autor:** David Vergara ([GitHub](https://github.com/davidgvergarac)) · **License:** [MIT](LICENSE)