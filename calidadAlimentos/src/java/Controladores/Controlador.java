/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controladores;

import java.util.List;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import ModeloDAO.ProductoDAO;
import ModeloDAO.TipoFallaDAO;
import ModeloDAO.RevisionDAO;
import ModeloDAO.UsuarioDAO;
import Interfaces.CRUDProducto;
import Interfaces.CRUDTipoFalla;
import Interfaces.CRUDRevision;
import Interfaces.CRUDUsuario;
import Modelo.Producto;
import Modelo.TipoFalla;
import Modelo.Revision;
import Modelo.Usuario;


/**
 *
 * @author MINEDUCYT
 */



@WebServlet("/Controlador")
public class Controlador extends HttpServlet {
    private static final long serialVersionUID = 1L;

    CRUDProducto prodDao = new ProductoDAO();
    CRUDTipoFalla tfDao = new TipoFallaDAO();
    CRUDRevision revDao = new RevisionDAO();
    CRUDUsuario usuarioDao = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");
        if (accion == null) accion = "dashboard";

        switch (accion) {

            case "login":
                request.getRequestDispatcher("login.jsp").forward(request, response);
                break;

            case "logout":
                HttpSession session = request.getSession(false);
                if (session != null) session.invalidate();
                response.sendRedirect("login.jsp");
                break;

            case "dashboard":
                cargarDashboard(request, response);
                break;

            case "nuevoProducto":
                request.getRequestDispatcher("/WEB-INF/nuevoProducto.jsp").forward(request, response);
                break;

            case "editarProducto":
                int idE = Integer.parseInt(request.getParameter("id"));
                request.setAttribute("producto", prodDao.obtener(idE));
                request.getRequestDispatcher("/WEB-INF/editarProducto.jsp").forward(request, response);
                break;

            case "eliminarProducto":
                int idD = Integer.parseInt(request.getParameter("id"));
                prodDao.eliminar(idD);
                response.sendRedirect("Controlador?accion=dashboard");
                break;

            case "nuevaRevision":
                request.setAttribute("productos", prodDao.listar());
                request.setAttribute("tipos", tfDao.listar());
                request.getRequestDispatcher("/WEB-INF/nuevaRevision.jsp").forward(request, response);
                break;

            default:
                response.sendRedirect("Controlador?accion=dashboard");
        }
    }

    // ★★★★★ NUEVO MÉTODO PRINCIPAL DEL SISTEMA ★★★★★
    private void cargarDashboard(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            List<Producto> productos = prodDao.listar();
            List<TipoFalla> tipos = tfDao.listar();
            List<Revision> revisiones = revDao.listar();

            request.setAttribute("productos", productos);
            request.setAttribute("tipos", tipos);
            request.setAttribute("revisiones", revisiones);

            // ¿Es petición AJAX?
            String ajax = request.getHeader("X-Requested-With");

            if ("XMLHttpRequest".equals(ajax)) {
                request.getRequestDispatcher("/WEB-INF/dashboard-content.jsp")
                       .forward(request, response);
            } else {
                request.getRequestDispatcher("/WEB-INF/dashboard.jsp")
                       .forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Error al cargar el dashboard: " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String accion = request.getParameter("accion");

        // LOGIN
        if ("login".equals(accion)) {
            String username = request.getParameter("username");
            String password = request.getParameter("password");

            Usuario usuario = usuarioDao.login(username, password);

            if (usuario != null) {
                HttpSession session = request.getSession();
                session.setAttribute("usuario", usuario);
                session.setAttribute("username", usuario.getUsername());
                session.setAttribute("rol", usuario.getRol());
                response.sendRedirect("Controlador?accion=dashboard");
            } else {
                request.setAttribute("error", "Usuario o contraseña incorrectos");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }
            return;
        }

        // AGREGAR PRODUCTO
        if ("agregarProducto".equals(accion)) {
            Producto p = new Producto();
            p.setNombre(request.getParameter("nombre"));
            p.setCodigo(request.getParameter("codigo"));
            p.setLote(request.getParameter("lote"));
            p.setFecha_produccion(request.getParameter("fecha_produccion"));
            p.setFecha_vencimiento(request.getParameter("fecha_vencimiento"));
            p.setProveedor(request.getParameter("proveedor"));

            try { p.setPeso(Double.parseDouble(request.getParameter("peso"))); }
            catch (Exception e) { p.setPeso(0); }

            p.setUnidad_medida(request.getParameter("unidad_medida"));
            p.setEstado(request.getParameter("estado") != null ? request.getParameter("estado") : "ACTIVO");

            prodDao.agregar(p);
            response.sendRedirect("Controlador?accion=dashboard");
            return;
        }

        // EDITAR PRODUCTO
        if ("editarProducto".equals(accion)) {
            Producto p = new Producto();

            p.setProducto_id(Integer.parseInt(request.getParameter("producto_id")));
            p.setNombre(request.getParameter("nombre"));
            p.setCodigo(request.getParameter("codigo"));
            p.setLote(request.getParameter("lote"));
            p.setFecha_produccion(request.getParameter("fecha_produccion"));
            p.setFecha_vencimiento(request.getParameter("fecha_vencimiento"));
            p.setProveedor(request.getParameter("proveedor"));

            try { p.setPeso(Double.parseDouble(request.getParameter("peso"))); }
            catch (Exception e){ p.setPeso(0); }

            p.setUnidad_medida(request.getParameter("unidad_medida"));
            p.setEstado(request.getParameter("estado"));

            prodDao.editar(p);
            response.sendRedirect("Controlador?accion=dashboard");
            return;
        }

        // AGREGAR TIPO FALLA
        if ("agregarTipoFalla".equals(accion)) {
            TipoFalla t = new TipoFalla();
            t.setNombre(request.getParameter("nombre"));
            t.setDescripcion(request.getParameter("descripcion"));
            tfDao.agregar(t);
            response.sendRedirect("Controlador?accion=dashboard");
            return;
        }

        // AGREGAR REVISION
        if ("agregarRevision".equals(accion)) {
            Revision r = new Revision();

            r.setProducto_id(Integer.parseInt(request.getParameter("producto_id")));

            String tip = request.getParameter("tipofalla_id");
            r.setTipofalla_id((tip == null || tip.isEmpty()) ? null : Integer.parseInt(tip));

            r.setInspector(request.getParameter("inspector"));

            String fecha = request.getParameter("fecha_revision");
            r.setFecha_revision((fecha == null || fecha.isEmpty()) ? 
                                java.time.LocalDateTime.now().toString() : fecha);

            r.setResultado(request.getParameter("resultado"));
            r.setObservaciones(request.getParameter("observaciones"));

            try {
                r.setCantidad_muestra(Integer.parseInt(request.getParameter("cantidad_muestra")));
            } catch (Exception e) {
                r.setCantidad_muestra(1);
            }

            revDao.agregar(r);
            response.sendRedirect("Controlador?accion=dashboard");
        }
    }
}
