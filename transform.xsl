<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <html lang="ru">
            <head>
                <meta charset="UTF-8"/>
                <title>XML to HTML Table</title>
                <style>
                    body {
                        font-family: 'Inter', -apple-system, sans-serif;
                        background: #f4f7f6;
                        color: #333;
                        display: flex;
                        justify-content: center;
                        align-items: center;
                        min-height: 100vh;
                        margin: 0;
                    }
                    .container {
                        background: white;
                        padding: 40px;
                        border-radius: 20px;
                        box-shadow: 0 10px 30px rgba(0,0,0,0.05);
                        width: 90%;
                        max-width: 800px;
                    }
                    table {
                        width: 100%;
                        border-collapse: collapse;
                        overflow: hidden;
                        border-radius: 12px;
                        border: 1px solid #e0e0e0;
                    }
                    th, td {
                        padding: 15px 20px;
                        text-align: left;
                        border: 1px solid #e0e0e0;
                    }
                    thead th {
                        background: #f8fafd;
                        color: #666;
                        font-weight: 600;
                        text-transform: uppercase;
                        font-size: 0.85rem;
                        letter-spacing: 0.05em;
                    }
                    .summary-header {
                        background: #3498db;
                        color: white;
                        font-weight: 700;
                        text-align: center;
                        font-size: 1.1rem;
                    }
                    tbody tr:nth-child(even) {
                        background-color: #f2f2f2;
                    }
                    tbody tr:hover {
                        background-color: #ebf5fb;
                        transition: background 0.3s;
                    }
                    .label-header {
                        text-align: center;
                        font-weight: bold;
                        background: #f9f9f9;
                    }
                </style>
            </head>
            <body>
                <div class="container">
                    <table>
                        <thead>
                            <tr>
                                <th colspan="2" class="summary-header">
                                    Всего элементов: <xsl:value-of select="count(items/element)"/>
                                </th>
                            </tr>
                            <tr>
                                <th class="label-header">Тип</th>
                                <th class="label-header">Наименование</th>
                            </tr>
                        </thead>
                        <tbody>
                            <xsl:for-each select="items/element">
                                <tr>
                                    <td><xsl:value-of select="@name"/></td>
                                    <td><xsl:value-of select="@value"/></td>
                                </tr>
                            </xsl:for-each>
                        </tbody>
                    </table>
                </div>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
