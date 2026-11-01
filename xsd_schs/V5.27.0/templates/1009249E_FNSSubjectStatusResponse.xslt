<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:ss_res="urn:customs.ru:Information:SQDocuments:FNSSubjectStatusResponse:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0">
  <!-- Шаблон для типа FNSSubjectStatusResponseType -->
  <xsl:template match="ss_res:FNSSubjectStatusResponse">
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
                    <b>Данные из Постконтроля</b>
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
          <div class="title marg-top">Сведения об организации</div>
          <table class="bordered">
            <tbody>
              <tr class="title">
                <td class="graphMain bordered">ИНН - Индивидуальный номер налогоплательщика</td>
                <td class="graphMain bordered">Отсутствуют ограничения (резерв)</td>
                <td class="graphMain bordered">Присутствуют ограничения для ликвидации</td>
                <td class="graphMain bordered">Примечание</td>
                <td class="graphMain bordered">Таможенный орган</td>
              </tr>
              <xsl:for-each select="ss_res:Organizations">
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
  <!-- Шаблон для типа ss_res:OrganizationType -->
  <xsl:template match="ss_res:Organizations">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:value-of select="ss_res:INN" />
        </td>
        <td class="graphMain bordered">
          <xsl:choose>
            <xsl:when test="ss_res:LicvidationMark='true' or ss_res:LicvidationMark='1'">
              <xsl:text>ДА</xsl:text>
            </xsl:when>
            <xsl:when test="ss_res:LicvidationMark='false' or ss_res:LicvidationMark='0'">
              <xsl:text>НЕТ</xsl:text>
            </xsl:when>
            <xsl:otherwise>
              <xsl:value-of select="ss_res:LicvidationMark" />
            </xsl:otherwise>
          </xsl:choose>
        </td>
        <td class="graphMain bordered">
          <xsl:choose>
            <xsl:when test="ss_res:LimitsExists='true' or ss_res:LimitsExists='1'">
              <xsl:text>ДА</xsl:text>
            </xsl:when>
            <xsl:when test="ss_res:LimitsExists='false' or ss_res:LimitsExists='0'">
              <xsl:text>НЕТ</xsl:text>
            </xsl:when>
            <xsl:otherwise>
              <xsl:value-of select="ss_res:LimitsExists" />
            </xsl:otherwise>
          </xsl:choose>
        </td>
        <td class="graphMain bordered">
          <xsl:value-of select="ss_res:Note" />
        </td>
        <td class="graphMain bordered">
          <xsl:value-of select="ss_res:Customs" />
        </td>
      </tr>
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