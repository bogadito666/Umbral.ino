package controller;

import dao.LecturaDAO;
import model.Lectura;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.Locale;

@WebServlet("/LecturaServlet")
public class LecturaServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private LecturaDAO dao = new LecturaDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            Lectura l = new Lectura();

            // 1. Datos del Usuario / Dispositivo
            l.setNombre(request.getParameter("nombre") != null ? request.getParameter("nombre") : "ESP32_Sensor");
            l.setApellido(request.getParameter("apellido") != null ? request.getParameter("apellido") : "Nodo_1");

            String idUserStr = request.getParameter("idUsuario");
            l.setIdUsuario(idUserStr != null ? Integer.parseInt(idUserStr) : 1);

            l.setAlertaUsuario(request.getParameter("alertaUsuario"));
            l.setIpMaquina(request.getRemoteAddr());

            // 2. Variables enviadas por el ESP32
            double particulas = Double.parseDouble(request.getParameter("particulasMalas"));
            double co2 = Double.parseDouble(request.getParameter("co2Aire"));
            double temp = Double.parseDouble(request.getParameter("temperaturaAire"));
            double gases = Double.parseDouble(request.getParameter("concentracionGases"));

            l.setParticulasMalas(particulas);
            l.setCo2Aire(co2);
            l.setTemperaturaAire(temp);
            l.setConcentracionGases(gases);

            // 3. Lógica Automática de Alertas corregida según rangos OMS
            boolean aRoja = "true".equals(request.getParameter("alertaRoja"))
                    || particulas > 35.0 || co2 >= 1000.0 || gases > 50.0;

            boolean aAmarilla = !aRoja && ("true".equals(request.getParameter("alertaAmarilla"))
                    || (particulas > 15.0 && particulas <= 35.0)
                    || (co2 > 700.0 && co2 < 1000.0));

            boolean aAzul = !aRoja && !aAmarilla;

            l.setAlertaAmarilla(aAmarilla);
            l.setAlertaRoja(aRoja);
            l.setAlertaAzul(aAzul);

            // 4. Inserción en BD
            boolean guardado = dao.insertar(l);

            if (guardado) {
                response.setStatus(HttpServletResponse.SC_OK);
                response.getWriter().write("OK: Lectura guardada correctamente");
            } else {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                response.getWriter().write("ERROR: No se pudo guardar en BD");
            }

        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.getWriter().write("ERROR en formato de datos: " + e.getMessage());
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json; charset=UTF-8");
        Lectura ultima = dao.obtenerUltima();

        if (ultima != null) {
            String json = String.format(Locale.US,
                "{\"hayDatos\":true,\"id\":%d,\"particulas\":%.2f,\"co2\":%.2f,\"temperatura\":%.2f,\"gases\":%.2f,\"amarilla\":%b,\"roja\":%b,\"azul\":%b}",
                ultima.getId(),
                ultima.getParticulasMalas(),
                ultima.getCo2Aire(),
                ultima.getTemperaturaAire(),
                ultima.getConcentracionGases(),
                ultima.isAlertaAmarilla(),
                ultima.isAlertaRoja(),
                ultima.isAlertaAzul()
            );
            response.getWriter().write(json);
        } else {
            response.getWriter().write("{\"hayDatos\":false}");
        }
    }
}