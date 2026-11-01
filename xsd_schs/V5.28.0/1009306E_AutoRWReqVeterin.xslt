<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:arwreqv="urn:customs.ru:Information:SQDocuments:AutoRWReqVeterin:5.27.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0">
  <!-- Шаблон для типа AutoRWReqVeterinType -->
  <xsl:template match="arwreqv:AutoRWReqVeterin">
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
                    <b>Запрос решения Россельхознадзора при фактическом прибытии товара (при отсутствии ПИ или ее корректировки) при перемещении товаров автомобильным и железнодорожным транспортом</b>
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
          <xsl:if test="arwreqv:IDNumber">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Номер идентификатора, полученного заинтересованным лицом в Россельхознадзоре</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="arwreqv:IDNumber" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Идентификатор цепочки обмена сообщениями</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="arwreqv:GUID" />
              </td>
            </tr>
          </table>
          <xsl:if test="arwreqv:VeracitySign">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Признак достоверности сведений</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:choose>
                    <xsl:when test="arwreqv:VeracitySign='true' or arwreqv:VeracitySign='1'">
                      <xsl:text>ДА</xsl:text>
                    </xsl:when>
                    <xsl:when test="arwreqv:VeracitySign='false' or arwreqv:VeracitySign='0'">
                      <xsl:text>НЕТ</xsl:text>
                    </xsl:when>
                    <xsl:otherwise>
                      <xsl:value-of select="arwreqv:VeracitySign" />
                    </xsl:otherwise>
                  </xsl:choose>
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="arwreqv:ImportPermit">
            <div class="title marg-top">Сведения о разрешении на ввоз</div>
            <div>
              <xsl:apply-templates select="arwreqv:ImportPermit">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="arwreqv:VeterinaryPermit">
            <div class="title marg-top">Сведения о ветеринарном сопроводительном документе</div>
            <div>
              <xsl:apply-templates select="arwreqv:VeterinaryPermit">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="arwreqv:TransportDoc">
            <div class="title marg-top">Сведения о транспортном перевозочном документе</div>
            <div>
              <xsl:apply-templates select="arwreqv:TransportDoc">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="arwreqv:ManufacturerDetails">
            <div class="title marg-top">Сведения о предприятии - производителе</div>
            <table class="bordered">
              <tbody>
                <tr class="title">
                  <td class="graphMain bordered">Идентификатор </td>
                  <td class="graphMain bordered">Наименование </td>
                  <td class="graphMain bordered">Регистрационный номер </td>
                  <td class="graphMain bordered">Тип предприятия</td>
                  <td class="graphMain bordered">Адрес </td>
                </tr>
                <xsl:for-each select="arwreqv:ManufacturerDetails">
                  <xsl:apply-templates select=".">
                    <xsl:with-param name="wdth" select="$w" />
                  </xsl:apply-templates>
                </xsl:for-each>
              </tbody>
            </table>
          </xsl:if>
          <xsl:if test="arwreqv:GoodsDescription">
            <div class="title marg-top">Сведения о товаре</div>
            <div>
              <xsl:apply-templates select="arwreqv:GoodsDescription">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="arwreqv:CountryDispatchCode">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Код страны отправления</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="arwreqv:CountryDispatchCode" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="arwreqv:CountryDestinationCode">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Код страны назначения</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="arwreqv:CountryDestinationCode" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="arwreqv:TransportInfo">
            <div class="title marg-top">Сведения о транспортном средстве</div>
            <div>
              <xsl:apply-templates select="arwreqv:TransportInfo">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Место прибытия товаров</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="arwreqv:ArrivaPlace" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Дата и время фактического прибытия</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="arwreqv:ArrivalDate" />
              </td>
            </tr>
          </table>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа arwreqv:GoodsDescriptionType -->
  <xsl:template match="arwreqv:GoodsDescription">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="arwreqv:UUID">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Идентификатор </td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="arwreqv:UUID" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование товара</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="arwreqv:GoodsName" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код ТН ВЭД ЕАЭС</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="arwreqv:TNVED" />
          </td>
        </tr>
      </table>
      <xsl:if test="arwreqv:GrossQuantity">
        <div class="title marg-top">Вес (брутто)</div>
        <div>
          <xsl:apply-templates select="arwreqv:GrossQuantity">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="arwreqv:Volume">
        <div class="title marg-top">Объем (в куб. метрах)</div>
        <div>
          <xsl:apply-templates select="arwreqv:Volume">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="arwreqv:NetWeightQuantity">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Вес товара, нетто (кг)</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="arwreqv:NetWeightQuantity" mode="translate_number" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа RUScat_ru:UnifiedPhysicalMeasureType -->
  <xsl:template match="arwreqv:GrossQuantity">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Количество в единице измерения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="RUScat_ru:MeasuredAmount" mode="translate_number" />
          </td>
        </tr>
      </table>
      <xsl:if test="RUScat_ru:MeasureUnitQualifierName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Условное обозначение единицы измерения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="RUScat_ru:MeasureUnitQualifierName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код единицы измерения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="RUScat_ru:MeasureUnitQualifierCode" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа arwreqv:PermitDocType -->
  <xsl:template match="arwreqv:ImportPermit">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="arwreqv:DocNumber">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Номер документа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="arwreqv:DocNumber" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="arwreqv:DocDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата документа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="arwreqv:DocDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="arwreqv:IssueCountryCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Страна, уполномоченный орган которой выдал ветеринарный сертификат</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="arwreqv:IssueCountryCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа RUScat_ru:RUAddressType -->
  <xsl:template match="arwreqv:ManufacturerAddress">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
		<xsl:for-each select="*">
			<xsl:if test="position()!=1">, </xsl:if>
			<xsl:apply-templates select="."/>
		</xsl:for-each>
    <!--/div-->
  </xsl:template>
  <!-- Шаблон для типа arwreqv:ManufacturerDetailsType -->
  <xsl:template match="arwreqv:ManufacturerDetails">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="arwreqv:UUID" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="arwreqv:ManufacturerName" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="arwreqv:ManufacturerRegNumber" />
        </td>
        <td class="graphMain bordered">
          <xsl:choose>
            <xsl:when test="arwreqv:ManufacturerType='1'">
              <xsl:text>Роль не определена</xsl:text>
            </xsl:when>
            <xsl:when test="arwreqv:ManufacturerType='2'">
              <xsl:text>Бойня (мясокомбинат)</xsl:text>
            </xsl:when>
            <xsl:when test="arwreqv:ManufacturerType='3'">
              <xsl:text>Разделочное предприятие</xsl:text>
            </xsl:when>
            <xsl:when test="arwreqv:ManufacturerType='4'">
              <xsl:text>Холодильник</xsl:text>
            </xsl:when>
            <xsl:otherwise>
              <xsl:value-of select="arwreqv:ManufacturerType" />
            </xsl:otherwise>
          </xsl:choose>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="arwreqv:ManufacturerAddress">
            <xsl:apply-templates select="arwreqv:ManufacturerAddress">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    <!--/div-->
  </xsl:template>
  <!-- Шаблон для типа cat_ru:DocumentBaseType -->
  <xsl:template match="arwreqv:TransportDoc">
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
  <!-- Шаблон для типа arwreqv:TransportInfoType -->
  <xsl:template match="arwreqv:TransportInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код вида транспортного средства </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="arwreqv:TransportModeCode" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Регистрационный номер транспортного средства </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="arwreqv:TransportIdentifier" />
          </td>
        </tr>
      </table>
      <xsl:if test="arwreqv:TrailerID">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Номер прицепа</td>
            <td class="graphMain value" style="width:50%">
              <xsl:for-each select="arwreqv:TrailerID">
                <xsl:value-of select="." />
                <xsl:if test="position()!=last()">
                  <xsl:text>, </xsl:text>
                </xsl:if>
              </xsl:for-each>
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="arwreqv:ContainerID">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Номер контейнера</td>
            <td class="graphMain value" style="width:50%">
              <xsl:for-each select="arwreqv:ContainerID">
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
  <!-- Шаблон для типа arwreqv:PermitDocType -->
  <xsl:template match="arwreqv:VeterinaryPermit">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="arwreqv:DocNumber">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Номер документа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="arwreqv:DocNumber" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="arwreqv:DocDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата документа</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="arwreqv:DocDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="arwreqv:IssueCountryCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Страна, уполномоченный орган которой выдал ветеринарный сертификат</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="arwreqv:IssueCountryCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа RUScat_ru:UnifiedPhysicalMeasureType -->
  <xsl:template match="arwreqv:Volume">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Количество в единице измерения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="RUScat_ru:MeasuredAmount" mode="translate_number" />
          </td>
        </tr>
      </table>
      <xsl:if test="RUScat_ru:MeasureUnitQualifierName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Условное обозначение единицы измерения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="RUScat_ru:MeasureUnitQualifierName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код единицы измерения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="RUScat_ru:MeasureUnitQualifierCode" />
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
  <xsl:template match="//*[local-name()='AutoRWReqVeterin']//*" priority="-1">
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