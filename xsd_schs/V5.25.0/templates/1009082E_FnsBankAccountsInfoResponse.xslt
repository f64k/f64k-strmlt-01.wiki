<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:ba_res="urn:customs.ru:Information:SQDocuments:FnsBankAccountsInfoResponse:5.24.0">
<!-- Шаблон для типа FnsBankAccountsInfoResponseType -->
	<xsl:template match="ba_res:FnsBankAccountsInfoResponse">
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
									width: 220mm;
									max-width: 220mm;
									margin: 2px auto;
									margin-top: 3pt;
									margin-bottom: 3pt;
									padding: 2mm;
									background: #ffffff;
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
									margin-top: 0px;
									}

									table.border tr td
									{
									border: 1px solid gray;
									padding: 2mm;
									}

									.graph {
									font-size: 11pt;
									padding: 2mm;
									font-weight: bold;
									border: solid 1px black;
									}

									.value
									{
									font-size: 12pt;
									border: solid 1px black;
									padding: 2mm;
									}

									div.title, tr.title td { font-weight:bold; padding: 2mm; }
									.bordered { border-collapse: collapse; padding: 2mm;}
									td.bordered
									{
									border: solid 1px windowtext;
									font-size: 12pt;
									padding: 2mm;
									}

									td.graphMain
									{
									vertical-align:top;
									border-right: solid 1px black;
									border-left: solid 1px black;}
									td.value.graphMain
									{
									vertical-align:bottom;
									}
								</style>
			</head>
			<body>
				<div class="page">
					<table>
						<tbody>
							<tr>
								<td align="center" colspan="2">
									<font size="4">
										<b>ОТВЕТ НА  ЗАПРОС СВЕДЕНИЙ О БАНКОВСКИХ СЧЕТАХ (ВКЛАДАХ, ДЕПОЗИТАХ)</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr>
								<td class="graph" style="width:35%">ИДЕНТИФИКАТОР ОТВЕТА</td>
								<td class="value" style="width:65%">
									<xsl:value-of select="cat_ru:DocumentID"/>
								</td>
							</tr>
							<xsl:if test="cat_ru:RefDocumentID">
								<tr>
									<td class="graph" style="width:35%">ИДЕНТИФИКАТОР ЗАПРОСА</td>
									<td class="value" style="width:65%">
										<xsl:value-of select="cat_ru:RefDocumentID"/>
									</td>
								</tr>
							</xsl:if>
						</tbody>
					</table>
					<br/>
					<table>
						<xsl:if test="ba_res:PhysicalPersonInfo">
							<tr>
								<td align="center" class="graph"  colspan="2">
									<font size="3">
										СВЕДЕНИЯ О ФИЗИЧЕСКОМ ЛИЦЕ, ВЛАДЕЛЬЦЕ БАНКОВСКИХ СЧЕТОВ (ВКЛАДОВ, ДЕПОЗИТОВ)
									</font>
								</td>
							</tr>
							<xsl:apply-templates select="ba_res:PhysicalPersonInfo"/>
						</xsl:if>
						<xsl:if test="ba_res:JuridicalPersonInfo">
							<tr>
								<td align="center" class="graph"  colspan="2">
									<font size="3">
									СВЕДЕНИЯ О ЮРИДИЧЕСКОМ ЛИЦЕ, ВЛАДЕЛЬЦЕ БАНКОВСКИХ СЧЕТОВ (ВКЛАДОВ, ДЕПОЗИТОВ)
									</font>
								</td>
							</tr>
							<xsl:apply-templates select="ba_res:JuridicalPersonInfo"/>
						</xsl:if>
						<xsl:if test="ba_res:StartPeriod">
							<tr>
								<td class="graph" style="width:35%">НАЧАЛО ДИАПАЗОНА</td>
								<td class="value" style="width:65%">
									<xsl:call-template name="russian_date">
										<xsl:with-param name="dateIn" select="ba_res:StartPeriod"/>
									</xsl:call-template>
								</td>
							</tr>
						</xsl:if>
						<xsl:if test="ba_res:EndPeriod">
							<tr>
								<td class="graph" style="width:35%">КОНЕЦ ДИАПАЗОНА</td>
								<td class="value" style="width:65%">
									<xsl:call-template name="russian_date">
										<xsl:with-param name="dateIn" select="ba_res:EndPeriod"/>
									</xsl:call-template>
								</td>
							</tr>
						</xsl:if>
					</table>
					<br/>
					<table>
						<tr>
							<td align="center" class="graph"  colspan="2">
								<font size="4">
									СВЕДЕНИЯ О БАНКОВСКИХ СЧЕТАХ И БАНКАХ В КОТОРЫХ ОНИ ОТКРЫТЫ
								</font>
							</td>
						</tr>
					</table>
					<xsl:variable name="kol_vo">
						<xsl:value-of select="count(ba_res:BanksInfo)" /> 
					</xsl:variable>
					<xsl:for-each select="ba_res:BanksInfo">
						<table class="bordered w190">
							<tr class="title" align="center">
								<td class="graphMain">
									СВЕДЕНИЯ О БАНКЕ № 
									<xsl:value-of select="position()" /> 
								</td>
							</tr>
							<xsl:apply-templates select="."/>
						</table>
						<table class="bordered w190">
							<tr class="title" align="center">
								<td class="graphMain">
									СВЕДЕНИЯ О БАНКОВСКИХ СЧЕТАХ (ВКЛАДАХ, ДЕПОЗИТАХ)
								</td>
							</tr>
						</table>
						<table class="bordered w190">
							<tr class="title">
								<td class="graph">НОМЕР СЧЕТА ВКЛАДА)</td>
								<td class="graph">ТИП СЧЕТА (ВКЛАДА)</td>
								<td class="graph">ДАТА ОТКРЫТИЯ</td>
								<td class="graph">ДАТА ЗАКРЫТИЯ</td>
								<td class="graph">СОСТОЯНИЕ</td>
							</tr>
							<xsl:for-each select="ba_res:AccountInfo">
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</table>
					</xsl:for-each>
					<div style="padding: 5mm 8mm 5mm 8mm">
						<font size="4">
							Сведения получены из информационной системы ФНС России посредством единой системы межведомственного электронного взаимодействия (СМЭВ). 
					    </font>
					</div> 
  				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа ba_res:AccountInfoType -->
	<xsl:template match="ba_res:AccountInfo">
		<tr>
			<td class="value">
				<xsl:value-of select="ba_res:AccountNumber"/>
			</td>
			<td class="value">
				<xsl:value-of select="ba_res:AccountType"/>
			</td>
			<td class="value">
				<xsl:call-template name="russian_date">
					<xsl:with-param name="dateIn" select="ba_res:CreationDate"/>
				</xsl:call-template>
			</td>
			<td class="value">
				<xsl:call-template name="russian_date">
					<xsl:with-param name="dateIn" select="ba_res:CloseDate"/>
				</xsl:call-template>
			</td>
			<td class="value">
				<xsl:choose>
					<xsl:when test="ba_res:StateCode='true' or ba_res:StateCode='1'">ДЕЙСТВУЮЩИЙ</xsl:when>
					<xsl:otherwise>ЗАКРЫТ</xsl:otherwise>
				</xsl:choose>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа ba_res:BankInformationType -->
	<xsl:template match="ba_res:BanksInfo">
		<table class="bordered w190">
			<tr>
				<td class="graph" style="width:35%">НАИМЕНОВАНИЕ БАНКА (ФИЛИАЛА БАНКА)</td>
				<td class="value" style="width:65%">
					<xsl:value-of select="ba_res:BankName"/>
				</td>
			</tr>
			<tr>
				<td class="graph" style="width:35%">ИНН БАНКА (ФИЛИАЛА БАНКА)</td>
				<td class="value" style="width:65%">
					<xsl:value-of select="ba_res:BankINN"/>
				</td>
			</tr>
			<tr>
				<td class="graph" style="width:35%">БИК БАНКА (ФИЛИАЛА БАНКА)</td>
				<td class="value" style="width:65%">
					<xsl:value-of select="ba_res:BankBIK"/>
				</td>
			</tr>
			<xsl:if test="ba_res:KGRKORegNum">
				<tr>
					<td class="graph" style="width:35%">НОМЕР БАНКА ПО КГРКО</td>
					<td class="value" style="width:65%">
						<xsl:value-of select="ba_res:KGRKORegNum"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="ba_res:KGRKONppNum">
				<tr>
					<td class="graph" style="width:35%">НОМЕР ФИЛИАЛА БАНКА ПО КГРКО</td>
					<td class="value" style="width:65%">
						<xsl:value-of select="ba_res:KGRKONppNum"/>
					</td>
				</tr>
			</xsl:if>
		</table>
	</xsl:template>
	
	<!-- Шаблон для типа ba_res:ResJuridicalPersonInfoType -->
	<xsl:template match="ba_res:JuridicalPersonInfo">
			<xsl:if test="ba_res:ResidentRFSign">
				<tr>
					<td class="graph" style="width:35%">ПРИЗНАК РЕЗИДЕНТА РФ</td>
					<td class="value" style="width:65%">
						<xsl:choose>
							<xsl:when test="ba_res:ResidentRFSign='1' or ba_res:ResidentRFSign='true'">ОРГАНИЗАЦИЯ ЯВЛЯЕТСЯ РЕЗИДЕНТОМ РФ</xsl:when>
							<xsl:when test="ba_res:ResidentRFSign='0' or ba_res:ResidentRFSign='false'">ОРГАНИЗАЦИЯ НЕ ЯВЛЯЕТСЯ РЕЗИДЕНТОМ РФ</xsl:when>
							<xsl:otherwise><xsl:value-of select="ba_res:ResidentRFSign"/></xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="ba_res:Organization">
				<xsl:apply-templates select="ba_res:Organization"/>
			</xsl:if>
			<xsl:if test="ba_res:KIO">
				<tr>
					<td class="graph" style="width:35%">КОД ИНОСТРАННОЙ ОРГАНИЗАЦИИ</td>
					<td class="value" style="width:65%">
						<xsl:value-of select="ba_res:KIO"/>
					</td>
				</tr>
			</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:RUOrganizationBaseType -->
	<xsl:template match="ba_res:Organization">
			<xsl:if test="RUScat_ru:OrganizationName">
				<tr>
					<td class="graph" style="width:35%">НАИМЕНОВАНИЕ ОРГАНИЗАЦИИ</td>
					<td class="value" style="width:65%">
						<xsl:for-each select="RUScat_ru:OrganizationName">
							<xsl:value-of select="."/>
						</xsl:for-each>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="RUScat_ru:ShortName">
				<tr>
					<td class="graph" style="width:35%">КРАТКОЕ НАИМЕНОВАНИЕ ОРГАНИЗАЦИИ</td>
					<td class="value" style="width:65%">
						<xsl:value-of select="RUScat_ru:ShortName"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="RUScat_ru:OrganizationLanguage">
				<tr>
					<td class="graph" style="width:35%">КОД ЯЗЫКА НАИМЕНОВАНИЯ</td>
					<td class="value" style="width:65%">
						<xsl:value-of select="RUScat_ru:OrganizationLanguage"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="RUScat_ru:RFOrganizationFeatures">
				<xsl:apply-templates select="RUScat_ru:RFOrganizationFeatures"/>
			</xsl:if>
			<xsl:if test="RUScat_ru:RKOrganizationFeatures">
				<xsl:apply-templates select="RUScat_ru:RKOrganizationFeatures"/>
			</xsl:if>
			<xsl:if test="RUScat_ru:RBOrganizationFeatures">
				<xsl:apply-templates select="RUScat_ru:RBOrganizationFeatures"/>
			</xsl:if>
			<xsl:if test="RUScat_ru:RAOrganizationFeatures">
				<xsl:apply-templates select="RUScat_ru:RAOrganizationFeatures"/>
			</xsl:if>
			<xsl:if test="RUScat_ru:KGOrganizationFeatures">
				<xsl:apply-templates select="RUScat_ru:KGOrganizationFeatures"/>
			</xsl:if>
	</xsl:template>
<!-- Шаблон для типа cat_ru:PersonBaseType -->
	<xsl:template match="ba_res:PersonFIO">
			<tr>
				<td class="graph" style="width:35%">ФАМИЛИЯ</td>
				<td class="value" style="width:65%">
					<xsl:value-of select="cat_ru:PersonSurname"/>
				</td>
			</tr>
			<tr>
				<td class="graph" style="width:35%">ИМЯ</td>
				<td class="value" style="width:65%">
					<xsl:value-of select="cat_ru:PersonName"/>
				</td>
			</tr>
			<xsl:if test="cat_ru:PersonMiddleName">
				<tr>
					<td class="graph" style="width:35%">ОТЧЕСТВО</td>
					<td class="value" style="width:65%">
						<xsl:value-of select="cat_ru:PersonMiddleName"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="cat_ru:PersonPost">
				<tr>
					<td class="graph" style="width:35%">ДОЛЖНОСТЬ</td>
					<td class="value" style="width:65%">
						<xsl:value-of select="cat_ru:PersonPost"/>
					</td>
				</tr>
			</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа ba_res:ResPhysicalPersonInfoType -->
	<xsl:template match="ba_res:PhysicalPersonInfo">
			<tr>
				<td class="graph" style="width:35%">ПРИЗНАК РЕГИСТРАЦИИ В КАЧЕСТВЕ ИП</td>
				<td class="value" style="width:65%">
					<xsl:choose>
						<xsl:when test="ba_res:SoleTraderSign='1' or ba_res:SoleTraderSign='true'">ЛИЦО ЯВЛЯЕТСЯ ИНДИВИДУАЛЬНЫМ ПРЕДПРИНИМАТЕЛЕМ</xsl:when>
						<xsl:when test="ba_res:SoleTraderSign='0' or ba_res:SoleTraderSign='false'">ЛИЦО НЕ ЯВЛЯЕТСЯ ИНДИВИДУАЛЬНЫМ ПРЕДПРИНИМАТЕЛЕМ</xsl:when>
						<xsl:otherwise><xsl:value-of select="ba_res:SoleTraderSign"/></xsl:otherwise>
					</xsl:choose>
				</td>
			</tr>
			<xsl:if test="ba_res:PersonFIO">
				<xsl:apply-templates select="ba_res:PersonFIO"/>
			</xsl:if>
			<xsl:if test="ba_res:BirthDate">
				<tr>
					<td class="graph" style="width:35%">ДАТА РОЖДЕНИЯ</td>
					<td class="value" style="width:65%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="ba_res:BirthDate"/>
						</xsl:call-template>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="ba_res:BirthPlace">
				<tr>
					<td class="graph" style="width:35%">МЕСТО РОЖДЕНИЯ</td>
					<td class="value" style="width:65%">
						<xsl:value-of select="ba_res:BirthPlace"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="ba_res:INN">
				<tr>
					<td class="graph" style="width:35%">ИНН</td>
					<td class="value" style="width:65%">
						<xsl:value-of select="ba_res:INN"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="ba_res:OGRNIP">
				<tr>
					<td class="graph" style="width:35%">ОГРНИП</td>
					<td class="value" style="width:65%">
						<xsl:value-of select="ba_res:OGRNIP"/>
					</td>
				</tr>
			</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:ITNKZType -->
	<xsl:template match="cat_ru:ITN">
		<table class="w190">
			<tr>
				<td class="graph" style="width:35%">КАТЕГОРИЯ ЛИЦА</td>
				<td class="value" style="width:65%">
					<xsl:value-of select="cat_ru:CategoryCode"/>
				</td>
			</tr>
		</table>
		<table class="w190">
			<tr>
				<td class="graph" style="width:35%">КОД КАТО</td>
				<td class="value" style="width:65%">
					<xsl:value-of select="cat_ru:KATOCode"/>
				</td>
			</tr>
		</table>
		<xsl:if test="cat_ru:RNN">
			<table class="w190">
				<tr>
					<td class="graph" style="width:35%">РНН</td>
					<td class="value" style="width:65%">
						<xsl:value-of select="cat_ru:RNN"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:ITNReserv">
			<table class="w190">
				<tr>
					<td class="graph" style="width:35%">РЕЗЕРВ ДЛЯ ИТН</td>
					<td class="value" style="width:65%">
						<xsl:value-of select="cat_ru:ITNReserv"/>
					</td>
				</tr>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:KGOrganizationFeaturesType -->
	<xsl:template match="RUScat_ru:KGOrganizationFeatures">
		<xsl:if test="cat_ru:KGINN">
			<table class="w190">
				<tr>
					<td class="graph" style="width:35%">ИНН / ПИН</td>
					<td class="value" style="width:65%"><xsl:value-of select="cat_ru:KGINN"/></td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:KGOKPO">
			<table class="w190">
				<tr>
					<td class="graph" style="width:35%">КОД ОКПО</td>
					<td class="value" style="width:65%">
						<xsl:value-of select="cat_ru:KGOKPO"/>
					</td>
				</tr>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RAOrganizationFeaturesType -->
	<xsl:template match="RUScat_ru:RAOrganizationFeatures">
		<xsl:if test="cat_ru:UNN">
			<table class="w190">
				<tr>
					<td class="graph" style="width:35%">УНН</td>
					<td class="value" style="width:65%">
						<xsl:value-of select="cat_ru:UNN"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceNumber">
			<table class="w190">
				<tr>
					<td class="graph" style="width:35%">НЗОУ</td>
					<td class="value" style="width:65%">
						<xsl:value-of select="cat_ru:SocialServiceNumber"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceCertificate">
			<table class="w190">
				<tr>
					<td class="graph" style="width:35%">Номер справки об отсутствии НЗОУ</td>
					<td class="value" style="width:65%">
						<xsl:value-of select="cat_ru:SocialServiceCertificate"/>
					</td>
				</tr>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RBOrganizationFeaturesType -->
	<xsl:template match="RUScat_ru:RBOrganizationFeatures">
		<xsl:if test="cat_ru:UNP">
			<table class="w190">
				<tr>
					<td class="graph" style="width:35%">УНП</td>
					<td class="value" style="width:65%">
						<xsl:value-of select="cat_ru:UNP"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:RBIdentificationNumber">
			<table class="w190">
				<tr>
					<td class="graph" style="width:35%">ИН</td>
					<td class="value" style="width:65%">
						<xsl:value-of select="cat_ru:RBIdentificationNumber"/>
					</td>
				</tr>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RFOrganizationFeaturesType -->
	<xsl:template match="RUScat_ru:RFOrganizationFeatures">
		<xsl:if test="cat_ru:OGRN">
			<tr>
				<td class="graph" style="width:35%">ОГРН / ОГРНИП</td>
				<td class="value" style="width:65%">
					<xsl:value-of select="cat_ru:OGRN"/>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="cat_ru:INN">
			<tr>
				<td class="graph" style="width:35%">ИНН</td>
				<td class="value" style="width:65%"><xsl:value-of select="cat_ru:INN"/></td>
			</tr>
		</xsl:if>
		<xsl:if test="cat_ru:KPP">
			<tr>
				<td class="graph" style="width:35%">КПП</td>
				<td class="value" style="width:65%"><xsl:value-of select="cat_ru:KPP"/></td>
			</tr>
		</xsl:if>
	</xsl:template>
<!-- Шаблон для типа cat_ru:RKOrganizationFeaturesType -->
	<xsl:template match="RUScat_ru:RKOrganizationFeatures">
		<xsl:if test="cat_ru:BIN">
				<tr>
					<td class="graph" style="width:35%">БИН</td>
					<td class="value" style="width:65%"><xsl:value-of select="cat_ru:BIN"/></td>
				</tr>
		</xsl:if>
		<xsl:if test="cat_ru:IIN">
				<tr>
					<td class="graph" style="width:35%">ИИН</td>
					<td class="value" style="width:65%"><xsl:value-of select="cat_ru:IIN"/></td>
				</tr>
		</xsl:if>
		<xsl:if test="cat_ru:ITN">
			<div class="title marg-top">ИТН</div>
			<xsl:apply-templates select="cat_ru:ITN"/>
		</xsl:if>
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
