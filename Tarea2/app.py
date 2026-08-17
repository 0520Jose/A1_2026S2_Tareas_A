#importaciones
from flask import Flask, jsonify
from flask_cors import CORS
from pyswip import Prolog

#creación de la aplicación Flask y habilitar CORS
app = Flask(__name__)
CORS(app)

#craecion de la instancia de Prolog y cargar el archivo de inventario
prolog = Prolog()
prolog.consult("inventario.pl")

#ruta GET que recibe un item y consulta su inventario en Prolog
@app.route('/api/inventario/<item>', methods=['GET'])
def obtener_inventario(item):
    #consulta Prolog con el item recibido
    query = f"procesar_inventario({item}, TotalItems, InventarioInvertido, InventarioUnico, InventarioOrdenado)"
    #ejecutar la consulta y obtener los resultados
    resultados = list(prolog.query(query))
    
    #i no hay resultados, devolver error 404
    if not resultados:
        return jsonify({"error": "Item no encontrado en el inventario"}), 404
        
    #tomar el primer resultado de la consulta
    resultado = resultados[0]
    
    #devolver los datos del inventario como JSON
    return jsonify({
        "TotalItems": resultado["TotalItems"],
        "InventarioInvertido": [str(x) for x in resultado["InventarioInvertido"]],
        "InventarioUnico": [str(x) for x in resultado["InventarioUnico"]],
        "InventarioOrdenado": [str(x) for x in resultado["InventarioOrdenado"]]
    })

#iniciar el servidor en el puerto 5000 con modo debug activo
if __name__ == '__main__':
    app.run(debug=True, port=5000)