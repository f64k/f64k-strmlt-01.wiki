<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:tcr="urn:customs.ru:Information:SQDocuments:TransControlRequest:5.24.0" xmlns:sq_clt="urn:customs.ru:Information:SQDocuments:SQCommonLeafTypesCust:5.0.10" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0">
	<!-- Шаблон для типа TransControlRequestType -->
	<xsl:template match="tcr:TransControlRequest">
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
										<b>Сведения из транспортного контроля</b>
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
					</xsl:if-->
					<xsl:if test="tcr:InspectionList">
						<div class="title marg-top">Список транспортных контролей/инспекций</div>
						<!--table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Сведения о транспортном контроле</td>
									<td class="graphMain bordered">Список выявленных в контроле нарушений</td>
								</tr>
								<xsl:for-each select="tcr:InspectionList"-->
									<xsl:apply-templates select="tcr:InspectionList">
										<xsl:with-param name="wdth" select="$w"/>
									</xsl:apply-templates>
								<!--/xsl:for-each>
							</tbody>
						</table-->
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:UnifiedCode20Type -->
	<xsl:template match="RUScat_ru:BusinessEntityTypeCode">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код объекта в соответсвии со справочником (классификатором) </td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="RUScat_ru:UnifiedCode"/>
					</td>
				</tr>
			</table>
			<xsl:if test="RUScat_ru:CodeListId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Обозначение справочника (классификатора), в соответствии с которым указан код</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:CodeListId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:ContactType -->
	<xsl:template match="RUScat_ru:CommunicationDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:Phone">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер телефона</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="cat_ru:Phone">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:Fax">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер факса</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:Fax"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:Telex">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер телекса</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:Telex"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:E_mail">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Адрес электронной почты</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="cat_ru:E_mail">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:RUIdentityCardType -->
	<xsl:template match="RUScat_ru:IdentityCard">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="RUScat_ru:IdentityCardCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код вида документа, удостоверяющего личность, в соответствии с классификатором видов документов, удостоверяющих личность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:IdentityCardCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:IdentityCardName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Краткое наименование документа, удостоверяющего личность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:IdentityCardName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:FullIdentityCardName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Полное наименование документа, удостоверяющего личность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:FullIdentityCardName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:IdentityCardSeries">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Серия документа, удостоверяющего личность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:IdentityCardSeries"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:IdentityCardNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер документа, удостоверяющего личность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:IdentityCardNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:IdentityCardDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата выдачи документа, удостоверяющего личность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:IdentityCardDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:DocValidityDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата окончания срока, в течение которого документ имеет силу</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:DocValidityDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:OrganizationName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование организации, выдавшей документ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:OrganizationName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:IssuerCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код подразделения органа, выдавшего документ, удостоверяющий личность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:IssuerCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:AuthorityId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Строка, идентифицирующая орган государственной власти государства-члена либо уполномоченную им организацию, выдавшую документ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:AuthorityId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:CountryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:CountryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:RUAddressType -->
	<xsl:template match="RUScat_ru:SubjectAddressDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			
			<xsl:for-each select="*">
				<xsl:if test="position()!=1">, </xsl:if>
				<xsl:choose>
					<xsl:when test="local-name(.) = 'AddressKindCode'">
						<xsl:choose>
							<xsl:when test=".='1'">
								<xsl:text>адрес регистрации</xsl:text>
							</xsl:when>
							<xsl:when test=".='2'">
								<xsl:text>фактический адрес</xsl:text>
							</xsl:when>
							<xsl:when test=".='3'">
								<xsl:text>почтовый адрес</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="."/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:when>
					<xsl:otherwise>
						<xsl:apply-templates select="."/>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:for-each>
		
			<!--tr>
				<td class="graphMain bordered">
					
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="RUScat_ru:PostalCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="RUScat_ru:CountryCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="RUScat_ru:CounryName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="RUScat_ru:Region"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="RUScat_ru:District"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="RUScat_ru:Town"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="RUScat_ru:City"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="RUScat_ru:StreetHouse"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="RUScat_ru:House"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="RUScat_ru:Room"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="RUScat_ru:AddressText"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="RUScat_ru:OKTMO"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="RUScat_ru:OKATO"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="RUScat_ru:KLADR"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="RUScat_ru:AOGUID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="RUScat_ru:AOID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="RUScat_ru:TerritoryCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="RUScat_ru:PostOfficeBoxId"/>
				</td>
			</tr-->
		</div>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:UITN40Type -->
	<xsl:template match="RUScat_ru:UITN">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код. Универсальный идентификационный таможенный номер. Строка не более 40 символов</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="RUScat_ru:UITNCode"/>
					</td>
				</tr>
			</table>
			<xsl:if test="RUScat_ru:CountryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение страны, по правилам которой сформирован указанный идентификатор</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:CountryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:ITNKZType -->
	<xsl:template match="cat_ru:ITN">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Категория лица. Двухзначный цифровой код категории лица согласно учредительным документам или свидетельству о регистрации в качестве индивидуального предпринимателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:CategoryCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код КАТО. Двухзначный код КАТО в соответствии с классификатором кодов административно-территориальных объектов</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:KATOCode"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:RNN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">РНН. Регистрационный налоговый номер, присваиваемый налоговыми органами Республики Казахстан</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:RNN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:ITNReserv">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Резерв для ИТН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:ITNReserv"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:KGOrganizationFeaturesType -->
	<xsl:template match="cat_ru:KGOrganizationFeatures">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:KGINN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН - идентификационный налоговый номер налогоплательщика, ПИН - персональный идентификационный номер</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="cat_ru:KGINN='ИНН'">
									<xsl:text>идентификационный налоговый номер налогоплательщика</xsl:text>
								</xsl:when>
								<xsl:when test="cat_ru:KGINN='ПИН'">
									<xsl:text>персональный идентификационный номер</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="cat_ru:KGINN"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:KGOKPO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код Общереспубликанского классификатора предприятий и организаций (ОКПО) для юридических лиц и индивидуальных предпринимателей</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:KGOKPO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RAOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RAOrganizationFeatures">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:UNN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Учетный номер налогоплательщика (УНН)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:UNN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:SocialServiceNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номерной знак общественных услуг (НЗОУ)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:SocialServiceNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:SocialServiceCertificate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер справки об отсутствии номерного знака общественных услуг (НЗОУ)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:SocialServiceCertificate"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RBOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RBOrganizationFeatures">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:UNP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Учетный номер плательщика (УНП)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:UNP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:RBIdentificationNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификационный номер физического лица</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:RBIdentificationNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RFOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RFOrganizationFeatures">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:OGRN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ОГРН/ОГРНИП. Основной государственный регистрационный номер</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:OGRN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН - Индивидуальный номер налогоплательщика</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:KPP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">КПП - Код причины постановки на учет</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:KPP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RKOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RKOrganizationFeatures">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:BIN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Бизнес-идентификационный номер (БИН)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:BIN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:IIN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Индивидуальный идентификационный номер (ИИН)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:IIN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:ITN">
				<div class="title marg-top">Идентификационный таможенный номер (ИТН)</div>
				<div>
					<xsl:apply-templates select="cat_ru:ITN">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tcr:AccountCodeType -->
	<xsl:template match="tcr:AccountCode">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер учетного талона</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:AccountCodeNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата/время выдачи учетного талона</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date_time" select="tcr:AccountCodeCreateDate"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ФИО водителя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:Driver"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:AccountCodeEmployeeName">
				<div class="title marg-top">ФИО инспектора, выдавшего учетный талон</div>
				<div>
					<xsl:apply-templates select="tcr:AccountCodeEmployeeName">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Примечание</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:Information"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tcr:EmployeeType -->
	<xsl:template match="tcr:AccountCodeEmployeeName">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tcr:FIO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ФИО инспектора</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tcr:FIO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tcr:LNP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ЛНП должностного лица таможенного органа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tcr:LNP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tcr:ArmeniaControlType -->
	<xsl:template match="tcr:ArmeniaControl">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Вид перевозки (поездки) через Республику Армения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:ArmeniaTransportationTypeName"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак тяжеловесного груза</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="tcr:IsTG='true' or tcr:IsTG='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="tcr:IsTG='false' or tcr:IsTG='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="tcr:IsTG"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак крупно-габаритного груза</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="tcr:IsKG='true' or tcr:IsKG='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="tcr:IsKG='false' or tcr:IsKG='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="tcr:IsKG"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак опасного груза</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="tcr:IsOG='true' or tcr:IsOG='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="tcr:IsOG='false' or tcr:IsOG='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="tcr:IsOG"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие разрешения на поездку (Армения)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:TRANSITPERMIT_AM"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:TransitPermit">
				<div class="title marg-top">Использование разрешения на поездку по территории Республики Армения</div>
				<div>
					<xsl:apply-templates select="tcr:TransitPermit">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер учетного талона</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="tcr:AccountCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие документа об оплате дорожных сборов (Армения)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:VIOLROADPMT_AM"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">№ квитанции об оплате дорожных сборов</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:RoadCheckNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата оплаты дорожных сборов</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date" select="tcr:RoadCheckDate"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сумма дорожных сборов</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:RoadCheckSum" mode="translate_number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие документа об оплате штрафа (Армения)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:VIOLPENALTYPMT_AM"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">№ квитанции об оплате штрафа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:PenaltyCheckNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата оплаты штрафа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date" select="tcr:PenaltyCheckDate"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сумма штрафа, сом</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:PenaltyCheckSum" mode="translate_number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">№ постановления</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:ResolutionNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата постановления</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date" select="tcr:ResolutionDate"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:PassTG">
				<div class="title marg-top">Разрешение на перевозку ТГ</div>
				<div>
					<xsl:apply-templates select="tcr:PassTG">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Соответствие нагрузок на оси указанным в разрешении (Армения)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:PINTSTG_AM"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Соответствие общей полной массы разрешению (Армения)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:MASSTSTG_AM"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:PassKG">
				<div class="title marg-top">Разрешение на перевозку КГ</div>
				<div>
					<xsl:apply-templates select="tcr:PassKG">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Соответствие габаритов ТС указанным в разрешении (Армения)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:SIZETSKG_AM"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:PassOG">
				<div class="title marg-top">Разрешение на перевозку ОГ</div>
				<div>
					<xsl:apply-templates select="tcr:PassOG">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие допуска ТС к МАП (Армения)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:MAPPERMTS_AM"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tcr:TransportType -->
	<xsl:template match="tcr:Auto">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tcr:AutoTypeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Марка ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tcr:AutoTypeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tcr:Number">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Регистрационный номер ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tcr:Number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tcr:Country">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Страна регистрации ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tcr:Country"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tcr:BodyTypeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Тип ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tcr:BodyTypeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tcr:BelarusControlType -->
	<xsl:template match="tcr:BelarusControl">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Вид перевозки (поездки) через Республику Беларусь</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:BelarusTransportationTypeName"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак тяжеловесного груза</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="tcr:IsTG='true' or tcr:IsTG='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="tcr:IsTG='false' or tcr:IsTG='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="tcr:IsTG"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак крупно-габаритного груза</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="tcr:IsKG='true' or tcr:IsKG='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="tcr:IsKG='false' or tcr:IsKG='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="tcr:IsKG"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак опасного груза</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="tcr:IsOG='true' or tcr:IsOG='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="tcr:IsOG='false' or tcr:IsOG='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="tcr:IsOG"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие разрешения на поездку (Беларусь)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:TRANSITPERMIT_BY"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:TransitPermit">
				<div class="title marg-top">Использование разрешения на поездку</div>
				<div>
					<xsl:apply-templates select="tcr:TransitPermit">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер учетного талона</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="tcr:AccountCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие документа об оплате дорожных сборов (Беларусь)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:VIOLROADPMT_BY"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">№ квитанции об оплате дорожных сборов</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:RoadCheckNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата оплаты дорожных сборов</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date" select="tcr:RoadCheckDate"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Валюта</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:Currency"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сумма дорожных сборов</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:RoadCheckSum" mode="translate_number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие документа об оплате штрафа (Беларусь)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:VIOLPENALTYPMT_BY"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">№ квитанции об оплате штрафа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:PenaltyCheckNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата оплаты штрафа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date" select="tcr:PenaltyCheckDate"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сумма штрафа, белорусский рубль (BYR)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:PenaltyCheckSum" mode="translate_number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">№ постановления</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:ResolutionNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата постановления</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date" select="tcr:ResolutionDate"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:PassTG">
				<div class="title marg-top">Разрешение на перевозку ТГ</div>
				<div>
					<xsl:apply-templates select="tcr:PassTG">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Соответствие нагрузок на оси указанным в разрешении (Беларусь)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:PINTSTG_BY"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Соответствие общей полной массы разрешению (Беларусь)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:MASSTSTG_BY"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:PassKG">
				<div class="title marg-top">Разрешение на перевозку КГ</div>
				<div>
					<xsl:apply-templates select="tcr:PassKG">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Соответствие габаритов ТС указанным в разрешении (Беларусь)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:SIZETSKG_BY"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:PassOG">
				<div class="title marg-top">Разрешение на перевозку ОГ</div>
				<div>
					<xsl:apply-templates select="tcr:PassOG">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:SubjectDetailsType -->
	<xsl:template match="tcr:Carrier">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:OrganizationName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование организации / ФИО физического лица</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:OrganizationName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:ShortName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Краткое наименование организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:ShortName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:OrganizationLanguage">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код языка для заполнения наименования </td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:OrganizationLanguage"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:RFOrganizationFeatures">
				<div class="title marg-top">Сведения об организации. Особенности Российской Федерации</div>
				<div>
					<xsl:apply-templates select="cat_ru:RFOrganizationFeatures">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="cat_ru:RKOrganizationFeatures">
				<div class="title marg-top">Сведения об организации. Особенности Республики Казахстан</div>
				<div>
					<xsl:apply-templates select="cat_ru:RKOrganizationFeatures">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="cat_ru:RBOrganizationFeatures">
				<div class="title marg-top">Сведения об организации. Особенности Республики Беларусь</div>
				<div>
					<xsl:apply-templates select="cat_ru:RBOrganizationFeatures">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="cat_ru:RAOrganizationFeatures">
				<div class="title marg-top">Сведения об организации. Особенности Республики Армения</div>
				<div>
					<xsl:apply-templates select="cat_ru:RAOrganizationFeatures">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="cat_ru:KGOrganizationFeatures">
				<div class="title marg-top">Сведения об организации. Особенности Кыргызской Республики</div>
				<div>
					<xsl:apply-templates select="cat_ru:KGOrganizationFeatures">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="RUScat_ru:CountryA2Code">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:CountryA2Code"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:BusinessEntityTypeCode">
				<div class="title marg-top">Кодовое обозначение организационно-правовой формы, в которой зарегистрирован хозяйствующий субъект</div>
				<div>
					<xsl:apply-templates select="RUScat_ru:BusinessEntityTypeCode">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="RUScat_ru:BusinessEntityTypeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование организационно-правовой формы, в которой зарегистрирован хозяйствующий субъект</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:BusinessEntityTypeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:UITN">
				<div class="title marg-top">Уникальный идентификационный таможенный номер, присвоенный юридическому или физическому лицу</div>
				<div>
					<xsl:apply-templates select="RUScat_ru:UITN">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="RUScat_ru:PersonId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Уникальный идентификатор физического лица</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:PersonId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:IdentityCard">
				<div class="title marg-top">Сведения о документе, удостоверяющем личность физического лица</div>
				<div>
					<xsl:apply-templates select="RUScat_ru:IdentityCard">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="RUScat_ru:SubjectAddressDetails">
				<div class="title marg-top">Адрес</div>
				<!--table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Кодовое обозначение вида адреса: "1" - адрес регистрации; "2" - фактический адрес; "3" - почтовый адрес</td>
							<td class="graphMain bordered">Почтовый индекс</td>
							<td class="graphMain bordered">Буквенный код страны в соответствии с классификатором стран мира</td>
							<td class="graphMain bordered">Краткое название страны в соответствии с классификатором стран мира</td>
							<td class="graphMain bordered">Регион (Наименование единицы административно-территориального деления первого уровня)</td>
							<td class="graphMain bordered">Район (Наименование единицы административно-территориального деления второго уровня)</td>
							<td class="graphMain bordered">Город</td>
							<td class="graphMain bordered">Населенный пункт</td>
							<td class="graphMain bordered">Улица (Наименование элемента улично-дорожной сети городской инфраструктуры)</td>
							<td class="graphMain bordered">Обозначение дома, корпуса, строения</td>
							<td class="graphMain bordered">Обозначение офиса или квартиры</td>
							<td class="graphMain bordered">Набор элементов адреса, представленных в свободной форме в виде текста.</td>
							<td class="graphMain bordered">Код ОКТМО (Общероссийский классификатор территорий муниципальных образований)</td>
							<td class="graphMain bordered">Код ОКАТО (Общероссийский классификатор объектов административно-территориального деления)</td>
							<td class="graphMain bordered">Код КЛАДР</td>
							<td class="graphMain bordered">Глобальный идентификатор адресного объекта по ФИАС</td>
							<td class="graphMain bordered">Уникальный идентификатор адресного объекта по ФИАС</td>
							<td class="graphMain bordered">Код единицы административно-территориального деления</td>
							<td class="graphMain bordered">Номер абонентского ящика на предприятии почтовой связи</td>
						</tr-->
						<xsl:for-each select="RUScat_ru:SubjectAddressDetails">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					<!--/tbody>
				</table-->
			</xsl:if>
			<xsl:if test="RUScat_ru:CommunicationDetails">
				<div class="title marg-top">Контактный реквизит субъекта</div>
				<div>
					<xsl:apply-templates select="RUScat_ru:CommunicationDetails">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:CustomsType -->
	<xsl:template match="tcr:Customs">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код таможенного органа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:Code"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:OfficeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование таможенного органа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:OfficeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tcr:CountryRegionType -->
	<xsl:template match="tcr:DestinationLocation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код страны</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:Country"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код региона</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:Region"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование пункта</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:PunktName"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tcr:CountryRegionType -->
	<xsl:template match="tcr:DispatchLocation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код страны</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:Country"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код региона</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:Region"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование пункта</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:PunktName"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tcr:DocumentalControlType -->
	<xsl:template match="tcr:DocumentalControl">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tcr:DocumentalEmployeeName">
				<div class="title marg-top">ФИО инспектора, проводившего документальный контроль</div>
				<div>
					<xsl:apply-templates select="tcr:DocumentalEmployeeName">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие водительского удостоверения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:DOCDRV"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ФИО водителя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:FirstDriver"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие свидетельства о регистрации ТС</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:DOCTECH"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Разрешенная максимальная масса ТС свыше 12 тонн</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="tcr:IS_PERMMAXMASS12T='true' or tcr:IS_PERMMAXMASS12T='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="tcr:IS_PERMMAXMASS12T='false' or tcr:IS_PERMMAXMASS12T='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="tcr:IS_PERMMAXMASS12T"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие платы за возмещение вреда автомобильным дорогам ТС массой более 12 тонн</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:PERMMAXMASS12T"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Повторное нарушение движения ТС более 12 тонн без платы за возмещение вреда</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="tcr:IS_PERMMAXMASS12T_REPEATED='true' or tcr:IS_PERMMAXMASS12T_REPEATED='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="tcr:IS_PERMMAXMASS12T_REPEATED='false' or tcr:IS_PERMMAXMASS12T_REPEATED='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="tcr:IS_PERMMAXMASS12T_REPEATED"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:PassCard">
				<div class="title marg-top">Карточка допуска</div>
				<div>
					<xsl:apply-templates select="tcr:PassCard">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Предъявление заполненной товарно-транспортной накладной (CMR)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:VIOLCARGO"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код товара по ТН ВЭД</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:GoodsTNVEDCode"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:DispatchLocation">
				<div class="title marg-top">Место посадки/погрузки</div>
				<div>
					<xsl:apply-templates select="tcr:DispatchLocation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tcr:DestinationLocation">
				<div class="title marg-top">Место высадки/разгрузки</div>
				<div>
					<xsl:apply-templates select="tcr:DestinationLocation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Страна происхождения товара</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:CargoLocation"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Вид перевозки</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:TransportationTypeName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:TransitPermit">
				<div class="title marg-top">Использование разрешения на поездку</div>
				<div>
					<xsl:apply-templates select="tcr:TransitPermit">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие (соответствие) разрешения на регулярную перевозку пассажиров (ОМР)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:PERMREGPASS"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие (соответствие) разрешения на многосторонние перевозки (ЕКМТ)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:PERMEXIST"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:PassTG">
				<div class="title marg-top">Использование cпециального разрешения на перевозку ТГ</div>
				<div>
					<xsl:apply-templates select="tcr:PassTG">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tcr:PassKG">
				<div class="title marg-top">Использование cпециального разрешения на перевозку КГ</div>
				<div>
					<xsl:apply-templates select="tcr:PassKG">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tcr:PassOG">
				<div class="title marg-top">Наличие разрешения на перевозку ОГ</div>
				<div>
					<xsl:apply-templates select="tcr:PassOG">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие списка пассажиров при нерегулярных перевозках</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:PASSNGLIST"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Количество пассажиров</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:PassengerCount"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер учетного талона</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="tcr:AccountCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер опасного груза по ООН</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:DangerCargo"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Полная масса ТС / состава ТС, тонн</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:MassTSFull" mode="translate_number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак транзитной поездки</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="tcr:IsTransit='true' or tcr:IsTransit='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="tcr:IsTransit='false' or tcr:IsTransit='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="tcr:IsTransit"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Грузоподъемность больше 3.5 тонн</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="tcr:IsRoadPayment='true' or tcr:IsRoadPayment='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="tcr:IsRoadPayment='false' or tcr:IsRoadPayment='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="tcr:IsRoadPayment"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Вид поездки</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:ShipmentType"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Вид перевозки пассажиров</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:TripType"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак тяжеловесного груза</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="tcr:IsTG='true' or tcr:IsTG='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="tcr:IsTG='false' or tcr:IsTG='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="tcr:IsTG"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак крупно-габаритного груза</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="tcr:IsKG='true' or tcr:IsKG='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="tcr:IsKG='false' or tcr:IsKG='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="tcr:IsKG"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак опасного груза</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="tcr:IsOG='true' or tcr:IsOG='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="tcr:IsOG='false' or tcr:IsOG='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="tcr:IsOG"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tcr:EmployeeType -->
	<xsl:template match="tcr:DocumentalEmployeeName">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tcr:FIO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ФИО инспектора</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tcr:FIO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tcr:LNP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ЛНП должностного лица таможенного органа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tcr:LNP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tcr:EmployeeType -->
	<xsl:template match="tcr:EmployeeName">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tcr:FIO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ФИО инспектора</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tcr:FIO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tcr:LNP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ЛНП должностного лица таможенного органа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tcr:LNP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tcr:TrailerType -->
	<xsl:template match="tcr:FirstTrailer">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Рег. номер прицепа/полуприцепа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:Number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Страна регистрации прицепа/полуприцепа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:Country"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tcr:InspectionType -->
	<xsl:template match="tcr:Inspection">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор инспекции</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:InspectionID"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата/время инспекции</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date_time" select="tcr:InspectionDate"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор инструментального контроля</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:InstrumentalControlID"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор документального контроля</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:DocumentalControlID"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор листа контроля</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:ViolationControlID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:BelarusControlID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор белорусского контроля</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tcr:BelarusControlID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tcr:KazakhControlID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор казахстанского контроля</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tcr:KazakhControlID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tcr:KyrgyzControlID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор кыргызского контроля</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tcr:KyrgyzControlID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tcr:ArmeniaControlID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор армянского контроля</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tcr:ArmeniaControlID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Решение, принятое по результатам контроля (код)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:DecisionTypeName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:Customs">
				<div class="title marg-top">Таможенный орган, в котором осуществлялся транспортный контроль</div>
				<div>
					<xsl:apply-templates select="tcr:Customs">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tcr:Carrier">
				<div class="title marg-top">Перевозчик</div>
				<div>
					<xsl:apply-templates select="tcr:Carrier">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tcr:CarrierName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование компании-перевозчика</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tcr:CarrierName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата и время окончания транспортного контроля</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date_time" select="tcr:TransportEndDate"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Примечание инспектора транспортного контроля</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:Information"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:InstrumentalControl">
				<div class="title marg-top">Сведения инструментального контроля</div>
				<div>
					<xsl:apply-templates select="tcr:InstrumentalControl">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tcr:DocumentalControl">
				<div class="title marg-top">Сведения документального контроля</div>
				<div>
					<xsl:apply-templates select="tcr:DocumentalControl">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tcr:BelarusControl">
				<div class="title marg-top">Сведения из листа транспортного контроля Республики Беларусь</div>
				<div>
					<xsl:apply-templates select="tcr:BelarusControl">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tcr:KazakhControl">
				<div class="title marg-top">Сведения из листа транспортного контроля Республики Казахстан</div>
				<div>
					<xsl:apply-templates select="tcr:KazakhControl">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tcr:KyrgyzControl">
				<div class="title marg-top">Сведения из листа транспортного контроля Республики Кыргызстан</div>
				<div>
					<xsl:apply-templates select="tcr:KyrgyzControl">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tcr:ArmeniaControl">
				<div class="title marg-top">Сведения из листа транспортного контроля Республики Армения</div>
				<div>
					<xsl:apply-templates select="tcr:ArmeniaControl">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tcr:RoadPayment">
				<div class="title marg-top">Сведения об оплате дорожных сборов</div>
				<div>
					<xsl:apply-templates select="tcr:RoadPayment">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tcr:AccountCode">
				<div class="title marg-top">Учетный талон</div>
				<div>
					<xsl:apply-templates select="tcr:AccountCode">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tcr:InspectionCommonType -->
	<xsl:template match="tcr:InspectionList">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div class="title marg-top" style="background-color: #aaa;">Транспортный контроль/инспекция #<xsl:value-of select="position()"/></div>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="tcr:Inspection">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="tcr:ViolationList">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tcr:InstrumentalControlType -->
	<xsl:template match="tcr:InstrumentalControl">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tcr:InstrumentalEmployeeName">
				<div class="title marg-top">Инспектор, проводивший инструментальный контроль</div>
				<div>
					<xsl:apply-templates select="tcr:InstrumentalEmployeeName">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер листа учета</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:Number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер талона контроля</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:PassNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата и время начала инструментального контроля</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date_time" select="tcr:Date"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:Weight">
				<div class="title marg-top">Весовые параметры ТС</div>
				<div>
					<xsl:apply-templates select="tcr:Weight">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tcr:Size">
				<div class="title marg-top">Габаритные параметры ТС</div>
				<div>
					<xsl:apply-templates select="tcr:Size">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие пневмоподвески</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="tcr:Pneumo='true' or tcr:Pneumo='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="tcr:Pneumo='false' or tcr:Pneumo='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="tcr:Pneumo"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Шифр поездки</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:Course"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:Auto">
				<div class="title marg-top">Регистрационные данные ТС</div>
				<div>
					<xsl:apply-templates select="tcr:Auto">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tcr:FirstTrailer">
				<div class="title marg-top">Рег. данные 1 прицепа</div>
				<div>
					<xsl:apply-templates select="tcr:FirstTrailer">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tcr:SecondTrailer">
				<div class="title marg-top">Рег. данные 2 прицепа</div>
				<div>
					<xsl:apply-templates select="tcr:SecondTrailer">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие отличительного знака страны регистрации ТС</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:VIOLNUMB"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Соответствие отличительного знака страны регистрации ТС</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:FIDELNUMB"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие отличительного знака страны регистрации прицепа/полуприцепа 1</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:VIOLNUMBTRAIL1"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Соответствие отл. знака страны регистрации прицепа/полуприцепа 1 установленным требованиям</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:FIDELNUMBTRAIL1"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие отличительного знака страны регистрации прицепа/полуприцепа 2</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:VIOLNUMBTRAIL2"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Соответствие отл. знака страны регистрации прицепа/полуприцепа 2 установленным требованиям</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:FIDELNUMBTRAIL2"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:PassWeight">
				<div class="title marg-top">МСВТС</div>
				<div>
					<xsl:apply-templates select="tcr:PassWeight">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tcr:EmployeeType -->
	<xsl:template match="tcr:InstrumentalEmployeeName">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tcr:FIO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ФИО инспектора</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tcr:FIO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tcr:LNP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ЛНП должностного лица таможенного органа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tcr:LNP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tcr:KazakhControlType -->
	<xsl:template match="tcr:KazakhControl">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Вид перевозки (поездки) через Республику Казахстан</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:KazakhTransportationTypeName"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак тяжеловесного груза</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="tcr:IsTG='true' or tcr:IsTG='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="tcr:IsTG='false' or tcr:IsTG='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="tcr:IsTG"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак крупно-габаритного груза</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="tcr:IsKG='true' or tcr:IsKG='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="tcr:IsKG='false' or tcr:IsKG='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="tcr:IsKG"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие разрешения на поездку (Казахстан)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:TRANSITPERMIT_KZ"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:TransitPermit">
				<div class="title marg-top">Использование разрешения на поездку</div>
				<div>
					<xsl:apply-templates select="tcr:TransitPermit">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер учетного талона</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="tcr:AccountCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие документа об оплате дорожных сборов (Казахстан)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:VIOLROADPMT_KZ"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">№ квитанции об оплате дорожных сборов</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:RoadCheckNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата оплаты дорожных сборов</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date" select="tcr:RoadCheckDate"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сумма дорожных сборов</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:RoadCheckSum" mode="translate_number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие документа об оплате штрафа (Казахстан)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:VIOLPENALTYPMT_KZ"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">№ квитанции об оплате штрафа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:PenaltyCheckNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата оплаты штрафа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date" select="tcr:PenaltyCheckDate"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сумма штрафа, тенге</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:PenaltyCheckSum" mode="translate_number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">№ постановления</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:ResolutionNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата постановления</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date" select="tcr:ResolutionDate"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:PassTG">
				<div class="title marg-top">Наличие разрешения на перевозку ТГ (Казахстан)</div>
				<div>
					<xsl:apply-templates select="tcr:PassTG">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Соответствие нагрузок на оси указанным в разрешении (Казахстан)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:PINTSTG_KZ"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Соответствие общей полной массы разрешению (Казахстан)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:MASSTSTG_KZ"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:PassKG">
				<div class="title marg-top">Наличие разрешения на перевозку КГ (Казахстан)</div>
				<div>
					<xsl:apply-templates select="tcr:PassKG">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Соответствие габаритов ТС указанным в разрешении (Казахстан)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:SIZETSKG_KZ"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие допуска ТС к МАП (Казахстан)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:MAPPERMTS_KZ"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tcr:KyrgyzControlType -->
	<xsl:template match="tcr:KyrgyzControl">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Вид перевозки (поездки) через Республику Кыргызстан</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:KyrgyzTransportationTypeName"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак тяжеловесного груза</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="tcr:IsTG='true' or tcr:IsTG='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="tcr:IsTG='false' or tcr:IsTG='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="tcr:IsTG"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак крупно-габаритного груза</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="tcr:IsKG='true' or tcr:IsKG='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="tcr:IsKG='false' or tcr:IsKG='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="tcr:IsKG"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак опасного груза</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="tcr:IsOG='true' or tcr:IsOG='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="tcr:IsOG='false' or tcr:IsOG='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="tcr:IsOG"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие разрешения на поездку (Кыргызстан)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:TRANSITPERMIT_KG"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:TransitPermit">
				<div class="title marg-top">Использование разрешения на поездку по территории Республики Кыргызстан</div>
				<div>
					<xsl:apply-templates select="tcr:TransitPermit">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер учетного талона</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="tcr:AccountCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие документа об оплате дорожных сборов (Кыргызстан)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:VIOLROADPMT_KG"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">№ квитанции об оплате дорожных сборов</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:RoadCheckNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата оплаты дорожных сборов</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date" select="tcr:RoadCheckDate"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сумма дорожных сборов</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:RoadCheckSum" mode="translate_number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие документа об оплате штрафа (Кыргызстан)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:VIOLPENALTYPMT_KG"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">№ квитанции об оплате штрафа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:PenaltyCheckNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата оплаты штрафа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date" select="tcr:PenaltyCheckDate"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сумма штрафа, сом</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:PenaltyCheckSum" mode="translate_number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">№ постановления</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:ResolutionNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата постановления</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date" select="tcr:ResolutionDate"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:PassTG">
				<div class="title marg-top">Разрешение на перевозку ТГ</div>
				<div>
					<xsl:apply-templates select="tcr:PassTG">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Соответствие нагрузок на оси указанным в разрешении (Кыргызстан)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:PINTSTG_KG"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Соответствие общей полной массы разрешению (Кыргызстан)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:MASSTSTG_KG"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:PassKG">
				<div class="title marg-top">Разрешение на перевозку КГ</div>
				<div>
					<xsl:apply-templates select="tcr:PassKG">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Соответствие габаритов ТС указанным в разрешении (Кыргызстан)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:SIZETSKG_KG"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:PassOG">
				<div class="title marg-top">Разрешение на перевозку ОГ</div>
				<div>
					<xsl:apply-templates select="tcr:PassOG">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие допуска ТС к МАП (Кыргызстан)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:MAPPERMTS_KG"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tcr:TCPassCardType -->
	<xsl:template match="tcr:PassCard">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие карточки допуска</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:ControlStatusName"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер бланка карточки допуска</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:Number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата окончания срока действия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date" select="tcr:Duration"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер удостоверения допуска</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:CertificateNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Статус карточки допуска</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:LicenceStatusName"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tcr:UsingPassTypeKG -->
	<xsl:template match="tcr:PassKG">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие резрешения на перевозку КГ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:ControlStatusName"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие резрешения на перевозку КГ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:Number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Соблюдение маршрута движения при перевозке КГ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:KGWAY"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Габариты ТС соответствуют допустимым</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:IS_EXCDIMKG"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Превышение допустимых габаритов ТС, см</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:EXCDIMKG" mode="translate_number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Габариты ТС соответствуют разрешению</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:IS_PERMEXCDIMKG"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Превышение разрешенных габаритов ТС, см</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:PERMEXCDIMKG" mode="translate_number"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон с дублирующимся match закомментирован -->
	<!--
<xsl:template match="tcr:PassKG">
<xsl:param name="wdth" select="0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><xsl:variable name="w" select="$wdth - 5" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"><table><tr><td class="annot graphMain" style="width:50%">Наличие документа</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:ControlStatusName" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Номер документа</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:Number" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table></div></xsl:template>
-->
	<!-- Шаблон для типа tcr:UsingPassTypeOG -->
	<xsl:template match="tcr:PassOG">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие резрешения на перевозку ОГ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:ControlStatusName"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер резрешения на перевозку ОГ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:Number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Соблюдение маршрута движения при перевозке ОГ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:OGWAY"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие у водителя свидетельства – ДОПОГ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:DRVDOPOG"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие свидетельства о допуске ТС к перевозке ОГ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:TSPASSOG"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие аварийной карточки системы информации об опасности</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:DANGERCARD"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон с дублирующимся match закомментирован -->
	<!--
<xsl:template match="tcr:PassOG">
<xsl:param name="wdth" select="0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><xsl:variable name="w" select="$wdth - 5" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"><table><tr><td class="annot graphMain" style="width:50%">Наличие документа</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:ControlStatusName" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Номер документа</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:Number" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table></div></xsl:template>
-->
	<!-- Шаблон для типа tcr:UsingPassType -->
	<xsl:template match="tcr:PassTG">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:ControlStatusName"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:Number"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон с дублирующимся match закомментирован -->
	<!--
<xsl:template match="tcr:PassTG">
<xsl:param name="wdth" select="0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><xsl:variable name="w" select="$wdth - 5" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"><table><tr><td class="annot graphMain" style="width:50%">Наличие резрешения на перевозку ТГ</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:ControlStatusName" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Номер резрешения на перевозку ТГ</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:Number" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Наличие резрешения на перевозку ТГ</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:PERMWAY" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Масса ТС соответствует допустимой</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:IS_EXCMASSTG" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Превышение допустимой массы ТС, %</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:EXCMASSTG" mode="translate_number" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Нагрузки на оси соответствуют допустимым</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:IS_EXCPINTG" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Превышение допустимой нагрузки на оси (сумму осей), %</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:EXCPINTG" mode="translate_number" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Масса ТС соответствует разрешению</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:IS_PERMEXCMASSTG" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Превышение разрешенной массы ТС, %</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:PERMEXCMASSTG" mode="translate_number" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Нагрузки на оси соответствуют разрешению</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:IS_PERMEXCPINTG" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Превышение разрешенной нагрузки на оси (сумму осей), %</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:PERMEXCPINTG" mode="translate_number" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table></div></xsl:template>
-->
	<!-- Шаблон для типа tcr:UsingPassType -->
	<xsl:template match="tcr:PassWeight">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:ControlStatusName"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:Number"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tcr:RoadPaymentType -->
	<xsl:template match="tcr:RoadPayment">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор записи в реестре транспортного контроля ФТС</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:InspectionID"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Регистрационный номер ТС</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:AutoNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Страна регистрации ТС</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:RegionName"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Марка ТС</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:AutoTypeName"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Плательщик</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:Payer"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Продолжительность пребывания на территории РФ, дней</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:Duration"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата въезда на территорию РФ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date" select="tcr:EntryDate"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Размер уплаченного сбора, рублей</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:Summa" mode="translate_number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата платежа из платежного поручения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date" select="tcr:PayDate"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер платежного поручения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:ReceiptNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата начала оплаченного периода</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date" select="tcr:BeginPayDate"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата окончания оплаченного периода</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date" select="tcr:EndPayDate"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата внесения сведений об оплате в программный комплекс ФТС</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date" select="tcr:CreateDate"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код поста ФТС, на котором осуществлялся транспортный контроль</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:CustomsCode"/>
					</td>
				</tr>
			</table>
			<xsl:if test="tcr:EmployeeName">
				<div class="title marg-top">ФИО инспектора, внесшего данные</div>
				<div>
					<xsl:apply-templates select="tcr:EmployeeName">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tcr:TrailerType -->
	<xsl:template match="tcr:SecondTrailer">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Рег. номер прицепа/полуприцепа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:Number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Страна регистрации прицепа/полуприцепа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:Country"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tcr:SizeType -->
	<xsl:template match="tcr:Size">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tcr:Height">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Высота ТС, метров</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tcr:Height" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tcr:Width">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Ширина ТС, метров</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tcr:Width" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tcr:Length">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Длина ТС, метров</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tcr:Length" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tcr:UsingTransitPermitKyrgyzType -->
	<xsl:template match="tcr:TransitPermit">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наличие разрешения на поездку</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:ControlStatusName"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Вид разрешения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:TransitPermitTypeName"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер разрешения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="tcr:Number"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон с дублирующимся match закомментирован -->
	<!--
<xsl:template match="tcr:TransitPermit">
<xsl:param name="wdth" select="0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><xsl:variable name="w" select="$wdth - 5" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"><table><tr><td class="annot graphMain" style="width:50%">Наличие разрешения на поездку</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:ControlStatusName" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Вид разрешения</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:TransitPermitTypeName" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Номер разрешения</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:Number" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Осуществление международных автомобильных перевозок с заполненным разрешением</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:PERMBLANK" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Порядок заполнения разрешения соответствует установленным правилам</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:PERMESTREQ" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Осуществление международной авт. перевозки с/на территорию третьего гос-ва с заполненным разрешением</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:PERM3RDCNTBLANK" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Порядок заполнения разрешения с/на территорию третьего гос-ва соответствует установленным правилам</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:PERM3RDCNTRESTREQ" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Осуществление международных авт. перевозок с разрешением, соответствующим виду перевозки</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:PERMTRANSPTYPE" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Наличие отметки в разрешении/специальном разрешении о въезде/выезде</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:PERMMARK" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Наличие бортового журнала к лицензии ЕКМТ</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:JUREKMT" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Бортовой журнал оформлен на имя перевозчика, указанного в разрешении ЕКМТ</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:LOGCOMPANYEKMT" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Номер бортового журнала соответствует номеру разрешения ЕКМТ</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:NUMLOGEKMT" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Бортовой журнал оформлен в соответствии с требованиями ЕКМТ</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:REQLOGEKMT" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Наличие сертификата соответствия тех. нормам по выхлопным газам и шуму</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:CERTGASNOISE" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Наличие сертификата соответствия требованиям безопасности тягача и прицепа/полуприцепа</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:CERTSECTRAILER" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Наличие сертификата пригодности к эксплуатации для тягача и прицепа/полуприцепа</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:CERTUSETRAILER" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Соответствие ТС экологическому стандарту ЕКМТ</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:PERMLOWCATEKMT" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Транспортное средство выполнило не более 3 груженных рейсов без заезда в страну регистрации</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:CARGOTRIP3_EKMT" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table></div></xsl:template>
-->
	<!-- Шаблон с дублирующимся match закомментирован -->
	<!--
<xsl:template match="tcr:TransitPermit">
<xsl:param name="wdth" select="0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><xsl:variable name="w" select="$wdth - 5" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"><table><tr><td class="annot graphMain" style="width:50%">Наличие разрешения на поездку</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:ControlStatusName" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Вид разрешения</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:TransitPermitTypeName" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Номер разрешения</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:Number" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table></div></xsl:template>
-->
	<!-- Шаблон с дублирующимся match закомментирован -->
	<!--
<xsl:template match="tcr:TransitPermit">
<xsl:param name="wdth" select="0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><xsl:variable name="w" select="$wdth - 5" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"><table><tr><td class="annot graphMain" style="width:50%">Наличие разрешения на поездку</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:ControlStatusName" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Вид разрешения</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:TransitPermitTypeName" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Номер разрешения</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:Number" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table></div></xsl:template>
-->
	<!-- Шаблон с дублирующимся match закомментирован -->
	<!--
<xsl:template match="tcr:TransitPermit">
<xsl:param name="wdth" select="0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><xsl:variable name="w" select="$wdth - 5" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"><table><tr><td class="annot graphMain" style="width:50%">Наличие разрешения на поездку</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:ControlStatusName" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Вид разрешения</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:TransitPermitTypeName" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Серия разрешения</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:PermitSeries" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Номер разрешения</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:Number" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><table><tr><td class="annot graphMain" style="width:50%">Соответствие характеристик ТС требованиям разрешения (Беларусь)</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="tcr:VIOLTRPERM_BY" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table></div></xsl:template>
-->
	<!-- Шаблон для типа tcr:WeightType -->
	<xsl:template match="tcr:Weight">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tcr:Pin">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Список нагрузок на каждую ось, тонн</td>
						<td class="value graphMain" style="width:50%">
							<xsl:for-each select="tcr:Pin">
								<xsl:if test="position()!=1">, </xsl:if>
								<xsl:apply-templates select="." mode="translate_number"/>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tcr:Total">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Суммарная нагрузка на оси ТС, тонн</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tcr:Total" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tcr:PinCount">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Количество осей ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tcr:PinCount"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tcr:Distance">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Список расстояний между осями</td>
						<td class="value graphMain" style="width:50%">
							<xsl:for-each select="tcr:Distance">
								<xsl:if test="position()!=1">, </xsl:if>
								<xsl:apply-templates select="." mode="translate_number"/>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tcr:Cargo">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вес груза брутто, тонн</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tcr:Cargo" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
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
	<xsl:template name="russian_date_time">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,6,2)"/>
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,1,4)"/>
				<xsl:text> </xsl:text>
				<xsl:value-of select="substring($dateIn, 12, 8)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="//*[local-name()='TransControlRequest']//*" priority="-1">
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
</xsl:stylesheet>
