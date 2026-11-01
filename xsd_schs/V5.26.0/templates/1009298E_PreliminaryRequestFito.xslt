<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:prf="urn:customs.ru:Information:SQDocuments:PreliminaryRequestFito:5.24.0">
  <!-- Шаблон для типа PreliminaryRequestFitoType -->
  <xsl:template match="prf:PreliminaryRequestFito">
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
                    <b>Запрос предварительного решения по предварительной информации, переданной  ФТС России в Россельхознадзор</b>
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
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Идентификатор цепочки сообщений</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="prf:GUID" />
              </td>
            </tr>
          </table>
          <xsl:if test="prf:Certificate">
            <div class="title marg-top">Фитосанитарный сертификат страны-экспортера</div>
            <div>
              <xsl:apply-templates select="prf:Certificate">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="prf:Importer">
            <div class="title marg-top">Импортер (получатель)</div>
            <div>
              <xsl:apply-templates select="prf:Importer">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="prf:Exporter">
            <div class="title marg-top">Экспортер (отправитель)</div>
            <div>
              <xsl:apply-templates select="prf:Exporter">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="prf:GoodsDescription">
            <div class="title marg-top">Сведения о подкарантинной продукции</div>
            <div>
              <xsl:apply-templates select="prf:GoodsDescription">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Код пограничного пункта пропуска места ввоза товаров </td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="prf:BorderPointCode" />
              </td>
            </tr>
          </table>
          <xsl:if test="prf:UnloadingLocationDetails">
            <div class="title marg-top">Сведения о месте разгрузки товаров</div>
            <div>
              <xsl:apply-templates select="prf:UnloadingLocationDetails">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Код страны отправления</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="prf:CountryDispatchCode" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Код страны назначения</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="prf:CountryDestinationCode" />
              </td>
            </tr>
          </table>
          <xsl:if test="prf:TransportInfo">
            <div class="title marg-top">Сведения о транспортном средстве</div>
            <div>
              <xsl:apply-templates select="prf:TransportInfo">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="prf:Waybill">
            <div class="title marg-top">Товарно-транспортная накладная (ТТН)</div>
            <div>
              <xsl:apply-templates select="prf:Waybill">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="prf:DisinfectionInfo">
            <div class="title marg-top">Информация об обеззараживании </div>
            <div>
              <xsl:apply-templates select="prf:DisinfectionInfo">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа prf:CertificateType -->
  <xsl:template match="prf:Certificate">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер документа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="prf:DocumentNumber" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата документа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="prf:DocumentDate" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Буквенный код страны, выдавшей сертификат</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="prf:FitoCountryCode" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа prf:DisinfectionInfoType -->
  <xsl:template match="prf:DisinfectionInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="prf:DateDisinfection">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата обеззараживания</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="prf:DateDisinfection" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="prf:Method">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Метод</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="prf:Method" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="prf:Chemical">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Химикат</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="prf:Chemical" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="prf:TemperatureTimes">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Температура и время</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="prf:TemperatureTimes" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="prf:Concentration">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Концентрация</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="prf:Concentration" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="prf:Additionalinfo">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дополнительная информация</td>
            <td class="graphMain value" style="width:50%">
              <xsl:for-each select="prf:Additionalinfo">
                <xsl:value-of select="." />
                <xsl:if test="position()!=last()">
                  <xsl:text>, </xsl:text>
                </xsl:if>
              </xsl:for-each>
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа prf:OrganizationType -->
  <xsl:template match="prf:Exporter">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование организации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="prf:OrganizationName" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Адрес организации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="prf:Address" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа prf:GoodsDescriptionType -->
  <xsl:template match="prf:GoodsDescription">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование подкарантинной продукции</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="prf:ProductName" />
          </td>
        </tr>
      </table>
      <xsl:if test="prf:TNVED">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код ТН ВЭД ЕАЭС</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="prf:TNVED" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Вес товара брутто (кг)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="prf:GrossWeightQuantity" mode="translate_number" />
          </td>
        </tr>
      </table>
      <xsl:if test="prf:NetWeightQuantity">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Вес товара нетто (кг)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="prf:NetWeightQuantity" mode="translate_number" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="prf:Volume">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Объем товара в м3</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="prf:Volume" mode="translate_number" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="prf:OriginCountry">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Страна происхождения товаров</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="prf:OriginCountry" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Маркировка товара</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="prf:Labeling" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа prf:OrganizationType -->
  <xsl:template match="prf:Importer">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование организации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="prf:OrganizationName" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Адрес организации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="prf:Address" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа prf:TransportInfoType -->
  <xsl:template match="prf:TransportInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код вида транспортного средства </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="prf:TransportModeCode" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Идентификатор. Номер транспортного средства, наименование судна, номер авиарейса, номер поезда, номер железнодорожного вагона (платформ, цистерн и т.п.)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="prf:TransportIdentifier" />
          </td>
        </tr>
      </table>
      <xsl:if test="prf:TransportMeansNationalityCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Буквенный код страны принадлежности транспортного средства по классификатору стран мира</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="prf:TransportMeansNationalityCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа prf:CargoLocationDetailsType -->
  <xsl:template match="prf:UnloadingLocationDetails">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование места</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="prf:PlaceName" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="prf:EventDate" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа cat_ru:DocumentBaseType -->
  <xsl:template match="prf:Waybill">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="cat_ru:PrDocumentName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование документа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_ru:PrDocumentName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="cat_ru:PrDocumentNumber">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Номер документа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_ru:PrDocumentNumber" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="cat_ru:PrDocumentDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата документа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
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
  <xsl:template match="//*[local-name()='PreliminaryRequestFito']//*" priority="-1">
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