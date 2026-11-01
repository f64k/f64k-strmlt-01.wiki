<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:weadoc="urn:customs.ru:Information:SQDocuments:WoodElectronicAccDoc:5.24.0">
	<!-- Шаблон для типа WoodElectronicAccDocType -->
	<xsl:template match="weadoc:WoodElectronicAccDoc">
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
										<b>Электронный сопроводительный документ для учета древесины и сделок с ней</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<!--table>
						<tr>
							<td class="annot graphMain" style="width:50%">Уникальный идентификатор документа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="cat_ru:DocumentID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="cat_ru:RefDocumentID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="cat_ru:RefDocumentID"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="cat_ru:INNSign">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">ИНН владельца МЧД</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="cat_ru:INNSign"/>
								</td>
							</tr>
						</table>
					</xsl:if-->
					<xsl:if test="weadoc:IdentificationNumberEAD">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Идентификационный номер электронного сопроводительного документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="weadoc:IdentificationNumberEAD"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="weadoc:RetailPurchaseMark">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Отметка о приобретении на розничном рынке или в организации розничной торговли</td>
								<td class="value graphMain" style="width:50%">
									<xsl:variable name="xpath_date">
										<xsl:call-template name="get_xpath">
											<xsl:with-param name="node" select="weadoc:RetailPurchaseMark"/>
										</xsl:call-template>
									</xsl:variable>
									<element xml_node="{$xpath_date}">
										<xsl:choose>
											<xsl:when test="weadoc:RetailPurchaseMark='true' or weadoc:RetailPurchaseMark='1'">
												<xsl:text>ДА</xsl:text>
											</xsl:when>
											<xsl:when test="weadoc:RetailPurchaseMark='false' or weadoc:RetailPurchaseMark='0'">
												<xsl:text>НЕТ</xsl:text>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="weadoc:RetailPurchaseMark"/>
											</xsl:otherwise>
										</xsl:choose>
									</element>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="weadoc:ExportMark">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Отметка о вывозе древесины и продукции ее переработки из Российской Федерации</td>
								<td class="value graphMain" style="width:50%">
									<xsl:variable name="xpath_date">
										<xsl:call-template name="get_xpath">
											<xsl:with-param name="node" select="weadoc:ExportMark"/>
										</xsl:call-template>
									</xsl:variable>
									<element xml_node="{$xpath_date}">
										<xsl:choose>
											<xsl:when test="weadoc:ExportMark='true' or weadoc:ExportMark='1'">
												<xsl:text>ДА</xsl:text>
											</xsl:when>
											<xsl:when test="weadoc:ExportMark='false' or weadoc:ExportMark='0'">
												<xsl:text>НЕТ</xsl:text>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="weadoc:ExportMark"/>
											</xsl:otherwise>
										</xsl:choose>
									</element>
								</td>
							</tr>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата и время подписания</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="weadoc:DateTimeRegistration" mode="date_time"/>
							</td>
						</tr>
					</table>
					<xsl:if test="weadoc:DateTimeTermination">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дата и время прекращения действия</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="weadoc:DateTimeTermination" mode="date_time"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<div class="title marg-top">Информация о собственнике</div>
					<table class="bordered">
						<tbody>
							<tr class="title">
								<td class="graphMain bordered">Информация о собственнике, грузоотправителе, перевозчике, грузополучателе</td>
								<td class="graphMain bordered">Регистрационный номер декларации на товары</td>
								<td class="graphMain bordered">Идентификационный номер иностранного гражданина</td>
							</tr>
							<xsl:for-each select="weadoc:Owner">
								<xsl:apply-templates select=".">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</xsl:for-each>
						</tbody>
					</table>
					<div class="title marg-top">Информация о грузоотправителе</div>
					<table class="bordered">
						<tbody>
							<tr class="title">
								<td class="graphMain bordered">Информация о собственнике, грузоотправителе, перевозчике, грузополучателе</td>
								<td class="graphMain bordered">Регистрационный номер декларации на товары</td>
								<td class="graphMain bordered">Идентификационный номер иностранного гражданина</td>
							</tr>
							<xsl:for-each select="weadoc:Shipper">
								<xsl:apply-templates select=".">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</xsl:for-each>
						</tbody>
					</table>
					<xsl:if test="weadoc:Carrier">
						<div class="title marg-top">Информация о перевозчике</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Информация о собственнике, грузоотправителе, перевозчике, грузополучателе</td>
									<td class="graphMain bordered">Регистрационный номер декларации на товары</td>
									<td class="graphMain bordered">Идентификационный номер иностранного гражданина</td>
									<td class="graphMain bordered">Отметка о приобретении на розничном рынке или в организации розничной торговли при необходимости</td>
								</tr>
								<xsl:for-each select="weadoc:Carrier">
									<xsl:apply-templates select=".">
										<xsl:with-param name="wdth" select="$w"/>
									</xsl:apply-templates>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="weadoc:Consignee">
						<div class="title marg-top">Информация о грузополучателе</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Информация о собственнике, грузоотправителе, перевозчике, грузополучателе</td>
									<td class="graphMain bordered">Регистрационный номер декларации на товары</td>
									<td class="graphMain bordered">Идентификационный номер иностранного гражданина</td>
									<td class="graphMain bordered">Отметка о приобретении на розничном рынке или в организации розничной торговли при необходимости</td>
								</tr>
								<xsl:for-each select="weadoc:Consignee">
									<xsl:apply-templates select=".">
										<xsl:with-param name="wdth" select="$w"/>
									</xsl:apply-templates>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="weadoc:Declaration">
						<div class="title marg-top">Информация из декларации</div>
						<div>
							<xsl:apply-templates select="weadoc:Declaration">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="weadoc:Vehicle">
						<div class="title marg-top">Информация о транспортном средстве, транспортирующем древесину и продукцию её переработки</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Государственный регистрационный номер транспортного средства, транспортирующего древесину и продукцию её переработки</td>
									<td class="graphMain bordered">Вид транспортного средства: 1 - Автомобильный; 2 - Железнодорожный; 3 - Водный; 4 - Иной</td>
									<td class="graphMain bordered">Отметка о приобретении на розничном рынке или в организации розничной торговли при необходимости</td>
								</tr>
								<xsl:for-each select="weadoc:Vehicle">
									<xsl:apply-templates select=".">
										<xsl:with-param name="wdth" select="$w"/>
									</xsl:apply-templates>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="weadoc:StoragePlace">
						<div class="title marg-top">Информации о местах складирования</div>
						<div>
							<xsl:apply-templates select="weadoc:StoragePlace">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="weadoc:CompositionInformation">
						<div class="title marg-top">Сведения о видовом (породном), сортиментном составе и объеме (количестве) транспортируемой древесины и продукции ее переработки</div>
						<div>
							<xsl:apply-templates select="weadoc:CompositionInformation">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="weadoc:WoodOwner">
						<div class="title marg-top">Собственник древесины или уполномоченное собственником лицо</div>
						<div>
							<xsl:apply-templates select="weadoc:WoodOwner">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="weadoc:ReleaseInformation">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Сведения о возможности осуществления выпуска ЭСД</td>
								<td class="value graphMain" style="width:50%">
									<xsl:variable name="xpath_date">
										<xsl:call-template name="get_xpath">
											<xsl:with-param name="node" select="weadoc:ReleaseInformation"/>
										</xsl:call-template>
									</xsl:variable>
									<element xml_node="{$xpath_date}">
										<xsl:choose>
											<xsl:when test="weadoc:ReleaseInformation='true' or weadoc:ReleaseInformation='1'">
												<xsl:text>ДА</xsl:text>
											</xsl:when>
											<xsl:when test="weadoc:ReleaseInformation='false' or weadoc:ReleaseInformation='0'">
												<xsl:text>НЕТ</xsl:text>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="weadoc:ReleaseInformation"/>
											</xsl:otherwise>
										</xsl:choose>
									</element>
								</td>
							</tr>
						</table>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа weadoc:CarrierConsigneeType -->
	<xsl:template match="weadoc:Carrier">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="weadoc:PersonInformation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="weadoc:GoodsDeclarationRegistrationNumber">
						<xsl:apply-templates select="weadoc:GoodsDeclarationRegistrationNumber" mode="gtd_num">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="weadoc:ForeignCitizenIdentificationNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:variable name="xpath_date">
						<xsl:call-template name="get_xpath">
							<xsl:with-param name="node" select="weadoc:RetailPurchaseMark"/>
						</xsl:call-template>
					</xsl:variable>
					<element xml_node="{$xpath_date}">
						<xsl:choose>
							<xsl:when test="weadoc:RetailPurchaseMark='true' or weadoc:RetailPurchaseMark='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="weadoc:RetailPurchaseMark='false' or weadoc:RetailPurchaseMark='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="weadoc:RetailPurchaseMark"/>
							</xsl:otherwise>
						</xsl:choose>
					</element>
				</td>
			</tr>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа weadoc:CompositionInformationType -->
	<xsl:template match="weadoc:CompositionInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top">Сведения о видовом (породном), сортиментном составе и объеме (количестве) транспортируемой древесины и продукции ее переработки каждого вида</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Виды древесины и продукции ее переработки по отгрузке</td>
						<td class="graphMain bordered">Виды древесины и продукции ее переработки по приемке</td>
						<td class="graphMain bordered">Объем (куб. метров) по отгрузке</td>
						<td class="graphMain bordered">Объем (куб. метров) по приемке</td>
						<td class="graphMain bordered">Отметка о влажности более 22% для кодов группировки 4407 ТН ВЭД ЕАЭС</td>
						<td class="graphMain bordered">Количество (штук, только в случае вывоза древесины ценных лесных пород из РФ)</td>
					</tr>
					<xsl:for-each select="weadoc:EachTypeCompositionInformation">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Всего объема при отгрузке</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="weadoc:TotalVolumeShipment" mode="translate_number"/>
					</td>
				</tr>
			</table>
			<xsl:if test="weadoc:TotalVolumeAcceptance">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Всего объема при приемке</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="weadoc:TotalVolumeAcceptance" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="weadoc:TotalQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Всего количества</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="weadoc:TotalQuantity"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа weadoc:CarrierConsigneeType -->
	<xsl:template match="weadoc:Consignee">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="weadoc:PersonInformation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="weadoc:GoodsDeclarationRegistrationNumber">
						<xsl:apply-templates select="weadoc:GoodsDeclarationRegistrationNumber" mode="gtd_num">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="weadoc:ForeignCitizenIdentificationNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:variable name="xpath_date">
						<xsl:call-template name="get_xpath">
							<xsl:with-param name="node" select="weadoc:RetailPurchaseMark"/>
						</xsl:call-template>
					</xsl:variable>
					<element xml_node="{$xpath_date}">
						<xsl:choose>
							<xsl:when test="weadoc:RetailPurchaseMark='true' or weadoc:RetailPurchaseMark='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="weadoc:RetailPurchaseMark='false' or weadoc:RetailPurchaseMark='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="weadoc:RetailPurchaseMark"/>
							</xsl:otherwise>
						</xsl:choose>
					</element>
				</td>
			</tr>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа weadoc:DeclarationEADType -->
	<xsl:template match="weadoc:Declaration">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификационный номер декларации о сделках с древесиной и продукцией её переработки
          </td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="weadoc:DeclarationNumber"/>
					</td>
				</tr>
			</table>
			<xsl:if test="weadoc:GoodsDeclarationRegistrationNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Регистрационный номер декларации на товары</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="weadoc:GoodsDeclarationRegistrationNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа weadoc:EachTypeCompositionInformationType -->
	<xsl:template match="weadoc:EachTypeCompositionInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="weadoc:WoodTypeShipment">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="weadoc:WoodTypeAcceptance">
						<xsl:apply-templates select="weadoc:WoodTypeAcceptance">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="weadoc:VolumeShipment" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="weadoc:VolumeAcceptance" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:variable name="xpath_date">
						<xsl:call-template name="get_xpath">
							<xsl:with-param name="node" select="weadoc:HumidityMark"/>
						</xsl:call-template>
					</xsl:variable>
					<element xml_node="{$xpath_date}">
						<xsl:choose>
							<xsl:when test="weadoc:HumidityMark='true' or weadoc:HumidityMark='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="weadoc:HumidityMark='false' or weadoc:HumidityMark='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="weadoc:HumidityMark"/>
							</xsl:otherwise>
						</xsl:choose>
					</element>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="weadoc:Quantity"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="*" mode="gtd_num">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<xsl:apply-templates select="*[local-name() = 'CustomsCode']"/>
			<xsl:text>/</xsl:text>
			<xsl:apply-templates select="*[local-name() = 'RegistrationDate']" mode="num_date"/>
			<xsl:text>/</xsl:text>
			<xsl:apply-templates select="*[local-name() = 'GTDNumber']"/>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа weadoc:IndividualEntrepreneurType -->
	<xsl:template match="weadoc:IndividualEntrepreneur">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:for-each select="*">
			<xsl:if test="position() != 1">
				<xsl:text disable-output-escaping="yes"><![CDATA[&nbsp;]]></xsl:text><!-- подставка -->
				<xsl:text> </xsl:text>
			</xsl:if>
			<xsl:apply-templates select="."/>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа weadoc:LegalEntityType -->
	<xsl:template match="weadoc:LegalEntity">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:for-each select="*">
			<xsl:if test="position() != 1">
				<xsl:text> </xsl:text>
			</xsl:if>
			<xsl:apply-templates select="."/>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа weadoc:OKPD2ClassificationType -->
	<xsl:template match="weadoc:OKPD2Classification">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<xsl:if test="weadoc:Code">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код ОКПД2</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="weadoc:Code"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="weadoc:Name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Название ОКПД2</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="weadoc:Name"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа weadoc:OwnerShipperType -->
	<xsl:template match="weadoc:Owner">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="weadoc:PersonInformation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="weadoc:GoodsDeclarationRegistrationNumber">
						<xsl:apply-templates select="weadoc:GoodsDeclarationRegistrationNumber" mode="gtd_num">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="weadoc:ForeignCitizenIdentificationNumber"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа weadoc:WoodPersonEADType -->
	<xsl:template match="weadoc:PersonInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<xsl:if test="weadoc:LegalEntity">
				<div class="title marg-top">Информация о юридическом лице</div>
				<div>
					<xsl:apply-templates select="weadoc:LegalEntity">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="weadoc:IndividualEntrepreneur">
				<div class="title marg-top">Информация об индивидуальном предпринимателе</div>
				<div>
					<xsl:apply-templates select="weadoc:IndividualEntrepreneur">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="weadoc:Name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="weadoc:Name"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="weadoc:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="weadoc:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="weadoc:RegistrationReasonCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код причины постановки на учет (КПП)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="weadoc:RegistrationReasonCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="weadoc:Location">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Место нахождения собственника, грузоотправителя, перевозчика и грузополучателя древесины</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="weadoc:Location"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа weadoc:RegistrationEADStoragePlaceType -->
	<xsl:template match="weadoc:RegistrationEADStoragePlace">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="weadoc:RegistrationEADStoragePlaceAddress">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Адрес места складирования при оформлении ЭСД</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="weadoc:RegistrationEADStoragePlaceAddress"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="weadoc:RegistrationEADStoragePlaceCoordinates">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Координаты места складирования при оформлении ЭСД</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="weadoc:RegistrationEADStoragePlaceCoordinates"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа weadoc:OwnerShipperType -->
	<xsl:template match="weadoc:Shipper">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="weadoc:PersonInformation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="weadoc:GoodsDeclarationRegistrationNumber">
						<xsl:apply-templates select="weadoc:GoodsDeclarationRegistrationNumber" mode="gtd_num">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="weadoc:ForeignCitizenIdentificationNumber"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа weadoc:StoragePlaceType -->
	<xsl:template match="weadoc:StoragePlace">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="weadoc:RegistrationEADStoragePlace">
				<div class="title marg-top">Место складирования при оформлении ЭСД</div>
				<div>
					<xsl:apply-templates select="weadoc:RegistrationEADStoragePlace">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="weadoc:TerminationEADStoragePlace">
				<div class="title marg-top">Место прекращения действия электронного сопроводительного документа</div>
				<div>
					<xsl:apply-templates select="weadoc:TerminationEADStoragePlace">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа weadoc:TNClassificationType -->
	<xsl:template match="weadoc:TNClassification">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<xsl:if test="weadoc:Code">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код ТН ВЭД ЕАЭС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="weadoc:Code"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="weadoc:Name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание ТН ВЭД ЕАЭС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="weadoc:Name"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа weadoc:TerminationEADStoragePlaceType -->
	<xsl:template match="weadoc:TerminationEADStoragePlace">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="weadoc:TerminationEADStoragePlaceAddress">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Адрес места складирования при прекращении действия ЭСД</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="weadoc:TerminationEADStoragePlaceAddress"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="weadoc:TerminationEADStoragePlaceCoordinates">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Координаты места складирования при прекращении действия ЭСД</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="weadoc:TerminationEADStoragePlaceCoordinates"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="weadoc:RetailPurchaseMark">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отметка о приобретении на розничном рынке или в организации розничной торговли</td>
						<td class="value graphMain" style="width:50%">
							<xsl:variable name="xpath_date">
								<xsl:call-template name="get_xpath">
									<xsl:with-param name="node" select="weadoc:RetailPurchaseMark"/>
								</xsl:call-template>
							</xsl:variable>
							<element xml_node="{$xpath_date}">
								<xsl:choose>
									<xsl:when test="weadoc:RetailPurchaseMark='true' or weadoc:RetailPurchaseMark='1'">
										<xsl:text>ДА</xsl:text>
									</xsl:when>
									<xsl:when test="weadoc:RetailPurchaseMark='false' or weadoc:RetailPurchaseMark='0'">
										<xsl:text>НЕТ</xsl:text>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="weadoc:RetailPurchaseMark"/>
									</xsl:otherwise>
								</xsl:choose>
							</element>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа weadoc:VehicleType -->
	<xsl:template match="weadoc:Vehicle">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="weadoc:VehicleNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:variable name="xpath_date">
						<xsl:call-template name="get_xpath">
							<xsl:with-param name="node" select="weadoc:VehicleType"/>
						</xsl:call-template>
					</xsl:variable>
					<element xml_node="{$xpath_date}">
						<xsl:choose>
							<xsl:when test="weadoc:VehicleType='1'">
								<xsl:text>Автомобильный</xsl:text>
							</xsl:when>
							<xsl:when test="weadoc:VehicleType='2'">
								<xsl:text>Железнодорожный</xsl:text>
							</xsl:when>
							<xsl:when test="weadoc:VehicleType='3'">
								<xsl:text>Водный</xsl:text>
							</xsl:when>
							<xsl:when test="weadoc:VehicleType='4'">
								<xsl:text>Иной</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="weadoc:VehicleType"/>
							</xsl:otherwise>
						</xsl:choose>
					</element>
				</td>
				<td class="graphMain bordered">
					<xsl:variable name="xpath_date1">
						<xsl:call-template name="get_xpath">
							<xsl:with-param name="node" select="weadoc:RetailPurchaseMark"/>
						</xsl:call-template>
					</xsl:variable>
					<element xml_node="{$xpath_date1}">
						<xsl:choose>
							<xsl:when test="weadoc:RetailPurchaseMark='true' or weadoc:RetailPurchaseMark='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="weadoc:RetailPurchaseMark='false' or weadoc:RetailPurchaseMark='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="weadoc:RetailPurchaseMark"/>
							</xsl:otherwise>
						</xsl:choose>
					</element>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа weadoc:WoodOwnerType -->
	<xsl:template match="weadoc:WoodOwner">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сведения о собственнике древесины или уполномоченном собственником лице</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="weadoc:OwnerOrAuthorizedPersonChoice"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификационный номер собственника древесины или уполномоченного собственником лица</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="weadoc:IdentificationNumber"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа weadoc:WoodTypesType -->
	<xsl:template match="weadoc:WoodTypeAcceptance">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<xsl:if test="weadoc:SpeciesComposition">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Видовой (породный) состав древесины и продукции ее переработки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="weadoc:SpeciesComposition"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="weadoc:OKPD2Classification">
				<div class="title marg-top">Сортимент по классификатору ОКПД2</div>
				<div>
					<xsl:apply-templates select="weadoc:OKPD2Classification">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="weadoc:TNClassification">
				<div class="title marg-top">Сортимент по классификатору ТН ВЭД ЕАЭС</div>
				<div>
					<xsl:apply-templates select="weadoc:TNClassification">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа weadoc:WoodTypesType -->
	<xsl:template match="weadoc:WoodTypeShipment">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<xsl:if test="weadoc:SpeciesComposition">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Видовой (породный) состав древесины и продукции ее переработки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="weadoc:SpeciesComposition"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="weadoc:OKPD2Classification">
				<div class="title marg-top">Сортимент по классификатору ОКПД2</div>
				<div>
					<xsl:apply-templates select="weadoc:OKPD2Classification">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="weadoc:TNClassification">
				<div class="title marg-top">Сортимент по классификатору ТН ВЭД ЕАЭС</div>
				<div>
					<xsl:apply-templates select="weadoc:TNClassification">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		<!--/div-->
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
	<xsl:template name="date_time">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,6,2)"/>
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,1,4)"/>
				<xsl:text disable-output-escaping="yes"><![CDATA[&nbsp;]]></xsl:text><!-- подставка -->
				<xsl:text> </xsl:text>
				<xsl:value-of select="substring($dateIn,12,8)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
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
	<xsl:template match="//*[local-name()='WoodElectronicAccDoc']//*" priority="-1">
		<xsl:variable name="xpath">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="current()"/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath}">
			<xsl:apply-templates/>
		</element>
	</xsl:template>
	<xsl:template name="get_xpath">
		<xsl:param name="node" select="."/>
		<xsl:variable name="xpath">
			<xsl:for-each select="$node/ancestor-or-self::*">
				<xsl:variable name="name">
					<xsl:value-of select="name()"/>
				</xsl:variable>
				<xsl:variable name="pos">
					<xsl:value-of select="count(node()/parent::*/preceding-sibling::*[name()=$name])"/>
				</xsl:variable>
				<xsl:choose>
					<xsl:when test="position()=last()">
						<xsl:value-of select="concat($name,'[',$pos,']')"/>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="concat($name,'[',$pos,']','/')"/>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:for-each>
		</xsl:variable>
		<xsl:value-of select="$xpath"/>
	</xsl:template>
	<xsl:template match="*" mode="date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="date_time">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="date_time">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="num_date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="num_date">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="russian_date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="translate_number">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:value-of select="translate(.,'.', ',')"/>
		</element>
	</xsl:template>
</xsl:stylesheet>
