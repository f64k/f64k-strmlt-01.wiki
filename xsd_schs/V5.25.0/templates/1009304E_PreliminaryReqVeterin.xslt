<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:preqv="urn:customs.ru:Information:SQDocuments:PreliminaryReqVeterin:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0">
  <!-- Шаблон для типа PreliminaryReqVeterinType -->
  <xsl:template match="preqv:PreliminaryReqVeterin">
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
                    <b>Запрос предварительного решения Россельхознадзора по предварительной информации о товаре</b>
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
          <div class="title marg-top">Информация о товарах</div>
          <table class="bordered">
            <tbody>
              <tr class="title">
                <td class="graphMain bordered">Идентификатор цепочки обмена сообщениями</td>
                <td class="graphMain bordered">Номер идентификатора, полученного заинтересованным лицом в Россельхознадзоре</td>
                <td class="graphMain bordered">Ветеринарное разрешение</td>
                <td class="graphMain bordered">Ветеринарный сопроводительный документ</td>
                <td class="graphMain bordered">Сведения о маркировке товара</td>
                <td class="graphMain bordered">Сведения о предприятии-изготовителе</td>
                <td class="graphMain bordered">Cведения о государственной регистрации продукции</td>
                <td class="graphMain bordered">Сведения о товаре</td>
                <td class="graphMain bordered">Сведения о транспортном средстве</td>
                <td class="graphMain bordered">Сведения о идентификационных номерах контейнера</td>
                <td class="graphMain bordered">Сведения о транспортном (перевозочном) документе</td>
                <td class="graphMain bordered">Наименование отправителя</td>
                <td class="graphMain bordered">Сведения о получателе</td>
              </tr>
              <xsl:for-each select="preqv:GoodsInfo">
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
  <!-- Шаблон для типа RUScat_ru:RUAddressType -->
  <xsl:template match="preqv:Address">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <xsl:for-each select="*">
		<xsl:if test="position()!=1">, </xsl:if>
		<xsl:apply-templates select="."/>
    </xsl:for-each>
  </xsl:template>
  <!-- Шаблон для типа preqv:ConsigneeType -->
  <xsl:template match="preqv:Consignee">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
            <xsl:apply-templates select="preqv:OrganizationName" />
            <xsl:text> </xsl:text>
            <xsl:apply-templates select="preqv:INN" />
            <xsl:text> </xsl:text>
            <xsl:apply-templates select="preqv:Address" />
  </xsl:template>
  <!-- Шаблон для типа preqv:GoodsDescriptionType -->
  <xsl:template match="preqv:GoodsDescription">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />

            <xsl:apply-templates select="preqv:GoodsName" />
            <xsl:apply-templates select="preqv:TNVED" />
      <xsl:if test="preqv:GrossQuantity">
        <div class="title marg-top">Вес (брутто)</div>
        <div>
          <xsl:apply-templates select="preqv:GrossQuantity">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="preqv:Volume">
        <div class="title marg-top">Объем (в куб. метрах)</div>
        <div>
          <xsl:apply-templates select="preqv:Volume">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <xsl:if test="preqv:NetQuantity">
        <div class="title marg-top">Вес (нетто)/объем  </div>
        <div>
          <xsl:apply-templates select="preqv:NetQuantity">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Место прибытия товаров</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="preqv:ArrivalPlace" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код страны отправления</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="preqv:CountryDispatchCode" />
          </td>
        </tr>
      </table>
      <table>
        <tr>
          <td class="annot graphMain" style="width:50%">Код страны назначения</td>
          <td class="value graphMain" style="width:50%">
            <xsl:apply-templates select="preqv:CountryDestinationCode" />
          </td>
        </tr>
      </table>
      <xsl:if test="preqv:OriginCountry">
        <table>
          <tr>
            <td class="annot graphMain" style="width:50%">Код страны происхождения </td>
            <td class="value graphMain" style="width:50%">
              <xsl:apply-templates select="preqv:OriginCountry" />
            </td>
          </tr>
        </table>
      </xsl:if>
  </xsl:template>
  <!-- Шаблон для типа preqv:GoodsInfoType -->
  <xsl:template match="preqv:GoodsInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
      <tr>
        <td class="graphMain bordered">
          <xsl:apply-templates select="preqv:GUID" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="preqv:IDNumber" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="preqv:VeterinaryPermit">
            <xsl:apply-templates select="preqv:VeterinaryPermit">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="preqv:ImportCertificate">
            <xsl:apply-templates select="preqv:ImportCertificate">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="preqv:Marking" />
        </td>
        <td class="graphMain bordered">
          <xsl:if test="preqv:ManufacturerDetails">
            <xsl:apply-templates select="preqv:ManufacturerDetails">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:if test="preqv:Product">
            <xsl:apply-templates select="preqv:Product">
              <xsl:with-param name="wdth" select="$w" />
            </xsl:apply-templates>
          </xsl:if>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="preqv:GoodsDescription">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="preqv:TransportInfo">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="preqv:ContainerId" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="preqv:TransportDoc">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="preqv:ConsignorName" />
        </td>
        <td class="graphMain bordered">
          <xsl:apply-templates select="preqv:Consignee">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </td>
      </tr>
    </div>
  </xsl:template>
  <!-- Шаблон для типа RUScat_ru:UnifiedPhysicalMeasureType -->
  <xsl:template match="preqv:GrossQuantity">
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
  <!-- Шаблон для типа preqv:PermitDocType -->
  <xsl:template match="preqv:ImportCertificate">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />

              <xsl:apply-templates select="preqv:DocNumber" />
              <xsl:text> </xsl:text>
              <xsl:apply-templates select="preqv:DocDate" mode="russian_date" />
              <xsl:text> </xsl:text>
              <xsl:apply-templates select="preqv:IssueCountryCode" />
  </xsl:template>
  <!-- Шаблон для типа RUScat_ru:RUAddressType -->
  <xsl:template match="preqv:ManufacturerAddress">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    <xsl:for-each select="*">
		<xsl:if test="position()!=1">, </xsl:if>
		<xsl:apply-templates select="."/>
    </xsl:for-each>
  </xsl:template>
  <!-- Шаблон для типа preqv:ManufacturerDetailsType -->
  <xsl:template match="preqv:ManufacturerDetails">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />

          <xsl:apply-templates select="preqv:OrganizationNumber" />
          <xsl:text> </xsl:text>
          <xsl:apply-templates select="preqv:OrganizationName" />
          <xsl:text> </xsl:text>
          <xsl:apply-templates select="preqv:Address">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
          <xsl:text> </xsl:text>
          <xsl:choose>
            <xsl:when test="preqv:OrganizationType='1'">
              <xsl:text>бойня</xsl:text>
            </xsl:when>
            <xsl:when test="preqv:OrganizationType='2'">
              <xsl:text>разделочное предприятие</xsl:text>
            </xsl:when>
            <xsl:when test="preqv:OrganizationType='3'">
              <xsl:text>холодильник</xsl:text>
            </xsl:when>
            <xsl:when test="preqv:OrganizationType='4'">
              <xsl:text>неопределенный</xsl:text>
            </xsl:when>
            <xsl:otherwise>
              <xsl:value-of select="preqv:OrganizationType" />
            </xsl:otherwise>
          </xsl:choose>
  </xsl:template>
  <!-- Шаблон для типа RUScat_ru:UnifiedPhysicalMeasureType -->
  <xsl:template match="preqv:NetQuantity">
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
  <!-- Шаблон для типа preqv:ProductType -->
  <xsl:template match="preqv:Product">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
      <xsl:if test="preqv:ProductType">

              <xsl:choose>
                <xsl:when test="preqv:ProductType='1'">
                  <xsl:text>Лекарственный препарат для ветеринарного применения</xsl:text>
                </xsl:when>
                <xsl:when test="preqv:ProductType='2'">
                  <xsl:text>Корма и кормовые добавки для животных</xsl:text>
                </xsl:when>
                <xsl:when test="preqv:ProductType='3'">
                  <xsl:text>Лекарственный препарат</xsl:text>
                </xsl:when>
                <xsl:when test="preqv:ProductType='4'">
                  <xsl:text>Фармацевтическая субстанция</xsl:text>
                </xsl:when>
                <xsl:when test="preqv:ProductType='5'">
                  <xsl:text>Кормовая добавка</xsl:text>
                </xsl:when>
                <xsl:when test="preqv:ProductType='6'">
                  <xsl:text>Корм</xsl:text>
                </xsl:when>
                <xsl:otherwise>
                  <xsl:value-of select="preqv:ProductType" />
                </xsl:otherwise>
              </xsl:choose>

              <xsl:apply-templates select="preqv:RegSeries" />

              <xsl:apply-templates select="preqv:RegNumber" />

              <xsl:apply-templates select="preqv:Name" />

              <xsl:apply-templates select="preqv:RegDate" mode="russian_date" />

              <xsl:apply-templates select="preqv:EndDate" mode="russian_date" />
      </xsl:if>
      <xsl:if test="preqv:IndefiniteSign">

              <xsl:choose>
                <xsl:when test="preqv:IndefiniteSign='true' or preqv:IndefiniteSign='1'">
                  <xsl:text>ДА</xsl:text>
                </xsl:when>
                <xsl:when test="preqv:IndefiniteSign='false' or preqv:IndefiniteSign='0'">
                  <xsl:text>НЕТ</xsl:text>
                </xsl:when>
                <xsl:otherwise>
                  <xsl:value-of select="preqv:IndefiniteSign" />
                </xsl:otherwise>
              </xsl:choose>
      </xsl:if>
      <xsl:if test="preqv:ManufacturerName">
              <xsl:apply-templates select="preqv:ManufacturerName" />
      </xsl:if>
      <xsl:if test="preqv:ManufacturerAddress">
        <div>
          <xsl:apply-templates select="preqv:ManufacturerAddress">
            <xsl:with-param name="wdth" select="$w" />
          </xsl:apply-templates>
        </div>
      </xsl:if>

  </xsl:template>
  <!-- Шаблон для типа preqv:TransportDocType -->
  <xsl:template match="preqv:TransportDoc">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />
    
	<xsl:apply-templates select="preqv:DocumentNumber" />
	<xsl:text> </xsl:text>
	<xsl:apply-templates select="preqv:DocumentDate" mode="russian_date" />

  </xsl:template>
  <!-- Шаблон для типа preqv:TransportInfoType -->
  <xsl:template match="preqv:TransportInfo">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />

            <xsl:apply-templates select="preqv:TransportModeCode" />
			<xsl:text> </xsl:text>
            <xsl:apply-templates select="preqv:TransportIdentifier" />
			<xsl:text> </xsl:text>
            <xsl:apply-templates select="preqv:TransportMeansNationalityCode" />
			<xsl:text> </xsl:text>
			<xsl:for-each select="preqv:TrailerID">
				<xsl:value-of select="." />
				<xsl:if test="position()!=last()">
				  <xsl:text>, </xsl:text>
				</xsl:if>
			</xsl:for-each>
  </xsl:template>
  <!-- Шаблон для типа preqv:PermitDocType -->
  <xsl:template match="preqv:VeterinaryPermit">
    <xsl:param name="wdth" select="0" />
    <xsl:variable name="w" select="$wdth - 5" />

              <xsl:apply-templates select="preqv:DocNumber" />
              <xsl:text> </xsl:text>
              <xsl:apply-templates select="preqv:DocDate" mode="russian_date" />
              <xsl:text> </xsl:text>
              <xsl:apply-templates select="preqv:IssueCountryCode" />
              
  </xsl:template>
  <!-- Шаблон для типа RUScat_ru:UnifiedPhysicalMeasureType -->
  <xsl:template match="preqv:Volume">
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
  <xsl:template match="//*[local-name()='PreliminaryReqVeterin']//*" priority="-1">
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