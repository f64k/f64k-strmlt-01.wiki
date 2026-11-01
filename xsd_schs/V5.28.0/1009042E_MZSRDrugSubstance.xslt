<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:mzsrds="urn:customs.ru:Information:SQDocuments:MZSRDrugSubstance:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<!-- Шаблон для типа MZSRDrugSubstanceType -->
	<xsl:template match="mzsrds:MZSRDrugSubstance">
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
										<b>Сведения о государственной регистрации лекарственных средств</b>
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
								<xsl:value-of select="cat_ru:DocumentID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="cat_ru:RefDocumentID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="cat_ru:RefDocumentID"/>
								</td>
							</tr>
						</table>
					</xsl:if-->
					<xsl:if test="mzsrds:Drugs">
						<div class="title marg-top" style="background-color:#999;">Сведения о лекарственном препарате</div>
						<!--table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Идентификатор документа по БД РД</td>
									<td class="graphMain bordered">Сведения о регистрации лекарственного препарата</td>
									<td class="graphMain bordered">Дата включения в государственный реестр лекарственных средств</td>
									<td class="graphMain bordered">Производитель лекарственного препарата</td>
									<td class="graphMain bordered">Международное непатентованное или группировочное, или химическое наименование лекарственного препарата</td>
									<td class="graphMain bordered">Торговое наименование </td>
									<td class="graphMain bordered">Лекарственная форма с указанием дозировки лекарственного препарата и его количества в потребительской упаковке</td>
									<td class="graphMain bordered">Держатель или владелец регистрационного удостоверения лекарственного препарата</td>
									<td class="graphMain bordered">Качественный состав и количественный состав действующих веществ и качественный состав вспомогательных веществ лекарственного препарата</td>
									<td class="graphMain bordered">Информация обо всех разрешенных видах вторичной (потребительской) упаковки</td>
									<td class="graphMain bordered">Наличие в лекарственном препарате наркотических средств, психотропных веществ и их прекурсоров, подлежащих контролю в Российской Федерации</td>
									<td class="graphMain bordered">Сведения о подаче заявления о внесении изменений в документы, содержащиеся в регистрационном досье на лекарственный препарат</td>
								</tr-->
								<xsl:for-each select="mzsrds:Drugs">
									<xsl:if test="position()!=1"><br/><hr/><br/></xsl:if>
									<xsl:apply-templates select=".">
										<xsl:with-param name="wdth" select="$w"/>
									</xsl:apply-templates>
								</xsl:for-each>
							<!--/tbody>
						</table-->
					</xsl:if>
					<xsl:if test="mzsrds:Substance">
						<div class="title marg-top" style="background-color:#999;">Сведения о фармацевтической субстанции</div>
						<!--table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Идентификатор документа по БД РД</td>
									<td class="graphMain bordered">Сведения о регистрации</td>
									<td class="graphMain bordered">Наименование фармацевтической субстанции (международное непатентованное или группировочное или химическое и торговое наименования)</td>
									<td class="graphMain bordered">Дата включения в государственный реестр лекарственных средств</td>
									<td class="graphMain bordered">Производитель фармацевтической субстанции</td>
									<td class="graphMain bordered">Номер фармакопейной статьи или в случае ее отсутствия номер нормативной документации либо нормативного документа</td>
									<td class="graphMain bordered">Наличие фармацевтической субстанции в перечне наркотических средств, психотропных веществ и их прекурсоров, подлежащих контролю в Российской Федерации</td>
								</tr-->
								<xsl:for-each select="mzsrds:Substance">
									<xsl:if test="position()!=1"><br/><hr/><br/></xsl:if>
									<xsl:apply-templates select=".">
										<xsl:with-param name="wdth" select="$w"/>
									</xsl:apply-templates>
								</xsl:for-each>
							<!--/tbody>
						</table-->
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:KGOrganizationFeaturesType -->
	<xsl:template match="RUScat_ru:KGOrganizationFeatures">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:KGINN">
				<table>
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
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код Общереспубликанского классификатора предприятий и организаций (ОКПО) для юридических лиц и индивидуальных предпринимателей</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:KGOKPO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RAOrganizationFeaturesType -->
	<xsl:template match="RUScat_ru:RAOrganizationFeatures">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:UNN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Учетный номер налогоплательщика (УНН)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:UNN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:SocialServiceNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номерной знак общественных услуг (НЗОУ)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:SocialServiceNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:SocialServiceCertificate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер справки об отсутствии номерного знака общественных услуг (НЗОУ)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:SocialServiceCertificate"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RBOrganizationFeaturesType -->
	<xsl:template match="RUScat_ru:RBOrganizationFeatures">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:UNP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Учетный номер плательщика (УНП)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:UNP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:RBIdentificationNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификационный номер физического лица</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:RBIdentificationNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RFOrganizationFeaturesType -->
	<xsl:template match="RUScat_ru:RFOrganizationFeatures">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:OGRN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ОГРН/ОГРНИП</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:OGRN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:KPP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">КПП</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:KPP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RKOrganizationFeaturesType -->
	<xsl:template match="RUScat_ru:RKOrganizationFeatures">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:BIN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Бизнес-идентификационный номер (БИН)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:BIN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:IIN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Индивидуальный идентификационный номер (ИИН)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:IIN"/>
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
	<!-- Шаблон для типа cat_ru:ITNKZType -->
	<xsl:template match="cat_ru:ITN">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Категория лица. Двухзначный цифровой код категории лица согласно учредительным документам или свидетельству о регистрации в качестве индивидуального предпринимателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:CategoryCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код КАТО. Двухзначный код КАТО в соответствии с классификатором кодов административно-территориальных объектов</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:KATOCode"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:RNN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">РНН. Регистрационный налоговый номер, присваиваемый налоговыми органами Республики Казахстан</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:RNN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:ITNReserv">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Резерв для ИТН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:ITNReserv"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа mzsrds:DrugsType -->
	<xsl:template match="mzsrds:Drugs">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="mzsrds:BDRDID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%; background-color: #aaa;">Идентификатор документа по БД РД</td>
						<td class="value graphMain" style="width:50%; background-color: #aaa;">
							<xsl:value-of select="mzsrds:BDRDID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="mzsrds:Registration">
				<div class="title marg-top">Сведения о регистрации лекарственного препарата</div>
				<xsl:apply-templates select="mzsrds:Registration">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</xsl:if>
			
			<xsl:if test="mzsrds:RegistryEnterDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата включения в государственный реестр лекарственных средств</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date"><xsl:with-param name="dateIn" select="mzsrds:RegistryEnterDate"/></xsl:call-template>
						</td>
					</tr>
				</table>
			</xsl:if>

			<xsl:if test="mzsrds:Producer">
				<div class="title marg-top">Производитель лекарственного препарата</div>
				<xsl:apply-templates select="mzsrds:Producer">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</xsl:if>

			<xsl:if test="mzsrds:ChemistryName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Международное непатентованное или группировочное, или химическое наименование лекарственного препарата</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="mzsrds:ChemistryName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="mzsrds:Form">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Торговое наименование </td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="mzsrds:Form"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="mzsrds:Form">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Лекарственная форма с указанием дозировки лекарственного препарата и его количества в потребительской упаковке</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="mzsrds:Form"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="mzsrds:RegistryCertificateOwner">
				<div class="title marg-top">Держатель или владелец регистрационного удостоверения лекарственного препарата</div>
				<xsl:apply-templates select="mzsrds:RegistryCertificateOwner">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</xsl:if>
			
			<xsl:if test="mzsrds:ActionSubstanceContent">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Качественный состав и количественный состав действующих веществ и качественный состав вспомогательных веществ лекарственного препарата</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="mzsrds:ActionSubstanceContent"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="mzsrds:Packing">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Информация обо всех разрешенных видах вторичной (потребительской) упаковки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="mzsrds:Packing"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="mzsrds:DrugsPresence">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наличие в лекарственном препарате наркотических средств, психотропных веществ и их прекурсоров, подлежащих контролю в Российской Федерации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="mzsrds:DrugsPresence"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="mzsrds:ChangesDeclaration">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Сведения о подаче заявления о внесении изменений в документы, содержащиеся в регистрационном досье на лекарственный препарат</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="mzsrds:ChangesDeclaration"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:RUOrganizationNameAddrType -->
	<xsl:template match="mzsrds:Producer">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="RUScat_ru:OrganizationName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование организации / ФИО физического лица</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="RUScat_ru:OrganizationName">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:ShortName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Краткое наименование организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="RUScat_ru:ShortName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:OrganizationLanguage">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код языка для заполнения наименования </td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="RUScat_ru:OrganizationLanguage"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:RFOrganizationFeatures">
				<div class="title marg-top">Сведения об организации</div>
				<div>
					<xsl:apply-templates select="RUScat_ru:RFOrganizationFeatures">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="RUScat_ru:RKOrganizationFeatures">
				<div class="title marg-top">Сведения об организации. Особенности Республики Казахстан</div>
				<div>
					<xsl:apply-templates select="RUScat_ru:RKOrganizationFeatures">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="RUScat_ru:RBOrganizationFeatures">
				<div class="title marg-top">Сведения об организации. Особенности Республики Беларусь</div>
				<div>
					<xsl:apply-templates select="RUScat_ru:RBOrganizationFeatures">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="RUScat_ru:RAOrganizationFeatures">
				<div class="title marg-top">Сведения об организации. Особенности Республики Армения</div>
				<div>
					<xsl:apply-templates select="RUScat_ru:RAOrganizationFeatures">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="RUScat_ru:KGOrganizationFeatures">
				<div class="title marg-top">Сведения об организации. Особенности Кыргызской Республики</div>
				<div>
					<xsl:apply-templates select="RUScat_ru:KGOrganizationFeatures">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="RUScat_ru:Address">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Юридический адрес</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="RUScat_ru:Address"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа mzsrds:RegistrationDrugsType -->
	<xsl:template match="mzsrds:Registration">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="mzsrds:RegistryEnterDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата включения в государственный реестр лекарственных средств</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="mzsrds:RegistryEnterDate"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="mzsrds:StateRegistryDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата государственной регистрации лекарственного препарата</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="mzsrds:StateRegistryDate"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="mzsrds:StateRegistryNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Регистрационный номер лекарственного препарата</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="mzsrds:StateRegistryNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="mzsrds:StateRegistryExclusionNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата отмены государственной регистрации лекарственного препарата</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="mzsrds:StateRegistryExclusionNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="mzsrds:RegStatus">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Статус регистрационного удостоверения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="mzsrds:RegStatus=1">
									<xsl:text>Действующее</xsl:text>
								</xsl:when>
								<xsl:when test="mzsrds:RegStatus=2">
									<xsl:text>Приостановленное</xsl:text>
								</xsl:when>
								<xsl:when test="mzsrds:RegStatus=3">
									<xsl:text>Аннулированное</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="mzsrds:RegStatus"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>

	<!-- Шаблон для типа RUScat_ru:RUOrganizationNameAddrType -->
	<xsl:template match="mzsrds:RegistryCertificateOwner">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="RUScat_ru:OrganizationName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование организации / ФИО физического лица</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="RUScat_ru:OrganizationName">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:ShortName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Краткое наименование организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="RUScat_ru:ShortName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:OrganizationLanguage">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код языка для заполнения наименования </td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="RUScat_ru:OrganizationLanguage"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:RFOrganizationFeatures">
				<div class="title marg-top">Сведения об организации</div>
				<div>
					<xsl:apply-templates select="RUScat_ru:RFOrganizationFeatures">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="RUScat_ru:RKOrganizationFeatures">
				<div class="title marg-top">Сведения об организации. Особенности Республики Казахстан</div>
				<div>
					<xsl:apply-templates select="RUScat_ru:RKOrganizationFeatures">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="RUScat_ru:RBOrganizationFeatures">
				<div class="title marg-top">Сведения об организации. Особенности Республики Беларусь</div>
				<div>
					<xsl:apply-templates select="RUScat_ru:RBOrganizationFeatures">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="RUScat_ru:RAOrganizationFeatures">
				<div class="title marg-top">Сведения об организации. Особенности Республики Армения</div>
				<div>
					<xsl:apply-templates select="RUScat_ru:RAOrganizationFeatures">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="RUScat_ru:KGOrganizationFeatures">
				<div class="title marg-top">Сведения об организации. Особенности Кыргызской Республики</div>
				<div>
					<xsl:apply-templates select="RUScat_ru:KGOrganizationFeatures">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="RUScat_ru:Address">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Юридический адрес</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="RUScat_ru:Address"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа mzsrds:SubstanceType -->
	<xsl:template match="mzsrds:Substance">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
				
				<xsl:if test="mzsrds:BDRDID">
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%; background-color: #aaa;">Идентификатор документа по БД РД</td>
							<td class="value graphMain" style="width:50%; background-color: #aaa;">
								<xsl:value-of select="mzsrds:BDRDID"/>
							</td>
						</tr>
					</table>
				</xsl:if>
				
				<xsl:if test="mzsrds:Registration">
					<div class="title marg-top">Сведения о регистрации</div>
					<xsl:apply-templates select="mzsrds:Registration">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</xsl:if>
				
				<xsl:if test="mzsrds:ChemistryName">
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Наименование фармацевтической субстанции (международное непатентованное или группировочное или химическое и торговое наименования)</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="mzsrds:ChemistryName"/>
							</td>
						</tr>
					</table>
				</xsl:if>
				
				<xsl:if test="mzsrds:RegistryEnterDate">
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата включения в государственный реестр лекарственных средств</td>
							<td class="value graphMain" style="width:50%">
								<xsl:call-template name="russian_date"><xsl:with-param name="dateIn" select="mzsrds:RegistryEnterDate"/></xsl:call-template>
							</td>
						</tr>
					</table>
				</xsl:if>
				
				<xsl:if test="mzsrds:Producer">
					<div class="title marg-top">Производитель фармацевтической субстанции</div>
					<xsl:apply-templates select="mzsrds:Producer">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</xsl:if>
				
				<xsl:if test="mzsrds:FS_ND">
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Номер фармакопейной статьи или в случае ее отсутствия номер нормативной документации либо нормативного документа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="mzsrds:FS_ND"/>
							</td>
						</tr>
					</table>
				</xsl:if>
				
				<xsl:if test="mzsrds:DrugPresence">
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Наличие фармацевтической субстанции в перечне наркотических средств, психотропных веществ и их прекурсоров, подлежащих контролю в Российской Федерации</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="mzsrds:DrugPresence"/>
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
</xsl:stylesheet>
