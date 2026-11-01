<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:cltESAD_ru="urn:customs.ru:RUCommonLeafTypes:5.4.0" xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.24.0" xmlns:rtpp="urn:customs.ru:Information:CustomsDocuments:RevealingTransportPP:5.24.0">
	<!-- Шаблон для типа RevealingTransportPPType -->
	<xsl:template match="rtpp:RevealingTransportPP">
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
									/*white-space: nowrap;*/
									}

									div.page {
									/*width: 190mm;*/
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
					<table class="w190">
						<tbody>
							<tr>
								<td align="center" class="graphMain">
									<font size="4">
										<b>Сообщение о прибытии/убытии транспортного средства</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<!--table class="w190">
						<tr>
							<td class="annot graphMain" style="width:50%">Уникальный идентификатор документа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="cat_ru:DocumentID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="cat_ru:RefDocumentID">
						<table class="w190">
							<tr>
								<td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="cat_ru:RefDocumentID"/>
								</td>
							</tr>
						</table>
					</xsl:if-->
					<xsl:if test="rtpp:ServiceInfo">
						<div class="title marg-top">Служебная информация</div>
						<xsl:apply-templates select="rtpp:ServiceInfo"/>
					</xsl:if>
					<xsl:if test="rtpp:Transport">
						<div class="title marg-top">Сведения о транспортном средстве</div>
						<xsl:apply-templates select="rtpp:Transport"/>
					</xsl:if>
					<xsl:if test="rtpp:Consignment">
						<div class="title marg-top">Сведения о товарной партии</div>
						<table>
							<tbody>
								<tr class="title" bgcolor="silver">
									<td class="graphMain bordered">ИД</td>
									<td class="graphMain bordered">№ ТТН</td>
									<td class="graphMain bordered">Дата ТТН</td>
									<td class="graphMain bordered">Тамож. № накл.</td>
									<td class="graphMain bordered">Вес брутто, кг</td>
									<td class="graphMain bordered">Кол-во в ДЕИ</td>
									<td class="graphMain bordered">Общая стоимость</td>
									<td class="graphMain bordered">Код валюты</td>
									<td class="graphMain bordered">Код страны отпр.</td>
									<td class="graphMain bordered">Код страны назн.</td>
									<td class="graphMain bordered">Кол-во гр.мест</td>
									<td class="graphMain bordered">№ партии</td>
									<td class="graphMain bordered">Вес нетто, кг</td>
									<td class="graphMain bordered">Рег ИД ПП</td>
									<td class="graphMain bordered">ТО погр.</td>
									<td class="graphMain bordered">Дата получ. поруч. на погр.</td>
									<!--td class="graphMain bordered">Отправитель</td>
									<td class="graphMain bordered">Получатель</td>
									<td class="graphMain bordered">Сведения о товаре</td>
									<td class="graphMain bordered">Перевозчик</td-->
								</tr>
								<xsl:for-each select="rtpp:Consignment">
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="rtpp:RegistrationNumber">
						<div class="title marg-top">Регистрационный номер уведомления о прибытии / убытии.</div>
					</xsl:if>
					<xsl:apply-templates select="rtpp:RegistrationNumber"/>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:AddressType -->
	<xsl:template match="cat_ru:Address">
		<xsl:text> </xsl:text>
		<xsl:for-each select="*">
			<xsl:apply-templates select="."/>
			<xsl:if test="position()!=last()">, </xsl:if>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:ContactType -->
	<xsl:template match="cat_ru:Contact">
		<xsl:if test="cat_ru:Phone">
		тел. 
		<xsl:for-each select="cat_ru:Phone">
				<xsl:apply-templates select="."/>
				<xsl:if test="position()!=last()">
					<xsl:text>, </xsl:text>
				</xsl:if>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="cat_ru:Fax">
		 факс <xsl:apply-templates select="cat_ru:Fax"/>
		</xsl:if>
		<xsl:if test="cat_ru:Telex">
		 телекс <xsl:apply-templates select="cat_ru:Telex"/>
		</xsl:if>
		<xsl:if test="cat_ru:E_mail">
		 email 
		<xsl:for-each select="cat_ru:E_mail">
				<xsl:apply-templates select="."/>
				<xsl:if test="position()!=last()">
					<xsl:text>, </xsl:text>
				</xsl:if>
			</xsl:for-each>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:ITNKZType -->
	<xsl:template match="cat_ru:ITN">
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Категория лица. Двухзначный цифровой код категории лица согласно учредительным документам или свидетельству о регистрации в качестве индивидуального предпринимателя</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="cat_ru:CategoryCode"/>
				</td>
			</tr>
		</table>
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Код КАТО. Двухзначный код КАТО в соответствии с классификатором кодов административно-территориальных объектов</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="cat_ru:KATOCode"/>
				</td>
			</tr>
		</table>
		<xsl:if test="cat_ru:RNN">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">РНН. Регистрационный налоговый номер, присваиваемый налоговыми органами Республики Казахстан</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:RNN"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:ITNReserv">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Резерв для ИТН</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:ITNReserv"/>
					</td>
				</tr>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:KGOrganizationFeaturesType -->
	<xsl:template match="cat_ru:KGOrganizationFeatures">
		<xsl:if test="cat_ru:KGINN">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">ИНН - идентификационный налоговый номер налогоплательщика, ПИН - персональный идентификационный номер</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:KGINN"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:KGOKPO">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Код Общереспубликанского классификатора предприятий и организаций (ОКПО) для юридических лиц и индивидуальных предпринимателей</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:KGOKPO"/>
					</td>
				</tr>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RAOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RAOrganizationFeatures">
		<xsl:if test="cat_ru:UNN">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Учетный номер налогоплательщика (УНН)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:UNN"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceNumber">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Номерной знак общественных услуг (НЗОУ)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:SocialServiceNumber"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceCertificate">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Номер справки об отсутствии номерного знака общественных услуг (НЗОУ)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:SocialServiceCertificate"/>
					</td>
				</tr>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RBOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RBOrganizationFeatures">
		<xsl:if test="cat_ru:UNP">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Учетный номер плательщика (УНП)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:UNP"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:RBIdentificationNumber">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификационный номер физического лица</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:RBIdentificationNumber"/>
					</td>
				</tr>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RFOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RFOrganizationFeatures">
		<xsl:if test="cat_ru:OGRN">
		 ОГРН <xsl:apply-templates select="cat_ru:OGRN"/>
		</xsl:if>
		<xsl:if test="cat_ru:INN">
		 ИНН <xsl:apply-templates select="cat_ru:INN"/>
		</xsl:if>
		<xsl:if test="cat_ru:KPP">
		 КПП <xsl:apply-templates select="cat_ru:KPP"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RKOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RKOrganizationFeatures">
		<xsl:if test="cat_ru:BIN">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Бизнес-идентификационный номер (БИН)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:BIN"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:IIN">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Индивидуальный идентификационный номер (ИИН)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:IIN"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:ITN"/>
		<xsl:if test="cat_ru:ITN">
			<div class="title marg-top">Идентификационный таможенный номер (ИТН)</div>
		</xsl:if>
		<xsl:apply-templates select="cat_ru:ITN"/>
	</xsl:template>
	<!-- Шаблон для типа rtpp:TransportforCarType -->
	<xsl:template match="rtpp:CarInformation">
		<xsl:if test="rtpp:TransportMeansQuantity">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Количество транспортных средств</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rtpp:TransportMeansQuantity"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Регистрационный номер транспортного средства</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="rtpp:TransportMeansRegId"/>
				</td>
			</tr>
		</table>
		<xsl:if test="rtpp:TransportMeansCountryCode">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Код страны, по правилам которой сформирован указанный регистрационный номер</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rtpp:TransportMeansCountryCode"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="rtpp:VINID">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификационный номер шасси (рамы) (VIN) транспортного средства, присвоенный изготовителем</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rtpp:VINID"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="rtpp:ChassisID">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификационный номер шасси (рамы) транспортного средства, присвоенный изготовителем</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rtpp:ChassisID"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="rtpp:BodyID">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификационный номер кузова (кабины) транспортного средства (шасси транспортного средства, самоходной машины), присвоенный изготовителем</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rtpp:BodyID"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="rtpp:MarkCode">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Код марки транспортного средства</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rtpp:MarkCode"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="rtpp:TransportMeansGrossMass">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Общая масса транспортного средства с грузом</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="SupplementaryQuantity" select="rtpp:TransportMeansGrossMass"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="rtpp:TransportModeCode">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Код вида транспортного средства</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rtpp:TransportModeCode"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="rtpp:TrailerDetails">
			<div class="title marg-top">Сведения о прицепном транспортном средстве</div>
			<table class="bordered w190">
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
					<xsl:for-each select="rtpp:TrailerDetails">
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</tbody>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа rtpp:TrailerDetailsType -->
	<xsl:template match="rtpp:TrailerDetails">
		<tr>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:TransportMeansRegId"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:TransportMeansCountryCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:VINID"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:ChassisID"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:BodyID"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:MarkCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:TransportModeCode"/>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:OrganizationType -->
	<xsl:template match="rtpp:Carrier|rtpp:Consignee|rtpp:Consignor">
		<xsl:if test="cat_ru:OrganizationName">
			<xsl:apply-templates select="cat_ru:OrganizationName"/>
		</xsl:if>
		<xsl:if test="cat_ru:ShortName and not(cat_ru:OrganizationName)">
			<xsl:apply-templates select="cat_ru:ShortName"/>
		</xsl:if>
		<xsl:apply-templates select="cat_ru:RFOrganizationFeatures"/>
		<xsl:apply-templates select="cat_ru:RKOrganizationFeatures"/>
		<xsl:apply-templates select="cat_ru:RBOrganizationFeatures"/>
		<xsl:apply-templates select="cat_ru:RAOrganizationFeatures"/>
		<xsl:apply-templates select="cat_ru:KGOrganizationFeatures"/>
		<xsl:if test="cat_ru:OKPOID">
			ОКПО <xsl:apply-templates select="cat_ru:OKPOID"/>
		</xsl:if>
		<xsl:if test="cat_ru:OKATOCode">
			ОКАТО <xsl:apply-templates select="cat_ru:OKATOCode"/>
		</xsl:if>
		<xsl:apply-templates select="cat_ru:Address"/>
		<xsl:apply-templates select="cat_ru:Contact"/>
	</xsl:template>
	<!-- Шаблон для типа rtpp:ConsignmentType -->
	<xsl:template match="rtpp:Consignment">
		<tr bgcolor="#e3e3e3">
			<td class="graphMain bordered" rowspan="5">
				<xsl:apply-templates select="rtpp:LotID"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:TTNNumber"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:TTNDate" mode="russian_date"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:CustomsNumber"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:GrossWeight" mode="translate_number"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:MeasureUnitQuantity" mode="translate_number"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:InvoicedAmount" mode="translate_number"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:InvoicedCurrencyCode3"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:DispatchCountryCode2"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:DestinationCountryCode2"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:TotalPlaces"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:ConsignmentSerNumber"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:NetWeightQuantity" mode="translate_number"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:PI_RegID"/>
			</td>
			<td class="graphMain bordered">
				<xsl:for-each select="rtpp:LoadingCustomsCode">
					<xsl:apply-templates select="."/>
					<br/>
				</xsl:for-each>
			</td>
			<td class="graphMain bordered">
				<xsl:for-each select="rtpp:LoadingRegistrationDate">
					<xsl:apply-templates select="." mode="russian_date"/>
					<br/>
				</xsl:for-each>
			</td>
		</tr>
		<tr>
			<td class="graphMain bordered" colspan="15">
				<div class="title">Отправитель</div>
				<xsl:if test="rtpp:Consignor">
					<xsl:apply-templates select="rtpp:Consignor"/>
				</xsl:if>
			</td>
		</tr>
		<tr>
			<td class="graphMain bordered" colspan="15">
				<div class="title">Получатель</div>
				<xsl:if test="rtpp:Consignee">
					<xsl:apply-templates select="rtpp:Consignee"/>
				</xsl:if>
			</td>
		</tr>
		<tr>
			<td class="graphMain bordered" colspan="15">
				<div class="title">Перевозчик</div>
				<xsl:if test="rtpp:Carrier">
					<xsl:apply-templates select="rtpp:Carrier"/>
				</xsl:if>
			</td>
		</tr>
		<tr>
			<td class="graphMain bordered" colspan="15">
				<div class="title">Сведения о товаре</div>
				<table class="bordered w190">
					<tbody>
						<tr class="title" bgcolor="#eeeeee">
							<td class="graphMain bordered">№ п/п</td>
							<td class="graphMain bordered">Код</td>
							<td class="graphMain bordered">Вес брутто, кг</td>
							<td class="graphMain bordered">Фактурная ст-ть</td>
							<td class="graphMain bordered">Код валюты</td>
							<td class="graphMain bordered">Номер конт.</td>
							<td class="graphMain bordered">Вес нетто, кг</td>
							<td class="graphMain bordered">Описание товара</td>
							<td class="graphMain bordered">Код страны происх.</td>
							<td class="graphMain bordered">Тип решения</td>
							<td class="graphMain bordered">Кол-во в ДЕИ</td>
							<td class="graphMain bordered">Упаковка</td>
							<td class="graphMain bordered">№ ДТ</td>
							<td class="graphMain bordered">Св-во о рег.</td>
							<td class="graphMain bordered">Номер MRN</td>
						</tr>
						<xsl:for-each select="rtpp:Goods">
							<xsl:apply-templates select="."/>
						</xsl:for-each>
					</tbody>
				</table>
				<br/>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа rtpp:GoodsType -->
	<xsl:template match="rtpp:Goods">
		<tr>
			<xsl:variable name="rowspan">
				<xsl:choose>
					<xsl:when test="count(rtpp:PresentedDocument) &gt; 0">2</xsl:when>
					<xsl:otherwise>1</xsl:otherwise>
				</xsl:choose>
			</xsl:variable>
			<td class="graphMain bordered" rowspan="{$rowspan}">
				<xsl:apply-templates select="rtpp:GoodsNumber"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:TNVEDCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:GrossWeight" mode="translate_number"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:InvoicedAmount" mode="translate_number"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:ContractCurrencyCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:for-each select="rtpp:ContainerIdentificator">
					<xsl:if test="position()!=1">, </xsl:if>
					<xsl:apply-templates select="."/>
				</xsl:for-each>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:NetWeightQuantity" mode="translate_number"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:GoodsDescription"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:OriginCountryCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:choose>
					<xsl:when test="rtpp:InspectionResType=0">
						<xsl:text>Решение не определено</xsl:text>
					</xsl:when>
					<xsl:when test="rtpp:InspectionResType=1">
						<xsl:text>Ввоз разрешен (разрешение)</xsl:text>
					</xsl:when>
					<xsl:when test="rtpp:InspectionResType=2">
						<xsl:text>Вывоз разрешен (разрешение)</xsl:text>
					</xsl:when>
					<xsl:when test="rtpp:InspectionResType=3">
						<xsl:text>Транзит разрешен (разрешение)</xsl:text>
					</xsl:when>
					<xsl:when test="rtpp:InspectionResType=4">
						<xsl:text>Ввоз запрещен (запрет)</xsl:text>
					</xsl:when>
					<xsl:when test="rtpp:InspectionResType=5">
						<xsl:text>Вывоз запрещен (запрет)</xsl:text>
					</xsl:when>
					<xsl:when test="rtpp:InspectionResType=6">
						<xsl:text>Транзит запрещен (запрет)</xsl:text>
					</xsl:when>
					<xsl:when test="rtpp:InspectionResType=7">
						<xsl:text>Отправить на ветеринарный досмотр (запрет)</xsl:text>
					</xsl:when>
					<xsl:when test="rtpp:InspectionResType=8">
						<xsl:text>Досмотр невозможен по техническим причинам (разрешение)</xsl:text>
					</xsl:when>
					<xsl:when test="rtpp:InspectionResType=9">
						<xsl:text>Груз задержан (запрет)</xsl:text>
					</xsl:when>
					<xsl:otherwise>
						<xsl:apply-templates select="rtpp:InspectionResType"/>
					</xsl:otherwise>
				</xsl:choose>
			</td>
			<td class="graphMain bordered">
				<xsl:if test="rtpp:SupplementaryQuantity">
					<xsl:apply-templates select="rtpp:SupplementaryQuantity"/>
				</xsl:if>
			</td>
			<td class="graphMain bordered">
				<xsl:for-each select="rtpp:PackingInformation">
					<xsl:apply-templates select="."/>
					<xsl:if test="position()!=last()">
						<br/>
					</xsl:if>
				</xsl:for-each>
			</td>
			<td class="graphMain bordered">
				<xsl:if test="rtpp:RegNumberDT">
					<xsl:apply-templates select="rtpp:RegNumberDT"/>
				</xsl:if>
			</td>
			<td class="graphMain bordered">
				<xsl:for-each select="rtpp:StateRegistrationCertif">
					<xsl:apply-templates select="."/>
					<xsl:if test="position()!=last()">
						<br/>
					</xsl:if>
				</xsl:for-each>
			</td>
			<td class="graphMain bordered">
				<xsl:for-each select="rtpp:MRN">
					<xsl:apply-templates select="."/>
					<xsl:if test="position()!=last()">,<br/>
					</xsl:if>
				</xsl:for-each>
			</td>
		</tr>
		<xsl:if test="count(rtpp:PresentedDocument) &gt; 0">
			<tr>
				<td class="graphMain bordered" colspan="14">
					<b><xsl:text>Представленные документы: </xsl:text></b>
					<xsl:for-each select="rtpp:PresentedDocument">
						<xsl:if test="position()!=1">; </xsl:if>
						<xsl:for-each select="*">
							<xsl:choose>
								<xsl:when test="contains(local-name(.), 'Number')">
									<xsl:text> № </xsl:text>
								</xsl:when>
								<xsl:when test="contains(local-name(.), 'Date')">
									<xsl:text> от </xsl:text>
								</xsl:when>
								<xsl:when test="contains(local-name(.), 'ModeCode')">
									<xsl:text>, код: </xsl:text>
								</xsl:when>
							</xsl:choose>
							<xsl:choose>
								<xsl:when test="contains(local-name(.), 'Date')">
									<xsl:apply-templates select="." mode="russian_date"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:apply-templates select="."/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:for-each>
				</td>
			</tr>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа rtpp:MDPInfoType -->
	<xsl:template match="rtpp:MDPInfo">
		<tr>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:MDPSeriesNumber"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:MDPNumber"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rtpp:MDPHolder"/>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:PackingInformationType -->
	<xsl:template match="rtpp:PackingInformation">
		<xsl:for-each select="*">
			<xsl:choose>
				<xsl:when test="local-name()='InfoKindCode'">
					<xsl:choose>
						<xsl:when test=".='0'">упаковка</xsl:when>
						<xsl:when test=".='1'">тара</xsl:when>
						<xsl:when test=".='2'">груз</xsl:when>
						<xsl:when test=".='3'">поддон</xsl:when>
						<xsl:when test=".='4'">инд.уп.</xsl:when>
						<xsl:otherwise>
							<xsl:apply-templates select="."/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:when>
				<xsl:otherwise>
					<xsl:apply-templates select="."/>
				</xsl:otherwise>
			</xsl:choose>
			<xsl:if test="position()!=last() and local-name()!='CargoDescriptionText'">, </xsl:if>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="rtpp:RegistrationNumber|rtpp:RegNumberDT">
		<xsl:apply-templates select="cat_ru:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="cat_ru:RegistrationDate" mode="GTDdate"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="cat_ru:GTDNumber"/>
	</xsl:template>
	<xsl:template match="rtpp:ServiceInfo">
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Идентификатор сообщения о  прибытии/убытии</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="rtpp:TransportID"/>
				</td>
			</tr>
		</table>
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Дата подачи документов (для СВР ПП)/Дата формирования запроса на выявление рисков (для АИСТ-М)</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="rtpp:CrossDate" mode="russian_date_time"/>
				</td>
			</tr>
		</table>
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Код таможенного органа (КТАМ)</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="rtpp:CustomsID"/>
				</td>
			</tr>
		</table>
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Направление перемещения: ИМ (прибытие)/ ЭК (убытие)</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="rtpp:CustomsProcedure"/>
				</td>
			</tr>
		</table>
	</xsl:template>
	<!-- Шаблон для типа rtpp:StateRegistrationCertifType -->
	<xsl:template match="rtpp:StateRegistrationCertif">
		<xsl:if test="rtpp:CertificateNumber">
		№	<xsl:apply-templates select="rtpp:CertificateNumber"/>
		</xsl:if>
		<xsl:if test="rtpp:CertStatus">
		 статус <xsl:value-of select="translate(rtpp:CertStatus, '.', ',')"/>
		</xsl:if>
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
					<xsl:apply-templates select="."/>
					<xsl:text>)</xsl:text>
				</xsl:when>
				<xsl:otherwise>
					<xsl:apply-templates select="."/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа rtpp:RWInformationType -->
	<xsl:template match="rtpp:RWInformation">
		<xsl:if test="rtpp:TrainNumber">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор поезда/состава</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rtpp:TrainNumber"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="rtpp:TrainIndex">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Индекс поезда</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rtpp:TrainIndex"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="rtpp:TransportMeansQuantity">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Количество транспортных средств</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rtpp:TransportMeansQuantity"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="rtpp:TransportMeansDetails">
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
					<xsl:for-each select="rtpp:TransportMeansDetails">
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</tbody>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа rtpp:TransportMeansDetailsType -->
	<xsl:template match="rtpp:TransportMeansDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rtpp:TransportMeansRegId"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="rtpp:ContainerIdentificator">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rtpp:CountryCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="rtpp:FullItemCode='true' or rtpp:FullItemCode='1'">
							<xsl:text>НЕТ</xsl:text>
						</xsl:when>
						<xsl:when test="rtpp:FullItemCode='false' or rtpp:FullItemCode='0'">
							<xsl:text>ДА</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:apply-templates select="rtpp:FullItemCode"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="rtpp:ReturnIndicator='true' or rtpp:ReturnIndicator='1'">
							<xsl:text>ДА</xsl:text>
						</xsl:when>
						<xsl:when test="rtpp:ReturnIndicator='false' or rtpp:ReturnIndicator='0'">
							<xsl:text>НЕТ</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:apply-templates select="rtpp:ReturnIndicator"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rtpp:TransportModeCode"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rtpp:TrainInformationType -->
	<xsl:template match="rtpp:TrainInformation">
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Код вида транспортного средства по классификатору видов транспорта и транспортировки товаров.</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="rtpp:TransportModeCode"/>
				</td>
			</tr>
		</table>
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Номер вагона</td>
				<td class="graphMain value" style="width:50%">
					<xsl:for-each select="rtpp:WagonNumber">
						<xsl:apply-templates select="."/>
						<xsl:if test="position()!=last()">
							<xsl:text>, </xsl:text>
						</xsl:if>
					</xsl:for-each>
				</td>
			</tr>
		</table>
	</xsl:template>
	<!-- Шаблон для типа rtpp:TransportType -->
	<xsl:template match="rtpp:Transport">
		<xsl:if test="rtpp:Weight">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Вес ТС с товарами по документам в кг</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="translate(rtpp:Weight, '.', ',')"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="rtpp:BatchQuantity">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Количество партий</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rtpp:BatchQuantity"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="rtpp:FactWeight">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Вес ТС с товаром фактический (результат взвешивания) в кг</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="translate(rtpp:FactWeight, '.', ',')"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="rtpp:PI_RegID">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Регистрационный идентификатор предварительной информации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rtpp:PI_RegID"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="rtpp:StatusCode">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Статус весогабаритного контроля</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="rtpp:StatusCode=1">
								<xsl:text>Ошибка в параметрах запроса</xsl:text>
							</xsl:when>
							<xsl:when test="rtpp:StatusCode=2">
								<xsl:text>Положительный результат проверки</xsl:text>
							</xsl:when>
							<xsl:when test="rtpp:StatusCode=3">
								<xsl:text>Не найдено действующее разрешение по гос</xsl:text>
							</xsl:when>
							<xsl:when test="rtpp:StatusCode=4">
								<xsl:text>Указанное разрешение не зарегистрировано</xsl:text>
							</xsl:when>
							<xsl:when test="rtpp:StatusCode=5">
								<xsl:text>Параметры АТС, дата или место проезда не соответствуют указанным в разрешении</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:apply-templates select="rtpp:StatusCode"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="rtpp:PermitDocumentStatus">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Статус разрешения на поездку</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="rtpp:PermitDocumentStatus=1">Действует</xsl:when>
							<xsl:when test="rtpp:PermitDocumentStatus=2">Истек срок действия</xsl:when>
							<xsl:when test="rtpp:PermitDocumentStatus=3">Приостановлено</xsl:when>
							<xsl:when test="rtpp:PermitDocumentStatus=4">Аннулировано</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="translate(rtpp:PermitDocumentStatus, '.', ',')"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="rtpp:PermitStatus">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Статус разрешения ОГ/карточки допуска</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="rtpp:PermitStatus=1">
								<xsl:text>Действующий</xsl:text>
							</xsl:when>
							<xsl:when test="rtpp:PermitStatus=2">
								<xsl:text>Приостановлен</xsl:text>
							</xsl:when>
							<xsl:when test="rtpp:PermitStatus=3">
								<xsl:text>Аннулирован</xsl:text>
							</xsl:when>
							<xsl:when test="rtpp:PermitStatus=4">
								<xsl:text>Истек срок действия</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:apply-templates select="rtpp:PermitStatus"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="rtpp:AirInformation">
			<div class="title marg-top">Сведения о воздушном транспорте</div>
			<div>
				<xsl:apply-templates select="rtpp:AirInformation"/>
			</div>
		</xsl:if>
		<xsl:if test="rtpp:CarInformation">
			<div class="title marg-top">Сведения об автомобильном транспорте</div>
			<div>
				<xsl:apply-templates select="rtpp:CarInformation"/>
			</div>
		</xsl:if>
		<xsl:if test="rtpp:RWInformation">
			<div class="title marg-top">Сведения о железнодорожном транспорте</div>
			<div>
				<xsl:apply-templates select="rtpp:RWInformation"/>
			</div>
		</xsl:if>
		<xsl:if test="rtpp:SeaInformation">
			<div class="title marg-top">Сведения о водном транспорте</div>
			<div>
				<xsl:apply-templates select="rtpp:SeaInformation"/>
			</div>
		</xsl:if>
		<xsl:if test="rtpp:Carrier"/>
		<xsl:if test="rtpp:Carrier">
			<div class="title marg-top">Сведения о перевозчике товаров</div>
		</xsl:if>
		<xsl:apply-templates select="rtpp:Carrier"/>
		<xsl:if test="rtpp:MDPInfo">
			<div class="title marg-top">Информация о книжке МДП</div>
			<table class="bordered w190">
				<tbody>
					<tr class="title" bgcolor="silver">
						<td class="graphMain bordered">Серия МДП</td>
						<td class="graphMain bordered">Номер книжки МДП</td>
						<td class="graphMain bordered">Номер держателя книжки МДП</td>
					</tr>
					<xsl:for-each select="rtpp:MDPInfo">
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</tbody>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:TransportMeansBaseType -->
	<xsl:template match="rtpp:TransportMeansBase">
		<tr>
			<td class="graphMain bordered">
				<xsl:apply-templates select="cat_ru:VIN"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="cat_ru:TransportKindCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="cat_ru:TransportMarkCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="cat_ru:TransportIdentifier"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="cat_ru:TransportMeansNationalityCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="cat_ru:ActiveTransportIdentifier"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="cat_ru:TransportRegNumber"/>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа rtpp:AirInformationType -->
	<xsl:template match="rtpp:AirInformation">
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Регистрационный номер воздушного судна (номер борта или название)</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="rtpp:AirRegNumber"/>
				</td>
			</tr>
		</table>
		<xsl:if test="rtpp:AirNationalityCode">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Код страны принадлежности транспорта</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rtpp:AirNationalityCode"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="rtpp:TransportModeCode">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Код вида транспортного средства</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rtpp:TransportModeCode"/>
					</td>
				</tr>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа rtpp:SeaInformationType -->
	<xsl:template match="rtpp:SeaInformation">
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Наименование судна</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="rtpp:ShipName"/>
				</td>
			</tr>
		</table>
		<xsl:if test="rtpp:NationalityCode">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Код страны принадлежности транспорта</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rtpp:NationalityCode"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="rtpp:ShipIMONumber">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">ИМО номер судна</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rtpp:ShipIMONumber"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="rtpp:ShipType">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Тип судна</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rtpp:ShipType"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="rtpp:ShipTypeCode">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Код типа судна</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rtpp:ShipTypeCode"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="rtpp:TransportModeCode">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Код вида транспортного средства</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rtpp:TransportModeCode"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="rtpp:ShipDetails">
			<div class="title marg-top">Сведения о национальной регистрации водного судна</div>
			<div>
				<xsl:apply-templates select="rtpp:ShipDetails"/>
			</div>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа rtpp:ShipDetailsType -->
	<xsl:template match="//*[local-name()='RevealingTransportPP']//*" priority="-1">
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
	<xsl:template match="rtpp:ShipDetails">
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Код страны регистрации (государства флага) судна</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="rtpp:ShipCountryCode"/>
				</td>
			</tr>
		</table>
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Идентификатор, присвоенный водному судну при внесении в реестр</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="rtpp:ShipId"/>
				</td>
			</tr>
		</table>
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Вид реестра</td>
				<td class="value graphMain" style="width:50%">
					<xsl:choose>
						<xsl:when test="rtpp:RegistryKind='1'">
							<xsl:text>Государственный реестр (Государственный судовой реестр)</xsl:text>
						</xsl:when>
						<xsl:when test="rtpp:RegistryKind='2'">
							<xsl:text>Международный реестр судов</xsl:text>
						</xsl:when>
						<xsl:when test="rtpp:RegistryKind='3'">
							<xsl:text>Бербоут-чартерный реестр</xsl:text>
						</xsl:when>
						<xsl:when test="rtpp:RegistryKind='4'">
							<xsl:text>еестр маломерных судов (судовой реестр)</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:apply-templates select="rtpp:RegistryKind"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
			</tr>
		</table>
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Кодовое обозначение порта</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="rtpp:PortCode"/>
				</td>
			</tr>
		</table>
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Дата регистрации судна в реестре</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="rtpp:RegistrationDate" mode="russian_date"/>
				</td>
			</tr>
		</table>
	</xsl:template>
	<xsl:template name="russian_date_time">
		<xsl:param name="dateIn"/>
		<xsl:call-template name="russian_date">
			<xsl:with-param name="dateIn" select="$dateIn"/>
		</xsl:call-template>
		<xsl:text> </xsl:text>
		<xsl:value-of select="substring($dateIn, 12, 8)"/>
	</xsl:template>
	<xsl:template match="*" mode="russian_date_time">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date_time">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template name="GTDdate">
		<xsl:param name="dateIn"/>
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
	<xsl:template match="*" mode="GTDdate">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="GTDdate">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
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
