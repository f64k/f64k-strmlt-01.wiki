<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:rwd="urn:customs.ru:Information:SQDocuments:ReqWoodDecl:5.24.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
  <!-- Шаблон для типа ReqWoodDeclType -->
  <xsl:template match="rwd:ReqWoodDecl">
    <xsl:param name="w" select="190" />
    <html>
      <head>
        <style>
                  body {
                  background: #cccccc;
                  }

                  div
                  {
                  white-space: normal;
                  }

                  div.page {
                  margin: 10px auto;
                  margin-top: 6pt;
                  margin-bottom: 6pt;
                  padding: 10mm 10mm 10mm 20mm;
                  background: #ffffff;
                  border: solid 1pt #000000;
                  }

                  .marg-top
                  {
                  margin-top:5mm;
                  }

                  table
                  {
                  width: 100%;
                  border: 0;
                  empty-cells: show;
                  border-collapse: collapse;
                  margin-top: 1px;
                  }

                  table.border tr td
                  {
                  border: 1px solid windowtext;
                  }

                  .value
                  {
                  border-bottom: solid 1px black;
                  font-family: Arial;
                  font-size: 11pt;
                  font-style: italic;
                  }

                  .annot
                  {
                  font-family: Arial;
                  font-size: 11pt;
                  }


                  .title
                  {
                  font-weight:bold;
                  font-family: Arial;
                  font-size: 11pt;
                  }

                  tr.title td
                  {
                  font-weight:bold;
                  font-family: Arial;
                  font-size: 9pt;
                  }



                  .bordered { border-collapse: collapse; }
                  td.bordered
                  {
                  border: solid 1px windowtext;
                  }

                  td.graphMain
                  {
                  vertical-align:top;
                  }
                  td.value.graphMain
                  {
                  vertical-align:bottom;
                  }
                </style>
      </head>
      <body>
        <div class="page" style="width: {$w}mm;">
          <table>
            <tbody>
              <tr>
                <td align="center" class="title">
                  <font size="4">
                    <b>Запрос выписки из Декларации о сделке с древесиной</b>
                  </font>
                </td>
              </tr>
            </tbody>
          </table>
          <br />
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Уникальный идентификатор документа</td>
              <td class="value graphMain" style="width:50%">
                <xsl:value-of select="cat_ru:DocumentID" />
              </td>
            </tr>
          </table>
          <xsl:if test="cat_ru:RefDocumentID">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:value-of select="cat_ru:RefDocumentID" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="rwd:BuyerINN">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">ИНН покупателя</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:value-of select="rwd:BuyerINN" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">ИНН продавца</td>
              <td class="value graphMain" style="width:50%">
                <xsl:value-of select="rwd:SallerINN" />
              </td>
            </tr>
          </table>
          <xsl:if test="rwd:WoodDeclNumber">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Номер декларации о сделке с древесиной</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:value-of select="rwd:WoodDeclNumber" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="rwd:PrDocumentNumber">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Номер иного документа</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:value-of select="rwd:PrDocumentNumber" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="rwd:ConclusionDate">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Дата заключения / поступления</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:call-template name="russian_date">
                    <xsl:with-param name="dateIn" select="rwd:ConclusionDate" />
                  </xsl:call-template>
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="rwd:IncomeDate">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Дата ввода в систему</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:call-template name="russian_date">
                    <xsl:with-param name="dateIn" select="rwd:IncomeDate" />
                  </xsl:call-template>
                </td>
              </tr>
            </table>
          </xsl:if>
        </div>
      </body>
    </html>
  </xsl:template>
  <xsl:template name="russian_date">
    <xsl:param name="dateIn" />
    <xsl:choose>
      <xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
        <xsl:value-of select="substring($dateIn,9,2)" />
        <xsl:text>.</xsl:text>
        <xsl:value-of select="substring($dateIn,6,2)" />
        <xsl:text>.</xsl:text>
        <xsl:value-of select="substring($dateIn,1,4)" />
      </xsl:when>
      <xsl:otherwise>
        <xsl:value-of select="$dateIn" />
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
</xsl:stylesheet>