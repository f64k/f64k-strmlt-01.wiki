<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:cltESAD_cu="urn:customs.ru:CUESADCommonLeafTypes:5.17.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:tda="urn:customs.ru:Information:CustomsDocuments:TraceabilityDeclArrive:5.25.0">
	<!-- Шаблон для типа TraceabilityDeclArriveType -->
	<xsl:template match="tda:TraceabilityDeclArrive">
		<xsl:param name="w" select="190"/>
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
										<b>Информация об оформлении таможенного документа</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<xsl:if test="tda:DTNumber">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Регистрационный номер таможенного документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="tda:DTNumber"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Тип декларации</td>
							<td class="value graphMain" style="width:50%">
								<xsl:choose>
									<xsl:when test="tda:DTKind=0">
										<xsl:text>транзитная декларация</xsl:text>
									</xsl:when>
									<xsl:when test="tda:DTKind=1">
										<xsl:text>декларация на товары</xsl:text>
									</xsl:when>
									<xsl:when test="tda:DTKind=2">
										<xsl:text>ДО СВХ</xsl:text>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="tda:DTKind"/>
									</xsl:otherwise>
								</xsl:choose>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Тип документа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:choose>
									<xsl:when test="tda:DocKind=1">
										<xsl:text>для ПП</xsl:text>
									</xsl:when>
									<xsl:when test="tda:DocKind=2">
										<xsl:text>для ОМТ</xsl:text>
									</xsl:when>
									<xsl:when test="tda:DocKind=3">
										<xsl:text>иной</xsl:text>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="tda:DocKind"/>
									</xsl:otherwise>
								</xsl:choose>
							</td>
						</tr>
					</table>
					<xsl:if test="tda:CustomsProcedureInfo">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Сведения о таможенной процедуре из гр.1 ДТ</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="tda:CustomsProcedureInfo/tda:CustomsProcedure"/>
									<xsl:text> </xsl:text>
									<xsl:value-of select="tda:CustomsProcedureInfo/tda:CustomsModeCode"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="tda:TotalPackageNumber">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Общее количество грузовых мест</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="tda:TotalPackageNumber"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="tda:Consignee">
						<div class="title marg-top">Грузополучатель</div>
						<xsl:if test="tda:Consignee/tda:OrganizationName">
							<table>
								<tr>
									<td class="annot graphMain" style="width:50%">Наименование организации / ФИО физического лица</td>
									<td class="value graphMain" style="width:50%">
										<xsl:value-of select="tda:Consignee/tda:OrganizationName"/>
									</td>
								</tr>
							</table>
						</xsl:if>
						<xsl:if test="tda:Consignee/tda:ShortName">
							<table>
								<tr>
									<td class="annot graphMain" style="width:50%">Краткое наименование организации</td>
									<td class="value graphMain" style="width:50%">
										<xsl:value-of select="tda:Consignee/tda:ShortName"/>
									</td>
								</tr>
							</table>
						</xsl:if>
						<xsl:if test="tda:Consignee/tda:Address">
							<table>
								<tr>
									<td class="annot graphMain" style="width:50%">Адрес</td>
									<td class="value graphMain" style="width:50%">
										<xsl:apply-templates select="tda:Consignee/tda:Address"/>
									</td>
								</tr>
							</table>
						</xsl:if>
					</xsl:if>
					<xsl:if test="tda:Transport">
						<div class="title marg-top">Описание транспортного средства</div>
						<xsl:if test="tda:Transport/tda:TransportModeCode">
							<table>
								<tr>
									<td class="annot graphMain" style="width:50%">Код вида транспортного средства по классификатору видов транспорта и транспортировки товаров</td>
									<td class="value graphMain" style="width:50%">
										<xsl:value-of select="tda:Transport/tda:TransportModeCode"/>
									</td>
								</tr>
							</table>
						</xsl:if>
						<xsl:if test="tda:Transport/tda:TransportIdentifier">
							<table>
								<tr>
									<td class="annot graphMain" style="width:50%">Идентификатор. Номер транспортного средства, наименование судна, номер авиарейса, номер поезда, номер железнодорожного вагона (платформ, цистерн и т.п.)</td>
									<td class="value graphMain" style="width:50%">
										<xsl:value-of select="tda:Transport/tda:TransportIdentifier"/>
									</td>
								</tr>
							</table>
						</xsl:if>
					</xsl:if>
					<xsl:if test="tda:Document">
						<div class="title marg-top">Транспортые и коммерческие документы общие для всего таможенного документа</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Наименование документа</td>
									<td class="graphMain bordered">Номер документа</td>
									<td class="graphMain bordered">Дата документа</td>
									<td class="graphMain bordered">Код вида документа в соответствии с классификатором видов документов и сведений, используемых при таможенном декларировании</td>
								</tr>
								<xsl:for-each select="tda:Document">
									<xsl:apply-templates select=".">
										<xsl:with-param name="wdth" select="$w"/>
									</xsl:apply-templates>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="tda:DecisionCode">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код решения в соответствии с классификатором решений, принимаемых таможенными органами (**) - различно по товарам</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="tda:DecisionCode"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="tda:DateInf">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дата решения</td>
								<td class="value graphMain" style="width:50%">
									<xsl:call-template name="russian_date">
										<xsl:with-param name="dateIn" select="tda:DateInf"/>
									</xsl:call-template>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="tda:TimeInf">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Время решения</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="substring(tda:TimeInf, 1,8)"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="tda:Goods">
						<div class="title marg-top">Товары таможенного документа</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Номер товара</td>
									<td class="graphMain bordered">Описание товара</td>
									<td class="graphMain bordered">Код товара по ТН ВЭД ЕАЭС. Гр.33 первый раздел</td>
									<td class="graphMain bordered">Фактурная стоимость</td>
									<td class="graphMain bordered">Сведения о грузовых местах</td>
									<td class="graphMain bordered">Вес брутто / объем</td>
									<td class="graphMain bordered">Кол-во в доп. ед. изм.</td>
									<td class="graphMain bordered">Номер контейнера</td>
									<td class="graphMain bordered">Транспортые и коммерческие документы для товара</td>
									<td class="graphMain bordered">Код решения в соотв. с классиф. решений</td>
									<td class="graphMain bordered">Дата решения</td>
									<td class="graphMain bordered">Время решения</td>
								</tr>
								<xsl:for-each select="tda:Goods">
									<xsl:apply-templates select=".">
										<xsl:with-param name="wdth" select="$w"/>
									</xsl:apply-templates>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="tda:SVHLicenceNumber">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Номер свидетельства СВХ</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="tda:SVHLicenceNumber" mode="mode1"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="tda:CustomsOfficeCode">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код таможенного органа местонахождения товаров</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="tda:CustomsOfficeCode"/>
								</td>
							</tr>
						</table>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>

	<!-- Шаблон для типа RUScat_ru:RUAddressType -->
	<xsl:template match="tda:Consignee/tda:Address">
		<xsl:choose>
			<xsl:when test="RUScat_ru:AddressText">
				<xsl:if test="RUScat_ru:AddressKindCode">
					<xsl:choose>
						<xsl:when test="RUScat_ru:AddressKindCode='1'">Адрес регистрации: </xsl:when>
						<xsl:when test="RUScat_ru:AddressKindCode='2'">Фактический адрес: </xsl:when>
						<xsl:when test="RUScat_ru:AddressKindCode='3'">Почтовый адрес: </xsl:when>
						<xsl:otherwise>(код вида адреса: <xsl:value-of select="RUScat_ru:AddressKindCode"/>) </xsl:otherwise>
					</xsl:choose>
				</xsl:if>
				<xsl:value-of select="RUScat_ru:AddressText"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:variable name="last">
					<!-- надо через переменную, т.к. смещение на невыводимые KLADR, AOGUID, AOID -->
					<xsl:choose>
						<xsl:when test="local-name(*[last()])='KLADR' or local-name(*[last()])='AOGUID' or local-name(*[last()])='AOID'">
							<xsl:choose>
								<xsl:when test="RUScat_ru:KLADR and RUScat_ru:AOGUID and RUScat_ru:AOID">
									<xsl:value-of select="count(*) - 3"/>
								</xsl:when>
								<xsl:when test="(not(RUScat_ru:KLADR) and RUScat_ru:AOGUID and RUScat_ru:AOID) or (RUScat_ru:KLADR and not(RUScat_ru:AOGUID) and RUScat_ru:AOID) or (RUScat_ru:KLADR and RUScat_ru:AOGUID and not(RUScat_ru:AOID)) ">
									<xsl:value-of select="count(*) - 2"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="count(*) - 1"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="count(*)"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:variable>
				<xsl:for-each select="*">
					<xsl:if test="local-name()='OKTMO'">ОКТМО: </xsl:if>
					<xsl:if test="local-name()='OKATO'"> ОКАТО: </xsl:if>
					<!--xsl:if test="local-name()='KLADR'">Код КЛАДР: </xsl:if>
					<xsl:if test="local-name()='AOGUID'">Глобальный ИД по ФИАС: </xsl:if>
					<xsl:if test="local-name()='AOID'">Уникальный ИД по ФИАС: </xsl:if-->
					<xsl:if test="local-name()='TerritoryCode'">Код единицы административно - территориального деления: </xsl:if>
					<xsl:if test="local-name()='PostOfficeBoxId'">Номер а/я: </xsl:if>
					<xsl:choose>
						<xsl:when test="local-name()='AddressKindCode'">
							<xsl:choose>
								<xsl:when test=".='1'">Адрес регистрации: </xsl:when>
								<xsl:when test=".='2'">Фактический адрес: </xsl:when>
								<xsl:when test=".='3'">Почтовый адрес: </xsl:when>
								<xsl:otherwise>(код вида адреса: <xsl:value-of select="."/>) </xsl:otherwise>
							</xsl:choose>
						</xsl:when>
						<xsl:when test="local-name()='CountryCode'">
							<xsl:if test="not(../RUScat_ru:CounryName)">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=$last">, </xsl:if>
							</xsl:if>
						</xsl:when>
						<xsl:when test="local-name()='KLADR' or local-name()='AOGUID' or local-name()='AOID'">
							<!--в этом случае ничего не выводим-->
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="."/>
							<xsl:if test="position()!=$last">, </xsl:if>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:for-each>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="tda:DTNumber">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<xsl:value-of select="cat_ru:CustomsCode"/>
			<xsl:text>/</xsl:text>
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="cat_ru:RegistrationDate"/>
			</xsl:call-template>
			<xsl:text>/</xsl:text>
			<xsl:value-of select="cat_ru:GTDNumber"/>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа tda:DocumentType -->
	<xsl:template match="tda:Document">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="cat_ru:PrDocumentName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="cat_ru:PrDocumentNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="tda:DocKindCode"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<xsl:template match="*" mode="mode1">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
			<xsl:if test="position() &gt; 1"><br/></xsl:if>
			<xsl:value-of select="cat_ru:PrDocumentName"/>
			<xsl:if test="cat_ru:PrDocumentNumber">
				<xsl:text> № </xsl:text>
				<xsl:value-of select="cat_ru:PrDocumentNumber"/>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentDate">
				<xsl:text> от </xsl:text>
				<xsl:call-template name="russian_date">
					<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
				</xsl:call-template>
			</xsl:if>
			<xsl:if test="tda:DocKindCode">
				<xsl:text> код </xsl:text>
				<xsl:value-of select="tda:DocKindCode"/>
			</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа tda:GoodsType -->
	<xsl:template match="tda:Goods">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="tda:GoodsNumeric"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="tda:GoodsDescription"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="tda:GoodsTNVEDCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="tda:InvoiceCost/RUScat_ru:Amount"/>
					<xsl:text> </xsl:text>
					<xsl:value-of select="tda:InvoiceCost/RUScat_ru:CurrencyCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="tda:CargoPlace/tda:PlaceNumber">
						<xsl:value-of select="tda:CargoPlace/tda:PlaceNumber"/>
						<xsl:text> шт </xsl:text>
					</xsl:if>
					<xsl:if test="tda:CargoPlace/tda:PackageCode">
						<xsl:text>(</xsl:text>
						<xsl:value-of select="tda:CargoPlace/tda:PackageCode"/>
						<xsl:text>) </xsl:text>
					</xsl:if>
					<xsl:if test="tda:CargoPlace/tda:PlaceDescription">
						<xsl:text>описание - </xsl:text>
						<xsl:apply-templates select="tda:CargoPlace/tda:PlaceDescription"/>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="tda:BruttoVolQuant/cat_ru:GoodsQuantity"/>
					<xsl:text> </xsl:text>
					<xsl:value-of select="tda:BruttoVolQuant/cat_ru:MeasureUnitQualifierName"/>
					<xsl:if test="tda:BruttoVolQuant/cat_ru:MeasureUnitQualifierCode">
						<xsl:text> (</xsl:text>
						<xsl:value-of select="tda:BruttoVolQuant/cat_ru:MeasureUnitQualifierCode"/>
						<xsl:text>)</xsl:text>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="tda:MeasureQuantity/cat_ru:GoodsQuantity"/>
					<xsl:text> </xsl:text>
					<xsl:value-of select="tda:MeasureQuantity/cat_ru:MeasureUnitQualifierName"/>
					<xsl:if test="tda:MeasureQuantity/cat_ru:MeasureUnitQualifierCode">
						<xsl:text> (</xsl:text>
						<xsl:value-of select="tda:MeasureQuantity/cat_ru:MeasureUnitQualifierCode"/>
						<xsl:text>)</xsl:text>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="tda:ContainerNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="tda:Document">
						<xsl:apply-templates select="tda:Document" mode="mode1">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="tda:DecisionCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="tda:DateInf"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="substring(tda:TimeInf, 1,8)"/>
				</td>
			</tr>
		<!--/div-->
	</xsl:template>
	<xsl:template name="num_date">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>
				<xsl:text></xsl:text>
				<xsl:value-of select="substring($dateIn,6,2)"/>
				<xsl:text></xsl:text>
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
