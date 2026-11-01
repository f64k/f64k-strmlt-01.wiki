<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:mrk="urn:customs.ru:Information:CustomsDocuments:Marking:5.24.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
  <!-- Шаблон для типа MarkingType -->
  <xsl:template match="mrk:Marking">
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
                    <b>Результаты сверки данных ДТ и системы маркировки</b>
                  </font>
                </td>
              </tr>
            </tbody>
          </table>
          <br />
          <!--table>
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
          </xsl:if-->
          <xsl:if test="mrk:SendDate">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Дата документа</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:call-template name="russian_date">
                    <xsl:with-param name="dateIn" select="mrk:SendDate" />
                  </xsl:call-template>
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="mrk:Goods">
            <div class="title marg-top">Описание товаров ДТ</div>
            <table class="bordered">
              <tbody>
                <tr class="title">
                  <td class="graphMain bordered" align="center">Порядковый номер товара</td>
                  <td class="graphMain bordered" align="center">Наименование товара</td>
                  <td class="graphMain bordered" align="center">Код товара по ТН ВЭД ЕАЭС</td>
                  <td class="graphMain bordered" align="center">Количество нанесенных идентификационных знаков</td>
                  <td class="graphMain bordered" align="center">Признак проведения контроля инспектором</td>
                  <td class="graphMain bordered" align="center">Комментарий</td>
                  <td class="graphMain bordered" align="center">Описание упаковок</td>
                </tr>
                <xsl:for-each select="mrk:Goods">
                  <xsl:apply-templates select="."/>
                </xsl:for-each>
              </tbody>
            </table>
          </xsl:if>
          <xsl:if test="mrk:Comments">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Комментарии</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:value-of select="mrk:Comments" />
                </td>
              </tr>
            </table>
          </xsl:if>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа mrk:GoodsType -->
  <xsl:template match="mrk:Goods">
      <tr>
        <td class="graphMain bordered" valign="top">
          <xsl:value-of select="mrk:GoodsNumber" />
        </td>
        <td class="graphMain bordered" valign="top">
          <xsl:value-of select="mrk:GoodsDescription" />
        </td>
        <td class="graphMain bordered" valign="top">
          <xsl:value-of select="mrk:GoodsTNVEDCode" />
        </td>
        <td class="graphMain bordered" valign="top">
          <xsl:value-of select="translate(mrk:Quantity, '.', ',')" />
        </td>
        <td class="graphMain bordered" valign="top">
          <xsl:choose>
            <xsl:when test="mrk:InspectorMark='true' or mrk:InspectorMark='1'">
              <xsl:text>ЕСТЬ</xsl:text>
            </xsl:when>
            <xsl:when test="mrk:InspectorMark='false' or mrk:InspectorMark='0'">
              <xsl:text>НЕТ</xsl:text>
            </xsl:when>
            <xsl:otherwise>
              <xsl:value-of select="mrk:InspectorMark" />
            </xsl:otherwise>
          </xsl:choose>
        </td>
        <td class="graphMain bordered" valign="top">
          <xsl:value-of select="mrk:Comment" />
        </td>
        <td class="graphMain bordered" valign="top">
          <xsl:if test="mrk:Pack">
           <xsl:for-each select="mrk:Pack">
               <xsl:if test="mrk:ID"><xsl:text>ID: </xsl:text><xsl:value-of select="mrk:ID"/></xsl:if>
               <xsl:if test="mrk:ID and (mrk:MarkingKind or mrk:IdFound)"><xsl:text>,</xsl:text><br/></xsl:if>
               <xsl:if test="mrk:MarkingKind"><xsl:text>Вид маркировки: </xsl:text><xsl:value-of select="mrk:MarkingKind"/></xsl:if>
               <xsl:if test="(mrk:ID or mrk:MarkingKind) and mrk:IdFound"><xsl:text>,</xsl:text><br/></xsl:if>
               <xsl:if test="mrk:IdFound"><xsl:text>ID найден в системе: </xsl:text>
				  <xsl:choose>
					<xsl:when test="mrk:IdFound='true' or mrk:IdFound='1'">
					  <xsl:text>ДА</xsl:text>
					</xsl:when>
					<xsl:when test="mrk:IdFound='false' or mrk:IdFound='0'">
					  <xsl:text>НЕТ</xsl:text>
					</xsl:when>
					<xsl:otherwise>
					  <xsl:value-of select="mrk:IdFound" />
					</xsl:otherwise>
				  </xsl:choose>
               </xsl:if>
			   <xsl:if test="position()!=last()">;<br/><br/></xsl:if> 
           </xsl:for-each>
          </xsl:if>
        </td>
      </tr>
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