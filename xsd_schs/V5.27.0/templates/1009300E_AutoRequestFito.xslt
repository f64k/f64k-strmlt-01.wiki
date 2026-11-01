<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:arf="urn:customs.ru:Information:SQDocuments:AutoRequestFito:5.24.0">
  <!-- Шаблон для типа AutoRequestFitoType -->
  <xsl:template match="arf:AutoRequestFito">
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
                    <b>Запрос подтверждения Россельхознадзором принятых ФТС России решений или принятие Россельхознадзором нового решения при перемещении товаров автомобильным или железнодорожным транспортом</b>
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
                <xsl:apply-templates select="arf:GUID" />
              </td>
            </tr>
          </table>
          <xsl:if test="arf:Decision">
            <div class="title marg-top">Принятое решение</div>
            <div>
              <xsl:apply-templates select="arf:Decision">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="arf:Certificate">
            <div class="title marg-top">Фитосанитарный сертификат страны-экспортера</div>
            <div>
              <xsl:apply-templates select="arf:Certificate">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="arf:Importer">
            <div class="title marg-top">Импортер (получатель)</div>
            <div>
              <xsl:apply-templates select="arf:Importer">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="arf:Exporter">
            <div class="title marg-top">Экспортер (отправитель)</div>
            <div>
              <xsl:apply-templates select="arf:Exporter">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="arf:GoodsDescription">
            <div class="title marg-top">Сведения о подкарантинной продукции</div>
            <div>
              <xsl:apply-templates select="arf:GoodsDescription">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Код пограничного пункта пропуска места ввоза товаров </td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="arf:BorderPointCode" />
              </td>
            </tr>
          </table>
          <xsl:if test="arf:BorderPointName">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Наименование пункта пропуска</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="arf:BorderPointName" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Код страны отправления</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="arf:CountryDispatchCode" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Код страны назначения</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="arf:CountryDestinationCode" />
              </td>
            </tr>
          </table>
          <xsl:if test="arf:TransportInfo">
            <div class="title marg-top">Сведения о транспортном средстве</div>
            <div>
              <xsl:apply-templates select="arf:TransportInfo">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="arf:Waybill">
            <div class="title marg-top">Товарно-транспортная накладная (ТТН)</div>
            <div>
              <xsl:apply-templates select="arf:Waybill">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="arf:DisinfectionInfo">
            <div class="title marg-top">Информация об обеззараживании </div>
            <div>
              <xsl:apply-templates select="arf:DisinfectionInfo">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="arf:Act">
            <div class="title marg-top">Выданный акт</div>
            <div>
              <xsl:apply-templates select="arf:Act">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа arf:ActType -->
  <xsl:template match="arf:Act">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер выданного акта</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="arf:DocumentNumber" />
          </td>
        </tr>
      </table>
      <xsl:if test="arf:DocumentDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата документа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="arf:DocumentDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="arf:InspectionResultReport">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Описание причины решения «ввоз запрещен»</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="arf:InspectionResultReport" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа arf:CertificateType -->
  <xsl:template match="arf:Certificate">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер документа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="arf:DocumentNumber" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата документа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="arf:DocumentDate" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Буквенный код страны, выдавшей сертификат</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="arf:FitoCountryCode" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа arf:DecisionType -->
  <xsl:template match="arf:Decision">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Тип решения: 1- Владивосток - "ввоз разрешен"(низкий риск),"ввоз разрешен.подлежит досмотру в спец.оборудованных и оснащенных местах"(низкий/высокий риск); "ввоз запрещен"(низкий/высокий риск) (+акт АГФК); 2 - Эксперимент - "ввоз разрешен" (низкий риск); "ввоз разрешен, подлежит карантинному фитосанитарному контролю (надзору) по месту доставки" (низкий/высокий риск) (+акт АГФК); "ввоз запрещен" (низкий/высокий риск) (+акт АГФК); 3 - Страна - "ввоз разрешен" (низкий риск); "ввоз разрешен. Подлежит досмотру.КФК" (низкий /высокий риск); "ввоз запрещен"(низкий/высокий риск)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="arf:Type" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа arf:DisinfectionInfoType -->
  <xsl:template match="arf:DisinfectionInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="arf:DateDisinfection">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата обеззараживания</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="arf:DateDisinfection" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="arf:Method">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Метод</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="arf:Method" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="arf:Chemical">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Химикат</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="arf:Chemical" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="arf:TemperatureTimes">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Температура и время</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="arf:TemperatureTimes" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="arf:Concentration">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Концентрация</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="arf:Concentration" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="arf:Additionalinfo">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дополнительная информация</td>
            <td class="graphMain value" style="width:50%">
              <xsl:for-each select="arf:Additionalinfo">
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
  <!-- Шаблон для типа arf:OrganizationType -->
  <xsl:template match="arf:Exporter">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование организации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="arf:OrganizationName" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Адрес организации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="arf:Address" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа arf:GoodsDescriptionType -->
  <xsl:template match="arf:GoodsDescription">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование подкарантинной продукции</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="arf:ProductName" />
          </td>
        </tr>
      </table>
      <xsl:if test="arf:TNVED">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код ТН ВЭД ЕАЭС</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="arf:TNVED" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Вес товара брутто (кг)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="arf:GrossWeightQuantity" mode="translate_number" />
          </td>
        </tr>
      </table>
      <xsl:if test="arf:NetWeightQuantity">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Вес товара нетто (кг)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="arf:NetWeightQuantity" mode="translate_number" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="arf:Volume">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Объем товара в м3</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="arf:Volume" mode="translate_number" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="arf:OriginCountry">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Страна происхождения товаров</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="arf:OriginCountry" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Маркировка товара</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="arf:Labeling" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа arf:OrganizationType -->
  <xsl:template match="arf:Importer">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование организации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="arf:OrganizationName" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Адрес организации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="arf:Address" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа arf:TransportInfoType -->
  <xsl:template match="arf:TransportInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код вида транспортного средства </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="arf:TransportModeCode" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Идентификатор. Номер транспортного средства, наименование судна, номер авиарейса, номер поезда, номер железнодорожного вагона (платформ, цистерн и т.п.)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="arf:TransportIdentifier" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа cat_ru:DocumentBaseType -->
  <xsl:template match="arf:Waybill">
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
  <xsl:template match="//*[local-name()='AutoRequestFito']//*" priority="-1">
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