
package com.papeleria;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ProductoServlet")
public class ProductoServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String codigo = request.getParameter("codigo");
        String nombre = request.getParameter("nombre");
        String cantidad = request.getParameter("cantidad");
        String precio = request.getParameter("precio");

        request.setAttribute("codigo", codigo);
        request.setAttribute("nombre", nombre);
        request.setAttribute("cantidad", cantidad);
        request.setAttribute("precio", precio);

        request.getRequestDispatcher("resultado.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect("registrarProducto.jsp");
    }
}