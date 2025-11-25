/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Filtros;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

/**
 *
 * @author MINEDUCYT
 */
@WebFilter("/*")
public class Filtro implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response,
                         FilterChain chain) throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);

        String uri = req.getRequestURI();
        String ctx = req.getContextPath();

        boolean loggedIn = (session != null && session.getAttribute("usuario") != null);

        boolean isLoginPage = uri.equals(ctx + "/login.jsp");

        boolean isLoginAction =
                uri.equals(ctx + "/Filtro") &&
                "login".equals(req.getParameter("accion"));

        boolean isRegisterAction =
                uri.equals(ctx + "/Filtro") &&
                "registrar".equals(req.getParameter("accion"));

        boolean isResource =
                uri.startsWith(ctx + "/resources/") ||
                uri.endsWith(".css") ||
                uri.endsWith(".js") ||
                uri.endsWith(".png") ||
                uri.endsWith(".jpg") ||
                uri.endsWith(".jpeg") ||
                uri.endsWith(".svg") ||
                uri.endsWith(".woff") ||
                uri.endsWith(".woff2");

        boolean isPublicPage =
                uri.endsWith("index.jsp") ||
                uri.endsWith("registro.jsp");

        if (loggedIn || isLoginPage || isLoginAction || isRegisterAction || isResource || isPublicPage) {
            chain.doFilter(request, response);
        } else {
            res.sendRedirect(ctx + "/login.jsp");
        }
    }
}
