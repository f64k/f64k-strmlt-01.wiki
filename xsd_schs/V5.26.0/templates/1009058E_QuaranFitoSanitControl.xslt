<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:qfscrl="urn:customs.ru:Information:SQDocuments:QuaranFitoSanitControl:5.24.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0">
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
	<xsl:template match="qfscrl:QuaranFitoSanitControl">
		<html>
			<head>
				<meta content="text/html; charset=UTF-8" http-equiv="Content-Type"/>
				<title>Результаты проведения документального карантинного фитосанитарного контроля должностными лицами ФТС России</title>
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
					font-weight: bold;
					margin-top:20px;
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
					font-size: 9pt;
					vertical-align:top;
				}
				
				th {
					font-weight: bold;
					border: 1px solid gray;
					font-family: Arial;
					font-size: 10pt;
					
				}
				
				.low {
					font: 12;
					font-family: Arial;
				}
				
				.text {
					font-family: Arial;
				}
				
				.auxiliary tbody tr td {
					font-family: Arial;
					font-size:12pt;
					border: 0;
				}
			</style>
			</head>
			<body>
				<div class="page">
					<h2>Результаты проведения документального карантинного фитосанитарного контроля должностными лицами ФТС России</h2>
					<div class="remark">Фитосанитарный сертификат страны-экспортера
					<xsl:choose>
							<xsl:when test="qfscrl:CertificateIsPresent = 'true' or qfscrl:CertificateIsPresent = 't' or qfscrl:CertificateIsPresent = '1'">Есть</xsl:when>
							<xsl:otherwise>Нет</xsl:otherwise>
						</xsl:choose>
					</div>
					<br/>
					<span class="header">Тип операции </span>
					<xsl:choose>
						<xsl:when test="qfscrl:TransferKind='1'">Ввоз (импорт в ТС)</xsl:when>
						<xsl:when test="qfscrl:TransferKind='2'">Вывоз (экспорт из ТС)</xsl:when>
						<xsl:when test="qfscrl:TransferKind='3'">Транзит через территорию ТС</xsl:when>
					</xsl:choose>
					<br/>
					<br/>
					<xsl:if test="qfscrl:OriginCountry">
						<span class="header">Страна, из которой прибыл груз </span>
						<xsl:value-of select="qfscrl:OriginCountry"/>
						<br/>
						<br/>
					</xsl:if>
					<xsl:if test="qfscrl:QuarantineCountry">
						<span class="header">Страна-экспортер подкарантинной продукции, выдавшая фитосанитарный сертификат </span>
						<xsl:value-of select="qfscrl:QuarantineCountry"/>
						<br/>
						<br/>
					</xsl:if>
					<span class="header">Код страны назначения </span>
					<xsl:value-of select="qfscrl:RecevingCountry"/>
					<br/>
					<br/>
					<xsl:if test="qfscrl:ControlResult">
						<span class="header">Результат документального карантинного фитосанитарного контроля</span>
						<br/>
						<xsl:value-of select="qfscrl:ControlResult"/>
						<br/>
						<br/>
					</xsl:if>
					<xsl:if test="qfscrl:BanImportReason">
						<span class="header">Причина запрета ввоза</span>
						<br/>
						<xsl:value-of select="qfscrl:BanImportReason"/>
						<br/>
						<br/>
					</xsl:if>
					<xsl:if test="qfscrl:WayBill">
						<span class="header">Транспортные документы</span>
						<br/>
						<xsl:for-each select="qfscrl:WayBill">
							<xsl:if test="cat_ru:PrDocumentName">
								<xsl:value-of select="cat_ru:PrDocumentName"/>
							</xsl:if>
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
							<xsl:if test="position()!=last()">
								<br/>
							</xsl:if>
						</xsl:for-each>
						<br/>
						<br/>
					</xsl:if>
					<span class="header">Транспортное средство</span>
					<br/>
					<xsl:apply-templates select="qfscrl:TSInfo"/>
					<br/>
					<span class="header">Фитосанитарный сертификат страны-экспортера</span>
					<br/>
					<xsl:apply-templates select="qfscrl:Certificate"/>
					<br/>
					<br/>
					<table border="1">
						<tbody>
							<tr>
								<th width="50%">Импортер (получатель)</th>
								<th>Экспортер (отправитель)</th>
							</tr>
							<tr>
								<td>
									<xsl:apply-templates select="qfscrl:Importer"/>
								</td>
								<td>
									<xsl:apply-templates select="qfscrl:Exporter"/>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<xsl:if test="qfscrl:Act">
						<span class="header">Выданный акт</span>
						<br/>
						<xsl:apply-templates select="qfscrl:Act"/>
					</xsl:if>
					<xsl:apply-templates select="qfscrl:Customs"/>
					<xsl:apply-templates select="qfscrl:Inspector"/>
				</div>
			</body>
		</html>
	</xsl:template>
	<xsl:template match="qfscrl:TSInfo">
		<table border="0" class="auxiliary">
			<!-- вставить в <style/>	.auxiliary tbody tr td { border: 0; } -->
			<tbody>
				<tr>
					<td>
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
					</td>
					<td>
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
					</td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="qfscrl:Act | qfscrl:Certificate">
		<span>
			<xsl:value-of select="cat_ru:PrDocumentName"/>
			<xsl:if test="cat_ru:PrDocumentNumber">
			№ <xsl:value-of select="cat_ru:PrDocumentNumber"/>
			</xsl:if>; 
		<xsl:if test="cat_ru:PrDocumentDate">
			создан 
			<xsl:call-template name="russian_date">
					<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
				</xsl:call-template>
			</xsl:if>; 
	</span>
		<xsl:if test="qfscrl:BlankNum">
			<span>номер бланка, выданного акта <xsl:value-of select="qfscrl:BlankNum"/>
			</span>
		</xsl:if>
	</xsl:template>
	<xsl:template match="qfscrl:Inspector">
		<!--ФИО - отдельные поля-->
		<table border="0" style="margin-top:50px; width:100%">
			<tbody>
				<tr>
					<td align="center" style="border-right:0; border-left:0; border-top:0" width="45%">
						<xsl:value-of select="cat_ru:PersonSurname"/>
						<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
						<xsl:value-of select="cat_ru:PersonName"/>
						<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
						<xsl:value-of select="cat_ru:PersonMiddleName"/>
					</td>
					<td style="border:0;"/>
					<td align="center" style="border-right:0; border-left:0; border-top:0" width="35%">
						<xsl:value-of select="cat_ru:PersonPost"/>
					</td>
				</tr>
				<tr>
					<td align="center" class="low" style="border:0;">(Ф.И.О.)</td>
					<td style="border:0;"/>
					<td align="center" class="low" style="border:0;">(Должность)</td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="qfscrl:Customs">
		<div style="margin-top:20px;">
			<p style="text-decoration:underline;">
			Таможенный орган: 
			<xsl:choose>
					<xsl:when test="cat_ru:OfficeName">
						<xsl:value-of select="cat_ru:OfficeName"/> 
					(код ТО - <xsl:value-of select="cat_ru:Code"/>
						<!--xsl:if test="cat_ru:CustomsCountryCode">
							, код государства - <xsl:value-of select="cat_ru:CustomsCountryCode"/>
                  </xsl:if-->)
				</xsl:when>
					<xsl:otherwise>
					код ТО - <xsl:value-of select="cat_ru:Code"/>
						<!--xsl:if test="cat_ru:CustomsCountryCode">
						, код государства - <xsl:value-of select="cat_ru:CustomsCountryCode"/>
                  </xsl:if-->
					</xsl:otherwise>
				</xsl:choose>
			</p>
		</div>
	</xsl:template>
	<xsl:template match="qfscrl:Importer | qfscrl:Exporter">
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
		<xsl:if test="RUScat_ru:CountryA2Code">
			<xsl:text> </xsl:text>
		Код страны:
		<xsl:value-of select="RUScat_ru:CountryA2Code"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:BusinessEntityTypeCode">
			<br/>
			<xsl:text> </xsl:text>
			<xsl:apply-templates select="RUScat_ru:BusinessEntityTypeCode"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:BusinessEntityTypeName">
			<br/>
			<xsl:text> </xsl:text>
		Наименование ОПФ:
		<xsl:value-of select="RUScat_ru:BusinessEntityTypeName"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:UITN">
			<br/>
			<xsl:text> </xsl:text>
		УИТН:
			<xsl:apply-templates select="RUScat_ru:UITN"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:PersonId">
			<br/>
			<xsl:text> </xsl:text>
		УИ ФЛ:
		<xsl:value-of select="RUScat_ru:PersonId"/>
		</xsl:if>
		<br/>
		<xsl:if test="RUScat_ru:SubjectAddressDetails">
			<span class="header">Адрес:</span>
			<br/>
			<xsl:for-each select="RUScat_ru:SubjectAddressDetails">
				<xsl:apply-templates select="."/>
				<br/>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCard">
			<span class="header">Документ, удостоверяющий личность:</span>
			<br/>
			<xsl:apply-templates mode="identity" select="RUScat_ru:IdentityCard"/>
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
	<xsl:template mode="identity" match="*">
		<xsl:for-each select="*">
			<xsl:choose>
				<xsl:when test="contains(local-name(.), 'Date')">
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
	<xsl:template match="RUScat_ru:UITN">
		<xsl:value-of select="RUScat_ru:UITNCode"/>
		<xsl:if test="RUScat_ru:CountryCode">&#160;(<xsl:value-of select="RUScat_ru:CountryCode"/>)</xsl:if>
	</xsl:template>
</xsl:stylesheet>
