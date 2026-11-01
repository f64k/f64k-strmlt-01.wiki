<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:req="urn:customs.ru:Information:SQDocuments:FTSGoodsArrivalFactInfoReq:5.24.0">
  <!-- Шаблон для типа FTSGoodsArrivalFactInfoReqType -->
  <xsl:template match="req:FTSGoodsArrivalFactInfoReq">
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
                    <b>Передача ФТС России в Роспотребнадзор сведений при фактическом прибытии товара (Запрос)</b>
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
                <xsl:apply-templates select="req:ChainMessageId" />
              </td>
            </tr>
          </table>
          <div class="title marg-top">Сведения о транспортном средстве</div>
          <table class="bordered">
            <tbody>
              <tr class="title">
                <td class="graphMain bordered">Тип транспорта: auto - для автомобильного транспорта, air – для воздушного транспорта, sea – для водного транспорта, rail – для железнодорожного транспорта</td>
                <td class="graphMain bordered">Код типа транспортного средства</td>
                <td class="graphMain bordered">Номер транспортного средства. Указывается для автомобильного ПП</td>
                <td class="graphMain bordered">Название судна. Указывается для морского ПП</td>
                <td class="graphMain bordered">Тип судна. Указывается для морского ПП</td>
                <td class="graphMain bordered">Номер регистрации судна. Указывается для морского ПП</td>
                <td class="graphMain bordered">Номер рейса. Указывается для морского ПП</td>
                <td class="graphMain bordered">Номер ИМО. Указывается для морского ПП</td>
                <td class="graphMain bordered">Знак национальной принадлежности. Указывается для воздушного ПП</td>
                <td class="graphMain bordered">Регистрационные знаки воздушного судна. Указывается для воздушного ПП</td>
                <td class="graphMain bordered">Номер рейса. Указывается для воздушного ПП</td>
                <td class="graphMain bordered">Номер поезда. Указывается для жд ПП</td>
                <td class="graphMain bordered">Номер вагона. Указывается для жд ПП</td>
              </tr>
              <xsl:for-each select="req:TSInfoTransport">
                <xsl:apply-templates select=".">
                  <xsl:with-param name="wdth" select="$w" />
                </xsl:apply-templates>
              </xsl:for-each>
            </tbody>
          </table>
          <div class="title marg-top">Сведения о товарной партии</div>
          <table class="bordered">
            <tbody>
              <tr class="title">
                <td class="graphMain bordered">Идентификатор товарной партии</td>
                <td class="graphMain bordered">Свидетельство о государственной регистрации</td>
                <td class="graphMain bordered">Типографский номер бланка</td>
                <td class="graphMain bordered">Наименование лица, представившего ПИ (организация/ФИО физического лица)</td>
                <td class="graphMain bordered">Адрес лица, представившего ПИ</td>
                <td class="graphMain bordered">Код ТН ВЭД ЕАЭС</td>
                <td class="graphMain bordered">Описание товара</td>
                <td class="graphMain bordered">Наименование изготовителя товара</td>
                <td class="graphMain bordered">Адрес изготовителя товара</td>
                <td class="graphMain bordered">Страна происхождения (при наличии)</td>
                <td class="graphMain bordered">Наименование отправителя товара</td>
                <td class="graphMain bordered">Адрес отправителя товара</td>
                <td class="graphMain bordered">Страна отправления товара</td>
                <td class="graphMain bordered">Страна назначения товара</td>
                <td class="graphMain bordered">Наименование получателя товара</td>
                <td class="graphMain bordered">Адрес получателя товаров</td>
                <td class="graphMain bordered">Назначение товара</td>
                <td class="graphMain bordered">Область применения товара (справочник, для товаров II раздела)</td>
                <td class="graphMain bordered">Номер сертификата о происхождении товара/ сертификат качества/ паспорт безопасности/ удостоверение о качестве/сертификат свободной продажи</td>
                <td class="graphMain bordered">Номер транспортного (перевозочного) документа</td>
                <td class="graphMain bordered">Дата составления транспортного (перевозочного) документа. Заполняется, если заполнен реквизит «Номер транспортного (перевозочного) документа»</td>
                <td class="graphMain bordered">Идентификационные номера контейнеров</td>
              </tr>
              <xsl:for-each select="req:PreliminaryInformationProd">
                <xsl:apply-templates select=".">
                  <xsl:with-param name="wdth" select="$w" />
                </xsl:apply-templates>
              </xsl:for-each>
            </tbody>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Название пункта пропуска</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="req:CheckpointName" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Идентификатор пункта пропуска</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="req:CheckpointId" />
              </td>
            </tr>
          </table>
          <xsl:if test="req:PIId">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Идентификатор ПИ товара в формате GUID (в случае наличия, вне зависимости от корректности ПИ</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="req:PIId" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Признак некорректности ПИ. Возможные значения: ПИ отсутствует; ПИ есть, но не соответствует; ПИ корректна (в случае, если предварительное решение было «требуется оценка (осмотр/досмотр)», «ввоз разрешен. Требуется СКК по месту прибытия»)</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="req:PIIncorrectMark" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Тип ПП. Возможные значения: море, воздух, ж/д, авто</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="req:CheckpointType" />
              </td>
            </tr>
          </table>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа cat_ru:DocumentBaseType -->
  <xsl:template match="req:Certificate">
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
  <!-- Шаблон для типа req:PreliminaryInformationProdType -->
  <xsl:template match="req:PreliminaryInformationProd">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="req:ProdId" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="req:Certificate">
            <xsl:apply-templates select="req:Certificate">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="req:FormNumberId" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="req:DeclarantDetailsName" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="req:DeclarantDetailsAddress" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="req:GoodsTNVED" />
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="req:GoodsDescription">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="req:ProducerName" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="req:ProducerAddress" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="req:OriginCountry" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="req:ProductSenderName" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="req:ExporterAddress" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="req:ProductSenderCountry" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="req:DestinationCountry" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="req:ProductRecipientName" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="req:SubjectAddressDetails" />
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="req:GoodsPurpose">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="req:GoodsUse">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="req:OriginCertificate" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="req:CMRNumber" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="req:CMRDate" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="req:ContainerDetails">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа req:TSInfoTransportType -->
  <xsl:template match="req:TSInfoTransport">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="req:TypeTransport" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="req:TransportKindCode" />
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="req:TransportIdentifier">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="req:ShipName">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="req:ShipType">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="req:ShipRegNumber">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="req:RouteNumberSea">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="req:IMO">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="req:NationalIdentitySign">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="req:JetRegNumber">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="req:RouteNumberAir">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="req:TrainNumber">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="req:VanNumber">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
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
  <xsl:template match="//*[local-name()='FTSGoodsArrivalFactInfoReq']//*" priority="-1">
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