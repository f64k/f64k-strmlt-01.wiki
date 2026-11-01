<?xml version="1.0" encoding="UTF-8"?>
<!--Проект приказа ФТС России "Об утверждении формы решения о классификации товара в соответствии с единой Товарной номенклатурой внешнеэкономической деятельности Евразийского экономического союза, формы решения об изменении решения о классификации товара в соответствии с единой Товарной номенклатурой внешнеэкономической деятельности Евразийского экономического союза, порядков их заполнения, а также порядков и сроков принятия указанных решений" 
Приложение №1 (DCGType=0) 
Приказ ФТС России от 31.01.2019 №156 "Об утверждении формы решения о классификации товара в соответствии с единой Товарной номенклатурой внешнеэкономической деятельности Евразийского экономического союза, формы решения об изменении решения о классификации товара в соответствии с единой Товарной номенклатурой внешнеэкономической деятельности Евразийского экономического союза, порядков их заполнения, а также порядков и сроков принятия указанных решений" 
Приложение №1 (DCGType=1)-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.27.0" xmlns:dcg="urn:customs.ru:Information:CustomsDocuments:DecisionClassGood:5.27.0">
	<xsl:output encoding="UTF-8" indent="yes" method="html" version="5.0"/>
	<xsl:template match="dcg:DecisionClassGood">
		<html>
			<head>
				<meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
				<title>Решение по классификации товара по ТН ВЭД ЕАЭС</title>
				<style type="text/css">
					body
					{text-align: center;
					background: #cccccc;}

					.page
					{width: 210mm;
					/*height: 297mm;*/
					margin-top: 6pt;
					margin-bottom: 6pt;
					padding: 10mm;
					padding-left: 20mm;
					background: #ffffff;
					border: solid 1pt #000000;}

					.page1
					{/*width: 297mm;*/
					/*height: 297mm;*/
					margin-top: 6pt;
					margin-bottom: 6pt;
					padding: 10mm;
					background: #ffffff;
					border: solid 1pt #000000;}

					.space
					{width: 30px;}

					.marg-top
					{margin-top: 3mm;
					font-weight: bold;}

					.spec_column
					{border-bottom: 0px; 
					border-left: 0px; 
					border-right: 0px; 
					font-size: 10pt;}

					.header
					{ont-weight: bold;}

					.docs td
					{padding: 5px}

					.goods tr td
					{vertical-align: top;
					padding: 5px;}

					.main tr td
					{vertical-align: top;}

					.content
					{margin-top:10px; 
					margin-left: 15px;
					margin-bottom: 15px;}

					.bordered
					{border-bottom: 1px solid;}

					.border
					{border: 1px solid;}

					.value
					{border-bottom: solid 1px black;
					font-style: italic;
					vertical-align: bottom;}
				</style>
			</head>
			<body>
				<div class="page">
					<xsl:if test="dcg:DCGType='false' or dcg:DCGType='0'">
						<font face="Times new roman" size="5">
								<xsl:text>МИНИСТЕРСТВО ФИНАНСОВ РОССИЙСКОЙ ФЕДЕРАЦИИ</xsl:text><br/><br/><xsl:text>ФЕДЕРАЛЬНАЯ ТАМОЖЕННАЯ СЛУЖБА</xsl:text>
						</font>
						<br/>
						<br/>
					</xsl:if>
					<h3 align="center">
						<xsl:text>РЕШЕНИЕ</xsl:text><br/><xsl:text>О КЛАССИФИКАЦИИ ТОВАРА В СООТВЕТСТВИИ С ЕДИНОЙ ТОВАРНОЙ</xsl:text><br/><xsl:text>НОМЕНКЛАТУРОЙ ВНЕШНЕЭКОНОМИЧЕСКОЙ ДЕЯТЕЛЬНОСТИ ЕВРАЗИЙСКОГО ЭКОНОМИЧЕСКОГО СОЮЗА</xsl:text>
					</h3>
					<table class="main" border="1" style="border:0; border-collapse:collapse; margin: -5px; width:100%">
						<tr>
							<td width="50%">
								1. Наименование таможенного органа, принявшего решение о классификации товара<br/>
								<div class="content">
									<xsl:value-of select="dcg:Customs/dcg:Code"/>
									<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
									<xsl:value-of select="dcg:Customs/dcg:OfficeName"/>
								</div>
							</td>
							<td width="50%">
								<xsl:if test="dcg:DCGType='false' or dcg:DCGType='0'">2. Полное наименование либо Ф.И.О (отчество при наличии) декларанта</xsl:if>
								<xsl:if test="dcg:DCGType='true' or dcg:DCGType='1'">2. Сведения о декларанте</xsl:if>
								<div class="content">
									<xsl:if test="dcg:Declarant/cat_ru:OrganizationName">
										<xsl:value-of select="dcg:Declarant/cat_ru:OrganizationName"/>
										<br/>
									</xsl:if>
									<xsl:if test="dcg:Declarant/cat_ru:ShortName and not(dcg:Declarant/cat_ru:OrganizationName)">
										<xsl:value-of select="dcg:Declarant/cat_ru:ShortName"/>
										<br/>
									</xsl:if>
									<xsl:if test="dcg:DCGType='false' or dcg:DCGType='0'">
										<xsl:if test="dcg:Declarant/RUScat_ru:CommunicationDetails">
											<xsl:apply-templates mode="details" select="dcg:Declarant/RUScat_ru:CommunicationDetails"/>
											<br/>
										</xsl:if>
									</xsl:if>
									<xsl:if test="dcg:Declarant/RUScat_ru:SubjectAddressDetails">
										<xsl:for-each select="dcg:Declarant/RUScat_ru:SubjectAddressDetails">
											<table>
												<tbody>
													<xsl:if test="RUScat_ru:PostalCode">
														<tr>
															<td>Почтовый индекс</td>
															<td>
																<xsl:value-of select="RUScat_ru:PostalCode"/>
															</td>
														</tr>
													</xsl:if>
													<tr>
														<td>Адрес</td>
														<td>
															<xsl:choose>
																<xsl:when test="RUScat_ru:AddressText">
																	<xsl:value-of select="RUScat_ru:AddressText"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:if test="RUScat_ru:CounryName">
																		<xsl:value-of select="RUScat_ru:CounryName"/>
																		<xsl:text disable-output-escaping="yes">,&amp;nbsp;</xsl:text>
																	</xsl:if>
																	<xsl:if test="RUScat_ru:Region">
																		<xsl:value-of select="RUScat_ru:Region"/>
																		<xsl:text disable-output-escaping="yes">,&amp;nbsp;</xsl:text>
																	</xsl:if>
																	<xsl:if test="RUScat_ru:District">
																		<xsl:value-of select="RUScat_ru:District"/>
																		<xsl:text disable-output-escaping="yes">,&amp;nbsp;</xsl:text>
																	</xsl:if>
																	<xsl:if test="RUScat_ru:Town">
																		<xsl:value-of select="RUScat_ru:Town"/>
																		<xsl:text disable-output-escaping="yes">,&amp;nbsp;</xsl:text>
																	</xsl:if>
																	<xsl:if test="RUScat_ru:City">
																		<xsl:value-of select="RUScat_ru:City"/>
																		<xsl:text disable-output-escaping="yes">,&amp;nbsp;</xsl:text>
																	</xsl:if>
																	<xsl:if test="RUScat_ru:StreetHouse">
																		<xsl:value-of select="RUScat_ru:StreetHouse"/>
																		<xsl:text disable-output-escaping="yes">,&amp;nbsp;</xsl:text>
																	</xsl:if>
																	<xsl:if test="RUScat_ru:House">
																		<xsl:value-of select="RUScat_ru:House"/>
																		<xsl:text disable-output-escaping="yes">,&amp;nbsp;</xsl:text>
																	</xsl:if>
																	<xsl:if test="RUScat_ru:Room">
																		<xsl:value-of select="RUScat_ru:Room"/>
																		<xsl:text disable-output-escaping="yes">,&amp;nbsp;</xsl:text>
																	</xsl:if>
																</xsl:otherwise>
															</xsl:choose>
														</td>
													</tr>
												</tbody>
											</table>
										</xsl:for-each>
									</xsl:if>
									<xsl:if test="dcg:Declarant/RUScat_ru:IdentityCard">
										<br/>
										<xsl:apply-templates select="dcg:Declarant/RUScat_ru:IdentityCard"/>
									</xsl:if>
									<xsl:if test="dcg:Declarant/RUScat_ru:PersonId">
										<br/>
										Уникальный идентификатор физического лица <xsl:value-of select="dcg:Declarant/RUScat_ru:PersonId"/>
									</xsl:if>
									<xsl:if test="dcg:Declarant/cat_ru:RFOrganizationFeatures/cat_ru:INN">
										<br/>
										ИНН <xsl:value-of select="dcg:Declarant/cat_ru:RFOrganizationFeatures/cat_ru:INN"/>
									</xsl:if>
									<xsl:if test="dcg:Declarant/cat_ru:RFOrganizationFeatures/cat_ru:KPP">
										<br/>
										КПП <xsl:value-of select="dcg:Declarant/cat_ru:RFOrganizationFeatures/cat_ru:KPP"/>
									</xsl:if>
									<xsl:if test="dcg:DCGType='false' or dcg:DCGType='0'">
										<xsl:if test="dcg:Declarant/cat_ru:RFOrganizationFeatures/cat_ru:OGRN">
											<br/>
											ОГРН/ОГРНИП <xsl:value-of select="dcg:Declarant/cat_ru:RFOrganizationFeatures/cat_ru:OGRN"/>
										</xsl:if>
									</xsl:if>
									<!--xsl:for-each select="dcg:Declarant/dcg:BranchDescription">
										<br/>
										<span class="graph">Сведения об обособленном подразделении:</span>&#160;<xsl:if test="cat_ru:OrganizationName">
											<xsl:value-of select="cat_ru:OrganizationName"/>
											<br/>
										</xsl:if>
										<xsl:if test="cat_ru:ShortName and not(cat_ru:OrganizationName)">
											<xsl:value-of select="cat_ru:ShortName"/>
											<br/>
										</xsl:if>
										<xsl:if test="cat_ru:Address">
											<xsl:apply-templates select="cat_ru:Address"/>
										</xsl:if>
									</xsl:for-each-->
									<br/>
									<xsl:if test="dcg:DCGType='false' or dcg:DCGType='0'">
										<xsl:if test="dcg:Declarant/dcg:SeparateDivision/cat_ru:OrganizationName">
											<br/>
											Обособленное подразделение:
											<br/>
											<xsl:value-of select="dcg:Declarant/dcg:SeparateDivision/cat_ru:OrganizationName"/>
											<br/>
										</xsl:if>
										<xsl:if test="dcg:Declarant/dcg:SeparateDivision/cat_ru:ShortName and not(dcg:Declarant/dcg:SeparateDivision/cat_ru:OrganizationName)">
											<xsl:value-of select="dcg:Declarant/dcg:SeparateDivision/cat_ru:ShortName"/>
											<br/>
										</xsl:if>
										<xsl:if test="dcg:Declarant/dcg:SeparateDivision/RUScat_ru:CommunicationDetails">
											<xsl:apply-templates mode="details" select="dcg:Declarant/dcg:SeparateDivision/RUScat_ru:CommunicationDetails"/>
											<br/>
										</xsl:if>
										<xsl:if test="dcg:Declarant/dcg:SeparateDivision/RUScat_ru:SubjectAddressDetails">
											<xsl:for-each select="dcg:Declarant/dcg:SeparateDivision/RUScat_ru:SubjectAddressDetails">
												<table>
													<tbody>
														<xsl:if test="RUScat_ru:PostalCode">
															<tr>
																<td>Почтовый индекс</td>
																<td>
																	<xsl:value-of select="RUScat_ru:PostalCode"/>
																</td>
															</tr>
														</xsl:if>
														<tr>
															<td>Адрес</td>
															<td>
																<xsl:choose>
																	<xsl:when test="RUScat_ru:AddressText">
																		<xsl:value-of select="RUScat_ru:AddressText"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:if test="RUScat_ru:CounryName">
																			<xsl:value-of select="RUScat_ru:CounryName"/>
																			<xsl:text disable-output-escaping="yes">,&amp;nbsp;</xsl:text>
																		</xsl:if>
																		<xsl:if test="RUScat_ru:Region">
																			<xsl:value-of select="RUScat_ru:Region"/>
																			<xsl:text disable-output-escaping="yes">,&amp;nbsp;</xsl:text>
																		</xsl:if>
																		<xsl:if test="RUScat_ru:District">
																			<xsl:value-of select="RUScat_ru:District"/>
																			<xsl:text disable-output-escaping="yes">,&amp;nbsp;</xsl:text>
																		</xsl:if>
																		<xsl:if test="RUScat_ru:Town">
																			<xsl:value-of select="RUScat_ru:Town"/>
																			<xsl:text disable-output-escaping="yes">,&amp;nbsp;</xsl:text>
																		</xsl:if>
																		<xsl:if test="RUScat_ru:City">
																			<xsl:value-of select="RUScat_ru:City"/>
																			<xsl:text disable-output-escaping="yes">,&amp;nbsp;</xsl:text>
																		</xsl:if>
																		<xsl:if test="RUScat_ru:StreetHouse">
																			<xsl:value-of select="RUScat_ru:StreetHouse"/>
																			<xsl:text disable-output-escaping="yes">,&amp;nbsp;</xsl:text>
																		</xsl:if>
																		<xsl:if test="RUScat_ru:House">
																			<xsl:value-of select="RUScat_ru:House"/>
																			<xsl:text disable-output-escaping="yes">,&amp;nbsp;</xsl:text>
																		</xsl:if>
																		<xsl:if test="RUScat_ru:Room">
																			<xsl:value-of select="RUScat_ru:Room"/>
																			<xsl:text disable-output-escaping="yes">,&amp;nbsp;</xsl:text>
																		</xsl:if>
																	</xsl:otherwise>
																</xsl:choose>
															</td>
														</tr>
													</tbody>
												</table>
											</xsl:for-each>
										</xsl:if>
										<xsl:if test="dcg:Declarant/dcg:SeparateDivision/cat_ru:RFOrganizationFeatures/cat_ru:INN">
											<br/>
											ИНН <xsl:value-of select="dcg:Declarant/dcg:SeparateDivision/cat_ru:RFOrganizationFeatures/cat_ru:INN"/>
										</xsl:if>
										<xsl:if test="dcg:Declarant/dcg:SeparateDivision/cat_ru:RFOrganizationFeatures/cat_ru:KPP">
											<br/>
											КПП <xsl:value-of select="dcg:Declarant/dcg:SeparateDivision/cat_ru:RFOrganizationFeatures/cat_ru:KPP"/>
										</xsl:if>
										<!--xsl:if test="dcg:Declarant/dcg:SeparateDivision/cat_ru:RFOrganizationFeatures/cat_ru:OGRN">
											<br/>
											ОГРН/ОГРНИП <xsl:value-of select="dcg:Declarant/dcg:SeparateDivision/cat_ru:RFOrganizationFeatures/cat_ru:OGRN"/>
										</xsl:if-->
									</xsl:if>
								</div>
							</td>
						</tr>
						<tr>
							<td>
								3. Регистрационный номер решения о классификации товара
								<div class="content">
									<xsl:text>РКТ-</xsl:text>
									<xsl:value-of select="dcg:RegistrationNumber/dcg:CustomsCode"/>
									<xsl:text>-</xsl:text>
									<xsl:value-of select="substring(dcg:RegistrationNumber/dcg:Date,3,2)"/>
									<xsl:text>/</xsl:text>
									<xsl:value-of select="dcg:RegistrationNumber/dcg:SerialNumber"/>
									<xsl:if test="dcg:RegistrationNumber/dcg:DocKind">
										<!--xsl:text>/</xsl:text-->
										<xsl:value-of select="dcg:RegistrationNumber/dcg:DocKind"/>
									</xsl:if>
								</div>
							</td>
							<td>
								4. Дата принятия решения о классификации товара
								<div align="center" class="content">
									<xsl:if test="dcg:DCGType='false' or dcg:DCGType='0'">
										<xsl:for-each select="dcg:RegistrationNumber/dcg:Date">
											<xsl:call-template name="russian_date"/>
										</xsl:for-each>
									</xsl:if>
									<xsl:if test="dcg:DCGType='true' or dcg:DCGType='1'">
										<xsl:text disable-output-escaping="yes">&amp;nbsp;&amp;nbsp;</xsl:text>
										<xsl:for-each select="dcg:RegistrationNumber/dcg:Date">
											<xsl:call-template name="Date"/>
										</xsl:for-each>
										<xsl:text disable-output-escaping="yes">&amp;nbsp;&amp;nbsp;</xsl:text>
									</xsl:if>
								</div>
							</td>
						</tr>
						<tr>
							<td style="border-bottom:0">5. Наименование товара<bt/><br/>
								<br/>
								<xsl:for-each select="dcg:Goods/dcg:GoodDescription">
									<xsl:value-of select="."/>
								</xsl:for-each>
							</td>
							<td style="border-bottom:0">6. Десятизначный классификационный код товара в соответствии с единой Товарной номенклатурой внешнеэкономической деятельности Евразийского экономического союза<br/>
								<xsl:if test="dcg:TNVEDCode">
									<br/>
									<xsl:call-template name="TNVEDCode">
										<xsl:with-param name="str" select="dcg:TNVEDCode"/>
									</xsl:call-template>
								</xsl:if>
							</td>
						</tr>
						<!--xsl:for-each select="dcg:Goods">
							<tr>
								<td style="padding-left:15px; padding-top:5px; border-top:0; border-bottom:0;" valign="top">
									<xsl:for-each select="dcg:GoodDescription">
										<xsl:value-of select="."/>
									</xsl:for-each>
								</td>
								<td style="padding-left:15px; padding-top:5px; border-top:0; border-bottom:0">
									<xsl:call-template name="TNVEDCode">
										<xsl:with-param name="str" select="../dcg:TNVEDCode"/>
									</xsl:call-template>
								</td>
							</tr>
						</xsl:for-each-->
						<tr>
							<td colspan="2">
								<xsl:text>7. Сведения, необходимые для классификации товара </xsl:text>
								<div class="content">
									<table border="0">
										<tbody>
											<xsl:for-each select="dcg:Goods">
												<!--tr>
													<td>
														<xsl:apply-templates select="dcg:GoodDescription"/>
														<br/><br/>
													</td>
												</tr-->
												<xsl:if test="dcg:AdditionalInformation">
													<tr>
														<td>
															<xsl:for-each select="dcg:AdditionalInformation">
																<xsl:value-of select="."/>
															</xsl:for-each>
														</td>
													</tr>
												</xsl:if>
												<xsl:for-each select="dcg:GoodsInformation">
													<tr>
														<td>
															<xsl:for-each select="*[local-name()='Manufacturer' or local-name()='TradeMark' or local-name()='GoodsMark' or local-name()='GoodsModel' or local-name()='GoodsMarking' or local-name()='GoodsStandard' or local-name()='GoodsSort' or local-name()='WoodDescriptionDetails' or local-name()='Dimensions' or local-name()='DateIssue' or local-name()='SerialNumber']">
																<xsl:if test="local-name()='Manufacturer'">
																	<xsl:text>производитель: </xsl:text>
																</xsl:if>
																<xsl:if test="local-name()='GoodsMark'">
																	<xsl:text>марка: </xsl:text>
																</xsl:if>
																<xsl:if test="local-name()='GoodsModel'">
																	<xsl:text>модель: </xsl:text>
																</xsl:if>
																<xsl:if test="local-name()='GoodsSort'">
																	<xsl:text>сорт: </xsl:text>
																</xsl:if>
																<xsl:if test="local-name()='GoodsMarking'">
																	<xsl:text>артикул: </xsl:text>
																</xsl:if>
																<xsl:if test="local-name()='TradeMark'">
																	<xsl:text>товарный знак: </xsl:text>
																</xsl:if>
																<xsl:if test="local-name()='GoodsStandard'">
																	<xsl:text>ГОСТ/ТУ: </xsl:text>
																</xsl:if>
																<xsl:if test="position()!=1 and local-name()!='SerialNumber'"><xsl:text> </xsl:text></xsl:if>
																<xsl:choose>
																	<xsl:when test="local-name()='WoodDescriptionDetails'">
																		<xsl:apply-templates mode="WoodDescriptionDetails" select="."/>
																	</xsl:when>
																	<xsl:when test="local-name()='DateIssue'">
																		<xsl:text>дата выпуска: </xsl:text>
																		<xsl:call-template name="russian_date">
																			<xsl:with-param name="dateIn" select="."/>
																		</xsl:call-template> 
																	</xsl:when>
																	<xsl:when test="local-name()='Dimensions'">
																		<xsl:text>размеры: </xsl:text>
																		<xsl:apply-templates mode="Dimensions" select="."/>
																	</xsl:when>
																	<xsl:when test="local-name()='SerialNumber' and not(preceding-sibling::*[local-name()='SerialNumber'])">
																		<xsl:if test="position()!=1"><xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text></xsl:if>
																		<!--для unbounted элемента SerialNumber выведем сразу все, как только всетретили первый (это надо, чтобы не делать лишних пробелов между ними)-->
																		<xsl:apply-templates select="../*[local-name()='SerialNumber']"/>
																		<!--xsl:for-each select="../*[local-name()='SerialNumber']">
																			<xsl:value-of select="."/>
																		</xsl:for-each-->
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:if test="local-name()!='SerialNumber'">
																			<xsl:apply-templates select="."/>
																		</xsl:if>
																	</xsl:otherwise>
																</xsl:choose>
																<xsl:if test="position()!=last()">; </xsl:if>
															</xsl:for-each>
															<xsl:if test="position() = last()"><br/><br/></xsl:if>
														</td>
													</tr>
												</xsl:for-each>
											</xsl:for-each>
										</tbody>
									</table>
								</div>
							</td>
						</tr>
						<tr>
							<td colspan="2">
								<xsl:text>8. Обоснование принятия решения о классификации товара</xsl:text>
								<div class="content">
									<xsl:text>8.1.&#160;Решение принято в соответствии с Основными правилами интерпретации Товарной номенклатуры внешнеэкономической деятельности </xsl:text>
									<u>
										<xsl:choose>
											<xsl:when test="dcg:DecisionClass/dcg:InterpretationRules">
												<xsl:value-of select="dcg:DecisionClass/dcg:InterpretationRules"/>
											</xsl:when>
											<xsl:otherwise>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;</xsl:otherwise>
										</xsl:choose>
									</u>
								</div>
								<div class="content">
									<xsl:text>8.2.&#160;</xsl:text>
									<xsl:for-each select="dcg:DecisionClass/dcg:ExpertDecision">
										<xsl:if test="position()!=1"><br/></xsl:if>
										<xsl:text>Заключение </xsl:text>
										<u>
											<xsl:choose>
												<xsl:when test="dcg:ExpertOrganization">
													<xsl:value-of select="dcg:ExpertOrganization"/>
												</xsl:when>
												<xsl:otherwise>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;</xsl:otherwise>
											</xsl:choose>
										</u> от <u>
											<xsl:choose>
												<xsl:when test="cat_ru:PrDocumentDate">
													<xsl:for-each select="cat_ru:PrDocumentDate">
														<xsl:call-template name="russian_date">
															<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
														</xsl:call-template>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;</xsl:otherwise>
											</xsl:choose>
										</u><xsl:text> №&#160;</xsl:text>
										<u>
											<xsl:choose>
												<xsl:when test="cat_ru:PrDocumentNumber">
													<xsl:value-of select="cat_ru:PrDocumentNumber"/>
												</xsl:when>
												<xsl:otherwise>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;</xsl:otherwise>
											</xsl:choose>
										</u>
									</xsl:for-each>
									<xsl:if test="dcg:DCGType='true' or dcg:DCGType='1'"><xsl:text>*</xsl:text></xsl:if>
								</div>
								<xsl:if test="dcg:DCGType='false' or dcg:DCGType='0'">
									<div class="content">
										<xsl:text>8.3.&#160;</xsl:text>
										<!--xsl:if test="dcg:DecisionClass/dcg:InspectionType!='1' or not(dcg:DecisionClass/dcg:InspectionType)">
											<xsl:text>&#8211;</xsl:text>
										</xsl:if>
										<xsl:if test="dcg:DecisionClass/dcg:InspectionType='1'">
											<xsl:text>Результаты проведения проверки таможенных, иных документов и (или) сведений</xsl:text>
										</xsl:if-->
										<xsl:if test="not(dcg:DecisionClass/dcg:DepartmentalControl)">
											<xsl:text>&#8211;</xsl:text>
										</xsl:if>
										<xsl:if test="dcg:DecisionClass/dcg:DepartmentalControl">
											<xsl:text>Результаты проведения проверки таможенных, иных документов и (или) сведений:</xsl:text>
											<br/>
											<xsl:value-of select="dcg:DecisionClass/dcg:DepartmentalControl"/>
										</xsl:if>
									</div>
									<div class="content">
										<xsl:text>8.4.&#160;</xsl:text>
										<!--xsl:if test="dcg:DecisionClass/dcg:InspectionType!='2' or not(dcg:DecisionClass/dcg:InspectionType)">
											<xsl:text>&#8211;</xsl:text>
										</xsl:if>
										<xsl:if test="dcg:DecisionClass/dcg:InspectionType='2'">
											<xsl:text>Результаты проведения таможенной проверки</xsl:text>
										</xsl:if-->
										<xsl:if test="not(dcg:DecisionClass/dcg:CustomsControl)">
											<xsl:text>&#8211;</xsl:text>
										</xsl:if>
										<xsl:if test="dcg:DecisionClass/dcg:CustomsControl">
											<xsl:text>Результаты проведения таможенной проверки:</xsl:text>
											<br/>
											<xsl:value-of select="dcg:DecisionClass/dcg:CustomsControl"/>
										</xsl:if>
									</div>
								</xsl:if>
							</td>
						</tr>
						<tr>
							<td colspan="2">
								<xsl:text>9. Для служебных отметок </xsl:text>
								<div class="content">
									<xsl:choose>
										<xsl:when test="dcg:Goods/dcg:DTList/dcg:Numeric_TNVEDCode/dcg:IsPartialGood='true' or dcg:Goods/dcg:DTList/dcg:Numeric_TNVEDCode/dcg:IsPartialGood='1' or dcg:Goods/dcg:DTList/dcg:Numeric_TNVEDCode/dcg:IsPartialGood='t'">
											<xsl:choose>
												<xsl:when test="count(dcg:Goods/dcg:DTList)>1 and (dcg:DCGType='false' or dcg:DCGType='0')">
													<xsl:for-each select="dcg:Goods/dcg:DTList/dcg:Numeric_TNVEDCode/dcg:GoodsNumeric">
														<xsl:text>9.1.</xsl:text>
														<xsl:value-of select="position()"/>
														<xsl:text>.</xsl:text>
														<xsl:if test="../dcg:ObjectOrdinal">
															<xsl:text> Накладная № </xsl:text>
															<xsl:value-of select="../dcg:ObjectOrdinal"/>
															<xsl:text>, </xsl:text>
														</xsl:if>
														<xsl:text>&#160;Часть товара №&#160;</xsl:text>
														<span class="value">
															<xsl:text>&#160;&#160;</xsl:text>
															<xsl:value-of select="."/>
															<xsl:text>&#160;&#160;</xsl:text>
														</span>
														<xsl:text> по таможенной декларации № </xsl:text>
														<span class="value">
															<xsl:text>&#160;&#160;</xsl:text>
															<xsl:apply-templates select="../../dcg:DTNum" mode="gtd_num"/>
															<xsl:text>&#160;&#160;</xsl:text>
														</span>
														<br/>
													</xsl:for-each>
												</xsl:when>
												<xsl:when test="count(dcg:Goods/dcg:DTList)>1 and (dcg:DCGType='true' or dcg:DCGType='1')">
													<xsl:for-each select="dcg:Goods/dcg:DTList/dcg:Numeric_TNVEDCode/dcg:GoodsNumeric">
														<xsl:text>9.1.</xsl:text>
														<xsl:value-of select="position()"/>
														<xsl:text>.</xsl:text>
														<xsl:if test="../dcg:ObjectOrdinal">
															<xsl:text> Накладная № </xsl:text>
															<xsl:value-of select="../dcg:ObjectOrdinal"/>
															<xsl:text>, </xsl:text>
														</xsl:if>
														<xsl:text>&#160;Часть товара №&#160;</xsl:text>
														<span class="value">
															<xsl:text>&#160;&#160;</xsl:text>
															<xsl:value-of select="."/>
															<xsl:text>&#160;&#160;</xsl:text>
														</span>
														<xsl:text> по таможенной декларации № </xsl:text>
														<span class="value">
															<xsl:text>&#160;&#160;</xsl:text>
															<xsl:apply-templates select="../../dcg:DTNum" mode="gtd_num"/>
															<xsl:text>&#160;&#160;</xsl:text>
														</span>
														<br/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:text>9.1.</xsl:text>
													<xsl:if test="dcg:Goods/dcg:DTList/dcg:Numeric_TNVEDCode/dcg:ObjectOrdinal">
														<xsl:text> Накладная № </xsl:text>
														<xsl:value-of select="dcg:Goods/dcg:DTList/dcg:Numeric_TNVEDCode/dcg:ObjectOrdinal"/>
														<xsl:text>, </xsl:text>
													</xsl:if>
													<xsl:text>&#160;Часть товара №&#160;</xsl:text>
													<span class="value">
														<xsl:text>&#160;&#160;</xsl:text>
														<xsl:value-of select="dcg:Goods/dcg:DTList/dcg:Numeric_TNVEDCode/dcg:GoodsNumeric"/>
														<xsl:text>&#160;&#160;</xsl:text>
													</span>
													<xsl:text>, № документа (таможенной декларации или другого документа, используемого в качестве таможенной декларации), в котором таможенным органом выявлен неверный классификационный код товара в соответствии с единой Товарной номенклатурой внешнеэкономической деятельности Евразийского экономического союза</xsl:text>
													<span class="value">
														<xsl:text>&#160;&#160;&#160;</xsl:text>
														<xsl:for-each select="dcg:Goods/dcg:DTList/dcg:DTNum">
															<xsl:apply-templates select="." mode="gtd_num"/>
														</xsl:for-each>
														<xsl:text>&#160;&#160;&#160;</xsl:text>
													</span>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:when>
										<xsl:when test="dcg:Goods/dcg:DTList/dcg:Numeric_TNVEDCode/dcg:IsPartialGood='false' or dcg:Goods/dcg:DTList/dcg:Numeric_TNVEDCode/dcg:IsPartialGood='0' or dcg:Goods/dcg:DTList/dcg:Numeric_TNVEDCode/dcg:IsPartialGood='f'">
											<xsl:choose>
												<xsl:when test="count(dcg:Goods/dcg:DTList)>1 and (dcg:DCGType='false' or dcg:DCGType='0')">
													<xsl:for-each select="dcg:Goods/dcg:DTList/dcg:Numeric_TNVEDCode/dcg:GoodsNumeric">
														<xsl:text>9.1.</xsl:text>
														<xsl:value-of select="position()"/>
														<xsl:text>.</xsl:text>
														<xsl:if test="../dcg:ObjectOrdinal">
															<xsl:text> Накладная № </xsl:text>
															<xsl:value-of select="../dcg:ObjectOrdinal"/>
															<xsl:text>, </xsl:text>
														</xsl:if>
														<xsl:text>&#160;Товар №&#160;</xsl:text>
														<span class="value">
															<xsl:text>&#160;&#160;</xsl:text>
															<xsl:value-of select="."/>
															<xsl:text>&#160;&#160;</xsl:text>
														</span>
														<xsl:text> по таможенной декларации № </xsl:text>
														<span class="value">
															<xsl:text>&#160;&#160;</xsl:text>
															<xsl:apply-templates select="../../dcg:DTNum" mode="gtd_num"/>
															<xsl:text>&#160;&#160;</xsl:text>
														</span>
														<br/>
													</xsl:for-each>
												</xsl:when>
												<xsl:when test="count(dcg:Goods/dcg:DTList)>1 and (dcg:DCGType='true' or dcg:DCGType='1')">
													<xsl:for-each select="dcg:Goods/dcg:DTList/dcg:Numeric_TNVEDCode/dcg:GoodsNumeric">
														<xsl:text>9.1.</xsl:text>
														<xsl:value-of select="position()"/>
														<xsl:text>.</xsl:text>
														<xsl:if test="../dcg:ObjectOrdinal">
															<xsl:text> Накладная № </xsl:text>
															<xsl:value-of select="../dcg:ObjectOrdinal"/>
															<xsl:text>, </xsl:text>
														</xsl:if>
														<xsl:text>&#160;Товар №&#160;</xsl:text>
														<span class="value">
															<xsl:text>&#160;&#160;</xsl:text>
															<xsl:value-of select="."/>
															<xsl:text>&#160;&#160;</xsl:text>
														</span>
														<xsl:text> по декларации на товары № </xsl:text>
														<span class="value">
															<xsl:text>&#160;&#160;</xsl:text>
															<xsl:apply-templates select="../../dcg:DTNum" mode="gtd_num"/>
															<xsl:text>&#160;&#160;</xsl:text>
														</span>
														<br/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:text>9.1.</xsl:text>
													<xsl:if test="dcg:Goods/dcg:DTList/dcg:Numeric_TNVEDCode/dcg:ObjectOrdinal">
														<xsl:text> Накладная № </xsl:text>
														<xsl:value-of select="dcg:Goods/dcg:DTList/dcg:Numeric_TNVEDCode/dcg:ObjectOrdinal"/>
														<xsl:text>, </xsl:text>
													</xsl:if>
													<xsl:text>&#160;Товар №&#160;</xsl:text>
													<span class="value">
														<xsl:text>&#160;&#160;</xsl:text>
														<xsl:value-of select="dcg:Goods/dcg:DTList/dcg:Numeric_TNVEDCode/dcg:GoodsNumeric"/>
														<xsl:text>&#160;&#160;</xsl:text>
													</span>
													<xsl:text>, № документа (таможенной декларации или другого документа, используемого в качестве таможенной декларации), в котором таможенным органом выявлен неверный классификационный код товара в соответствии с единой Товарной номенклатурой внешнеэкономической деятельности Евразийского экономического союза</xsl:text>
													<span class="value">
														<xsl:text>&#160;&#160;&#160;</xsl:text>
														<xsl:for-each select="dcg:Goods/dcg:DTList/dcg:DTNum">
															<xsl:apply-templates select="." mode="gtd_num"/>
														</xsl:for-each>
														<xsl:text>&#160;&#160;&#160;</xsl:text>
													</span>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:when>
									</xsl:choose>
								</div>
								<div class="content">
									<xsl:text>9.2.&#160;Заявленный код товара </xsl:text>
									<span class="value">
										<xsl:text>&#160;&#160;&#160;</xsl:text>
											<xsl:for-each select="dcg:Goods/dcg:DTList/dcg:Numeric_TNVEDCode/dcg:TNVEDCode">
												<xsl:call-template name="TNVEDCode">
													<xsl:with-param name="str" select="."/>
												</xsl:call-template>
												<xsl:if test="position()!=last()">, </xsl:if>
											</xsl:for-each>
										<xsl:text>&#160;&#160;&#160;</xsl:text>
									</span> в соответствии с единой Товарной номенклатурой внешнеэкономической деятельности Евразийского экономического союза
									<!--u>
										<xsl:choose>
											<xsl:when test="dcg:Goods//dcg:TNVEDCode">
											<xsl:for-each select="dcg:Goods/dcg:Numeric_TNVEDCode">
												<xsl:value-of select="dcg:TNVEDCode"/>
												<xsl:if test="position()!=last()">, </xsl:if>
											</xsl:for-each>
											</xsl:when>
											<xsl:otherwise>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;</xsl:otherwise>
										</xsl:choose>
									</u>
									<xsl:text> в соответствии с единой Товарной номенклатурой внешнеэкономической деятельности Евразийского экономического союза</xsl:text-->
								</div>
								<xsl:if test="dcg:DCGType='false' or dcg:DCGType='0'">
									<div class="content">
										9.3.&#160;
										<!--xsl:if test="dcg:DecisionClass/dcg:InspectionType!='1' or not(dcg:DecisionClass/dcg:InspectionType)"><xsl:text>&#8211;</xsl:text></xsl:if>
										<xsl:if test="dcg:DecisionClass/dcg:InspectionType='1'">Акт проверки таможенных, иных документов и (или) сведений от 
											<u>
												<xsl:choose>
													<xsl:when test="dcg:DecisionClass/dcg:InspectionDetails/cat_ru:PrDocumentDate">
														<xsl:for-each select="dcg:DecisionClass/dcg:InspectionDetails/cat_ru:PrDocumentDate">
															<xsl:call-template name="russian_date"/>
														</xsl:for-each>
													</xsl:when>
													<xsl:otherwise>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;</xsl:otherwise>
												</xsl:choose>
											</u><xsl:text> №&#160;</xsl:text>
											<u>
												<xsl:choose>
													<xsl:when test="dcg:DecisionClass/dcg:InspectionDetails/cat_ru:PrDocumentNumber">
														<xsl:value-of select="dcg:DecisionClass/dcg:InspectionDetails/cat_ru:PrDocumentNumber"/>
													</xsl:when>
													<xsl:otherwise>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;</xsl:otherwise>
												</xsl:choose>
											</u>
										</xsl:if-->
										<xsl:if test="not(dcg:DecisionClass/dcg:InspectionDetails)"><xsl:text>&#8211;</xsl:text></xsl:if>
										<xsl:if test="dcg:DecisionClass/dcg:InspectionDetails">Акт проверки таможенных, иных документов и (или) сведений от 
											<u>
												<xsl:choose>
													<xsl:when test="dcg:DecisionClass/dcg:InspectionDetails/cat_ru:PrDocumentDate">
														<xsl:for-each select="dcg:DecisionClass/dcg:InspectionDetails/cat_ru:PrDocumentDate">
															<xsl:call-template name="russian_date"/>
														</xsl:for-each>
													</xsl:when>
													<xsl:otherwise>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;</xsl:otherwise>
												</xsl:choose>
											</u><xsl:text> №&#160;</xsl:text>
											<u>
												<xsl:choose>
													<xsl:when test="dcg:DecisionClass/dcg:InspectionDetails/cat_ru:PrDocumentNumber">
														<xsl:value-of select="dcg:DecisionClass/dcg:InspectionDetails/cat_ru:PrDocumentNumber"/>
													</xsl:when>
													<xsl:otherwise>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;</xsl:otherwise>
												</xsl:choose>
											</u>
										</xsl:if>
									</div>
									<div class="content">
										9.4.&#160;
										<!--xsl:if test="dcg:DecisionClass/dcg:InspectionType!='2' or not(dcg:DecisionClass/dcg:InspectionType)"><xsl:text>&#8211;</xsl:text></xsl:if>
										<xsl:if test="dcg:DecisionClass/dcg:InspectionType='2'">Акт таможенной проверки от 
											<u>
												<xsl:choose>
													<xsl:when test="dcg:DecisionClass/dcg:InspectionDetails/cat_ru:PrDocumentDate">
														<xsl:for-each select="dcg:DecisionClass/dcg:InspectionDetails/cat_ru:PrDocumentDate">
															<xsl:call-template name="russian_date"/>
														</xsl:for-each>
													</xsl:when>
													<xsl:otherwise>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;</xsl:otherwise>
												</xsl:choose>
											</u><xsl:text> №&#160;</xsl:text>
											<u>
												<xsl:choose>
													<xsl:when test="dcg:DecisionClass/dcg:InspectionDetails/cat_ru:PrDocumentNumber">
														<xsl:value-of select="dcg:DecisionClass/dcg:InspectionDetails/cat_ru:PrDocumentNumber"/>
													</xsl:when>
													<xsl:otherwise>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;</xsl:otherwise>
												</xsl:choose>
											</u>
										</xsl:if-->
										<xsl:if test="not(dcg:DecisionClass/dcg:ActCustomsDetails)"><xsl:text>&#8211;</xsl:text></xsl:if>
										<xsl:if test="dcg:DecisionClass/dcg:ActCustomsDetails">Акт таможенной проверки от 
											<u>
												<xsl:choose>
													<xsl:when test="dcg:DecisionClass/dcg:ActCustomsDetails/cat_ru:PrDocumentDate">
														<xsl:for-each select="dcg:DecisionClass/dcg:ActCustomsDetails/cat_ru:PrDocumentDate">
															<xsl:call-template name="russian_date"/>
														</xsl:for-each>
													</xsl:when>
													<xsl:otherwise>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;</xsl:otherwise>
												</xsl:choose>
											</u><xsl:text> №&#160;</xsl:text>
											<u>
												<xsl:choose>
													<xsl:when test="dcg:DecisionClass/dcg:ActCustomsDetails/cat_ru:PrDocumentNumber">
														<xsl:value-of select="dcg:DecisionClass/dcg:ActCustomsDetails/cat_ru:PrDocumentNumber"/>
													</xsl:when>
													<xsl:otherwise>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;</xsl:otherwise>
												</xsl:choose>
											</u>
										</xsl:if>
									</div>
								</xsl:if>
								<div class="content">
									<!--xsl:if test="dcg:DCGType='false' or dcg:DCGType='0'">9.5.</xsl:if>
									<xsl:if test="dcg:DCGType='true' or dcg:DCGType='1'">9.3.</xsl:if-->
									9.5.
									<xsl:text>&#160;Количество дополнительных листов </xsl:text>
									<u>&#160;&#160;
									<xsl:if test="dcg:AddList">
										<xsl:value-of select="dcg:AddList"/>
									</xsl:if>
									<xsl:if test="not(dcg:AddList)">
										0
									</xsl:if>
									&#160;&#160;</u>
								</div>
								<div class="content">
									<!--xsl:if test="dcg:DCGType='false' or dcg:DCGType='0'">9.6.</xsl:if>
									<xsl:if test="dcg:DCGType='true' or dcg:DCGType='1'">9.4.</xsl:if-->
									9.6.
									<xsl:text>&#160;Количество приложений </xsl:text>
									<u>&#160;&#160;
									<xsl:if test="dcg:ApplicationCount">
										<xsl:value-of select="dcg:ApplicationCount"/>
									</xsl:if>
									<xsl:if test="not(dcg:ApplicationCount)">
										0
									</xsl:if>
									&#160;&#160;</u>
								</div>
								<!--
								<xsl:if test="dcg:DCGType='true' or dcg:DCGType='1'">
									<div class="content">
										<xsl:text>9.5.&#160;Решение принято по результатам проверки таможенных, иных документов и (или) сведений* </xsl:text>
										<u>
											<xsl:choose>
												<xsl:when test="dcg:DecisionClass/dcg:InspectionType='1'">
													<xsl:if test="dcg:DecisionClass/dcg:InspectionDetails/cat_ru:PrDocumentName">
														<xsl:value-of select="dcg:DecisionClass/dcg:InspectionDetails/cat_ru:PrDocumentName"/>
														<xsl:text> </xsl:text>
													</xsl:if>
													<xsl:if test="dcg:DecisionClass/dcg:InspectionDetails/cat_ru:PrDocumentDate">
														<xsl:text>от </xsl:text>
														<xsl:call-template name="russian_date_2">
															<xsl:with-param name="dateIn" select="dcg:DecisionClass/dcg:InspectionDetails/cat_ru:PrDocumentDate"/>
														</xsl:call-template>
														<xsl:text> </xsl:text>
													</xsl:if>
													<xsl:if test="dcg:DecisionClass/dcg:InspectionDetails/cat_ru:PrDocumentNumber">
														<xsl:text>№ </xsl:text>
														<xsl:value-of select="dcg:DecisionClass/dcg:InspectionDetails/cat_ru:PrDocumentNumber"/>
													</xsl:if>
												</xsl:when>
												<xsl:otherwise>
													<xsl:text>&#160;______________&#160;</xsl:text>
												</xsl:otherwise>
											</xsl:choose>
										</u>
									</div>
									<div class="content">
										<xsl:text>9.6.&#160;Решение принято по результатам таможенной проверки* </xsl:text>
										<u>
											<xsl:choose>
												<xsl:when test="dcg:DecisionClass/dcg:InspectionType='2'">
													<xsl:if test="dcg:DecisionClass/dcg:InspectionDetails/cat_ru:PrDocumentName">
														<xsl:value-of select="dcg:DecisionClass/dcg:InspectionDetails/cat_ru:PrDocumentName"/>
														<xsl:text> </xsl:text>
													</xsl:if>
													<xsl:if test="dcg:DecisionClass/dcg:InspectionDetails/cat_ru:PrDocumentDate">
														<xsl:text>от </xsl:text>
														<xsl:call-template name="russian_date_2">
															<xsl:with-param name="dateIn" select="dcg:DecisionClass/dcg:InspectionDetails/cat_ru:PrDocumentDate"/>
														</xsl:call-template>
														<xsl:text> </xsl:text>
													</xsl:if>
													<xsl:if test="dcg:DecisionClass/dcg:InspectionDetails/cat_ru:PrDocumentNumber">
														<xsl:text>№ </xsl:text>
														<xsl:value-of select="dcg:DecisionClass/dcg:InspectionDetails/cat_ru:PrDocumentNumber"/>
													</xsl:if>
												</xsl:when>
												<xsl:otherwise>
													<xsl:text>&#160;______________&#160;</xsl:text>
												</xsl:otherwise>
											</xsl:choose>
										</u>
									</div>
								</xsl:if>
								-->
								<xsl:if test="dcg:DCGType='false' or dcg:DCGType='0'">
									<!--xsl:if test="dcg:DecisionClass/dcg:InspectionType"-->
									<div class="content">
										<xsl:text>9.7.&#160;</xsl:text>
										<xsl:if test="not(dcg:PreviousDecision)"><xsl:text>&#8211;</xsl:text></xsl:if>
										<xsl:if test="dcg:PreviousDecision"><xsl:text>Реквизиты ранее принятого решения о классификации товара</xsl:text>
											<br/>
											<xsl:text>Решение о классификации товара от </xsl:text>
											<u>
												<xsl:choose>
													<xsl:when test="dcg:PreviousDecision">
														<xsl:for-each select="dcg:PreviousDecision/dcg:Date">
															<xsl:call-template name="russian_date"/>
														</xsl:for-each>
													</xsl:when>
													<xsl:otherwise>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;</xsl:otherwise>
												</xsl:choose>
											</u><xsl:text> №&#160;</xsl:text>
											<u>
												<xsl:choose>
													<xsl:when test="dcg:PreviousDecision">
														<xsl:text>РКТ-</xsl:text>
														<xsl:value-of select="dcg:PreviousDecision/dcg:CustomsCode"/>
														<xsl:text>-</xsl:text>
														<xsl:value-of select="substring(dcg:PreviousDecision/dcg:Date,3,2)"/>
														<xsl:text>/</xsl:text>
														<xsl:value-of select="dcg:PreviousDecision/dcg:SerialNumber"/>
														<xsl:if test="dcg:PreviousDecision/dcg:DocKind">
															<!--xsl:text>/</xsl:text-->
															<xsl:value-of select="dcg:PreviousDecision/dcg:DocKind"/>
														</xsl:if>
													</xsl:when>
													<xsl:otherwise>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;</xsl:otherwise>
												</xsl:choose>
											</u><xsl:text> в коде </xsl:text>
											<u>
												<xsl:choose>
													<xsl:when test="dcg:PreviousDecision">
														<xsl:call-template name="TNVEDCode">
															<xsl:with-param name="str" select="dcg:PreviousDecision/dcg:TNVEDCode"/>
														</xsl:call-template>
													</xsl:when>
													<xsl:otherwise>&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;</xsl:otherwise>
												</xsl:choose>
											</u><xsl:text> ТН ВЭД ЕАЭС</xsl:text>
										</xsl:if>
									</div>
								</xsl:if>
								<xsl:if test="dcg:DCGType='true' or dcg:DCGType='1'">
									<div class="content">
										<xsl:text>9.7.&#160;Реквизиты ранее принятого решения о классификации товара </xsl:text>
										<u>
											<xsl:choose>
												<xsl:when test="dcg:PreviousDecision">
													<xsl:text>РКТ-</xsl:text>
													<xsl:value-of select="dcg:PreviousDecision/dcg:CustomsCode"/>
													<xsl:text>-</xsl:text>
													<xsl:value-of select="substring(dcg:PreviousDecision/dcg:Date,3,2)"/>
													<xsl:text>/</xsl:text>
													<xsl:value-of select="dcg:PreviousDecision/dcg:SerialNumber"/>
													<xsl:if test="dcg:PreviousDecision/dcg:DocKind">
														<xsl:value-of select="dcg:PreviousDecision/dcg:DocKind"/>
													</xsl:if>
												</xsl:when>
												<xsl:otherwise>
													<xsl:text>&#160;______________&#160;</xsl:text>
												</xsl:otherwise>
											</xsl:choose>
										</u>
									</div>
								</xsl:if>
								<div class="content">
									<xsl:text>9.8.&#160;Прочие отметки</xsl:text><xsl:if test="dcg:DCGType='true' or dcg:DCGType='1'"><xsl:text>*</xsl:text></xsl:if>
									<xsl:if test="dcg:Mark">
										<br/>
										<xsl:apply-templates select="dcg:Mark"/>
									</xsl:if>
										<xsl:for-each select="dcg:OtherRegistrationNumber">
											<br/>
											<xsl:text>Решение о классификации товара от </xsl:text>
											<xsl:call-template name="russian_date_2"><xsl:with-param name="dateIn" select="dcg:Date"/></xsl:call-template>
											<xsl:text> № </xsl:text>
											<xsl:text>РКТ-</xsl:text>
											<xsl:value-of select="dcg:CustomsCode"/>
											<xsl:text>-</xsl:text>
											<xsl:value-of select="substring(dcg:Date,3,2)"/>
											<xsl:text>/</xsl:text>
											<xsl:value-of select="dcg:SerialNumber"/>
										</xsl:for-each>
										<xsl:if test="dcg:DCGType='false' or dcg:DCGType=0">
											<xsl:if test="dcg:ClassificationType = 'true' or dcg:ClassificationType=1">
												<br/>
												<xsl:text>Классификация товара в соответствии с единой Товарной номенклатурой внешнеэкономической деятельности Евразийского экономического союза осуществлена в соответствии с пунктом 3 статьи 20 Таможенного кодекса Евразийского экономического союза</xsl:text>
											</xsl:if>
										</xsl:if>
								</div>
							</td>
						</tr>
						<tr>
							<td colspan="2">
								<xsl:text>10. Подпись должностного лица таможенного органа</xsl:text>
								<div class="content">
									<table class="person" border="1" style="border:0; margin-top:20px;" width="100%">
										<tbody>
											<tr>
												<!--<xsl:if test="dcg:PersonSignature/cat_ru:PersonPost">-->
												<td align="center" style="border:0px">
													<xsl:value-of select="dcg:PersonSignature/cat_ru:PersonPost"/>
												</td>
												<td style="border:0px; width:40px"/>
												<!--</xsl:if>-->
												<td align="center" style="border:0px" width="40px"/>
												<td style="border:0px; width:40px"/>
												<td align="center" style="border:0px;">
													<xsl:value-of select="dcg:PersonSignature/cat_ru:PersonSurname"/>
													<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
													<xsl:value-of select="dcg:PersonSignature/cat_ru:PersonName"/>
													<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
													<xsl:if test="dcg:PersonSignature/cat_ru:PersonMiddleName">
														<xsl:value-of select="dcg:PersonSignature/cat_ru:PersonMiddleName"/>
													</xsl:if>
												</td>
											</tr>
											<tr>
												<!--<xsl:if test="dcg:PersonSignature/cat_ru:PersonPost">-->
												<td class="spec_column" style="min-width: 40px" align="center">(должность)</td>
												<td style="border:0px;"/>
												<!--</xsl:if>-->
												<!--xsl:if test="dcg:PersonSignature/cat_ru:IssueDate"-->
													<td class="spec_column" style="min-width: 40px" align="center">(подпись)</td>
													<td style="border:0px;"/>
												<!--/xsl:if-->
												<td class="spec_column" align="center">(фамилия, имя, отчество (при наличии))</td>
											</tr>
										</tbody>
									</table>
								</div>
							</td>
						</tr>
					</table>
					<xsl:if test="dcg:DCGType='true' or dcg:DCGType='1'">
						<br/>
						<table>
							<tbody>
								<tr>
									<td><xsl:text>* Данный пункт заполняется только при наличии этих сведений.</xsl:text></td>
								</tr>
<!--								<tr>
									<td><xsl:text>** X. - порядковый номер записи указывается при принятии решения о классификации товара по нескольким декларациям на товары.</xsl:text></td>
								</tr>-->
							</tbody>
						</table>
					</xsl:if>
				</div>

				<xsl:for-each select="dcg:Application">
					<div class="page1">
						<h3 align="center">
						<xsl:text>Дополнительный лист № </xsl:text>
						<xsl:value-of select="dcg:ApplicationNum"/>
						<xsl:text> решения о классификации товара от </xsl:text>
						<xsl:call-template name="russian_date_2">
							<xsl:with-param name="dateIn" select="../dcg:RegistrationNumber/dcg:Date"/>
						</xsl:call-template>
						<xsl:text> № </xsl:text>
						<xsl:text>РКТ-</xsl:text>
						<xsl:value-of select="../dcg:RegistrationNumber/dcg:CustomsCode"/>
						<xsl:text>-</xsl:text>
						<xsl:value-of select="substring(../dcg:RegistrationNumber/dcg:Date,3,2)"/>
						<xsl:text>/</xsl:text>
						<xsl:value-of select="../dcg:RegistrationNumber/dcg:SerialNumber"/>
						<xsl:if test="../dcg:RegistrationNumber/dcg:DocKind">
							<!--xsl:text>/</xsl:text-->
							<xsl:value-of select="../dcg:RegistrationNumber/dcg:DocKind"/>
						</xsl:if>
						</h3>
						<br/>
						<div align="left">
							<xsl:apply-templates select="dcg:ApplicationText"/>
						</div>
						<br/>
						<br/>
						<div align="left">
							<xsl:text>Уполномоченное должностное лицо, принявшее решение о классификации товара:</xsl:text>
						</div>
						<div class="content">
							<table class="person" border="1" style="border:0; margin-top:20px;" width="100%">
								<tbody>
									<tr>
										<!--<xsl:if test="../dcg:PersonSignature/cat_ru:PersonPost">-->
										<td align="center" style="border:0px">
											<xsl:value-of select="../dcg:PersonSignature/cat_ru:PersonPost"/>
										</td>
										<td style="border:0px; width:40px"/>
										<!--</xsl:if>-->
										<td align="center" style="border:0px" width="40px"/>
										<td style="border:0px; width:40px"/>
										<td align="center" style="border:0px;">
											<xsl:value-of select="../dcg:PersonSignature/cat_ru:PersonSurname"/>
											<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
											<xsl:value-of select="../dcg:PersonSignature/cat_ru:PersonName"/>
											<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
											<xsl:if test="../dcg:PersonSignature/cat_ru:PersonMiddleName">
												<xsl:value-of select="../dcg:PersonSignature/cat_ru:PersonMiddleName"/>
											</xsl:if>
										</td>
									</tr>
									<tr>
										<!--<xsl:if test="../dcg:PersonSignature/cat_ru:PersonPost">-->
										<td class="spec_column" style="min-width: 40px" align="center">(должность)</td>
										<td style="border:0px;"/>
										<!--</xsl:if>-->
										<!--xsl:if test="../dcg:PersonSignature/cat_ru:IssueDate"-->
											<td class="spec_column" style="min-width: 40px" align="center">(подпись)</td>
											<td style="border:0px;"/>
										<!--/xsl:if-->
										<td class="spec_column" align="center">(фамилия, имя, отчество (при наличии))</td>
									</tr>
								</tbody>
							</table>
						</div>
					</div>
				</xsl:for-each>
			
				<div class="page1">
					<h3 align="center">
					<xsl:text>Служебная информация к РКТ от </xsl:text>
					<xsl:call-template name="russian_date_2"><xsl:with-param name="dateIn" select="dcg:RegistrationNumber/dcg:Date"/></xsl:call-template>
					<xsl:text> № </xsl:text>
					<xsl:text>РКТ-</xsl:text>
					<xsl:value-of select="dcg:RegistrationNumber/dcg:CustomsCode"/>
					<xsl:text>-</xsl:text>
					<xsl:value-of select="substring(dcg:RegistrationNumber/dcg:Date,3,2)"/>
					<xsl:text>/</xsl:text>
					<xsl:value-of select="dcg:RegistrationNumber/dcg:SerialNumber"/>
					<xsl:if test="dcg:RegistrationNumber/dcg:DocKind">
						<!--xsl:text>/</xsl:text-->
						<xsl:value-of select="dcg:RegistrationNumber/dcg:DocKind"/>
					</xsl:if>
					</h3>
					<br/>
					<table width="100%">
						<tbody>
							<xsl:if test="dcg:ProcState">
								<tr>
									<td>Этап, на котором принято решение</td>
									<td class="bordered">
										<xsl:choose>
											<xsl:when test="dcg:ProcState=0">до выпуска ДТ (в том числе при проведении доп. проверки)</xsl:when>
											<xsl:when test="dcg:ProcState=1">после выпуска в порядке ведомственного контроля</xsl:when>
											<xsl:when test="dcg:ProcState=2">в случае проведения проверки в соответствии со статьей 331 ТК ЕАЭС</xsl:when>
											<xsl:otherwise><xsl:value-of select="dcg:ProcState"/></xsl:otherwise>
										</xsl:choose>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="dcg:DecisionClass/dcg:ReasonCode">
								<tr>
									<td>Код основания для принятия решения</td>
									<td class="bordered">
										<xsl:choose>
											<xsl:when test="dcg:DecisionClass/dcg:ReasonCode=1">в порядке ведомственного контроля</xsl:when>
											<xsl:when test="dcg:DecisionClass/dcg:ReasonCode=3">в результате применения профиля риска (на основании полученного экспертного заключения)</xsl:when>
											<xsl:when test="dcg:DecisionClass/dcg:ReasonCode=4">на основании поручения вышестоящих таможенных органов</xsl:when>
											<xsl:when test="dcg:DecisionClass/dcg:ReasonCode=5">в связи с представлением декларантом после выпуска товаров документов, выданных федеральными органами исполнительной власти, либо обращением декларанта о смене кода товаров, декларированных в субпозициях TH ВЭД ЕАЭС, предназначенных для классификации товаров для промышленной сборки моторных транспортных средств товарных позиций 8701 - 8705 TH ВЭД ЕАЭС. их узлов и агрегатов</xsl:when>
											<xsl:when test="dcg:DecisionClass/dcg:ReasonCode=6">на основании дополнительно запрошенных товаросопроводительных, коммерческих, технических документов (за исключением экспертного заключения и документов федеральных органов исполнительной власти)</xsl:when>
											<xsl:when test="dcg:DecisionClass/dcg:ReasonCode=7">в результате применения профиля риска (за исключением экспертного заключения)</xsl:when>
											<xsl:when test="dcg:DecisionClass/dcg:ReasonCode=9">прочие основания (в программном средстве обеспечена возможность указания конкретного основания принятия решения по классификации товара в комментарии)</xsl:when>
											<xsl:otherwise><xsl:value-of select="dcg:DecisionClass/dcg:ReasonCode"/></xsl:otherwise>
										</xsl:choose>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="dcg:DecisionClass/dcg:ReasonDesc">
								<tr>
									<td>Описание основания для принятия решения</td>
									<td class="bordered">
										<xsl:value-of select="dcg:DecisionClass/dcg:ReasonDesc"/>
									</td>
								</tr>
							</xsl:if>
							<xsl:for-each select="dcg:Goods/dcg:DTList">
								<xsl:if test="dcg:ProcedureID">
									<tr>
										<td>
											<xsl:text>Идентификатор процедуры декларирования для ДТ&#160;</xsl:text>
											<xsl:apply-templates select="dcg:RecNum"/>
										</td>
										<td class="bordered">
											<xsl:value-of select="dcg:ProcedureID"/>
										</td>
									</tr>
								</xsl:if>
							</xsl:for-each>
							<xsl:if test="dcg:TransitDirectionCode">
								<tr>
									<td>Направление перемещения</td>
									<td class="bordered">
										<xsl:value-of select="dcg:TransitDirectionCode"/>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="dcg:EffectCode">
								<tr>
									<td>Код следствия решения по классификации</td>
									<td class="bordered">
										<xsl:choose>
											<xsl:when test="dcg:EffectCode = 1">таможенные платежи не изменились</xsl:when>
											<xsl:when test="dcg:EffectCode = 2">изменение размера таможенных  платежей, в сторону уменьшения</xsl:when>
											<xsl:when test="dcg:EffectCode = 3">изменение размера таможенных  платежей, в сторону увеличения в связи с изменением ставок</xsl:when>
											<xsl:when test="dcg:EffectCode = 4">информация об изменении таможенных платежей, отсутствует: проводится доп проверка ТС и (или) контроль правильности начисления платежей</xsl:when>
											<xsl:when test="dcg:EffectCode = 5">таможенные платежи не изменились: в отношении товара действуют тарифные преференции и льготы</xsl:when>
											<xsl:when test="dcg:EffectCode = 6">изменение размера таможенных платежей, в сторону увеличения в связи с изменением ТС</xsl:when>
											<xsl:when test="dcg:EffectCode = 7">изменение размера таможенных платежей, в сторону увеличения в связи с изменением ставок и таможенной стоимости</xsl:when>
											<xsl:when test="dcg:EffectCode = 8">доначисление таможенных платежей достигнуто при повторном декларировании товаров</xsl:when>
											<xsl:when test="dcg:EffectCode = 9">информация об изменении таможенных  платежей отсутствует: прочие причины</xsl:when>
											<xsl:otherwise><xsl:value-of select="dcg:EffectCode"/></xsl:otherwise>
										</xsl:choose>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="dcg:NoTariffCode">
								<tr>
									<td>Код следствия по нетарифным мерам</td>
									<td class="bordered">
										<xsl:choose>
											<xsl:when test="dcg:NoTariffCode = 4">не повлияло на соблюдение запретов и ограничений</xsl:when>
											<xsl:when test="dcg:NoTariffCode = 5">повлияло на соблюдение запретов и ограничений</xsl:when>
											<xsl:otherwise><xsl:value-of select="dcg:NoTariffCode"/></xsl:otherwise>
										</xsl:choose>
									</td>
								</tr>
							</xsl:if>
							<!--xsl:if test="dcg:Declarant">
								<tr>
									<td>Декларант</td>
									<td class="bordered">
										<xsl:apply-templates select="dcg:Declarant"/>
									</td>
								</tr>
							</xsl:if-->
							<tr>
								<td colspan="2"><div class="marg-top">Номер профиля риска</div></td>
							</tr>
							<tr>
								<td colspan="2">
									<table class="border" width="100%" style="border-collapse:collapse;">
										<tr align="center">
											<td class="border">Код вида ПР</td>
											<td class="border">Код ТО</td>
											<td class="border">Дата регистрации ПР</td>
											<td class="border">Порядковый номер ПР</td>
											<td class="border">Порядковый номер версии ПР</td>
										</tr>
										<xsl:for-each select="dcg:RiskProfile">
											<tr align="center">
												<td class="border"><xsl:value-of select="dcg:RiskProfileKind"/></td>
												<td class="border"><xsl:value-of select="dcg:CustomsCode"/></td>
												<td class="border">
													<xsl:call-template name="russian_date_2">
														<xsl:with-param name="dateIn" select="dcg:RegistryDate"/>
													</xsl:call-template>
												</td>
												<td class="border"><xsl:value-of select="dcg:SequenceNumber"/></td>
												<td class="border"><xsl:value-of select="dcg:RiskProfileNumberVersion"/></td>
											</tr>
										</xsl:for-each>
									</table>
								</td>
							</tr>
							<tr>
								<td colspan="2"><div class="marg-top">Подробное описание товара</div></td>
							</tr>
							<xsl:for-each select="dcg:Goods">
								<tr>
									<td>Наименование товара</td>
									<td class="bordered">
										<xsl:for-each select="dcg:GoodDescription"><xsl:value-of select="."/></xsl:for-each>
									</td>
								</tr>
								<tr>
									<td>Признак принятия решения в отношении части товара</td>
									<td class="bordered">
										<xsl:choose>
											<xsl:when test="dcg:DTList/dcg:Numeric_TNVEDCode/dcg:IsPartialGood=1 or dcg:DTList/dcg:Numeric_TNVEDCode/dcg:IsPartialGood='true'">да</xsl:when>
											<xsl:otherwise>нет</xsl:otherwise>
										</xsl:choose>
									</td>
								</tr>
								<tr>
									<td>Признак принадлежности к товарам списка</td>
									<td class="bordered">
										<xsl:choose>
											<xsl:when test="dcg:GoodsClassificationCode=1 or dcg:GoodsClassificationCode='true'">да</xsl:when>
											<xsl:when test="dcg:GoodsClassificationCode=0 or dcg:GoodsClassificationCode='false'">нет</xsl:when>
										</xsl:choose>
									</td>
								</tr>
								<xsl:if test="dcg:GoodsInformation">
									<tr>
										<td colspan="2"><br/>Характеристика товара</td>
									</tr>
									<tr>
										<td colspan="2">
											<table class="border" width="100%" style="border-collapse:collapse;">
												<tr align="center">
													<td class="graphMain bordered">№ п/п записи в группе</td>
													<td class="border">Сведения о производителе</td>
													<td class="border">Тов. знак, место происхождения, объект авторского права, смежных прав, патент и т.д.</td>
													<td class="border">Марка товара</td>
													<td class="border">Модель товара</td>
													<td class="border">Артикул товара</td>
													<td class="border">Стандарт (ГОСТ, ОСТ, СПП, СТО, ТУ)</td>
													<td class="border">Сорт / Сорт или группа сортов (для лесо- и пиломатериалов)</td>
													<td class="border">Сведения о лесоматериалах</td>
													<td class="border">Размеры</td>
													<td class="border">Дата выпуска</td>
													<td class="border">Серийный номер</td>
													<td class="border">Количество товаров. Гр.31 первый подраздел</td>
													<td class="border">Цена/стоимость товарной позиции</td>
													<td class="border">Разрешительный документ</td>
												</tr>
												<xsl:apply-templates select="dcg:GoodsInformation"/>
											</table>	
										</td>
									</tr>
								</xsl:if>
								<xsl:if test="dcg:DTList/dcg:Numeric_TNVEDCode">
									<tr>
										<td colspan="2"><br/>Сведения о номере товара по ДТ и заявленном коде товара по ТН ВЭД ЕАЭС</td>
									</tr>
									<tr>
										<td colspan="2">
											<xsl:variable name="hasObjectOrdinal" select="count(dcg:DTList/dcg:Numeric_TNVEDCode/dcg:ObjectOrdinal)"/>
											<table class="border" width="100%" style="border-collapse:collapse;">
												<tr align="center">
													<td class="border">Номер по порядку</td>
													<xsl:if test="$hasObjectOrdinal &gt; 0">
														<td class="border">Порядковый номер ИН в реестре ЭГ</td>
													</xsl:if>
													<td class="border">Номер товара по ДТ</td>
													<td class="border">Код товара по ТН ВЭД ЕАЭС, заявленный в ДТ</td>
													<td class="border">Наименование товара</td>
													<td class="border">Описание товара</td>
												</tr>
												<xsl:for-each select="dcg:DTList">
													<xsl:for-each select="dcg:Numeric_TNVEDCode">
														<tr align="center">
															<td class="border"><xsl:value-of select="dcg:ListNumeric"/></td>
															<xsl:if test="$hasObjectOrdinal &gt; 0">
																<td class="border"><xsl:value-of select="dcg:ObjectOrdinal"/></td>
															</xsl:if>
															<td class="border"><xsl:value-of select="dcg:GoodsNumeric"/></td>
															<td class="border"><xsl:value-of select="dcg:TNVEDCode"/></td>
															<td class="border"><xsl:apply-templates select="dcg:GoodDescription"/></td>
															<td class="border"><xsl:apply-templates select="dcg:Description"/></td>
														</tr>
													</xsl:for-each>
												</xsl:for-each>
											</table>
										</td>
									</tr>
								</xsl:if>
							</xsl:for-each>
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>

	<xsl:template mode="details" match="*">
		<xsl:if test="cat_ru:Phone">
			<xsl:text>тел.: </xsl:text>
			<xsl:for-each select="cat_ru:Phone">
				<xsl:value-of select="."/>
				<xsl:if test="position()!=last()">, </xsl:if>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="cat_ru:Fax">
			<xsl:if test="cat_ru:Phone">, </xsl:if>
			<xsl:text>факс: </xsl:text>
			<xsl:value-of select="cat_ru:Fax"/>
		</xsl:if>
		<xsl:if test="cat_ru:Telex">
			<xsl:if test="cat_ru:Phone or cat_ru:Fax">, </xsl:if>
			<xsl:text>телекс: </xsl:text>
			<xsl:value-of select="cat_ru:Telex"/>
		</xsl:if>
		<xsl:if test="cat_ru:E_mail">
			<xsl:if test="cat_ru:Phone or cat_ru:Fax or cat_ru:Telex">, </xsl:if>
			<xsl:text>e-mail: </xsl:text>
			<xsl:for-each select="cat_ru:E_mail">
				<xsl:value-of select="."/>
				<xsl:if test="position()!=last()">, </xsl:if>
			</xsl:for-each>
		</xsl:if>
	</xsl:template>
	
	<xsl:template name="russian_date_2">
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

	<xsl:template name="russian_date">
		<xsl:choose>
			<xsl:when test="substring(.,5,1)='-' and substring(.,8,1)='-'">
				<xsl:value-of select="substring(.,9,2)"/>.<xsl:value-of select="substring(.,6,2)"/>.<xsl:value-of select="substring(.,1,4)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="."/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<xsl:template name="TNVEDCode">
		<xsl:param name="str"/>
		<xsl:choose>
			<xsl:when test="string-length($str)=10">
				<xsl:value-of select="substring($str, 1, 4)"/>
				<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				<xsl:value-of select="substring($str, 5, 2)"/>
				<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				<xsl:value-of select="substring($str, 7, 3)"/>
				<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				<xsl:value-of select="substring($str, 10, 1)"/>
			</xsl:when>
			<xsl:when test="string-length($str)=7 or string-length($str)=8 or string-length($str)=9">
				<xsl:value-of select="substring($str, 1, 4)"/>
				<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				<xsl:value-of select="substring($str, 5, 2)"/>
				<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				<xsl:value-of select="substring($str, 7, 3)"/>
			</xsl:when>
			<xsl:when test="string-length($str)=5 or string-length($str)=6">
				<xsl:value-of select="substring($str, 1, 4)"/>
				<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				<xsl:value-of select="substring($str, 5, 2)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$str"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<xsl:template name="ddmmyy">
		<xsl:param name="reg"/>
		<xsl:choose>
			<xsl:when test="substring($reg,5,1)='-' ">
				<xsl:value-of select="substring($reg,9,2)"/>
				<xsl:value-of select="substring($reg,6,2)"/>
				<xsl:value-of select="substring($reg,3,2)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$reg"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<xsl:template name="Date">
		<xsl:value-of select="substring (., 9, 2)"/>&#160;
					<xsl:variable name="month" select="substring(., 6, 2)"/>
		<xsl:choose>
			<xsl:when test="$month=1">января</xsl:when>
			<xsl:when test="$month=2">февраля</xsl:when>
			<xsl:when test="$month=3">марта</xsl:when>
			<xsl:when test="$month=4">апреля</xsl:when>
			<xsl:when test="$month=5">мая</xsl:when>
			<xsl:when test="$month=6">июня</xsl:when>
			<xsl:when test="$month=7">июля</xsl:when>
			<xsl:when test="$month=8">августа</xsl:when>
			<xsl:when test="$month=9">сентября</xsl:when>
			<xsl:when test="$month=10">октября</xsl:when>
			<xsl:when test="$month=11">ноября</xsl:when>
			<xsl:when test="$month=12">декабря</xsl:when>
		</xsl:choose>&#160;					
					<xsl:value-of select="substring(., 1, 4)"/>&#160;г.
	</xsl:template>

	<!-- Шаблон для типа catESAD_cu:GoodsGroupInformationType -->
	<xsl:template match="dcg:GoodsInformation">
		<tr valign="top">
			<td class="border">
				<xsl:value-of select="catESAD_cu:LineNum"/>
			</td>
			<td class="border">
				<xsl:value-of select="catESAD_cu:Manufacturer"/>
				<xsl:if test="catESAD_cu:ManufacturerINN">
					<xsl:text> ИНН </xsl:text>
					<xsl:value-of select="catESAD_cu:ManufacturerINN"/>
				</xsl:if>
				<xsl:if test="catESAD_cu:ManufacturerOKATO">
					<xsl:text> ОКАТО </xsl:text>
					<xsl:value-of select="catESAD_cu:ManufacturerOKATO"/>
				</xsl:if>
				<xsl:if test="catESAD_cu:ProductionPlaceName and catESAD_cu:Manufacturer">
					<xsl:text>; </xsl:text>
				</xsl:if>
				<xsl:if test="catESAD_cu:ProductionPlaceName">
					<xsl:text>место происхождения: </xsl:text>
					<xsl:value-of select="catESAD_cu:ProductionPlaceName"/>
				</xsl:if>
			</td>
			<td class="border">
				<xsl:value-of select="catESAD_cu:TradeMark"/>
			</td>
			<td class="border">
				<xsl:value-of select="catESAD_cu:GoodsMark"/>
			</td>
			<td class="border">
				<xsl:value-of select="catESAD_cu:GoodsModel"/>
			</td>
			<td class="border">
				<xsl:value-of select="catESAD_cu:GoodsMarking"/>
			</td>
			<td class="border">
				<xsl:value-of select="catESAD_cu:GoodsStandard"/>
			</td>
			<td class="border">
				<xsl:value-of select="catESAD_cu:GoodsSort"/>
			</td>
			<td class="border">
				<xsl:apply-templates mode="WoodDescriptionDetails" select="catESAD_cu:WoodDescriptionDetails"/>
			</td>
			<td class="border">
				<xsl:apply-templates mode="Dimensions" select="catESAD_cu:Dimensions"/>
			</td>
			<td class="border">
				<xsl:for-each select="catESAD_cu:DateIssue">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="catESAD_cu:DateIssue"/>
					</xsl:call-template>
				</xsl:for-each>
			</td>
			<td class="border">
				<xsl:for-each select="catESAD_cu:SerialNumber">
					<xsl:value-of select="."/>
					<xsl:if test="position()!=last()"> </xsl:if>
				</xsl:for-each>
			</td>
			<td class="border">
				<xsl:if test="catESAD_cu:GoodsGroupQuantity">
					<xsl:apply-templates select="catESAD_cu:GoodsGroupQuantity"/>
				</xsl:if>
			</td>
			<td class="border">
				<xsl:if test="catESAD_cu:InvoicedCost">
					<xsl:value-of select="translate(translate(format-number(catESAD_cu:InvoicedCost, '#,###.00'),',',' '),'.',',')"/>
				</xsl:if>
			</td>
			<td class="border">
				<xsl:for-each select="catESAD_cu:LicenseGroup/catESAD_cu:LicDocument">
					<xsl:apply-templates select="."/>
					<xsl:if test="position()!=last()">; </xsl:if>
				</xsl:for-each>
			</td>
		</tr>
	</xsl:template>

	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="catESAD_cu:LicenseGroup/catESAD_cu:LicDocument">
		<xsl:if test="cat_ru:PrDocumentName">
			<xsl:value-of select="cat_ru:PrDocumentName"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:PrDocumentDate">
			<xsl:text>от </xsl:text>
			<xsl:call-template name="russian_date_2">
				<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
			</xsl:call-template>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:PrDocumentNumber">
			<xsl:text>№ </xsl:text>
			<xsl:value-of select="cat_ru:PrDocumentNumber"/>
		</xsl:if>
	</xsl:template>

	<!-- Шаблон для типа cat_ru:SupplementaryQuantityType -->
	<xsl:template match="*[local-name() = 'GoodsGroupQuantity']">
		<xsl:value-of select="translate(*[local-name() = 'GoodsQuantity'], '.', ',')"/>
		<xsl:if test="*[local-name() = 'MeasureUnitQualifierName']">
			<xsl:text> </xsl:text>
			<xsl:value-of select="*[local-name() = 'MeasureUnitQualifierName']"/>
		</xsl:if>
		<xsl:if test="*[local-name() = 'MeasureUnitQualifierCode']">
			<xsl:text> (код: </xsl:text>
			<xsl:value-of select="*[local-name() = 'MeasureUnitQualifierCode']"/>
			<xsl:text>)</xsl:text>
		</xsl:if>
	</xsl:template>

	<xsl:template match="cat_ru:Address">
		<span class="graph">Адрес:</span>
		<xsl:if test="cat_ru:PostalCode">
			<br/>
			<xsl:value-of select="cat_ru:PostalCode"/>
		</xsl:if>
	&#160;
	<xsl:if test="cat_ru:CounryName">
			<xsl:value-of select="cat_ru:CounryName"/>
		</xsl:if>
		<xsl:if test="cat_ru:CountryCode">(<xsl:value-of select="cat_ru:CountryCode"/>)</xsl:if>
		<xsl:if test="cat_ru:Region">
			<xsl:if test="cat_ru:CountryCode or cat_ru:CounryName">, </xsl:if>
			<xsl:value-of select="cat_ru:Region"/>
		</xsl:if>
		<xsl:if test="cat_ru:City">
			<xsl:if test="cat_ru:CountryCode or cat_ru:CounryName or cat_ru:Region">, </xsl:if>
			<xsl:value-of select="cat_ru:City"/>
		</xsl:if>
		<xsl:if test="cat_ru:StreetHouse">
			<xsl:if test="cat_ru:CountryCode or cat_ru:CounryName or cat_ru:Region or cat_ru:City">, </xsl:if>
			<xsl:value-of select="cat_ru:StreetHouse"/>
		</xsl:if>
	</xsl:template>

	<xsl:template match="RUScat_ru:IdentityCard">
		<span class="graph">Документ, удостоверяющий личность:</span>
		<br/>
		<xsl:if test="RUScat_ru:IdentityCardName">
			<xsl:value-of select="RUScat_ru:IdentityCardName"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardcgde"> (код вида документа <xsl:value-of select="RUScat_ru:IdentityCardcgde"/>)</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardName or RUScat_ru:IdentityCardcgde">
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
			<xsl:call-template name="russian_date_2">
				<xsl:with-param name="dateIn" select="RUScat_ru:IdentityCardDate"/>
			</xsl:call-template>
			<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
			<xsl:value-of select="RUScat_ru:OrganizationName"/>
			<br/>
		</xsl:if>
	</xsl:template>

	<!-- Шаблон для типа catESAD_cu:WoodDescriptionDetailsType -->
	<xsl:template  mode="WoodDescriptionDetails" match="*">
		<xsl:for-each select="*">
			<xsl:if test="position()!=1">
				<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
			</xsl:if>
			<xsl:if test="local-name()='WoodSortiment'">
				<xsl:text>Наим. сортимента: </xsl:text>
				<xsl:value-of select="."/>
			</xsl:if>
			<xsl:if test="local-name()='WoodKind'">
				<xsl:text>Порода древесины: </xsl:text>
				<xsl:value-of select="."/>
			</xsl:if>
			<xsl:if test="local-name()='ProductSortName'">
				<xsl:text>Наименование сорта: </xsl:text>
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

	<!-- Шаблон для типа cat_ru:OrganizationBaseType -->
	<xsl:template match="dcg:Declarant">
		<xsl:if test="cat_ru:OrganizationName">
			<xsl:value-of select="cat_ru:OrganizationName"/>
		</xsl:if>
		<xsl:if test="cat_ru:ShortName">
			<xsl:if test="string-length(cat_ru:OrganizationName) &gt; 0">
				<span class="normal"> (</span>
			</xsl:if>
			<xsl:value-of select="cat_ru:ShortName"/>
			<xsl:if test="string-length(cat_ru:OrganizationName) &gt; 0">
				<span class="normal">)</span>
			</xsl:if>
		</xsl:if>
		<xsl:apply-templates select="cat_ru:RFOrganizationFeatures"/>
		<xsl:apply-templates select="cat_ru:RKOrganizationFeatures"/>
		<xsl:apply-templates select="cat_ru:RBOrganizationFeatures"/>
		<xsl:apply-templates select="cat_ru:RAOrganizationFeatures"/>
		<xsl:apply-templates select="cat_ru:KGOrganizationFeatures"/>
		<xsl:if test="RUScat_ru:CountryA2Code">
			<xsl:text>, </xsl:text>
			<xsl:value-of select="RUScat_ru:CountryA2Code"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:BusinessEntityTypeCode">
			<xsl:text>, ОПФ: </xsl:text>
			<xsl:for-each select="RUScat_ru:BusinessEntityTypeCode/*"><xsl:if test="position()!=1"><xsl:text> </xsl:text></xsl:if><xsl:value-of select="."/></xsl:for-each>
		</xsl:if>
		<xsl:if test="RUScat_ru:UITN">
			<xsl:text>, УИТН: </xsl:text>
			<xsl:value-of select="RUScat_ru:UITN"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:PersonId">
			<xsl:text>, ID ФЛ: </xsl:text>
			<xsl:value-of select="RUScat_ru:PersonId"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCard">
			<xsl:text>, Документ, удостоверяющий личность: </xsl:text>
			<xsl:for-each select="RUScat_ru:IdentityCard/*">
				<xsl:if test="position()!=1">, </xsl:if>
				<xsl:choose>
					<xsl:when test="contains(local-name(), 'Date')">
						<xsl:call-template name="russian_date"><xsl:with-param name="dateIn" select="."/></xsl:call-template>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="."/>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:for-each>
		</xsl:if>
	</xsl:template>

	<!-- Шаблон для типа cat_ru:RFOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RFOrganizationFeatures">
		<xsl:if test="string-length(cat_ru:INN) &gt; 0 or string-length(cat_ru:KPP) &gt; 0">
			<span class="normal">, </span>
			<span class="italic">
				<xsl:if test="string-length(cat_ru:INN) &gt; 0">
					<span class="italic">ИНН</span>
				</xsl:if>
				<xsl:if test="string-length(cat_ru:INN) &gt; 0 and string-length(cat_ru:KPP) &gt; 0">
					<span class="normal">/</span>
				</xsl:if>
				<xsl:if test="string-length(cat_ru:KPP) &gt; 0">
					<span class="italic">КПП</span>
				</xsl:if>
				<span class="normal">: </span>
			</span>
		</xsl:if>
		<xsl:if test="cat_ru:INN">
			<xsl:value-of select="cat_ru:INN"/>
		</xsl:if>
		<xsl:if test="cat_ru:KPP">
			<xsl:if test="string-length(cat_ru:INN) &gt; 0">
				<span class="normal"> / </span>
			</xsl:if>
			<xsl:value-of select="cat_ru:KPP"/>
		</xsl:if>
		<xsl:if test="cat_ru:OGRN">
			<span class="normal">, </span>
			<span class="italic">ОГРН</span>
			<span class="normal">: </span>
			<xsl:value-of select="cat_ru:OGRN" />
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RKOrganizationFeatures -->
	<xsl:template match="cat_ru:RKOrganizationFeatures">
		<xsl:if test="cat_ru:BIN">
			<span class="normal">, </span>
			<span class="italic">БИН</span>
			<span class="normal">: </span>
			<xsl:value-of select="cat_ru:BIN"/>
		</xsl:if>
		<xsl:if test="cat_ru:IIN">
			<xsl:if test="string-length(cat_ru:BIN) &gt; 0">
				<span class="normal"> / </span>
			</xsl:if>
			<xsl:if test="string-length(cat_ru:BIN) = 0">
				<span class="normal">, </span>
			</xsl:if>
			<span class="italic">ИИН</span>
			<span class="normal">: </span>
			<xsl:value-of select="cat_ru:IIN"/>
		</xsl:if>
		<xsl:if test="cat_ru:ITN">
			<span class="normal">, </span>
			<span class="italic">ИТН</span>
			<span class="normal">: </span>
			<xsl:value-of select="cat_ru:CategoryCode"/>
			<span class="normal"> / </span>
			<xsl:value-of select="cat_ru:KATOCode"/>
			<xsl:if test="cat_ru:RNN">
				<span class="normal"> / </span>
				<xsl:value-of select="cat_ru:RNN"/>
			</xsl:if>
			<xsl:if test="cat_ru:ITNReserv">
				<span class="normal"> / </span>
				<xsl:value-of select="cat_ru:ITNReserv"/>
			</xsl:if>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RBOrganizationFeatures -->
	<xsl:template match="cat_ru:RBOrganizationFeatures">
		<xsl:if test="cat_ru:UNP">
			<span class="normal">, </span>
			<span class="italic">УНП</span>
			<span class="normal">: </span>
			<xsl:value-of select="cat_ru:UNP"/>
		</xsl:if>
		<xsl:if test="cat_ru:RBIdentificationNumber">
			<span class="normal">, </span>
			<span class="italic">ИНФЛ</span>
			<span class="normal">: </span>
			<xsl:value-of select="cat_ru:RBIdentificationNumber"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RAOrganizationFeatures -->
	<xsl:template match="cat_ru:RAOrganizationFeatures">
		<xsl:if test="cat_ru:UNN">
			<span class="normal">, </span>
			<span class="italic">УНН</span>
			<span class="normal">: </span>
			<xsl:value-of select="cat_ru:UNN"/>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceNumber">
			<span class="normal">, </span>
			<span class="italic">НЗОУ</span>
			<span class="normal">: </span>
			<xsl:value-of select="cat_ru:SocialServiceNumber"/>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceCertificate">
			<span class="normal">, </span>
			<span class="italic">№ справки об отсутв. НЗОУ</span>
			<span class="normal">: </span>
			<xsl:value-of select="cat_ru:SocialServiceCertificate"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:KGOrganizationFeatures -->
	<xsl:template match="cat_ru:KGOrganizationFeatures">
		<xsl:if test="cat_ru:KGINN">
			<span class="italic">, ИНН(ПИН)</span>
			<span class="normal">: </span>
			<xsl:value-of select="cat_ru:KGINN"/>
		</xsl:if>
		<xsl:if test="cat_ru:KGOKPO">
			<span class="italic">, ОКПО</span>
			<span class="normal">: </span>
			<xsl:value-of select="cat_ru:KGOKPO"/>
		</xsl:if>
	</xsl:template>

	<!-- Шаблон для типа catESAD_cu:DimensionType и catESAD_cu:RangeMeasureType-->
	<xsl:template mode="Dimensions" match="*">
		<xsl:param name="separator" select="'x'"/>
		<xsl:for-each select="*">
			<xsl:if test="position()!=1">
				<xsl:text> </xsl:text>
				<xsl:value-of select="$separator"/>
				<xsl:text> </xsl:text>
			</xsl:if>
			<xsl:apply-templates mode="SupplementaryQuantity" select="."/>
		</xsl:for-each>
	</xsl:template>

	<!-- Шаблон для типа cat_cu:SupplementaryQuantityType и catESAD_cu:UnifiedPhysicalMeasureType-->
	<xsl:template mode="SupplementaryQuantity" match="*">
		<xsl:for-each select="*">
			<xsl:if test="position()!=1"><xsl:text> </xsl:text></xsl:if>
			<xsl:choose>
				<xsl:when test="local-name()='MeasureUnitQualifierCode'">
					<xsl:text>(</xsl:text><xsl:value-of select="."/><xsl:text>)</xsl:text>
				</xsl:when>
				<xsl:otherwise><xsl:value-of select="."/></xsl:otherwise>
			</xsl:choose>
		</xsl:for-each>
	</xsl:template>

	<xsl:template match="dcg:GoodsNumeric">
		<xsl:value-of select="cat_ru:CustomsCode"/>/<xsl:value-of select="substring(cat_ru:RegistrationDate,9,2)"/>
		<xsl:value-of select="substring(cat_ru:RegistrationDate,6,2)"/>
		<xsl:value-of select="substring(cat_ru:RegistrationDate,3,2)"/>/<xsl:value-of select="cat_ru:GTDNumber"/>
	</xsl:template>
	
	<xsl:template match="*" mode="gtd_num">
		<xsl:value-of select="cat_ru:CustomsCode"/>/<xsl:value-of select="substring(cat_ru:RegistrationDate,9,2)"/>
		<xsl:value-of select="substring(cat_ru:RegistrationDate,6,2)"/>
		<xsl:value-of select="substring(cat_ru:RegistrationDate,3,2)"/>/<xsl:value-of select="cat_ru:GTDNumber"/>
	</xsl:template>
	
	<xsl:template match="dcg:DTNum">
		<xsl:value-of select="cat_ru:CustomsCode"/>/<xsl:value-of select="substring(cat_ru:RegistrationDate,9,2)"/>
		<xsl:value-of select="substring(cat_ru:RegistrationDate,6,2)"/>
		<xsl:value-of select="substring(cat_ru:RegistrationDate,3,2)"/>/<xsl:value-of select="cat_ru:GTDNumber"/>
	</xsl:template>
</xsl:stylesheet>
