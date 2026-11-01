<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:rstk="urn:customs.ru:Information:SQDocuments:ResultTK:5.24.0" xmlns:sq_clt="urn:customs.ru:Information:SQDocuments:SQCommonLeafTypesCust:5.0.10" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<!-- Шаблон для типа ResultTKType -->
	<xsl:template match="rstk:ResultTK">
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
					<xsl:if test="rstk:RequestID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Идентификатор пакета данных</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="rstk:RequestID"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rstk:Inspection">
						<div class="title marg-top">Данные транспортного контроля/инспекции</div>
						<!--table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Идентификатор инспекции/транспортного контроля</td>
									<td class="graphMain bordered">Дата/время инспекции</td>
									<td class="graphMain bordered">Идентификатор инструментального контроля</td>
									<td class="graphMain bordered">Идентификатор документального контроля</td>
									<td class="graphMain bordered">Идентификатор листа контроля</td>
									<td class="graphMain bordered">Идентификатор белорусского контроля</td>
									<td class="graphMain bordered">Идентификатор казахстанского контроля</td>
									<td class="graphMain bordered">Решение, принятое по результатам контроля</td>
									<td class="graphMain bordered">Дата/время окончания транспортного контроля</td>
									<td class="graphMain bordered">Примечание инспектора транспортного контроля</td>
									<td class="graphMain bordered">Признак инструментального контроля</td>
									<td class="graphMain bordered">Признак визуального контроля</td>
									<td class="graphMain bordered">Признак документального контроля</td>
									<td class="graphMain bordered">Выявленные в контроле нарушения</td>
									<td class="graphMain bordered">Пост (пункт пропуска), где осуществлялся транспортный контроль</td>
									<td class="graphMain bordered">Сведения из инструментального контроля</td>
									<td class="graphMain bordered">Сведения из визуального контроля</td>
									<td class="graphMain bordered">Сведения из документального контроля</td>
									<td class="graphMain bordered">Сведения из листа транспортного контроля Республики Беларусь</td>
									<td class="graphMain bordered">Сведения из листа транспортного контроля Республики Казахстан</td>
									<td class="graphMain bordered">Сведения из уведомления</td>
									<td class="graphMain bordered">Учетный талон</td>
									<td class="graphMain bordered">Сведения об оплате штрафа с ПК</td>
								</tr>
								<xsl:for-each select="rstk:Inspection"-->
									<xsl:apply-templates select="rstk:Inspection">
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
	<!-- Шаблон для типа rstk:AccountCodeType -->
	<xsl:template match="rstk:AccountCode">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="rstk:AccountCodeID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор учетного талона</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:AccountCodeID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер учетного талона</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rstk:AccountCodeNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата/время выдачи учетного талона</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rstk:AccountCodeCreateDate"/>
					</td>
				</tr>
			</table>
			<xsl:if test="rstk:InspectionID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор листа учета (связь с документом "Сведения из транспортного контроля")</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:InspectionID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Примечание</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rstk:Information"/>
					</td>
				</tr>
			</table>
			<xsl:if test="rstk:Driver">
				<div class="title marg-top">Водитель</div>
				<div>
					<xsl:apply-templates select="rstk:Driver">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:AccountCodeEmployee">
				<div class="title marg-top">Инспектор, выдавший Учетный талон</div>
				<div>
					<xsl:apply-templates select="rstk:AccountCodeEmployee">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:PersonBaseType -->
	<xsl:template match="rstk:AccountCodeEmployee">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Фамилия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:PersonSurname"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Имя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:PersonName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:PersonMiddleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PersonMiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PersonPost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Должность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PersonPost"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:AutoType -->
	<xsl:template match="rstk:Auto">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:VIN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер шасси (VIN)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:VIN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:TransportKindCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код типа транспортного средства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:TransportKindCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:TransportMarkCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код марки транспортного средства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:TransportMarkCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:TransportIdentifier">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор. Номер транспортного средства, наименование судна, номер авиарейса, номер поезда, номер железнодорожного вагона (платформ, цистерн и т.п.)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:TransportIdentifier"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:TransportMeansNationalityCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Буквенный код страны принадлежности транспортного средства по классификатору стран мира</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:TransportMeansNationalityCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:ActiveTransportIdentifier">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор активного транспортного средства для прицепов, полуприцепов и др. (Резерв)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:ActiveTransportIdentifier"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:TransportRegNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер свидетельства о регистрации транспортного средства для РБ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:TransportRegNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:TransportMarkName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Марка ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:TransportMarkName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:BodyTypeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Тип ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:BodyTypeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:BankRequisType -->
	<xsl:template match="rstk:BankRequis">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование банка</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rstk:BankName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="rstk:BIC">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">БИК</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:BIC"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:CorrespAccount">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер корреспондентского счета (субсчета)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:CorrespAccount"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:BankPlace">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Местонахождение банка</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:BankPlace"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:PersonalAccount">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Лицевой счет клиента</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:PersonalAccount"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:RBKZControlType -->
	<xsl:template match="rstk:BelarusControl">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="rstk:IsTG">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак тяжеловесного груза</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="rstk:IsTG='true' or rstk:IsTG='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="rstk:IsTG='false' or rstk:IsTG='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="rstk:IsTG"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:IsKG">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак крупно-габаритного груза</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="rstk:IsKG='true' or rstk:IsKG='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="rstk:IsKG='false' or rstk:IsKG='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="rstk:IsKG"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:IsOG">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак опасного груза</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="rstk:IsOG='true' or rstk:IsOG='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="rstk:IsOG='false' or rstk:IsOG='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="rstk:IsOG"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:AccountCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер учетного талона</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:AccountCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:PermitSeries">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Серия разрешения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="rstk:PermitSeries='FREE'">
									<xsl:text>Б(бесплатный)</xsl:text>
								</xsl:when>
								<xsl:when test="rstk:PermitSeries='PAID'">
									<xsl:text>П(платный))</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="rstk:PermitSeries"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:Currency">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Валюта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:Currency"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:TransitPermit">
				<div class="title marg-top">Наличие разрешения на поездку</div>
				<div>
					<xsl:apply-templates select="rstk:TransitPermit">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:RoadCheck">
				<div class="title marg-top">Квитанция об оплате дорожных сборов</div>
				<div>
					<xsl:apply-templates select="rstk:RoadCheck">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:PenaltyCheck">
				<div class="title marg-top">Квитанция об оплате штрафа</div>
				<div>
					<xsl:apply-templates select="rstk:PenaltyCheck">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:Resolution">
				<div class="title marg-top">Постановление</div>
				<div>
					<xsl:apply-templates select="rstk:Resolution">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<div class="title marg-top">Наличие разрешений/документов об оплате/соответствие параметрам, указанным в разрешении</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Описание требования/условия</td>
						<td class="graphMain bordered">Наименование нарушения</td>
						<td class="graphMain bordered">Статус проверки/наличия нарушения</td>
						<td class="graphMain bordered">Номер уведомления</td>
						<td class="graphMain bordered">Дата устранения замечания</td>
					</tr>
					<xsl:for-each select="rstk:Suitability">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
			<xsl:if test="rstk:PassTG">
				<div class="title marg-top">Наличие разрешения на перевозку ТГ</div>
				<div>
					<xsl:apply-templates select="rstk:PassTG">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:PassKG">
				<div class="title marg-top">Наличие разрешения на перевозку КГ</div>
				<div>
					<xsl:apply-templates select="rstk:PassKG">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:PassOG">
				<div class="title marg-top">Наличие разрешения на перевозку ОГ</div>
				<div>
					<xsl:apply-templates select="rstk:PassOG">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:SubjectDetailsType -->
	<xsl:template match="rstk:Carrier">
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
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="rstk:Certificate">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:PrDocumentName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:CheckPointType -->
	<xsl:template match="rstk:CheckPoint">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код поста (пункта пропуска)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rstk:CheckPointCode"/>
					</td>
				</tr>
			</table>
			<xsl:if test="rstk:CheckPointName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование поста (пункта пропуска)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:CheckPointName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:CountryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:CountryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:SubjectDetailsType -->
	<xsl:template match="rstk:Consignee">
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
	<!-- Шаблон для типа RUScat_ru:SubjectDetailsType -->
	<xsl:template match="rstk:Consignor">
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
	<!-- Шаблон для типа cat_ru:CUCustomsType -->
	<xsl:template match="rstk:Customs">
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
			<xsl:if test="cat_ru:CustomsCountryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код государства - члена Евразийского экономического союза. Трехзначный цифровой код</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:CustomsCountryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:CustomsPersonType -->
	<xsl:template match="rstk:CustomsPerson">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ФИО должностного лица таможенного органа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:PersonName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:LNP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ЛНП должностного лица таможенного органа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:LNP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:CountryRegionType -->
	<xsl:template match="rstk:DestinationLocation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="rstk:CountryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:CountryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:RegionCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код региона</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:RegionCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:PlaceName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование пункта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:PlaceName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:CountryRegionType -->
	<xsl:template match="rstk:DispatchLocation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="rstk:CountryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:CountryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:RegionCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код региона</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:RegionCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:PlaceName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование пункта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:PlaceName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:DocumentalControlType -->
	<xsl:template match="rstk:DocumentalControl">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="rstk:NotificationNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер уведомления</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:NotificationNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:NotificationDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата уведомления</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates mode="russian_date" select="rstk:NotificationDate"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:TransportationTypeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вид перевозки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:TransportationTypeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:CargoLocation">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Страна происхождения товара</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:CargoLocation"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:AccountCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер учетного талона</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="rstk:AccountCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата/время начала документального контроля</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date_time" select="rstk:StartDateTime"/>
					</td>
				</tr>
			</table>
			<xsl:if test="rstk:NumberUNO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер/код опасного груза по ООН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:NumberUNO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:MassTSFull">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Полная масса ТС / состава ТС, тонн</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:MassTSFull" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:IsRoadPayment">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Грузоподъемность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="rstk:IsRoadPayment='1'">
									<xsl:text>больше 3,5 тонн</xsl:text>
								</xsl:when>
								<xsl:when test="rstk:IsRoadPayment='0'">
									<xsl:text>меньше 3,5 тонн</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="rstk:IsRoadPayment"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:DangerClass">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Класс опасного груза</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:DangerClass"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:IsRoadPayed">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак наличия оплаты дорожного сбора</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="rstk:IsRoadPayed='true' or rstk:IsRoadPayed='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="rstk:IsRoadPayed='false' or rstk:IsRoadPayed='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="rstk:IsRoadPayed"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:DocumentalEmployee">
				<div class="title marg-top">Инспектор, проводивший инструментальный контроль</div>
				<div>
					<xsl:apply-templates select="rstk:DocumentalEmployee">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Водитель</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rstk:FirstDriver"/>
					</td>
				</tr>
			</table>
			<div class="title marg-top">Сведения о соответствии/выполнении требованию/условия</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Описание требования/условия</td>
						<td class="graphMain bordered">Наименование нарушения</td>
						<td class="graphMain bordered">Статус проверки/наличия нарушения</td>
						<td class="graphMain bordered">Номер уведомления</td>
						<td class="graphMain bordered">Дата устранения замечания</td>
					</tr>
					<xsl:for-each select="rstk:Requirement">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
			<xsl:if test="rstk:Carrier">
				<div class="title marg-top">Перевозчик</div>
				<div>
					<xsl:apply-templates select="rstk:Carrier">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:CarrierName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование перевозчика</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:CarrierName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:Consignor">
				<div class="title marg-top">Отправитель</div>
				<div>
					<xsl:apply-templates select="rstk:Consignor">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:ConsignorName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование отправителя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:ConsignorName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:Consignee">
				<div class="title marg-top">Получатель</div>
				<div>
					<xsl:apply-templates select="rstk:Consignee">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:ConsigneeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование получателя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:ConsigneeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:PassTG">
				<div class="title marg-top">Наличие разрешения на перевозку ТГ</div>
				<div>
					<xsl:apply-templates select="rstk:PassTG">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:PassKG">
				<div class="title marg-top">Наличие разрешения на перевозку КГ</div>
				<div>
					<xsl:apply-templates select="rstk:PassKG">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:PassOG">
				<div class="title marg-top">Наличие разрешения на перевозку ОГ</div>
				<div>
					<xsl:apply-templates select="rstk:PassOG">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:PassSPS">
				<div class="title marg-top">Наличие разрешения на перевозку СПС</div>
				<div>
					<xsl:apply-templates select="rstk:PassSPS">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:PassCard">
				<div class="title marg-top">Карточка допуска</div>
				<div>
					<xsl:apply-templates select="rstk:PassCard">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:LicenceCard">
				<div class="title marg-top">Лицензионная карточка</div>
				<div>
					<xsl:apply-templates select="rstk:LicenceCard">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:TransitPermit">
				<div class="title marg-top">Использование разрешения на поездку</div>
				<div>
					<xsl:apply-templates select="rstk:TransitPermit">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:DispatchLocation">
				<div class="title marg-top">Место отправления</div>
				<div>
					<xsl:apply-templates select="rstk:DispatchLocation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:DestinationLocation">
				<div class="title marg-top">Место назначения</div>
				<div>
					<xsl:apply-templates select="rstk:DestinationLocation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:TahogData">
				<div class="title marg-top">Данные цифрового тахографа</div>
				<div>
					<xsl:apply-templates select="rstk:TahogData">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:CustomsPersonType -->
	<xsl:template match="rstk:DocumentalEmployee">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ФИО должностного лица таможенного органа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:PersonName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:LNP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ЛНП должностного лица таможенного органа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:LNP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:PersonBaseType -->
	<xsl:template match="rstk:Driver">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Фамилия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:PersonSurname"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Имя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:PersonName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:PersonMiddleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PersonMiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PersonPost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Должность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PersonPost"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:TransportType -->
	<xsl:template match="rstk:FirstTrailer">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Регистрационный номер прицепа/полуприцепа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rstk:Number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Страна регистрации прицепа/полуприцепа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rstk:Country"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:InspectionType -->
	<xsl:template match="rstk:Inspection">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div class="title marg-top" style="background-color:#aaa;"><xsl:value-of select="position()"/></div>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
		
		<table>
			<tr>
				<td class="annot graphMain" style="width:50%">Идентификатор инспекции/транспортного контроля</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="rstk:InspectionID"/>
				</td>
			</tr>
		</table>
		
		<table>
			<tr>
				<td class="annot graphMain" style="width:50%">Дата/время инспекции</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates mode="russian_date_time" select="rstk:InspectionDateTime"/>
				</td>
			</tr>
		</table>
		
		<table>
			<tr>
				<td class="annot graphMain" style="width:50%">Идентификатор инструментального контроля</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="rstk:InstrumentalControlID"/>
				</td>
			</tr>
		</table>
		
		<table>
			<tr>
				<td class="annot graphMain" style="width:50%">Идентификатор документального контроля</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="rstk:DocumentalControlID"/>
				</td>
			</tr>
		</table>
		
		<table>
			<tr>
				<td class="annot graphMain" style="width:50%">Идентификатор листа контроля</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="rstk:ViolationControlID"/>
				</td>
			</tr>
		</table>
		
		<xsl:if test="rstk:BelarusControlID">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор белорусского контроля</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rstk:BelarusControlID"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		
		<xsl:if test="rstk:KazakhControlID">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор казахстанского контроля</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rstk:KazakhControlID"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		
		<table>
			<tr>
				<td class="annot graphMain" style="width:50%">Решение, принятое по результатам контроля</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="rstk:DecisionName"/>
				</td>
			</tr>
		</table>

		<table>
			<tr>
				<td class="annot graphMain" style="width:50%">Дата/время окончания транспортного контроля</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates mode="russian_date_time" select="rstk:EndDateTime"/>
				</td>
			</tr>
		</table>		
		
		<xsl:if test="rstk:Information">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Примечание инспектора транспортного контроля</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rstk:Information"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		
		<table>
			<tr>
				<td class="annot graphMain" style="width:50%">Признак инструментального контроля</td>
				<td class="value graphMain" style="width:50%">
					<xsl:choose>
						<xsl:when test="rstk:IsInstrumental='true' or rstk:IsInstrumental='1'">
							<xsl:text>ДА</xsl:text>
						</xsl:when>
						<xsl:when test="rstk:IsInstrumental='false' or rstk:IsInstrumental='0'">
							<xsl:text>НЕТ</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="rstk:IsInstrumental"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
			</tr>
		</table>
		
		<xsl:if test="rstk:IsVisual">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак визуального контроля</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="rstk:IsVisual='true' or rstk:IsVisual='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="rstk:IsVisual='false' or rstk:IsVisual='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="rstk:IsVisual"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
		</xsl:if>
		
		<table>
			<tr>
				<td class="annot graphMain" style="width:50%">Признак документального контроля</td>
				<td class="value graphMain" style="width:50%">
					<xsl:choose>
						<xsl:when test="rstk:IsDocumental='true' or rstk:IsDocumental='1'">
							<xsl:text>ДА</xsl:text>
						</xsl:when>
						<xsl:when test="rstk:IsDocumental='false' or rstk:IsDocumental='0'">
							<xsl:text>НЕТ</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="rstk:IsDocumental"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
			</tr>
		</table>
		
		<xsl:if test="rstk:Violation">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Выявленные в контроле нарушения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:for-each select="rstk:Violation">
							<xsl:if test="position()!=1">
								<br/>
							</xsl:if>
							<xsl:apply-templates select="."/>
						</xsl:for-each>
					</td>
				</tr>
			</table>
		</xsl:if>
		
		<div class="title marg-top">Пост, где осуществлялся транспортный контроль</div>
		<xsl:apply-templates select="rstk:CheckPoint">
			<xsl:with-param name="wdth" select="$w"/>
		</xsl:apply-templates>
		
		<xsl:if test="rstk:InstrumentalControl">
			<div class="title marg-top">Сведения из инструментального контроля</div>
			<xsl:apply-templates select="rstk:InstrumentalControl">
				<xsl:with-param name="wdth" select="$w"/>
			</xsl:apply-templates>
		</xsl:if>
		
		<xsl:if test="rstk:VisualControl">
			<div class="title marg-top">Сведения из визуального контроля</div>
			<xsl:apply-templates select="rstk:VisualControl">
				<xsl:with-param name="wdth" select="$w"/>
			</xsl:apply-templates>
		</xsl:if>
		
		<div class="title marg-top">Сведения из документального контроля</div>
		<xsl:apply-templates select="rstk:DocumentalControl">
			<xsl:with-param name="wdth" select="$w"/>
		</xsl:apply-templates>
		
		<xsl:if test="rstk:BelarusControl">
			<div class="title marg-top">Сведения из листа транспортного контроля Республики Беларусь</div>
			<xsl:apply-templates select="rstk:BelarusControl">
				<xsl:with-param name="wdth" select="$w"/>
			</xsl:apply-templates>
		</xsl:if>
		
		<xsl:if test="rstk:KazakhControl">
			<div class="title marg-top">Сведения из листа транспортного контроля Республики Казахстан</div>
			<xsl:apply-templates select="rstk:KazakhControl">
				<xsl:with-param name="wdth" select="$w"/>
			</xsl:apply-templates>
		</xsl:if>
		
		<xsl:if test="rstk:NotifDocument">
			<div class="title marg-top">Сведения из уведомления</div>
			<xsl:apply-templates select="rstk:NotifDocument">
				<xsl:with-param name="wdth" select="$w"/>
			</xsl:apply-templates>
		</xsl:if>
		
		<xsl:if test="rstk:AccountCode">
			<div class="title marg-top">Учетный талон</div>
			<xsl:apply-templates select="rstk:AccountCode">
				<xsl:with-param name="wdth" select="$w"/>
			</xsl:apply-templates>
		</xsl:if>
		
		<xsl:if test="rstk:PostPenalty">
			<div class="title marg-top">Сведения об оплате штрафа с ПК</div>
			<xsl:apply-templates select="rstk:PostPenalty">
				<xsl:with-param name="wdth" select="$w"/>
			</xsl:apply-templates>
		</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:InstrumentalControlType -->
	<xsl:template match="rstk:InstrumentalControl">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер листа учета</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rstk:Number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата/время начала инструментального контроля</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date_time" select="rstk:DateTime"/>
					</td>
				</tr>
			</table>
			<xsl:if test="rstk:PassNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер талона контроля</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:PassNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:Course">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Шифр поездки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:Course"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:InstrumentalEmployee">
				<div class="title marg-top">Инспектор, проводивший инструментальный контроль</div>
				<div>
					<xsl:apply-templates select="rstk:InstrumentalEmployee">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:Weight">
				<div class="title marg-top">Весовые параметры ТС</div>
				<div>
					<xsl:apply-templates select="rstk:Weight">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:Size">
				<div class="title marg-top">Габаритные параметры ТС</div>
				<div>
					<xsl:apply-templates select="rstk:Size">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:Auto">
				<div class="title marg-top">Регистрационные данные ТС</div>
				<div>
					<xsl:apply-templates select="rstk:Auto">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<div class="title marg-top">Соответствие дымности (токсичности)/уровню шумности</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Описание требования/условия</td>
						<td class="graphMain bordered">Наименование нарушения</td>
						<td class="graphMain bordered">Статус проверки/наличия нарушения</td>
						<td class="graphMain bordered">Номер уведомления</td>
						<td class="graphMain bordered">Дата устранения замечания</td>
					</tr>
					<xsl:for-each select="rstk:ViolSmokeNoise">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
			<xsl:if test="rstk:PassWeight">
				<div class="title marg-top">МСВТС</div>
				<div>
					<xsl:apply-templates select="rstk:PassWeight">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:InstrumentalEmployeeType -->
	<xsl:template match="rstk:InstrumentalEmployee">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="rstk:FIO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ФИО инспектора, проводившего инструментальный контроль. В одну строку длиной 255 символов</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:FIO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:LNP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ЛНП должностного лица таможенного органа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:LNP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:RBKZControlType -->
	<xsl:template match="rstk:KazakhControl">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="rstk:IsTG">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак тяжеловесного груза</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="rstk:IsTG='true' or rstk:IsTG='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="rstk:IsTG='false' or rstk:IsTG='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="rstk:IsTG"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:IsKG">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак крупно-габаритного груза</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="rstk:IsKG='true' or rstk:IsKG='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="rstk:IsKG='false' or rstk:IsKG='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="rstk:IsKG"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:IsOG">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак опасного груза</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="rstk:IsOG='true' or rstk:IsOG='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="rstk:IsOG='false' or rstk:IsOG='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="rstk:IsOG"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:AccountCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер учетного талона</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="rstk:AccountCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:PermitSeries">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Серия разрешения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="rstk:PermitSeries='FREE'">
									<xsl:text>Б(бесплатный)</xsl:text>
								</xsl:when>
								<xsl:when test="rstk:PermitSeries='PAID'">
									<xsl:text>П(платный))</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="rstk:PermitSeries"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:Currency">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Валюта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:Currency"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:TransitPermit">
				<div class="title marg-top">Наличие разрешения на поездку</div>
				<div>
					<xsl:apply-templates select="rstk:TransitPermit">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:RoadCheck">
				<div class="title marg-top">Квитанция об оплате дорожных сборов</div>
				<div>
					<xsl:apply-templates select="rstk:RoadCheck">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:PenaltyCheck">
				<div class="title marg-top">Квитанция об оплате штрафа</div>
				<div>
					<xsl:apply-templates select="rstk:PenaltyCheck">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:Resolution">
				<div class="title marg-top">Постановление</div>
				<div>
					<xsl:apply-templates select="rstk:Resolution">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<div class="title marg-top">Наличие разрешений/документов об оплате/соответствие параметрам, указанным в разрешении</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Описание требования/условия</td>
						<td class="graphMain bordered">Наименование нарушения</td>
						<td class="graphMain bordered">Статус проверки/наличия нарушения</td>
						<td class="graphMain bordered">Номер уведомления</td>
						<td class="graphMain bordered">Дата устранения замечания</td>
					</tr>
					<xsl:for-each select="rstk:Suitability">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
			<xsl:if test="rstk:PassTG">
				<div class="title marg-top">Наличие разрешения на перевозку ТГ</div>
				<div>
					<xsl:apply-templates select="rstk:PassTG">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:PassKG">
				<div class="title marg-top">Наличие разрешения на перевозку КГ</div>
				<div>
					<xsl:apply-templates select="rstk:PassKG">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:PassOG">
				<div class="title marg-top">Наличие разрешения на перевозку ОГ</div>
				<div>
					<xsl:apply-templates select="rstk:PassOG">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:LicenceCardType -->
	<xsl:template match="rstk:LicenceCard">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="rstk:PassKind">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вид спецразрешения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:PassKind"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:Number">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер карточки допуска/лицензионной карточки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:Number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:ControlStatusName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Статус проверки карточки допуска/лицензионной карточки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="rstk:ControlStatusName='YES'">
									<xsl:text>Да</xsl:text>
								</xsl:when>
								<xsl:when test="rstk:ControlStatusName='NO'">
									<xsl:text>Нет</xsl:text>
								</xsl:when>
								<xsl:when test="rstk:ControlStatusName='NOTREQUIRED'">
									<xsl:text>Не требуется</xsl:text>
								</xsl:when>
								<xsl:when test="rstk:ControlStatusName='NOTVERIFIED'">
									<xsl:text>Не проверялось</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="rstk:ControlStatusName"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:Duration">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Срок действия карточки допуска/лицензионной карточки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:Duration"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:LicenceStatusName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Статус карточки допуска/лицензионной карточки (Действует / Истек срок действия / Приостановлено / Аннулировано / Действие прекращено)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:LicenceStatusName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:Certificate">
				<div class="title marg-top">Номер сертификата на карточку допуска/лицензионную карточки</div>
				<div>
					<xsl:apply-templates select="rstk:Certificate">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:NotifDocumentType -->
	<xsl:template match="rstk:NotifDocument">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rstk:NotifID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rstk:NotifNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rstk:CountryCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rstk:Customs">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rstk:CustomsPerson">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rstk:Driver">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:LicenceCardType -->
	<xsl:template match="rstk:PassCard">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="rstk:PassKind">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вид спецразрешения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:PassKind"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:Number">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер карточки допуска/лицензионной карточки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:Number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:ControlStatusName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Статус проверки карточки допуска/лицензионной карточки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="rstk:ControlStatusName='YES'">
									<xsl:text>Да</xsl:text>
								</xsl:when>
								<xsl:when test="rstk:ControlStatusName='NO'">
									<xsl:text>Нет</xsl:text>
								</xsl:when>
								<xsl:when test="rstk:ControlStatusName='NOTREQUIRED'">
									<xsl:text>Не требуется</xsl:text>
								</xsl:when>
								<xsl:when test="rstk:ControlStatusName='NOTVERIFIED'">
									<xsl:text>Не проверялось</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="rstk:ControlStatusName"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:Duration">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Срок действия карточки допуска/лицензионной карточки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:Duration"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:LicenceStatusName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Статус карточки допуска/лицензионной карточки (Действует / Истек срок действия / Приостановлено / Аннулировано / Действие прекращено)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:LicenceStatusName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:Certificate">
				<div class="title marg-top">Номер сертификата на карточку допуска/лицензионную карточки</div>
				<div>
					<xsl:apply-templates select="rstk:Certificate">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:UsingPassType -->
	<xsl:template match="rstk:PassKG">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:PrDocumentName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:ControlStatusName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Статус проверки разрешения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:ControlStatusName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:Requirement">
				<div class="title marg-top">Сведения о соответствии/выполнении требованию/условия</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Описание требования/условия</td>
							<td class="graphMain bordered">Наименование нарушения</td>
							<td class="graphMain bordered">Статус проверки/наличия нарушения</td>
							<td class="graphMain bordered">Номер уведомления</td>
							<td class="graphMain bordered">Дата устранения замечания</td>
						</tr>
						<xsl:for-each select="rstk:Requirement">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:UsingPassType -->
	<xsl:template match="rstk:PassOG">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:PrDocumentName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:ControlStatusName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Статус проверки разрешения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:ControlStatusName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:Requirement">
				<div class="title marg-top">Сведения о соответствии/выполнении требованию/условия</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Описание требования/условия</td>
							<td class="graphMain bordered">Наименование нарушения</td>
							<td class="graphMain bordered">Статус проверки/наличия нарушения</td>
							<td class="graphMain bordered">Номер уведомления</td>
							<td class="graphMain bordered">Дата устранения замечания</td>
						</tr>
						<xsl:for-each select="rstk:Requirement">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:UsingPassType -->
	<xsl:template match="rstk:PassSPS">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:PrDocumentName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:ControlStatusName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Статус проверки разрешения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:ControlStatusName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:Requirement">
				<div class="title marg-top">Сведения о соответствии/выполнении требованию/условия</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Описание требования/условия</td>
							<td class="graphMain bordered">Наименование нарушения</td>
							<td class="graphMain bordered">Статус проверки/наличия нарушения</td>
							<td class="graphMain bordered">Номер уведомления</td>
							<td class="graphMain bordered">Дата устранения замечания</td>
						</tr>
						<xsl:for-each select="rstk:Requirement">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:UsingPassType -->
	<xsl:template match="rstk:PassTG">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:PrDocumentName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:ControlStatusName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Статус проверки разрешения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:ControlStatusName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:Requirement">
				<div class="title marg-top">Сведения о соответствии/выполнении требованию/условия</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Описание требования/условия</td>
							<td class="graphMain bordered">Наименование нарушения</td>
							<td class="graphMain bordered">Статус проверки/наличия нарушения</td>
							<td class="graphMain bordered">Номер уведомления</td>
							<td class="graphMain bordered">Дата устранения замечания</td>
						</tr>
						<xsl:for-each select="rstk:Requirement">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:UsingPassType -->
	<xsl:template match="rstk:PassWeight">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:PrDocumentName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:ControlStatusName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Статус проверки разрешения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:ControlStatusName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:Requirement">
				<div class="title marg-top">Сведения о соответствии/выполнении требованию/условия</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Описание требования/условия</td>
							<td class="graphMain bordered">Наименование нарушения</td>
							<td class="graphMain bordered">Статус проверки/наличия нарушения</td>
							<td class="graphMain bordered">Номер уведомления</td>
							<td class="graphMain bordered">Дата устранения замечания</td>
						</tr>
						<xsl:for-each select="rstk:Requirement">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="rstk:PayDoc">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:PrDocumentName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:SubjectDetailsType -->
	<xsl:template match="rstk:Payer">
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
	<!-- Шаблон для типа rstk:PenaltyType -->
	<xsl:template match="rstk:Penalty">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата/время внесения платежа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date_time" select="rstk:PenaltyCreateDateTime"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата/время оплаты</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date_time" select="rstk:PayDateTime"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код КП, где были внесены данные об оплате</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rstk:Organization"/>
					</td>
				</tr>
			</table>
			<xsl:if test="rstk:PayDoc">
				<div class="title marg-top">Платежный документ</div>
				<div>
					<xsl:apply-templates select="rstk:PayDoc">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:Payer">
				<div class="title marg-top">Плательщик</div>
				<div>
					<xsl:apply-templates select="rstk:Payer">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:BankRequis">
				<div class="title marg-top">Реквизиты банка</div>
				<div>
					<xsl:apply-templates select="rstk:BankRequis">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:TSInfo">
				<div class="title marg-top">Сведения о транспортном средстве</div>
				<div>
					<xsl:apply-templates select="rstk:TSInfo">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:CheckType -->
	<xsl:template match="rstk:PenaltyCheck">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:PrDocumentName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:Sum">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Сумма дорожных сборов/штрафа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:Sum" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:PostPenaltyType -->
	<xsl:template match="rstk:PostPenalty">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Отметка об оплате</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="rstk:IsPaid='true' or rstk:IsPaid='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="rstk:IsPaid='false' or rstk:IsPaid='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="rstk:IsPaid"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор записи в реестре нарушителей</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rstk:ViolatorID"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сумма штрафа в рублях</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rstk:PenaltySum" mode="translate_number"/>
					</td>
				</tr>
			</table>
			<xsl:if test="rstk:Resolution">
				<div class="title marg-top">Постановление</div>
				<div>
					<xsl:apply-templates select="rstk:Resolution">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:Penalty">
				<div class="title marg-top">Сведения об оплате штрафа</div>
				<div>
					<xsl:apply-templates select="rstk:Penalty">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:CheckViolationType -->
	<xsl:template match="rstk:Requirement">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rstk:RequirementInfo"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rstk:ViolationName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="rstk:ControlStatusName='YES'">
							<xsl:text>Да</xsl:text>
						</xsl:when>
						<xsl:when test="rstk:ControlStatusName='NO'">
							<xsl:text>Нет</xsl:text>
						</xsl:when>
						<xsl:when test="rstk:ControlStatusName='NOTREQUIRED'">
							<xsl:text>Не требуется</xsl:text>
						</xsl:when>
						<xsl:when test="rstk:ControlStatusName='NOTVERIFIED'">
							<xsl:text>Не проверялось</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="rstk:ControlStatusName"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rstk:NotifNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rstk:CorrectionDate" mode="russian_date"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="rstk:Resolution">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:PrDocumentName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:CheckType -->
	<xsl:template match="rstk:RoadCheck">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:PrDocumentName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:Sum">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Сумма дорожных сборов/штрафа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:Sum" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:TransportType -->
	<xsl:template match="rstk:SecondTrailer">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Регистрационный номер прицепа/полуприцепа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rstk:Number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Страна регистрации прицепа/полуприцепа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rstk:Country"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:SizeType -->
	<xsl:template match="rstk:Size">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="rstk:Height">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Высота ТС, м</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:Height" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:Width">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Ширина ТС, м</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:Width" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:Length">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Длина ТС, м</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:Length" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:CheckViolationType -->
	<xsl:template match="rstk:Suitability">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rstk:RequirementInfo"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rstk:ViolationName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="rstk:ControlStatusName='YES'">
							<xsl:text>Да</xsl:text>
						</xsl:when>
						<xsl:when test="rstk:ControlStatusName='NO'">
							<xsl:text>Нет</xsl:text>
						</xsl:when>
						<xsl:when test="rstk:ControlStatusName='NOTREQUIRED'">
							<xsl:text>Не требуется</xsl:text>
						</xsl:when>
						<xsl:when test="rstk:ControlStatusName='NOTVERIFIED'">
							<xsl:text>Не проверялось</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="rstk:ControlStatusName"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rstk:NotifNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rstk:CorrectionDate" mode="russian_date"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:TransportMeansBaseType -->
	<xsl:template match="rstk:TSInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:VIN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер шасси (VIN)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:VIN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:TransportKindCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код типа транспортного средства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:TransportKindCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:TransportMarkCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код марки транспортного средства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:TransportMarkCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:TransportIdentifier">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор. Номер транспортного средства, наименование судна, номер авиарейса, номер поезда, номер железнодорожного вагона (платформ, цистерн и т.п.)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:TransportIdentifier"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:TransportMeansNationalityCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Буквенный код страны принадлежности транспортного средства по классификатору стран мира</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:TransportMeansNationalityCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:ActiveTransportIdentifier">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор активного транспортного средства для прицепов, полуприцепов и др. (Резерв)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:ActiveTransportIdentifier"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:TransportRegNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер свидетельства о регистрации транспортного средства для РБ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:TransportRegNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:TahogDataType -->
	<xsl:template match="rstk:TahogData">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="rstk:ApprovalDateTime">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата/время официального утверждения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:ApprovalDateTime"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:TahogInspectDateTime">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата/время последней инспекции</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:TahogInspectDateTime"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:DriveDuration">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Продолжительность управления ТС за предыдущий период</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:DriveDuration"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:DriveDurationWeek">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Продолжительность управления ТС за предыдущую неделю</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:DriveDurationWeek"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:RestDuration">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Продолжительность отдыха за предыдущие сутки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:RestDuration"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:RestDurationWeek">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Продолжительность отдыха за предыдущую неделю</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:RestDurationWeek"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:BreakDuration">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Продолжительность перерывов в течение смены</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:BreakDuration"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:UsingPassType -->
	<xsl:template match="rstk:TransitPermit">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:PrDocumentName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:ControlStatusName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Статус проверки разрешения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:ControlStatusName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:Requirement">
				<div class="title marg-top">Сведения о соответствии/выполнении требованию/условия</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Описание требования/условия</td>
							<td class="graphMain bordered">Наименование нарушения</td>
							<td class="graphMain bordered">Статус проверки/наличия нарушения</td>
							<td class="graphMain bordered">Номер уведомления</td>
							<td class="graphMain bordered">Дата устранения замечания</td>
						</tr>
						<xsl:for-each select="rstk:Requirement">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:CheckViolationType -->
	<xsl:template match="rstk:ViolSmokeNoise">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rstk:RequirementInfo"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rstk:ViolationName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="rstk:ControlStatusName='YES'">
							<xsl:text>Да</xsl:text>
						</xsl:when>
						<xsl:when test="rstk:ControlStatusName='NO'">
							<xsl:text>Нет</xsl:text>
						</xsl:when>
						<xsl:when test="rstk:ControlStatusName='NOTREQUIRED'">
							<xsl:text>Не требуется</xsl:text>
						</xsl:when>
						<xsl:when test="rstk:ControlStatusName='NOTVERIFIED'">
							<xsl:text>Не проверялось</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="rstk:ControlStatusName"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rstk:NotifNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rstk:CorrectionDate" mode="russian_date"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:VisualControlType -->
	<xsl:template match="rstk:VisualControl">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Вид перевозки</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="rstk:ShipmentType='CONVEY'">
								<xsl:text>Перевозка пассажиров</xsl:text>
							</xsl:when>
							<xsl:when test="rstk:ShipmentType='NO_PASSENGER'">
								<xsl:text>Без пассажиров</xsl:text>
							</xsl:when>
							<xsl:when test="rstk:ShipmentType='NO_CARGO'">
								<xsl:text>Без груза</xsl:text>
							</xsl:when>
							<xsl:when test="rstk:ShipmentType='FREIGHT'">
								<xsl:text>Перевозка грузов</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="rstk:ShipmentType"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<xsl:if test="rstk:TripKind">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вид поездки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="rstk:TripKind='REGULAR'">
									<xsl:text>Регулярная</xsl:text>
								</xsl:when>
								<xsl:when test="rstk:TripKind='IRREGULAR'">
									<xsl:text>Нерегулярная</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="rstk:TripKind"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:IsTG">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак тяжеловесного груза</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="rstk:IsTG='true' or rstk:IsTG='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="rstk:IsTG='false' or rstk:IsTG='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="rstk:IsTG"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:IsKG">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак крупно-габаритного груза</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="rstk:IsKG='true' or rstk:IsKG='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="rstk:IsKG='false' or rstk:IsKG='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="rstk:IsKG"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:IsOG">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак опасного груза</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="rstk:IsOG='true' or rstk:IsOG='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="rstk:IsOG='false' or rstk:IsOG='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="rstk:IsOG"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:IsSPS">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак скоропортящегося груза</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="rstk:IsSPS='true' or rstk:IsSPS='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="rstk:IsSPS='false' or rstk:IsSPS='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="rstk:IsSPS"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:IsMAP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак международной автомобильной перевозки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="rstk:IsMAP='true' or rstk:IsMAP='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="rstk:IsMAP='false' or rstk:IsMAP='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="rstk:IsMAP"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:PassengerCount">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Количество пассажиров</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:PassengerCount"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак транзитной поездки</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="rstk:IsTransit='true' or rstk:IsTransit='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="rstk:IsTransit='false' or rstk:IsTransit='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="rstk:IsTransit"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<xsl:if test="rstk:CargoTypeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код товара по ТН ВЭД ЕАЭС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:CargoTypeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:FirstTrailer">
				<div class="title marg-top">Регистрационные данные первого прицепа</div>
				<div>
					<xsl:apply-templates select="rstk:FirstTrailer">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:SecondTrailer">
				<div class="title marg-top">Регистрационные данные второго прицепа</div>
				<div>
					<xsl:apply-templates select="rstk:SecondTrailer">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rstk:Requirement">
				<div class="title marg-top">Сведения о наличии/соответствии/выполнении требования/условия</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Описание требования/условия</td>
							<td class="graphMain bordered">Наименование нарушения</td>
							<td class="graphMain bordered">Статус проверки/наличия нарушения</td>
							<td class="graphMain bordered">Номер уведомления</td>
							<td class="graphMain bordered">Дата устранения замечания</td>
						</tr>
						<xsl:for-each select="rstk:Requirement">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rstk:WeightType -->
	<xsl:template match="rstk:Weight">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="rstk:Pin">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Список нагрузок на каждую ось, т</td>
						<td class="value graphMain" style="width:50%">
							<xsl:for-each select="rstk:Pin">
								<xsl:if test="position()!=1">, </xsl:if>
								<xsl:apply-templates select="." mode="translate_number"/>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:Total">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Суммарная нагрузка на оси ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:Total" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:PinCount">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Количество осей ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:PinCount"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:Distance">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Список расстояний между осями, м</td>
						<td class="value graphMain" style="width:50%">
							<xsl:for-each select="rstk:Distance">
								<xsl:if test="position()!=1">, </xsl:if>
								<xsl:apply-templates select="." mode="translate_number"/>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rstk:Cargo">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вес груза, т</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rstk:Cargo" mode="translate_number"/>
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
	<xsl:template match="//*[local-name()='ResultTK']//*" priority="-1">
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
