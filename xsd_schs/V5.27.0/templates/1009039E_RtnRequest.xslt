<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:rtnreq="urn:customs.ru:Information:SQDocuments:RtnRequest:5.24.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0">
	<xsl:output doctype-public="-//W3C//DTD XHTML 1.0 Strict//EN" doctype-system="http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd" encoding="utf-8" indent="yes" media-type="text/html" method="html" omit-xml-declaration="yes" version="1.0"/>
	<xsl:template name="russian_date">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>.<xsl:value-of select="substring($dateIn,6,2)"/>.<xsl:value-of select="substring($dateIn,1,4)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template name="date_time">
		<xsl:param name="dateTimeIn"/>
		<xsl:call-template name="russian_date">
			<xsl:with-param name="dateIn" select="substring($dateTimeIn,1,10)"/>
		</xsl:call-template>
		<xsl:text> </xsl:text>
		<xsl:value-of select="substring($dateTimeIn,12,5)"/>
	</xsl:template>
	<xsl:template match="rtnreq:RtnRequest">
		<html>
			<head>
				<meta content="text/html; charset=UTF-8" http-equiv="Content-Type"/>
				<title>Сведения из реестра разрешений ОГ/карточек допуска</title>
				<style type="text/css">
			body {
				background: #cccccc;
				font-family: Arial;
			}

			div.page {
				width: 180mm;
				margin: auto;
				margin-top: 6pt;
				margin-bottom: 6pt;
				padding: 10mm;
				padding-left: 20mm;
				background: #ffffff;
				border: solid 1pt #000000;
			}
			
			div.album_page {
				width: 267mm;
				margin: auto;
				margin-top: 6pt;
				margin-bottom: 6pt;
				padding: 10mm;
				padding-left: 20mm;
				background: #ffffff;
				border: solid 1pt #000000;
			}

			h2 {
				text-align:center;
				font: 20 ;
				font-family: Arial;
			}
			
			.remark {
				text-align:right;
				font: 15;
				font-family: Arial;
				text-decoration: underline;
			}
			
			.header {
				
				margin-top:20px;
				font: bold;
				
			}
			
			 table {
				width: 100%;
				border: 0;
				empty-cells: show;
				border-collapse: collapse;
				margin-top: 1px;
			}

			td {
				border: 1px solid gray;
				font-family: Arial;

				vertical-align:top;
			}
			
			.low {
				font: 12;
				font-family: Arial;
			}
			
			.auxiliary tbody tr td {
				border: 0;
			}
		</style>
			</head>
			<body>
				<xsl:for-each select="rtnreq:Permit">
					<div class="page">
						<xsl:if test="position() = 1">
							<h2>Сведения из реестра разрешений ОГ/карточек допуска</h2>
						</xsl:if>
						<div style="margin-bottom: 20px;">
							<span class="header">
								<xsl:value-of select="position()"/>. Данные по разрешению/карточке</span>
							<!-- Дата / время принятия решения -->
							<xsl:if test="rtnreq:AccessCertificate">
								<div align="right">
									<table border="0" style="width:260px; margin-top: -20px;">
										<tbody>
											<tr>
												<td align="center" style="border-right:0; border-left:0; border-top:0;">
													<xsl:value-of select="rtnreq:AccessCertificate"/>
												</td>
											</tr>
											<tr>
												<td align="center" class="low" style="border:0;">(Номер удостоверения допуска)</td>
											</tr>
										</tbody>
									</table>
								</div>
							</xsl:if>
							<table border="0" class="auxiliary" style="margin-top:10px">
								<tbody>
									<tr>
										<td class="low" style="width:25mm">Примечание. </td>
										<td align="left" class="low">
											<xsl:value-of select="rtnreq:Information"/>
										</td>
									</tr>
								</tbody>
							</table>
							<br/>
							<table border="1">
								<tbody>
									<tr>
										<th style="width:50%">Общие сведения</th>
										<th>Сведения о ТС</th>
									</tr>
									<tr>
										<td>
											<xsl:apply-templates select="rtnreq:PermitInfo"/>
										</td>
										<td>
											<xsl:apply-templates select="rtnreq:TSInfo"/>
										</td>
									</tr>
									<tr>
										<th>Компания, которой выдано разрешение</th>
										<th>Организация, выдавшая удостоверение</th>
									</tr>
									<tr>
										<td>
											<xsl:choose>
												<xsl:when test="rtnreq:PermittedCompany">
													<xsl:apply-templates select="rtnreq:PermittedCompany"/>
												</xsl:when>
												<xsl:otherwise>Данные отсутствуют</xsl:otherwise>
											</xsl:choose>
										</td>
										<td>
											<xsl:choose>
												<xsl:when test="rtnreq:Organization">
													<xsl:apply-templates select="rtnreq:Organization"/>
												</xsl:when>
												<xsl:otherwise>Данные отсутствуют</xsl:otherwise>
											</xsl:choose>
										</td>
									</tr>
									<xsl:if test="rtnreq:LicAddr">
										<tr>
											<th colspan="2">Места осуществления лицензируемого вида деятельности</th>
										</tr>
										<tr>
											<td colspan="2">
												<xsl:for-each select="rtnreq:LicAddr">
													<xsl:value-of select="."/>
												</xsl:for-each>
											</td>
										</tr>
									</xsl:if>
								</tbody>
							</table>
						</div>
					</div>
				</xsl:for-each>
			</body>
		</html>
	</xsl:template>
	<xsl:template match="rtnreq:PermitInfo">
		<span>
			<xsl:value-of select="cat_ru:PrDocumentName"/>
			<xsl:if test="cat_ru:PrDocumentNumber">
			№ <xsl:value-of select="cat_ru:PrDocumentNumber"/>
			</xsl:if>
			<br/>
			<xsl:if test="cat_ru:PrDocumentDate">
			создан(о) 
			<xsl:call-template name="russian_date">
					<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
				</xsl:call-template>
			</xsl:if>
		</span>
		<br/>
		<xsl:if test="rtnreq:IssueTime">
		Дата и время выдачи 
		<xsl:call-template name="date_time">
				<xsl:with-param name="dateTimeIn" select="rtnreq:IssueTime"/>
			</xsl:call-template>
			<br/>
		</xsl:if>
		<span>
		Тип разрешения 
		<xsl:choose>
				<xsl:when test="rtnreq:PermitKind = 1">МНГ</xsl:when>
				<xsl:when test="rtnreq:PermitKind = 2">МКП</xsl:when>
				<xsl:when test="rtnreq:PermitKind = 3">МНП</xsl:when>
				<xsl:when test="rtnreq:PermitKind = 4">МКГ</xsl:when>
				<xsl:when test="rtnreq:PermitKind = 5">Специальное разрешение МАП</xsl:when>
				<xsl:when test="rtnreq:PermitKind = 6">Специальное разрешение РФ</xsl:when>
			</xsl:choose>
		</span>
		<br/>
		<xsl:if test="rtnreq:BeginDateTime">
		Дата начала действия 
		<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="rtnreq:BeginDateTime"/>
			</xsl:call-template>
			<br/>
		</xsl:if>
		<span>
		Дата окончания действия 
		<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="rtnreq:EndDateTime"/>
			</xsl:call-template>
			<br/>
		</span>
		<span>
		Статус 
		<xsl:choose>
				<xsl:when test="rtnreq:Status = 1">Действующий </xsl:when>
				<xsl:when test="rtnreq:Status = 2">Приостановлен</xsl:when>
				<xsl:when test="rtnreq:Status = 3">Аннулирован</xsl:when>
			</xsl:choose>
			<br/>
		</span>
		<xsl:if test="rtnreq:StopDateTime">
		Дата приостановки/ аннулирования/ прекращения действия разрешения
		<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="rtnreq:StopDateTime"/>
			</xsl:call-template>
		</xsl:if>
	</xsl:template>
	<xsl:template match="rtnreq:TSInfo">
		<xsl:if test="cat_ru:VIN">Номер шасси <xsl:value-of select="cat_ru:VIN"/>
		</xsl:if>
		<br/>
		<xsl:if test="cat_ru:TransportKindCode">Код типа ТС <xsl:value-of select="cat_ru:TransportKindCode"/>
		</xsl:if>
		<br/>
		<xsl:if test="cat_ru:TransportMarkCode">Код марки ТС <xsl:value-of select="cat_ru:TransportMarkCode"/>
		</xsl:if>
		<br/>
		<xsl:if test="cat_ru:TransportIdentifier">Идентификатор ТС <xsl:value-of select="cat_ru:TransportIdentifier"/>
		</xsl:if>
		<br/>
		<xsl:if test="cat_ru:TransportMeansNationalityCode">
		Код страны принадлежности ТС 
		<xsl:value-of select="cat_ru:TransportMeansNationalityCode"/>
		</xsl:if>
		<br/>
		<xsl:if test="cat_ru:ActiveTransportIdentifier">
		Идентификатор активного ТС  
		<xsl:value-of select="cat_ru:ActiveTransportIdentifier"/>
		</xsl:if>
		<br/>
		<xsl:if test="cat_ru:TransportRegNumber">
		Номер свидетельства о регистрации ТС 
		<xsl:value-of select="cat_ru:TransportRegNumber"/>
		</xsl:if>
		<br/>
		<span>
		Модель 
		<xsl:value-of select="rtnreq:Model"/>
		</span>
		<br/>
		<span>
			Владелец ТС 
		<xsl:apply-templates select="rtnreq:TSOwner"/>
		</span>
	</xsl:template>
	<xsl:template match="rtnreq:PermittedCompany | rtnreq:Organization | rtnreq:TSOwner">
		<xsl:if test="cat_ru:OrganizationLanguage">
		Язык заполнения: 
		<xsl:value-of select="cat_ru:OrganizationLanguage"/>
			<br/>
		</xsl:if>
		<xsl:value-of select="cat_ru:OrganizationName"/>
		<xsl:if test="cat_ru:ShortName">
			<xsl:if test="cat_ru:OrganizationName">(</xsl:if>
			<xsl:value-of select="cat_ru:ShortName"/>
			<xsl:if test="cat_ru:OrganizationName">)</xsl:if>
		</xsl:if>
		<br/>
		<xsl:if test="RUScat_ru:CountryA2Code">
			<br/>
		Код страны:
		<xsl:value-of select="RUScat_ru:CountryA2Code"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:BusinessEntityTypeCode">
			<br/>
			<xsl:apply-templates select="RUScat_ru:BusinessEntityTypeCode"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:BusinessEntityTypeName">
			<br/>
		Наименование ОПФ:
		<xsl:value-of select="RUScat_ru:BusinessEntityTypeName"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:UITN">
			<br/>
		УИТН:
			<xsl:apply-templates select="RUScat_ru:UITN"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:PersonId">
			<br/>
		УИ ФЛ:
		<xsl:value-of select="RUScat_ru:PersonId"/>
		</xsl:if>
		<br/>
		<xsl:choose>
			<xsl:when test="cat_ru:RFOrganizationFeatures">
				<xsl:apply-templates select="cat_ru:RFOrganizationFeatures"/>
			</xsl:when>
			<xsl:when test="cat_ru:RKOrganizationFeatures">
				<xsl:apply-templates select="cat_ru:RKOrganizationFeatures"/>
			</xsl:when>
			<xsl:when test="cat_ru:RBOrganizationFeatures">
				<xsl:apply-templates select="cat_ru:RBOrganizationFeatures"/>
			</xsl:when>
		</xsl:choose>
		<xsl:if test="RUScat_ru:SubjectAddressDetails">
			<span class="header">Адрес:</span>
			<br/>
			<xsl:for-each select="RUScat_ru:SubjectAddressDetails">
				<xsl:apply-templates select="."/>
				<br/>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCard">
			<xsl:apply-templates select="RUScat_ru:IdentityCard"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="cat_ru:RFOrganizationFeatures">
		<xsl:if test="cat_ru:OGRN">
			<span>ОГРН: <xsl:value-of select="cat_ru:OGRN"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:if test="cat_ru:INN">
			<span>ИНН: <xsl:value-of select="cat_ru:INN"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:if test="cat_ru:KPP">
			<span>	КПП: <xsl:value-of select="cat_ru:KPP"/>
			</span>
			<br/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="cat_ru:RBOrganizationFeatures">
		<xsl:if test="cat_ru:UNP">
			<span>УНП: <xsl:value-of select="cat_ru:UNP"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:if test="cat_ru:RBIdentificationNumber">
			<span>Идентификационный номер: <xsl:value-of select="cat_ru:RBIdentificationNumber"/>
			</span>
			<br/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="cat_ru:RKOrganizationFeatures">
		<xsl:if test="cat_ru:BIN">
			<span>БИН: <xsl:value-of select="cat_ru:BIN"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:if test="cat_ru:IIN">
			<span>ИИН: <xsl:value-of select="cat_ru:IIN"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:for-each select="cat_ru:ITN">
			<span>	
			ИТН: 
			<xsl:value-of select="cat_ru:CategoryCode"/>/<xsl:value-of select="cat_ru:KATOCode"/>/<xsl:value-of select="cat_ru:RNN"/>
				<xsl:if test="cat_ru:ITNReserv">/<xsl:value-of select="cat_ru:ITNReserv"/>
				</xsl:if>
			</span>
			<br/>
		</xsl:for-each>
	</xsl:template>
	<xsl:template match="RUScat_ru:BusinessEntityTypeCode">Код ОПФ: <xsl:value-of select="RUScat_ru:UnifiedCode"/>
		<xsl:if test="RUScat_ru:CodeListId"> (по справ. <xsl:value-of select="RUScat_ru:CodeListId"/>)</xsl:if>
	</xsl:template>
	<xsl:template match="RUScat_ru:UITN">
		<xsl:value-of select="RUScat_ru:UITNCode"/>
		<xsl:if test="RUScat_ru:CountryCode">&#160;(<xsl:value-of select="RUScat_ru:CountryCode"/>)</xsl:if>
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
	<xsl:template match="RUScat_ru:IdentityCard">
		<span class="header">Документ, удостоверяющий личность:</span>
		<br/>
		<xsl:if test="RUScat_ru:IdentityCardName">
			<xsl:value-of select="RUScat_ru:IdentityCardName"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardCode">(код вида документа - <xsl:value-of select="RUScat_ru:IdentityCardCode"/>)</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardName or RUScat_ru:IdentityCardCode">
			<br/>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardSeries or RUScat_ru:IdentityCardNumber">
			<span>
			Серия номер:
			<xsl:value-of select="RUScat_ru:IdentityCardSeries"/>
				<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				<xsl:value-of select="RUScat_ru:IdentityCardNumber"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardDate or RUScat_ru:OrganizationName">
		Выдан
		<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="RUScat_ru:IdentityCardDate"/>
			</xsl:call-template>
			<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
			<xsl:value-of select="RUScat_ru:OrganizationName"/>
			<br/>
		</xsl:if>
		<xsl:if test="RUScat_ru:IssuerCode">
			<xsl:text>код подразделения: </xsl:text>
			<xsl:value-of select="RUScat_ru:IssuerCode"/>
			<xsl:text> </xsl:text>
			<br/>
		</xsl:if>
		<xsl:if test="RUScat_ru:AuthorityId">
			<xsl:text>идентификатор организации: </xsl:text>
			<xsl:value-of select="RUScat_ru:AuthorityId"/>
			<xsl:text> </xsl:text>
			<br/>
		</xsl:if>
		<xsl:if test="RUScat_ru:CountryCode">
			<xsl:text>код страны: </xsl:text>
			<xsl:value-of select="RUScat_ru:CountryCode"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<br/>
	</xsl:template>
</xsl:stylesheet>
