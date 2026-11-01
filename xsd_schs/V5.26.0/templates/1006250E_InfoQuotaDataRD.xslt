<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:iqdrd="urn:customs.ru:Information:CustomsDocuments:InfoQuotaDataRD:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<!-- Шаблон для типа InfoQuotaDataRDType -->
   <!--xsl:output doctype-public="-//W3C//DTD XHTML 1.0 Strict//EN" doctype-system="http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd" encoding="utf-8" indent="yes" media-type="text/html" method="html" omit-xml-declaration="yes" version="1.0"/-->
	<xsl:template match="iqdrd:InfoQuotaDataRD">
		<html>
			<head>
				<style>
					body {
					background: #cccccc;
					}

					div
					{
					font-family: Arial;
					font-size: 11pt;
					}

					div.page {
					width: 190mm;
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
					margin-top: 0px;
					table-layout: fixed;
					word-wrap: break-word;
					}

					.ext
					{
					width: 100%;
					border: 0;
					empty-cells: show;
					border-collapse: collapse;
					margin: 2px;
					padding: 0px;
					border-spacing: 0px;
					border: solid 1px windowtext;
					}

					.graph {
					font-family: Arial;
					font-size: 10pt;
					}

					.underline { 
					font-family: Arial;
					font-size: 7pt;
					vertical-align:top;
					}
					
					.value
					{
					vertical-align:bottom;
					border-bottom: solid 1px black;
					font-family: Arial;
					font-size: 11pt;
					}

					div.title, tr.title td { font-weight:bold;  }

					.bordered { 
					border-collapse: collapse; 
					border: solid 1px windowtext;
					}
					td.bordered
					{
					border: solid 1px windowtext;
					}
					tr.bordered
					{
					border: solid 1px windowtext;
					}

					td.graphMain
					{
					vertical-align:top;
					}

					td.graphCenter_trbl
					{
					vertical-align:center;
					border: solid 1px windowtext;
					}

					td.graphCenter_rb
					{
					vertical-align:center;
					border-top: 0px;
					border-right: solid 1px windowtext;
					border-bottom: solid 1px windowtext;
					border-left: 0px;
					}

					td.graphCenter_rbl
					{
					vertical-align:center;
					border-top: 0px;
					border-right: solid 1px windowtext;
					border-bottom: solid 1px windowtext;
					border-left: solid 1px windowtext;
					}

					td.graphCenter_trb
					{
					vertical-align:center;
					border-top: solid 1px windowtext;
					border-right: solid 1px windowtext;
					border-bottom: solid 1px windowtext;
					border-left: 0px;
					}

					td.graphCenter_trl
					{
					vertical-align:center;
					border-top: solid 1px windowtext;
					border-right: solid 1px windowtext;
					border-bottom: 0px;
					border-left: solid 1px windowtext;
					}

					td.graphCenter_rl
					{
					vertical-align:center;
					border-top: 0px;
					border-right: solid 1px windowtext;
					border-bottom: 0px;
					border-left: solid 1px windowtext;
					}

					td.graphCenter_bl
					{
					vertical-align:center;
					border-top: 0px;
					border-right: 0px;
					border-bottom: solid 1px windowtext;
					border-left: solid 1px windowtext;
					}

					td.graphCenter_tl
					{
					vertical-align:center;
					border-top: solid 1px windowtext;
					border-right: 0px;
					border-bottom: 0px;
					border-left: solid 1px windowtext;
					}

					td.graphCenter_l
					{
					vertical-align:center;
					border-top: 0px;
					border-right: 0px;
					border-bottom: 0px;
					border-left: solid 1px windowtext;
					}

					td.graphCenter_r
					{
					vertical-align:center;
					border-top: 0px;
					border-right: solid 1px windowtext;
					border-bottom: 0px;
					border-left: 0px;
					}

					td.value.graphMain
					{
					vertical-align:bottom;
					}
				</style>
			</head>
			<body>
				<xsl:choose>
					<xsl:when test="iqdrd:DocKind='1'">
						<div class="page">
							<table class="w190">
								<tbody>
									<tr>
										<td align="center" class="graphMain">
											<font size="4">
												<b>Информация о квоте разрешительного документа</b>
											</font>
										</td>
									</tr>
								</tbody>
							</table>
							<br/>
							<!--table class="w190">
								<tr>
									<td class="annot graphMain" style="width:50%">Уникальный идентификатор документа</td>
									<td class="value graphMain" style="width:50%">
										<xsl:value-of select="cat_ru:DocumentID"/>
									</td>
								</tr>
								<xsl:if test="cat_ru:RefDocumentID">
									<tr>
										<td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
										<td class="value graphMain" style="width:50%">
											<xsl:value-of select="cat_ru:RefDocumentID"/>
										</td>
									</tr>
								</xsl:if>
							</table-->
							<table class="w190">
								<xsl:if test="iqdrd:Status">
									<tr>
										<td class="annot graphMain" style="width:50%">Статус РД</td>
										<td class="value graphMain" style="width:50%">
											<xsl:choose>
												<xsl:when test="iqdrd:Status=1">ACTIVE - Действует</xsl:when>
												<xsl:when test="iqdrd:Status=2">
													<span style="color:red">SUSPENDED - Действие приостановлено</span>
												</xsl:when>
												<xsl:when test="iqdrd:Status=3">
													<span style="color:orange">PARTIALSUSPENSION - Действие временно приостановлено</span>
												</xsl:when>
												<xsl:when test="iqdrd:Status=4">REVIVED - Действие возобновлено</xsl:when>
												<xsl:when test="iqdrd:Status=5">
													<span style="color:red">DISCONTINUED - Действие прекращено</span>
												</xsl:when>
												<xsl:when test="iqdrd:Status=6">EXTENDED - Продлено</xsl:when>
												<xsl:when test="iqdrd:Status=7">
													<span style="color:red">CANCELED - Аннулировано</span>
												</xsl:when>
												<xsl:when test="iqdrd:Status=8">
													<span style="color:silver">ARCHIVED - Архивно</span>
												</xsl:when>
												<xsl:when test="iqdrd:Status=9">
													<span style="color:silver">NOTPUBLISHED - Не опубликован</span>
												</xsl:when>
												<xsl:when test="iqdrd:Status=10">
													<span style="color:red">EXCLUDEDREG - Исключен из реестра</span>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="iqdrd:Status"/>
												</xsl:otherwise>
											</xsl:choose>
										</td>
									</tr>
								</xsl:if>
								<tr>
									<td class="annot graphMain" style="width:50%">Уникальный номер по БД РД</td>
									<td class="value graphMain" style="width:50%">
										<xsl:value-of select="iqdrd:BDRDID"/>
									</td>
								</tr>
								<xsl:if test="iqdrd:UseDateTime">
									<tr>
										<td class="annot graphMain" style="width:50%">Дата и время последнего списания квот</td>
										<td class="value graphMain" style="width:50%">
											<xsl:call-template name="russian_date">
												<xsl:with-param name="dateIn" select="iqdrd:UseDateTime"/>
											</xsl:call-template>
											<xsl:text> </xsl:text>
											<xsl:value-of select="substring(iqdrd:UseDateTime,12,8)"/>
										</td>
									</tr>
								</xsl:if>
								<xsl:if test="iqdrd:RDDocument">
									<tr>
										<td class="annot graphMain" style="width:50%">Прикладной номер и дата разрешительного документа</td>
										<td class="value graphMain" style="width:50%">
											<xsl:apply-templates select="iqdrd:RDDocument"/>
										</td>
									</tr>
								</xsl:if>
								<tr>
									<td class="annot graphMain" style="width:50%">Исходное количество товара по всему РД</td>
									<td class="value graphMain" style="width:50%">
										<xsl:for-each select="iqdrd:TotalSupplementaryQuantity">
											<xsl:apply-templates select="."/>
											<xsl:if test="position()!=last()">, </xsl:if>
										</xsl:for-each>
									</td>
								</tr>
								<tr>
									<td class="annot graphMain" style="width:50%">Остаток квоты по всему РД</td>
									<td class="value graphMain" style="width:50%">
										<xsl:for-each select="iqdrd:TotalBalanceQuantity">
											<xsl:apply-templates select="."/>
											<xsl:if test="position()!=last()">, </xsl:if>
										</xsl:for-each>
									</td>
								</tr>
							</table>
							<xsl:if test="iqdrd:Goods">
								<div class="title marg-top">Сведения о товарах РД</div>
								<table class="bordered w190">
									<tr class="title">
										<td class="graphMain bordered">Номер товара</td>
										<td class="graphMain bordered">Исходное количество и единицы измерения</td>
										<td class="graphMain bordered">Остаток квоты</td>
									</tr>
									<xsl:for-each select="iqdrd:Goods">
										<xsl:apply-templates select="."/>
									</xsl:for-each>
								</table>
							</xsl:if>
						</div>
					</xsl:when>
					<xsl:when test="iqdrd:DocKind='2'">
						<div class="page">
							<table>
								<tbody>
									<tr>
										<td align="center" class="graphMain">
											<font size="4">
												<b>Справка об исполнении лицензии на экспорт и(или) импорт товара</b>
											</font>
										</td>
									</tr>
								</tbody>
							</table>
							<br/>
							<table>
								<tbody>
									<tr>
										<td width="48%" align="center" class="value">
											<xsl:for-each select="iqdrd:CustomsRestriction">
												<!--<xsl:value-of select="cat_ru:Code"/> В ОиП не у всех или некорректно прописан - в наименовании -->
												<xsl:if test="cat_ru:OfficeName">
													<xsl:text> </xsl:text>
													<xsl:value-of select="cat_ru:OfficeName"/>
												</xsl:if>
												<xsl:if test="iqdrd:CustomsAddress">
													<xsl:text>, </xsl:text>
													<xsl:value-of select="iqdrd:CustomsAddress"/>
												</xsl:if>
												<xsl:if test="iqdrd:Contact">
													<xsl:text>, </xsl:text>
													<xsl:apply-templates select="iqdrd:Contact"/>
												</xsl:if>
											</xsl:for-each>
											<xsl:if test="not(iqdrd:CustomsRestriction)">
												<br/>
											</xsl:if>
										</td>
										<td width="4%"/>
										<td width="48%" align="center" class="value">
											<xsl:for-each select="iqdrd:OwnerOrganization">
												<xsl:value-of select="cat_ru:OrganizationName"/>
												<xsl:if test="cat_ru:ShortName">
													<xsl:if test="cat_ru:OrganizationName">
														<xsl:text> (</xsl:text>
													</xsl:if>
													<xsl:value-of select="cat_ru:ShortName"/>
													<xsl:if test="cat_ru:OrganizationName">
														<xsl:text>)</xsl:text>
													</xsl:if>
												</xsl:if>
											</xsl:for-each>
											<xsl:if test="not(iqdrd:OwnerOrganization/iqdrd:OwnerOrganization or iqdrd:OwnerOrganization/cat_ru:ShortName)">
												<br/>
											</xsl:if>
										</td>
									</tr>
									<tr>
										<td align="center" class="underline">
											<xsl:text>(наименование подразделения таможенного органа государства - члена Евразийского экономического союза, в функции которого входит обеспечение </xsl:text>
											<xsl:text>соблюдения запретов и ограничений, с указанием адреса, номера контактного телефона)</xsl:text>
										</td>
										<td class="underline"/>
										<td align="center" class="underline">
											<xsl:text>(наименование владельца лицензии)</xsl:text>
										</td>
									</tr>
								</tbody>
							</table>
							<br/>
							<table class="ext" cellspacing="0">
								<tbody>
									<tr>
										<td class="bordered">
											<table cellspacing="0">
												<tbody>
													<tr>
														<td width="20%" class="graphCenter_r" align="center">
															<xsl:text>Лицензия №</xsl:text>
														</td>
														<td width="30%" class="graphCenter_rl" align="center">
															<b><xsl:value-of select="iqdrd:RDDocument/cat_ru:PrDocumentNumber"/></b>
														</td>
														<td width="20%" class="graphCenter_rl" align="center">
															<xsl:text>Дата выдачи лицензии</xsl:text>
														</td>
														<td width="30%" class="graphCenter_l" align="center">
															<b>
																<xsl:call-template name="russian_date">
																	<xsl:with-param name="dateIn" select="iqdrd:RDDocument/cat_ru:PrDocumentDate"/>
																</xsl:call-template>
															</b>
														</td>
													</tr>
												</tbody>
											</table>
										</td>
									</tr>
									<tr>
										<td class="bordered">
											<table cellspacing="0">
												<tbody>
													<xsl:for-each select="iqdrd:TotalSupplementaryQuantity">
														<xsl:variable name="MeasureUnitQualifierCode" select="*[local-name() = 'MeasureUnitQualifierCode']"/>
														<xsl:variable name="MeasureUnitQualifierName" select="*[local-name() = 'MeasureUnitQualifierName']"/>
														<xsl:variable name="TotalBalanceQuantity">
															<xsl:choose>
																<xsl:when test="$MeasureUnitQualifierCode">
																	<xsl:value-of select="../iqdrd:TotalBalanceQuantity[*[local-name() = 'MeasureUnitQualifierCode']=$MeasureUnitQualifierCode]/*[local-name() = 'GoodsQuantity']"/>
																</xsl:when>
																<xsl:when test="$MeasureUnitQualifierName">
																	<xsl:value-of select="../iqdrd:TotalBalanceQuantity[*[local-name() = 'MeasureUnitQualifierName']=$MeasureUnitQualifierName]/*[local-name() = 'GoodsQuantity']"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="../iqdrd:TotalBalanceQuantity[not(*[local-name() = 'MeasureUnitQualifierCode'] and *[local-name() = 'MeasureUnitQualifierName'])]/*[local-name() = 'GoodsQuantity']"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:variable>
														<xsl:variable name="st_col1_r1">
															<xsl:choose>
																<xsl:when test="position()=1"><xsl:value-of select="'graphCenter_rb'"/></xsl:when>
																<xsl:otherwise><xsl:value-of select="'graphCenter_trb'"/></xsl:otherwise>
															</xsl:choose> 
														</xsl:variable>
														<xsl:variable name="st_col23_r1">
															<xsl:choose>
																<xsl:when test="position()=1"><xsl:value-of select="'graphCenter_rbl'"/></xsl:when>
																<xsl:otherwise><xsl:value-of select="'graphCenter_trbl'"/></xsl:otherwise>
															</xsl:choose> 
														</xsl:variable>
														<xsl:variable name="st_col4">
															<xsl:choose>
																<xsl:when test="position()=1 and position()=last()"><xsl:value-of select="'graphCenter_rl'"/></xsl:when>
																<xsl:when test="position()=1"><xsl:value-of select="'graphCenter_rbl'"/></xsl:when>
																<xsl:when test="position()=last()"><xsl:value-of select="'graphCenter_trl'"/></xsl:when>
																<xsl:otherwise><xsl:value-of select="'graphCenter_trbl'"/></xsl:otherwise>
															</xsl:choose> 
														</xsl:variable>
														<xsl:variable name="st_col5">
															<xsl:choose>
																<xsl:when test="position()=1 and position()=last()"><xsl:value-of select="'graphCenter_l'"/></xsl:when>
																<xsl:when test="position()=1"><xsl:value-of select="'graphCenter_bl'"/></xsl:when>
																<xsl:when test="position()=last()"><xsl:value-of select="'graphCenter_tl'"/></xsl:when>
																<xsl:otherwise><xsl:value-of select="'graphCenter_tbl'"/></xsl:otherwise>
															</xsl:choose> 
														</xsl:variable>
														<xsl:variable name="st_col1_r2">
															<xsl:choose>
																<xsl:when test="position()=last()"><xsl:value-of select="'graphCenter_tr'"/></xsl:when>
																<xsl:otherwise><xsl:value-of select="'graphCenter_trb'"/></xsl:otherwise>
															</xsl:choose> 
														</xsl:variable>
														<xsl:variable name="st_col23_r2">
															<xsl:choose>
																<xsl:when test="position()=last()"><xsl:value-of select="'graphCenter_trl'"/></xsl:when>
																<xsl:otherwise><xsl:value-of select="'graphCenter_trbl'"/></xsl:otherwise>
															</xsl:choose> 
														</xsl:variable>
														<tr>
															<td width="20%" class="{$st_col1_r1}" align="center">
																<xsl:text>Фактическое исполнение</xsl:text>
															</td>
															<td width="20%" class="{$st_col23_r1}" align="center">
																<xsl:text>Количество</xsl:text>
															</td>
															<td width="30%" class="{$st_col23_r1}" align="right" style="padding-right: 5px;">
																<b><xsl:value-of select="format-number((*[local-name() = 'GoodsQuantity'] - $TotalBalanceQuantity), '#.00000000')"/></b>
															</td>
															<td width="15%" rowspan="2" class="{$st_col4}" align="center">
																<xsl:text>Единица измерения</xsl:text>
															</td>
															<td width="15%" rowspan="2" class="{$st_col5}" align="center">
																<b>
																	<xsl:value-of select="$MeasureUnitQualifierName"/>
																	<xsl:if test="$MeasureUnitQualifierCode and $MeasureUnitQualifierName">
																		<xsl:text> (</xsl:text>
																	</xsl:if>
																		<xsl:value-of select="$MeasureUnitQualifierCode"/>
																	<xsl:if test="$MeasureUnitQualifierCode and $MeasureUnitQualifierName">
																		<xsl:text>)</xsl:text>
																	</xsl:if>
																</b>
															</td>
														</tr>
														<tr>
															<td class="{$st_col1_r2}" align="center">
																<xsl:text>Остаток</xsl:text>
															</td>
															<td class="{$st_col23_r2}" align="center">
																<xsl:text>Количество</xsl:text>
															</td>
															<td class="{$st_col23_r2}" align="right" style="padding-right: 5px;">
																<b><xsl:value-of select="$TotalBalanceQuantity"/></b>
															</td>
														</tr>
													</xsl:for-each>
												</tbody>
											</table>
										</td>
									</tr>
									<tr>
										<td class="bordered">
											<table cellspacing="0">
												<tbody>
													<tr>
														<td width="16%" class="graphCenter_r" align="center">
															<xsl:text>Основания для снятия лицензии с контроля (нужное отметить)</xsl:text>
														</td>
														<td width="15%" class="graphCenter_rl" align="center">
															<xsl:text>Истечение срока действия лицензии</xsl:text>
														</td>
														<td width="5%" class="graphCenter_rl" align="center">
															<b>
																<xsl:choose>
																	<xsl:when test="iqdrd:RemoveControlReason='0'"><xsl:text>V</xsl:text></xsl:when>
																	<xsl:otherwise><xsl:text> </xsl:text></xsl:otherwise>
																</xsl:choose>
															</b>
														</td>
														<td width="16%" class="graphCenter_rl" align="center">
															<xsl:text>Исчерпание количества товара, предусмот-</xsl:text><br/><xsl:text>ренного лицензией</xsl:text>
														</td>
														<td width="5%" class="graphCenter_rl" align="center">
															<b>
																<xsl:choose>
																	<xsl:when test="iqdrd:RemoveControlReason='1'"><xsl:text>V</xsl:text></xsl:when>
																	<xsl:otherwise><xsl:text> </xsl:text></xsl:otherwise>
																</xsl:choose>
															</b>
														</td>
														<td width="15%" class="graphCenter_rl" align="center">
															<xsl:text>Заявление владельца лицензии</xsl:text>
														</td>
														<td width="5%" class="graphCenter_rl" align="center">
															<b>
																<xsl:choose>
																	<xsl:when test="iqdrd:RemoveControlReason='2'"><xsl:text>V</xsl:text></xsl:when>
																	<xsl:otherwise><xsl:text> </xsl:text></xsl:otherwise>
																</xsl:choose>
															</b>
														</td>
														<td width="18%" class="graphCenter_rl" align="center">
															<xsl:text>Уведомление о прекращении (приостанов-</xsl:text><br/><xsl:text>лении) действия лицензии</xsl:text>
														</td>
														<td width="5%" class="graphCenter_l" align="center">
															<b>
																<xsl:choose>
																	<xsl:when test="iqdrd:RemoveControlReason='3'"><xsl:text>V</xsl:text></xsl:when>
																	<xsl:otherwise><xsl:text> </xsl:text></xsl:otherwise>
																</xsl:choose>
															</b>
														</td>
													</tr>
												</tbody>
											</table>
										</td>
									</tr>
									<tr>
										<td class="bordered">
											<table cellspacing="0">
												<tbody>
													<tr>
														<td width="31%" class="graphCenter_r" align="center">
															<xsl:text>Примечание</xsl:text>
														</td>
														<td width="69%" class="graphCenter_l" align="center">
															<xsl:value-of select="iqdrd:Notes"/>
														</td>
													</tr>
												</tbody>
											</table>
										</td>
									</tr>
								</tbody>
							</table>
							<br/>
							<table>
								<tbody>
									<tr>
										<td align="center">
											<b>Должностное лицо подразделения</b>
										</td>
									</tr>
								</tbody>
							</table>
							<br/>
							<table>
								<tbody>
									<tr>
										<td width="30%" align="center" class="value">
											<xsl:for-each select="iqdrd:CustomsRestriction">
												<!--<xsl:value-of select="cat_ru:Code"/> В ОиП не у всех или некорректно прописан - в наименовании -->
												<xsl:if test="cat_ru:OfficeName">
													<xsl:text> </xsl:text>
													<xsl:value-of select="cat_ru:OfficeName"/>
												</xsl:if>
												<xsl:if test="iqdrd:CustomsAddress">
													<xsl:text>, </xsl:text>
													<xsl:value-of select="iqdrd:CustomsAddress"/>
												</xsl:if>
												<xsl:if test="iqdrd:Contact">
													<xsl:text>, </xsl:text>
													<xsl:apply-templates select="iqdrd:Contact"/>
												</xsl:if>
											</xsl:for-each>
											<xsl:if test="not(iqdrd:CustomsRestriction)">
												<br/>
											</xsl:if>
										</td>
										<td width="2%"/>
										<td width="16%" align="center" class="value">
											<xsl:text> </xsl:text>
										</td>
										<td width="2%"/>
										<td width="18%" align="center" class="value">
											<xsl:call-template name="russian_date">
												<xsl:with-param name="dateIn" select="iqdrd:CustomsPerson/iqdrd:SignDate"/>
											</xsl:call-template>
										</td>
										<td width="2%"/>
										<td width="30%" align="center" class="value">
											<xsl:value-of select="iqdrd:CustomsPerson/cat_ru:PersonName"/>
											<xsl:if test="iqdrd:CustomsPerson/cat_ru:LNP">
												<xsl:text> (</xsl:text>
												<xsl:value-of select="iqdrd:CustomsPerson/cat_ru:LNP"/>
												<xsl:text>)</xsl:text>
											</xsl:if>
										</td>
									</tr>
									<tr>
										<td align="center" class="underline">
											<xsl:text>(наименование подразделения таможенного органа государства - члена Евразийского экономического союза, в функции которого входит обеспечение </xsl:text>
											<xsl:text>соблюдения запретов и ограничений, с указанием адреса, номера контактного телефона)</xsl:text>
										</td>
										<td class="underline"/>
										<td align="center" class="underline">
											<xsl:text>(подпись, личная номерная печать)</xsl:text>
										</td>
										<td class="underline"/>
										<td align="center" class="underline">
											<xsl:text>(дата)</xsl:text>
										</td>
										<td class="underline"/>
										<td align="center" class="underline">
											<xsl:text>(Ф.И.О)</xsl:text>
										</td>
									</tr>
								</tbody>
							</table>
						</div>
					</xsl:when>
				</xsl:choose>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:ContactType -->
	<xsl:template match="iqdrd:Contact">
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
	<!-- Шаблон для типа cat_ru:SupplementaryQuantityType -->
	<xsl:template match="iqdrd:BalanceQuantity| iqdrd:SupplementaryQuantity| iqdrd:TotalBalanceQuantity| iqdrd:TotalSupplementaryQuantity">
		<xsl:value-of select="translate(*[local-name() = 'GoodsQuantity'], '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="*[local-name() = 'MeasureUnitQualifierName']"/>
		<xsl:if test="not(*[local-name() = 'MeasureUnitQualifierName']) and *[local-name() = 'MeasureUnitQualifierCode']">
			<xsl:text>(код: </xsl:text>
			<xsl:value-of select="*[local-name() = 'MeasureUnitQualifierCode']"/>
			<xsl:text>)</xsl:text>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа iqdrd:GoodsDescriptionType -->
	<xsl:template match="iqdrd:Goods">
		<tr>
			<td class="graphMain bordered">
				<xsl:value-of select="iqdrd:GoodsNumber"/>
			</td>
			<td class="graphMain bordered">
				<xsl:for-each select="iqdrd:SupplementaryQuantity">
					<xsl:apply-templates select="."/>
					<xsl:if test="position()!=last()">, </xsl:if>
				</xsl:for-each>
			</td>
			<td class="graphMain bordered">
				<xsl:for-each select="iqdrd:BalanceQuantity">
					<xsl:apply-templates select="."/>
					<xsl:if test="position()!=last()">, </xsl:if>
				</xsl:for-each>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="iqdrd:RDDocument">
		<xsl:if test="cat_ru:PrDocumentName">
			<xsl:value-of select="cat_ru:PrDocumentName"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:PrDocumentNumber">
			<xsl:text>№ </xsl:text>
			<xsl:value-of select="cat_ru:PrDocumentNumber"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:PrDocumentDate">
			<xsl:text>от </xsl:text>
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
			</xsl:call-template>
		</xsl:if>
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
