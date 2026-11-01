<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:cltESAD_cu="urn:customs.ru:CUESADCommonLeafTypes:5.17.0" xmlns:reqm="urn:customs.ru:Information:SQDocuments:RequestMarking:5.24.0">
	<!-- Шаблон для типа RequestMarkingType -->
	<xsl:template match="reqm:RequestMarking">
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
										<b>Запрос на представление сведений из ИС «Маркировка»<br/>о маркированном товаре </b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<!--<table>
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
					</xsl:if>-->
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Время и дата запроса</td>
							<td class="value graphMain" style="width:50%">
								<xsl:call-template name="russian_date">
									<xsl:with-param name="dateIn" select="reqm:ReqDate"/>
								</xsl:call-template>
								<xsl:text> </xsl:text>
								<xsl:value-of select="substring(reqm:ReqDate,12,8)"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Направление перемещения</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="reqm:CustomsProcedure"/>
							</td>
						</tr>
					</table>
					<xsl:if test="reqm:CustomsModeCode">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код таможенной процедуры</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="reqm:CustomsModeCode"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="reqm:DeclarationKind">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код особенности декларирования товаров</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="reqm:DeclarationKind"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="reqm:GTDNumber">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Регистрационный номер ДТ</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="reqm:GTDNumber"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="string-length(reqm:Declarant) &gt; 0">
						<div class="title marg-top">Декларант</div>
						<div>
							<xsl:apply-templates select="reqm:Declarant">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="string-length(reqm:Consignee) &gt; 0">
						<div class="title marg-top">Получатель</div>
						<div>
							<xsl:apply-templates select="reqm:Consignee">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="string-length(reqm:Consignor) &gt; 0">
						<div class="title marg-top">Отправитель</div>
						<div>
							<xsl:apply-templates select="reqm:Consignor">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<div class="title marg-top">Маркированные товары</div>
					<table class="bordered">
						<tbody>
							<tr>
								<td width="5%"/>
								<td width="5%"/>
								<td width="5%"/>
								<td width="85%"/>
							</tr>
							<xsl:for-each select="reqm:Goods">
								<tr bgcolor="#808080">
									<td colspan="4">
										<b class="title marg-top">
											<xsl:text>Товар № </xsl:text>
											<xsl:value-of select="reqm:GoodsNumeric"/>
											<xsl:if test="reqm:GoodsTNVEDCode">
												<xsl:text> Код ТН ВЭД </xsl:text>
												<xsl:value-of select="reqm:GoodsTNVEDCode"/>
											</xsl:if>
										</b>
									</td>
								</tr>
								
								<xsl:for-each select="reqm:IdentificationMeansDetails">
									<tr bgcolor="#C0C0C0">
										<td/>
										<td colspan="3" class="title marg-top">
											<b>
												<xsl:text>Код уровня маркировки: </xsl:text>
												<xsl:value-of select="reqm:AggregationKindCode"/>
											</b>
										</td>
									</tr>
									<xsl:for-each select="reqm:IdentificationMeansItemDetails">
										<xsl:if test="reqm:IdentificationMeansKindCode">
											<tr bgcolor="#DCDCDC">
												<td colspan="2"/>
												<td colspan="2" class="title marg-top">
													<b>
														<xsl:text>Код вида средства идентификации: </xsl:text>
														<xsl:value-of select="reqm:IdentificationMeansKindCode"/>
													</b>
												</td>
											</tr>
										</xsl:if>
										<xsl:for-each select="reqm:IdentificationMeansDataUnitDetails">
											<xsl:if test="reqm:AIId">
												<tr>
													<td colspan="3"/>
													<td class="annot graphMain">
														<xsl:text>Идентификатор AI: </xsl:text>
														<xsl:value-of select="reqm:AIId"/>
													</td>
												</tr>
											</xsl:if>
											<tr>
												<td colspan="3"/>
												<td class="annot graphMain">
													<xsl:text>Блок данных средства идентификации: </xsl:text>
													<xsl:value-of select="reqm:IdentifacationMeansUnitCharacterValueId"/>
												</td>
											</tr>
										</xsl:for-each>
									</xsl:for-each>
								</xsl:for-each>
								<tr>
									<td colspan="4">
										<br/>
									</td>
								</tr>
							</xsl:for-each>
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа reqm:OrganizationType -->
	<xsl:template match="reqm:Consignee">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="reqm:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="reqm:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="reqm:OrganizationName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="reqm:OrganizationName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="reqm:CountryA2Code">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="reqm:CountryA2Code"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="reqm:CountryName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Краткое наименование страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="reqm:CountryName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа reqm:OrganizationType -->
	<xsl:template match="reqm:Consignor">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="reqm:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="reqm:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="reqm:OrganizationName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="reqm:OrganizationName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="reqm:CountryA2Code">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="reqm:CountryA2Code"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="reqm:CountryName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Краткое наименование страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="reqm:CountryName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа reqm:OrganizationType -->
	<xsl:template match="reqm:Declarant">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="reqm:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="reqm:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="reqm:OrganizationName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="reqm:OrganizationName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="reqm:CountryA2Code">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="reqm:CountryA2Code"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="reqm:CountryName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Краткое наименование страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="reqm:CountryName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="reqm:GTDNumber">
		<xsl:value-of select="cat_ru:CustomsCode"/>/<xsl:call-template name="russian_date_gtd">
			<xsl:with-param name="dateIn" select="cat_ru:RegistrationDate"/>
		</xsl:call-template>/<xsl:value-of select="cat_ru:GTDNumber"/>
	</xsl:template>
	<!-- Шаблон для типа reqm:GoodsType -->
	<!-- Шаблон для типа reqm:IdentificationMeansDataUnitDetailsType -->
	<xsl:template match="reqm:IdentificationMeansDataUnitDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="reqm:AIId"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="reqm:IdentifacationMeansUnitCharacterValueId"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа reqm:IdentificationMeansDetailsType -->
	<xsl:template match="reqm:IdentificationMeansDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="reqm:AggregationKindCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="reqm:IdentificationMeansItemDetails">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа reqm:IdentificationMeansItemDetailsType -->
	<xsl:template match="reqm:IdentificationMeansItemDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="reqm:IdentificationMeansKindCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="reqm:IdentificationMeansDataUnitDetails">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
			</tr>
		</div>
	</xsl:template>
	<xsl:template name="russian_date_gtd">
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
