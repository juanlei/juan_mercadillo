<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/inventario">
        <html lang="es">
        <head>
            <meta charset="UTF-8"/>
            <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
            <title>Catálogo del Mercadillo</title>
            <style>
                body { 
                    font-family: 'Segoe UI', Roboto, Arial, sans-serif; 
                    background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%); 
                    padding: 40px 20px; 
                    min-height: 100vh;
                    margin: 0;
                }
                h1 {
                    text-align: center;
                    color: #2c3e50;
                    font-size: 2.5rem;
                    margin-bottom: 40px;
                    text-transform: uppercase;
                    letter-spacing: 1px;
                }
                .contenedor { 
                    display: flex; 
                    flex-wrap: wrap; 
                    gap: 30px; 
                    justify-content: center; 
                    max-width: 1200px;
                    margin: 0 auto;
                }
                .tarjeta { 
                    background: white; 
                    padding: 25px; 
                    width: 260px; 
                    border-radius: 16px;
                    box-shadow: 0 4px 15px rgba(0,0,0,0.06);
                    transition: transform 0.3s ease, box-shadow 0.3s ease;
                    display: flex;
                    flex-direction: column;
                    border: 1px solid #f9f9f9;
                }
                .tarjeta:hover {
                    transform: translateY(-8px);
                    box-shadow: 0 12px 25px rgba(0,0,0,0.15);
                }
                .badge-categoria {
                    background-color: #3498db;
                    color: white;
                    padding: 6px 14px;
                    border-radius: 20px;
                    font-size: 12px;
                    font-weight: bold;
                    text-transform: uppercase;
                    align-self: flex-start;
                    margin-bottom: 12px;
                }
                .tarjeta h2 {
                    font-size: 1.2rem;
                    color: #333;
                    margin: 5px 0 15px 0;
                    line-height: 1.4;
                    flex-grow: 1;
                }
                .tarjeta p {
                    margin: 6px 0;
                    color: #555;
                    font-size: 14px;
                }
                .precio { 
                    color: #27ae60; 
                    font-size: 32px; 
                    font-weight: 900; 
                    margin: 20px 0 10px 0; 
                    text-align: center;
                }
                .qr-box { 
                    text-align: center; 
                    margin-top: auto; 
                    padding-top: 15px;
                    border-top: 1px dashed #e0e0e0;
                }
                .qr-box img {
                    border-radius: 8px;
                    padding: 5px;
                    background: #fff;
                    border: 1px solid #eee;
                }
            </style>
        </head>
        <body>
            <h1>Inventario del Mercadillo</h1>
            <div class="contenedor">
                <xsl:for-each select="objeto">
                    <div class="tarjeta">
                        <span class="badge-categoria"><xsl:value-of select="categoria"/></span>
                        <h2><xsl:value-of select="nombre"/></h2>
                        <p>🛍️ Estado: <strong><xsl:value-of select="estado"/></strong></p>
                        <p>👤 Vendedor: <xsl:value-of select="propietario"/></p>
                        <p class="precio"><xsl:value-of select="precio"/></p>
                        
                        <div class="qr-box">
                            <img src="https://api.qrserver.com/v1/create-qr-code/?size=120x120&amp;data=http://nuestraweb.local/item_{id}&amp;format=svg" alt="QR del producto"/>
                            <p style="margin-top: 8px; color: #888;"><small>ID: <xsl:value-of select="id"/></small></p>
                        </div>
                    </div>
                </xsl:for-each>
            </div>
        </body>
        </html>
    </xsl:template>
</xsl:stylesheet>