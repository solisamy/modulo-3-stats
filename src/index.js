const { DynamoDBClient, GetItemCommand } = require("@aws-sdk/client-dynamodb");
const { unmarshall } = require("@aws-sdk/util-dynamodb");

const client = new DynamoDBClient({});

// Headers obligatorios para que el Frontend no falle
const corsHeaders = {
    "Access-Control-Allow-Origin": "*",
    "Access-Control-Allow-Methods": "GET, OPTIONS",
    "Content-Type": "application/json"
};

exports.handler = async (event) => {
    // 1. Obtener el código de la URL (ej: /stats/auvB38)
    const code = event.pathParameters?.code;

    if (!code) {
        return {
            statusCode: 400,
            headers: corsHeaders,
            body: JSON.stringify({ error: "Falta el código" })
        };
    }

    try {
        // 2. Traer el dato crudo de DynamoDB
        const command = new GetItemCommand({
            TableName: process.env.TABLE_NAME, 
            Key: {
                code: { S: code }
            }
        });

        const response = await client.send(command);

        if (!response.Item) {
            return {
                statusCode: 404,
                headers: corsHeaders,
                body: JSON.stringify({ error: "Link no encontrado" })
            };
        }

        // 3. LIMPIEZA DE DATOS (La parte mágica)
        // 'unmarshall' convierte { visit_history: { L: [ { S: "fecha" } ] } }
        // en algo simple: { visit_history: [ "fecha" ] }
        const item = unmarshall(response.Item);

        // 4. PROCESAMIENTO ESTADÍSTICO
        const history = item.visit_history || [];
        const statsPerDay = {};

        history.forEach(fullTimestamp => {
            // fullTimestamp llega como "2025-11-28T20:56:04.769Z"
            // Cortamos en la 'T' para obtener solo "2025-11-28"
            // (Aseguramos que sea string por si acaso)
            const dateStr = String(fullTimestamp);
            const dateOnly = dateStr.split('T')[0]; 

            if (statsPerDay[dateOnly]) {
                statsPerDay[dateOnly]++;
            } else {
                statsPerDay[dateOnly] = 1;
            }
        });

        // 5. RESPUESTA FINAL
        return {
            statusCode: 200,
            headers: corsHeaders,
            body: JSON.stringify({
                code: item.code,
                original_url: item.originalUrl,
                total_visits: item.visits || 0,
                // Esto es lo que usará el frontend para la gráfica:
                stats_per_day: statsPerDay 
            })
        };

    } catch (error) {
        console.error("Error procesando estadísticas:", error);
        return {
            statusCode: 500,
            headers: corsHeaders,
            body: JSON.stringify({ error: "Error interno del servidor" })
        };
    }
};