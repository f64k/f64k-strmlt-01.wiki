<?xml version="1.0" encoding="utf-8"?>
<!-- Аналог EEC_R_CA_CC_07_RegisterFreeWarehouse_v1.0.0.xsd альбома ЕЭК (R.CA.CC.07.001: Общий реестр владельцев свободных складов (Общий реестр владельцев свободных складов))
Решении Коллегии ЕЭК от 01.11.2016 г. № 136 "О технологических документах, регламентирующих информационное взаимодействие при реализации средствами интегрированной информационной 
системы внешней и взаимной торговли общего процесса "Формирование, ведение и использование общего реестра владельцев свободных складов"
Приказ ФТС России от 17.07.2019 г. № 1169 "Об утверждении формы реестра владельцев свободных складов"-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:rfwar="urn:customs.ru:Information:SQDocuments:Register_FreeWarehouse:5.24.0">
	<!-- Шаблон для типа Register_FreeWarehouseType -->
	<xsl:template match="rfwar:Register_FreeWarehouse">
		<html>
			<head>
				<style>
					body
					{background: #cccccc;}

					div
					{white-space: nowrap;}

					div.page
					{width: 270mm;
					margin: 10px auto;
					margin-top: 6pt;
					margin-bottom: 6pt;
					padding: 10mm;
					background: #ffffff;
					border: solid 1pt #000000;}

					.marg-top
					{margin-top: 3mm;}

					.marg-t1
					{margin-top: 8mm;
					margin-bottom: 3mm;
					font-family: Arial;
					font-size: 12pt;
					font-variant: small-caps;}

					table
					{width: 100%;
					border: 0;
					empty-cells: show;
					border-collapse: collapse;
					margin-top: 1px;}

					table.border tr td
					{border: 1px solid gray;}

					.graph
					{font-family: Arial;
					font-size: 10pt;}

					.value
					{border-bottom: solid 1px black;}

					div.title, tr.title td
					{font-weight: bold;}

					.bordered
					{border-collapse: collapse;}

					td.bordered
					{border: solid 1px windowtext;}

					td.graphMain
					{vertical-align: top;}

					td.value.graphMain
					{vertical-align: bottom;}
				</style>
			</head>
			<body>
				<div class="page">
					<table width="100%">
						<tbody>
							<tr>
								<td align="center" class="graphMain">
									<font size="4">
										<b>Реестр владельцев свободных складов </b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<!--div class="title marg-t1">Технологические реквизиты электронного документа (сведений)</div>
					<xsl:apply-templates select="rfwar:EDocHeader"/>
					<br/-->
					<table width="100%" class="bordered">
						<tbody class="graphMain">
							<tr align="center">
								<td class="bordered">№ п/п</td>
								<td class="bordered">Регистрационный номер свидетельства о включении организации в реестр владельцев свободных складов</td>
								<td class="bordered">Дата включения в реестр владельцев свободных складов</td>
								<td class="bordered">Наименование организации, организационно-правовая форма</td>
								<td class="bordered">Местонахождение, почтовый адрес и средства связи организации (телефон, сайт в информационно-телекоммуникационной сети "Интернет", адрес электронной почты)</td>
								<td class="bordered">Идентификационный номер налогоплательщика (ИНН)</td>
								<td class="bordered">Таможенный орган, в регионе деятельности которого расположен свободный склад</td>
								<td class="bordered">Виды хозяйственной деятельности, осуществляемые на свободном складе</td>
								<td class="bordered">Осуществление временного хранения на свободном складе</td>
								<td class="bordered">Дата внесения изменений в реестр владельцев свободных складов</td>
								<td class="bordered">Сведения о приостановлении либо возобновлении (отказе в возобновлении) деятельности юридического лица в качестве свободного склада</td>
								<td class="bordered">Дата исключения из реестра владельцев свободных складов</td>
							</tr>
							<tr align="center">
								<td class="bordered">1</td>
								<td class="bordered">2</td>
								<td class="bordered">3</td>
								<td class="bordered">4</td>
								<td class="bordered">5</td>
								<td class="bordered">6</td>
								<td class="bordered">7</td>
								<td class="bordered">8</td>
								<td class="bordered">9</td>
								<td class="bordered">10</td>
								<td class="bordered">11</td>
								<td class="bordered">12</td>
							</tr>
							<xsl:for-each select="rfwar:RegisterFreeWarehouseDetails">
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>

	<!-- Шаблон для типа RUScat_ru:RUAddressType -->
	<xsl:template match="rfwar:RegisterOrganizationDetails/rfwar:AddressDetails | rfwar:RegisterOrganizationDetails/rfwar:PostalAddressDetails | rfwar:FreeWarehouseDetails/rfwar:AddressDetails">
		<xsl:choose>
			<xsl:when test="RUScat_ru:AddressText">
				<xsl:if test="RUScat_ru:AddressKindCode">
					<xsl:choose>
						<xsl:when test="RUScat_ru:AddressKindCode='1'">Адрес регистрации: </xsl:when>
						<xsl:when test="RUScat_ru:AddressKindCode='2'">Фактический адрес: </xsl:when>
						<xsl:when test="RUScat_ru:AddressKindCode='3'">Почтовый адрес: </xsl:when>
						<xsl:otherwise>(код вида адреса: <xsl:apply-templates select="RUScat_ru:AddressKindCode"/>) </xsl:otherwise>
					</xsl:choose>
				</xsl:if>
				<xsl:apply-templates select="RUScat_ru:AddressText"/>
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
								<xsl:otherwise>(код вида адреса: <xsl:apply-templates select="."/>) </xsl:otherwise>
							</xsl:choose>
						</xsl:when>
						<xsl:when test="local-name()='CountryCode'">
							<xsl:if test="not(../RUScat_ru:CounryName)">
								<xsl:apply-templates select="."/>
								<xsl:if test="position()!=$last">, </xsl:if>
							</xsl:if>
						</xsl:when>
						<xsl:when test="local-name()='KLADR' or local-name()='AOGUID' or local-name()='AOID'">
							<!--в этом случае ничего не выводим-->
						</xsl:when>
						<xsl:otherwise>
							<xsl:apply-templates select="."/>
							<xsl:if test="position()!=$last">, </xsl:if>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:for-each>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<!-- Шаблон для типа rfwar:EDocHeader -->
	<xsl:template match="rfwar:EDocHeader">
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:40%">Кодовое обозначение сообщения общего процесса</td>
				<td class="value graphMain" style="width:60%"><xsl:value-of select="rfwar:InfEnvelopeCode"/></td>
			</tr>
		</table>
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:40%">Кодовое обозначение электронного документа (сведений) в соответствии с реестром структур электронных документов и сведений</td>
				<td class="value graphMain" style="width:60%"><xsl:value-of select="rfwar:EDocCode"/></td>
			</tr>
		</table>
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:40%">Строка символов, однозначно идентифицирующая электронный документ (сведения)</td>
				<td class="value graphMain" style="width:60%"><xsl:value-of select="rfwar:EDocId"/></td>
			</tr>
		</table>
		<xsl:if test="rfwar:EDocRefId">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:40%">Идентификатор электронного документа (сведений), в ответ на который был сформирован данный электронный документ (сведения)</td>
					<td class="value graphMain" style="width:60%"><xsl:value-of select="rfwar:EDocRefId"/></td>
				</tr>
			</table>
		</xsl:if>
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:40%">Дата и время создания электронного документа (сведений)</td>
				<td class="value graphMain" style="width:60%">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="rfwar:EDocDateTime"/>
					</xsl:call-template>
					<xsl:text> </xsl:text>
					<xsl:value-of select="substring(rfwar:EDocDateTime, 12, 8)"/>
				</td>
			</tr>
		</table>
		<xsl:if test="rfwar:LanguageCode">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:40%">Кодовое обозначение естественного языка</td>
					<td class="value graphMain" style="width:60%"><xsl:value-of select="rfwar:LanguageCode"/></td>
				</tr>
			</table>
		</xsl:if>
	</xsl:template>

	<!-- Шаблон для типа rfwar:RegisterFreeWarehouseDetailsType -->
	<xsl:template match="rfwar:RegisterFreeWarehouseDetails">
		<tr>
			<td class="bordered">
				<xsl:value-of select="position()"/>
			</td>
			<td class="bordered">
				<xsl:value-of select="rfwar:RegisterDocumentDetails/rfwar:RegistrationNumberIdentifier"/>
			</td>
			<td class="bordered">
				<xsl:call-template name="russian_date">
					<xsl:with-param name="dateIn" select="rfwar:RegisterDocumentDetails/rfwar:DocCreationDate"/>
				</xsl:call-template>
			</td>
			<td class="bordered">
				<xsl:if test="rfwar:RegisterOrganizationDetails/rfwar:OrganizationDetails/rfwar:OrganizationName">
					<xsl:value-of select="rfwar:RegisterOrganizationDetails/rfwar:OrganizationDetails/rfwar:OrganizationName"/>
				</xsl:if>
				<xsl:if test="rfwar:RegisterOrganizationDetails/rfwar:OrganizationDetails/rfwar:OrganizationBriefName">
					<xsl:if test="string-length(rfwar:RegisterOrganizationDetails/rfwar:OrganizationDetails/rfwar:OrganizationName) &gt; 0"> (</xsl:if>
					<xsl:value-of select="rfwar:RegisterOrganizationDetails/rfwar:OrganizationDetails/rfwar:OrganizationBriefName"/>
					<xsl:if test="string-length(rfwar:RegisterOrganizationDetails/rfwar:OrganizationDetails/rfwar:OrganizationName) &gt; 0">)</xsl:if>
				</xsl:if>
				<xsl:if test="rfwar:RegisterOrganizationDetails/rfwar:OrganizationDetails/rfwar:BusinessEntityTypeName">
					<xsl:if test="rfwar:RegisterOrganizationDetails/rfwar:OrganizationDetails/rfwar:OrganizationName or rfwar:RegisterOrganizationDetails/rfwar:OrganizationDetails/rfwar:OrganizationBriefName"><br/></xsl:if>
					<xsl:value-of select="rfwar:RegisterOrganizationDetails/rfwar:OrganizationDetails/rfwar:BusinessEntityTypeName"/>
				</xsl:if>
			</td>
			<td class="bordered">
				<xsl:apply-templates select="rfwar:RegisterOrganizationDetails/rfwar:AddressDetails"/>
				<br/>
				<xsl:apply-templates select="rfwar:RegisterOrganizationDetails/rfwar:PostalAddressDetails"/>
				<xsl:for-each select="rfwar:RegisterOrganizationDetails/rfwar:CommunicationDetails">
					<br/>
					<xsl:value-of select="rfwar:CommunicationChannelName"/> - 
					<xsl:apply-templates select="rfwar:CommunicationChannelId"/>
				</xsl:for-each>
			</td>
			<td class="bordered">
				<xsl:value-of select="rfwar:RegisterOrganizationDetails/rfwar:TaxpayerDetails/rfwar:TaxpayerId"/>
			</td>
			<td class="bordered">
				<xsl:value-of select="rfwar:CustomsOfficeCode"/>
			</td>
			<td class="bordered">
				<xsl:apply-templates select="rfwar:FreeWarehouseDetails/rfwar:WarehouseActivityDescriptionText"/>
			</td>
			<td class="bordered">
				<br/>
			</td>
			<td class="bordered">
				<xsl:call-template name="russian_date">
					<xsl:with-param name="dateIn" select="rfwar:ResourceItemStatusDetails/rfwar:UpdateDateTime"/>
				</xsl:call-template>
			</td>
			<td class="bordered">
				<br/>
			</td>
			<td class="bordered">
				<xsl:call-template name="russian_date">
					<xsl:with-param name="dateIn" select="rfwar:EndActivityDate"/>
				</xsl:call-template>
			</td>
		</tr>	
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
