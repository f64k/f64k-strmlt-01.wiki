<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.27.0" xmlns:DTInfo_res="urn:customs.ru:Information:SQDocuments:RosStandartDTInfoReq:5.27.0">
	<!-- Шаблон для типа RosStandartDTInfoReqType -->
	<xsl:template match="DTInfo_res:RosStandartDTInfoReq">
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
					margin: 10px auto;
					margin-top: 6pt;
					margin-bottom: 6pt;
					padding: 10mm;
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
					font-size: 10pt;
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
									<h2>Запрос сведений из декларации на товары и таможенного приходного ордера</h2>
								</td>
							</tr>
						</tbody>
					</table>
					<!--table class="w190">
						<tr>
							<td class="annot graphMain" style="width:50%">Уникальный идентификатор документа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="cat_ru:DocumentID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="cat_ru:RefDocumentID">
						<table class="w190">
							<tr>
								<td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="cat_ru:RefDocumentID"/>
								</td>
							</tr>
						</table>
					</xsl:if-->
					<xsl:if test="DTInfo_res:RequestDescription">
						<div class="title marg-top">ПАРАМЕТРЫ ЗАПРОСА</div>
						<xsl:apply-templates select="DTInfo_res:RequestDescription"/>
					</xsl:if>
					<br/>
					<xsl:if test="DTInfo_res:Request">
						<div class="title marg-top">ЗАПРОС</div>
						<xsl:apply-templates select="DTInfo_res:Request"/>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа DTInfo_res:OrganizationType -->
	<xsl:template match="DTInfo_res:Consignee| DTInfo_res:Consignor| DTInfo_res:BranchDescription| DTInfo_res:Manufacturer">
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="border-top: 1px solid silver" colspan="2"/>
			</tr>
			<xsl:if test="cat_ru:OrganizationName or cat_ru:ShortName">
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование организации / ФИО физического лица</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:OrganizationName"/>
						<xsl:if test="cat_ru:ShortName">
							<xsl:if test="cat_ru:OrganizationName"> (</xsl:if>
							<xsl:value-of select="cat_ru:ShortName"/>
							<xsl:if test="cat_ru:OrganizationName">)</xsl:if>
						</xsl:if>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="cat_ru:OrganizationLanguage">
				<tr>
					<td class="annot graphMain" style="width:50%">Код языка для заполнения наименования </td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:OrganizationLanguage"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="cat_ru:RFOrganizationFeatures or cat_ru:RKOrganizationFeatures or cat_ru:RBOrganizationFeatures or cat_ru:RAOrganizationFeatures or cat_ru:KGOrganizationFeatures or RUScat_ru:CountryA2Code or RUScat_ru:BusinessEntityTypeCode or RUScat_ru:BusinessEntityTypeName or RUScat_ru:UITN or RUScat_ru:PersonId">
				<tr>
					<td class="annot graphMain" style="width:50%">Сведения об организации</td>
					<td class="graphMain value" style="width:50%">
						<xsl:apply-templates select="cat_ru:RFOrganizationFeatures"/>
						<xsl:apply-templates select="cat_ru:RKOrganizationFeatures"/>
						<xsl:apply-templates select="cat_ru:RBOrganizationFeatures"/>
						<xsl:apply-templates select="cat_ru:RAOrganizationFeatures"/>
						<xsl:apply-templates select="cat_ru:KGOrganizationFeatures"/>
						<xsl:if test="RUScat_ru:CountryA2Code">
							<xsl:text> </xsl:text>
		Код страны:
		<xsl:value-of select="RUScat_ru:CountryA2Code"/>
						</xsl:if>
						<xsl:if test="RUScat_ru:BusinessEntityTypeCode">
							<xsl:text> </xsl:text>
							<xsl:apply-templates select="RUScat_ru:BusinessEntityTypeCode"/>
						</xsl:if>
						<xsl:if test="RUScat_ru:BusinessEntityTypeName">
							<xsl:text> </xsl:text>
		Наименование ОПФ:
		<xsl:value-of select="RUScat_ru:BusinessEntityTypeName"/>
						</xsl:if>
						<xsl:if test="RUScat_ru:UITN">
							<xsl:text> </xsl:text>
		УИТН:
			<xsl:apply-templates select="RUScat_ru:UITN"/>
						</xsl:if>
						<xsl:if test="RUScat_ru:PersonId">
							<xsl:text> </xsl:text>
		УИ ФЛ:
		<xsl:value-of select="RUScat_ru:PersonId"/>
						</xsl:if>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="cat_ru:Address">
				<tr>
					<td class="annot graphMain" style="width:50%">Адрес организации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:Address"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="RUScat_ru:SubjectAddressDetails">
				<tr>
					<td class="annot graphMain" style="width:50%">Адрес организации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:for-each select="RUScat_ru:SubjectAddressDetails">
							<xsl:apply-templates select="."/>
							<br/>
						</xsl:for-each>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="DTInfo_res:JuridicalAddress">
				<tr>
					<td class="annot graphMain" style="width:50%">Юридический адрес</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="DTInfo_res:JuridicalAddress"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="RUScat_ru:IdentityCard">
				<tr>
					<td class="annot graphMain" style="width:50%">Документ, удостоверяющий личность</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="RUScat_ru:IdentityCard"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="RUScat_ru:CommunicationDetails">
				<tr>
					<td class="annot graphMain" style="width:50%">Контактная информация</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="RUScat_ru:CommunicationDetails"/>
					</td>
				</tr>
			</xsl:if>
		</table>
		<xsl:if test="DTInfo_res:BranchDescription">
			<div class="marg-top">
				<i>Сведения об обособленном подразделении</i>
			</div>
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:2%"/>
					<td class="annot graphMain" style="width:98%">
						<xsl:apply-templates select="DTInfo_res:BranchDescription"/>
					</td>
				</tr>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:AutomobileType -->
	<xsl:template match="DTInfo_res:GoodsAutomobile">
		<tr>
			<td class="graphMain bordered">
				<xsl:value-of select="catESAD_cu:Model"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="catESAD_cu:Mark"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="catESAD_cu:MarkCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="catESAD_cu:OfftakeYear"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates mode="SupplementaryQuantity" select="catESAD_cu:EngineVolumeQuanity"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="catESAD_cu:VINID"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="catESAD_cu:BodyID"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="catESAD_cu:EngineID"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="catESAD_cu:ChassisID"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="catESAD_cu:CabID"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="catESAD_cu:EmergencyDeviceID"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="catESAD_cu:IdentityCardNumber"/>
			</td>
			<td class="graphMain bordered">
				<xsl:if test="catESAD_cu:CarCostInfo">
					<xsl:value-of select="translate(catESAD_cu:CarCostInfo/catESAD_cu:CarCost, '.', ',')"/>
					<xsl:text> (</xsl:text>
					<xsl:value-of select="catESAD_cu:CarCostInfo/catESAD_cu:CarCostCurrencyCode"/>
					<xsl:text>)</xsl:text>
				</xsl:if>
			</td>
			<td class="graphMain bordered">
				<xsl:for-each select="catESAD_cu:EngineMaxPowerMeasure">
					<xsl:apply-templates mode="SupplementaryQuantity" select="."/>
					<br/>
				</xsl:for-each>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates mode="SupplementaryQuantity" select="catESAD_cu:PassedKilometerQuantity"/>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:GoodsGroupDescriptionType -->
	<xsl:template match="DTInfo_res:GoodsGroupDescription">
		<xsl:if test="catESAD_cu:RKTNVED">
			Код ТН ВЭД ЕАЭС: <xsl:value-of select="catESAD_cu:RKTNVED"/>
			<br/>
		</xsl:if>
		<xsl:apply-templates select="catESAD_cu:GoodsDescription"/>
		<br/>
		<xsl:if test="catESAD_cu:ObjectOrdinal">Номер (позиция) компонента товара: <xsl:value-of select="catESAD_cu:ObjectOrdinal"/>
			<br/>
		</xsl:if>
		<xsl:if test="catESAD_cu:ComponentNumber">Сборочный номер компонента товара: <xsl:value-of select="catESAD_cu:ComponentNumber"/>
			<br/>
		</xsl:if>
		<xsl:if test="catESAD_cu:GoodsGroupInformation">
			<div class="marg-top">
				<i>Характеристика товаров в группе</i>
			</div>
			<table class="bordered w190">
				<tr class="title">
					<td class="graphMain bordered">Сведения о производителе</td>
					<td class="graphMain bordered">Тов. знак</td>
					<td class="graphMain bordered">Марка товара</td>
					<td class="graphMain bordered">Модель товара</td>
					<td class="graphMain bordered">Артикул товара</td>
					<td class="graphMain bordered">Стандарт</td>
					<td class="graphMain bordered">Сорт</td>
					<td class="graphMain bordered">Сведения о лесоматериалах</td>
					<td class="graphMain bordered">Размеры</td>
					<td class="graphMain bordered">Дата выпуска</td>
					<td class="graphMain bordered">Серийный номер</td>
					<td class="graphMain bordered">Количество товаров</td>
				</tr>
				<xsl:for-each select="catESAD_cu:GoodsGroupInformation">
					<xsl:apply-templates select="."/>
				</xsl:for-each>
			</table>
		</xsl:if>
		<br/>
	</xsl:template>
	<!-- Шаблон для типа DTInfo_res:GoodsInfoType -->
	<xsl:template match="DTInfo_res:GoodsInfo">
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="border-top: 1px solid silver" colspan="2">
					<i>Порядковый номер декларируемого товара <xsl:value-of select="DTInfo_res:GoodsNumeric"/>
					</i>
					<br/>
					<xsl:apply-templates select="DTInfo_res:GoodsDescription"/>
				</td>
			</tr>
			<xsl:if test="DTInfo_res:GoodsAutomobile">
				<tr>
					<td class="annot graphMain" colspan="2">
						<div class="marg-top">
							<i>Сведения об автомобилях</i>
						</div>
						<table class="bordered w190">
							<tr class="title">
								<td class="graphMain bordered">Марка, модель</td>
								<td class="graphMain bordered">Наим. марки</td>
								<td class="graphMain bordered">Код марки</td>
								<td class="graphMain bordered">Год изг.</td>
								<td class="graphMain bordered">Раб. об. дв.</td>
								<td class="graphMain bordered">VIN</td>
								<td class="graphMain bordered">ID кузова</td>
								<td class="graphMain bordered">ID двигателя</td>
								<td class="graphMain bordered">ID шасси</td>
								<td class="graphMain bordered">ID кабины</td>
								<td class="graphMain bordered">ID устройства или системы вызова экстренных оперативных служб</td>
								<td class="graphMain bordered">№ удостов.</td>
								<td class="graphMain bordered">Стоимость</td>
								<td class="graphMain bordered">Максимальная мощность двигателя</td>
								<td class="graphMain bordered">Пробег</td>
							</tr>
							<xsl:for-each select="DTInfo_res:GoodsAutomobile">
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</table>
						<br/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="DTInfo_res:GoodsGroupDescription">
				<tr>
					<td class="annot graphMain" colspan="2">
						<xsl:choose>
							<xsl:when test="count(DTInfo_res:GoodsGroupDescription)=1">
								<div class="marg-top">
									<i>Описание и характеристика товаров</i>
								</div>
							</xsl:when>
							<xsl:otherwise>
								<div class="marg-top">
									<i>Описание группы товаров одного наименования с отличающимися от других групп характеристиками</i>
								</div>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
				<xsl:for-each select="DTInfo_res:GoodsGroupDescription">
					<tr>
						<td class="annot graphMain" style="width:2%; border-top: 1px dotted silver">
							<xsl:value-of select="position()"/>.</td>
						<td class="annot graphMain" style="border-top: 1px dotted silver">
							<xsl:apply-templates select="."/>
						</td>
					</tr>
				</xsl:for-each>
			</xsl:if>
		</table>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:AddressType -->
	<xsl:template match="DTInfo_res:JuridicalAddress">
		<xsl:for-each select="*">
			<xsl:value-of select="."/>
			<xsl:if test="position()!=last()">, </xsl:if>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="DTInfo_res:NumberDT">
		<xsl:value-of select="cat_ru:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:call-template name="russian_date_gtd">
			<xsl:with-param name="dateIn" select="cat_ru:RegistrationDate"/>
		</xsl:call-template>
		<xsl:text>/</xsl:text>
		<xsl:value-of select="cat_ru:GTDNumber"/>
	</xsl:template>
	<!-- Шаблон для типа DTInfo_res:TPOIDType -->
	<xsl:template match="DTInfo_res:NumberTPO">
		<xsl:value-of select="DTInfo_res:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:call-template name="russian_date_gtd">
			<xsl:with-param name="dateIn" select="DTInfo_res:RegistrationDate"/>
		</xsl:call-template>
		<xsl:text>/</xsl:text>
		<xsl:value-of select="DTInfo_res:TPONumber"/>
	</xsl:template>
	<!-- Шаблон для типа DTInfo_res:RequestType -->
	<xsl:template match="DTInfo_res:Request">
		<xsl:if test="DTInfo_res:NumberDT">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Регистрационный номер ДТ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="DTInfo_res:NumberDT"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="DTInfo_res:NumberTPO">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Регистрационный номер ТПО</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="DTInfo_res:NumberTPO"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="DTInfo_res:Consignor">
			<div class="title marg-top">Отправитель/Экспортер</div>
			<xsl:apply-templates select="DTInfo_res:Consignor"/>
		</xsl:if>
		<xsl:if test="DTInfo_res:Consignee">
			<div class="title marg-top">Получатель/Импортер</div>
			<xsl:apply-templates select="DTInfo_res:Consignee"/>
		</xsl:if>
		<xsl:if test="DTInfo_res:Manufacturer">
			<div class="title marg-top">Сведения о производителе</div>
			<xsl:apply-templates select="DTInfo_res:Manufacturer"/>
		</xsl:if>
		<xsl:if test="DTInfo_res:GoodsInfo">
			<div class="title marg-top">Сведения о товаре/продукции</div>
			<table class="w190">
				<xsl:for-each select="DTInfo_res:GoodsInfo">
					<xsl:apply-templates select="."/>
				</xsl:for-each>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа DTInfo_res:RequestDescriptionType -->
	<xsl:template match="DTInfo_res:RequestDescription">
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%" colspan="2">Кем направлен</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="DTInfo_res:OrgSender"/>
				</td>
			</tr>
			<tr>
				<td class="annot graphMain" style="width:2%"/>
				<td class="annot graphMain" style="width:48%">Способы удостоверения лица, направившего запрос</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="DTInfo_res:WaysIdentify"/>
				</td>
			</tr>
			<tr>
				<td class="annot graphMain" style="width:2%"/>
				<td class="annot graphMain" style="width:48%">Способ направления запроса</td>
				<td class="value graphMain" style="width:50%">
					<xsl:choose>
						<xsl:when test="DTInfo_res:TransmittingCode=1">по каналам СМЭВ</xsl:when>
						<xsl:when test="DTInfo_res:TransmittingCode=2">по каналам РСМЭВ</xsl:when>
						<xsl:when test="DTInfo_res:TransmittingCode=3">по иным электронным каналам</xsl:when>
						<xsl:when test="DTInfo_res:TransmittingCode=4">по почте</xsl:when>
						<xsl:when test="DTInfo_res:TransmittingCode=5">по факсу</xsl:when>
						<xsl:when test="DTInfo_res:TransmittingCode=6">курьером</xsl:when>
						<xsl:when test="DTInfo_res:TransmittingCode=7">другое или сочетание способов</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="DTInfo_res:TransmittingCode"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
			</tr>
			<tr>
				<td class="annot graphMain" style="width:50%" colspan="2">Кому направлен</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="DTInfo_res:OrgReceiver"/>
				</td>
			</tr>
			<tr>
				<td class="annot graphMain" style="width:50%" colspan="2">Наименование государственной или муниципальной функции</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="DTInfo_res:ForWhat"/>
				</td>
			</tr>
			<tr>
				<td class="annot graphMain" style="width:50%" colspan="2">Положения нормативного правового акта, в котором установлено требование о предоставлении документа и(или) информации</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="DTInfo_res:OrderName"/>
				</td>
			</tr>
			<tr>
				<td class="annot graphMain" style="width:50%" colspan="2">Наименование запрашиваемого документа и (или) информации</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="DTInfo_res:NameRequestInfo"/>
				</td>
			</tr>
		</table>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:GoodsGroupInformationType -->
	<xsl:template match="catESAD_cu:GoodsGroupInformation">
		<tr>
			<td class="graphMain bordered">
				<xsl:value-of select="catESAD_cu:Manufacturer"/>
				<xsl:if test="catESAD_cu:ManufacturerINN">
					<xsl:text> ИНН </xsl:text>
					<xsl:value-of select="catESAD_cu:ManufacturerINN"/>
				</xsl:if>
				<xsl:if test="catESAD_cu:ManufacturerKPP">
					<xsl:text> КПП </xsl:text>
					<xsl:value-of select="catESAD_cu:ManufacturerKPP"/>
				</xsl:if>
				<xsl:if test="catESAD_cu:ManufacturerOKATO">
					<xsl:text> ОКАТО </xsl:text>
					<xsl:value-of select="catESAD_cu:ManufacturerOKATO"/>
				</xsl:if>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="catESAD_cu:TradeMark"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="catESAD_cu:GoodsMark"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="catESAD_cu:GoodsModel"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="catESAD_cu:GoodsMarking"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="catESAD_cu:GoodsStandard"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="catESAD_cu:GoodsSort"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="catESAD_cu:WoodDescriptionDetails"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="catESAD_cu:Dimensions"/>
			</td>
			<td class="graphMain bordered">
				<xsl:call-template name="russian_date">
					<xsl:with-param name="dateIn" select="catESAD_cu:DateIssue"/>
				</xsl:call-template>
			</td>
			<td class="graphMain bordered">
				<xsl:for-each select="catESAD_cu:SerialNumber">
					<xsl:value-of select="."/>
					<xsl:if test="position()!=last()">, </xsl:if>
				</xsl:for-each>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="catESAD_cu:GoodsGroupQuantity"/>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:SupplementaryQuantityType -->
	<xsl:template match="catESAD_cu:GoodsGroupQuantity">
		<xsl:value-of select="translate(catESAD_cu:GoodsQuantity, '.', ',')"/>
		<xsl:if test="catESAD_cu:MeasureUnitQualifierName">
			<xsl:text> </xsl:text>
			<xsl:value-of select="catESAD_cu:MeasureUnitQualifierName"/>
		</xsl:if>
		<xsl:if test="catESAD_cu:MeasureUnitQualifierCode">
			<xsl:text> (</xsl:text>
			<xsl:value-of select="catESAD_cu:MeasureUnitQualifierCode"/>
			<xsl:text>)</xsl:text>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:AddressType -->
	<xsl:template match="cat_ru:Address">
		<xsl:for-each select="*">
			<xsl:value-of select="."/>
			<xsl:if test="position()!=last()">, </xsl:if>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:ContactType -->
	<xsl:template match="RUScat_ru:CommunicationDetails">
		<xsl:if test="cat_ru:Phone">
			<xsl:text>тел.: </xsl:text>
			<xsl:for-each select="cat_ru:Phone">
				<xsl:value-of select="."/>
				<xsl:if test="position()!=last()">, </xsl:if>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="cat_ru:Fax">
			<xsl:text> факс: </xsl:text>
			<xsl:value-of select="cat_ru:Fax"/>
		</xsl:if>
		<xsl:if test="cat_ru:Telex">
			<xsl:text> телекс: </xsl:text>
			<xsl:value-of select="cat_ru:Telex"/>
		</xsl:if>
		<xsl:if test="cat_ru:E_mail">
			<xsl:text> e-mail: </xsl:text>
			<xsl:for-each select="cat_ru:E_mail">
				<xsl:value-of select="."/>
				<xsl:if test="position()!=last()">, </xsl:if>
			</xsl:for-each>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:RUIdentityCardType -->
	<xsl:template match="RUScat_ru:IdentityCard">
		<xsl:if test="RUScat_ru:IdentityCardName">
			<xsl:value-of select="RUScat_ru:IdentityCardName"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:FullIdentityCardName">
			<xsl:text> </xsl:text>
			<xsl:value-of select="RUScat_ru:FullIdentityCardName"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardCode">(код вида документа - <xsl:value-of select="RUScat_ru:IdentityCardCode"/>)</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardName or RUScat_ru:IdentityCardCode">
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardSeries or RUScat_ru:IdentityCardNumber">
			<span>
			Серия, номер:
			<xsl:value-of select="RUScat_ru:IdentityCardSeries"/>
				<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				<xsl:value-of select="RUScat_ru:IdentityCardNumber"/>
			</span>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardDate or RUScat_ru:OrganizationName">
		Выдан
		<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="RUScat_ru:IdentityCardDate"/>
			</xsl:call-template>
			<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
			<xsl:value-of select="RUScat_ru:OrganizationName"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:IssuerCode">
			<xsl:text>Код подразделения: </xsl:text>
			<xsl:value-of select="RUScat_ru:IssuerCode"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:AuthorityId">
			<xsl:text>Идентификатор организации: </xsl:text>
			<xsl:value-of select="RUScat_ru:AuthorityId"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:CountryCode">
			<xsl:text>Код страны: </xsl:text>
			<xsl:value-of select="RUScat_ru:CountryCode"/>
			<xsl:text> </xsl:text>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:ITNKZType -->
	<xsl:template match="cat_ru:ITN">
		<xsl:value-of select="cat_ru:CategoryCode"/>
		<xsl:text>-</xsl:text>
		<xsl:value-of select="cat_ru:KATOCode"/>
		<xsl:if test="cat_ru:RNN">
			<xsl:text>/</xsl:text>
			<xsl:value-of select="cat_ru:RNN"/>
		</xsl:if>
		<!--xsl:if test="cat_ru:ITNReserv">
			<xsl:if test="cat_ru:RNN"><xsl:text>/00000000</xsl:text></xsl:if>
			<xsl:text>/</xsl:text>
			<xsl:value-of select="cat_ru:ITNReserv"/>
		</xsl:if-->
	</xsl:template>
	<!-- Шаблон для типа cat_ru:KGOrganizationFeaturesType -->
	<xsl:template match="cat_ru:KGOrganizationFeatures">
		<xsl:if test="cat_ru:KGINN">
			<xsl:text>ИНН / ПИН: </xsl:text>
			<xsl:value-of select="cat_ru:KGINN"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:KGOKPO">
			<xsl:text>ОКПО: </xsl:text>
			<xsl:value-of select="cat_ru:KGOKPO"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RAOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RAOrganizationFeatures">
		<xsl:if test="cat_ru:UNN">
			<xsl:text>УНН: </xsl:text>
			<xsl:value-of select="cat_ru:UNN"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceNumber">
			<xsl:text>НЗОУ: </xsl:text>
			<xsl:value-of select="cat_ru:SocialServiceNumber"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceCertificate">
			<xsl:text>Номер справки об отсутствии НЗОУ: </xsl:text>
			<xsl:value-of select="cat_ru:SocialServiceCertificate"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RBOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RBOrganizationFeatures">
		<xsl:if test="cat_ru:UNP">
			<xsl:text>УНП: </xsl:text>
			<xsl:value-of select="cat_ru:UNP"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:RBIdentificationNumber">
			<xsl:text>Идентификационный номер физ.лица: </xsl:text>
			<xsl:value-of select="cat_ru:RBIdentificationNumber"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RFOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RFOrganizationFeatures">
		<xsl:if test="cat_ru:OGRN">
			<xsl:text>ОГРН/ОГРНИП: </xsl:text>
			<xsl:value-of select="cat_ru:OGRN"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:INN">
			<xsl:text>ИНН: </xsl:text>
			<xsl:value-of select="cat_ru:INN"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:KPP">
			<xsl:text>КПП: </xsl:text>
			<xsl:value-of select="cat_ru:KPP"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RKOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RKOrganizationFeatures">
		<xsl:if test="cat_ru:BIN">
			<xsl:text>БИН: </xsl:text>
			<xsl:value-of select="cat_ru:BIN"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:IIN">
			<xsl:text>ИИН: </xsl:text>
			<xsl:value-of select="cat_ru:IIN"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:ITN">
			<xsl:text>ИТН: </xsl:text>
			<xsl:apply-templates select="cat_ru:ITN"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:RUAddressType -->
	<xsl:template match="RUScat_ru:SubjectAddressDetails">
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
	<xsl:template match="RUScat_ru:BusinessEntityTypeCode">Код ОПФ: <xsl:value-of select="RUScat_ru:UnifiedCode"/>
		<xsl:if test="RUScat_ru:CodeListId"> (по справ. <xsl:value-of select="RUScat_ru:CodeListId"/>)</xsl:if>
	</xsl:template>
	<xsl:template match="catESAD_cu:Dimensions|catESAD_cu:AllowanceDetails|catESAD_cu:DeviationDetails">
		<xsl:value-of select="catESAD_cu:LengthMeasure/catESAD_cu:MeasuredAmount"/>&#160;<xsl:value-of select="catESAD_cu:LengthMeasure/catESAD_cu:MeasureUnitQualifierName"/> (<xsl:value-of select="catESAD_cu:LengthMeasure/catESAD_cu:MeasureUnitQualifierCode"/>)<xsl:if test="catESAD_cu:WidthMeasure">
			<xsl:if test="catESAD_cu:LengthMeasure">
				<xsl:text> x </xsl:text>
			</xsl:if>
			<xsl:value-of select="catESAD_cu:WidthMeasure/catESAD_cu:MeasuredAmount"/>&#160;<xsl:value-of select="catESAD_cu:WidthMeasure/catESAD_cu:MeasureUnitQualifierName"/> (<xsl:value-of select="catESAD_cu:WidthMeasure/catESAD_cu:MeasureUnitQualifierCode"/>)</xsl:if>
		<xsl:if test="catESAD_cu:HeightMeasure">
			<xsl:if test="catESAD_cu:LengthMeasure or catESAD_cu:WidthMeasure">
				<xsl:text> x </xsl:text>
			</xsl:if>
			<xsl:value-of select="catESAD_cu:HeightMeasure/catESAD_cu:MeasuredAmount"/>&#160;<xsl:value-of select="catESAD_cu:HeightMeasure/catESAD_cu:MeasureUnitQualifierName"/> (<xsl:value-of select="catESAD_cu:HeightMeasure/catESAD_cu:MeasureUnitQualifierCode"/>)</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:WoodDescriptionDetailsType -->
	<xsl:template match="catESAD_cu:WoodDescriptionDetails">
		<xsl:for-each select="*">
			<xsl:if test="position()!=1">
				<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
			</xsl:if>
			<xsl:if test="local-name()='WoodSortiment'">
				<xsl:text>Наим.сортимента: </xsl:text>
				<xsl:value-of select="."/>
			</xsl:if>
			<xsl:if test="local-name()='WoodKind'">
				<xsl:text>Порода древесины: </xsl:text>
				<xsl:value-of select="."/>
			</xsl:if>
			<xsl:if test="local-name()='ProductSortName'">
				<xsl:text>Наименование сорта:</xsl:text>
				<xsl:value-of select="."/>
			</xsl:if>
			<xsl:if test="local-name()='AllowanceDetails'">
				<xsl:text>Припуск по длине, ширине, высоте: </xsl:text>
				<xsl:apply-templates mode="Dimensions" select="."/>
			</xsl:if>
			<xsl:if test="local-name()='DeviationDetails'">
				<xsl:text>Отклонения по длине, ширине, высоте: </xsl:text>
				<xsl:apply-templates mode="Dimensions" select="."/>
			</xsl:if>
			<xsl:if test="local-name()='catESAD_cu:DiameterRangeDetails'">
				<xsl:text>Диапазон диаметров: </xsl:text>
				<xsl:apply-templates mode="Dimensions" select=".">
					<xsl:with-param name="separator" select="'-'"/>
				</xsl:apply-templates>
			</xsl:if>
			<xsl:if test="local-name()='ContractVolumeMeasure'">
				<xsl:text> Объем товара в соответствии с контрактом: </xsl:text>
				<xsl:apply-templates mode="SupplementaryQuantity" select="."/>
			</xsl:if>
			<xsl:if test="local-name()='FactVolumeMeasure'">
				<xsl:text> Фактический объем товара: </xsl:text>
				<xsl:apply-templates mode="SupplementaryQuantity" select="."/>
			</xsl:if>
		</xsl:for-each>
	</xsl:template>
	<xsl:template mode="Dimensions" match="*">
		<xsl:param name="separator" select="'x'"/>
		<xsl:for-each select="*">
			<xsl:if test="position()!=1">
				<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				<xsl:value-of select="$separator"/>
				<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
			</xsl:if>
			<xsl:apply-templates mode="SupplementaryQuantity" select="."/>
		</xsl:for-each>
	</xsl:template>
	<xsl:template match="RUScat_ru:UITN">
		<xsl:value-of select="RUScat_ru:UITNCode"/>
		<xsl:if test="RUScat_ru:CountryCode">&#160;(<xsl:value-of select="RUScat_ru:CountryCode"/>)</xsl:if>
	</xsl:template>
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
	<xsl:template name="russian_date_gtd">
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
