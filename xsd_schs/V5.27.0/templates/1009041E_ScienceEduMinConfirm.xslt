<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:scdfmc="urn:customs.ru:Information:SQDocuments:ScienceEduMinConfirm:5.24.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0">
	<xsl:output encoding="UTF-8" indent="yes" method="html" version="1.0"/>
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
	<xsl:template match="scdfmc:ScienceEduMinConfirm">
		<html>
			<head>
				<meta content="text/html; charset=UTF-8" http-equiv="Content-Type"/>
				<title>Подтверждение Минобрнауки России</title>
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
					height: 210mm;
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
					font-family: Aria;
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
					/*border: 1px solid gray;
					font-family: Arial;*/
					vertical-align:top;
				}

				td.bordered {
					border: 1px solid gray;
				}
				.low {
				font: 10pt;
				font-style: oblique;
			}
			</style>
			</head>
			<body>
				<div class="page">
					<h2>Подтверждение характера товара<br/>
						<xsl:apply-templates select="scdfmc:ConfirmationInfo"/>
					</h2>
					<br/>
					<xsl:if test="scdfmc:IsCanceled">
						<xsl:choose>
							<xsl:when test="scdfmc:IsCanceled='1' or scdfmc:IsCanceled='true' or scdfmc:IsCanceled='t' or scdfmc:IsCanceled='TRUE'">
								<br/>Документ НЕ действует
						</xsl:when>
							<xsl:otherwise>Документ действует</xsl:otherwise>
						</xsl:choose>
					</xsl:if>
					<xsl:for-each select="scdfmc:ConfirmationInfo">
						<xsl:if test="scdfmc:ModificationDateTime">
							<br/>Дата и время последнего изменения: 
						<xsl:call-template name="date_time">
								<xsl:with-param name="dateTimeIn" select="scdfmc:ModificationDateTime"/>
							</xsl:call-template>
						</xsl:if>
						<xsl:if test="scdfmc:Status or scdfmc:StatusInfo">
							<br/>Статус: 
						<xsl:if test="scdfmc:Status">
								<xsl:choose>
									<xsl:when test="scdfmc:Status=1 or scdfmc:Status='true'">Не подтверждено</xsl:when>
									<xsl:otherwise>Подтверждено</xsl:otherwise>
								</xsl:choose>
							</xsl:if>
							<xsl:if test="scdfmc:StatusInfo"> (<xsl:value-of select="scdfmc:StatusInfo"/>)</xsl:if>
						</xsl:if>
						<xsl:if test="scdfmc:ExpirationDate">
							<br/>Срок действия:
						<xsl:call-template name="date_time">
								<xsl:with-param name="dateTimeIn" select="scdfmc:ExpirationDate"/>
							</xsl:call-template>
						</xsl:if>
					</xsl:for-each>
					<br/>
					<br/>
					<table>
						<tr>
							<td>Настоящим письмом подтверждается, что ввозимые в Российскую Федерацию импортером:</td>
						</tr>
						<tr>
							<td style="border-bottom: 1px solid gray">
								<xsl:apply-templates select="scdfmc:ConfirmationPerson"/>
							</td>
						</tr>
						<tr>
							<td class="low" align="center">(Наименование/ФИО импортера, адрес, документ, удостоверяющий личность)</td>
						</tr>
						<tr>
							<td>
								<br/>следующие товары:</td>
						</tr>
						<tr>
							<td>
								<table>
									<tr valign="top">
										<td class="bordered">Описание</td>
										<xsl:if test="//scdfmc:OriginCountry">
											<td class="bordered">Страна<br/>происхождения</td>
										</xsl:if>
										<xsl:if test="//scdfmc:Manufacturer">
											<td class="bordered">Производитель</td>
										</xsl:if>
										<xsl:if test="//scdfmc:ManufacturerCountry">
											<td class="bordered">Код страны<br/>производителя</td>
										</xsl:if>
										<td class="bordered">Количество<br/>товара</td>
										<xsl:if test="//scdfmc:SupplementaryGoodsQuantity">
											<td class="bordered">Количество<br/>товара в ДЕИ</td>
										</xsl:if>
									</tr>
									<xsl:apply-templates select="scdfmc:Goods"/>
								</table>
							</td>
						</tr>
						<tr>
							<td>
								<br/>относятся к материалам образовательного (или научного) характера и попадают под действие Соглашения о ввозе материалов образовательного, научного и культурного характера от 22 ноября 1950 г. и Протокола к нему от 26 ноября 1976 г., 
						<xsl:if test="scdfmc:DocumentAttachment">пункт (подпункт) приложения к Соглашению и (или) Протоколу 
							<u>
										<xsl:value-of select="scdfmc:DocumentAttachment"/>
									</u>
								</xsl:if>
						, Постановления Правительства Российской Федерации от 6 июля 1994 г. №795 "О присоединении Российской Федерации к Соглашению о ввозе материалов образовательного, научного и культурного характера и Протокола к нему", а также статьи 164 части 2 Налогового кодекса Российской Федерации. 
						</td>
						</tr>
					</table>
					<br/>
					<xsl:if test="scdfmc:Contract">
						<table>
							<tr>
								<td style="width: 40%">Реквизиты контракта:</td>
								<td style="border-bottom: 1px solid gray">
									<xsl:apply-templates select="scdfmc:Contract"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="scdfmc:Consignee">
						<table>
							<tr>
								<td style="width: 40%">Получатель товара:</td>
								<td style="border-bottom: 1px solid gray">
									<xsl:apply-templates select="scdfmc:Consignee"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="scdfmc:AdditionalInfo">
						<table>
							<tr>
								<td style="width: 40%">Дополнительная информация:</td>
								<td style="border-bottom: 1px solid gray">
									<xsl:for-each select="scdfmc:AdditionalInfo">
										<xsl:value-of select="."/>
									</xsl:for-each>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="scdfmc:BDRDID">
						<table>
							<tr>
								<td style="width:40%">Идентификатор документа по БД РД</td>
								<td style="border-bottom: 1px solid gray">
									<xsl:value-of select="scdfmc:BDRDID"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="scdfmc:AuthorizedPerson">
						<xsl:apply-templates select="scdfmc:AuthorizedPerson"/>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<xsl:template match="scdfmc:ConfirmationInfo | scdfmc:Contract">
		<span>
			<xsl:value-of select="cat_ru:PrDocumentName"/>
			<xsl:if test="cat_ru:PrDocumentNumber"> № <xsl:value-of select="cat_ru:PrDocumentNumber"/>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentDate"> от 
				<xsl:call-template name="russian_date">
					<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
				</xsl:call-template>
			</xsl:if>
		</span>
		<br/>
	</xsl:template>
	<xsl:template match="scdfmc:AuthorizedPerson">
		<!--ФИО - отдельные поля-->
		<table border="0" style="margin-top:50px; width:100%">
			<tbody>
				<tr>
					<td align="center" style="border-bottom: 1px solid gray" width="55%">
						<xsl:value-of select="cat_ru:PersonSurname"/>
						<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
						<xsl:value-of select="cat_ru:PersonName"/>
						<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
						<xsl:value-of select="cat_ru:PersonMiddleName"/>
					</td>
					<td/>
					<td align="center" style="border-bottom: 1px solid gray" width="35%">
						<xsl:value-of select="cat_ru:PersonPost"/>
					</td>
				</tr>
				<tr>
					<td align="center" class="low">(Ф.И.О. лица, подписавшего заключение/разрешение)</td>
					<td style="border:0;"/>
					<td align="center" class="low">(Должность)</td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="scdfmc:ConfirmationPerson | scdfmc:Consignee">
		<xsl:if test="scdfmc:ParticipantSign">
			<xsl:choose>
				<xsl:when test="scdfmc:ParticipantSign = '1'">юр. лицо </xsl:when>
				<xsl:otherwise>физ. лицо </xsl:otherwise>
			</xsl:choose>
		</xsl:if>
		<xsl:value-of select="cat_ru:OrganizationName"/>
		<xsl:if test="cat_ru:ShortName">
			<xsl:if test="cat_ru:OrganizationName">(</xsl:if>
			<xsl:value-of select="cat_ru:ShortName"/>
			<xsl:if test="cat_ru:OrganizationName">)</xsl:if>
		</xsl:if>
		<xsl:text>, </xsl:text>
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
			<xsl:when test="cat_ru:KGOrganizationFeatures">
				<xsl:apply-templates select="cat_ru:KGOrganizationFeatures"/>
			</xsl:when>
			<xsl:when test="cat_ru:RAOrganizationFeatures">
				<xsl:apply-templates select="cat_ru:RAOrganizationFeatures"/>
			</xsl:when>
		</xsl:choose>
		<!--xsl:if test="scdfmc:Address"><br/><xsl:value-of select="scdfmc:Address"/></xsl:if>
      <xsl:if test="cat_ru:OrganizationLanguage">
		Язык заполнения: 
		<xsl:value-of select="cat_ru:OrganizationLanguage"/>
         <br/>
      </xsl:if-->
		<xsl:if test="RUScat_ru:CountryA2Code">
			<br/>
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
		<xsl:choose>
			<xsl:when test="RUScat_ru:SubjectAddressDetails">
				<br/>
				<xsl:text>  Адрес: </xsl:text>
				<xsl:for-each select="RUScat_ru:SubjectAddressDetails">
					<xsl:apply-templates select="."/>
					<xsl:if test="position()!=last()">; </xsl:if>
				</xsl:for-each>
			</xsl:when>
			<xsl:when test="scdfmc:Address">
				<xsl:text>  Адрес: </xsl:text>
				<xsl:value-of select="scdfmc:Address"/>
			</xsl:when>
		</xsl:choose>
		<xsl:if test="RUScat_ru:IdentityCard">
			<br/>
			<xsl:text>  Документ, удостоверяющий личность: </xsl:text>
			<xsl:apply-templates select="RUScat_ru:IdentityCard"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:RUIdentityCardType -->
	<xsl:template match="RUScat_ru:IdentityCard">
		<xsl:if test="RUScat_ru:IdentityCardCode">
			<xsl:text> код вида документа: </xsl:text>
			<xsl:value-of select="RUScat_ru:IdentityCardCode"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardName">
			<xsl:value-of select="RUScat_ru:IdentityCardName"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:FullIdentityCardName">
			<xsl:value-of select="RUScat_ru:FullIdentityCardName"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardSeries">
			<xsl:text>серия: </xsl:text>
			<xsl:value-of select="RUScat_ru:IdentityCardSeries"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardNumber">
			<xsl:text>№ </xsl:text>
			<xsl:value-of select="RUScat_ru:IdentityCardNumber"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardDate">
			<xsl:text>выдан </xsl:text>
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="RUScat_ru:IdentityCardDate"/>
			</xsl:call-template>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:OrganizationName">
			<xsl:value-of select="RUScat_ru:OrganizationName"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:IssuerCode">
			<xsl:text>код подразделения: </xsl:text>
			<xsl:value-of select="RUScat_ru:IssuerCode"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:AuthorityId">
			<xsl:text>идентификатор организации: </xsl:text>
			<xsl:value-of select="RUScat_ru:AuthorityId"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:CountryCode">
			<xsl:text>код страны: </xsl:text>
			<xsl:value-of select="RUScat_ru:CountryCode"/>
			<xsl:text> </xsl:text>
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
		<xsl:if test="cat_ru:OGRN">ОГРН: <xsl:value-of select="cat_ru:OGRN"/>
		</xsl:if>
		<xsl:if test="cat_ru:INN"> ИНН: <xsl:value-of select="cat_ru:INN"/>
		</xsl:if>
		<xsl:if test="cat_ru:KPP"> КПП: <xsl:value-of select="cat_ru:KPP"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="cat_ru:RBOrganizationFeatures">
		<xsl:if test="cat_ru:UNP">УНП: <xsl:value-of select="cat_ru:UNP"/>
		</xsl:if>
		<xsl:if test="cat_ru:RBIdentificationNumber"> Идентификационный номер: 
			<xsl:value-of select="cat_ru:RBIdentificationNumber"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="cat_ru:RKOrganizationFeatures">
		<xsl:if test="cat_ru:BIN">БИН: <xsl:value-of select="cat_ru:BIN"/>
		</xsl:if>
		<xsl:if test="cat_ru:IIN"> ИИН: <xsl:value-of select="cat_ru:IIN"/>
		</xsl:if>
		<xsl:for-each select="cat_ru:ITN">
			 ИТН: 
			<xsl:value-of select="cat_ru:CategoryCode"/>/
			<xsl:value-of select="cat_ru:KATOCode"/>/
			<xsl:value-of select="cat_ru:RNN"/>
			<xsl:if test="cat_ru:ITNReserv">/<xsl:value-of select="cat_ru:ITNReserv"/>
			</xsl:if>
		</xsl:for-each>
	</xsl:template>
	<xsl:template match="cat_ru:KGOrganizationFeatures">
		<xsl:if test="cat_ru:KGINN">ИНН/ПИН: <xsl:value-of select="cat_ru:KGINN"/>
		</xsl:if>
		<xsl:if test="cat_ru:KGOKPO"> ОКПО: <xsl:value-of select="cat_ru:KGOKPO"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="cat_ru:RAOrganizationFeatures">
		<xsl:if test="cat_ru:UNN">УНН: <xsl:value-of select="cat_ru:UNN"/>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceNumber"> НЗОУ: <xsl:value-of select="cat_ru:SocialServiceNumber"/>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceCertificate"> Номер справки об НЗОУ: 
			<xsl:value-of select="cat_ru:SocialServiceCertificate"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="RUScat_ru:BusinessEntityTypeCode">Код ОПФ: <xsl:value-of select="RUScat_ru:UnifiedCode"/>
		<xsl:if test="RUScat_ru:CodeListId"> (по справ. <xsl:value-of select="RUScat_ru:CodeListId"/>)</xsl:if>
	</xsl:template>
	<xsl:template match="RUScat_ru:UITN">
		<xsl:value-of select="RUScat_ru:UITNCode"/>
		<xsl:if test="RUScat_ru:CountryCode">&#160;(<xsl:value-of select="RUScat_ru:CountryCode"/>)</xsl:if>
	</xsl:template>
	<xsl:template match="scdfmc:Goods">
		<tr>
			<td class="bordered">
				<xsl:value-of select="scdfmc:GoodsDescription"/>
			</td>
			<xsl:if test="//scdfmc:OriginCountry">
				<td class="bordered" align="center">
					<xsl:value-of select="scdfmc:OriginCountry"/>
				</td>
			</xsl:if>
			<xsl:if test="//scdfmc:Manufacturer">
				<td class="bordered">
					<xsl:value-of select="scdfmc:Manufacturer"/>
				</td>
			</xsl:if>
			<xsl:if test="//scdfmc:ManufacturerCountry">
				<td class="bordered" align="center">
					<xsl:value-of select="scdfmc:ManufacturerCountry"/>
				</td>
			</xsl:if>
			<td class="bordered">
				<xsl:apply-templates select="scdfmc:GoodsQuantity"/>
			</td>
			<xsl:if test="//scdfmc:SupplementaryGoodsQuantity">
				<td class="bordered">
					<xsl:apply-templates select="scdfmc:SupplementaryGoodsQuantity"/>
				</td>
			</xsl:if>
		</tr>
	</xsl:template>
	<xsl:template match="scdfmc:GoodsQuantity | scdfmc:SupplementaryGoodsQuantity">
		<xsl:value-of select="cat_ru:GoodsQuantity"/>
		<xsl:text disable-output-escaping="yes">&amp;nbsp</xsl:text>
		<xsl:value-of select="cat_ru:MeasureUnitQualifierName"/>
		<xsl:if test="cat_ru:MeasureUnitQualifierCode">
		(код <xsl:value-of select="cat_ru:MeasureUnitQualifierCode"/>)
	</xsl:if>
	</xsl:template>
</xsl:stylesheet>
