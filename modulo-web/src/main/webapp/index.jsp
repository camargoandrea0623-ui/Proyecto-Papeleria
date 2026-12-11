
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Proyecto Papelería</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f2f4f7;
            margin: 0;
            padding: 0;
            text-align: center;
        }

        header {
            background-color: #263b59;
            color: white;
            padding: 25px;
        }

        main {
            margin: 50px auto;
            background: white;
            padding: 30px;
            max-width: 650px;
            border-radius: 10px;
        }

        a {
            display: inline-block;
            background-color: #263b59;
            color: white;
            padding: 12px 20px;
            margin: 10px;
            text-decoration: none;
            border-radius: 5px;
        }

        a:hover {
            background-color: #405d83;
        }
    </style>
</head>
<body>

    <header>
        <h1>Proyecto Papelería</h1>
        <p>Sistema de gestión de papelería</p>
    </header>

    <main>
        <h2>Bienvenido</h2>
        <p>Administra la información de los productos de tu papelería.</p>

        <a href="productos.jsp">Consultar productos</a>
        <a href="registrarProducto.jsp">Registrar producto</a>
    </main>

</body>
</html>
