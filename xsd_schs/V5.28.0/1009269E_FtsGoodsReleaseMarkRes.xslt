<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cltESAD_cu="urn:customs.ru:CUESADCommonLeafTypes:5.17.0" xmlns:fgr="urn:customs.ru:Information:SQDocuments:FtsGoodsReleaseMarkRes:5.27.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0">
	<!-- Шаблон для типа FtsGoodsReleaseMarkResType -->
	<xsl:template match="fgr:FtsGoodsReleaseMarkRes">
		<xsl:param name="w" select="190"/>
		<html>
			<head>
				<style>
                  body {
                  background: #cccccc;
                  font-family: Arial;
                  }

                  div
                  {
                  white-space: normal;
                  }

				div.page {
				/*width: 180mm;*/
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
				<div class="page">
					<table style="width: {$w}mm;">
						<tbody>
							<tr>
								<td align="center" class="title">
									<font size="4">
										<b>Сведения из «ЕАИС ТО» о выпущенных маркированных товарах</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<!--<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Уникальный идентификатор документа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="cat_ru:DocumentID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="cat_ru:RefDocumentID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="cat_ru:RefDocumentID"/>
								</td>
							</tr>
						</table>
					</xsl:if>-->
					<table style="width: {$w}mm;">
						<tr>
							<td class="annot graphMain" style="width:50%">Время и дата запроса / ответа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:call-template name="russian_date">
									<xsl:with-param select="fgr:ReqDate" name="dateIn"/>
								</xsl:call-template>
								<xsl:text> </xsl:text>
								<xsl:value-of select="substring(fgr:ReqDate,12,8)"/>
							</td>
						</tr>
					</table>
					<xsl:if test="fgr:GoodsRelease">
						<div class="title marg-top">Выпущенные ДТ</div>
						<div>
							<xsl:apply-templates select="fgr:GoodsRelease"/>
						</div>
					</xsl:if>
					<xsl:if test="fgr:CodeResult">
						<table style="width: {$w}mm;">
							<tr>
								<td class="annot graphMain" style="width:50%">Код обработки запроса</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="fgr:CodeResult"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="fgr:Result">
						<table style="width: {$w}mm;">
							<tr>
								<td class="annot graphMain" style="width:100%">Описание результатов обработки:</td>
							</tr>
							<tr>
								<td class="value graphMain" style="width:100%">
									<xsl:apply-templates select="fgr:Result"/>
								</td>
							</tr>
						</table>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа fgr:OrganizationType -->
	<xsl:template mode="organization" match="*">
		<xsl:param name="w" select="190"/>
		<div>
			<xsl:if test="fgr:INN">
				<table style="width: {$w}mm;">
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="fgr:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="fgr:OrganizationName">
				<table style="width: {$w}mm;">
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="fgr:OrganizationName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="fgr:CountryA2Code">
				<table style="width: {$w}mm;">
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="fgr:CountryA2Code"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="fgr:CountryName">
				<table style="width: {$w}mm;">
					<tr>
						<td class="annot graphMain" style="width:50%">Краткое название страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="fgr:CountryName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="fgr:TaxpayerId">
				<table style="width: {$w}mm;">
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор субъекта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:for-each select="fgr:TaxpayerId/*">
								<xsl:if test="position()!=1">
									<xsl:text> </xsl:text>
								</xsl:if>
								<xsl:value-of select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="fgr:KPP">
				<table style="width: {$w}mm;">
					<tr>
						<td class="annot graphMain" style="width:50%">КПП организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="fgr:KPP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template mode="DocBase" match="*">
		<xsl:if test="cat_ru:PrDocumentName">
			<xsl:value-of select="cat_ru:PrDocumentName"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:PrDocumentDate">
			<xsl:text>от </xsl:text>
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
			</xsl:call-template>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:PrDocumentNumber">
			<xsl:text>№ </xsl:text>
			<xsl:value-of select="cat_ru:PrDocumentNumber"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:DocKindCode">
			<xsl:text> код </xsl:text>
			<xsl:value-of select="RUScat_ru:DocKindCode"/>	
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="fgr:GTDNumber">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код таможенного органа, зарегистрировавшего документ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:CustomsCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата регистрации документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="cat_ru:RegistrationDate"/>
						</xsl:call-template>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Порядковый номер документа по журналу регистрации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:GTDNumber"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа fgr:GoodsType -->
	<xsl:template match="fgr:Goods">
		<tr>
			<td class="annot graphMain bordered">
				<xsl:value-of select="fgr:GoodsNumeric"/>
			</td>
			<td class="annot graphMain bordered">
				<xsl:value-of select="fgr:GoodsTNVEDCode"/>
			</td>
			<td class="annot graphMain bordered">
				<xsl:value-of select="fgr:InvoicedCurrencyCode"/>
			</td>
			<td class="annot graphMain bordered">
				<xsl:value-of select="translate(fgr:InvoicedCost, '.', ',')"/>
			</td>
			<td class="annot graphMain bordered">
				<xsl:value-of select="translate(fgr:CustomsCost, '.', ',')"/>
			</td>
			<td class="annot graphMain bordered">
				<xsl:value-of select="translate(fgr:StatisticalCost, '.', ',')"/>
			</td>
			<td class="annot graphMain bordered">
				<xsl:value-of select="fgr:OriginCountryCode"/>
			</td>
			<td class="annot graphMain bordered">
				<xsl:if test="fgr:SupplementaryGoodsQuantity">
					<xsl:apply-templates mode="SupplementaryQuantity" select="fgr:SupplementaryGoodsQuantity"/>
				</xsl:if>
			</td>
			<td class="annot graphMain bordered">
				<xsl:for-each select="fgr:GoodsDescription">
					<xsl:if test="position()!=1">
						<br/>
					</xsl:if>
					<xsl:value-of select="."/>
				</xsl:for-each>
			</td>
			<td class="annot graphMain bordered">
				<xsl:value-of select="translate(fgr:GrossWeightQuantity, '.', ',')"/>
			</td>
			<td class="annot graphMain bordered">
				<xsl:value-of select="translate(fgr:NetWeightQuantity, '.', ',')"/>
			</td>
			<td class="annot graphMain bordered">
				<xsl:value-of select="fgr:CIMQuantity"/>
			</td>
			<td class="annot graphMain bordered">
				<xsl:for-each select="fgr:IdentificationMeansDetails">
					<xsl:apply-templates mode="IdentificationMeans" select="."/>
					<xsl:if test="position()!=last()">
						<xsl:text>;</xsl:text>
						<br/><br/>
					</xsl:if>
				</xsl:for-each>
			</td>
			<td class="annot graphMain bordered">
				<xsl:for-each select="fgr:DrugStartingMaterialDetails">
					<xsl:if test="position() != 1"><br/></xsl:if>
					<xsl:apply-templates select="."/>
				</xsl:for-each>
			</td>
			<td class="annot graphMain bordered">
				<xsl:if test="fgr:PermitDoc">
					<xsl:for-each select="fgr:PermitDoc">
						<xsl:apply-templates mode="DocBase" select="."/>
						<xsl:if test="position()!=last()">
							<xsl:text>, </xsl:text>
							<br/>
						</xsl:if>
					</xsl:for-each>
				</xsl:if>
			</td>
			<td class="annot graphMain bordered">
				<xsl:value-of select="translate(fgr:Excise, '.', ',')"/>
			</td>
			<td class="annot graphMain bordered">
				<xsl:value-of select="translate(fgr:VAT, '.', ',')"/>
			</td>
		</tr>
	</xsl:template>
	
	<xsl:template match="*[local-name() = 'DrugStartingMaterialDetails']">
		<xsl:apply-templates select="*[local-name() = 'StartingMaterialId']"/>
		<xsl:if test="*[local-name() = 'StartingMaterialName']">
			<br/>
			<xsl:apply-templates select="*[local-name() = 'StartingMaterialName']"/>
		</xsl:if>
		<xsl:if test="*[local-name() = 'StartingMaterialName']">
			<br/>
			<xsl:apply-templates select="*[local-name() = 'StartingMaterialName']"/>
		</xsl:if>
		<xsl:for-each select="*[local-name() = 'ProductSeriesId']">
			<br/>
			<xsl:apply-templates select="."/>
		</xsl:for-each>
		<xsl:for-each select="*[local-name() = 'ProductSeriesRangeDetails']">
			<br/>
			<xsl:apply-templates select="*[local-name() = 'FirstProductSeriesId']"/>
			<xsl:text>-</xsl:text>
			<xsl:apply-templates select="*[local-name() = 'LastProductSeriesId']"/>
		</xsl:for-each>
		<xsl:if test="*[local-name() = 'GoodsMeasure']">
			<br/>
			<xsl:apply-templates select="*[local-name() = 'GoodsMeasure']" mode="quantity"/>
		</xsl:if>
		<xsl:if test="*[local-name() = 'FactGoodsMeasure']">
			<br/>
			<xsl:apply-templates select="*[local-name() = 'FactGoodsMeasure']" mode="quantity"/>
		</xsl:if>
		<br/>
	</xsl:template>
	
	<xsl:template match="*" mode="quantity">
		<xsl:apply-templates select="*[local-name() = 'GoodsQuantity']"/>
		<xsl:if test="*[local-name() = 'MeasureUnitQualifierName']">
			<xsl:text>/</xsl:text>
			<xsl:apply-templates select="*[local-name() = 'MeasureUnitQualifierName']"/>
		</xsl:if>
	</xsl:template>
	
	<!-- Шаблон для типа fgr:GoodsReleaseType -->
	<xsl:template match="fgr:GoodsRelease">
		<xsl:param name="w" select="190"/>
		<div>
			<table style="width: {$w}mm;">
				<tr>
					<td class="annot graphMain" style="width:50%">Направление перемещения: ИМ, ЭК</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="fgr:CustomsProcedure"/>
					</td>
				</tr>
			</table>
			<table style="width: {$w}mm;">
				<tr>
					<td class="annot graphMain" style="width:50%">Код таможенной процедуры</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="fgr:CustomsModeCode"/>
					</td>
				</tr>
			</table>
			<xsl:if test="fgr:DeclarationKind">
				<table style="width: {$w}mm;">
					<tr>
						<td class="annot graphMain" style="width:50%">Код особенности декларирования товаров</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="fgr:DeclarationKind"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="fgr:GTDNumber">
				<table style="width: {$w}mm;">
					<tbody>
						<tr>
							<td class="annot graphMain" style="width:50%">Регистрационный номер ДТ</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates mode="gtd_number" select="fgr:GTDNumber">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</td>
						</tr>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="fgr:Declarant">
				<div class="title marg-top">Декларант</div>
				<div>
					<xsl:apply-templates mode="organization" select="fgr:Declarant">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="fgr:Consignee">
				<div class="title marg-top">Получатель</div>
				<div>
					<xsl:apply-templates mode="organization" select="fgr:Consignee">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="fgr:Consignor">
				<div class="title marg-top">Отправитель</div>
				<div>
					<xsl:apply-templates mode="organization" select="fgr:Consignor">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<div class="title marg-top">Товары ДТ</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Номер товара по ДТ</td>
						<td class="graphMain bordered">Код товара по ТН ВЭД ЕАЭС</td>
						<td class="graphMain bordered">Код валюты цены/ стоимости товара</td>
						<td class="graphMain bordered">Цена / стоимость товара. Гр 42</td>
						<td class="graphMain bordered">Таможенная стоимость. Гр.45 </td>
						<td class="graphMain bordered">Статистическая стоимость. Гр.46 </td>
						<td class="graphMain bordered">Код страны происхождения</td>
						<td class="graphMain bordered">Количество товара в дополнительной единице измерения. Гр.41</td>
						<td class="graphMain bordered">Наименование товаров</td>
						<td class="graphMain bordered">Вес товара брутто (кг). Гр.35</td>
						<td class="graphMain bordered">Вес товара нетто (кг). Гр.38</td>
						<td class="graphMain bordered">Общее количество кодов идентификации</td>
						<td class="graphMain bordered">Перечень идентификационных номеров (идентификаторов) контрольных (идентификационных) знаков</td>
						<td class="graphMain bordered">Сведения об идентификации исходного материала для производства лекарственных препаратов</td>
						<td class="graphMain bordered">Сведения о разрешительных документах</td>
						<td class="graphMain bordered">Сумма уплаченного акциза </td>
						<td class="graphMain bordered">Сумма уплаченного НДС</td>
					</tr>
					<xsl:for-each select="fgr:Goods">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
			<table style="width: {$w}mm;">
				<tr>
					<td class="annot graphMain" style="width:50%">Код решения таможенного органа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="fgr:DecisionCode"/>
					</td>
				</tr>
			</table>
			<table style="width: {$w}mm;">
				<tr>
					<td class="annot graphMain" style="width:50%">Дата решения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="fgr:DateInf"/>
						</xsl:call-template>
					</td>
				</tr>
			</table>
			<xsl:if test="fgr:DataSved">
				<table style="width: {$w}mm;">
					<tr>
						<td class="annot graphMain" style="width:50%">Дата внесения сведений</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="fgr:DataSved"/>
							</xsl:call-template>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа fgr:IdentificationMeansDetailsType -->
	<xsl:template match="*" mode="IdentificationMeans">
		<xsl:if test="fgr:AggregationKindCode">
			<xsl:text> код уровня маркировки: </xsl:text>
			<xsl:value-of select="fgr:AggregationKindCode"/>
			<xsl:for-each select="fgr:IdentificationMeansItemDetails">
				<xsl:if test="fgr:IdentificationMeansKindCode">
					<xsl:if test="../../fgr:AggregationKindCode">
						<xsl:text>,</xsl:text>
					</xsl:if>
					<xsl:text> код вида средства идентификации: </xsl:text>
					<xsl:value-of select="fgr:IdentificationMeansKindCode"/>
				</xsl:if>
				<xsl:for-each select="fgr:IdentificationMeansDataUnitDetails">
					<xsl:if test="fgr:AIId">
						<xsl:if test="../fgr:IdentificationMeansKindCode">
							<xsl:text>,</xsl:text>
						</xsl:if>
						<xsl:text> цифровой ID: </xsl:text>
						<xsl:value-of select="fgr:AIId"/>
					</xsl:if>
					<xsl:if test="fgr:IdentifacationMeansUnitCharacterValueId">
						<xsl:if test="fgr:AIId">
							<xsl:text>,</xsl:text>
						</xsl:if>
						<xsl:text> значение: </xsl:text>
						<xsl:value-of select="fgr:IdentifacationMeansUnitCharacterValueId"/>
					</xsl:if>
				</xsl:for-each>
			</xsl:for-each>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:SupplementaryQuantityType -->
	<xsl:template mode="SupplementaryQuantity" match="*">
		<xsl:for-each select="*">
			<xsl:if test="position()!=1">
				<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
			</xsl:if>
			<xsl:choose>
				<xsl:when test="local-name()='MeasureUnitQualifierCode'">
					<xsl:text>(</xsl:text>
					<xsl:value-of select="."/>
					<xsl:text>)</xsl:text>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="."/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:for-each>
	</xsl:template>
	<xsl:template mode="gtd_number" match="*">
		<xsl:value-of select="./*[local-name()='CustomsCode']"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates mode="num_date" select="./*[local-name()='RegistrationDate']"/>
		<xsl:text>/</xsl:text>
		<xsl:value-of select="./*[local-name()='RegNumber']|./*[local-name()='GTDNumber']"/>
	</xsl:template>
	<xsl:template mode="num_date" match="*">
		<xsl:param name="dateIn" select="."/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>
				<xsl:text/>
				<xsl:value-of select="substring($dateIn,6,2)"/>
				<xsl:text/>
				<xsl:value-of select="substring($dateIn,3,2)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template name="russian_date">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,6,2)"/>
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,1,4)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
</xsl:stylesheet>
