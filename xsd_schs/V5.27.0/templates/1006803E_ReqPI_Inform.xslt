<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:catpi_ru="urn:customs.ru:Information:PriorInformation:PriorCommonAggregateTypes:5.27.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:rpii="urn:customs.ru:Information:PriorInformation:ReqPI_Inform:5.27.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
  <!-- Шаблон для типа ReqPI_InformType -->
  <xsl:template match="rpii:ReqPI_Inform">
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
                    <b>Запрос на предоставление предварительной информации</b>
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
                <xsl:apply-templates select="cat_ru:DocumentID" />
              </td>
            </tr>
          </table>
          <xsl:if test="cat_ru:RefDocumentID">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="cat_ru:RefDocumentID" />
                </td>
              </tr>
            </table>
          </xsl:if-->
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Код таможенного органа</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="rpii:CustomsCode" />
              </td>
            </tr>
          </table>
          <xsl:if test="rpii:TransportRegNumber">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Регистрационный номер ТС</td>
                <td class="graphMain value" style="width:50%">
                  <xsl:for-each select="rpii:TransportRegNumber">
                    <xsl:value-of select="." />
                    <xsl:if test="position()!=last()">
                      <xsl:text>, </xsl:text>
                    </xsl:if>
                  </xsl:for-each>
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="rpii:ContainerNumber">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Номер контейнера</td>
                <td class="graphMain value" style="width:50%">
                  <xsl:for-each select="rpii:ContainerNumber">
                    <xsl:value-of select="." />
                    <xsl:if test="position()!=last()">
                      <xsl:text>, </xsl:text>
                    </xsl:if>
                  </xsl:for-each>
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="rpii:DocumentInfo">
            <div class="title marg-top">Сведения о документах</div>
            <table class="bordered">
              <tbody>
                <tr class="title">
                  <td class="graphMain bordered">Наименование документа</td>
                  <td class="graphMain bordered">Номер документа</td>
                  <td class="graphMain bordered">Дата документа</td>
                  <td class="graphMain bordered">Код вида представляемого документа</td>
                </tr>
                <xsl:for-each select="rpii:DocumentInfo">
                  <xsl:apply-templates select=".">
                    <xsl:with-param name="wdth" select="$w" />
                  </xsl:apply-templates>
                </xsl:for-each>
              </tbody>
            </table>
          </xsl:if>
          <xsl:choose>
			<xsl:when test="rpii:TIR_ID">
			  <xsl:if test="rpii:TIR_ID">
				<div class="title marg-top">Номер книжки МДП</div>
				<div>
				  <xsl:apply-templates select="rpii:TIR_ID">
					<xsl:with-param name="wdth" select="$w" />
				  </xsl:apply-templates>
				</div>
			  </xsl:if>
			</xsl:when>
			<xsl:when test="rpii:PI_RegID">
			  <table>
				<tr>
				  <td class="annot graphMain" style="width:50%">Идентификатор запрашиваемой предварительной информации</td>
				  <td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="rpii:PI_RegID" />
				  </td>
				</tr>
			  </table>
			</xsl:when>
		  </xsl:choose>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа rpii:DocsInfoType -->
  <xsl:template match="rpii:DocumentInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="cat_ru:PrDocumentName" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="cat_ru:PrDocumentNumber" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="rpii:PresentedDocumentModeCode" />
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа catpi_ru:TIR_IDType -->
  <xsl:template match="rpii:TIR_ID">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер книжки МДП</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="catpi_ru:TIRID" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Серия книжки МДП</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="catpi_ru:TIRSeries" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер белого листа книжки МДП</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="catpi_ru:TIRWhitePageNumber" />
          </td>
        </tr>
      </table>
      <xsl:if test="catpi_ru:TIRGreenPageNumber">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Номер зеленого листа книжки МДП</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="catpi_ru:TIRGreenPageNumber" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Идентификационный номер держателя книжки МДП</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="catpi_ru:TIRHolder" />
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
  <xsl:template match="//*[local-name()='ReqPI_Inform']//*" priority="-1">
    <xsl:variable name="xpath">
      <xsl:call-template name="get_xpath">
        <xsl:with-param name="node" select="current()" />
      </xsl:call-template>
    </xsl:variable>
    <element xml_node="{$xpath}">
      <xsl:apply-templates />
    </element>
  </xsl:template>
  <xsl:template name="get_xpath">
    <xsl:param name="node" select="." />
    <xsl:variable name="xpath">
      <xsl:for-each select="$node/ancestor-or-self::*">
        <xsl:variable name="name">
          <xsl:value-of select="name()" />
        </xsl:variable>
        <xsl:variable name="pos">
          <xsl:value-of select="count(node()/parent::*/preceding-sibling::*[name()=$name])" />
        </xsl:variable>
        <xsl:choose>
          <xsl:when test="position()=last()">
            <xsl:value-of select="concat($name,'[',$pos,']')" />
          </xsl:when>
          <xsl:otherwise>
            <xsl:value-of select="concat($name,'[',$pos,']','/')" />
          </xsl:otherwise>
        </xsl:choose>
      </xsl:for-each>
    </xsl:variable>
    <xsl:value-of select="$xpath" />
  </xsl:template>
  <xsl:template match="*" mode="date">
    <xsl:variable name="xpath_date">
      <xsl:call-template name="get_xpath">
        <xsl:with-param name="node" select="." />
      </xsl:call-template>
    </xsl:variable>
    <element xml_node="{$xpath_date}">
      <xsl:call-template name="russian_date">
        <xsl:with-param name="dateIn" select="." />
      </xsl:call-template>
    </element>
  </xsl:template>
  <xsl:template match="*" mode="russian_date">
    <xsl:variable name="xpath_date">
      <xsl:call-template name="get_xpath">
        <xsl:with-param name="node" select="." />
      </xsl:call-template>
    </xsl:variable>
    <element xml_node="{$xpath_date}">
      <xsl:call-template name="russian_date">
        <xsl:with-param name="dateIn" select="." />
      </xsl:call-template>
    </element>
  </xsl:template>
  <xsl:template match="*" mode="translate_number">
    <xsl:variable name="xpath_date">
      <xsl:call-template name="get_xpath">
        <xsl:with-param name="node" select="." />
      </xsl:call-template>
    </xsl:variable>
    <element xml_node="{$xpath_date}">
      <xsl:value-of select="translate(.,'.', ',')" />
    </element>
  </xsl:template>
</xsl:stylesheet>