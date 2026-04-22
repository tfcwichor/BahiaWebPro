<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Bahía Producciones | Registro</title>
        <style>
            body { 
                font-family: 'Segoe UI', sans-serif; 
                background-color: #eef2f7; 
                display: flex; 
                justify-content: center; 
                padding-top: 50px; 
            }
            .box { 
                background: white; 
                padding: 30px; 
                border-radius: 15px; 
                box-shadow: 0 10px 25px rgba(0,0,0,0.1); 
                width: 350px; 
            }
            h2 { 
                color: #0d6efd; 
                text-align: center; 
                margin-top: 10px;
            }
            label {
                font-weight: bold;
                color: #555;
                font-size: 0.9em;
            }
            input, select { 
                width: 100%; 
                padding: 12px; 
                margin: 10px 0 20px 0; 
                border: 1px solid #ccc; 
                border-radius: 8px; 
                box-sizing: border-box; 
            }
            input[type="submit"] { 
                background: #0d6efd; 
                color: white; 
                border: none; 
                cursor: pointer; 
                font-weight: bold; 
                font-size: 1em;
                transition: background 0.3s;
            }
            input[type="submit"]:hover { 
                background: #0a58ca; 
            }
            .jsp-info {
                text-align: center; 
                color: #666; 
                font-size: 0.8em; 
                background: #f8f9fa;
                padding: 5px;
                border-radius: 5px;
            }
        </style>
    </head>
    <body>
        <div class="box">
            <%-- ELEMENTO JSP: Requisito de la guía para mostrar contenido dinámico --%>
            <div class="jsp-info">
                Servidor activo: <%= new java.util.Date() %>
            </div>

            <h2>Bahía Producciones</h2>
            
            <%-- El método POST cumple con el lineamiento de la evidencia --%>
            <form action="ProcesarRegistro" method="POST">
                
                <label>Nombre del Cliente:</label>
                <input type="text" name="cliente" placeholder="Ej. Juan Pérez" required>

                <label>Tipo de Servicio:</label>
                <select name="servicio">
                    <option value="Sonido En Vivo">Sonido En Vivo</option>
                    <option value="Iluminación Robótica">Iluminación Robótica</option>
                    <option value="Efectos Especiales">Efectos Especiales</option>
                    <option value="Pantallas LED">Pantallas LED</option>
                </select>

                <label>Fecha del Evento:</label>
                <input type="date" name="fecha" required>

                <input type="submit" value="Finalizar Registro">
            </form>
        </div>
    </body>
</html>
