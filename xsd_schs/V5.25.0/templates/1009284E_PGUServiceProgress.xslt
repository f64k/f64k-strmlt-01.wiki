<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:pgusp="urn:customs.ru:Information:SQDocuments:PGUServiceProgress:5.25.0">
  <!-- Шаблон для типа PGUServiceProgressType -->
  <xsl:template match="pgusp:PGUServiceProgress">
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
                    <b>Ход исполнения услуги по ведению реестра банков, обладающих правом выдачи банковских гарантий</b>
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
          </xsl:if>
          <xsl:if test="cat_ru:INNSign">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">ИНН владельца МЧД</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="cat_ru:INNSign" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="pgusp:EPGU_Details">
            <div class="title marg-top">Системные данные из ЕПГУ</div>
            <div>
              <xsl:apply-templates select="pgusp:EPGU_Details">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="pgusp:Documents">
            <div class="title marg-top">Документы</div>
            <table class="bordered">
              <tbody>
                <tr class="title">
                  <td class="graphMain bordered">Наименование документа</td>
                  <td class="graphMain bordered">Номер документа</td>
                  <td class="graphMain bordered">Дата документа</td>
                  <td class="graphMain bordered">Файл документа (при наличии)</td>
                </tr>
                <xsl:for-each select="pgusp:Documents">
                  <xsl:apply-templates select=".">
                    <xsl:with-param name="wdth" select="$w" />
                  </xsl:apply-templates>
                </xsl:for-each>
              </tbody>
            </table>
          </xsl:if>
          <xsl:if test="pgusp:RequestState">
            <div class="title marg-top">Состояние запроса</div>
            <table class="bordered">
              <tbody>
                <tr class="title">
                  <td class="graphMain bordered">Код таможенного органа – поставщика услуги</td>
                  <td class="graphMain bordered">Тип запроса</td>
                  <td class="graphMain bordered">Код состояния запроса</td>
                  <td class="graphMain bordered">Имя состояния запроса</td>
                  <td class="graphMain bordered">Комментарий</td>
                </tr>
                <xsl:for-each select="pgusp:RequestState">
                  <xsl:apply-templates select=".">
                    <xsl:with-param name="wdth" select="$w" />
                  </xsl:apply-templates>
                </xsl:for-each>
              </tbody>
            </table>
          </xsl:if>
          <xsl:if test="pgusp:Payment">
            <div class="title marg-top">Информация о начислении</div>
            <div>
              <xsl:apply-templates select="pgusp:Payment">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа cat_ru:CustomsType -->
  <xsl:template match="pgusp:Department">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код таможенного органа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="cat_ru:Code" />
          </td>
        </tr>
      </table>
      <xsl:if test="cat_ru:OfficeName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование таможенного органа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_ru:OfficeName" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа pgusp:DocumentType -->
  <xsl:template match="pgusp:Documents">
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
          <xsl:apply-templates select="pgusp:File">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа pgusp:EPGU_DetailsType -->
  <xsl:template match="pgusp:EPGU_Details">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код транзакции</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pgusp:TransactionCode" />
          </td>
        </tr>
      </table>
      <xsl:if test="pgusp:ServiceCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код цели услуги</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="pgusp:ServiceCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="pgusp:ApplicationSourceSystemID">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Идентификатор заявления на ЕПГУ</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="pgusp:ApplicationSourceSystemID" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="pgusp:Department">
        <div class="title marg-top">Подразделение, в которое предоставляется заявка</div>
        <div>
          <xsl:apply-templates select="pgusp:Department">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер заявления на АПС "Электронные Госуслуги"</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pgusp:ApplicationID" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа pgusp:FileType -->
  <xsl:template match="pgusp:File">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Имя файла</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pgusp:FileName" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Оригинальное расширение файла в формате RFC-2046</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pgusp:OriginalFileMime" />
          </td>
        </tr>
      </table>
      <!--table>
        <tr>
          <td class="annot graphMain" style="width:50%">Содержимое файла в формате base64</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pgusp:Content" />
          </td>
        </tr>
      </table-->
      <xsl:if test="pgusp:Comment">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Комментарий</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="pgusp:Comment" />
            </td>
          </tr>
        </table>
      </xsl:if>
    <!--/div-->
  </xsl:template>
  <!-- Шаблон для типа pgusp:PaymentType -->
  <xsl:template match="pgusp:Payment">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">УИН (уникальный идентификатор начисления)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pgusp:UIN" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Назначение платежа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="pgusp:Description" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа pgusp:RequestStateType -->
  <xsl:template match="pgusp:RequestState">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="pgusp:CustomsCode" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="pgusp:RequestType" mode="translate_number" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="pgusp:State" mode="translate_number" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="pgusp:StateName" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="pgusp:Comment" />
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
  <xsl:template match="//*[local-name()='PGUServiceProgress']//*" priority="-1">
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