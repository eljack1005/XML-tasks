<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:template match="/">
        <html>
            <head>
                <title>CD Collection</title>
                <style>
                    body {
                        font-family: Arial, sans-serif;
                    }

                    .cd {
                        border: 1px solid black;
                        margin: 10px;
                        padding: 10px;
                        width: 400px;
                    }

                    .expensive {
                        background-color: #ffe6e6;
                    }

                    .cheap {
                        background-color: #e6ffe6;
                    }
                </style>
            </head>

            <body>
                <h1>CD Collection</h1>

                <xsl:for-each select="CATALOG/CD">

                    <xsl:sort select="PRICE"
                              data-type="number"
                              order="descending"/>

                    <div>
                        <xsl:attribute name="class">
                            cd
                            <xsl:choose>
                                <xsl:when test="PRICE &gt;= 10">
                                    expensive
                                </xsl:when>
                                <xsl:otherwise>
                                    cheap
                                </xsl:otherwise>
                            </xsl:choose>
                        </xsl:attribute>

                        <h2>
                            <xsl:value-of select="TITLE"/>
                        </h2>

                        <p>
                            <b>Artist:</b>
                            <xsl:value-of select="ARTIST"/>
                        </p>

                        <p>
                            <b>Country:</b>
                            <xsl:value-of select="COUNTRY"/>
                        </p>

                        <p>
                            <b>Company:</b>
                            <xsl:value-of select="COMPANY"/>
                        </p>

                        <p>
                            <b>Price:</b>
                            $<xsl:value-of select="PRICE"/>
                        </p>

                        <p>
                            <b>Year:</b>
                            <xsl:value-of select="YEAR"/>
                        </p>

                        <p>
                            <b>Category:</b>

                            <xsl:choose>
                                <xsl:when test="PRICE &gt;= 10">
                                    Premium CD
                                </xsl:when>

                                <xsl:otherwise>
                                    Standard CD
                                </xsl:otherwise>
                            </xsl:choose>
                        </p>

                    </div>

                </xsl:for-each>

            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>