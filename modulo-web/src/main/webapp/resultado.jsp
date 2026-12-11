
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Producto registrado</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f2f4f7;
            padding: 30px;
        }

        .contenedor {
            max-width: 500px;
            margin: 50px auto;
            padding: 30px;
            background: white;
            border-radius: 10px;
        }

        h1 {
            color: #263b59;
            text-align: center;
        }

        .dato {
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }

        a {
            display: inline-block;
            margin-top: 20px;
            padding: 12px;
            background-color: #263b59;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
    </style>
</head>

<body>

    <div class="contenedor">

        <h1>¡Producto recibido!</h1>

        <p>Los datos enviados desde el formulario son:</p>

        <div class="dato">
            <strong>Código:</strong>
            <%= request.getAttribute("codigo") %>
        </div>

        <div class="dato">
            <strong>Nombre:</strong>
            <%= request.getAttribute("nombre") %>
        </div>

        <div class="dato">
            <strong>Cantidad:</strong>
            <%= request.getAttribute("cantidad") %>
        </div>

        <div class="dato">
            <strong>Precio:</strong>
            $<%= request.getAttribute("precio") %>
        </div>

        <a href="registrarProducto.jsp">Registrar otro producto</a>
        <a href="index.jsp">Volver al inicio</a>

    </div>

</body>
</html>
