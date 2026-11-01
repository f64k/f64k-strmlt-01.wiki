<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:scm_res="urn:customs.ru:Information:SQDocuments:RosZdravStateControlMedicineResponse:5.24.0">
  <!-- Шаблон для типа RosZdravStateControlMedicineResponseType -->
  <xsl:template match="scm_res:RosZdravStateControlMedicineResponse">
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
                    <b>Ответ на запрос о предоставлении сведений о товарах, подлежащих государственному контролю в сфере обращения лекарственных средств, выпущенных в связи с установлением ограничений по пользованию и (или) распоряжению ими ввиду обязанности предоставления после выпуска указанных товаров документов (лицензий, сертификатов, разрешений и т.п.) для Росздравнадзора»</b>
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
              <td class="annot graphMain" style="width:50%">Идентификатор ответа</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="scm_res:ResponseID" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Идентификатор исходного запроса</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="scm_res:RequestID" />
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Дата и время формирования ответа</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="scm_res:ResponseDateTime" />
              </td>
            </tr>
          </table>
          <xsl:if test="scm_res:GTDNumberInfo">
            <div class="title marg-top">Номер ДТ</div>
            <div>
              <xsl:apply-templates select="scm_res:GTDNumberInfo">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="scm_res:UsedInStatistics">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Признак использования в статистике. 0 – все товары ДТ не учитываются в статистике, 1 – хотя бы один товар ДТ учитывается в статистике</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="scm_res:UsedInStatistics" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="scm_res:SenderINN">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">ИНН отправителя</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="scm_res:SenderINN" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="scm_res:SenderOGRN">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">ОГРН/ОГРНИП отправителя</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="scm_res:SenderOGRN" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="scm_res:SenderOKATO">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Код ОКАТО отправителя</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="scm_res:SenderOKATO" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="scm_res:SenderKPP">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">КПП отправителя</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="scm_res:SenderKPP" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="scm_res:SenderName">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Наименование отправителя</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="scm_res:SenderName" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="scm_res:SenderMailingAddress">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Местонахождение (почтовый адрес) отправителя</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="scm_res:SenderMailingAddress" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="scm_res:RecipientOGRN">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">ОГРН/ОГРНИП получателя</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="scm_res:RecipientOGRN" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="scm_res:RecipientOKATO">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Код ОКАТО получателя</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="scm_res:RecipientOKATO" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="scm_res:RecipientINN">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">ИНН получателя</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="scm_res:RecipientINN" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="scm_res:RecipientName">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Наименование получателя</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="scm_res:RecipientName" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="scm_res:RecipientMailingAddress">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Местонахождение (почтовый адрес) получателя</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="scm_res:RecipientMailingAddress" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="scm_res:TransferDirection">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Направление перемещения</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="scm_res:TransferDirection" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="scm_res:ResponsibleOGRN">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">ОГРН/ОГРНИП лица, ответственного за финансовое урегулирование</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="scm_res:ResponsibleOGRN" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="scm_res:ResponsibleINN">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">ИНН лица, ответственного за финансовое урегулирование</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="scm_res:ResponsibleINN" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="scm_res:ResponsibleName">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Наименование лица, ответственного за финансовое урегулирование (Фамилия, Имя, Отчество)</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="scm_res:ResponsibleName" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="scm_res:ResponsibleAddress">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Местонахождение (адрес) лица, ответственного за финансовое урегулирование</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="scm_res:ResponsibleAddress" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="scm_res:TotalGoodsName">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Всего наименований товаров</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="scm_res:TotalGoodsName" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="scm_res:TradingCountry">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Код альфа-2 торгующей страны -&gt; OKSMT</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="scm_res:TradingCountry" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="scm_res:GoodsList">
            <div class="title marg-top">Товары</div>
            <div>
              <xsl:apply-templates select="scm_res:GoodsList">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="scm_res:DocumentList">
            <div class="title marg-top">Представляемые документы</div>
            <div>
              <xsl:apply-templates select="scm_res:DocumentList">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="scm_res:PackagingInfoList">
            <div class="title marg-top">Информация об упаковках</div>
            <div>
              <xsl:apply-templates select="scm_res:PackagingInfoList">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="scm_res:GoodsInfoList">
            <div class="title marg-top">Описание и характеристика товаров</div>
            <div>
              <xsl:apply-templates select="scm_res:GoodsInfoList">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="scm_res:AdditionalInfoList">
            <div class="title marg-top">Дополнительная информация</div>
            <div>
              <xsl:apply-templates select="scm_res:AdditionalInfoList">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
        </div>
      </body>
    </html>
  </xsl:template>
  <!-- Шаблон для типа scm_res:AdditionalInfoType -->
  <xsl:template match="scm_res:AdditionalInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:ColumnNumber" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:ColumnInformationType" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:GroupNumber" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:RecordNumber" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:Text1" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:TextIdentifier" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:Text2" />
        </td>
        <td class="graphMain bordered">
          <xsl:choose>
            <xsl:when test="scm_res:MeasurementType='1'">
              <xsl:text>объем</xsl:text>
            </xsl:when>
            <xsl:when test="scm_res:MeasurementType='2'">
              <xsl:text>вес</xsl:text>
            </xsl:when>
            <xsl:when test="scm_res:MeasurementType='3'">
              <xsl:text>длина</xsl:text>
            </xsl:when>
            <xsl:when test="scm_res:MeasurementType='4'">
              <xsl:text>денежный эквивалент</xsl:text>
            </xsl:when>
            <xsl:when test="scm_res:MeasurementType='5'">
              <xsl:text>мощность</xsl:text>
            </xsl:when>
            <xsl:otherwise>
              <xsl:value-of select="scm_res:MeasurementType" />
            </xsl:otherwise>
          </xsl:choose>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа scm_res:AdditionalInfoListType -->
  <xsl:template match="scm_res:AdditionalInfoList">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <div class="title marg-top">Блок информации</div>
      <table class="bordered">
        <tbody>
          <tr class="title">
            <td class="graphMain bordered">Номер графы</td>
            <td class="graphMain bordered">Тип информации в графе</td>
            <td class="graphMain bordered">Номер группы товаров одного наименования с отличающимися от других групп характеристиками</td>
            <td class="graphMain bordered">Порядковый номер записи по типу информации в графе</td>
            <td class="graphMain bordered">Текст 1</td>
            <td class="graphMain bordered">Идентификатор текста</td>
            <td class="graphMain bordered">Текст 2</td>
            <td class="graphMain bordered">Тип измерения (1-объем;  2-вес;  3-длина;  4-денежный эквивалент;  5-мощность)</td>
          </tr>
          <xsl:for-each select="scm_res:AdditionalInfo">
            <xsl:apply-templates select=".">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:for-each>
        </tbody>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа scm_res:DocumentType -->
  <xsl:template match="scm_res:Document">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:GoodsNumber" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:PaymentTypeCode" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:DocumentTypeCode" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:DocumentNumber" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:DocumentIssueDate" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:DocumentName" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:OrganizationName" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:DocumentStartDate" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:DocumentExpirationDate" mode="russian_date" />
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа scm_res:DocumentListType -->
  <xsl:template match="scm_res:DocumentList">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <div class="title marg-top">Документ</div>
      <table class="bordered">
        <tbody>
          <tr class="title">
            <td class="graphMain bordered">Номер товара по ДТ</td>
            <td class="graphMain bordered">Код вида платежа в соответствии с Классификатором видов налогов, сборов и иных платежей, взимание которых возложено на таможенные органы</td>
            <td class="graphMain bordered">Код вида / категории документа</td>
            <td class="graphMain bordered">Номер документа</td>
            <td class="graphMain bordered">Дата выдачи документа / дата начала перевозки по МДП</td>
            <td class="graphMain bordered">Номер документа</td>
            <td class="graphMain bordered">Наименование организации, выдавшей документ</td>
            <td class="graphMain bordered">Дата начала действия документа</td>
            <td class="graphMain bordered">Срок действия документа</td>
          </tr>
          <xsl:for-each select="scm_res:Document">
            <xsl:apply-templates select=".">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:for-each>
        </tbody>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа scm_res:GTDNumberInfoType -->
  <xsl:template match="scm_res:GTDNumberInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код таможенного органа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="scm_res:CustomsCode" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата регистрации документа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="scm_res:RegistrationDate" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Порядковый номер документа по журналу регистрации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="scm_res:GTDNumber" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа scm_res:GoodsType -->
  <xsl:template match="scm_res:Goods">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:SignedInTSVT" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:DepartureCountry" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:DestinationCountry" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:GoodsName" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:ManufacturerName" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:TradeMark" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:GoodsQuantity" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:GoodsNumber" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:TNVEDCode" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:OriginCountry" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:GrossWeight" mode="translate_number" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:NetWeight" mode="translate_number" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:CurrencyName" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:MeasurementCode" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:Cost" mode="translate_number" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:CustomsCost" mode="translate_number" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:StatisticalCost" mode="translate_number" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:DecisionCode" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:DecisionDate" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:RegistrationDateInTSVT" mode="russian_date" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:OriginCountryForStatistics" />
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа scm_res:GoodsInfoType -->
  <xsl:template match="scm_res:GoodsInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:RecordNumber" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:GroupNumber" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:MilitaryProductCategory" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:ManufacturerName" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:TradeMark" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:Brand" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:Model" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:Article" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:Standard" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:Amount" mode="translate_number" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:MeasurementCode" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:MeasurementName" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:IdentificationNumber" />
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа scm_res:GoodsInfoListType -->
  <xsl:template match="scm_res:GoodsInfoList">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <div class="title marg-top">Описание и характеристика товара</div>
      <table class="bordered">
        <tbody>
          <tr class="title">
            <td class="graphMain bordered">Номер записи</td>
            <td class="graphMain bordered">Номер группы товаров одного наименования с отличающимися от других групп характеристиками</td>
            <td class="graphMain bordered">Категория продукции военного назначения</td>
            <td class="graphMain bordered">Наименование фирмы изготовителя</td>
            <td class="graphMain bordered">Тов. знак, место происхождения, объект авторского права, смежных прав, патент и т.д.</td>
            <td class="graphMain bordered">Марка товара</td>
            <td class="graphMain bordered">Модель товара</td>
            <td class="graphMain bordered">Артикул товара</td>
            <td class="graphMain bordered">Стандарт  (ГОСТ, ОСТ, СПП, СТО, ТУ)</td>
            <td class="graphMain bordered">Количество</td>
            <td class="graphMain bordered">Код единицы измерения</td>
            <td class="graphMain bordered">Краткое наименование единицы измерения</td>
            <td class="graphMain bordered">Идентификационный номер записи по ДТ</td>
          </tr>
          <xsl:for-each select="scm_res:GoodsInfo">
            <xsl:apply-templates select=".">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:for-each>
        </tbody>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа scm_res:GoodsListType -->
  <xsl:template match="scm_res:GoodsList">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <div class="title marg-top">Товар</div>
      <table class="bordered">
        <tbody>
          <tr class="title">
            <td class="graphMain bordered">Признак учёта в ТСВТ. 0 – данные по товару не учитываются в ТСВТ, 1 – данные по товару учитываются</td>
            <td class="graphMain bordered">Код альфа-2 страны отправления -&gt; OKSMT</td>
            <td class="graphMain bordered">Код альфа-2 страны назначения -&gt; OKSMT</td>
            <td class="graphMain bordered">Наименование (торговое, коммерческое или иное традиционное наименование) товаров</td>
            <td class="graphMain bordered">Наименование фирмы изготовителя</td>
            <td class="graphMain bordered">Тов. знак, место происхождения, объект авторского права, смежных прав, патент и т.д.</td>
            <td class="graphMain bordered">Кол-во товара (в дополнительной единице измерения)</td>
            <td class="graphMain bordered">Номер товара по ДТ / списку</td>
            <td class="graphMain bordered">Код товара по ТН ВЭД ТС</td>
            <td class="graphMain bordered">Код альфа-2 страны происхождения -&gt; OKSMT</td>
            <td class="graphMain bordered">Вес брутто (кг)</td>
            <td class="graphMain bordered">Вес нетто (кг)</td>
            <td class="graphMain bordered">Наименование валюты / единицы измерения квоты</td>
            <td class="graphMain bordered">Код дополнительной единицы измерения</td>
            <td class="graphMain bordered">Цена товара</td>
            <td class="graphMain bordered">Таможенная стоимость товара</td>
            <td class="graphMain bordered">Статистическая стоимость товара</td>
            <td class="graphMain bordered">Код решения по товару в соответствии с классификатором решений, принимаемых должностными лицами</td>
            <td class="graphMain bordered">Дата принятия решения по товару</td>
            <td class="graphMain bordered">Дата учета товара в ТСВТ</td>
            <td class="graphMain bordered">Расчетное значение страны происхождения/назначения (Код альфа-2). Формируется в соответствии с установленным алгоритмом для целей статистики</td>
          </tr>
          <xsl:for-each select="scm_res:Goods">
            <xsl:apply-templates select=".">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:for-each>
        </tbody>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа scm_res:PackagingInfoType -->
  <xsl:template match="scm_res:PackagingInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:choose>
            <xsl:when test="scm_res:CodeTag='0'">
              <xsl:text>код вида упаковки</xsl:text>
            </xsl:when>
            <xsl:when test="scm_res:CodeTag='1'">
              <xsl:text>код вида тары</xsl:text>
            </xsl:when>
            <xsl:when test="scm_res:CodeTag='2'">
              <xsl:text>код вида груза</xsl:text>
            </xsl:when>
            <xsl:when test="scm_res:CodeTag='3'">
              <xsl:text>код поддона</xsl:text>
            </xsl:when>
            <xsl:otherwise>
              <xsl:value-of select="scm_res:CodeTag" />
            </xsl:otherwise>
          </xsl:choose>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:PackageTypeCode" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:PackageDescription" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="scm_res:AmountOfPackages" mode="translate_number" />
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа scm_res:PackagingInfoListType -->
  <xsl:template match="scm_res:PackagingInfoList">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <div class="title marg-top">Информация об упаковке</div>
      <table class="bordered">
        <tbody>
          <tr class="title">
            <td class="graphMain bordered">Признак кода (0 - код вида упаковки, 1 - код вида тары, 2 - код вида груза, 3 - код поддона)</td>
            <td class="graphMain bordered">Код вида груза / упаковки / тары / поддона (Классификатор видов груза, упаковки и упаковочных материалов)</td>
            <td class="graphMain bordered">Описание упаковки</td>
            <td class="graphMain bordered">Количество упаковок / поддонов</td>
          </tr>
          <xsl:for-each select="scm_res:PackagingInfo">
            <xsl:apply-templates select=".">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:for-each>
        </tbody>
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
  <xsl:template match="//*[local-name()='RosZdravStateControlMedicineResponse']//*" priority="-1">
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