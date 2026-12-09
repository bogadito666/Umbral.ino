 package model;

import java.sql.Timestamp;

public class Lectura {
    private int id;
    private String nombre;
    private String apellido;
    private Timestamp fechaCreacion;
    private int idUsuario;
    private String alertaUsuario;
    private String ipMaquina;
    private double particulasMalas;
    private double co2Aire;
    private double temperaturaAire;
    private double concentracionGases;
    private boolean alertaAmarilla;
    private boolean alertaRoja;
    private boolean alertaAzul;

    public Lectura() {}

    // Getters y Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public String getApellido() { return apellido; }
    public void setApellido(String apellido) { this.apellido = apellido; }

    public Timestamp getFechaCreacion() { return fechaCreacion; }
    public void setFechaCreacion(Timestamp fechaCreacion) { this.fechaCreacion = fechaCreacion; }

    public int getIdUsuario() { return idUsuario; }
    public void setIdUsuario(int idUsuario) { this.idUsuario = idUsuario; }

    public String getAlertaUsuario() { return alertaUsuario; }
    public void setAlertaUsuario(String alertaUsuario) { this.alertaUsuario = alertaUsuario; }

    public String getIpMaquina() { return ipMaquina; }
    public void setIpMaquina(String ipMaquina) { this.ipMaquina = ipMaquina; }

    public double getParticulasMalas() { return particulasMalas; }
    public void setParticulasMalas(double particulasMalas) { this.particulasMalas = particulasMalas; }

    public double getCo2Aire() { return co2Aire; }
    public void setCo2Aire(double co2Aire) { this.co2Aire = co2Aire; }

    public double getTemperaturaAire() { return temperaturaAire; }
    public void setTemperaturaAire(double temperaturaAire) { this.temperaturaAire = temperaturaAire; }

    public double getConcentracionGases() { return concentracionGases; }
    public void setConcentracionGases(double concentracionGases) { this.concentracionGases = concentracionGases; }

    public boolean isAlertaAmarilla() { return alertaAmarilla; }
    public void setAlertaAmarilla(boolean alertaAmarilla) { this.alertaAmarilla = alertaAmarilla; }

    public boolean isAlertaRoja() { return alertaRoja; }
    public void setAlertaRoja(boolean alertaRoja) { this.alertaRoja = alertaRoja; }

    public boolean isAlertaAzul() { return alertaAzul; }
    public void setAlertaAzul(boolean alertaAzul) { this.alertaAzul = alertaAzul; }
}