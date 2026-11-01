<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:ro_res="urn:customs.ru:Information:SQDocuments:MvdVehiclesRegActionsOwnersRes:5.24.0">
	<!-- Шаблон для типа MvdVehiclesRegActionsOwnersResType -->
	<xsl:template match="ro_res:MvdVehiclesRegActionsOwnersRes">
		<html>
			<head>
				<style>
		body { background: #cccccc; }
		div { /*white-space: nowrap;*/ }
		div.page { width: 200mm; margin: 3px auto; margin-top: 2pt; margin-bottom: 3pt; padding: 2mm 2mm 2mm 2mm; background: #ffffff; }
		.marg-t1 { margin-top:10mm; font-size: 12pt; border-left: solid 1px black; border-right: solid 1px black; }
		.marg-top { margin-top:3mm; font-size: 12pt; }
		table { width: 100%; border: border: solid 2px black; empty-cells: show; border-collapse: collapse; margin-top: 0px; }
		table.border tr td { border: 1px solid black; padding: 1mm 2mm 1mm 2mm; }
		.graph { font-size: 12pt; vertical-align:bottom; padding: 1mm 2mm 1mm 2mm; }
		.annot { font-size: 12pt; border: solid 1px black; padding: 1mm 2mm 1mm 2mm; }
		.annot1 { font-size: 12pt; border-left: solid 1px black; border-right: solid 1px black; padding: 1mm 2mm 1mm 2mm; }
		.value { border: solid 1px black; padding: 1mm 2mm 1mm 2mm; }
		div.title, tr.title td { font-weight:bold; border-left: solid 1px black; border-right: solid 1px black; }
		.bordered { border-collapse: collapse; 1px black; }
		td.bordered { border: 1px black; padding: 1mm 2mm 1mm 2mm; } 
		td.graphMain { vertical-align:top; font-weight:bold; font-size: 12pt; padding: 1mm 2mm 1mm 2mm; }
		td.value.graphMain { vertical-align:bottom; padding: 1mm 2mm 1mm 2mm; }
		</style>
			</head>
			<body>
				<div class="page">
					<table class="w190">
						<tbody>
							<tr>
								<td align="center" class="graphMain">
									<font size="5">
										<b>Сведения о регистрационных действиях<br/>c транспортными средствами и их владельцах</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tr>
							<div align="center">Идентификатор документа   №
					 <xsl:value-of select="cat_ru:DocumentID"/>
							</div>
						</tr>
					</table>
					<xsl:if test="ro_res:Operations">
						<div align="center">
							<br/>
							<font size="4">
								<b>СПИСОК НАЙДЕННЫХ ТЕХНОЛОГИЧЕСКИХ ОПЕРАЦИЙ</b>
							</font>
							<br/>
							<br/>
						</div>
					</xsl:if>
					<xsl:apply-templates select="ro_res:Operations"/>
					<div style="padding: 5mm 5mm 5mm 5mm">Сведения получены посредством программных средств Единой автоматизированной информационной системы таможенных органов (ЕАИС ТО) из информационного сервиса МВД России «Электронный сервис получения сведений о регистрационных действиях транспортных средствах и их владельцах», размещенного в единой Системе межведомственного электронного взаимодействия (СМЭВ).
			</div>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:ITNKZType -->
	<xsl:template match="cat_ru:ITN">
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Категория лица. Двухзначный цифровой код категории лица согласно учредительным документам или свидетельству о регистрации в качестве индивидуального предпринимателя</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="cat_ru:CategoryCode"/>
				</td>
			</tr>
		</table>
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Код КАТО. Двухзначный код КАТО в соответствии с классификатором кодов административно-территориальных объектов</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="cat_ru:KATOCode"/>
				</td>
			</tr>
		</table>
		<xsl:if test="cat_ru:RNN">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">РНН. Регистрационный налоговый номер, присваиваемый налоговыми органами Республики Казахстан</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:RNN"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:ITNReserv">
			<table class="w190">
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
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">ИНН - идентификационный налоговый номер налогоплательщика, ПИН - персональный идентификационный номер</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="cat_ru:KGINN=ИНН">
								<xsl:text>идентификационный налоговый номер налогоплательщика</xsl:text>
							</xsl:when>
							<xsl:when test="cat_ru:KGINN=ПИН">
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
			<table class="w190">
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
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Учетный номер налогоплательщика (УНН)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:UNN"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceNumber">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Номерной знак общественных услуг (НЗОУ)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:SocialServiceNumber"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceCertificate">
			<table class="w190">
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
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Учетный номер плательщика (УНП)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:UNP"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:RBIdentificationNumber">
			<table class="w190">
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
			<xsl:text> ОГРН </xsl:text>
			<xsl:value-of select="cat_ru:OGRN"/>
			<xsl:text>, </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:INN">
			<xsl:text>ИНН </xsl:text>
			<xsl:value-of select="cat_ru:INN"/>
			<xsl:text>, </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:KPP">
			<xsl:text>КПП </xsl:text>
			<xsl:value-of select="cat_ru:KPP"/>
			<xsl:text>.</xsl:text>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RKOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RKOrganizationFeatures">
		<xsl:if test="cat_ru:BIN">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Бизнес-идентификационный номер (БИН)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:BIN"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:IIN">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Индивидуальный идентификационный номер (ИИН)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:IIN"/>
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
	<!-- Шаблон для типа ro_res:AddressType -->
	<xsl:template match="ro_res:Address">
		<table class="w190">
			<tr>
				<td class="annot" style="width:20%">
					<b>Адрес</b>
				</td>
				<td class="annot" style="width:80%">
					<xsl:if test="RUScat_ru:PostalCode">
						<xsl:text>Почтовый индекс: </xsl:text>
						<xsl:value-of select="RUScat_ru:PostalCode"/>
						<xsl:text>, </xsl:text>
					</xsl:if>
					<xsl:if test="RUScat_ru:CounryName">
						<xsl:text>Страна: </xsl:text>
						<xsl:value-of select="RUScat_ru:CounryName"/>
						<xsl:text>, </xsl:text>
					</xsl:if>
					<xsl:if test="RUScat_ru:Region">
						<xsl:text>Регион: </xsl:text>
						<xsl:value-of select="RUScat_ru:Region"/>
						<xsl:text>, </xsl:text>
					</xsl:if>
					<xsl:if test="RUScat_ru:District">
						<xsl:text>район: </xsl:text>
						<xsl:value-of select="RUScat_ru:District"/>
						<xsl:text>, </xsl:text>
					</xsl:if>
					<xsl:if test="RUScat_ru:Town">
						<xsl:text>город: </xsl:text>
						<xsl:value-of select="RUScat_ru:Town"/>
						<xsl:text>, </xsl:text>
					</xsl:if>
					<xsl:if test="RUScat_ru:City">
						<xsl:text>населенный пункт: </xsl:text>
						<xsl:value-of select="RUScat_ru:City"/>
						<xsl:text>, </xsl:text>
					</xsl:if>
					<xsl:if test="RUScat_ru:StreetHouse">
						<xsl:text>улица: </xsl:text>
						<xsl:value-of select="RUScat_ru:StreetHouse"/>
						<xsl:text>, </xsl:text>
					</xsl:if>
					<xsl:if test="RUScat_ru:House">
						<xsl:text>дом: </xsl:text>
						<xsl:value-of select="RUScat_ru:House"/>
					</xsl:if>
					<xsl:if test="RUScat_ru:Room">
						<xsl:text>помещение (квартира): </xsl:text>
						<xsl:value-of select="RUScat_ru:Room"/>
						<xsl:text>, </xsl:text>
					</xsl:if>
					<xsl:if test="RUScat_ru:AddressText">
						<xsl:text>помещение (квартира): </xsl:text>
						<xsl:value-of select="RUScat_ru:AddressText"/>
						<xsl:text>, </xsl:text>
					</xsl:if>
					<xsl:if test="RUScat_ru:OKTMO">
						<xsl:text>ОКТМО: </xsl:text>
						<xsl:value-of select="RUScat_ru:OKTMO"/>
						<xsl:text>, </xsl:text>
					</xsl:if>
					<xsl:if test="RUScat_ru:OKATO">
						<xsl:text>ОКАТО: </xsl:text>
						<xsl:value-of select="RUScat_ru:OKATO"/>
						<xsl:text>, </xsl:text>
					</xsl:if>
					<xsl:if test="RUScat_ru:KLADR">
						<xsl:text>КЛАДР: </xsl:text>
						<xsl:value-of select="RUScat_ru:KLADR"/>
						<xsl:text>, </xsl:text>
					</xsl:if>
					<xsl:if test="RUScat_ru:AOGUID">
						<xsl:text>глобальный ИД ФИАС: </xsl:text>
						<xsl:value-of select="RUScat_ru:AOGUID"/>
						<xsl:text>, </xsl:text>
					</xsl:if>
					<xsl:if test="RUScat_ru:AOID">
						<xsl:text>Уникальный ИД ФИАС: </xsl:text>
						<xsl:value-of select="RUScat_ru:AOID"/>
						<xsl:text>, </xsl:text>
					</xsl:if>
					<xsl:if test="RUScat_ru:TerritoryCode">
						<xsl:text>Уникальный ИД ЕАТД: </xsl:text>
						<xsl:value-of select="RUScat_ru:TerritoryCode"/>
						<xsl:text>, </xsl:text>
					</xsl:if>
					<xsl:if test="RUScat_ru:PostOfficeBoxId">
						<xsl:text>Абонентский ящик: </xsl:text>
						<xsl:value-of select="RUScat_ru:PostOfficeBoxId"/>
						<xsl:text>, </xsl:text>
					</xsl:if>
					<xsl:if test="ro_res:IntracityDistrict">
						<xsl:text>Внутригородской район: </xsl:text>
						<xsl:value-of select="ro_res:IntracityDistrict"/>
						<xsl:text>, </xsl:text>
					</xsl:if>
					<xsl:if test="ro_res:AdditionalTerritory">
						<xsl:text>Доп. территория: </xsl:text>
						<xsl:value-of select="ro_res:AdditionalTerritory"/>
						<xsl:text>, </xsl:text>
					</xsl:if>
					<xsl:if test="ro_res:StreetAdditionalTerritory">
						<xsl:text>Улица на доп. территории: </xsl:text>
						<xsl:value-of select="ro_res:StreetAdditionalTerritory"/>
						<xsl:text>, </xsl:text>
					</xsl:if>
					<xsl:if test="ro_res:Building">
						<xsl:text>, </xsl:text>
						<xsl:text> корпус: </xsl:text>
						<xsl:value-of select="ro_res:Building"/>
					</xsl:if>
					<xsl:if test="ro_res:Structure">
						<xsl:text> строение: </xsl:text>
						<xsl:value-of select="ro_res:Structure"/>
					</xsl:if>
					<xsl:text>.</xsl:text>
				</td>
			</tr>
		</table>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:RUIdentityCardType -->
	<xsl:template match="ro_res:IdentityCard">
		<table class="w190">
			<tr>
				<td class="annot" style="width:20%"><b>Документ, удостоверяющий личность</b></td>
				<td class="annot" style="width:80%">
					<xsl:if test="RUScat_ru:IdentityCardName">
						<xsl:text>Вид: </xsl:text>
						<xsl:value-of select="RUScat_ru:IdentityCardName"/>
						<!--xsl:text>, </xsl:text-->
					</xsl:if>
					<xsl:if test="RUScat_ru:IdentityCardSeries">
						<xsl:text>, серия </xsl:text>
						<xsl:value-of select="RUScat_ru:IdentityCardSeries"/>
					</xsl:if>
					<xsl:if test="RUScat_ru:IdentityCardNumber">
						<xsl:text> № </xsl:text>
						<xsl:value-of select="RUScat_ru:IdentityCardNumber"/>
					</xsl:if>
					<!--xsl:if test="cat_ru:IdentityCardDate">
					<xsl:text> выдан </xsl:text>
					<xsl:call-template name="russian_date"/>
						<xsl:with-param name="dateIn" select="cat_ru:IdentityCardDate" />
					</xsl:call-template>
				</xsl:if-->
					<xsl:if test="RUScat_ru:OrganizationName">
						<xsl:text> </xsl:text>
						<xsl:value-of select="RUScat_ru:OrganizationName"/>
					</xsl:if>
					<xsl:if test="RUScat_ru:IssuerCode">
						<xsl:text>, код подразделения </xsl:text>
						<xsl:value-of select="RUScat_ru:IssuerCode"/>
					</xsl:if>
					<xsl:if test="RUScat_ru:FullIdentityCardName">
						<xsl:text>, вид документа </xsl:text>
						<xsl:value-of select="RUScat_ru:FullIdentityCardName"/>
					</xsl:if>
					<xsl:if test="RUScat_ru:AuthorityId">
						<xsl:text>, государственный орган </xsl:text>
						<xsl:value-of select="RUScat_ru:AuthorityId"/>
					</xsl:if>
				</td>
			</tr>
		</table>
	</xsl:template>
	<!-- Шаблон для типа ro_res:LegalOwnerInfoType -->
	<xsl:template match="ro_res:LegalOwnerInfo">
		<table class="w190">
			<tr>
				<td class="annot" style="width:20%"><b>Организация или ИП</b></td>
				<td class="annot" style="width:80%">
					<xsl:if test="cat_ru:OrganizationName">
						<xsl:value-of select="cat_ru:OrganizationName"/>
					</xsl:if>
					<xsl:if test="cat_ru:ShortName">
						<xsl:text> (</xsl:text>
						<xsl:value-of select="cat_ru:ShortName"/>
						<xsl:text>), </xsl:text>
					</xsl:if>
					<xsl:if test="cat_ru:RFOrganizationFeatures">
						<xsl:apply-templates select="cat_ru:RFOrganizationFeatures"/>
					</xsl:if>
					<xsl:if test="cat_ru:RKOrganizationFeatures">
						<xsl:apply-templates select="cat_ru:RKOrganizationFeatures"/>
					</xsl:if>
					<xsl:if test="cat_ru:RBOrganizationFeatures">
						<xsl:apply-templates select="cat_ru:RBOrganizationFeatures"/>
					</xsl:if>
					<xsl:if test="cat_ru:RAOrganizationFeatures">
						<xsl:apply-templates select="cat_ru:RAOrganizationFeatures"/>
					</xsl:if>
					<xsl:if test="cat_ru:KGOrganizationFeatures">
						<xsl:apply-templates select="cat_ru:KGOrganizationFeatures"/>
					</xsl:if>
				</td>
			</tr>
		</table>
	</xsl:template>
	<!-- Шаблон для типа ro_res:OperationType -->
	<xsl:template match="ro_res:Operation">
		<table class="w190">
			<tr>
				<td class="annot" style="width:20%">
					<b>Наменование операции</b>
				</td>
				<td class="annot" style="width:80%">
					<xsl:value-of select="ro_res:OperationCode"/>
				</td>
			</tr>
			<tr>
				<td class="annot" style="width:20%">
					<b>Дата операции</b>
				</td>
				<td class="annot" style="width:80%">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="ro_res:OperationDate"/>
					</xsl:call-template>
				</td>
			</tr>
			<tr>
				<td class="annot" style="width:20%">
					<b>Подразделение ГИБДД</b>
				</td>
				<td class="annot" style="width:80%">
					<xsl:value-of select="ro_res:DepartmentCode"/>
				</td>
			</tr>
		</table>
		<table class="w190">
			<tr>
				<td align="center" class="annot1" colspan="2">
					<font size="2">
						<b>СВЕДЕНИЯ О СОБСТВЕННИКЕ ТРАНСПОРТНОГО СРЕДСТВА</b>
					</font>
				</td>
			</tr>
			<xsl:if test="ro_res:PrivateOwnerInfo">
				<tr>
					<td colspan="2">
						<xsl:apply-templates select="ro_res:PrivateOwnerInfo"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="ro_res:LegalOwnerInfo">
				<tr>
					<td colspan="2">
						<xsl:apply-templates select="ro_res:LegalOwnerInfo"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="ro_res:DocumentType">
				<tr>
					<td colspan="2">
						<table>
							<tr>
								<td class="annot1" style="width:20%">
									<b>Документ, удостоверяющий личность</b>
								</td>
								<td class="annot1" style="width:80%">
									<xsl:value-of select="ro_res:DocumentType"/>
									<xsl:if test="ro_res:DocumentType">
										<xsl:text>, серия и номер </xsl:text>
										<xsl:value-of select="ro_res:DocumentNumber"/>
									</xsl:if>
									<xsl:if test="ro_res:DocumentDate">
										<xsl:text>, выдан </xsl:text>
										<xsl:call-template name="russian_date">
											<xsl:with-param name="dateIn" select="ro_res:DocumentDate"/>
										</xsl:call-template>
									</xsl:if>
									<xsl:if test="ro_res:DocumentSource">
										<xsl:text> подразделением </xsl:text>
										<xsl:apply-templates select="ro_res:DocumentSource"/>
									</xsl:if>
									<xsl:text>.</xsl:text>
								</td>
							</tr>
						</table>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="ro_res:Address">
				<tr>
					<td colspan="2">
						<xsl:apply-templates select="ro_res:Address"/>
					</td>
				</tr>
			</xsl:if>
			<tr>
				<td align="center" class="annot1">
					<font size="2">
						<b>СВЕДЕНИЯ О ТРАНСПОРТНОМ СРЕДСТВЕ</b>
					</font>
				</td>
			</tr>
			<tr>
				<td class="annot" colspan="2">
					<b>Паспорт ТС:  </b>
					<xsl:text>   </xsl:text>
					<xsl:value-of select="ro_res:PrimaryPTS"/>
				</td>
			</tr>
			<tr>
				<td class="annot" style="width:50%">
					<b>Гос. рег. знак:  </b>
					<xsl:text>  </xsl:text>
					<xsl:value-of select="ro_res:RegistrationPlate"/>
				</td>
				<td class="annot" style="width:50%">
					<b>Предыдущий гос. рег. знак:  </b>
					<xsl:text>  </xsl:text>
					<xsl:value-of select="ro_res:PreviousRegistrationPlate"/>
				</td>
			</tr>
			<tr>
				<td class="annot">
					<b>Идентификационный номер (VIN):  </b>
					<xsl:text>  </xsl:text>
					<xsl:value-of select="ro_res:VIN"/>
				</td>
				<td class="annot">
					<b>Марка, модель:  </b>
					<xsl:text>  </xsl:text>
					<xsl:value-of select="ro_res:BrandAndModel"/>
				</td>
			</tr>
			<tr>
				<td class="annot">
					<b>Тип ТС:  </b>
					<xsl:text>  </xsl:text>
					<xsl:value-of select="ro_res:VehicleType"/>
				</td>
				<td class="annot">
					<b>Категория ТС:  </b>
					<xsl:text>  </xsl:text>
					<xsl:value-of select="ro_res:VehicleCategory"/>
				</td>
			</tr>
			<tr>
				<td class="annot">
					<b>Код специального назначения ТС:  </b>
					<xsl:text>  </xsl:text>
					<xsl:value-of select="ro_res:SpecialPurpose"/>
				</td>
				<td class="annot">
					<b>Год выпуска:  </b>
					<xsl:text>  </xsl:text>
					<xsl:value-of select="ro_res:ProductionYear"/>
				</td>
			</tr>
			<tr>
				<td class="annot">
					<b>Номер двигателя:  </b>
					<xsl:text>  </xsl:text>
					<xsl:value-of select="ro_res:EngineNumber"/>
				</td>
				<td class="annot">
					<b>Номер шасси(рамы):  </b>
					<xsl:text>  </xsl:text>
					<xsl:value-of select="ro_res:ChassisNumber"/>
				</td>
			</tr>
			<tr>
				<td class="annot">
					<b>Номер кузова(прицепа):  </b>
					<xsl:text>  </xsl:text>
					<xsl:value-of select="ro_res:BodyNumber"/>
				</td>
				<td class="annot">
					<b>Мощность двигателя, л.с.:  </b>
					<xsl:text>  </xsl:text>
					<xsl:value-of select="ro_res:HorsePower"/>
				</td>
			</tr>
			<tr>
				<td class="annot">
					<b>Мощность двигателя, кВт.:  </b>
					<xsl:text>  </xsl:text>
					<xsl:value-of select="ro_res:Power"/>
				</td>
				<td class="annot">
					<b>Объём двигателя, см куб.:  </b>
					<xsl:text>  </xsl:text>
					<xsl:value-of select="ro_res:EngineVolume"/>
				</td>
			</tr>
			<tr>
				<td colspan="2">
					<table>
						<tr>
							<td class="annot1" style="width:20%">
								<b>Документ на право собственности</b>
							</td>
							<td class="annot1" style="width:80%">
								<xsl:value-of select="ro_res:RegistrationDocumentCode"/>
								<xsl:text> № </xsl:text>
								<xsl:value-of select="ro_res:RegistrationDocumentNumber"/>
								<xsl:text> от </xsl:text>
								<xsl:call-template name="russian_date">
									<xsl:with-param name="dateIn" select="ro_res:RegistrationDocumentDate"/>
								</xsl:call-template>
							</td>
						</tr>
						<tr>
							<td class="annot">
								<b>Ограничения</b>
							</td>
							<td class="annot">
								<xsl:if test="ro_res:Restrictions">
									<xsl:apply-templates select="ro_res:Restrictions"/>
								</xsl:if>
							</td>
						</tr>
					</table>
				</td>
			</tr>
		</table>
	</xsl:template>
	<!-- Шаблон для типа ro_res:OperationsType -->
	<xsl:template match="ro_res:Operations">
		<table class="w190">
			<tbody>
				<xsl:if test="ro_res:Operation">
					<xsl:variable name="kol_vo">
						<xsl:value-of select="count(ro_res:Operation)"/>
					</xsl:variable>
					<xsl:for-each select="ro_res:Operation">
						<xsl:if test="$kol_vo > 1">
							<tr>
								<div align="center">
									<br/>
									<font size="3">
										<b> ТЕХНОЛОГИЧЕСКАЯ ОПЕРАЦИЯ № <xsl:value-of select="position()"/>
										</b>
									</font>
								</div>
							</tr>
						</xsl:if>
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<!-- Шаблон для типа ro_res:PrivateOwnerInfoType -->
	<xsl:template match="ro_res:PrivateOwnerInfo">
		<table class="w190">
			<tr>
				<td class="annot" style="width:20%">
					<b>ФИО</b>
				</td>
				<td class="annot" style="width:80%">
					<xsl:value-of select="cat_ru:PersonSurname"/>
					<xsl:text>  </xsl:text>
					<xsl:value-of select="cat_ru:PersonName"/>
					<xsl:text>  </xsl:text>
					<xsl:value-of select="cat_ru:PersonMiddleName"/>
				</td>
			</tr>
			<xsl:if test="cat_ru:PersonPost">
				<tr>
					<td class="annot" style="width:20%">
						<b>Должность</b>
					</td>
					<td class="annot" style="width:80%">
						<xsl:value-of select="cat_ru:PersonPost"/>
					</td>
				</tr>
			</xsl:if>
			<tr>
				<td class="annot" style="width:20%">
					<b>Дата рождения</b>
				</td>
				<td class="annot" style="width:80%">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="ro_res:BirthDate"/>
					</xsl:call-template>
				</td>
			</tr>
		</table>
		<xsl:if test="ro_res:INN">
			<table class="w190">
				<tr>
					<td class="annot" style="width:20%">
						<b>ИНН</b>
					</td>
					<td class="annot" style="width:80%">
						<xsl:value-of select="ro_res:INN"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="ro_res:IdentityCard">
			<xsl:apply-templates select="ro_res:IdentityCard"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа ro_res:RestrictionType -->
	<xsl:template match="ro_res:Restriction">
		<tr>
			<!--td class="graphMain">
				<xsl:value-of select="ro_res:VIN"/>
			</td-->
			<!--td class="graphMain bordered">
				<xsl:value-of select="ro_res:BodyNumber"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="ro_res:ChassisNumber"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="ro_res:EngineNumber"/>
			</td-->
			<!--td class="graphMain">
				<xsl:value-of select="ro_res:RegNo"/>
			</td-->
			<!--td class="graphMain bordered">
				<xsl:value-of select="ro_res:Model"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="ro_res:Color"/>
			</td-->
			<td class="graphMain">
				<xsl:if test="ro_res:VIN">
					<xsl:text> VIN: </xsl:text>
					<xsl:value-of select="ro_res:VIN"/>
				</xsl:if>
				<xsl:if test="ro_res:RegNo">
					<xsl:text> гос.№: </xsl:text>
					<xsl:value-of select="ro_res:RegNo"/>
				</xsl:if>
				<xsl:if test="ro_res:BodyNumber">
					<xsl:text> кузов: </xsl:text>
					<xsl:value-of select="ro_res:BodyNumber"/>
				</xsl:if>
				<xsl:if test="ro_res:ChassisNumber">
					<xsl:text> шасси: </xsl:text>
					<xsl:value-of select="ro_res:ChassisNumberr"/>
				</xsl:if>
				<xsl:if test="ro_res:EngineNumber">
					<xsl:text> двигатель: </xsl:text>
					<xsl:value-of select="ro_res:EngineNumber"/>
				</xsl:if>
				<xsl:if test="ro_res:Model">
					<xsl:text> модель: </xsl:text>
					<xsl:value-of select="ro_res:Model"/>
				</xsl:if>
				<xsl:if test="ro_res:Color">
					<xsl:text> цвет: </xsl:text>
					<xsl:value-of select="ro_res:Color"/>
				</xsl:if>
				<xsl:if test="ro_res:Foundation">
					<xsl:text> основание: </xsl:text>
					<xsl:value-of select="ro_res:Foundation"/>
				</xsl:if>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа ro_res:RestrictionsType -->
	<xsl:template match="ro_res:Restrictions">
		<!--div class="title marg-top">Ограничение</div-->
		<table class="bordered w190">
			<tbody>
				<!--tr class="title">
					<td class="graphMain bordered">ID</td>
					<td class="graphMain bordered">кузов</td>
					<td class="graphMain bordered">шасси</td>
					<td class="graphMain bordered">двигатель</td>
					<td class="graphMain bordered">Гос. рег. знак</td>
					<td class="graphMain bordered">Модель</td>
					<td class="graphMain bordered">Цвет</td>
					<td class="graphMain bordered">Описание</td>
				</tr-->
				<xsl:for-each select="ro_res:Restriction">
					<xsl:apply-templates select="."/>
				</xsl:for-each>
			</tbody>
		</table>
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
