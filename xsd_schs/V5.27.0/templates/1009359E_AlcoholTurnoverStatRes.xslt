<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:cltESAD_cu="urn:customs.ru:CUESADCommonLeafTypes:5.17.0" xmlns:at_stat="urn:customs.ru:Information:SQDocuments:AlcoholTurnoverStatRes:5.24.0">
  <!-- Шаблон для типа AlcoholTurnoverStatResType -->
  <xsl:template match="at_stat:AlcoholTurnoverStatRes">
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
                    <b>Представление сведений о ввозе этилового спирта, алкогольной и спиртосодержащей продукции из государств-членов ЕАЭС</b>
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
              <td class="annot graphMain" style="width:50%">Направление перемещения (ИМ/ЭК)</td>
              <td class="value graphMain" style="width:50%">
                <xsl:apply-templates select="at_stat:Direction" />
              </td>
            </tr>
          </table>
          <xsl:if test="at_stat:Seller">
            <div class="title marg-top">Продавец</div>
            <div>
              <xsl:apply-templates select="at_stat:Seller">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="at_stat:Bayer">
            <div class="title marg-top">Покупатель</div>
            <div>
              <xsl:apply-templates select="at_stat:Bayer">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="at_stat:FinancialAdjusting">
            <div class="title marg-top">Лицо, ответственное за финанасовое урегулирование</div>
            <div>
              <xsl:apply-templates select="at_stat:FinancialAdjusting">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="at_stat:TradeCountry">
            <div class="title marg-top">Торгующая страна</div>
            <div>
              <xsl:apply-templates select="at_stat:TradeCountry">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="at_stat:DestinationCountry">
            <div class="title marg-top">Страна назначения</div>
            <div>
              <xsl:apply-templates select="at_stat:DestinationCountry">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <xsl:if test="at_stat:DispatchCountry">
            <div class="title marg-top">Страна отправления</div>
            <div>
              <xsl:apply-templates select="at_stat:DispatchCountry">
                <xsl:with-param name="wdth" select="$w" />
              </xsl:apply-templates>
            </div>
          </xsl:if>
          <div class="title marg-top">Сведения cтатистической формы</div>
          <table class="bordered">
            <tbody>
              <tr class="title">
                <td class="graphMain bordered">Регистрационный номер статистической формы</td>
                <td class="graphMain bordered">Информация о товаре</td>
              </tr>
              <xsl:for-each select="at_stat:StatFormInfo">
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
  <!-- Шаблон для типа at_stat:OrganizationType -->
  <xsl:template match="at_stat:Bayer">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование организации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="at_stat:OrganizationName" />
          </td>
        </tr>
      </table>
      <xsl:if test="at_stat:OrganizationINN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН организации</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="at_stat:OrganizationINN" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа at_stat:CountryType -->
  <xsl:template match="at_stat:DestinationCountry">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="at_stat:CountryCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код страны</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="at_stat:CountryCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование страны</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="at_stat:CountryName" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа at_stat:CountryType -->
  <xsl:template match="at_stat:DispatchCountry">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="at_stat:CountryCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код страны</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="at_stat:CountryCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование страны</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="at_stat:CountryName" />
          </td>
        </tr>
      </table>
    </div>
  </xsl:template>
  <!-- Шаблон для типа at_stat:OrganizationType -->
  <xsl:template match="at_stat:FinancialAdjusting">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование организации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="at_stat:OrganizationName" />
          </td>
        </tr>
      </table>
      <xsl:if test="at_stat:OrganizationINN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН организации</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="at_stat:OrganizationINN" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа at_stat:GoodsInfoType -->
  <xsl:template match="at_stat:GoodsInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="at_stat:GoodsNumber" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="at_stat:GoodsTNVEDCode" />
        </td>
        <td class="graphMain bordered">
          <xsl:for-each select="at_stat:GoodsDescription">
            <xsl:if test="position()!=1">
              <br />
            </xsl:if>
            <xsl:apply-templates select="." />
          </xsl:for-each>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="at_stat:GoodsNetWeight" mode="translate_number" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="at_stat:ProductCount">
            <xsl:apply-templates select="at_stat:ProductCount">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="at_stat:OtherMeasureUnitInfo">
            <xsl:apply-templates select="at_stat:OtherMeasureUnitInfo">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="at_stat:CustomsCost" mode="translate_number" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="at_stat:StatisticalCost" mode="translate_number" />
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа cat_ru:SupplementaryQuantityType -->
  <xsl:template match="at_stat:OtherMeasureUnitInfo">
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
  <xsl:template match="at_stat:ProductCount">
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
  <!-- Шаблон для типа at_stat:OrganizationType -->
  <xsl:template match="at_stat:Seller">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование организации</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="at_stat:OrganizationName" />
          </td>
        </tr>
      </table>
      <xsl:if test="at_stat:OrganizationINN">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">ИНН организации</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="at_stat:OrganizationINN" />
            </td>
          </tr>
        </table>
      </xsl:if>
    </div>
  </xsl:template>
  <!-- Шаблон для типа at_stat:StatFormInfoType -->
  <xsl:template match="at_stat:StatFormInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="at_stat:StatFormNumber">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="at_stat:GoodsInfo">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа cat_ru:GTDIDType -->
  <xsl:template match="at_stat:StatFormNumber">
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
  <!-- Шаблон для типа at_stat:CountryType -->
  <xsl:template match="at_stat:TradeCountry">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <xsl:if test="at_stat:CountryCode">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код страны</td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="at_stat:CountryCode" />
            </td>
          </tr>
        </table>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Наименование страны</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="at_stat:CountryName" />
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
  <xsl:template match="//*[local-name()='AlcoholTurnoverStatRes']//*" priority="-1">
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