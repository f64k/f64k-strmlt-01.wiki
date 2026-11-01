<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:cltESAD_cu="urn:customs.ru:CUESADCommonLeafTypes:5.17.0" xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.27.0" xmlns:at_fts="urn:customs.ru:Information:SQDocuments:AlcoholTurnoverFtsRes:5.27.0">
  <!-- Шаблон для типа AlcoholTurnoverFtsResType -->
  <xsl:template match="at_fts:AlcoholTurnoverFtsRes">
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
                    <b>Представление сведений о ввозе этилового спирта, алкогольной и спиртосодержащей продукции из третьих стран/ Представление сведений о декларировании этилового спирта, алкогольной и спиртосодержащей продукции</b>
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
              <td class="annot graphMain" style="width:50%">Вид сведений: 1 - Представление сведений о ввозе этилового спирта, алкогольной и спиртосодержащей продукции из третьих стран, 2 - Представление сведений о декларировании этилового спирта, алкогольной и спиртосодержащей продукции</td>
              <td class="value graphMain" style="width:50%">
                <xsl:choose>
                  <xsl:when test="at_fts:ResponseCode='1'">
                    <xsl:text>Представление сведений о ввозе этилового спирта</xsl:text>
                  </xsl:when>
                  <xsl:when test="at_fts:ResponseCode='2'">
                    <xsl:text>Представление сведений о декларировании этилового спирта</xsl:text>
                  </xsl:when>
                  <xsl:otherwise>
                    <xsl:value-of select="at_fts:ResponseCode" />
                  </xsl:otherwise>
                </xsl:choose>
              </td>
            </tr>
          </table>
          <table>
            <tr>
              <td class="annot graphMain" style="width:50%">Направление перемещения (ИМ/ЭК)</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="at_fts:Direction" />
              </td>
            </tr>
          </table>
          <xsl:if test="at_fts:CustomsProcedure">
            <div class="title marg-top">Таможенная процедура</div>
            <div>
              <xsl:apply-templates select="at_fts:CustomsProcedure">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="at_fts:Consignor">
            <div class="title marg-top">Отправитель</div>
            <div>
              <xsl:apply-templates select="at_fts:Consignor">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="at_fts:Consignee">
            <div class="title marg-top">Получатель</div>
            <div>
              <xsl:apply-templates select="at_fts:Consignee">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="at_fts:Declarant">
            <div class="title marg-top">Декларант</div>
            <div>
              <xsl:apply-templates select="at_fts:Declarant">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="at_fts:DispatchCountry">
            <div class="title marg-top">Страна отправления</div>
            <div>
              <xsl:apply-templates select="at_fts:DispatchCountry">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="at_fts:DestinationCountry">
            <div class="title marg-top">Страна назначения</div>
            <div>
              <xsl:apply-templates select="at_fts:DestinationCountry">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <div class="title marg-top">Сведения из декларации</div>
          <table class="bordered">
            <tbody>
              <tr class="title">
                <td class="graphMain bordered">Номер декларации на товары</td>
                <td class="graphMain bordered">Сведения о товарах</td>
              </tr>
              <xsl:for-each select="at_fts:DeclarationInfo">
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
  <!-- Шаблон для типа at_fts:OrganizationType -->
  <xsl:template match="at_fts:Consignee">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование организации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="at_fts:OrganizationName" />
          </td>
        </tr>
      </table>
      <xsl:if test="at_fts:OrganizationINN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН организации</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="at_fts:OrganizationINN" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа at_fts:OrganizationType -->
  <xsl:template match="at_fts:Consignor">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование организации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="at_fts:OrganizationName" />
          </td>
        </tr>
      </table>
      <xsl:if test="at_fts:OrganizationINN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН организации</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="at_fts:OrganizationINN" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа at_fts:CountryType -->
  <xsl:template match="at_fts:CountryOrigin">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="at_fts:CountryCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код страны</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="at_fts:CountryCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование страны</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="at_fts:CountryName" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа at_fts:CustomsProcedureType -->
  <xsl:template match="at_fts:CustomsProcedure">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код таможенной процедуры</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="at_fts:CustomsModeCode" />
          </td>
        </tr>
      </table>
      <xsl:if test="at_fts:CustomsProcedureName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Наименование таможенной процедуры</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="at_fts:CustomsProcedureName" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа at_fts:OrganizationType -->
  <xsl:template match="at_fts:Declarant">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование организации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="at_fts:OrganizationName" />
          </td>
        </tr>
      </table>
      <xsl:if test="at_fts:OrganizationINN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН организации</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="at_fts:OrganizationINN" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа at_fts:DeclarationInfoType -->
  <xsl:template match="at_fts:DeclarationInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="at_fts:GTDNumber">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="at_fts:Goods">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа at_fts:CountryType -->
  <xsl:template match="at_fts:DestinationCountry">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="at_fts:CountryCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код страны</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="at_fts:CountryCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование страны</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="at_fts:CountryName" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа at_fts:CountryType -->
  <xsl:template match="at_fts:DispatchCountry">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="at_fts:CountryCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код страны</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="at_fts:CountryCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование страны</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="at_fts:CountryName" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа cat_ru:GTDIDType -->
  <xsl:template match="at_fts:GTDNumber">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код таможенного органа, зарегистрировавшего документ</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="cat_ru:CustomsCode" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Дата регистрации документа</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="cat_ru:RegistrationDate" mode="russian_date" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Порядковый номер документа по журналу регистрации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="cat_ru:GTDNumber" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа at_fts:GoodsType -->
  <xsl:template match="at_fts:Goods">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="at_fts:GoodsNumber" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="at_fts:GoodsTNVEDCode" />
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="at_fts:GoodsDescription">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="at_fts:CountryOrigin">
            <xsl:apply-templates select="at_fts:CountryOrigin">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="at_fts:GoodsNetWeight" mode="translate_number" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="at_fts:ProductCount">
            <xsl:apply-templates select="at_fts:ProductCount">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="at_fts:OtherMeasureUnitInfo">
            <xsl:apply-templates select="at_fts:OtherMeasureUnitInfo">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="at_fts:CustomsCost" mode="translate_number" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="at_fts:StatisticalCost" mode="translate_number" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="at_fts:StampsSeriesNumber">
            <xsl:apply-templates select="at_fts:StampsSeriesNumber">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа cat_ru:SupplementaryQuantityType -->
  <xsl:template match="at_fts:OtherMeasureUnitInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="cat_ru:GoodsQuantity" mode="translate_number" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="cat_ru:MeasureUnitQualifierName" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="cat_ru:MeasureUnitQualifierCode" />
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа cat_ru:SupplementaryQuantityType -->
  <xsl:template match="at_fts:ProductCount">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Количество товара в единице измерения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="cat_ru:GoodsQuantity" mode="translate_number" />
          </td>
        </tr>
      </table>
      <xsl:if test="cat_ru:MeasureUnitQualifierName">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Условное обозначение единицы измерения</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_ru:MeasureUnitQualifierName" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <xsl:if test="cat_ru:MeasureUnitQualifierCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код единицы измерения в соответствии с единицами измерения, применяемыми в ТН ВЭД ЕАЭС</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="cat_ru:MeasureUnitQualifierCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа catESAD_cu:ESADExciseType -->
  <xsl:template match="at_fts:StampsSeriesNumber">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="catESAD_cu:ExciseQuantity" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="catESAD_cu:ExciseSerieses" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="catESAD_cu:ExciseList">
            <xsl:apply-templates select="catESAD_cu:ExciseList">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="catESAD_cu:ExciseRange">
            <xsl:apply-templates select="catESAD_cu:ExciseRange">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа catESAD_cu:ESADExciseListType -->
  <xsl:template match="catESAD_cu:ExciseList">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Номер (идентификатор) акцизных или специальных марок</td>
          <td class="value graphMain" style="width:50%">
            <xsl:for-each select="catESAD_cu:ExciseNumber">
              <xsl:if test="position()!=1">, </xsl:if>
              <xsl:apply-templates select="." mode="translate_number" />
            </xsl:for-each>
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа catESAD_cu:ESADExciseRangeType -->
  <xsl:template match="catESAD_cu:ExciseRange">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="catESAD_cu:ExciseFirstNumber" mode="translate_number" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="catESAD_cu:ExciseLastNumber" mode="translate_number" />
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
  <xsl:template match="//*[local-name()='AlcoholTurnoverFtsRes']//*" priority="-1">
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