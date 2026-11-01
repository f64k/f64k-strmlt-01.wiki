<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:iareqv="urn:customs.ru:Information:SQDocuments:InspectionActReq:5.18.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0">
  <!-- Шаблон для типа InspectionActReqType -->
  <xsl:template match="iareqv:InspectionActReqVeterin">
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
                    <b>Запрос подтверждения получения Акта ветеринарно-санитарного досмотра</b>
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
              <td class="annot graphMain" style="width:50%">Идентификатор цепочки обмена сообщениями</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="iareqv:GUID" />
              </td>
            </tr>
          </table>
          <xsl:if test="iareqv:Act">
            <div class="title marg-top">Акт ветеринарно-санитарного досмотра </div>
            <div>
              <xsl:apply-templates select="iareqv:Act">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="iareqv:CustomsPerson">
            <div class="title marg-top">Должностное лицо таможенного органа</div>
            <div>
              <xsl:apply-templates select="iareqv:CustomsPerson">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="iareqv:CargoOwnerRepresentative">
            <div class="title marg-top">Сведения о представителе владельца груза</div>
            <div>
              <xsl:apply-templates select="iareqv:CargoOwnerRepresentative">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Дата и время проведения досмотра</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="iareqv:InspectionDate" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Место проведения досмотра</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="iareqv:InspectionPlace" />
              </td>
            </tr>
          </table>
          <xsl:if test="iareqv:UUID">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Идентификатор товара </td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="iareqv:UUID" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Наименование товара</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="iareqv:GoodsName" />
              </td>
            </tr>
          </table>
          <xsl:if test="iareqv:VeterinaryDoc">
            <div class="title marg-top">Сведения о ветеринарном документе</div>
            <div>
              <xsl:apply-templates select="iareqv:VeterinaryDoc">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="iareqv:TransportDoc">
            <div class="title marg-top">Сведени о  товарно-транспортном документе</div>
            <div>
              <xsl:apply-templates select="iareqv:TransportDoc">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="iareqv:PackageQuantity">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Количество грузовых мест</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="iareqv:PackageQuantity" mode="translate_number" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Вес товара, брутто (кг)</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="iareqv:GrossWeightQuantity" mode="translate_number" />
              </td>
            </tr>
          </table>
          <xsl:if test="iareqv:TransportInfo">
            <div class="title marg-top">Сведения о транспортном средстве</div>
            <div>
              <xsl:apply-templates select="iareqv:TransportInfo">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Код страны отправления</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="iareqv:CountryDispatchCode" />
              </td>
            </tr>
          </table>
          <xsl:if test="iareqv:OriginCountryCode">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Код страны происхождения</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="iareqv:OriginCountryCode" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Наименование отправителя</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="iareqv:ConsignorName" />
              </td>
            </tr>
          </table>
          <xsl:if test="iareqv:Consignee">
            <div class="title marg-top">Сведения о получателе</div>
            <div>
              <xsl:apply-templates select="iareqv:Consignee">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="iareqv:ConformityGoodsType">
            <div class="title marg-top">Соответствие товара показателям</div>
            <div>
              <xsl:apply-templates select="iareqv:ConformityGoodsType">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Иные сведения (N пломбы, отсутствие клинических признаков заболевания у животных, наличие трупов животных, посторонние вложения и т.д.)</td>
              <td class="graphMain value" style="width:50%">
                <xsl:for-each select="iareqv:Other">
                  <xsl:value-of select="." />
                  <xsl:if test="position()!=last()">
                    <xsl:text>, </xsl:text>
                  </xsl:if>
                </xsl:for-each>
              </td>
            </tr>
          </table>
          <xsl:if test="iareqv:CustomsRepresentative">
            <div class="title marg-top">Представитель подразделения таможенного органа</div>
            <div>
              <xsl:apply-templates select="iareqv:CustomsRepresentative">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <div class="title marg-top">Присутствующие должностные лица</div>
          <table class="bordered">
            <tbody>
              <tr class="title">
                <td class="graphMain bordered">Фамилия</td>
                <td class="graphMain bordered">Имя</td>
                <td class="graphMain bordered">Отчество</td>
                <td class="graphMain bordered">Должность</td>
              </tr>
              <xsl:for-each select="iareqv:OfficialsPresent">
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
  <!-- Шаблон для типа iareqv:DocType -->
  <xsl:template match="iareqv:Act">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер документа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="iareqv:DocNumber" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата документа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="iareqv:DocDate" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа iareqv:AutoTransportType -->
  <xsl:template match="iareqv:AutoTransport">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер транспортного средства</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="iareqv:TransportIdentifier" />
          </td>
        </tr>
      </table>
      <xsl:if test="iareqv:TrailerID">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Идентификатор прицепа</td>
            <td class="graphMain value" style="width:50%">
              <xsl:for-each select="iareqv:TrailerID">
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
  <!-- Шаблон для типа iareqv:CargoOwnerRepresentativeType -->
  <xsl:template match="iareqv:CargoOwnerRepresentative">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Фамилия </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="iareqv:PersonSurname" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Имя </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="iareqv:PersonName" />
          </td>
        </tr>
      </table>
      <xsl:if test="iareqv:PersonMiddleName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="iareqv:PersonMiddleName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="iareqv:PersonPost">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Должность</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="iareqv:PersonPost" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="iareqv:AttorneyNumber">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Номер доверенности</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="iareqv:AttorneyNumber" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="iareqv:AttorneyDate">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Дата доверенности</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="iareqv:AttorneyDate" mode="russian_date" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа iareqv:ConformityGoods -->
  <xsl:template match="iareqv:ConformityGoodsType">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Соответствие товара
товаросопроводительным
документам</td>
          <td class="value graphMain" style="width:50%">
            <xsl:choose>
              <xsl:when test="iareqv:ConformityGoodsSign='1'">
                <xsl:text>Соответствует</xsl:text>
              </xsl:when>
              <xsl:when test="iareqv:ConformityGoodsSign='2'">
                <xsl:text>Не соответствует</xsl:text>
              </xsl:when>
              <xsl:when test="iareqv:ConformityGoodsSign='3'">
                <xsl:text>Не определено</xsl:text>
              </xsl:when>
              <xsl:otherwise>
                <xsl:value-of select="iareqv:ConformityGoodsSign" />
              </xsl:otherwise>
            </xsl:choose>
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Температура внутри транспортного
 средства (контейнера)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:choose>
              <xsl:when test="iareqv:TempInsideSign='1'">
                <xsl:text>Соответствует</xsl:text>
              </xsl:when>
              <xsl:when test="iareqv:TempInsideSign='2'">
                <xsl:text>Не соответствует</xsl:text>
              </xsl:when>
              <xsl:when test="iareqv:TempInsideSign='3'">
                <xsl:text>Не определено</xsl:text>
              </xsl:when>
              <xsl:otherwise>
                <xsl:value-of select="iareqv:TempInsideSign" />
              </xsl:otherwise>
            </xsl:choose>
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Температура товара
 (термометрия животных)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:choose>
              <xsl:when test="iareqv:TempGoodsSign='1'">
                <xsl:text>Соответствует</xsl:text>
              </xsl:when>
              <xsl:when test="iareqv:TempGoodsSign='2'">
                <xsl:text>Не соответствует</xsl:text>
              </xsl:when>
              <xsl:when test="iareqv:TempGoodsSign='3'">
                <xsl:text>Не определено</xsl:text>
              </xsl:when>
              <xsl:otherwise>
                <xsl:value-of select="iareqv:TempGoodsSign" />
              </xsl:otherwise>
            </xsl:choose>
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Органолептические показатели</td>
          <td class="value graphMain" style="width:50%">
            <xsl:choose>
              <xsl:when test="iareqv:OrganolepticSign='1'">
                <xsl:text>Соответствуют</xsl:text>
              </xsl:when>
              <xsl:when test="iareqv:OrganolepticSign='2'">
                <xsl:text>Не соответствуют</xsl:text>
              </xsl:when>
              <xsl:when test="iareqv:OrganolepticSign='3'">
                <xsl:text>Не определено</xsl:text>
              </xsl:when>
              <xsl:otherwise>
                <xsl:value-of select="iareqv:OrganolepticSign" />
              </xsl:otherwise>
            </xsl:choose>
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата выработки</td>
          <td class="value graphMain" style="width:50%">
            <xsl:choose>
              <xsl:when test="iareqv:ProductDateSign='1'">
                <xsl:text>Соответствует</xsl:text>
              </xsl:when>
              <xsl:when test="iareqv:ProductDateSign='2'">
                <xsl:text>Не соответствует</xsl:text>
              </xsl:when>
              <xsl:when test="iareqv:ProductDateSign='3'">
                <xsl:text>Не определено</xsl:text>
              </xsl:when>
              <xsl:otherwise>
                <xsl:value-of select="iareqv:ProductDateSign" />
              </xsl:otherwise>
            </xsl:choose>
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Срок реализации (хранения)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:choose>
              <xsl:when test="iareqv:BestBeforeSign='1'">
                <xsl:text>Соответствует</xsl:text>
              </xsl:when>
              <xsl:when test="iareqv:BestBeforeSign='2'">
                <xsl:text>Не соответствует</xsl:text>
              </xsl:when>
              <xsl:when test="iareqv:BestBeforeSign='3'">
                <xsl:text>Не определено</xsl:text>
              </xsl:when>
              <xsl:otherwise>
                <xsl:value-of select="iareqv:BestBeforeSign" />
              </xsl:otherwise>
            </xsl:choose>
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Маркировка</td>
          <td class="value graphMain" style="width:50%">
            <xsl:choose>
              <xsl:when test="iareqv:MarkingSign='1'">
                <xsl:text>Соответствует</xsl:text>
              </xsl:when>
              <xsl:when test="iareqv:MarkingSign='2'">
                <xsl:text>Не соответствует</xsl:text>
              </xsl:when>
              <xsl:when test="iareqv:MarkingSign='3'">
                <xsl:text>Не определено</xsl:text>
              </xsl:when>
              <xsl:otherwise>
                <xsl:value-of select="iareqv:MarkingSign" />
              </xsl:otherwise>
            </xsl:choose>
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Ветеринарно-санитарное состояние транспортного средства (контейнера)</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="iareqv:VetConditionTransportSign" mode="translate_number" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Упаковка</td>
          <td class="value graphMain" style="width:50%">
            <xsl:choose>
              <xsl:when test="iareqv:PackingSign='1'">
                <xsl:text>Соответствует</xsl:text>
              </xsl:when>
              <xsl:when test="iareqv:PackingSign='2'">
                <xsl:text>Не соответствует</xsl:text>
              </xsl:when>
              <xsl:when test="iareqv:PackingSign='3'">
                <xsl:text>Не определено</xsl:text>
              </xsl:when>
              <xsl:otherwise>
                <xsl:value-of select="iareqv:PackingSign" />
              </xsl:otherwise>
            </xsl:choose>
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа iareqv:OrganizationType -->
  <xsl:template match="iareqv:Consignee">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование организации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="iareqv:OrganizationName" />
          </td>
        </tr>
      </table>
      <xsl:if test="iareqv:INN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="iareqv:INN" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Адрес </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="iareqv:Address" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа iareqv:CustomsPersonType -->
  <xsl:template match="iareqv:CustomsPerson">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Фамилия </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="iareqv:PersonSurname" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Имя </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="iareqv:PersonName" />
          </td>
        </tr>
      </table>
      <xsl:if test="iareqv:PersonMiddleName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="iareqv:PersonMiddleName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Должность</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="iareqv:PersonPost" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа cat_ru:PersonBaseType -->
  <xsl:template match="iareqv:CustomsRepresentative">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Фамилия</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="cat_ru:PersonSurname" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Имя</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="cat_ru:PersonName" />
          </td>
        </tr>
      </table>
      <xsl:if test="cat_ru:PersonMiddleName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Отчество</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_ru:PersonMiddleName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="cat_ru:PersonPost">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Должность</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_ru:PersonPost" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа cat_ru:PersonBaseType -->
  <xsl:template match="iareqv:OfficialsPresent">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="cat_ru:PersonSurname" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="cat_ru:PersonName" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="cat_ru:PersonMiddleName" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="cat_ru:PersonPost" />
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа iareqv:RWTransportType -->
  <xsl:template match="iareqv:RWTransport">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="iareqv:TrainNumber">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Номер поезда</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="iareqv:TrainNumber" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер вагона</td>
          <td class="graphMain value" style="width:50%">
            <xsl:for-each select="iareqv:CarriageNumber">
              <xsl:value-of select="." />
              <xsl:if test="position()!=last()">
                <xsl:text>, </xsl:text>
              </xsl:if>
            </xsl:for-each>
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа iareqv:DocType -->
  <xsl:template match="iareqv:TransportDoc">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер документа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="iareqv:DocNumber" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата документа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="iareqv:DocDate" mode="russian_date" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа iareqv:TransportInfoType -->
  <xsl:template match="iareqv:TransportInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код вида транспортного средства </td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="iareqv:TransportModeCode" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование судна / номер авиарейса</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="iareqv:TransportIdentifier" />
          </td>
        </tr>
      </table>
      <xsl:if test="iareqv:RWTransport">
        <div class="title marg-top">Сведения о железнодорожном транспортном стредстве</div>
        <div>
          <xsl:apply-templates select="iareqv:RWTransport">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="iareqv:AutoTransport">
        <div class="title marg-top">Сведения об автомобильном транспортном средстве</div>
        <div>
          <xsl:apply-templates select="iareqv:AutoTransport">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа iareqv:DocType -->
  <xsl:template match="iareqv:VeterinaryDoc">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер документа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="iareqv:DocNumber" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата документа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="iareqv:DocDate" mode="russian_date" />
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
  <xsl:template match="//*[local-name()='InspectionActReqVeterin']//*" priority="-1">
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