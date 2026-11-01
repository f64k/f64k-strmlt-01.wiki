<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:wrs="urn:customs.ru:Information:SQDocuments:WoodReleaseSKVV:5.27.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cltESAD_cu="urn:customs.ru:CUESADCommonLeafTypes:5.17.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<!-- Шаблон для типа WoodReleaseSKVVType -->
	<xsl:template match="wrs:WoodReleaseSKVV">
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
                  width: 267mm;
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
										<b>Сведения о фактически вывезенных с территории РФ круглых материалах и пиломатериалах</b>
									</font>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<table>
										<tr>
											<td class="annot graphMain" style="width:50%">Уникальный идентификатор документа</td>
											<td class="value graphMain" style="width:50%">
												<xsl:value-of select="cat_ru:DocumentID"/>
											</td>
										</tr>
									</table>
								</td>
							</tr>
							<tr>
								<td>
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
								</td>
							</tr>
							<tr>
								<td>
									<xsl:if test="wrs:DTID">
										<table width="100%">
											<tr>
												<td class="annot graphMain" style="width:50%">Регистрационный номер ДТ</td>
												<td class="value graphMain" style="width:50%">
													<xsl:apply-templates select="wrs:DTID"/>
												</td>
											</tr>
										</table>
									</xsl:if>
								</td>
							</tr>
							<tr>
								<td>
									<div class="title marg-top">Товары ДТ</div>
								</td>
							</tr>
							<tr>
								<td>
									<table class="bordered">
										<tbody>
											<tr align="center" class="title">
												<td rowspan="2" class="graphMain bordered">№ п/п</td>
												<td rowspan="2" class="graphMain bordered">Наименование</td>
												<td rowspan="2" class="graphMain bordered">Код товара по ТН ВЭД ЕАЭС</td>
												<td rowspan="2" class="graphMain bordered">Код товара в соответствии с классификатором дополнительной таможенной информации</td>
												<td colspan="5" class="graphMain bordered">Характеристика товаров в группе</td>
												<td rowspan="2" class="graphMain bordered">Количество товара в дополнительной единице измерения</td>
												<td rowspan="2" class="graphMain bordered">Номера бирок</td>
											</tr>
											<tr align="center" class="title">
												<td class="graphMain bordered">№ п/п группы</td>
												<td class="graphMain bordered">№ п/п записи в группе</td>
												<td class="graphMain bordered">Наименование сортимента</td>
												<td class="graphMain bordered">Объем товара в соответствии с контрактом</td>
												<td class="graphMain bordered">Фактический объем товара</td>
											</tr>
											<xsl:for-each select="wrs:Goods">
												<xsl:variable name="GGI" select="count(wrs:GoodsGroupInformation)"/>
												<xsl:choose>
													<xsl:when test="wrs:GoodsGroupInformation">
														<xsl:for-each select="wrs:GoodsGroupInformation">
															<tr align="center">
																<xsl:variable name="pos" select="position()"/>
																<xsl:choose>
																	<xsl:when test="$pos=1">
																		<td class="graphMain bordered">
																			<xsl:attribute name="rowspan"><xsl:value-of select="$GGI"/></xsl:attribute>
																			<xsl:value-of select="../wrs:GoodsNumeric"/>
																		</td>
																		<td class="graphMain bordered">
																			<xsl:attribute name="rowspan"><xsl:value-of select="$GGI"/></xsl:attribute>
																			<xsl:for-each select="../wrs:GoodsDescription">
																				<xsl:if test="position()!=1">
																					<xsl:text>&#160;</xsl:text>
																				</xsl:if>
																				<xsl:value-of select="."/>
																			</xsl:for-each>
																		</td>
																		<td class="graphMain bordered">
																			<xsl:attribute name="rowspan"><xsl:value-of select="$GGI"/></xsl:attribute>
																			<xsl:value-of select="../wrs:GoodsTNVEDCode"/>
																		</td>
																		<td class="graphMain bordered">
																			<xsl:attribute name="rowspan"><xsl:value-of select="$GGI"/></xsl:attribute>
																			<xsl:value-of select="../wrs:GoodsAddTNVEDCode"/>
																		</td>
																	</xsl:when>
																</xsl:choose>
																<td class="graphMain bordered">
																	<xsl:value-of select="wrs:GroupNum"/>
																</td>
																<td class="graphMain bordered">
																	<xsl:value-of select="wrs:LineNum"/>
																</td>
																<td class="graphMain bordered">
																	<xsl:value-of select="wrs:WoodSortiment"/>
																</td>
																<td class="graphMain bordered">
																	<xsl:if test="wrs:ContractVolumeMeasure">
																		<xsl:apply-templates mode="SupplementaryQuantity" select="wrs:ContractVolumeMeasure"/>
																	</xsl:if>
																</td>
																<td class="graphMain bordered">
																	<xsl:if test="wrs:FactVolumeMeasure">
																		<xsl:apply-templates mode="SupplementaryQuantity" select="wrs:FactVolumeMeasure"/>
																	</xsl:if>
																</td>
																<xsl:choose>
																	<xsl:when test="$pos=1">
																		<td class="graphMain bordered">
																			<xsl:attribute name="rowspan"><xsl:value-of select="$GGI"/></xsl:attribute>
																			<xsl:if test="../wrs:SupplementaryGoodsQuantity">
																				<xsl:apply-templates mode="SupplementaryQuantity" select="../wrs:SupplementaryGoodsQuantity"/>
																			</xsl:if>
																		</td>
																		<td class="graphMain bordered">
																			<xsl:attribute name="rowspan"><xsl:value-of select="$GGI"/></xsl:attribute>
																			<xsl:for-each select="../wrs:WoodTag">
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
														<tr align="center">
															<td class="graphMain bordered">
																<xsl:value-of select="wrs:GoodsNumeric"/>
															</td>
															<td class="graphMain bordered">
																<xsl:for-each select="wrs:GoodsDescription">
																	<xsl:if test="position()!=1">
																		<xsl:text>&#160;</xsl:text>
																	</xsl:if>
																	<xsl:value-of select="."/>
																</xsl:for-each>
															</td>
															<td class="graphMain bordered">
																<xsl:value-of select="wrs:GoodsTNVEDCode"/>
															</td>
															<td class="graphMain bordered">
																<xsl:value-of select="wrs:GoodsAddTNVEDCode"/>
															</td>
															<td class="graphMain bordered"/>
															<td class="graphMain bordered"/>
															<td class="graphMain bordered"/>
															<td class="graphMain bordered"/>
															<td class="graphMain bordered"/>
															<td class="graphMain bordered">
																<xsl:if test="wrs:SupplementaryGoodsQuantity">
																	<xsl:apply-templates mode="SupplementaryQuantity" select="wrs:SupplementaryGoodsQuantity"/>
																</xsl:if>
															</td>
															<td class="graphMain bordered">
																<xsl:for-each select="wrs:WoodTag">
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
								</td>
							</tr>
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="wrs:DTID">
		<xsl:value-of select="cat_ru:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:call-template name="gtd_date">
			<xsl:with-param name="dateIn" select="cat_ru:RegistrationDate"/>
		</xsl:call-template>
		<xsl:text>/</xsl:text>
		<xsl:value-of select="cat_ru:GTDNumber"/>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:SupplementaryQuantityType -->
	<xsl:template match="wrs:FactVolumeMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Количество товара в единице измерения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="translate(cat_ru:GoodsQuantity, '.', ',')"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:MeasureUnitQualifierName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Условное обозначение единицы измерения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:MeasureUnitQualifierName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:MeasureUnitQualifierCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код единицы измерения в соответствии с единицами измерения, применяемыми в ТН ВЭД ЕАЭС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:MeasureUnitQualifierCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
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
