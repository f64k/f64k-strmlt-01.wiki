<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:MKRF_Res="urn:customs.ru:Information:CustomsDocuments:MKRF_FTS_Export_Response:5.24.0">
	<!-- Шаблон для типа MKRF_FTS_Export_ResponseType -->
	<xsl:template match="MKRF_Res:MKRF_FTS_Export_Response">
		<xsl:param name="w" select="190"/>
		<html>
			<head>
				<style>
					body
					{background: #cccccc;}

					div
					{white-space: normal;}

					div.page
					{margin: 10px auto;
					margin-top: 6pt;
					margin-bottom: 6pt;
					padding: 10mm 10mm 10mm 20mm;
					background: #ffffff;
					border: solid 1pt #000000;}

					.marg-top
					{margin-top:5mm;}

					table
					{width: 100%;
					border: 0;
					empty-cells: show;
					border-collapse: collapse;
					margin-top: 1px;}

					table.border tr td
					{border: 1px solid windowtext;}

					.value
					{border-bottom: solid 1px black;
 					font-family: Arial;
					font-size: 11pt;
					font-style: italic;}

					.annot
					{font-family: Arial;
					font-size: 11pt;}

					.title
					{font-weight: bold;
					font-family: Arial;
					font-size: 11pt;}

					tr.title td
					{font-weight: bold;
					font-family: Arial;
					font-size: 9pt;}

					.bordered
					{border-collapse: collapse;}

					td.bordered
					{border: solid 1px windowtext;}

					td.graphMain
					{vertical-align: top;}

					td.value.graphMain
					{vertical-align: bottom;}
                </style>
			</head>
			<body>
				<xsl:choose>
					<xsl:when test="MKRF_Res:ResponseExport">
						<div class="page" style="width: {$w}mm;">
							<table>
								<tbody>
									<tr>
										<td align="center" class="title">
											<font size="4">
												<b>Ответ на запрос на предоставление сведений</b>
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
										<xsl:apply-templates select="cat_ru:DocumentID" />
									</td>
								</tr>
							</table>
							<xsl:if test="cat_ru:RefDocumentID">
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
										<td class="value graphMain" style="width:50%">
											<xsl:apply-templates select="cat_ru:RefDocumentID" />
										</td>
									</tr>
								</table>
							</xsl:if>
							<br/>
							<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:ExportDocument">
								<table>
									<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:ExportDocument/cat_ru:PrDocumentName or MKRF_Res:ResponseExport/MKRF_Res:ExportDocument/cat_ru:PrDocumentNumber or MKRF_Res:ResponseExport/MKRF_Res:ExportDocument/cat_ru:PrDocumentDate">
										<tr>
											<td class="annot graphMain" style="width:50%">Реквизиты заключения (разрешения) на выезд</td>
											<td class="value graphMain" style="width:50%">
												<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:ExportDocument/cat_ru:PrDocumentName"/>
												<xsl:text> №</xsl:text>
												<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:ExportDocument/cat_ru:PrDocumentNumber"/>
												<xsl:text> от </xsl:text>
												<xsl:call-template name="russian_date">
													<xsl:with-param name="dateIn" select="MKRF_Res:ResponseExport/MKRF_Res:ExportDocument/cat_ru:PrDocumentDate"/>
												</xsl:call-template>
											</td>
										</tr>
									</xsl:if>
									<tr>
										<td class="annot graphMain" style="width:50%">Тип вывоза (перемещения)</td>
										<td class="value graphMain" style="width:50%">
											<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:ExportDocument/MKRF_Res:ExportType"/>
										</td>
									</tr>
									<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:ExportDocument/MKRF_Res:ExportPurpose">
										<tr>
											<td class="annot graphMain" style="width:50%">Цель вывоза</td>
											<td class="value graphMain" style="width:50%">
												<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:ExportDocument/MKRF_Res:ExportPurpose"/>
											</td>
										</tr>
									</xsl:if>
									<tr>
										<td class="annot graphMain" style="width:50%">Страна вывоза</td>
										<td class="value graphMain" style="width:50%">
											<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:ExportDocument/MKRF_Res:ExportCountry"/>
										</td>
									</tr>
									<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:ExportDocument/MKRF_Res:TemporaryDateFrom">
										<tr>
											<td class="annot graphMain" style="width:50%">Дата начала срока вывоза</td>
											<td class="value graphMain" style="width:50%">
												<xsl:call-template name="russian_date">
													<xsl:with-param name="dateIn" select="MKRF_Res:ResponseExport/MKRF_Res:ExportDocument/MKRF_Res:TemporaryDateFrom"/>
												</xsl:call-template>
											</td>
										</tr>
									</xsl:if>
									<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:ExportDocument/MKRF_Res:TemporaryDateFor">
										<tr>
											<td class="annot graphMain" style="width:50%">Дата окончания срока вывоза</td>
											<td class="value graphMain" style="width:50%">
												<xsl:call-template name="russian_date">
													<xsl:with-param name="dateIn" select="MKRF_Res:ResponseExport/MKRF_Res:ExportDocument/MKRF_Res:TemporaryDateFor"/>
												</xsl:call-template>
											</td>
										</tr>
									</xsl:if>
									<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:ExportDocument/MKRF_Res:Owner">
										<tr>
											<td class="annot graphMain" style="width:50%">Держатель заключения (разрешительного документа)</td>
											<td class="value graphMain" style="width:50%">
												<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:ExportDocument/MKRF_Res:Owner"/>
											</td>
										</tr>
									</xsl:if>
									<tr>
										<td class="annot graphMain" style="width:50%">Количество культурных ценностей</td>
										<td class="value graphMain" style="width:50%">
											<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:ExportDocument/MKRF_Res:Quantity"/>
										</td>
									</tr>
								</table>
								<xsl:for-each select="MKRF_Res:ResponseExport/MKRF_Res:ExportDocument/MKRF_Res:CulturalValue">
									<table>
										<tr>
											<td class="annot graphMain" colspan="2" style="width:100%">
												<xsl:text>Культурная ценность №</xsl:text><b><xsl:value-of select="position()"/></b>
											</td>
										</tr>
										<tr>
											<td class="annot graphMain" style="width:50%">Позиция в списке</td>
											<td class="value graphMain" style="width:50%">
												<xsl:value-of select="MKRF_Res:Order"/>
											</td>
										</tr>
									</table>
									<xsl:if test="MKRF_Res:Expertise">
										<table>
											<xsl:if test="MKRF_Res:Expertise/cat_ru:PrDocumentName or MKRF_Res:Expertise/cat_ru:PrDocumentNumber or MKRF_Res:Expertise/cat_ru:PrDocumentDate">
												<tr>
													<td class="annot graphMain" style="width:50%">Реквизиты экспертного заключения</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:Expertise/cat_ru:PrDocumentName"/>
														<xsl:text> №</xsl:text>
														<xsl:value-of select="MKRF_Res:Expertise/cat_ru:PrDocumentNumber"/>
														<xsl:text> от </xsl:text>
														<xsl:call-template name="russian_date">
															<xsl:with-param name="dateIn" select="MKRF_Res:Expertise/cat_ru:PrDocumentDate"/>
														</xsl:call-template>
													</td>
												</tr>
											</xsl:if>
											<tr>
												<td class="annot graphMain" style="width:50%">Статус экспертного заключения</td>
												<td class="value graphMain" style="width:50%">
													<xsl:value-of select="MKRF_Res:Expertise/MKRF_Res:Status"/>
												</td>
											</tr>
											<tr>
												<td class="annot graphMain" style="width:50%">Наименование объекта</td>
												<td class="value graphMain" style="width:50%">
													<xsl:apply-templates select="MKRF_Res:Expertise/MKRF_Res:CulturalValueName"/>
												</td>
											</tr>
											<tr>
												<td class="annot graphMain" style="width:50%">Описание объекта</td>
												<td class="value graphMain" style="width:50%">
													<xsl:apply-templates select="MKRF_Res:Expertise/MKRF_Res:Description"/>
												</td>
											</tr>
										</table>
										<xsl:if test="MKRF_Res:Expertise/MKRF_Res:Foto">
											<xsl:for-each select="MKRF_Res:Expertise/MKRF_Res:Foto">
												<table>
													<tr>
														<td class="annot graphMain" colspan="2" style="width:100%">
															<xsl:text>Фото №</xsl:text><b><xsl:value-of select="position()"/></b>
														</td>
													</tr>
													<tr>
														<td class="annot graphMain" style="width:50%">Ракурс</td>
														<td class="value graphMain" style="width:50%">
															<xsl:value-of select="MKRF_Res:Description"/>
														</td>
													</tr>
													<tr>
														<td class="annot graphMain" style="width:50%">Тип подражания</td>
														<td class="value graphMain" style="width:50%">
															<xsl:value-of select="MKRF_Res:MimeType"/>
														</td>
													</tr>
													<tr>
														<td class="annot graphMain" style="width:50%">Идентификатор вложения</td>
														<td class="value graphMain" style="width:50%">
															<xsl:value-of select="MKRF_Res:AttachmentId"/>
														</td>
													</tr>
													<tr>
														<td class="annot graphMain" style="width:50%">Контент в кодировке Base64</td>
														<td class="value graphMain" style="width:50%">
															<xsl:value-of select="MKRF_Res:Content"/>
														</td>
													</tr>
												</table>
											</xsl:for-each>
										</xsl:if>
										<table>
											<tr>
												<td class="annot graphMain" style="width:50%">Признак отнесения предмета (объекта) экспертизы к культурной ценности</td>
												<td class="value graphMain" style="width:50%">
													<xsl:choose>
														<xsl:when test="MKRF_Res:Expertise/MKRF_Res:CulturalValue='1' or MKRF_Res:Expertise/MKRF_Res:CulturalValue='true' or MKRF_Res:Expertise/MKRF_Res:CulturalValue='t'">
															<xsl:text>относится</xsl:text>
														</xsl:when>
														<xsl:otherwise><xsl:text>не относится</xsl:text></xsl:otherwise>
													</xsl:choose>
												</td>
											</tr>
											<tr>
												<td class="annot graphMain" style="width:50%">Признак отнесения предмета (объекта) экспертизы к культурной ценности, в отношении которой правом Евразийского экономического союза установлен разрешительный порядок вывоза</td>
												<td class="value graphMain" style="width:50%">
													<xsl:choose>
														<xsl:when test="MKRF_Res:Expertise/MKRF_Res:CulturalValueExportProcedure='1' or MKRF_Res:Expertise/MKRF_Res:CulturalValueExportProcedure='true' or MKRF_Res:Expertise/MKRF_Res:CulturalValueExportProcedure='t'">
															<xsl:text>относится</xsl:text>
														</xsl:when>
														<xsl:otherwise><xsl:text>не относится</xsl:text></xsl:otherwise>
													</xsl:choose>
												</td>
											</tr>
											<tr>
												<td class="annot graphMain" style="width:50%">Признак отнесения предмета (объекта) экспертизы к культурной ценности, имеющим особое значение</td>
												<td class="value graphMain" style="width:50%">
													<xsl:choose>
														<xsl:when test="MKRF_Res:Expertise/MKRF_Res:CulturalValueSpecialMeaning='1' or MKRF_Res:Expertise/MKRF_Res:CulturalValueSpecialMeaning='true' or MKRF_Res:Expertise/MKRF_Res:CulturalValueSpecialMeaning='t'">
															<xsl:text>относится</xsl:text>
														</xsl:when>
														<xsl:otherwise><xsl:text>не относится</xsl:text></xsl:otherwise>
													</xsl:choose>
												</td>
											</tr>
										</table>
										<xsl:if test="MKRF_Res:Expertise/MKRF_Res:ExportDocument">
											<xsl:for-each select="MKRF_Res:Expertise/MKRF_Res:ExportDocument">
												<table>
													<xsl:if test="cat_ru:PrDocumentName or cat_ru:PrDocumentNumber or cat_ru:PrDocumentDate">
														<tr>
															<td class="annot graphMain" style="width:50%">Реквизиты заключения (разрешения) на выезд</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="cat_ru:PrDocumentName"/>
																<xsl:text> №</xsl:text>
																<xsl:value-of select="cat_ru:PrDocumentNumber"/>
																<xsl:text> от </xsl:text>
																<xsl:call-template name="russian_date">
																	<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
																</xsl:call-template>
															</td>
														</tr>
													</xsl:if>
													<tr>
														<td class="annot graphMain" style="width:50%">Тип вывоза (перемещения)</td>
														<td class="value graphMain" style="width:50%">
															<xsl:value-of select="MKRF_Res:ExportType"/>
														</td>
													</tr>
													<xsl:if test="MKRF_Res:ExportPurpose">
														<tr>
															<td class="annot graphMain" style="width:50%">Цель вывоза</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:ExportPurpose"/>
															</td>
														</tr>
													</xsl:if>
													<tr>
														<td class="annot graphMain" style="width:50%">Страна вывоза</td>
														<td class="value graphMain" style="width:50%">
															<xsl:value-of select="MKRF_Res:ExportCountry"/>
														</td>
													</tr>
													<xsl:if test="MKRF_Res:TemporaryDateFrom">
														<tr>
															<td class="annot graphMain" style="width:50%">Дата начала срока вывоза</td>
															<td class="value graphMain" style="width:50%">
																<xsl:call-template name="russian_date">
																	<xsl:with-param name="dateIn" select="MKRF_Res:TemporaryDateFrom"/>
																</xsl:call-template>
															</td>
														</tr>
													</xsl:if>
													<xsl:if test="MKRF_Res:TemporaryDateFor">
														<tr>
															<td class="annot graphMain" style="width:50%">Дата окончания срока вывоза</td>
															<td class="value graphMain" style="width:50%">
																<xsl:call-template name="russian_date">
																	<xsl:with-param name="dateIn" select="MKRF_Res:TemporaryDateFor"/>
																</xsl:call-template>
															</td>
														</tr>
													</xsl:if>
													<xsl:if test="MKRF_Res:Owner">
														<tr>
															<td class="annot graphMain" style="width:50%">Держатель заключения (разрешительного документа)</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Owner"/>
															</td>
														</tr>
													</xsl:if>
												</table>
											</xsl:for-each>
										</xsl:if>
										<table>
											<tr>
												<td class="annot graphMain" style="width:50%">Признак включения предмета (объекта) экспертизы в состав государственной части Музейного фонда Российской Федерации</td>
												<td class="value graphMain" style="width:50%">
													<xsl:choose>
														<xsl:when test="MKRF_Res:Expertise/MKRF_Res:StateMuseumFund='1' or MKRF_Res:Expertise/MKRF_Res:StateMuseumFund='true' or MKRF_Res:Expertise/MKRF_Res:StateMuseumFund='t'">
															<xsl:text>включен</xsl:text>
														</xsl:when>
														<xsl:otherwise><xsl:text>не включен</xsl:text></xsl:otherwise>
													</xsl:choose>
												</td>
											</tr>
											<xsl:if test="MKRF_Res:Expertise/MKRF_Res:IDMarks">
												<tr>
													<td class="annot graphMain" style="width:50%">Номер по Государственному каталогу Музейного фонда Российской Федерации / номер по книге поступлений музейных предметов / инвентарный номер / номер по книгам специального учета (для музыкальных инструментов, содержащих драгоценные камни и (или) драгоценный металл)</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:Expertise/MKRF_Res:IDMarks/MKRF_Res:Number"/>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Наименование музея или иной организации, которая обеспечивает хранение музыкального инструмента</td>
													<td class="value graphMain" style="width:50%">
														<xsl:for-each select="MKRF_Res:Expertise/MKRF_Res:IDMarks/MKRF_Res:Name">
															<xsl:value-of select="."/>
															<xsl:if test="position()!=last()"><br/></xsl:if>
														</xsl:for-each>
													</td>
												</tr>
											</xsl:if>
											<tr>
												<td class="annot graphMain" style="width:50%">Выводы экспертного заключения</td>
												<td class="value graphMain" style="width:50%">
													<xsl:apply-templates select="MKRF_Res:Expertise/MKRF_Res:Result"/>
												</td>
											</tr>
											<tr>
												<td class="annot graphMain" style="width:50%">Сведения об эксперте</td>
												<td class="value graphMain" style="width:50%">
													<xsl:if test="MKRF_Res:Expertise/MKRF_Res:ExpertFIO/cat_ru:PersonPost">
														<xsl:value-of select="MKRF_Res:Expertise/MKRF_Res:ExpertFIO/cat_ru:PersonPost"/>
														<xsl:text>, </xsl:text>
													</xsl:if>
													<xsl:value-of select="MKRF_Res:Expertise/MKRF_Res:ExpertFIO/cat_ru:PersonSurname"/>
													<xsl:text> </xsl:text>
													<xsl:value-of select="MKRF_Res:Expertise/MKRF_Res:ExpertFIO/cat_ru:PersonName"/>
													<xsl:if test="MKRF_Res:Expertise/MKRF_Res:ExpertFIO/cat_ru:PersonMiddleName">
														<xsl:text> </xsl:text>
														<xsl:value-of select="MKRF_Res:Expertise/MKRF_Res:ExpertFIO/cat_ru:PersonMiddleName"/>
													</xsl:if>
												</td>
											</tr>
											<tr>
												<td class="annot graphMain" style="width:50%">Номер удостоверения эксперта</td>
												<td class="value graphMain" style="width:50%">
													<xsl:value-of select="MKRF_Res:Expertise/MKRF_Res:IDExpertNumber"/>
												</td>
											</tr>
										</table>
									</xsl:if>
									<xsl:if test="MKRF_Res:Passport">
										<table>
											<xsl:if test="MKRF_Res:Passport/cat_ru:PrDocumentName or MKRF_Res:Passport/cat_ru:PrDocumentNumber or MKRF_Res:Passport/cat_ru:PrDocumentDate">
												<tr>
													<td class="annot graphMain" style="width:50%">Реквизиты паспорта музыкального инструмента</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:Passport/cat_ru:PrDocumentName"/>
														<xsl:text> №</xsl:text>
														<xsl:value-of select="MKRF_Res:Passport/cat_ru:PrDocumentNumber"/>
														<xsl:text> от </xsl:text>
														<xsl:call-template name="russian_date">
															<xsl:with-param name="dateIn" select="MKRF_Res:Passport/cat_ru:PrDocumentDate"/>
														</xsl:call-template>
													</td>
												</tr>
											</xsl:if>
											<tr>
												<td class="annot graphMain" style="width:50%">Наименование</td>
												<td class="value graphMain" style="width:50%">
													<xsl:apply-templates select="MKRF_Res:Passport/MKRF_Res:Name"/>
												</td>
											</tr>
											<tr>
												<td class="annot graphMain" style="width:50%">Место изготовления (мастер, фабрика, при наличии - этикет, марка, торговый знак)</td>
												<td class="value graphMain" style="width:50%">
													<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:ManufacturePlace"/>
												</td>
											</tr>
											<tr>
												<td class="annot graphMain" style="width:50%">Время (период) изготовления</td>
												<td class="value graphMain" style="width:50%">
													<xsl:call-template name="russian_date">
														<xsl:with-param name="dateIn" select="MKRF_Res:Passport/MKRF_Res:ManufactureDate"/>
													</xsl:call-template>
												</td>
											</tr>
											<xsl:if test="MKRF_Res:Passport/MKRF_Res:Owner">
												<tr>
													<td class="annot graphMain" style="width:50%">Собственник</td>
													<td class="value graphMain" style="width:50%">
														<xsl:apply-templates select="MKRF_Res:Passport/MKRF_Res:Owner"/>
													</td>
												</tr>
											</xsl:if>
											<xsl:if test="MKRF_Res:Passport/MKRF_Res:Tenant">
												<tr>
													<td class="annot graphMain" style="width:50%">Арендатор</td>
													<td class="value graphMain" style="width:50%">
														<xsl:apply-templates select="MKRF_Res:Passport/MKRF_Res:Tenant"/>
													</td>
												</tr>
											</xsl:if>
											<xsl:if test="MKRF_Res:Passport/MKRF_Res:TenantDoc/cat_ru:PrDocumentName or MKRF_Res:Passport/MKRF_Res:TenantDoc/cat_ru:PrDocumentNumber or MKRF_Res:Passport/MKRF_Res:TenantDoc/cat_ru:PrDocumentDate">
												<tr>
													<td class="annot graphMain" style="width:50%">Реквизиты документа, подтверждающего право владения арендатора</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:TenantDoc/cat_ru:PrDocumentName"/>
														<xsl:text> №</xsl:text>
														<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:TenantDoc/cat_ru:PrDocumentNumber"/>
														<xsl:text> от </xsl:text>
														<xsl:call-template name="russian_date">
															<xsl:with-param name="dateIn" select="MKRF_Res:Passport/MKRF_Res:TenantDoc/cat_ru:PrDocumentDate"/>
														</xsl:call-template>
													</td>
												</tr>
											</xsl:if>
											<tr>
												<td class="annot graphMain" style="width:50%">Наименование государственного органа, выдавшего паспорт</td>
												<td class="value graphMain" style="width:50%">
													<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Department"/>
												</td>
											</tr>
											<tr>
												<td class="annot graphMain" style="width:50%">Должность лица, выдавшего паспорт</td>
												<td class="value graphMain" style="width:50%">
													<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Position"/>
												</td>
											</tr>
											<tr>
												<td class="annot graphMain" style="width:50%">Должностное лицо, выдавшее паспорт</td>
												<td class="value graphMain" style="width:50%">
													<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Employe"/>
												</td>
											</tr>
										</table>
										<xsl:choose>
											<xsl:when test="MKRF_Res:Passport/MKRF_Res:Type=1 and MKRF_Res:Passport/MKRF_Res:Violin">
												<table>
													<xsl:if test="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:LowerBout">
														<tr>
															<td class="annot graphMain" colspan="2" style="width:100%">
																<xsl:text>Размеры нижней деки по своду</xsl:text>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Ширина верхнего овала</td>
															<td class="value graphMain" style="width:50%">
																<xsl:apply-templates select="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:LowerBout/MKRF_Res:Size1"/>
																<xsl:text> мм (+/- 0,2)</xsl:text>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Ширина минимальная</td>
															<td class="value graphMain" style="width:50%">
																<xsl:apply-templates select="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:LowerBout/MKRF_Res:Size2"/>
																<xsl:text> мм (+/- 0,2)</xsl:text>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Ширина максимальная</td>
															<td class="value graphMain" style="width:50%">
																<xsl:apply-templates select="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:LowerBout/MKRF_Res:Size3"/>
																<xsl:text> мм (+/- 0,2)</xsl:text>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Длина без пятки</td>
															<td class="value graphMain" style="width:50%">
																<xsl:apply-templates select="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:LowerBout/MKRF_Res:Size4"/>
																<xsl:text> мм (+/- 0,2)</xsl:text>
															</td>
														</tr>
													</xsl:if>
													<xsl:if test="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:UpperBout">
														<tr>
															<td class="annot graphMain" colspan="2" style="width:100%">
																<xsl:text>Размеры верхней деки по своду</xsl:text>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Минимальное расстояние между эфами</td>
															<td class="value graphMain" style="width:50%">
																<xsl:apply-templates select="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:UpperBout/MKRF_Res:Size5"/>
																<xsl:text> мм (+/- 0,2)</xsl:text>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Расстояние от верхнего края до нижних зарубок эфов</td>
															<td class="value graphMain" style="width:50%">
																<xsl:apply-templates select="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:UpperBout/MKRF_Res:Size6"/>
																<xsl:text> мм (+/- 0,2)</xsl:text>
															</td>
														</tr>
													</xsl:if>
													<xsl:if test="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:Rib">
														<tr>
															<td class="annot graphMain" colspan="2" style="width:100%">
																<xsl:text>Размеры обечаек</xsl:text>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Высота у пуговки</td>
															<td class="value graphMain" style="width:50%">
																<xsl:apply-templates select="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:Rib/MKRF_Res:Size7"/>
																<xsl:text> мм (+/- 0,2)</xsl:text>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Высота у правого нижнего угла</td>
															<td class="value graphMain" style="width:50%">
																<xsl:apply-templates select="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:Rib/MKRF_Res:Size8"/>
																<xsl:text> мм (+/- 0,2)</xsl:text>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Высота у правого верхнего угла</td>
															<td class="value graphMain" style="width:50%">
																<xsl:apply-templates select="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:Rib/MKRF_Res:Size9"/>
																<xsl:text> мм (+/- 0,2)</xsl:text>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Высота у корешка шейки справа</td>
															<td class="value graphMain" style="width:50%">
																<xsl:apply-templates select="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:Rib/MKRF_Res:Size10"/>
																<xsl:text> мм (+/- 0,2)</xsl:text>
															</td>
														</tr>
													</xsl:if>
													<xsl:if test="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:PegBox">
														<tr>
															<td class="annot graphMain" colspan="2" style="width:100%">
																<xsl:text>Размеры головки</xsl:text>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Минимальная ширина</td>
															<td class="value graphMain" style="width:50%">
																<xsl:apply-templates select="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:PegBox/MKRF_Res:Size11"/>
																<xsl:text> мм (+/- 0,2)</xsl:text>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Максимальная ширина</td>
															<td class="value graphMain" style="width:50%">
																<xsl:apply-templates select="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:PegBox/MKRF_Res:Size12"/>
																<xsl:text> мм (+/- 0,2)</xsl:text>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Ширина пятки головки</td>
															<td class="value graphMain" style="width:50%">
																<xsl:apply-templates select="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:PegBox/MKRF_Res:Size13"/>
																<xsl:text> мм (+/- 0,2)</xsl:text>
															</td>
														</tr>
													</xsl:if>
													<xsl:if test="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageUpperBout">
														<tr>
															<td class="annot graphMain" colspan="2" style="width:100%">
																<xsl:text>Фото верхней деки</xsl:text>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Ракурс</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageUpperBout/MKRF_Res:Description"/>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Тип подражания</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageUpperBout/MKRF_Res:MimeType"/>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Идентификатор вложения</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageUpperBout/MKRF_Res:AttachmentId"/>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Контент в кодировке Base64</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageUpperBout/MKRF_Res:Content"/>
															</td>
														</tr>
													</xsl:if>
													<xsl:if test="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageLowerBout">
														<tr>
															<td class="annot graphMain" colspan="2" style="width:100%">
																<xsl:text>Фото нижней деки</xsl:text>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Ракурс</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageLowerBout/MKRF_Res:Description"/>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Тип подражания</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageLowerBout/MKRF_Res:MimeType"/>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Идентификатор вложения</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageLowerBout/MKRF_Res:AttachmentId"/>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Контент в кодировке Base64</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageLowerBout/MKRF_Res:Content"/>
															</td>
														</tr>
													</xsl:if>
													<xsl:if test="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageRib">
														<tr>
															<td class="annot graphMain" colspan="2" style="width:100%">
																<xsl:text>Фото обечайки</xsl:text>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Ракурс</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageRib/MKRF_Res:Description"/>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Тип подражания</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageRib/MKRF_Res:MimeType"/>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Идентификатор вложения</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageRib/MKRF_Res:AttachmentId"/>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Контент в кодировке Base64</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageRib/MKRF_Res:Content"/>
															</td>
														</tr>
													</xsl:if>
												</table>
											</xsl:when>
											<xsl:when test="MKRF_Res:Passport/MKRF_Res:Type=2 and MKRF_Res:Passport/MKRF_Res:Bow">
												<table>
													<xsl:if test="MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:Size1">
														<tr>
															<td class="annot graphMain" style="width:50%">Длина смычка с винтом</td>
															<td class="value graphMain" style="width:50%">
																<xsl:apply-templates select="MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:Size1"/>
																<xsl:text> мм</xsl:text>
															</td>
														</tr>
													</xsl:if>
													<xsl:if test="MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:Size2">
														<tr>
															<td class="annot graphMain" style="width:50%">Длина смычка без винта</td>
															<td class="value graphMain" style="width:50%">
																<xsl:apply-templates select="MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:Size2"/>
																<xsl:text> мм</xsl:text>
															</td>
														</tr>
													</xsl:if>
													<xsl:if test="MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow1">
														<tr>
															<td class="annot graphMain" colspan="2" style="width:100%">
																<xsl:text>Фото части трости с головкой</xsl:text>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Ракурс</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow1/MKRF_Res:Description"/>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Тип подражания</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow1/MKRF_Res:MimeType"/>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Идентификатор вложения</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow1/MKRF_Res:AttachmentId"/>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Контент в кодировке Base64</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow1/MKRF_Res:Content"/>
															</td>
														</tr>
													</xsl:if>
													<xsl:if test="MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow2">
														<tr>
															<td class="annot graphMain" colspan="2" style="width:100%">
																<xsl:text>Фото части трости с колодкой и винтом сбоку</xsl:text>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Ракурс</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow2/MKRF_Res:Description"/>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Тип подражания</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow2/MKRF_Res:MimeType"/>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Идентификатор вложения</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow2/MKRF_Res:AttachmentId"/>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Контент в кодировке Base64</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow2/MKRF_Res:Content"/>
															</td>
														</tr>
													</xsl:if>
													<xsl:if test="MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow3">
														<tr>
															<td class="annot graphMain" colspan="2" style="width:100%">
																<xsl:text>Фото части трости с колодкой и винтом снизу</xsl:text>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Ракурс</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow3/MKRF_Res:Description"/>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Тип подражания</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow3/MKRF_Res:MimeType"/>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Идентификатор вложения</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow3/MKRF_Res:AttachmentId"/>
															</td>
														</tr>
														<tr>
															<td class="annot graphMain" style="width:50%">Контент в кодировке Base64</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow3/MKRF_Res:Content"/>
															</td>
														</tr>
													</xsl:if>
												</table>
											</xsl:when>
											<xsl:when test="MKRF_Res:Passport/MKRF_Res:Type=3 and MKRF_Res:Passport/MKRF_Res:MusicalInstrument">
												<table>
													<xsl:if test="MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:FormFactor">
														<tr>
															<td class="annot graphMain" style="width:50%">Форма корпуса</td>
															<td class="value graphMain" style="width:50%">
																<xsl:apply-templates select="MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:FormFactor"/>
																<xsl:text> мм</xsl:text>
															</td>
														</tr>
													</xsl:if>
													<xsl:if test="MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:Keyboard">
														<tr>
															<td class="annot graphMain" style="width:50%">Диапазон клавиатуры</td>
															<td class="value graphMain" style="width:50%">
																<xsl:apply-templates select="MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:Keyboard"/>
																<xsl:text> мм</xsl:text>
															</td>
														</tr>
													</xsl:if>
													<xsl:if test="MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:Strings">
														<tr>
															<td class="annot graphMain" style="width:50%">Расположение струн</td>
															<td class="value graphMain" style="width:50%">
																<xsl:apply-templates select="MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:Strings"/>
																<xsl:text> мм</xsl:text>
															</td>
														</tr>
													</xsl:if>
													<xsl:if test="MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:SoundType">
														<tr>
															<td class="annot graphMain" style="width:50%">Тип звукоизвлечения (для механических музыкальных инструментов)</td>
															<td class="value graphMain" style="width:50%">
																<xsl:apply-templates select="MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:SoundType"/>
																<xsl:text> мм</xsl:text>
															</td>
														</tr>
													</xsl:if>
													<xsl:if test="MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:SoundingElements">
														<tr>
															<td class="annot graphMain" style="width:50%">Количество звучащих элементов, диапазон клавиатуры</td>
															<td class="value graphMain" style="width:50%">
																<xsl:apply-templates select="MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:SoundingElements"/>
																<xsl:text> мм</xsl:text>
															</td>
														</tr>
													</xsl:if>
												</table>
												<xsl:if test="MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:Size">
													<table>
														<tr>
															<td class="annot graphMain" style="width:50%">Размеры</td>
															<td class="value graphMain" style="width:50%">
																<xsl:apply-templates select="MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:Size"/>
															</td>
														</tr>
													</table>
												</xsl:if>
												<xsl:if test="MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:Image">
													<xsl:for-each select="MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:Image">
														<table>
															<tr>
																<td class="annot graphMain" colspan="2" style="width:100%">
																	<xsl:text>Фото №</xsl:text><b><xsl:value-of select="position()"/></b>
																</td>
															</tr>
															<tr>
																<td class="annot graphMain" style="width:50%">Ракурс</td>
																<td class="value graphMain" style="width:50%">
																	<xsl:value-of select="MKRF_Res:Description"/>
																</td>
															</tr>
															<tr>
																<td class="annot graphMain" style="width:50%">Тип подражания</td>
																<td class="value graphMain" style="width:50%">
																	<xsl:value-of select="MKRF_Res:MimeType"/>
																</td>
															</tr>
															<tr>
																<td class="annot graphMain" style="width:50%">Идентификатор вложения</td>
																<td class="value graphMain" style="width:50%">
																	<xsl:value-of select="MKRF_Res:AttachmentId"/>
																</td>
															</tr>
															<tr>
																<td class="annot graphMain" style="width:50%">Контент в кодировке Base64</td>
																<td class="value graphMain" style="width:50%">
																	<xsl:value-of select="MKRF_Res:Content"/>
																</td>
															</tr>
														</table>
													</xsl:for-each>
												</xsl:if>
											</xsl:when>
										</xsl:choose>
										<table>
											<tr>
												<td class="annot graphMain" style="width:50%">Наименование государственного органа, выдавшего паспорт</td>
												<td class="value graphMain" style="width:50%">
													<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:IdentificationMarks/MKRF_Res:TID"/>
												</td>
											</tr>
										</table>
										<xsl:if test="MKRF_Res:Passport/MKRF_Res:IdentificationMarks/MKRF_Res:ChemicalLabel">
											<xsl:for-each select="MKRF_Res:Passport/MKRF_Res:IdentificationMarks/MKRF_Res:ChemicalLabel">
												<table>
													<tr>
														<td class="annot graphMain" colspan="2" style="width:100%">
															<xsl:text>Химическая метка №</xsl:text><b><xsl:value-of select="position()"/></b>
														</td>
													</tr>
													<tr>
														<td class="annot graphMain" style="width:50%">Ракурс</td>
														<td class="value graphMain" style="width:50%">
															<xsl:value-of select="MKRF_Res:Description"/>
														</td>
													</tr>
													<tr>
														<td class="annot graphMain" style="width:50%">Тип подражания</td>
														<td class="value graphMain" style="width:50%">
															<xsl:value-of select="MKRF_Res:MimeType"/>
														</td>
													</tr>
													<tr>
														<td class="annot graphMain" style="width:50%">Идентификатор вложения</td>
														<td class="value graphMain" style="width:50%">
															<xsl:value-of select="MKRF_Res:AttachmentId"/>
														</td>
													</tr>
													<tr>
														<td class="annot graphMain" style="width:50%">Контент в кодировке Base64</td>
														<td class="value graphMain" style="width:50%">
															<xsl:value-of select="MKRF_Res:Content"/>
														</td>
													</tr>
												</table>
											</xsl:for-each>
										</xsl:if>
										<table>
											<tr>
												<td class="annot graphMain" style="width:50%">Признак отнесения предмета (объекта) экспертизы к культурной ценности</td>
												<td class="value graphMain" style="width:50%">
													<xsl:choose>
														<xsl:when test="MKRF_Res:Passport/MKRF_Res:CulturalValue='1' or MKRF_Res:Passport/MKRF_Res:CulturalValue='true' or MKRF_Res:Passport/MKRF_Res:CulturalValue='t'">
															<xsl:text>относится</xsl:text>
														</xsl:when>
														<xsl:otherwise><xsl:text>не относится</xsl:text></xsl:otherwise>
													</xsl:choose>
												</td>
											</tr>
											<tr>
												<td class="annot graphMain" style="width:50%">Признак отнесения предмета (объекта) экспертизы к культурной ценности, в отношении которой правом Евразийского экономического союза установлен разрешительный порядок вывоза</td>
												<td class="value graphMain" style="width:50%">
													<xsl:choose>
														<xsl:when test="MKRF_Res:Passport/MKRF_Res:CulturalValueExportProcedure='1' or MKRF_Res:Passport/MKRF_Res:CulturalValueExportProcedure='true' or MKRF_Res:Passport/MKRF_Res:CulturalValueExportProcedure='t'">
															<xsl:text>относится</xsl:text>
														</xsl:when>
														<xsl:otherwise><xsl:text>не относится</xsl:text></xsl:otherwise>
													</xsl:choose>
												</td>
											</tr>
											<tr>
												<td class="annot graphMain" style="width:50%">Признак отнесения предмета (объекта) экспертизы к культурной ценности, имеющим особое значение</td>
												<td class="value graphMain" style="width:50%">
													<xsl:choose>
														<xsl:when test="MKRF_Res:Passport/MKRF_Res:CulturalValueSpecialMeaning='1' or MKRF_Res:Passport/MKRF_Res:CulturalValueSpecialMeaning='true' or MKRF_Res:Passport/MKRF_Res:CulturalValueSpecialMeaning='t'">
															<xsl:text>относится</xsl:text>
														</xsl:when>
														<xsl:otherwise><xsl:text>не относится</xsl:text></xsl:otherwise>
													</xsl:choose>
												</td>
											</tr>
										</table>
										<xsl:if test="MKRF_Res:Passport/MKRF_Res:ExportDocument">
											<xsl:for-each select="MKRF_Res:Passport/MKRF_Res:ExportDocument">
												<table>
													<xsl:if test="cat_ru:PrDocumentName or cat_ru:PrDocumentNumber or cat_ru:PrDocumentDate">
														<tr>
															<td class="annot graphMain" style="width:50%">Реквизиты заключения (разрешения) на выезд</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="cat_ru:PrDocumentName"/>
																<xsl:text> №</xsl:text>
																<xsl:value-of select="cat_ru:PrDocumentNumber"/>
																<xsl:text> от </xsl:text>
																<xsl:call-template name="russian_date">
																	<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
																</xsl:call-template>
															</td>
														</tr>
													</xsl:if>
													<tr>
														<td class="annot graphMain" style="width:50%">Тип вывоза (перемещения)</td>
														<td class="value graphMain" style="width:50%">
															<xsl:value-of select="MKRF_Res:ExportType"/>
														</td>
													</tr>
													<xsl:if test="MKRF_Res:ExportPurpose">
														<tr>
															<td class="annot graphMain" style="width:50%">Цель вывоза</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:ExportPurpose"/>
															</td>
														</tr>
													</xsl:if>
													<tr>
														<td class="annot graphMain" style="width:50%">Страна вывоза</td>
														<td class="value graphMain" style="width:50%">
															<xsl:value-of select="MKRF_Res:ExportCountry"/>
														</td>
													</tr>
													<xsl:if test="MKRF_Res:TemporaryDateFrom">
														<tr>
															<td class="annot graphMain" style="width:50%">Дата начала срока вывоза</td>
															<td class="value graphMain" style="width:50%">
																<xsl:call-template name="russian_date">
																	<xsl:with-param name="dateIn" select="MKRF_Res:TemporaryDateFrom"/>
																</xsl:call-template>
															</td>
														</tr>
													</xsl:if>
													<xsl:if test="MKRF_Res:TemporaryDateFor">
														<tr>
															<td class="annot graphMain" style="width:50%">Дата окончания срока вывоза</td>
															<td class="value graphMain" style="width:50%">
																<xsl:call-template name="russian_date">
																	<xsl:with-param name="dateIn" select="MKRF_Res:TemporaryDateFor"/>
																</xsl:call-template>
															</td>
														</tr>
													</xsl:if>
													<xsl:if test="MKRF_Res:Owner">
														<tr>
															<td class="annot graphMain" style="width:50%">Держатель заключения (разрешительного документа)</td>
															<td class="value graphMain" style="width:50%">
																<xsl:value-of select="MKRF_Res:Owner"/>
															</td>
														</tr>
													</xsl:if>
												</table>
											</xsl:for-each>
										</xsl:if>
										<table>
											<tr>
												<td class="annot graphMain" style="width:50%">Признак включения предмета (объекта) экспертизы в состав государственной части Музейного фонда Российской Федерации</td>
												<td class="value graphMain" style="width:50%">
													<xsl:choose>
														<xsl:when test="MKRF_Res:Passport/MKRF_Res:StateMuseumFund='1' or MKRF_Res:Passport/MKRF_Res:StateMuseumFund='true' or MKRF_Res:Passport/MKRF_Res:StateMuseumFund='t'">
															<xsl:text>включен</xsl:text>
														</xsl:when>
														<xsl:otherwise><xsl:text>не включен</xsl:text></xsl:otherwise>
													</xsl:choose>
												</td>
											</tr>
											<xsl:if test="MKRF_Res:Passport/MKRF_Res:IDMarks">
												<tr>
													<td class="annot graphMain" style="width:50%">Номер по Государственному каталогу Музейного фонда Российской Федерации / номер по книге поступлений музейных предметов / инвентарный номер / номер по книгам специального учета (для музыкальных инструментов, содержащих драгоценные камни и (или) драгоценный металл)</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:Passport/MKRF_Res:IDMarks/MKRF_Res:Number"/>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Наименование музея или иной организации, которая обеспечивает хранение музыкального инструмента</td>
													<td class="value graphMain" style="width:50%">
														<xsl:for-each select="MKRF_Res:Passport/MKRF_Res:IDMarks/MKRF_Res:Name">
															<xsl:value-of select="."/>
															<xsl:if test="position()!=last()"><br/></xsl:if>
														</xsl:for-each>
													</td>
												</tr>
											</xsl:if>
										</table>
									</xsl:if>
								</xsl:for-each>
							</xsl:if>
							<br/>
							<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Expertise">
								<table>
									<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Expertise/cat_ru:PrDocumentName or MKRF_Res:ResponseExport/MKRF_Res:Expertise/cat_ru:PrDocumentNumber or MKRF_Res:ResponseExport/MKRF_Res:Expertise/cat_ru:PrDocumentDate">
										<tr>
											<td class="annot graphMain" style="width:50%">Реквизиты экспертного заключения</td>
											<td class="value graphMain" style="width:50%">
												<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Expertise/cat_ru:PrDocumentName"/>
												<xsl:text> №</xsl:text>
												<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Expertise/cat_ru:PrDocumentNumber"/>
												<xsl:text> от </xsl:text>
												<xsl:call-template name="russian_date">
													<xsl:with-param name="dateIn" select="MKRF_Res:ResponseExport/MKRF_Res:Expertise/cat_ru:PrDocumentDate"/>
												</xsl:call-template>
											</td>
										</tr>
									</xsl:if>
									<tr>
										<td class="annot graphMain" style="width:50%">Статус экспертного заключения</td>
										<td class="value graphMain" style="width:50%">
											<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:Status"/>
										</td>
									</tr>
									<tr>
										<td class="annot graphMain" style="width:50%">Наименование объекта</td>
										<td class="value graphMain" style="width:50%">
											<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:CulturalValueName"/>
										</td>
									</tr>
									<tr>
										<td class="annot graphMain" style="width:50%">Описание объекта</td>
										<td class="value graphMain" style="width:50%">
											<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:Description"/>
										</td>
									</tr>
								</table>
								<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:Foto">
									<xsl:for-each select="MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:Foto">
										<table>
											<tr>
												<td class="annot graphMain" colspan="2" style="width:100%">
													<xsl:text>Фото №</xsl:text><b><xsl:value-of select="position()"/></b>
												</td>
											</tr>
											<tr>
												<td class="annot graphMain" style="width:50%">Ракурс</td>
												<td class="value graphMain" style="width:50%">
													<xsl:value-of select="MKRF_Res:Description"/>
												</td>
											</tr>
											<tr>
												<td class="annot graphMain" style="width:50%">Тип подражания</td>
												<td class="value graphMain" style="width:50%">
													<xsl:value-of select="MKRF_Res:MimeType"/>
												</td>
											</tr>
											<tr>
												<td class="annot graphMain" style="width:50%">Идентификатор вложения</td>
												<td class="value graphMain" style="width:50%">
													<xsl:value-of select="MKRF_Res:AttachmentId"/>
												</td>
											</tr>
											<tr>
												<td class="annot graphMain" style="width:50%">Контент в кодировке Base64</td>
												<td class="value graphMain" style="width:50%">
													<xsl:value-of select="MKRF_Res:Content"/>
												</td>
											</tr>
										</table>
									</xsl:for-each>
								</xsl:if>
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Признак отнесения предмета (объекта) экспертизы к культурной ценности</td>
										<td class="value graphMain" style="width:50%">
											<xsl:choose>
												<xsl:when test="MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:CulturalValue='1' or MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:CulturalValue='true' or MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:CulturalValue='t'">
													<xsl:text>относится</xsl:text>
												</xsl:when>
												<xsl:otherwise><xsl:text>не относится</xsl:text></xsl:otherwise>
											</xsl:choose>
										</td>
									</tr>
									<tr>
										<td class="annot graphMain" style="width:50%">Признак отнесения предмета (объекта) экспертизы к культурной ценности, в отношении которой правом Евразийского экономического союза установлен разрешительный порядок вывоза</td>
										<td class="value graphMain" style="width:50%">
											<xsl:choose>
												<xsl:when test="MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:CulturalValueExportProcedure='1' or MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:CulturalValueExportProcedure='true' or MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:CulturalValueExportProcedure='t'">
													<xsl:text>относится</xsl:text>
												</xsl:when>
												<xsl:otherwise><xsl:text>не относится</xsl:text></xsl:otherwise>
											</xsl:choose>
										</td>
									</tr>
									<tr>
										<td class="annot graphMain" style="width:50%">Признак отнесения предмета (объекта) экспертизы к культурной ценности, имеющим особое значение</td>
										<td class="value graphMain" style="width:50%">
											<xsl:choose>
												<xsl:when test="MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:CulturalValueSpecialMeaning='1' or MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:CulturalValueSpecialMeaning='true' or MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:CulturalValueSpecialMeaning='t'">
													<xsl:text>относится</xsl:text>
												</xsl:when>
												<xsl:otherwise><xsl:text>не относится</xsl:text></xsl:otherwise>
											</xsl:choose>
										</td>
									</tr>
								</table>
								<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:ExportDocument">
									<xsl:for-each select="MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:ExportDocument">
										<table>
											<xsl:if test="cat_ru:PrDocumentName or cat_ru:PrDocumentNumber or cat_ru:PrDocumentDate">
												<tr>
													<td class="annot graphMain" style="width:50%">Реквизиты заключения (разрешения) на выезд</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="cat_ru:PrDocumentName"/>
														<xsl:text> №</xsl:text>
														<xsl:value-of select="cat_ru:PrDocumentNumber"/>
														<xsl:text> от </xsl:text>
														<xsl:call-template name="russian_date">
															<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
														</xsl:call-template>
													</td>
												</tr>
											</xsl:if>
											<tr>
												<td class="annot graphMain" style="width:50%">Тип вывоза (перемещения)</td>
												<td class="value graphMain" style="width:50%">
													<xsl:value-of select="MKRF_Res:ExportType"/>
												</td>
											</tr>
											<xsl:if test="MKRF_Res:ExportPurpose">
												<tr>
													<td class="annot graphMain" style="width:50%">Цель вывоза</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ExportPurpose"/>
													</td>
												</tr>
											</xsl:if>
											<tr>
												<td class="annot graphMain" style="width:50%">Страна вывоза</td>
												<td class="value graphMain" style="width:50%">
													<xsl:value-of select="MKRF_Res:ExportCountry"/>
												</td>
											</tr>
											<xsl:if test="MKRF_Res:TemporaryDateFrom">
												<tr>
													<td class="annot graphMain" style="width:50%">Дата начала срока вывоза</td>
													<td class="value graphMain" style="width:50%">
														<xsl:call-template name="russian_date">
															<xsl:with-param name="dateIn" select="MKRF_Res:TemporaryDateFrom"/>
														</xsl:call-template>
													</td>
												</tr>
											</xsl:if>
											<xsl:if test="MKRF_Res:TemporaryDateFor">
												<tr>
													<td class="annot graphMain" style="width:50%">Дата окончания срока вывоза</td>
													<td class="value graphMain" style="width:50%">
														<xsl:call-template name="russian_date">
															<xsl:with-param name="dateIn" select="MKRF_Res:TemporaryDateFor"/>
														</xsl:call-template>
													</td>
												</tr>
											</xsl:if>
											<xsl:if test="MKRF_Res:Owner">
												<tr>
													<td class="annot graphMain" style="width:50%">Держатель заключения (разрешительного документа)</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:Owner"/>
													</td>
												</tr>
											</xsl:if>
										</table>
									</xsl:for-each>
								</xsl:if>
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Признак включения предмета (объекта) экспертизы в состав государственной части Музейного фонда Российской Федерации</td>
										<td class="value graphMain" style="width:50%">
											<xsl:choose>
												<xsl:when test="MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:StateMuseumFund='1' or MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:StateMuseumFund='true' or MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:StateMuseumFund='t'">
													<xsl:text>включен</xsl:text>
												</xsl:when>
												<xsl:otherwise><xsl:text>не включен</xsl:text></xsl:otherwise>
											</xsl:choose>
										</td>
									</tr>
									<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:IDMarks">
										<tr>
											<td class="annot graphMain" style="width:50%">Номер по Государственному каталогу Музейного фонда Российской Федерации / номер по книге поступлений музейных предметов / инвентарный номер / номер по книгам специального учета (для музыкальных инструментов, содержащих драгоценные камни и (или) драгоценный металл)</td>
											<td class="value graphMain" style="width:50%">
												<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:IDMarks/MKRF_Res:Number"/>
											</td>
										</tr>
										<tr>
											<td class="annot graphMain" style="width:50%">Наименование музея или иной организации, которая обеспечивает хранение музыкального инструмента</td>
											<td class="value graphMain" style="width:50%">
												<xsl:for-each select="MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:IDMarks/MKRF_Res:Name">
													<xsl:value-of select="."/>
													<xsl:if test="position()!=last()"><br/></xsl:if>
												</xsl:for-each>
											</td>
										</tr>
									</xsl:if>
									<tr>
										<td class="annot graphMain" style="width:50%">Выводы экспертного заключения</td>
										<td class="value graphMain" style="width:50%">
											<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:Result"/>
										</td>
									</tr>
									<tr>
										<td class="annot graphMain" style="width:50%">Сведения об эксперте</td>
										<td class="value graphMain" style="width:50%">
											<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:ExpertFIO/cat_ru:PersonPost">
												<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:ExpertFIO/cat_ru:PersonPost"/>
												<xsl:text>, </xsl:text>
											</xsl:if>
											<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:ExpertFIO/cat_ru:PersonSurname"/>
											<xsl:text> </xsl:text>
											<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:ExpertFIO/cat_ru:PersonName"/>
											<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:ExpertFIO/cat_ru:PersonMiddleName">
												<xsl:text> </xsl:text>
												<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:ExpertFIO/cat_ru:PersonMiddleName"/>
											</xsl:if>
										</td>
									</tr>
									<tr>
										<td class="annot graphMain" style="width:50%">Номер удостоверения эксперта</td>
										<td class="value graphMain" style="width:50%">
											<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Expertise/MKRF_Res:IDExpertNumber"/>
										</td>
									</tr>
								</table>
							</xsl:if>
							<br/>
							<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport">
								<table>
									<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/cat_ru:PrDocumentName or MKRF_Res:ResponseExport/MKRF_Res:Passport/cat_ru:PrDocumentNumber or MKRF_Res:ResponseExport/MKRF_Res:Passport/cat_ru:PrDocumentDate">
										<tr>
											<td class="annot graphMain" style="width:50%">Реквизиты паспорта музыкального инструмента</td>
											<td class="value graphMain" style="width:50%">
												<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/cat_ru:PrDocumentName"/>
												<xsl:text> №</xsl:text>
												<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/cat_ru:PrDocumentNumber"/>
												<xsl:text> от </xsl:text>
												<xsl:call-template name="russian_date">
													<xsl:with-param name="dateIn" select="MKRF_Res:ResponseExport/MKRF_Res:Passport/cat_ru:PrDocumentDate"/>
												</xsl:call-template>
											</td>
										</tr>
									</xsl:if>
									<tr>
										<td class="annot graphMain" style="width:50%">Наименование</td>
										<td class="value graphMain" style="width:50%">
											<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Name"/>
										</td>
									</tr>
									<tr>
										<td class="annot graphMain" style="width:50%">Место изготовления (мастер, фабрика, при наличии - этикет, марка, торговый знак)</td>
										<td class="value graphMain" style="width:50%">
											<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:ManufacturePlace"/>
										</td>
									</tr>
									<tr>
										<td class="annot graphMain" style="width:50%">Время (период) изготовления</td>
										<td class="value graphMain" style="width:50%">
											<xsl:call-template name="russian_date">
												<xsl:with-param name="dateIn" select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:ManufactureDate"/>
											</xsl:call-template>
										</td>
									</tr>
									<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Owner">
										<tr>
											<td class="annot graphMain" style="width:50%">Собственник</td>
											<td class="value graphMain" style="width:50%">
												<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Owner"/>
											</td>
										</tr>
									</xsl:if>
									<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Tenant">
										<tr>
											<td class="annot graphMain" style="width:50%">Арендатор</td>
											<td class="value graphMain" style="width:50%">
												<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Tenant"/>
											</td>
										</tr>
									</xsl:if>
									<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:TenantDoc/cat_ru:PrDocumentName or MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:TenantDoc/cat_ru:PrDocumentNumber or MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:TenantDoc/cat_ru:PrDocumentDate">
										<tr>
											<td class="annot graphMain" style="width:50%">Реквизиты документа, подтверждающего право владения арендатора</td>
											<td class="value graphMain" style="width:50%">
												<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:TenantDoc/cat_ru:PrDocumentName"/>
												<xsl:text> №</xsl:text>
												<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:TenantDoc/cat_ru:PrDocumentNumber"/>
												<xsl:text> от </xsl:text>
												<xsl:call-template name="russian_date">
													<xsl:with-param name="dateIn" select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:TenantDoc/cat_ru:PrDocumentDate"/>
												</xsl:call-template>
											</td>
										</tr>
									</xsl:if>
									<tr>
										<td class="annot graphMain" style="width:50%">Наименование государственного органа, выдавшего паспорт</td>
										<td class="value graphMain" style="width:50%">
											<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Department"/>
										</td>
									</tr>
									<tr>
										<td class="annot graphMain" style="width:50%">Должность лица, выдавшего паспорт</td>
										<td class="value graphMain" style="width:50%">
											<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Position"/>
										</td>
									</tr>
									<tr>
										<td class="annot graphMain" style="width:50%">Должностное лицо, выдавшее паспорт</td>
										<td class="value graphMain" style="width:50%">
											<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Employe"/>
										</td>
									</tr>
								</table>
								<xsl:choose>
									<xsl:when test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Type=1 and MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin">
										<table>
											<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:LowerBout">
												<tr>
													<td class="annot graphMain" colspan="2" style="width:100%">
														<xsl:text>Размеры нижней деки по своду</xsl:text>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Ширина верхнего овала</td>
													<td class="value graphMain" style="width:50%">
														<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:LowerBout/MKRF_Res:Size1"/>
														<xsl:text> мм (+/- 0,2)</xsl:text>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Ширина минимальная</td>
													<td class="value graphMain" style="width:50%">
														<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:LowerBout/MKRF_Res:Size2"/>
														<xsl:text> мм (+/- 0,2)</xsl:text>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Ширина максимальная</td>
													<td class="value graphMain" style="width:50%">
														<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:LowerBout/MKRF_Res:Size3"/>
														<xsl:text> мм (+/- 0,2)</xsl:text>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Длина без пятки</td>
													<td class="value graphMain" style="width:50%">
														<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:LowerBout/MKRF_Res:Size4"/>
														<xsl:text> мм (+/- 0,2)</xsl:text>
													</td>
												</tr>
											</xsl:if>
											<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:UpperBout">
												<tr>
													<td class="annot graphMain" colspan="2" style="width:100%">
														<xsl:text>Размеры верхней деки по своду</xsl:text>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Минимальное расстояние между эфами</td>
													<td class="value graphMain" style="width:50%">
														<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:UpperBout/MKRF_Res:Size5"/>
														<xsl:text> мм (+/- 0,2)</xsl:text>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Расстояние от верхнего края до нижних зарубок эфов</td>
													<td class="value graphMain" style="width:50%">
														<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:UpperBout/MKRF_Res:Size6"/>
														<xsl:text> мм (+/- 0,2)</xsl:text>
													</td>
												</tr>
											</xsl:if>
											<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:Rib">
												<tr>
													<td class="annot graphMain" colspan="2" style="width:100%">
														<xsl:text>Размеры обечаек</xsl:text>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Высота у пуговки</td>
													<td class="value graphMain" style="width:50%">
														<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:Rib/MKRF_Res:Size7"/>
														<xsl:text> мм (+/- 0,2)</xsl:text>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Высота у правого нижнего угла</td>
													<td class="value graphMain" style="width:50%">
														<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:Rib/MKRF_Res:Size8"/>
														<xsl:text> мм (+/- 0,2)</xsl:text>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Высота у правого верхнего угла</td>
													<td class="value graphMain" style="width:50%">
														<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:Rib/MKRF_Res:Size9"/>
														<xsl:text> мм (+/- 0,2)</xsl:text>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Высота у корешка шейки справа</td>
													<td class="value graphMain" style="width:50%">
														<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:Rib/MKRF_Res:Size10"/>
														<xsl:text> мм (+/- 0,2)</xsl:text>
													</td>
												</tr>
											</xsl:if>
											<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:PegBox">
												<tr>
													<td class="annot graphMain" colspan="2" style="width:100%">
														<xsl:text>Размеры головки</xsl:text>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Минимальная ширина</td>
													<td class="value graphMain" style="width:50%">
														<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:PegBox/MKRF_Res:Size11"/>
														<xsl:text> мм (+/- 0,2)</xsl:text>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Максимальная ширина</td>
													<td class="value graphMain" style="width:50%">
														<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:PegBox/MKRF_Res:Size12"/>
														<xsl:text> мм (+/- 0,2)</xsl:text>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Ширина пятки головки</td>
													<td class="value graphMain" style="width:50%">
														<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:PegBox/MKRF_Res:Size13"/>
														<xsl:text> мм (+/- 0,2)</xsl:text>
													</td>
												</tr>
											</xsl:if>
											<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageUpperBout">
												<tr>
													<td class="annot graphMain" colspan="2" style="width:100%">
														<xsl:text>Фото верхней деки</xsl:text>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Ракурс</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageUpperBout/MKRF_Res:Description"/>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Тип подражания</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageUpperBout/MKRF_Res:MimeType"/>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Идентификатор вложения</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageUpperBout/MKRF_Res:AttachmentId"/>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Контент в кодировке Base64</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageUpperBout/MKRF_Res:Content"/>
													</td>
												</tr>
											</xsl:if>
											<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageLowerBout">
												<tr>
													<td class="annot graphMain" colspan="2" style="width:100%">
														<xsl:text>Фото нижней деки</xsl:text>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Ракурс</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageLowerBout/MKRF_Res:Description"/>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Тип подражания</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageLowerBout/MKRF_Res:MimeType"/>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Идентификатор вложения</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageLowerBout/MKRF_Res:AttachmentId"/>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Контент в кодировке Base64</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageLowerBout/MKRF_Res:Content"/>
													</td>
												</tr>
											</xsl:if>
											<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageRib">
												<tr>
													<td class="annot graphMain" colspan="2" style="width:100%">
														<xsl:text>Фото обечайки</xsl:text>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Ракурс</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageRib/MKRF_Res:Description"/>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Тип подражания</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageRib/MKRF_Res:MimeType"/>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Идентификатор вложения</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageRib/MKRF_Res:AttachmentId"/>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Контент в кодировке Base64</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Violin/MKRF_Res:ImageRib/MKRF_Res:Content"/>
													</td>
												</tr>
											</xsl:if>
										</table>
									</xsl:when>
									<xsl:when test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Type=2 and MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Bow">
										<table>
											<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:Size1">
												<tr>
													<td class="annot graphMain" style="width:50%">Длина смычка с винтом</td>
													<td class="value graphMain" style="width:50%">
														<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:Size1"/>
														<xsl:text> мм</xsl:text>
													</td>
												</tr>
											</xsl:if>
											<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:Size2">
												<tr>
													<td class="annot graphMain" style="width:50%">Длина смычка без винта</td>
													<td class="value graphMain" style="width:50%">
														<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:Size2"/>
														<xsl:text> мм</xsl:text>
													</td>
												</tr>
											</xsl:if>
											<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow1">
												<tr>
													<td class="annot graphMain" colspan="2" style="width:100%">
														<xsl:text>Фото части трости с головкой</xsl:text>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Ракурс</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow1/MKRF_Res:Description"/>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Тип подражания</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow1/MKRF_Res:MimeType"/>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Идентификатор вложения</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow1/MKRF_Res:AttachmentId"/>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Контент в кодировке Base64</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow1/MKRF_Res:Content"/>
													</td>
												</tr>
											</xsl:if>
											<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow2">
												<tr>
													<td class="annot graphMain" colspan="2" style="width:100%">
														<xsl:text>Фото части трости с колодкой и винтом сбоку</xsl:text>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Ракурс</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow2/MKRF_Res:Description"/>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Тип подражания</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow2/MKRF_Res:MimeType"/>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Идентификатор вложения</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow2/MKRF_Res:AttachmentId"/>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Контент в кодировке Base64</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow2/MKRF_Res:Content"/>
													</td>
												</tr>
											</xsl:if>
											<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow3">
												<tr>
													<td class="annot graphMain" colspan="2" style="width:100%">
														<xsl:text>Фото части трости с колодкой и винтом снизу</xsl:text>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Ракурс</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow3/MKRF_Res:Description"/>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Тип подражания</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow3/MKRF_Res:MimeType"/>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Идентификатор вложения</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow3/MKRF_Res:AttachmentId"/>
													</td>
												</tr>
												<tr>
													<td class="annot graphMain" style="width:50%">Контент в кодировке Base64</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Bow/MKRF_Res:ImageBow3/MKRF_Res:Content"/>
													</td>
												</tr>
											</xsl:if>
										</table>
									</xsl:when>
									<xsl:when test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:Type=3 and MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:MusicalInstrument">
										<table>
											<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:FormFactor">
												<tr>
													<td class="annot graphMain" style="width:50%">Форма корпуса</td>
													<td class="value graphMain" style="width:50%">
														<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:FormFactor"/>
														<xsl:text> мм</xsl:text>
													</td>
												</tr>
											</xsl:if>
											<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:Keyboard">
												<tr>
													<td class="annot graphMain" style="width:50%">Диапазон клавиатуры</td>
													<td class="value graphMain" style="width:50%">
														<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:Keyboard"/>
														<xsl:text> мм</xsl:text>
													</td>
												</tr>
											</xsl:if>
											<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:Strings">
												<tr>
													<td class="annot graphMain" style="width:50%">Расположение струн</td>
													<td class="value graphMain" style="width:50%">
														<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:Strings"/>
														<xsl:text> мм</xsl:text>
													</td>
												</tr>
											</xsl:if>
											<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:SoundType">
												<tr>
													<td class="annot graphMain" style="width:50%">Тип звукоизвлечения (для механических музыкальных инструментов)</td>
													<td class="value graphMain" style="width:50%">
														<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:SoundType"/>
														<xsl:text> мм</xsl:text>
													</td>
												</tr>
											</xsl:if>
											<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:SoundingElements">
												<tr>
													<td class="annot graphMain" style="width:50%">Количество звучащих элементов, диапазон клавиатуры</td>
													<td class="value graphMain" style="width:50%">
														<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:SoundingElements"/>
														<xsl:text> мм</xsl:text>
													</td>
												</tr>
											</xsl:if>
										</table>
										<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:Size">
											<table>
												<tr>
													<td class="annot graphMain" style="width:50%">Размеры</td>
													<td class="value graphMain" style="width:50%">
														<xsl:apply-templates select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:Size"/>
													</td>
												</tr>
											</table>
										</xsl:if>
										<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:Image">
											<xsl:for-each select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:MusicalInstrument/MKRF_Res:Image">
												<table>
													<tr>
														<td class="annot graphMain" colspan="2" style="width:100%">
															<xsl:text>Фото №</xsl:text><b><xsl:value-of select="position()"/></b>
														</td>
													</tr>
													<tr>
														<td class="annot graphMain" style="width:50%">Ракурс</td>
														<td class="value graphMain" style="width:50%">
															<xsl:value-of select="MKRF_Res:Description"/>
														</td>
													</tr>
													<tr>
														<td class="annot graphMain" style="width:50%">Тип подражания</td>
														<td class="value graphMain" style="width:50%">
															<xsl:value-of select="MKRF_Res:MimeType"/>
														</td>
													</tr>
													<tr>
														<td class="annot graphMain" style="width:50%">Идентификатор вложения</td>
														<td class="value graphMain" style="width:50%">
															<xsl:value-of select="MKRF_Res:AttachmentId"/>
														</td>
													</tr>
													<tr>
														<td class="annot graphMain" style="width:50%">Контент в кодировке Base64</td>
														<td class="value graphMain" style="width:50%">
															<xsl:value-of select="MKRF_Res:Content"/>
														</td>
													</tr>
												</table>
											</xsl:for-each>
										</xsl:if>
									</xsl:when>
								</xsl:choose>
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Наименование государственного органа, выдавшего паспорт</td>
										<td class="value graphMain" style="width:50%">
											<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:IdentificationMarks/MKRF_Res:TID"/>
										</td>
									</tr>
								</table>
								<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:IdentificationMarks/MKRF_Res:ChemicalLabel">
									<xsl:for-each select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:IdentificationMarks/MKRF_Res:ChemicalLabel">
										<table>
											<tr>
												<td class="annot graphMain" colspan="2" style="width:100%">
													<xsl:text>Химическая метка №</xsl:text><b><xsl:value-of select="position()"/></b>
												</td>
											</tr>
											<tr>
												<td class="annot graphMain" style="width:50%">Ракурс</td>
												<td class="value graphMain" style="width:50%">
													<xsl:value-of select="MKRF_Res:Description"/>
												</td>
											</tr>
											<tr>
												<td class="annot graphMain" style="width:50%">Тип подражания</td>
												<td class="value graphMain" style="width:50%">
													<xsl:value-of select="MKRF_Res:MimeType"/>
												</td>
											</tr>
											<tr>
												<td class="annot graphMain" style="width:50%">Идентификатор вложения</td>
												<td class="value graphMain" style="width:50%">
													<xsl:value-of select="MKRF_Res:AttachmentId"/>
												</td>
											</tr>
											<tr>
												<td class="annot graphMain" style="width:50%">Контент в кодировке Base64</td>
												<td class="value graphMain" style="width:50%">
													<xsl:value-of select="MKRF_Res:Content"/>
												</td>
											</tr>
										</table>
									</xsl:for-each>
								</xsl:if>
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Признак отнесения предмета (объекта) экспертизы к культурной ценности</td>
										<td class="value graphMain" style="width:50%">
											<xsl:choose>
												<xsl:when test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:CulturalValue='1' or MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:CulturalValue='true' or MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:CulturalValue='t'">
													<xsl:text>относится</xsl:text>
												</xsl:when>
												<xsl:otherwise><xsl:text>не относится</xsl:text></xsl:otherwise>
											</xsl:choose>
										</td>
									</tr>
									<tr>
										<td class="annot graphMain" style="width:50%">Признак отнесения предмета (объекта) экспертизы к культурной ценности, в отношении которой правом Евразийского экономического союза установлен разрешительный порядок вывоза</td>
										<td class="value graphMain" style="width:50%">
											<xsl:choose>
												<xsl:when test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:CulturalValueExportProcedure='1' or MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:CulturalValueExportProcedure='true' or MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:CulturalValueExportProcedure='t'">
													<xsl:text>относится</xsl:text>
												</xsl:when>
												<xsl:otherwise><xsl:text>не относится</xsl:text></xsl:otherwise>
											</xsl:choose>
										</td>
									</tr>
									<tr>
										<td class="annot graphMain" style="width:50%">Признак отнесения предмета (объекта) экспертизы к культурной ценности, имеющим особое значение</td>
										<td class="value graphMain" style="width:50%">
											<xsl:choose>
												<xsl:when test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:CulturalValueSpecialMeaning='1' or MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:CulturalValueSpecialMeaning='true' or MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:CulturalValueSpecialMeaning='t'">
													<xsl:text>относится</xsl:text>
												</xsl:when>
												<xsl:otherwise><xsl:text>не относится</xsl:text></xsl:otherwise>
											</xsl:choose>
										</td>
									</tr>
								</table>
								<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:ExportDocument">
									<xsl:for-each select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:ExportDocument">
										<table>
											<xsl:if test="cat_ru:PrDocumentName or cat_ru:PrDocumentNumber or cat_ru:PrDocumentDate">
												<tr>
													<td class="annot graphMain" style="width:50%">Реквизиты заключения (разрешения) на выезд</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="cat_ru:PrDocumentName"/>
														<xsl:text> №</xsl:text>
														<xsl:value-of select="cat_ru:PrDocumentNumber"/>
														<xsl:text> от </xsl:text>
														<xsl:call-template name="russian_date">
															<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
														</xsl:call-template>
													</td>
												</tr>
											</xsl:if>
											<tr>
												<td class="annot graphMain" style="width:50%">Тип вывоза (перемещения)</td>
												<td class="value graphMain" style="width:50%">
													<xsl:value-of select="MKRF_Res:ExportType"/>
												</td>
											</tr>
											<xsl:if test="MKRF_Res:ExportPurpose">
												<tr>
													<td class="annot graphMain" style="width:50%">Цель вывоза</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:ExportPurpose"/>
													</td>
												</tr>
											</xsl:if>
											<tr>
												<td class="annot graphMain" style="width:50%">Страна вывоза</td>
												<td class="value graphMain" style="width:50%">
													<xsl:value-of select="MKRF_Res:ExportCountry"/>
												</td>
											</tr>
											<xsl:if test="MKRF_Res:TemporaryDateFrom">
												<tr>
													<td class="annot graphMain" style="width:50%">Дата начала срока вывоза</td>
													<td class="value graphMain" style="width:50%">
														<xsl:call-template name="russian_date">
															<xsl:with-param name="dateIn" select="MKRF_Res:TemporaryDateFrom"/>
														</xsl:call-template>
													</td>
												</tr>
											</xsl:if>
											<xsl:if test="MKRF_Res:TemporaryDateFor">
												<tr>
													<td class="annot graphMain" style="width:50%">Дата окончания срока вывоза</td>
													<td class="value graphMain" style="width:50%">
														<xsl:call-template name="russian_date">
															<xsl:with-param name="dateIn" select="MKRF_Res:TemporaryDateFor"/>
														</xsl:call-template>
													</td>
												</tr>
											</xsl:if>
											<xsl:if test="MKRF_Res:Owner">
												<tr>
													<td class="annot graphMain" style="width:50%">Держатель заключения (разрешительного документа)</td>
													<td class="value graphMain" style="width:50%">
														<xsl:value-of select="MKRF_Res:Owner"/>
													</td>
												</tr>
											</xsl:if>
										</table>
									</xsl:for-each>
								</xsl:if>
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Признак включения предмета (объекта) экспертизы в состав государственной части Музейного фонда Российской Федерации</td>
										<td class="value graphMain" style="width:50%">
											<xsl:choose>
												<xsl:when test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:StateMuseumFund='1' or MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:StateMuseumFund='true' or MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:StateMuseumFund='t'">
													<xsl:text>включен</xsl:text>
												</xsl:when>
												<xsl:otherwise><xsl:text>не включен</xsl:text></xsl:otherwise>
											</xsl:choose>
										</td>
									</tr>
									<xsl:if test="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:IDMarks">
										<tr>
											<td class="annot graphMain" style="width:50%">Номер по Государственному каталогу Музейного фонда Российской Федерации / номер по книге поступлений музейных предметов / инвентарный номер / номер по книгам специального учета (для музыкальных инструментов, содержащих драгоценные камни и (или) драгоценный металл)</td>
											<td class="value graphMain" style="width:50%">
												<xsl:value-of select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:IDMarks/MKRF_Res:Number"/>
											</td>
										</tr>
										<tr>
											<td class="annot graphMain" style="width:50%">Наименование музея или иной организации, которая обеспечивает хранение музыкального инструмента</td>
											<td class="value graphMain" style="width:50%">
												<xsl:for-each select="MKRF_Res:ResponseExport/MKRF_Res:Passport/MKRF_Res:IDMarks/MKRF_Res:Name">
													<xsl:value-of select="."/>
													<xsl:if test="position()!=last()"><br/></xsl:if>
												</xsl:for-each>
											</td>
										</tr>
									</xsl:if>
								</table>
							</xsl:if>
						</div>
					</xsl:when>
					<xsl:when test="MKRF_Res:CheckReportExport">
						<div class="page" style="width: {$w}mm;">
							<table>
								<tbody>
									<tr>
										<td align="center" class="title">
											<font size="4">
												<b>Отчет о приеме фактов вывоза или временного вывоза культурных ценностей</b>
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
										<xsl:apply-templates select="cat_ru:DocumentID" />
									</td>
								</tr>
							</table>
							<xsl:if test="cat_ru:RefDocumentID">
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
										<td class="value graphMain" style="width:50%">
											<xsl:apply-templates select="cat_ru:RefDocumentID" />
										</td>
									</tr>
								</table>
							</xsl:if>
							<br/>
							<xsl:for-each select="MKRF_Res:CheckReportExport">
								<table>
									<tr>
										<td class="annot graphMain" style="width:50%">Номер экспертного заключения</td>
										<td class="value graphMain" style="width:50%">
											<xsl:value-of select="MKRF_Res:ExpertiseNumber/cat_ru:PrDocumentName"/>
											<xsl:text> №</xsl:text>
											<xsl:value-of select="MKRF_Res:ExpertiseNumber/cat_ru:PrDocumentNumber"/>
											<xsl:text> от </xsl:text>
											<xsl:call-template name="russian_date">
												<xsl:with-param name="dateIn" select="MKRF_Res:ExpertiseNumber/cat_ru:PrDocumentDate"/>
											</xsl:call-template>
										</td>
									</tr>
									<tr>
										<td class="annot graphMain" style="width:50%">Таможенная декларация</td>
										<td class="value graphMain" style="width:50%">
											<xsl:value-of select="MKRF_Res:Declaration/cat_ru:CustomsCode"/>
											<xsl:text>/</xsl:text>
											<xsl:call-template name="russian_date_gtd">
												<xsl:with-param name="dateIn" select="MKRF_Res:Declaration/cat_ru:RegistrationDate"/>
											</xsl:call-template>
											<xsl:text>/</xsl:text>
											<xsl:value-of select="MKRF_Res:Declaration/cat_ru:GTDNumber"/>
										</td>
									</tr>
									<tr>
										<td class="annot graphMain" style="width:50%">Дата вывоза объекта</td>
										<td class="value graphMain" style="width:50%">
											<xsl:call-template name="russian_date">
												<xsl:with-param name="dateIn" select="MKRF_Res:Date"/>
											</xsl:call-template>
										</td>
									</tr>
									<tr>
										<td class="annot graphMain" style="width:50%">Результат</td>
										<td class="value graphMain" style="width:50%">
											<xsl:choose>
												<xsl:when test="MKRF_Res:Success='0'">Сведения приняты ведомством</xsl:when>
												<xsl:when test="MKRF_Res:Success='1'">Запрашиваемый документ отсутствует в реестре. Уточните номер экспертного заключения</xsl:when>
											</xsl:choose>
										</td>
									</tr>
								</table>
							</xsl:for-each>
						</div>
					</xsl:when>
				</xsl:choose>
			</body>
		</html>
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
		<xsl:param name="dateIn" />
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)" />
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,6,2)" />
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,1,4)" />
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn" />
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="//*[local-name()='MKRF_FTS_Export_Response']//*" priority="-1">
		<xsl:variable name="xpath">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="current()" />
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath}">
			<xsl:apply-templates />
		</element>
	</xsl:template>
	<xsl:template name="get_xpath">
		<xsl:param name="node" select="." />
		<xsl:variable name="xpath">
			<xsl:for-each select="$node/ancestor-or-self::*">
				<xsl:variable name="name">
					<xsl:value-of select="name()" />
				</xsl:variable>
				<xsl:variable name="pos">
					<xsl:value-of select="count(node()/parent::*/preceding-sibling::*[name()=$name])" />
				</xsl:variable>
				<xsl:choose>
					<xsl:when test="position()=last()">
						<xsl:value-of select="concat($name,'[',$pos,']')" />
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="concat($name,'[',$pos,']','/')" />
					</xsl:otherwise>
				</xsl:choose>
			</xsl:for-each>
		</xsl:variable>
		<xsl:value-of select="$xpath" />
	</xsl:template>
	<xsl:template match="*" mode="date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="." />
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="." />
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="russian_date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="." />
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="." />
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="translate_number">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="." />
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:value-of select="translate(.,'.', ',')" />
		</element>
	</xsl:template>
</xsl:stylesheet>