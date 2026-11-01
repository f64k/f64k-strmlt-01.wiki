<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:catpi_ru="urn:customs.ru:Information:PriorInformation:PriorCommonAggregateTypes:5.28.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:rqpi="urn:customs.ru:Information:PriorInformation:RevealingTransportPI:5.28.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<!-- Шаблон для типа RevealingTransportPIType -->
	<xsl:template match="rqpi:RevealingTransportPI">
		<html>
			<head>
				<style>
									body {
									background: #cccccc;
									font-family: Arial;									
									}

									div
									{
									/*white-space: nowrap;*/
									}

									div.page {
									width: 267mm;
									/*max-width:267mm;*/
									width: 100%;						
									margin: 10px auto;
									margin-top: 6pt;
									margin-bottom: 6pt;
									padding: 5mm;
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
									border: 1px solid gray;
									}

									.graph {
									font-family: Arial;
									font-size: 10pt;
									}

									.value
									{
									border-bottom: solid 1px black;
									}

									div.title, tr.title td { font-weight:bold;  }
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
					<table>
						<tbody width="100%">
							<tr>
								<td align="center" class="graphMain">
									<font size="4">
										<b>Сообщение о прибытии/убытии транспортного средства</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<!--table>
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
					</xsl:if-->
					<xsl:if test="rqpi:ServiceInfo">
						<div class="title marg-top">Служебная информация</div>
						<xsl:apply-templates select="rqpi:ServiceInfo"/>
					</xsl:if>
					<xsl:if test="rqpi:AirInformation">
						<div class="title marg-top">Сведения о воздушном транспорте</div>
						<div>
							<xsl:apply-templates select="rqpi:AirInformation"/>
						</div>
					</xsl:if>
					<xsl:if test="rqpi:CarInformation">
						<div class="title marg-top">Сведения об автомобильном транспорте</div>
						<div>
							<xsl:apply-templates select="rqpi:CarInformation"/>
						</div>
					</xsl:if>
					<xsl:if test="rqpi:RWInformation">
						<div class="title marg-top">Сведения о железнодорожном транспорте</div>
						<div>
							<xsl:apply-templates select="rqpi:RWInformation"/>
						</div>
					</xsl:if>
					<xsl:if test="rqpi:SeaInformation">
						<div class="title marg-top">Сведения о водном транспорте</div>
						<div>
							<xsl:apply-templates select="rqpi:SeaInformation"/>
						</div>
					</xsl:if>
					<xsl:if test="rqpi:Consignment">
						<div class="title marg-top">Сведения о товарной партии</div>
						<table width="100%">
							<tbody width="100%">
								<tr class="title" bgcolor="silver">
									<td class="graphMain bordered">ИД</td>
									<td class="graphMain bordered">№</td>
									<td class="graphMain bordered">Код страны отпр.</td>
									<td class="graphMain bordered">Код страны назн.</td>
									<td class="graphMain bordered">Стоимость</td>
									<td class="graphMain bordered">Кол-во отг. спец-й</td>
									<td class="graphMain bordered">Кол-во товаров</td>
									<td class="graphMain bordered">Общее кол-во грузовых мест</td>
									<td class="graphMain bordered">Признак конт. перевозки</td>
									<td class="graphMain bordered">Код валюты контракта</td>
									<td class="graphMain bordered">Дата сост. накл.</td>
									<td class="graphMain bordered">Кол-во наим. товаров в партии</td>
									<td class="graphMain bordered">Вес брутто, кг</td>
									<td class="graphMain bordered">Вес нетто, кг</td>
									<td class="graphMain bordered">Пункт назн.</td>
									<td class="graphMain bordered">Код страны</td>
									<td class="graphMain bordered">Код ТО</td>
									<!--td class="graphMain bordered">Получатель</td>
									<td class="graphMain bordered">Отправитель</td-->
									<!--td class="graphMain bordered">Сведения о товаре</td-->
									<!--td class="graphMain bordered">Адрес</td-->
									<!--td class="graphMain bordered">Перевозчик</td>
									<td class="graphMain bordered">Декларант</td>
									<td class="graphMain bordered">Продавец</td-->
								</tr>
								<xsl:for-each select="rqpi:Consignment">
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:AddressType -->
	<xsl:template match="cat_ru:Address|rqpi:TTNAddress">
		<xsl:for-each select="*">
			<xsl:value-of select="."/>
			<xsl:if test="position()!=last()">, </xsl:if>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:ContactType -->
	<xsl:template match="cat_ru:Contact">
		<br/>
		<xsl:if test="cat_ru:Phone">
			тел: 
						<xsl:for-each select="cat_ru:Phone">
				<xsl:value-of select="."/>
				<xsl:if test="position()!=last()">
					<xsl:text>, </xsl:text>
				</xsl:if>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="cat_ru:Fax">
			факс:  <xsl:value-of select="cat_ru:Fax"/>
		</xsl:if>
		<xsl:if test="cat_ru:Telex">
			телекс: <xsl:value-of select="cat_ru:Telex"/>
		</xsl:if>
		<xsl:if test="cat_ru:E_mail">
			email: 
						<xsl:for-each select="cat_ru:E_mail">
				<xsl:value-of select="."/>
				<xsl:if test="position()!=last()">
					<xsl:text>, </xsl:text>
				</xsl:if>
			</xsl:for-each>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:ITNKZType -->
	<xsl:template match="cat_ru:ITN">
		<table>
			<tr>
				<td class="annot graphMain" style="width:50%">Категория лица. Двухзначный цифровой код категории лица согласно учредительным документам или свидетельству о регистрации в качестве индивидуального предпринимателя</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="cat_ru:CategoryCode"/>
				</td>
			</tr>
		</table>
		<table>
			<tr>
				<td class="annot graphMain" style="width:50%">Код КАТО. Двухзначный код КАТО в соответствии с классификатором кодов административно-территориальных объектов</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="cat_ru:KATOCode"/>
				</td>
			</tr>
		</table>
		<xsl:if test="cat_ru:RNN">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">РНН. Регистрационный налоговый номер, присваиваемый налоговыми органами Республики Казахстан</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:RNN"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:ITNReserv">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Резерв для ИТН</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:ITNReserv"/>
					</td>
				</tr>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:KGOrganizationFeaturesType -->
	<xsl:template match="cat_ru:KGOrganizationFeatures">
		<xsl:if test="cat_ru:KGINN">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ИНН - идентификационный налоговый номер налогоплательщика, ПИН - персональный идентификационный номер</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:KGINN"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:KGOKPO">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код Общереспубликанского классификатора предприятий и организаций (ОКПО) для юридических лиц и индивидуальных предпринимателей</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:KGOKPO"/>
					</td>
				</tr>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RAOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RAOrganizationFeatures">
		<xsl:if test="cat_ru:UNN">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Учетный номер налогоплательщика (УНН)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:UNN"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceNumber">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номерной знак общественных услуг (НЗОУ)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:SocialServiceNumber"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceCertificate">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер справки об отсутствии номерного знака общественных услуг (НЗОУ)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:SocialServiceCertificate"/>
					</td>
				</tr>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RBOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RBOrganizationFeatures">
		<xsl:if test="cat_ru:UNP">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Учетный номер плательщика (УНП)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:UNP"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:RBIdentificationNumber">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификационный номер физического лица</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:RBIdentificationNumber"/>
					</td>
				</tr>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RFOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RFOrganizationFeatures">
		<xsl:if test="cat_ru:OGRN">
			ОГРН: <xsl:value-of select="cat_ru:OGRN"/>
		</xsl:if>
		<xsl:if test="cat_ru:INN">
			ИНН:  <xsl:value-of select="cat_ru:INN"/>
		</xsl:if>
		<xsl:if test="cat_ru:KPP">
			КПП: <xsl:value-of select="cat_ru:KPP"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RKOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RKOrganizationFeatures">
		<xsl:if test="cat_ru:BIN">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Бизнес-идентификационный номер (БИН)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:BIN"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:IIN">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Индивидуальный идентификационный номер (ИИН)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:IIN"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:ITN">
			<div class="title marg-top">Идентификационный таможенный номер (ИТН)</div>
		</xsl:if>
		<xsl:apply-templates select="cat_ru:ITN"/>
	</xsl:template>
	<!-- Шаблон для типа rqpi:TransportforCarType -->
	<xsl:template match="rqpi:CarInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="rqpi:TransportMeansQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Количество транспортных средств</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="rqpi:TransportMeansQuantity"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Регистрационный номер транспортного средства</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="rqpi:TransportMeansRegId"/>
					</td>
				</tr>
			</table>
			<xsl:if test="rqpi:TransportMeansCountryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код страны, по правилам которой сформирован указанный регистрационный номер</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="rqpi:TransportMeansCountryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rqpi:VINID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификационный номер шасси (рамы) (VIN) транспортного средства, присвоенный изготовителем</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="rqpi:VINID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rqpi:ChassisID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификационный номер шасси (рамы) транспортного средства, присвоенный изготовителем</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="rqpi:ChassisID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rqpi:BodyID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификационный номер кузова (кабины) транспортного средства (шасси транспортного средства, самоходной машины), присвоенный изготовителем</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="rqpi:BodyID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rqpi:MarkCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код марки транспортного средства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="rqpi:MarkCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rqpi:TransportMeansGrossMass">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Общая масса транспортного средства с грузом</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates mode="SupplementaryQuantity" select="rqpi:TransportMeansGrossMass"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rqpi:TransportModeCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код вида транспортного средства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="rqpi:TransportModeCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rqpi:TIRHolder">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификационный номер держателя книжки МДП</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="rqpi:TIRHolder"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rqpi:TrailerDetails">
				<div class="title marg-top">Сведения о прицепном транспортном средстве</div>
				<table class="bordered">
					<tbody>
						<tr bgcolor="silver" class="title">
							<td class="graphMain bordered">Рег. номер ТС</td>
							<td class="graphMain bordered">Код страны ТС</td>
							<td class="graphMain bordered">VIN ТС</td>
							<td class="graphMain bordered">ID шасси (рамы) ТС</td>
							<td class="graphMain bordered">ID кузова (кабины) ТС</td>
							<td class="graphMain bordered">Код марки ТС</td>
							<td class="graphMain bordered">Код вида ТС</td>
						</tr>
						<xsl:for-each select="rqpi:TrailerDetails">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:OrganizationType -->
	<xsl:template match="rqpi:Carrier|rqpi:Consignee|rqpi:Consignor|rqpi:Declarant|rqpi:Seller">
		<xsl:if test="cat_ru:OrganizationName">
			<xsl:value-of select="cat_ru:OrganizationName"/>
		</xsl:if>
		<xsl:if test="cat_ru:ShortName">
			<br/>
			<xsl:value-of select="cat_ru:ShortName"/>
		</xsl:if>
		<xsl:apply-templates select="cat_ru:RFOrganizationFeatures"/>
		<xsl:if test="cat_ru:OKPOID">
			ОКПО: <xsl:value-of select="cat_ru:OKPOID"/>
		</xsl:if>
		<xsl:if test="cat_ru:OKATOCode">
			ОКАТО: <xsl:value-of select="cat_ru:OKATOCode"/>
		</xsl:if>
		<!--xsl:if test="cat_ru:Address">
			<div class="title marg-top">Адрес </div>
		</xsl:if-->
		<xsl:apply-templates select="cat_ru:Address"/>
		<xsl:apply-templates select="cat_ru:Contact"/>
	</xsl:template>
	<!-- Шаблон для типа rqpi:ConsignmentType -->
	<xsl:template match="rqpi:Consignment">
		<tr class="title" bgcolor="silver" align="center">
			<td class="graphMain bordered">1</td>
			<td class="graphMain bordered">2</td>
			<td class="graphMain bordered">3</td>
			<td class="graphMain bordered">4</td>
			<td class="graphMain bordered">5</td>
			<td class="graphMain bordered">6</td>
			<td class="graphMain bordered">7</td>
			<td class="graphMain bordered">8</td>
			<td class="graphMain bordered">9</td>
			<td class="graphMain bordered">10</td>
			<td class="graphMain bordered">11</td>
			<td class="graphMain bordered">12</td>
			<td class="graphMain bordered">13</td>
			<td class="graphMain bordered">14</td>
			<td class="graphMain bordered">15</td>
			<td class="graphMain bordered">16</td>
			<td class="graphMain bordered">17</td>
		</tr>
		<tr>
			<td class="graphMain bordered">
				<xsl:value-of select="rqpi:LotID"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="rqpi:ConsignmentSerNumber"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="rqpi:DispatchCountryCode2"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="rqpi:DestinationCountryCode2"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="translate(rqpi:TotalInvoicedCost, '.', ',')"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="rqpi:ShipSpecifQuantity"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="rqpi:ShipSpecifGoodsQuantity"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="rqpi:TotalPackageQuantity"/>
			</td>
			<td class="graphMain bordered">
				<xsl:choose>
					<xsl:when test="rqpi:ContainerIndicator='true' or rqpi:ContainerIndicator='1'">
						<xsl:text>есть</xsl:text>
					</xsl:when>
					<xsl:otherwise>
						<xsl:text>нет</xsl:text>
					</xsl:otherwise>
				</xsl:choose>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="rqpi:ContractCurrencyCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:call-template name="russian_date">
					<xsl:with-param name="dateIn" select="rqpi:TTNDate"/>
				</xsl:call-template>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="rqpi:CountGoodsNames"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="translate(rqpi:GrossWeight, '.', ',')"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="translate(rqpi:NetWeight, '.', ',')"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="rqpi:PIoutDestination"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="rqpi:ReloadCountryCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="rqpi:ReloadCustomsCode"/>
			</td>
		</tr>
		<tr>
			<td class="graphMain bordered" colspan="17">
				<div class="title">Адрес</div>
				<xsl:if test="rqpi:TTNAddress">
					<xsl:apply-templates select="rqpi:TTNAddress"/>
				</xsl:if>
			</td>
		</tr>
		<tr>
			<td class="graphMain bordered" colspan="17">
				<div class="title">Отправитель</div>
				<xsl:if test="rqpi:Consignor">
					<xsl:apply-templates select="rqpi:Consignor"/>
				</xsl:if>
			</td>
		</tr>
		<tr>
			<td class="graphMain bordered" colspan="17">
				<div class="title">Получатель</div>
				<xsl:if test="rqpi:Consignee">
					<xsl:apply-templates select="rqpi:Consignee"/>
				</xsl:if>
			</td>
		</tr>
		<tr>
			<td class="graphMain bordered" colspan="17">
				<div class="title">Перевозчик</div>
				<xsl:if test="rqpi:Carrier">
					<xsl:apply-templates select="rqpi:Carrier"/>
				</xsl:if>
			</td>
		</tr>
		<tr>
			<td class="graphMain bordered" colspan="17">
				<div class="title">Декларант</div>
				<xsl:if test="rqpi:Declarant">
					<xsl:apply-templates select="rqpi:Declarant"/>
				</xsl:if>
			</td>
		</tr>
		<tr>
			<td class="graphMain bordered" colspan="17">
				<div class="title">Продавец</div>
				<xsl:if test="rqpi:Seller">
					<xsl:apply-templates select="rqpi:Seller"/>
				</xsl:if>
			</td>
		</tr>
		<tr>
			<td class="graphMain bordered" colspan="17">
				<div class="title">Сведения о товаре</div>
				<table class="bordered w190">
					<tbody width="100%">
						<tr class="title">
							<tr>
								<td class="graphMain bordered" bgcolor="#eeeeee">№ п/п</td>
								<td class="graphMain bordered" bgcolor="#eeeeee">Код</td>
								<td class="graphMain bordered" bgcolor="#eeeeee">Вес брутто, кг</td>
								<td class="graphMain bordered" bgcolor="#eeeeee">Вес нетто, кг</td>
								<td class="graphMain bordered" bgcolor="#eeeeee">Наименование</td>
								<td class="graphMain bordered" bgcolor="#eeeeee">Номер контейнера</td>
								<td class="graphMain bordered" bgcolor="#eeeeee">Описание</td>
								<td class="graphMain bordered" bgcolor="#eeeeee">Кол-во в ДЕИ</td>
								<td class="graphMain bordered" bgcolor="#eeeeee">Документы</td>
								<td class="graphMain bordered" bgcolor="#eeeeee">Упаковка</td>
							</tr>
						</tr>
						<xsl:for-each select="rqpi:Goods">
							<xsl:apply-templates select="."/>
						</xsl:for-each>
					</tbody>
				</table>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа rqpi:GoodsType -->
	<xsl:template match="rqpi:Goods">
		<tr>
			<td class="graphMain bordered">
				<xsl:value-of select="rqpi:GoodsNumber"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="rqpi:TNVEDCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="translate(rqpi:GrossWeight, '.', ',')"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="translate(rqpi:NetWeight, '.', ',')"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="rqpi:GoodsDescription"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="rqpi:ContainerID"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="rqpi:CargoDescription"/>
			</td>
			<td class="graphMain bordered">
				<xsl:if test="rqpi:SupplementaryQuantity">
					<xsl:apply-templates select="rqpi:SupplementaryQuantity"/>
				</xsl:if>
			</td>
			<td class="graphMain bordered">
				<xsl:for-each select="rqpi:PresentedDocument">
					<xsl:apply-templates select="."/>
					<xsl:if test="position()!=last()">
						<br/>
					</xsl:if>
				</xsl:for-each>
			</td>
			<td class="graphMain bordered">
				<xsl:if test="rqpi:PackingInformation">
					<xsl:apply-templates select="rqpi:PackingInformation"/>
				</xsl:if>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа catpi_ru:PackingInformationType -->
	<xsl:template match="rqpi:PackingInformation">
		<xsl:for-each select="*">
			<xsl:value-of select="."/>
			<xsl:if test="position()!=last()">, </xsl:if>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа catpi_ru:PresentedDocumentsType -->
	<xsl:template match="rqpi:PresentedDocument">
		<xsl:for-each select="*">
			<xsl:choose>
				<xsl:when test="contains(local-name(.),'Date')">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="."/>
					</xsl:call-template>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="."/>
				</xsl:otherwise>
			</xsl:choose>
			<xsl:if test="position()!=last()">, </xsl:if>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа rqpi:ServiceInfoType -->
	<xsl:template match="rqpi:ServiceInfo">
		<table>
			<tr>
				<td class="annot graphMain" style="width:50%">Уникальный идентификационный номер предварительной информации</td>
				<td class="value graphMain" style="width:50%">
					<xsl:if test="rqpi:RegNumber">
						<xsl:value-of select="rqpi:RegNumber/catpi_ru:CountryCode"/>
						<xsl:text>/</xsl:text>
						<xsl:call-template name="russian_date_gtd">
							<xsl:with-param select="rqpi:RegNumber/catpi_ru:Date" name="dateIn"/>
						</xsl:call-template>
						<xsl:text>/</xsl:text>
						<xsl:value-of select="rqpi:RegNumber/catpi_ru:PINumber"/>
						<xsl:text>/</xsl:text>
					</xsl:if>
				</td>
			</tr>
		</table>
		<table>
			<tr>
				<td class="annot graphMain" style="width:50%">Дата регистрации предварительной информации на уровне ФТС России</td>
				<td class="value graphMain" style="width:50%">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="rqpi:CrossDate"/>
					</xsl:call-template>
				</td>
			</tr>
		</table>
		<table>
			<tr>
				<td class="annot graphMain" style="width:50%">Код таможенного органа, в котором планируется прибытие товаров на таможенную территорию Таможенного союза (КТАМ)</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="rqpi:CustomsArriveID"/>
				</td>
			</tr>
		</table>
		<table>
			<tr>
				<td class="annot graphMain" style="width:50%">Дата и время планируемого прибытия товара на таможенную территорию Таможенного союза</td>
				<td class="value graphMain" style="width:50%">
					<xsl:call-template name="russian_date_time">
						<xsl:with-param name="dateIn" select="rqpi:ArriveDateTime"/>
					</xsl:call-template>
				</td>
			</tr>
		</table>
		<xsl:if test="rqpi:Exp_DTNumber">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер экспортной декларации на товары</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="rqpi:Exp_DTNumber"/>
					</td>
				</tr>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа rqpi:RWInformationType -->
	<xsl:template match="rqpi:RWInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="rqpi:TrainNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор поезда/состава</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="rqpi:TrainNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rqpi:TrainIndex">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Индекс поезда</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="rqpi:TrainIndex"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rqpi:TransportMeansQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Количество транспортных средств</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="rqpi:TransportMeansQuantity"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rqpi:TransportMeansDetails">
				<div class="title marg-top">Сведения о железнодорожном вагоне</div>
				<table class="bordered">
					<tbody>
						<tr bgcolor="silver" class="title">
							<td class="graphMain bordered">Идентификационный номер ж/д вагона</td>
							<td class="graphMain bordered">Номер (идентификатор) контейнера</td>
							<td class="graphMain bordered">Код страны ТС</td>
							<td class="graphMain bordered">Порожнее ТС</td>
							<td class="graphMain bordered">Возврат вагона</td>
							<td class="graphMain bordered">Код вида ТС</td>
						</tr>
						<xsl:for-each select="rqpi:TransportMeansDetails">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rqpi:TransportMeansDetailsType -->
	<xsl:template match="rqpi:TransportMeansDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="rqpi:TransportMeansRegId"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="rqpi:ContainerIdentificator">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="rqpi:CountryCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="rqpi:FullItemCode='true' or rqpi:FullItemCode='1'">
							<xsl:text>НЕТ</xsl:text>
						</xsl:when>
						<xsl:when test="rqpi:FullItemCode='false' or rqpi:FullItemCode='0'">
							<xsl:text>ДА</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="rqpi:FullItemCode"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="rqpi:ReturnIndicator='true' or rqpi:ReturnIndicator='1'">
							<xsl:text>ДА</xsl:text>
						</xsl:when>
						<xsl:when test="rqpi:ReturnIndicator='false' or rqpi:ReturnIndicator='0'">
							<xsl:text>НЕТ</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="rqpi:ReturnIndicator"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="rqpi:TransportModeCode"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rqpi:SeaInformationType -->
	<xsl:template match="rqpi:SeaInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование судна</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="rqpi:ShipName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="rqpi:NationalityCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код страны принадлежности транспорта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="rqpi:NationalityCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rqpi:ShipIMONumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИМО номер судна</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="rqpi:ShipIMONumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rqpi:ShipType">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Тип судна</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="rqpi:ShipType"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rqpi:ShipTypeCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код типа судна</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="rqpi:ShipTypeCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rqpi:TransportModeCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код вида транспортного средства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="rqpi:TransportModeCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rqpi:ShipDetails">
				<div class="title marg-top">Сведения о национальной регистрации водного судна</div>
				<div>
					<xsl:apply-templates select="rqpi:ShipDetails">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rqpi:ShipDetailsType -->
	<xsl:template match="rqpi:ShipDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код страны регистрации (государства флага) судна</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="rqpi:ShipCountryCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор, присвоенный водному судну при внесении в реестр</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="rqpi:ShipId"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Вид реестра</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="rqpi:RegistryKind='1'">
								<xsl:text>Государственный реестр (Государственный судовой реестр)</xsl:text>
							</xsl:when>
							<xsl:when test="rqpi:RegistryKind='2'">
								<xsl:text>Международный реестр судов</xsl:text>
							</xsl:when>
							<xsl:when test="rqpi:RegistryKind='3'">
								<xsl:text>Бербоут-чартерный реестр</xsl:text>
							</xsl:when>
							<xsl:when test="rqpi:RegistryKind='4'">
								<xsl:text>еестр маломерных судов (судовой реестр)</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="rqpi:RegistryKind"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Кодовое обозначение порта</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="rqpi:PortCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата регистрации судна в реестре</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="rqpi:RegistrationDate"/>
						</xsl:call-template>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_cu:SupplementaryQuantityType и catESAD_cu:UnifiedPhysicalMeasureType-->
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
	<!-- Шаблон для типа catpi_ru:TransportMeansType -->
	<xsl:template match="rqpi:TransportMeans">
		<tr>
			<td class="graphMain bordered">
				<xsl:value-of select="catpi_ru:TransportIdentifier"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="catpi_ru:TrailerIdentifier"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="catpi_ru:SecondTrailerIdentifier"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="catpi_ru:VINID"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="catpi_ru:TransportModeCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="catpi_ru:TransportMarkCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="catpi_ru:DocID"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="catpi_ru:TransportMeansNationalityCode"/>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа rqpi:TrailerDetailsType -->
	<xsl:template match="rqpi:TrailerDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="rqpi:TransportMeansRegId"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="rqpi:TransportMeansCountryCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="rqpi:VINID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="rqpi:ChassisID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="rqpi:BodyID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="rqpi:MarkCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="rqpi:TransportModeCode"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rqpi:AirInformationType -->
	<xsl:template match="rqpi:AirInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Регистрационный номер воздушного судна (номер борта или название)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="rqpi:AirRegNumber"/>
					</td>
				</tr>
			</table>
			<xsl:if test="rqpi:AirNationalityCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код страны принадлежности транспорта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="rqpi:AirNationalityCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rqpi:TransportModeCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код вида транспортного средства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="rqpi:TransportModeCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<xsl:template name="russian_date_time">
		<xsl:param name="dateIn"/>
		<xsl:call-template name="russian_date">
			<xsl:with-param name="dateIn" select="$dateIn"/>
		</xsl:call-template>
		<xsl:text> </xsl:text>
		<xsl:value-of select="substring($dateIn, 12, 8)"/>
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
	<xsl:template name="russian_date_gtd">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>
				<xsl:value-of select="substring($dateIn,6,2)"/>
				<xsl:value-of select="substring($dateIn,3,2)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
</xsl:stylesheet>
