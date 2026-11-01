<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:wrd="urn:customs.ru:Information:SQDocuments:WoodReleaseDT:5.27.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cltESAD_cu="urn:customs.ru:CUESADCommonLeafTypes:5.17.0" xmlns:RUDECLcat="urn:customs.ru:RUDeclCommonAggregateTypesCust:5.27.0" xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.27.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<!-- Шаблон для типа WoodReleaseDTType -->
	<xsl:template match="wrd:WoodReleaseDT">
		<xsl:param name="w" select="190"/>
		<html>
			<head>
				<style>
                  body {
                  background: #cccccc;
                  font-family: Arial;
                  }

                  div
                  {
                  white-space: normal;
                  }

                  div.page {
                  /*width: 267mm;*/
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
				<div class="page">
					<table width="100%">
						<tbody>
							<tr>
								<td align="center" class="title">
									<font size="4">
										<b>Сведения из декларации на товары о задекларированных круглых материалах и пиломатериалах</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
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
					</xsl:if>
					<xsl:if test="wrd:DTID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Регистрационный номер ДТ</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="wrd:DTID">
										<!--xsl:with-param name="wdth" select="$w"/-->
									</xsl:apply-templates>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="wrd:CustomsModeCode">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код таможенной процедуры</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="wrd:CustomsModeCode"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="wrd:ESADout_CUConsignor">
						<div class="title marg-top">Сведения об отправителе товаров</div>
						<div>
							<xsl:apply-templates mode="Organization" select="wrd:ESADout_CUConsignor"/>
						</div>
					</xsl:if>
					<xsl:if test="wrd:ESADout_CUConsignee">
						<div class="title marg-top">Сведения о получателе товаров</div>
						<div>
							<xsl:apply-templates mode="Organization" select="wrd:ESADout_CUConsignee"/>
						</div>
					</xsl:if>
					<xsl:if test="wrd:FinancialAdjustingResponsiblePerson">
						<div class="title marg-top">Лицо ответственное за финансовое урегулирование</div>
						<div>
							<xsl:apply-templates mode="Organization" select="wrd:FinancialAdjustingResponsiblePerson"/>
						</div>
					</xsl:if>
					<div class="title marg-top">Товары ДТ</div>
					<table width="100%" class="annot graphMain">
						<tbody>
							<tr align="center" class="title">
								<td rowspan="2" class="graphMain bordered">№ п/п</td>
								<td rowspan="2" class="graphMain bordered">Наименование </td>
								<td rowspan="2" class="graphMain bordered">Код ТН ВЭД ЕАЭС</td>
								<td rowspan="2" class="graphMain bordered">Код в соответствии с классификатором дополнительной таможенной информации</td>
								<td colspan="6" class="graphMain bordered">Описание и характеристика</td>
								<td rowspan="2" class="graphMain bordered">Количество в дополнительной единице измерения</td>
								<td rowspan="2" class="graphMain bordered">Номера бирок</td>
							</tr>
							<tr align="center" class="title">
								<td class="graphMain bordered">Описание</td>
								<td class="graphMain bordered">Кодовое обозначение компонента машины в соответствии с ТН ВЭД ЕАЭС</td>
								<td class="graphMain bordered">Номер компонента товара, перемещаемого в несобранном или разобранном виде</td>
								<td class="graphMain bordered">Сборочный номер компонента</td>
								<td class="graphMain bordered">Характеристика товара в группе</td>
								<td class="graphMain bordered">Порядковый номер группы</td>
							</tr>
							<xsl:for-each select="wrd:Goods">
								<xsl:variable select="count(wrd:GoodsGroupDescription)" name="GGD"/>
								<xsl:choose>
									<xsl:when test="wrd:GoodsGroupDescription">
										<xsl:for-each select="wrd:GoodsGroupDescription">
											<xsl:variable select="position()" name="pos"/>
											<tr>
												<xsl:choose>
													<xsl:when test="$pos=1">
														<td class="graphMain bordered">
															<xsl:attribute name="rowspan"><xsl:value-of select="$GGD"/></xsl:attribute>
															<xsl:value-of select="../wrd:GoodsNumeric[position() = $pos]"/>
														</td>
														<td class="graphMain bordered">
															<xsl:attribute name="rowspan"><xsl:value-of select="$GGD"/></xsl:attribute>
															<xsl:for-each select="../wrd:GoodsDescription[position() = $pos]">
																<xsl:if test="position()!=1">
																	<br/>
																</xsl:if>
																<xsl:value-of select="."/>
															</xsl:for-each>
														</td>
														<td class="graphMain bordered">
															<xsl:attribute name="rowspan"><xsl:value-of select="$GGD"/></xsl:attribute>
															<xsl:value-of select="../wrd:GoodsTNVEDCode[position() = $pos]"/>
														</td>
														<td class="graphMain bordered">
															<xsl:attribute name="rowspan"><xsl:value-of select="$GGD"/></xsl:attribute>
															<xsl:value-of select="../wrd:GoodsAddTNVEDCode[position() = $pos]"/>
														</td>
													</xsl:when>
												</xsl:choose>
												<td class="graphMain bordered">
													<xsl:for-each select="catESAD_cu:GoodsDescription">
														<xsl:if test="position()!=1">
															<br/>
														</xsl:if>
														<xsl:value-of select="."/>
													</xsl:for-each>
												</td>
												<td class="graphMain bordered">
													<xsl:value-of select="catESAD_cu:RKTNVED"/>
												</td>
												<td class="graphMain bordered">
													<xsl:value-of select="catESAD_cu:ObjectOrdinal"/>
												</td>
												<td class="graphMain bordered">
													<xsl:value-of select="catESAD_cu:ComponentNumber"/>
												</td>
												<td class="graphMain bordered">
													<xsl:for-each select="catESAD_cu:GoodsGroupInformation">
														<xsl:for-each select="*">
															<xsl:choose>
																<xsl:when test="contains(local-name(),'Date')">
																	<xsl:call-template name="russian_date">
																		<xsl:with-param name="dateIn" select="."/>
																	</xsl:call-template>
																</xsl:when>
																<xsl:when test="local-name()='WoodDescriptionDetails'">
																	<xsl:apply-templates mode="WoodDescriptionDetails" select="."/>
																</xsl:when>
																<xsl:when test="local-name()='Dimensions'">
																	<xsl:apply-templates mode="Dimensions" select="."/>
																</xsl:when>
																<xsl:when test="local-name()='GoodsGroupQuantity'">
																	<xsl:apply-templates mode="SupplementaryQuantity" select="."/>
																</xsl:when>
																<xsl:when test="local-name()='LicenseGroup'">
																	<xsl:if test="not(preceding-sibling::*[local-name()='LicenseGroup'])">
																		<!--для unbounted элемента LicenseGroup выведем сразу все, как только всетретили первый-->
																		<xsl:for-each select="../*[local-name()='LicenseGroup']">
																			<xsl:if test="position()=1">
																				<xsl:text>Сведения о разрешительном документе к товарной группе: </xsl:text>
																			</xsl:if>
																			<xsl:if test="position()!=1">
																				<xsl:text>; </xsl:text>
																			</xsl:if>
																			<xsl:apply-templates select="."/>
																		</xsl:for-each>
																	</xsl:if>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:apply-templates select="."/>
																</xsl:otherwise>
															</xsl:choose>
															<xsl:if test="position()!=last()">
																<xsl:text> </xsl:text>
															</xsl:if>
														</xsl:for-each>
														<xsl:if test="position()!=last()">
															<br/>
														</xsl:if>
														<br/>
													</xsl:for-each>
												</td>
												<td class="graphMain bordered">
													<xsl:value-of select="catESAD_cu:GroupNum"/>
												</td>
												<xsl:choose>
													<xsl:when test="$pos=1">
														<td class="graphMain bordered">
															<xsl:attribute name="rowspan"><xsl:value-of select="$GGD"/></xsl:attribute>
															<xsl:if test="../wrd:SupplementaryGoodsQuantity">
																<xsl:apply-templates mode="SupplementaryQuantity" select="../wrd:SupplementaryGoodsQuantity"/>
															</xsl:if>
														</td>
														<td class="graphMain bordered">
															<xsl:attribute name="rowspan"><xsl:value-of select="$GGD"/></xsl:attribute>
															<xsl:for-each select="../wrd:WoodTag">
																<xsl:if test="position()!=1">
																	<br/>
																</xsl:if>
																<xsl:value-of select="."/>
															</xsl:for-each>
														</td>
													</xsl:when>
												</xsl:choose>
											</tr>
										</xsl:for-each>
									</xsl:when>
									<xsl:otherwise>
										<tr>
											<td class="graphMain bordered">
												<xsl:value-of select="wrd:GoodsNumeric"/>
											</td>
											<td class="graphMain bordered">
												<xsl:for-each select="wrd:GoodsDescription">
													<xsl:if test="position()!=1">
														<br/>
													</xsl:if>
													<xsl:value-of select="."/>
												</xsl:for-each>
											</td>
											<td class="graphMain bordered">
												<xsl:value-of select="wrd:GoodsTNVEDCode"/>
											</td>
											<td class="graphMain bordered">
												<xsl:value-of select="wrd:GoodsAddTNVEDCode"/>
											</td>
											<td class="graphMain bordered">
												<xsl:for-each select="catESAD_cu:GoodsDescription">
													<xsl:if test="position()!=1">
														<br/>
													</xsl:if>
													<xsl:value-of select="."/>
												</xsl:for-each>
											</td>
											<td class="graphMain bordered">
												<xsl:value-of select="catESAD_cu:RKTNVED"/>
											</td>
											<td class="graphMain bordered">
												<xsl:value-of select="catESAD_cu:ObjectOrdinal"/>
											</td>
											<td class="graphMain bordered">
												<xsl:value-of select="catESAD_cu:ComponentNumber"/>
											</td>
											<td class="graphMain bordered"/>
											<td class="graphMain bordered">
												<xsl:value-of select="catESAD_cu:GroupNum"/>
											</td>
											<td class="graphMain bordered">
												<xsl:if test="wrd:SupplementaryGoodsQuantity">
													<xsl:apply-templates mode="SupplementaryQuantity" select="wrd:SupplementaryGoodsQuantity"/>
												</xsl:if>
											</td>
											<td class="graphMain bordered">
												<xsl:for-each select="wrd:WoodTag">
													<xsl:if test="position()!=1">
														<br/>
													</xsl:if>
													<xsl:value-of select="."/>
												</xsl:for-each>
											</td>
										</tr>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</tbody>
					</table>
					<br/>
					<br/>
					<xsl:if test="wrd:CompareInfo">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Сведения о результатах сверки ДТ и ДСД</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="wrd:CompareInfo"/>
								</td>
							</tr>
						</table>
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
						<xsl:value-of select="RUScat_ru:UnifiedCode"/>
					</td>
				</tr>
			</table>
			<xsl:if test="RUScat_ru:CodeListId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Обозначение справочника (классификатора), в соответствии с которым указан код</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="RUScat_ru:CodeListId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<xsl:template mode="document" match="*">
		<xsl:value-of select="cat_ru:PrDocumentName"/>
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
	</xsl:template>
	<!-- Шаблон для типа cat_ru:ContactType -->
	<xsl:template match="RUScat_ru:CommunicationDetails">
		<xsl:if test="cat_ru:Phone">
			<xsl:text> т.: </xsl:text>
			<xsl:for-each select="cat_ru:Phone">
				<xsl:value-of select="."/>
				<xsl:if test="position()!=last()">, </xsl:if>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="cat_ru:Fax">
			<xsl:text> факс: </xsl:text>
			<xsl:value-of select="cat_ru:Fax"/>
		</xsl:if>
		<xsl:if test="cat_ru:Telex">
			<xsl:text> телекс: </xsl:text>
			<xsl:value-of select="cat_ru:Telex"/>
		</xsl:if>
		<xsl:if test="cat_ru:E_mail">
			<xsl:text> e-mail: </xsl:text>
			<xsl:for-each select="cat_ru:E_mail">
				<xsl:value-of select="."/>
				<xsl:if test="position()!=last()">, </xsl:if>
			</xsl:for-each>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:RUIdentityCardType -->
	<xsl:template mode="IdentityCardStr" match="RUScat_ru:IdentityCard">
		<xsl:for-each select="*">
			<xsl:choose>
				<xsl:when test="local-name()='IdentityCardDate'">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="."/>
					</xsl:call-template>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="."/>
				</xsl:otherwise>
			</xsl:choose>
			<xsl:if test="position()!=last()">
				<xsl:text> </xsl:text>
			</xsl:if>
		</xsl:for-each>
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
							<xsl:if test="not(../../RUScat_ru:CounryName)">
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
	<!-- Шаблон для типа RUScat_ru:OrganizationType -->
	<xsl:template match="RUScat_ru:SubjectBranch">
		<table>
			<xsl:if test="cat_ru:OrganizationName">
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование организации / ФИО физического лица</td>
					<td class="value graphMain" style="width:50%">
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
						<xsl:if test="cat_ru:OrganizationLanguage">
							<xsl:text> (</xsl:text>
							<xsl:value-of select="cat_ru:OrganizationLanguage"/>
							<xsl:text>)</xsl:text>
						</xsl:if>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="cat_ru:RFOrganizationFeatures">
				<tr>
					<td class="annot graphMain" style="width:50%">Сведения об организации. Особенности Российской Федерации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:RFOrganizationFeatures"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="cat_ru:RKOrganizationFeatures">
				<tr>
					<td class="annot graphMain" style="width:50%">Сведения об организации. Особенности Республики Казахстан</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:RKOrganizationFeatures"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="cat_ru:RBOrganizationFeatures">
				<tr>
					<td class="annot graphMain" style="width:50%">Сведения об организации. Особенности Республики Беларусь</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:RBOrganizationFeatures"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="cat_ru:RAOrganizationFeatures">
				<tr>
					<td class="annot graphMain" style="width:50%">Сведения об организации. Особенности Республики Армения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:RAOrganizationFeatures"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="cat_ru:KGOrganizationFeatures">
				<tr>
					<td class="annot graphMain" style="width:50%">Сведения об организации. Особенности Кыргызской Республики</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:KGOrganizationFeatures"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="RUScat_ru:CountryA2Code">
				<tr>
					<td class="annot graphMain" style="width:50%">Кодовое обозначение страны</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="RUScat_ru:CountryA2Code"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="RUScat_ru:BusinessEntityTypeCode">
				<tr>
					<td class="annot graphMain" style="width:50%">Организационно-правовая форма </td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="RUScat_ru:BusinessEntityTypeCode"/>
						<xsl:text>&#160;</xsl:text>
						<xsl:value-of select="RUScat_ru:BusinessEntityTypeName"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="RUScat_ru:UITN">
				<tr>
					<td class="annot graphMain" style="width:50%">Уникальный идентификационный таможенный номер, присвоенный юридическому или физическому лицу</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="RUScat_ru:UITN"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="RUScat_ru:PersonId">
				<tr>
					<td class="annot graphMain" style="width:50%">Уникальный идентификатор физического лица</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="RUScat_ru:PersonId"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="RUScat_ru:IdentityCard">
				<tr>
					<td class="annot graphMain" style="width:50%">Сведения о документе, удостоверяющем личность физического лица</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="IdentityCardStr" select="RUScat_ru:IdentityCard">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="RUScat_ru:SubjectAddressDetails">
				<tr>
					<td class="annot graphMain" style="width:50%">Адрес</td>
					<td class="value graphMain" style="width:50%">
						<xsl:for-each select="RUScat_ru:SubjectAddressDetails">
							<xsl:apply-templates select="."/>
							<br/>
						</xsl:for-each>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="RUScat_ru:CommunicationDetails">
				<tr>
					<td class="annot graphMain" style="width:50%">Контактные реквизиты</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="RUScat_ru:CommunicationDetails"/>
					</td>
				</tr>
			</xsl:if>
		</table>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:UITN40Type -->
	<xsl:template match="RUScat_ru:UITN">
		<xsl:value-of select="RUScat_ru:UITNCode"/>
		<xsl:if test="RUScat_ru:CountryCode"> (<xsl:value-of select="RUScat_ru:CountryCode"/>)</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:DimensionType -->
	<xsl:template mode="Dimensions" match="*">
		<xsl:param name="separator" select="'x'"/>
		<xsl:for-each select="*">
			<xsl:if test="position()!=1">
				<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				<xsl:value-of select="$separator"/>
				<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
			</xsl:if>
			<xsl:apply-templates mode="SupplementaryQuantity" select="."/>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:GoodsGroupInformationType -->
	<xsl:template match="catESAD_cu:GoodsGroupInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="catESAD_cu:Manufacturer"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="catESAD_cu:TradeMark"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="catESAD_cu:ProductionPlaceName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="catESAD_cu:GoodsMark"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="catESAD_cu:GoodsModel"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="catESAD_cu:GoodsMarking"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="catESAD_cu:GoodsStandard"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="catESAD_cu:GoodsSort"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="catESAD_cu:WoodDescriptionDetails">
						<xsl:apply-templates mode="WoodDescriptionDetails" select="catESAD_cu:WoodDescriptionDetails">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="catESAD_cu:Dimensions">
						<xsl:apply-templates mode="Dimensions" select="catESAD_cu:Dimensions">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="catESAD_cu:DateIssue"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="catESAD_cu:SerialNumber">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="catESAD_cu:GoodsGroupQuantity">
						<xsl:apply-templates mode="SupplementaryQuantity" select="catESAD_cu:GoodsGroupQuantity">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="catESAD_cu:RecordId"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="catESAD_cu:LineNum"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="translate(catESAD_cu:InvoicedCost, '.', ',')"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="catESAD_cu:LicenseGroup">
						<xsl:apply-templates select="catESAD_cu:LicenseGroup">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:SupplementaryQuantityType -->
	<xsl:template mode="SupplementaryQuantity" match="*">
		<xsl:for-each select="*">
			<xsl:if test="position()!=1">
				<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
			</xsl:if>
			<xsl:choose>
				<xsl:when test="local-name()='MeasureUnitQualifierCode'">
					<xsl:text>(</xsl:text>
					<xsl:value-of select="."/>
					<xsl:text>)</xsl:text>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="."/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="catESAD_cu:LicDocument">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:apply-templates select="catESAD_cu:LicDocument" mode="document"/>
		</div>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:LicenseGroupType -->
	<xsl:template match="catESAD_cu:LicenseGroup">
		<xsl:if test="catESAD_cu:LicDocument">
			<xsl:apply-templates mode="document" select="catESAD_cu:LicDocument"/>
		</xsl:if>
		<xsl:if test="catESAD_cu:RecordId">
			<xsl:text> № записи: </xsl:text>
			<xsl:value-of select="catESAD_cu:RecordId"/>
		</xsl:if>
		<xsl:if test="catESAD_cu:GoodsNumericLic">
			<xsl:text> № товара: </xsl:text>
			<xsl:value-of select="catESAD_cu:GoodsNumericLic"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:WoodDescriptionDetailsType -->
	<xsl:template mode="WoodDescriptionDetails" match="*">
		<xsl:for-each select="*">
			<xsl:if test="position()!=1">
				<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
			</xsl:if>
			<xsl:if test="local-name()='WoodSortiment'">
				<xsl:text>Наим.сортимента: </xsl:text>
				<xsl:value-of select="."/>
			</xsl:if>
			<xsl:if test="local-name()='WoodKind'">
				<xsl:text>Порода древесины: </xsl:text>
				<xsl:value-of select="."/>
			</xsl:if>
			<xsl:if test="local-name()='ProductSortName'">
				<xsl:text>Наименование сорта:</xsl:text>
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
	<!-- Шаблон для типа cat_ru:ITNKZType -->
	<xsl:template match="RUScat_ru:BusinessEntityTypeCode">
		<xsl:text>Код ОПФ: </xsl:text>
		<xsl:value-of select="RUScat_ru:UnifiedCode"/>
		<xsl:if test="RUScat_ru:CodeListId"> (по справ. <xsl:value-of select="RUScat_ru:CodeListId"/>)</xsl:if>
	</xsl:template>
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
	<xsl:template match="cat_ru:KGOrganizationFeatures">
		<xsl:if test="cat_ru:KGINN">
			<xsl:text>ИНН / ПИН: </xsl:text>
			<xsl:value-of select="cat_ru:KGINN"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:KGOKPO">
			<xsl:text>ОКПО: </xsl:text>
			<xsl:value-of select="cat_ru:KGOKPO"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="cat_ru:RAOrganizationFeatures">
		<xsl:if test="cat_ru:UNN">
			<xsl:text>УНН: </xsl:text>
			<xsl:value-of select="cat_ru:UNN"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceNumber">
			<xsl:text>НЗОУ: </xsl:text>
			<xsl:value-of select="cat_ru:SocialServiceNumber"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceCertificate">
			<xsl:text>Номер справки об НЗОУ: </xsl:text>
			<xsl:value-of select="cat_ru:SocialServiceCertificate"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="cat_ru:RBOrganizationFeatures">
		<xsl:if test="cat_ru:UNP">
			<xsl:text>УНП: </xsl:text>
			<xsl:value-of select="cat_ru:UNP"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:RBIdentificationNumber">
			<xsl:text>Идентификационный номер физ.лица: </xsl:text>
			<xsl:value-of select="cat_ru:RBIdentificationNumber"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="cat_ru:RFOrganizationFeatures">
		<xsl:if test="cat_ru:OGRN">
			<xsl:text>ОГРН/ОГРНИП: </xsl:text>
			<xsl:value-of select="cat_ru:OGRN"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:INN">
			<xsl:text>ИНН: </xsl:text>
			<xsl:value-of select="cat_ru:INN"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:KPP">
			<xsl:text>КПП: </xsl:text>
			<xsl:value-of select="cat_ru:KPP"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="cat_ru:RKOrganizationFeatures">
		<xsl:if test="cat_ru:BIN">
			<xsl:text>БИН: </xsl:text>
			<xsl:value-of select="cat_ru:BIN"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:IIN">
			<xsl:text>ИИН: </xsl:text>
			<xsl:value-of select="cat_ru:IIN"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:ITN">
			<xsl:text>ИТН: </xsl:text>
			<xsl:apply-templates select="cat_ru:ITN"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="wrd:DTID">
		<xsl:value-of select="cat_ru:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:call-template name="gtd_date">
			<xsl:with-param name="dateIn" select="cat_ru:RegistrationDate"/>
		</xsl:call-template>
		<xsl:text>/</xsl:text>
		<xsl:value-of select="cat_ru:GTDNumber"/>
	</xsl:template>
	<!-- Шаблон для типа RUDECLcat:GoodsShipmentSubjectDetailsType -->
	<xsl:template mode="Organization" match="*">
		<div>
			<table>
				<xsl:if test="cat_ru:OrganizationName">
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование организации / ФИО физического лица</td>
						<td class="value graphMain" style="width:50%">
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
							<xsl:if test="cat_ru:OrganizationLanguage">
								<xsl:text> (</xsl:text>
								<xsl:value-of select="cat_ru:OrganizationLanguage"/>
								<xsl:text>)</xsl:text>
							</xsl:if>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="cat_ru:RFOrganizationFeatures">
					<tr>
						<td class="annot graphMain" style="width:50%">Сведения об организации. Особенности Российской Федерации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:RFOrganizationFeatures"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="cat_ru:RKOrganizationFeatures">
					<tr>
						<td class="annot graphMain" style="width:50%">Сведения об организации. Особенности Республики Казахстан</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:RKOrganizationFeatures"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="cat_ru:RBOrganizationFeatures">
					<tr>
						<td class="annot graphMain" style="width:50%">Сведения об организации. Особенности Республики Беларусь</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:RBOrganizationFeatures"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="cat_ru:RAOrganizationFeatures">
					<tr>
						<td class="annot graphMain" style="width:50%">Сведения об организации. Особенности Республики Армения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:RAOrganizationFeatures"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="cat_ru:KGOrganizationFeatures">
					<tr>
						<td class="annot graphMain" style="width:50%">Сведения об организации. Особенности Кыргызской Республики</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:KGOrganizationFeatures"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="RUScat_ru:CountryA2Code">
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="RUScat_ru:CountryA2Code"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="RUScat_ru:BusinessEntityTypeCode">
					<tr>
						<td class="annot graphMain" style="width:50%">Организационно-правовая форма </td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:BusinessEntityTypeCode"/>
							<xsl:text>&#160;</xsl:text>
							<xsl:value-of select="RUScat_ru:BusinessEntityTypeName"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="RUScat_ru:UITN">
					<tr>
						<td class="annot graphMain" style="width:50%">Уникальный идентификационный таможенный номер, присвоенный юридическому или физическому лицу</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:UITN"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="RUScat_ru:PersonId">
					<tr>
						<td class="annot graphMain" style="width:50%">Уникальный идентификатор физического лица</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="RUScat_ru:PersonId"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="RUScat_ru:IdentityCard">
					<tr>
						<td class="annot graphMain" style="width:50%">Сведения о документе, удостоверяющем личность физического лица</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates mode="IdentityCardStr" select="RUScat_ru:IdentityCard"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="RUScat_ru:SubjectAddressDetails">
					<tr>
						<td class="annot graphMain" style="width:50%">Адрес</td>
						<td class="value graphMain" style="width:50%">
							<xsl:for-each select="RUScat_ru:SubjectAddressDetails">
								<xsl:apply-templates select="."/>
								<br/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="RUScat_ru:CommunicationDetails">
					<tr>
						<td class="annot graphMain" style="width:50%">Контактные реквизиты</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:CommunicationDetails"/>
						</td>
					</tr>
				</xsl:if>
			</table>
			<xsl:if test="RUScat_ru:SubjectBranch">
				<div class="title marg-top">Сведения об обособленном подразделении</div>
				<div>
					<xsl:apply-templates select="RUScat_ru:SubjectBranch"/>
				</div>
			</xsl:if>
			<xsl:if test="RUDECLcat:EqualIndicator">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак совпадения (несовпадения) сведений со сведениями о декларанте (заявителе): </td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="RUDECLcat:EqualIndicator='true' or RUDECLcat:EqualIndicator='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="RUDECLcat:EqualIndicator='false' or RUDECLcat:EqualIndicator='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="RUDECLcat:EqualIndicator"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="wrd:DeclarantEqualFlag">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак совпадения сведений со сведениями, заявляемыми в гр. 14 ДТ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="wrd:DeclarantEqualFlag='true' or wrd:DeclarantEqualFlag='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="wrd:DeclarantEqualFlag='false' or wrd:DeclarantEqualFlag='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="wrd:DeclarantEqualFlag"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUDECLcat:ExchangePostOfficeCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код учреждения обмена (подачи) международных почтовых отправлений</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="RUDECLcat:ExchangePostOfficeCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUDECLcat:SubjectAdditionalCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код особенности сведений о субъекте</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="RUDECLcat:SubjectAdditionalCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа wrd:GoodsType -->
	<xsl:template match="wrd:Goods">
		<tr>
			<xsl:variable select="position()" name="pos"/>
			<xsl:variable select="count(wrd:GoodsGroupDescription)" name="GGD"/>
			<xsl:choose>
				<xsl:when test="$pos=1">
					<td class="graphMain bordered">
						<xsl:attribute name="rowspan"><xsl:value-of select="$GGD"/></xsl:attribute>
						<xsl:value-of select="wrd:GoodsNumeric"/>
						<xsl:text>строк:</xsl:text>
						<xsl:value-of select="$GGD"/>
					</td>
					<td class="graphMain bordered">
						<xsl:attribute name="rowspan"><xsl:value-of select="$GGD"/></xsl:attribute>
						<xsl:for-each select="wrd:GoodsDescription">
							<xsl:if test="position()!=1">
								<br/>
							</xsl:if>
							<xsl:value-of select="."/>
						</xsl:for-each>
					</td>
					<td class="graphMain bordered">
						<xsl:attribute name="rowspan"><xsl:value-of select="$GGD"/></xsl:attribute>
						<xsl:value-of select="wrd:GoodsTNVEDCode"/>
					</td>
					<td class="graphMain bordered">
						<xsl:attribute name="rowspan"><xsl:value-of select="$GGD"/></xsl:attribute>
						<xsl:value-of select="wrd:GoodsAddTNVEDCode"/>
					</td>
				</xsl:when>
			</xsl:choose>
			<td class="graphMain bordered">
				<xsl:if test="wrd:GoodsGroupDescription">
					<xsl:for-each select="wrd:GoodsGroupDescription">
						<xsl:apply-templates select="wrd:GoodsGroupDescription"/>
					</xsl:for-each>
				</xsl:if>
			</td>
			<xsl:choose>
				<xsl:when test="$pos=1">
					<td class="graphMain bordered">
						<xsl:attribute name="rowspan"><xsl:value-of select="$GGD"/></xsl:attribute>
						<xsl:if test="wrd:SupplementaryGoodsQuantity">
							<xsl:apply-templates mode="SupplementaryQuantity" select="wrd:SupplementaryGoodsQuantity"/>
						</xsl:if>
					</td>
					<td class="graphMain bordered">
						<xsl:attribute name="rowspan"><xsl:value-of select="$GGD"/></xsl:attribute>
						<xsl:for-each select="../../wrd:WoodTag">
							<xsl:if test="position()!=1">
								<br/>
							</xsl:if>
							<xsl:value-of select="."/>
						</xsl:for-each>
					</td>
				</xsl:when>
			</xsl:choose>
		</tr>
		<xsl:for-each select="wrd:GoodsGroupDescription"/>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:GoodsGroupDescriptionType -->
	<xsl:template name="gtd_date">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>
				<xsl:value-of select="substring($dateIn,6,2)"/>
				<xsl:value-of select="substring($dateIn,3,2)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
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
