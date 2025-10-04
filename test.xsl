<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:template match="/">
    <html>
      <head>
        <title>Student Table</title>
        <style>
          body {
            background-color: #e0f7fa;
            font-family: Arial, sans-serif;
            text-align: center;
            margin-top: 50px;
          }
          table {
            margin: 0 auto;
            border-collapse: collapse;
            width: 50%;
            box-shadow: 0 0 8px #999;
          }
          th, td {
            border: 1px solid #444;
            padding: 8px;
          }
          th {
            background-color: #00796b;
            color: white;
          }
          tr:nth-child(even) {
            background-color: #f2f2f2;
          }
        </style>
      </head>

      <body>
        <h2>Student Information</h2>
        <table>
          <tr>
            <th>Roll</th>
            <th>Name</th>
            <th>Course</th>
          </tr>

         
          <xsl:for-each select="students/student">
            <tr>
              <td><xsl:value-of select="roll"/></td>
              <td><xsl:value-of select="name"/></td>
              <td><xsl:value-of select="course"/></td>
            </tr>
          </xsl:for-each>
        </table>
      </body>
    </html>
  </xsl:template>

</xsl:stylesheet>
