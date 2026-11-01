<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:ctif="urn:customs.ru:Information:SQDocuments:CreateTPOInfo:5.24.0">
  <!-- Шаблон для типа CreateTPOInfoType -->
  <xsl:template match="ctif:CreateTPOInfo">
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
                    <b>Сведения об оформленном ТПО</b>
                  </font>
                </td>
              </tr>
            </tbody>
          </table>
          <br />
          <!--<table>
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
          </xsl:if>-->
          <xsl:if test="ctif:TPOID">
            <div class="title marg-top">Идентифицирующие параметры документа ТПО/ТР</div>
            <div>
              <xsl:apply-templates select="ctif:TPOID">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <div class="title marg-top">Информация о платежном документе</div>
          <table class="bordered">
            <tbody>
              <tr class="title">
                <td class="graphMain bordered">Наименование документа</td>
                <td class="graphMain bordered">Номер документа</td>
                <td class="graphMain bordered">Дата документа</td>
                <td class="graphMain bordered">Сумма платежа</td>
                <td class="graphMain bordered">Цифровой код валюты суммы платежа</td>
              </tr>
              <xsl:for-each select="ctif:PayDocInfo">
                <xsl:apply-templates select=".">
                  <xsl:with-param name="wdth" select="$w" />
                </xsl:apply-templates>
              </xsl:for-each>
            </tbody>
          </table>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа ctif:PayDocInfoType -->
  <xsl:template match="ctif:PayDocInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:value-of select="cat_ru:PrDocumentName" />
        </td>
        <td class="graphMain bordered">
          <xsl:value-of select="cat_ru:PrDocumentNumber" />
        </td>
        <td class="graphMain bordered">
          <xsl:call-template name="russian_date">
            <xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate" />
          </xsl:call-template>
        </td>
        <td class="graphMain bordered">
          <xsl:value-of select="translate(ctif:PaymentAmount, '.', ',')" />
        </td>
        <td class="graphMain bordered">
          <xsl:value-of select="ctif:PaymentCurrencyCode" />
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа ctif:TPOIDType -->
  <xsl:template match="ctif:TPOID">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Индикатор типа документа ТПО/ТР</td>
          <td class="value graphMain" style="width:50%">
            <xsl:choose>
              <xsl:when test="ctif:TPOIndicator='0'">
                <xsl:text>ТПО</xsl:text>
              </xsl:when>
              <xsl:when test="ctif:TPOIndicator='1'">
                <xsl:text>ТР</xsl:text>
              </xsl:when>
              <xsl:otherwise>
                <xsl:value-of select="ctif:TPOIndicator" />
              </xsl:otherwise>
            </xsl:choose>
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код таможенного органа, зарегистрировавшего документ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:value-of select="ctif:CustomsCode" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата регистрации документа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:call-template name="russian_date">
              <xsl:with-param name="dateIn" select="ctif:RegistrationDate" />
            </xsl:call-template>
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Типографский номер бланка ТПО/ТР</td>
          <td class="value graphMain" style="width:50%">
            <xsl:value-of select="ctif:OrderNumber" />
          </td>
        </tr>
      </table>
    </div>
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