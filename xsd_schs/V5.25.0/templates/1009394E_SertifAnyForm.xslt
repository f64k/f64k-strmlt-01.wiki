<?xml version="1.0" encoding="utf-8"?>
<!--  Сертификат о происхождении товаров формы СТ-3
Письмо ФТС от 31.10.19 № 06-112/67034,
Приложение № 3, Временное соглашение от 17.05.2018 "Временное соглашение, ведущее к образованию зоны свободной торговли между 
Евразийским экономическим союзом и его государствами - членами, с одной стороны, и Исламской Республикой Иран, с другой стороны"

Сертификат о происхождении товаров формы EAV
Письмо ФТС от 07.02.2018 № 06-108/06800 о документах, администрирование которых входит в компетенцию УТН (Приложение 5 на стр.23)  -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:sef="urn:customs.ru:Information:SertifDocuments:SertifAnyForm:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:catSert_ru="urn:customs.ru:Information:SertifDocuments:SertifCommonAggregateTypesCust:5.24.0">
	<!-- Шаблон для типа SertifAnyFormType -->
	<xsl:template match="sef:SertifAnyForm">
		<xsl:param name="w" select="190" />
		<html>
			<head>
				<style type="text/css">
					body
					{text-align: center;
					background: #cccccc;
					font-family: Arial;}

					div.page
					{width: 210mm;
					/*height: 297mm;*/
					margin-top: 6pt;
					margin-bottom: 6pt;
					padding:	10mm;
					padding-left:	20mm;
					background: #ffffff;
					border: solid 1pt #000000;}

					div.page1
					{width: 180mm;
					margin-top: 6pt;
					margin-bottom: 6pt;
					padding: 10mm 10mm 10mm 20mm;
					background: #ffffff;
					border: solid 1pt #000000;}

					div.page2
					{width: 210mm;
					max-width: 210mm;
					margin: 10px auto;
					margin-top: 6pt;
					margin-bottom: 6pt;
					padding: 10mm 10mm 10mm 20mm;
					background: #ffffff;
					border: solid 1pt #000000;}

					.marg-top
					{margin-top:5mm;}

					table
					{width: 100%;
					empty-cells: show;
					border-collapse: collapse;
					margin-top: 1px;
					table-layout: fixed;
					word-wrap:break-word;
					word-break: break-word;}

					.inlinetable
					{border: 0;
					empty-cells: show;
					border-collapse: collapse;
					margin-top: 1px;
					display:-moz-inline-stack;/*Firefox 2*/
					display:inline-table; /*Хорошие браузеры*/
					_overflow:hidden;/*IE6, IE7*/
					*zoom:1;/*включаем hasLayout для IE6, IE7*/
					*display:inline;/*при hasLayout true display:inline в IE6, IE7 ведёт себя как display:inline-block*/	
					text-indent: 0;
					vertical-align: top;
					align: center;
					text-align: center;}

					table.border tr td
					{border: 1px solid gray;}

					.bordered
					{border: solid 1pt #000000;
					padding-top:4pt;
					padding-bottom:4pt;
					font-family: Arial;
					font-size: 9pt;}

					.border_vertical
					{border-right: 1px solid black;
					border-left: 1px solid black;}

					.underlined
					{border-bottom: solid 0.8pt #000000;}

					p.NumberDate
					{font-weight: bold;}

					.graph
					{font-family: Arial;
					font-size: 8pt;}

					td
					{font-family:Arial;}

					div.title, tr.title td
					{font-weight:bold;}

					td.bordered
					{border: solid 1px windowtext;}

					td.graphMain
					{vertical-align:top;}

					td.value.graphMain
					{vertical-align:bottom;}

					.descr
					{font-size: 8pt;
					text-align: center;}

					.indent
					{text-indent: 1.5em;}

					.graphMain
					{font-family: Arial;
					font-size: 9pt;
					font-weight: bold;}

					.value
					{font-style: italic;
					font-family: Arial;
					font-size: 9pt;
					border-bottom: solid 1px black;}		

					.graphLittle
					{font-family: Arial;
					font-size: 7pt;}
				</style>
			</head>
			<body>
				<xsl:choose>
					<!-- Сертификат о происхождении товаров формы СТ-1 -->
					<xsl:when test="sef:FormName='СТ-1'">
						<div class="page">
							<table border="1" cellpadding="3" cellspacing="0" width="100%">
								<tbody>
									<tr>
										<td class="graph" style="width:80mm;" valign="top">
											<span class="graphNo">1 </span>
											<span class="graph">Грузоотправитель/экспортер (наименование и адрес)</span>
											<br/>
											<xsl:apply-templates select="sef:Sender"/>
										</td>
										<td class="graph" style="width:100mm;" valign="top">
											<span class="graphNo">4 </span>
											<span class="graph">№ </span>
											<!--xsl:value-of select="sef:ReferenceNo"/-->
											<xsl:value-of select="sef:SertifNumber"/>
											<h3>Сертификат о происхождении товара</h3>
											<xsl:text>Форма СТ-1</xsl:text>
										</td>
									</tr>
									<tr>
										<td class="graph" style="width:80mm;" valign="top">
											<span class="graphNo">2 </span>
											<span class="graph">Грузополучатель/импортер (наименование и адрес)</span>
											<br/>
											<xsl:apply-templates select="sef:Recipient"/>
										</td>
										<td>
											<table>
												<tbody>
													<tr>
														<td class="graph" style="width:50mm;">
															<xsl:text>Выдан в</xsl:text>
														</td>
														<td align="center" class="graph" style="width:50mm;border-bottom:solid 0.8pt #000000;">
															<xsl:value-of select="sef:IssueCountry"/>
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph" style="width:50mm;">
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
														<td align="center" class="graphLittle" style="width:50mm;">
															<xsl:text>(наименование страны)</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph" style="width:50mm;">
															<xsl:text>Для предоставления в</xsl:text>
														</td>
														<td align="center" class="graph" style="width:50mm;border-bottom:solid 0.8pt #000000;">
															<xsl:value-of select="sef:ForCountry"/>
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph" style="width:50mm;">
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
														<td align="center" class="graphLittle" style="width:50mm;">
															<xsl:text>(наименование страны)</xsl:text>
														</td>
													</tr>
												</tbody>
											</table>
										</td>
									</tr>
									<tr>
										<td class="graph" style="width:80mm;" valign="top">
											<span class="graphNo">3 </span>
											<span class="graph">Средства транспорта и маршрут следования (насколько это известно)</span>
											<br/>
											<xsl:for-each select="sef:Transport">
												<xsl:value-of select="."/>
												<xsl:text> </xsl:text>
											</xsl:for-each>
										</td>
										<td class="graph" style="width:100mm;" valign="top">
											<span class="graphNo">5 </span>
											<span class="graph">Для служебных отметок</span>
											<br/>
											<xsl:for-each select="sef:SupportInfo">
												<xsl:value-of select="."/>
												<xsl:text> </xsl:text>
											</xsl:for-each>
											<!--xsl:if test="sst:Contract">
												<br/>Контракт
												<xsl:for-each select="sst:Contract">
													<xsl:if test="cat_ru:PrDocumentNumber">№<xsl:value-of select="cat_ru:PrDocumentNumber"/>
														<xsl:text> </xsl:text>
													</xsl:if>
													<xsl:if test="cat_ru:PrDocumentDate">
														<xsl:text>от  </xsl:text>
														<xsl:call-template name="russian_date">
															<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
														</xsl:call-template>
													</xsl:if>
													<br/>
												</xsl:for-each>
											</xsl:if-->
										</td>
									</tr>
								</tbody>
							</table>
							<table border="1" cellpadding="3" cellspacing="0" width="100%">
								<tbody>
									<tr>
										<td align="center" class="graph" style="width:10mm;" valign="middle">
											<span class="graphNo">6 </span>
											<span class="graph">№</span>
										</td>
										<td align="center" class="graph" style="width:30mm;" valign="middle">
											<span class="graphNo">7 </span>
											<span class="graph">Количество мест и вид упаковки</span>
										</td>
										<td align="center" class="graph" style="width:70mm;" valign="middle">
											<span class="graphNo">8 </span>
											<span class="graph">Описание товара</span>
										</td>
										<td align="center" class="graph" style="width:10mm;" valign="middle">
											<span class="graphNo">9 </span>
											<span class="graph">Критерий проис- хождения</span>
										</td>
										<td align="center" class="graph" style="width:30mm;" valign="middle">
											<span class="graphNo">10 </span>
											<span class="graph">Количество товара</span>
										</td>
										<td align="center" class="graph" style="width:30mm;" valign="middle">
											<span class="graphNo">11 </span>
											<span class="graph">Номер и дата счета фактуры</span>
										</td>
									</tr>
									<xsl:for-each select="sef:ItemList">
										<tr>
											<td align="center" class="graph" style="width:10mm;">
												<xsl:value-of select="sef:ItemOrder"/>
												<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
											</td>
											<td class="graph" style="width:30mm;">
												<xsl:value-of select="sef:PackageInfo"/>
												<br/>
												<xsl:value-of select="sef:GoodsPlacesQuantity"/>
											</td>
											<td class="graph" style="width:70mm;">
												<xsl:for-each select="sef:Description">
													<xsl:value-of select="."/>
												</xsl:for-each>
											</td>
											<td align="center" class="graph" style="width:10mm;">
												<xsl:value-of select="sef:OriginCriteria"/>
												<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
											</td>
											<td align="center" class="graph" style="width:30mm;">
												<xsl:if test="(sef:GoodsQuantity and sef:MeasureUnitQualifierCode)">
													<xsl:value-of select="sef:GoodsQuantity"/> <xsl:value-of select="sef:MeasureUnitQualifierCode"/>
												</xsl:if>
												<xsl:if test="(sef:SupplementaryGoodsQuantity and sef:SupplementaryMeasureUnitQualifierCode)">,<br/>
													<xsl:value-of select="sef:SupplementaryGoodsQuantity"/> <xsl:value-of select="sef:SupplementaryMeasureUnitQualifierCode"/>
												</xsl:if>
											</td>
											<td align="center" class="graph" style="width:30mm;">
												<xsl:for-each select="sef:Invoice">
													<xsl:if test="position()!=1">, </xsl:if>
													<xsl:if test="cat_ru:PrDocumentNumber">
														<xsl:value-of select="cat_ru:PrDocumentNumber"/>
													</xsl:if>
													<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
													<xsl:if test="cat_ru:PrDocumentDate">
														<xsl:call-template name="russian_date">
															<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
														</xsl:call-template>
													</xsl:if>
												</xsl:for-each>
											</td>
										</tr>
									</xsl:for-each>
								</tbody>
							</table>
							<table border="1" cellpadding="3" cellspacing="0" width="100%">
								<tbody>
									<tr>
										<td class="graph" style="width:100mm;" valign="top">
											<span class="graphNo">12 </span>
											<span class="graph">Удостоверение</span>
											<br/>
											<xsl:text>Настоящим удостоверяется, что декларация заявителя соответствует действительности</xsl:text>
											<table border="0" cellpadding="3" cellspacing="0" width="100%">
												<tbody>
													<tr>
														<td align="center" class="graph" colspan="3" style="width:100mm;">
															<xsl:value-of select="sef:IssueOrganization/cat_ru:OrganizationName"/><xsl:if test="sef:IssueOrganization/cat_ru:ShortName"> (<xsl:value-of select="sef:IssueOrganization/cat_ru:ShortName"/>)</xsl:if>
															<br/>
															<xsl:if test="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:CountryCode">
																<xsl:value-of select="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:CountryCode"/>, 
															</xsl:if>
															<xsl:if test="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:CounryName">
																<xsl:value-of select="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:CounryName"/>, 
															</xsl:if>
															<xsl:if test="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:PostalCode">
																<xsl:value-of select="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:PostalCode"/>, 
															</xsl:if>
															<xsl:if test="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:Region">
																<xsl:value-of select="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:Region"/>, 
															</xsl:if>
															<xsl:if test="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:City">
																<xsl:value-of select="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:City"/>, 
															</xsl:if>
															<xsl:if test="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:StreetHouse">
																<xsl:value-of select="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:StreetHouse"/>
															</xsl:if>
														</td>
													</tr>
													<tr>
														<td class="graph" colspan="3" style="width:100mm;">
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph" colspan="3" style="width:100mm;">
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph" colspan="2" style="width:50mm;">
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
														<td class="graph" style="width:50mm;">
															<xsl:value-of select="sef:IssueOrganization/cat_ru:OrganizationName"/>
														</td>
													</tr>
													<tr>
														<td class="graph" colspan="3" style="width:100mm;">
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph" colspan="3" style="width:100mm;">
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph" style="width:25mm;">
															<!--xsl:value-of select="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:City"/-->
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
														<td align="center" class="graph" style="width:25mm;">
															<xsl:call-template name="russian_date">
																<xsl:with-param name="dateIn" select="sef:IssueDate"/>
															</xsl:call-template>
														</td>
														<td class="graph" style="width:50mm;">
															<xsl:value-of select="sef:IssueOrganization/catSert_ru:FactAddress/RUScat_ru:AddressText"/>
														</td>
													</tr>
													<tr>
														<td class="graph" style="width:25mm;border-top: 2px dotted #000000;">
															<xsl:text>Подпись</xsl:text>
														</td>
														<td align="center" class="graph" style="width:25mm;border-top: 2px dotted #000000;">
															<xsl:text>Дата</xsl:text>
														</td>
														<td class="graph" style="width:50mm;border-top: 2px dotted #000000;">
															<xsl:text>Место подписи</xsl:text>
														</td>
													</tr>
													<!--xsl:if test="sst:AnnuledSertifForm">
														<tr>
															<td colspan="3">Сведения об аннулированном сертификате: 
																<xsl:if test="sst:AnnuledSertifForm/cat_ru:PrDocumentNumber">№ <xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
																	<xsl:value-of select="sst:AnnuledSertifForm/cat_ru:PrDocumentNumber"/>
																	<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
																</xsl:if>
																<xsl:if test="sst:AnnuledSertifForm/cat_ru:PrDocumentDate">от<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
																	<xsl:call-template name="russian_date">
																		<xsl:with-param name="dateIn" select="sst:AnnuledSertifForm/cat_ru:PrDocumentDate"/>
																	</xsl:call-template>
																</xsl:if>
															</td>
															<td>
																<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
															</td>
														</tr>
													</xsl:if-->
												</tbody>
											</table>
										</td>
										<td class="graph" style="width:80mm;" valign="top">
											<span class="graphNo">13 </span>
											<span class="graph">Декларация заявителя</span>
											<br/>
											<xsl:text>Нижеподписавшийся заявляет, что вышеприведенные сведения соответствуют действительности; что все товары полностью произведены или подвергнуты достаточной переработке в</xsl:text>
											<table border="0" cellpadding="3" cellspacing="0" width="100%">
												<tbody>
													<tr>
														<td align="center" class="graph" colspan="3" style="width:80mm;border-bottom:solid 0.8pt #000000;">
															<xsl:value-of select="sef:OriginCountry"/>
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
													</tr>
													<tr>
														<td align="center" class="graphLittle" colspan="3" style="width:80mm;">
															<xsl:text>(наименование страны)</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph" colspan="3" style="width:80mm;">
															<xsl:text>и что все они отвечают требованиям происхождения, установленным в отношении таких товаров</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph" colspan="2" style="width:40mm;">
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
														<td class="graph" style="width:40mm;">
															<!--xsl:value-of select="sst:AppDeclaration/sst:FIO"/-->
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph" colspan="3" style="width:80mm;">
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph" style="width:20mm;">
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
														<td align="center" class="graph" style="width:20mm;">
															<!--xsl:call-template name="russian_date">
																<xsl:with-param name="dateIn" select="sst:AppDeclaration/sst:DateInf"/>
															</xsl:call-template-->
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
														<td class="graph" style="width:40mm;">
															<!--xsl:value-of select="sst:AppDeclaration/sst:SignPlace"/-->
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph" style="width:20mm;border-top: 2px dotted #000000;">
															<xsl:text>Подпись</xsl:text>
														</td>
														<td align="center" class="graph" style="width:20mm;border-top: 2px dotted #000000;">
															<xsl:text>Дата</xsl:text>
														</td>
														<td class="graph" style="width:40mm;border-top: 2px dotted #000000;">
															<xsl:text>Место подписи</xsl:text>
														</td>
													</tr>
												</tbody>
											</table>
										</td>
									</tr>
								</tbody>
							</table>
						</div>
					</xsl:when>
					<!-- Сертификат о происхождении товаров формы СТ-2 -->
					<xsl:when test="sef:FormName='СТ-2'">
						<div class="page">
							<table border="1" cellpadding="3" cellspacing="0" width="100%">
								<tbody>
									<tr>
										<td class="graph" style="width:80mm;" valign="top">
											<span class="graphNo">1 </span>
											<span class="graph">Грузоотправитель/экспортер (наименование и адрес)</span>
											<br/>
											<xsl:apply-templates select="sef:Sender"/>
										</td>
										<td align="center" class="graph" style="width:100mm;" valign="top">
											<span class="graphNo">4 </span>
											<span class="graph">№ </span>
											<!--xsl:value-of select="sef:ReferenceNo"/-->
											<xsl:value-of select="sef:SertifNumber"/>
											<h4>Сертификат о происхождении товара</h4>
											<xsl:text>Форма СТ-2</xsl:text>
										</td>
									</tr>
									<tr>
										<td class="graph" style="width:80mm;" valign="top">
											<span class="graphNo">2 </span>
											<span class="graph">Грузополучатель/импортер (наименование и адрес)</span>
											<br/>
											<xsl:apply-templates select="sef:Recipient"/>
										</td>
										<td>
											<table>
												<tbody>
													<tr>
														<td class="graph" style="width:50mm;">
															<xsl:text>Выдан в</xsl:text>
														</td>
														<td align="center" class="graph" style="width:50mm;border-bottom:solid 0.8pt #000000;">
															<xsl:value-of select="sef:IssueCountry"/>
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph" style="width:50mm;">
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
														<td align="center" class="graphLittle" style="width:50mm;">
															<xsl:text>(наименование страны)</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph" style="width:50mm;">
															<xsl:text>Для предоставления в</xsl:text>
														</td>
														<td align="center" class="graph" style="width:50mm;border-bottom:solid 0.8pt #000000;">
															<xsl:value-of select="sef:ForCountry"/>
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph" style="width:50mm;">
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
														<td align="center" class="graphLittle" style="width:50mm;">
															<xsl:text>(наименование страны)</xsl:text>
														</td>
													</tr>
												</tbody>
											</table>
										</td>
									</tr>
									<tr>
										<td class="graph" style="width:80mm;" valign="top">
											<span class="graphNo">3 </span>
											<span class="graph">Средства транспорта и маршрут следования (насколько это известно)</span>
											<br/>
											<xsl:for-each select="sef:Transport">
												<xsl:value-of select="."/>
												<xsl:text> </xsl:text>
											</xsl:for-each>
										</td>
										<td class="graph" style="width:100mm;" valign="top">
											<span class="graphNo">5 </span>
											<span class="graph">Для служебных отметок</span>
											<br/>
											<xsl:for-each select="sef:SupportInfo">
												<xsl:value-of select="."/>
												<xsl:text> </xsl:text>
											</xsl:for-each>
											<!--xsl:if test="sst2:Contract">
												<br/>Контракт
												<xsl:for-each select="sst2:Contract">
													<xsl:if test="cat_ru:PrDocumentNumber">№<xsl:value-of select="cat_ru:PrDocumentNumber"/>
														<xsl:text> </xsl:text>
													</xsl:if>
													<xsl:if test="cat_ru:PrDocumentDate">
														<xsl:text>от  </xsl:text>
														<xsl:call-template name="russian_date">
															<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
														</xsl:call-template>
													</xsl:if>
													<br/>
												</xsl:for-each>
											</xsl:if-->
										</td>
									</tr>
								</tbody>
							</table>
							<table border="1" cellpadding="3" cellspacing="0" width="100%">
								<tbody>
									<tr>
										<td align="center" class="graph" style="width:10mm;" valign="middle">
											<span class="graphNo">6 </span>
											<span class="graph">№</span>
										</td>
										<td align="center" class="graph" style="width:30mm;" valign="middle">
											<span class="graphNo">7 </span>
											<span class="graph">Количество мест и вид упаковки</span>
										</td>
										<td align="center" class="graph" style="width:70mm;" valign="middle">
											<span class="graphNo">8 </span>
											<span class="graph">Описание товара</span>
										</td>
										<td align="center" class="graph" style="width:10mm;" valign="middle">
											<span class="graphNo">9 </span>
											<span class="graph">Критерий проис- хождения</span>
										</td>
										<td align="center" class="graph" style="width:30mm;" valign="middle">
											<span class="graphNo">10 </span>
											<span class="graph">Количество товара</span>
										</td>
										<td align="center" class="graph" style="width:30mm;" valign="middle">
											<span class="graphNo">11 </span>
											<span class="graph">Номер и дата счета фактуры</span>
										</td>
									</tr>
									<xsl:for-each select="sef:ItemList">
										<tr>
											<td align="center" class="graph" style="width:10mm;">
												<xsl:value-of select="sef:ItemOrder"/>
												<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
											</td>
											<td class="graph" style="width:30mm;">
												<xsl:value-of select="sef:PackageInfo"/>
												<br/>
												<xsl:value-of select="sef:GoodsPlacesQuantity"/>
											</td>
											<td class="graph" style="width:70mm;">
												<xsl:for-each select="sef:Description">
													<xsl:value-of select="."/>
												</xsl:for-each>
											</td>
											<td align="center" class="graph" style="width:10mm;">
												<xsl:value-of select="sef:OriginCriteria"/>
												<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
											</td>
											<td align="center" class="graph" style="width:30mm;">
												<xsl:if test="(sef:GoodsQuantity and sef:MeasureUnitQualifierCode)">
													<xsl:value-of select="sef:GoodsQuantity"/> <xsl:value-of select="sef:MeasureUnitQualifierCode"/>
												</xsl:if>
												<xsl:if test="(sef:SupplementaryGoodsQuantity and sef:SupplementaryMeasureUnitQualifierCode)">,<br/>
													<xsl:value-of select="sef:SupplementaryGoodsQuantity"/> <xsl:value-of select="sef:SupplementaryMeasureUnitQualifierCode"/>
												</xsl:if>
											</td>
											<td align="center" class="graph" style="width:30mm;">
												<xsl:for-each select="sef:Invoice">
													<xsl:if test="position()!=1">, </xsl:if>
													<xsl:if test="cat_ru:PrDocumentNumber">
														<xsl:value-of select="cat_ru:PrDocumentNumber"/>
													</xsl:if>
													<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
													<xsl:if test="cat_ru:PrDocumentDate">
														<xsl:call-template name="russian_date">
															<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
														</xsl:call-template>
													</xsl:if>
												</xsl:for-each>
											</td>
										</tr>
									</xsl:for-each>
								</tbody>
							</table>
							<table border="1" cellpadding="3" cellspacing="0" width="100%">
								<tbody>
									<tr>
										<td class="graph" style="width:100mm;" valign="top">
											<span class="graphNo">12 </span>
											<span class="graph">Удостоверение</span>
											<br/>
											<xsl:text>Настоящим удостоверяется, что декларация заявителя соответствует действительности</xsl:text>
											<table border="0" cellpadding="3" cellspacing="0" width="100%">
												<tbody>
													<tr>
														<td align="center" class="graph" colspan="3" style="width:100mm;">
															<xsl:value-of select="sef:IssueOrganization/cat_ru:OrganizationName"/><xsl:if test="sef:IssueOrganization/cat_ru:ShortName"> (<xsl:value-of select="sef:IssueOrganization/cat_ru:ShortName"/>)</xsl:if>
															<br/>
															<xsl:if test="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:CountryCode">
																<xsl:value-of select="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:CountryCode"/>, 
															</xsl:if>
															<xsl:if test="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:CounryName">
																<xsl:value-of select="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:CounryName"/>, 
															</xsl:if>
															<xsl:if test="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:PostalCode">
																<xsl:value-of select="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:PostalCode"/>, 
															</xsl:if>
															<xsl:if test="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:Region">
																<xsl:value-of select="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:Region"/>, 
															</xsl:if>
															<xsl:if test="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:City">
																<xsl:value-of select="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:City"/>, 
															</xsl:if>
															<xsl:if test="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:StreetHouse">
																<xsl:value-of select="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:StreetHouse"/>
															</xsl:if>
														</td>
													</tr>
													<tr>
														<td class="graph" colspan="3" style="width:100mm;">
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph" colspan="3" style="width:100mm;">
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph" colspan="2" style="width:50mm;">
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
														<td class="graph" style="width:50mm;">
															<xsl:value-of select="sef:IssueOrganization/cat_ru:OrganizationName"/>
														</td>
													</tr>
													<tr>
														<td class="graph" colspan="3" style="width:100mm;">
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph" colspan="3" style="width:100mm;">
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph" style="width:25mm;">
															<!--xsl:value-of select="sef:IssueOrganization/catSert_ru:LegalAddress/RUScat_ru:City"/-->
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
														<td align="center" class="graph" style="width:25mm;">
															<xsl:call-template name="russian_date">
																<xsl:with-param name="dateIn" select="sef:IssueDate"/>
															</xsl:call-template>
														</td>
														<td class="graph" style="width:50mm;">
															<xsl:value-of select="sef:IssueOrganization/catSert_ru:FactAddress/RUScat_ru:AddressText"/>
														</td>
													</tr>
													<tr>
														<td class="graph" style="width:25mm;border-top: 2px dotted #000000;">
															<xsl:text>Подпись</xsl:text>
														</td>
														<td align="center" class="graph" style="width:25mm;border-top: 2px dotted #000000;">
															<xsl:text>Дата</xsl:text>
														</td>
														<td class="graph" style="width:50mm;border-top: 2px dotted #000000;">
															<xsl:text>Место подписи</xsl:text>
														</td>
													</tr>
													<!--xsl:if test="sst2:AnnuledSertifForm">
														<tr>
															<td colspan="3">Сведения об аннулированном сертификате: 
																<xsl:if test="sst2:AnnuledSertifForm/cat_ru:PrDocumentNumber">№ <xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
																	<xsl:value-of select="sst2:AnnuledSertifForm/cat_ru:PrDocumentNumber"/>
																	<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
																</xsl:if>
																<xsl:if test="sst2:AnnuledSertifForm/cat_ru:PrDocumentDate">от<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
																	<xsl:call-template name="russian_date">
																		<xsl:with-param name="dateIn" select="sst2:AnnuledSertifForm/cat_ru:PrDocumentDate"/>
																	</xsl:call-template>
																</xsl:if>
															</td>
															<td>
																<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
															</td>
														</tr>
													</xsl:if-->
												</tbody>
											</table>
										</td>
										<td class="graph" style="width:80mm;" valign="top">
											<span class="graphNo">13 </span>
											<span class="graph">Декларация заявителя</span>
											<br/>
											<xsl:text>Нижеподписавшийся заявляет, что вышеприведенные сведения соответствуют действительности; что все товары полностью произведены или подвергнуты достаточной переработке в</xsl:text>
											<table border="0" cellpadding="3" cellspacing="0" width="100%">
												<tbody>
													<tr>
														<td align="center" class="graph" colspan="3" style="width:80mm;border-bottom:solid 0.8pt #000000;">
															<xsl:value-of select="sef:OriginCountry"/>
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
													</tr>
													<tr>
														<td align="center" class="graphLittle" colspan="3" style="width:80mm;">
															<xsl:text>(наименование страны)</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph" colspan="3" style="width:80mm;">
															<xsl:text>и что все они отвечают требованиям происхождения, установленным в отношении таких товаров</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph" colspan="2" style="width:40mm;">
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
														<td class="graph" style="width:40mm;">
															<!--xsl:value-of select="sst2:AppDeclaration/sst2:FIO"/-->
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph" colspan="3" style="width:80mm;">
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph" style="width:20mm;">
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
														<td align="center" class="graph" style="width:20mm;">
															<!--xsl:call-template name="russian_date">
																<xsl:with-param name="dateIn" select="sst2:AppDeclaration/sst2:DateInf"/>
															</xsl:call-template-->
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
														<td class="graph" style="width:40mm;">
															<!--xsl:value-of select="sst2:AppDeclaration/sst2:SignPlace"/-->
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph" style="width:20mm;border-top: 2px dotted #000000;">
															<xsl:text>Подпись</xsl:text>
														</td>
														<td align="center" class="graph" style="width:20mm;border-top: 2px dotted #000000;">
															<xsl:text>Дата</xsl:text>
														</td>
														<td class="graph" style="width:40mm;border-top: 2px dotted #000000;">
															<xsl:text>Место подписи</xsl:text>
														</td>
													</tr>
												</tbody>
											</table>
										</td>
									</tr>
								</tbody>
							</table>
						</div>
					</xsl:when>
					<!-- Сертификат о происхождении товаров формы СТ-3 -->
					<xsl:when test="sef:FormName='СТ-3'">
						<div class="page1">
							<table width="100%" class="graph">
								<tbody>
									<tr>
										<td width="14%"/>
										<td width="12%"/>
										<td width="9%"/>
										<td width="15%"/>
										<td width="4%"/>
										<td width="7%"/>
										<td width="12%"/>
										<td width="12%"/>
										<td width="15%"/>
									</tr>
									<tr>
										<td colspan="4"/>
										<td colspan="5"/>
									</tr>
									<tr>
										<td colspan="4" class="graph bordered" width="50%" valign="middle">
											<span class="graphNo">1. </span>
											<span class="graph">Экспортер (наименование компании, адрес и страна)</span>
											<br/>
											<br/>
										</td>
										<td colspan="5" align="left" class="bordered" width="50%" valign="top">
											<span class="graphNo">4. </span>
											<span class="graph">№ </span>
											<!--xsl:choose>
												<xsl:when test="sst3:RegNumber"-->
													<span class="underlined value">
														<!--xsl:value-of select="sef:ReferenceNo"/-->
														<xsl:value-of select="sef:SertifNumber"/>
													</span>
												<!--/xsl:when>
												<xsl:otherwise>
													<xsl:text>_______</xsl:text>
												</xsl:otherwise>
											</xsl:choose-->
											<br/>
											<br/>
										</td>
									</tr>
									<tr>
										<td colspan="4" class="bordered value">
											<br/>
											<xsl:apply-templates select="sef:Sender"/>
											<br/>
										</td>
										<td colspan="5" class="border_vertical" valign="top" align="center">
											<br/>
											<xsl:text>EAEU-IRAN FTA</xsl:text>
											<br/>
											<br/>
											<xsl:text>Сертификат о происхождении товара</xsl:text>
											<br/>
											<br/>
											<xsl:text>формы СТ-3</xsl:text>
										</td>
									</tr>
									<tr>
										<td colspan="4" class="bordered" valign="top">
											<span class="graphNo">2 </span>
											<span class="graph">Импортер (наименование компании, адрес и страна)</span>
											<br/>
											<br/>
											<i>
												<xsl:apply-templates select="sef:Recipient"/>
												<br/>
											</i>
										</td>
										<td class="border_vertical" colspan="5" valign="top">
											<table>
												<tbody>
													<tr>
														<td class="graph" width="20%">
															<xsl:text>Выдан в</xsl:text>
														</td>
														<td align="center" width="30%" valign="bottom" class="value underlined">
															<xsl:value-of select="sef:IssueCountry"/>
														</td>
													</tr>
													<tr>
														<td class="graph">
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
														<td align="center" class="graphLittle">
															<xsl:text>(страна)</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph">
															<xsl:text>Для предоставления в</xsl:text>
														</td>
														<td align="center" valign="bottom" class="value underlined">
															<xsl:value-of select="sef:ForCountry"/>
														</td>
													</tr>
													<tr>
														<td class="graph">
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
														<td align="center" class="graphLittle">
															<xsl:text>(наименование страны)</xsl:text>
														</td>
													</tr>
													<tr>
														<td colspan="2">
															<br/>
														</td>
													</tr>
												</tbody>
											</table>
										</td>
									</tr>
									<tr>
										<td colspan="4" class="graph bordered" valign="top">
											<span class="graphNo">3. </span>
											<span class="graph">Средства транспорта и маршрут следования (насколько это известно)</span>
											<br/>
											<br/>
											<span class="value">
												<xsl:for-each select="sef:Transport">
													<xsl:apply-templates select="."/>
													<xsl:if test="position()!=last()">
														<xsl:text>;</xsl:text>
													</xsl:if>
													<br/>
													<xsl:text> </xsl:text>
												</xsl:for-each>
											</span>
											<xsl:if test="not(sef:Transport)">
												<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
												<br/>
												<br/>
											</xsl:if>
										</td>
										<td colspan="5" class="graph bordered" valign="top">
											<span class="graphNo">5. </span>
											<span class="graph">Для служебных отметок</span>
											<br/>
											<br/>
											<span class="value">
												<xsl:for-each select="sef:SupportInfo">
													<xsl:value-of select="."/>
													<xsl:text> </xsl:text>
												</xsl:for-each>
												<!--xsl:choose>
													<xsl:when test="sst3:SertificatKindInfo/sst3:SertificatKind='1' or sst3:SertificatKindInfo/sst3:SertificatKind='2'">
														<xsl:choose>
															<xsl:when test="sst3:SertificatKindInfo/sst3:SertificatKind='1'">
																<xsl:text>DUPLICATE OF THE CERTIFICATE OF ORIGIN NUMBER </xsl:text>
															</xsl:when>
														</xsl:choose>
														<xsl:choose>
															<xsl:when test="sst3:SertificatKindInfo/sst3:SertificatKind='2'">
																<xsl:text>ISSUED IN SUBSTITUTION FOR THE CERTIFICATE OF ORIGIN NUMBER </xsl:text>
															</xsl:when>
														</xsl:choose>
														<xsl:choose>
															<xsl:when test="sst3:SertificatKindInfo/sst3:Number">
																<span class="value underlined">
																	<xsl:value-of select="sst3:SertificatKindInfo/sst3:Number"/>
																</span>
															</xsl:when>
															<xsl:otherwise>
																<xsl:text>____ </xsl:text>
															</xsl:otherwise>
														</xsl:choose>
														<xsl:text> DATE </xsl:text>
														<xsl:choose>
															<xsl:when test="sst3:SertificatKindInfo/sst3:Date">
																<span class="value underlined">
																	<xsl:call-template name="russian_date">
																		<xsl:with-param select="sst3:SertificatKindInfo/sst3:Date" name="dateIn"/>
																	</xsl:call-template>
																</span>
															</xsl:when>
															<xsl:otherwise>
																<xsl:text>____ </xsl:text>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:when>
													<xsl:when test="sst3:SertificatKindInfo/sst3:SertificatKind='3'">
														<xsl:text>ISSUED RETRO ACTIVELY</xsl:text>
													</xsl:when>
												</xsl:choose-->
											</span>
										</td>
									</tr>
									<tr>
										<td align="center" class="graph bordered" valign="top">
											<span class="graphNo">6. </span>
											<span class="graph">
												<xsl:text>Номер наименования</xsl:text>
											</span>
										</td>
										<td colspan="2" align="center" class="graph bordered" valign="top">
											<span class="graphNo">7. </span>
											<span class="graph">Количество и вид упаковки</span>
										</td>
										<td colspan="2" align="center" class="graph bordered" valign="top">
											<span class="graphNo">8. </span>
											<span class="graph">Описание товара</span>
										</td>
										<td colspan="2" align="center" class="graph bordered" valign="top">
											<span class="graphNo">9. </span>
											<span class="graph">Критерий происхождения</span>
										</td>
										<td align="center" class="graph bordered" valign="top">
											<span class="graphNo">10. </span>
											<span class="graph">Количество товара</span>
										</td>
										<td align="center" class="graph bordered" valign="top">
											<span class="graphNo">11. </span>
											<span class="graph">Номер и дата счета фактуры</span>
										</td>
									</tr>
									<xsl:for-each select="sef:ItemList">
										<tr>
											<td align="center" class="graph bordered">
												<xsl:value-of select="sef:ItemOrder"/>
												<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
											</td>
											<td colspan="2" class="graph bordered">
												<xsl:value-of select="sef:PackageInfo"/>
												<br/>
												<xsl:value-of select="sef:GoodsPlacesQuantity"/>
											</td>
											<td colspan="2" class="graph bordered">
												<xsl:for-each select="sef:Description">
													<xsl:value-of select="."/>
												</xsl:for-each>
											</td>
											<td colspan="2" align="center" class="graph  bordered">
												<xsl:value-of select="sef:OriginCriteria"/>
												<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
											</td>
											<td align="center" class="graph bordered">
												<xsl:if test="(sef:GoodsQuantity and sef:MeasureUnitQualifierCode)">
													<xsl:value-of select="sef:GoodsQuantity"/> <xsl:value-of select="sef:MeasureUnitQualifierCode"/>
												</xsl:if>
												<xsl:if test="(sef:SupplementaryGoodsQuantity and sef:SupplementaryMeasureUnitQualifierCode)">,<br/>
													<xsl:value-of select="sef:SupplementaryGoodsQuantity"/> <xsl:value-of select="sef:SupplementaryMeasureUnitQualifierCode"/>
												</xsl:if>
											</td>
											<td align="center" class="graph bordered">
												<xsl:for-each select="sef:Invoice">
													<xsl:if test="position()!=1">, </xsl:if>
													<xsl:if test="cat_ru:PrDocumentNumber">
														<xsl:value-of select="cat_ru:PrDocumentNumber"/>
													</xsl:if>
													<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
													<xsl:if test="cat_ru:PrDocumentDate">
														<xsl:call-template name="russian_date">
															<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
														</xsl:call-template>
													</xsl:if>
												</xsl:for-each>
											</td>
										</tr>
									</xsl:for-each>
									<tr>
										<td colspan="4" class="border_vertical graph" valign="top">
											<span class="graphNo">12. </span>
											<span class="graph">Удостоверение</span>
											<br/>
											<br/>
											<xsl:text>Настоящим удостоверяется, на основании выполненной проверки, что декларация заявителя соответствует действительности</xsl:text>
											<br/>
											<br/>
											<br/>
											<xsl:value-of select="sef:IssueOrganization/cat_ru:OrganizationName"/><xsl:if test="sef:IssueOrganization/cat_ru:ShortName"> (<xsl:value-of select="sef:IssueOrganization/cat_ru:ShortName"/>)</xsl:if>
											<br/>
											<xsl:for-each select="sef:IssueOrganization">
												<xsl:apply-templates select="catSert_ru:FactAddress"/>
											</xsl:for-each>
										</td>
										<td colspan="5" class="border_vertical graph" valign="top">
											<span class="graphNo">13. </span>
											<span class="graph">Декларация заявителя</span>
											<br/>
											<br/>
											<xsl:text>Нижеподписавшийся заявляет, что вышеприведенные сведения соответствуют действительности, что все товары полностью произведены в</xsl:text>
											<table>
												<tbody>
													<tr>
														<td colspan="2">
															<br/>
														</td>
													</tr>
													<tr>
														<td/>
														<td align="center" class="value underlined" colspan="2">
															<xsl:value-of select="sef:OriginCountry"/>
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
													</tr>
													<tr>
														<td/>
														<td align="center" class="graphLittle" colspan="2">
															<xsl:text>(наименование страны)</xsl:text>
														</td>
													</tr>
													<tr>
														<td class="graph" colspan="3">
															<br/>
															<br/>
															<xsl:text>И что они соответствуют правилам происхождения, предусмотренным в Главе 6 (Правила происхождения) EAEU-IRAN FTA </xsl:text>
														</td>
													</tr>
												</tbody>
											</table>
										</td>
									</tr>
									<tr>
										<td class="border_vertical graph" colspan="4">
											<br/>
											<br/>
											<!--xsl:value-of select="sst3:SertifInf/sst3:FIO"/-->
											<br/>
											<br/>
										</td>
										<td class="border_vertical graph" colspan="5">
											<br/>
											<br/>
											<!--xsl:value-of select="sst3:AppDeclaration/sst3:FIO"/-->
											<br/>
											<br/>
										</td>
									</tr>
									<tr valign="bottom">
										<td style="border-left: 1px solid black;" class="value underlined">
											<xsl:value-of select="sef:IssueOrganization/catSert_ru:FactAddress/RUScat_ru:AddressText"/>
										</td>
										<td align="center" class="value underlined">
											<xsl:call-template name="russian_date">
												<xsl:with-param name="dateIn" select="sef:IssueDate"/>
											</xsl:call-template>
										</td>
										<td class="value underlined" style="border-right:solid 1px black;" colspan="2"/>
										<td class="value underlined" colspan="2">
											<!--xsl:value-of select="sst3:AppDeclaration/sst3:SignPlace"/-->
											<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
										</td>
										<td align="center" class="value underlined">
											<!--xsl:call-template name="russian_date">
												<xsl:with-param name="dateIn" select="sst3:AppDeclaration/sst3:DateInf"/>
											</xsl:call-template-->
											<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
										</td>
										<td colspan="2" style="border-right: 1px solid black;" class="value underlined"/>
									</tr>
									<tr>
										<td style="border-left: 1px solid black;" class="graph underlined">
											<xsl:text>Место</xsl:text>
											<br/>
											<br/>
										</td>
										<td align="center" class="graph underlined">
											<xsl:text>Дата</xsl:text>
											<br/>
											<br/>
										</td>
										<td class="graph underlined">
											<xsl:text>Подпись</xsl:text>
											<br/>
											<br/>
										</td>
										<td style="border-right:solid 1px black;" align="center" class="graph underlined">
											<xsl:text>Печать</xsl:text>
											<br/>
											<br/>
										</td>
										<td colspan="2" class="graph underlined">
											<xsl:text>Место</xsl:text>
											<br/>
											<br/>
										</td>
										<td align="center" class="graph underlined">
											<xsl:text>Дата</xsl:text>
											<br/>
											<br/>
										</td>
										<td class="graph underlined">
											<xsl:text>Подпись</xsl:text>
											<br/>
											<br/>
										</td>
										<td align="center" style="border-right: 1px solid black;" class="graph underlined">
											<xsl:text>Печать</xsl:text>
											<br/>
											<br/>
										</td>
									</tr>
								</tbody>
							</table>
						</div>
					</xsl:when>
					<!-- Сертификат о происхождении товаров формы EAV -->
					<xsl:when test="sef:FormName='EAV'">
						<div class="page2">
							<table>
								<tbody>
									<tr>
										<th>Сертификат<br/>о происхождении товара</th>
									</tr>
								</tbody>
							</table>
							<br/>
							<table>
								<tbody>
									<tr>
										<td class="bordered" width="50%" colspan="3" valign="top">
											<xsl:text>1. Экспортер (наименование компании, адрес и страна)</xsl:text>
											<br/>
											<xsl:apply-templates select="sef:Sender"/>
										</td>
										<td class="bordered" width="50%" colspan="3" rowspan="2" valign="top">
											<table>
												<tbody>
													<tr>
														<td style="font-family: Arial; font-size: 9pt;">
															<xsl:text>4. No </xsl:text>
															<span class="value">&#160;
																<!--xsl:value-of select="sef:ReferenceNo"/-->
																<xsl:value-of select="sef:SertifNumber"/>&#160;
															</span>
															<br/>
															<br/>
														</td>
													</tr>
													<tr align="center">
														<td style="font-family: Arial; font-size: 9pt;"><b>EAEU-VN FTA<br/><br/>Сертификат о происхождении товара<br/>Формы EAV</b></td>
													</tr>
													<tr>
														<td style="font-family: Arial; font-size: 9pt;">
															<br/>
															Выдан в
															<xsl:call-template name="inlinetable">
																<xsl:with-param name="data">
																	<xsl:value-of select="sef:IssueCountry"/>
																</xsl:with-param>
																<xsl:with-param name="data_align" select="'center'"/>
																<xsl:with-param name="description" select="'(страна)'"/>
															</xsl:call-template>
															Для предоставления в
															<xsl:call-template name="inlinetable">
																<xsl:with-param name="data">
																	<xsl:value-of select="sef:ForCountry"/>
																</xsl:with-param>
																<xsl:with-param name="data_align" select="'center'"/>
																<xsl:with-param name="description" select="'(страна)'"/>
															</xsl:call-template>
														</td>
													</tr>
												</tbody>
											</table>
										</td>
									</tr>
									<tr>
										<td class="bordered" colspan="3" valign="top">
											<xsl:text>2. Импортер/Грузополучатель (наименование компании, адрес и страна)</xsl:text>
											<br/>
											<xsl:apply-templates select="sef:Recipient"/>
										</td>
									</tr>
									<tr valign="top">
										<td class="bordered" colspan="3">
											3. Средства транспорта и маршрут следования (насколько это известно)<br/>
											<xsl:for-each select="sef:Transport">
												<xsl:value-of select="."/>
												<xsl:text> </xsl:text>
											</xsl:for-each>
										</td>
										<td class="bordered" colspan="3">
											5. Для служебных отметок<br/>
											<xsl:for-each select="sef:SupportInfo">
												<xsl:value-of select="."/>
												<xsl:text> </xsl:text>
											</xsl:for-each>
											<!--xsl:for-each select="seav:SpecialComments">
												<xsl:value-of select="position()"/>
												<xsl:text>) </xsl:text>
												<xsl:apply-templates select="seav:Comments"/>
												<xsl:if test="seav:SertificatKindInfo">
													<xsl:text> сведения о замене оригинала: </xsl:text>
													<xsl:variable name="certNum" select="seav:SertificatKindInfo/seav:Number"/>
													<xsl:variable name="certDate">
														<xsl:call-template name="russian_date"><xsl:with-param name="dateIn" select="seav:SertificatKindInfo/seav:Date"/></xsl:call-template>
													</xsl:variable>
													<xsl:choose>
														<xsl:when test="seav:SertificatKindInfo/seav:SertificatKind=1"> DUPLICATE OF THE CERTIFICATE  OF ORIGIN NUMBER <xsl:value-of select="$certNum"/> DATE <xsl:value-of select="$certDate"/></xsl:when>
														<xsl:when test="seav:SertificatKindInfo/seav:SertificatKind=2"> ISSUED IN SUBSTITUTION FOR THE CERTIFICATE OF ORIGIN NUMBER <xsl:value-of select="$certNum"/> DATE <xsl:value-of select="$certDate"/></xsl:when>
														<xsl:when test="seav:SertificatKindInfo/seav:SertificatKind=3"> ISSUED RETROACTIVELY</xsl:when>
													</xsl:choose>
													<xsl:if test="position()!=last()"><br/></xsl:if>
												</xsl:if>
											</xsl:for-each-->
										</td>
									</tr>
									<tr valign="top">
										<td class="bordered">6. Номер наименования</td>
										<td class="bordered">7. Количество и вид упаковки</td>
										<td class="bordered">8. Описание товара</td>
										<td class="bordered">9. Критерий происхождения</td>
										<td class="bordered">10. Количество товара</td>
										<td class="bordered">11. Номер и дата счета-фактуры</td>
									</tr>
									<xsl:for-each select="sef:ItemList">
										<tr valign="top">
											<td class="bordered">
												<xsl:value-of select="sef:ItemOrder"/>
												<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
											</td>
											<td class="bordered">
												<xsl:value-of select="sef:PackageInfo"/>
												<br/>
												<xsl:value-of select="sef:GoodsPlacesQuantity"/>
											</td>
											<td class="bordered">
												<xsl:for-each select="sef:Description">
													<xsl:value-of select="."/>
												</xsl:for-each>
											</td>
											<td class="bordered">
												<xsl:value-of select="sef:OriginCriteria"/>
												<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
											</td>
											<td class="bordered">
												<xsl:if test="(sef:GoodsQuantity and sef:MeasureUnitQualifierCode)">
													<xsl:value-of select="sef:GoodsQuantity"/> <xsl:value-of select="sef:MeasureUnitQualifierCode"/>
												</xsl:if>
												<xsl:if test="(sef:SupplementaryGoodsQuantity and sef:SupplementaryMeasureUnitQualifierCode)">,<br/>
													<xsl:value-of select="sef:SupplementaryGoodsQuantity"/> <xsl:value-of select="sef:SupplementaryMeasureUnitQualifierCode"/>
												</xsl:if>
											</td>
											<td class="bordered">
												<xsl:for-each select="sef:Invoice">
													<xsl:if test="position()!=1">, </xsl:if>
													<xsl:if test="cat_ru:PrDocumentNumber">
														<xsl:value-of select="cat_ru:PrDocumentNumber"/>
													</xsl:if>
													<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
													<xsl:if test="cat_ru:PrDocumentDate">
														<xsl:call-template name="russian_date">
															<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
														</xsl:call-template>
													</xsl:if>
												</xsl:for-each>
											</td>
										</tr>
									</xsl:for-each>
									<tr valign="top">
										<td class="bordered" colspan="3" style="border-bottom: 0;">
											12. Удостоверение
											<br/>
											<br/>
											Настоящим удостоверяется, на основании выполенной проверки, что декларация заявителя соответствует действительности
										</td>
										<td class="bordered" colspan="3" style="border-bottom: 0;">
											13. Declaration by the applicant
											<br/>
											<br/>
											Нижеподписавшийся заявляет, что вышеприведенные сведения соответствуют действительности, что все товары произведены в
											<xsl:call-template name="inlinetable">
												<xsl:with-param name="data">
													<xsl:value-of select="sef:OriginCountry"/>
												</xsl:with-param>
												<xsl:with-param name="data_align" select="'center'"/>
												<xsl:with-param name="description" select="'(страна)'"/>
											</xsl:call-template>
											и что они соответсвуют правилам происхождения, предусмотренным в Главе 4 ("Правила определения происхождения") EAEU-VN FTA
										</td>
									</tr>
									<tr>
										<td class="bordered" colspan="3" style="border-top: 0;height:100%;">
											<table>
												<tbody>
													<tr valign="bottom" class="bordered">
														<td width="30%">
															<xsl:value-of select="sef:IssueOrganization/catSert_ru:FactAddress/RUScat_ru:AddressText"/>
														</td>
														<td>
															<xsl:call-template name="russian_date">
																<xsl:with-param name="dateIn" select="sef:IssueDate"/>
															</xsl:call-template>
														</td>
														<td>
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
														<td>
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
													</tr>
													<tr class="bordered" style="height: 5mm;">
														<td style="border-top:1px dashed black;">Место</td>
														<td style="border-top:1px dashed black;">Дата</td>
														<td style="border-top:1px dashed black;">Подпись</td>
														<td style="border-top:1px dashed black;">Печать</td>
													</tr>
												</tbody>
											</table>
										</td>
										<td class="bordered" colspan="3" style="border-top: 0;height:100%;">
											<table>
												<tbody>
													<tr valign="bottom" class="bordered">
														<td width="30%">
															<!--xsl:apply-templates mode="address" select="seav:AppDeclaration/seav:Place"/-->
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
														<td>
															<!--xsl:call-template name="russian_date">
																<xsl:with-param name="dateIn" select="seav:AppDeclaration/seav:DateInf"/>
															</xsl:call-template-->
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
														<td>
															<!--xsl:value-of select="seav:AppDeclaration/seav:FIO"/-->
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
														<td>
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
													</tr>
													<tr class="bordered" style="height:5mm;">
														<td style="border-top:1px dashed black;">Место</td>
														<td style="border-top:1px dashed black;">Дата</td>
														<td style="border-top:1px dashed black;">Подпись</td>
														<td style="border-top:1px dashed black;">Печать</td>
													</tr>
												</tbody>
											</table>								
										</td>
									</tr>
								</tbody>
							</table>
						</div>
					</xsl:when>
					<xsl:otherwise>
					<!-- Общая форма -->
						<div class="page2">
							<table>
								<tbody>
									<tr>
										<th>Сертификат<br/>о происхождении товара</th>
									</tr>
								</tbody>
							</table>
							<br/>
							<table>
								<tbody>
									<tr>
										<td class="bordered" width="50%" colspan="3" valign="top">
											<xsl:text>1. Экспортер (наименование компании, адрес и страна)</xsl:text>
											<br/>
											<xsl:apply-templates select="sef:Sender"/>
										</td>
										<td class="bordered" width="50%" colspan="3" rowspan="2" valign="top">
											<table>
												<tbody>
													<tr>
														<td style="font-family: Arial; font-size: 9pt;">
															<xsl:text>ОРИГИНАЛ No </xsl:text>
															<span class="value">&#160;
																<!--xsl:value-of select="sef:ReferenceNo"/-->
																<xsl:value-of select="sef:SertifNumber"/>&#160;
															</span>
															<br/>
															<br/>
														</td>
													</tr>
													<tr align="center">
														<td style="font-family: Arial; font-size: 9pt;"><b><!--EAEU-VN FTA--><br/><br/>Сертификат о происхождении товара<br/>общей формы</b></td>
													</tr>
													<tr>
														<td style="font-family: Arial; font-size: 9pt;">
															<br/>
															Выдан в
															<xsl:call-template name="inlinetable">
																<xsl:with-param name="data">
																	<xsl:value-of select="sef:IssueCountry"/>
																</xsl:with-param>
																<xsl:with-param name="data_align" select="'center'"/>
																<xsl:with-param name="description" select="'(страна)'"/>
															</xsl:call-template>
															<!--Для предоставления в
															<xsl:call-template name="inlinetable">
																<xsl:with-param name="data">
																	<xsl:value-of select="sef:ForCountry"/>
																</xsl:with-param>
																<xsl:with-param name="data_align" select="'center'"/>
																<xsl:with-param name="description" select="'(страна)'"/>
															</xsl:call-template>
															-->
														</td>
													</tr>
												</tbody>
											</table>
										</td>
									</tr>
									<tr>
										<td class="bordered" colspan="3" valign="top">
											<xsl:text>2. Получатель (наименование компании, адрес и страна)</xsl:text>
											<br/>
											<xsl:apply-templates select="sef:Recipient"/>
										</td>
									</tr>
									<tr valign="top">
										<td class="bordered" colspan="3">
											3. Вид транспорта и маршрут следования (насколько это известно)<br/>
											<xsl:for-each select="sef:Transport">
												<xsl:value-of select="."/>
												<xsl:text> </xsl:text>
											</xsl:for-each>
										</td>
										<td class="bordered" colspan="3">
											4. Для служебных отметок<br/>
											<xsl:for-each select="sef:SupportInfo">
												<xsl:value-of select="."/>
												<xsl:text> </xsl:text>
											</xsl:for-each>
											<!--xsl:for-each select="seav:SpecialComments">
												<xsl:value-of select="position()"/>
												<xsl:text>) </xsl:text>
												<xsl:apply-templates select="seav:Comments"/>
												<xsl:if test="seav:SertificatKindInfo">
													<xsl:text> сведения о замене оригинала: </xsl:text>
													<xsl:variable name="certNum" select="seav:SertificatKindInfo/seav:Number"/>
													<xsl:variable name="certDate">
														<xsl:call-template name="russian_date"><xsl:with-param name="dateIn" select="seav:SertificatKindInfo/seav:Date"/></xsl:call-template>
													</xsl:variable>
													<xsl:choose>
														<xsl:when test="seav:SertificatKindInfo/seav:SertificatKind=1"> DUPLICATE OF THE CERTIFICATE  OF ORIGIN NUMBER <xsl:value-of select="$certNum"/> DATE <xsl:value-of select="$certDate"/></xsl:when>
														<xsl:when test="seav:SertificatKindInfo/seav:SertificatKind=2"> ISSUED IN SUBSTITUTION FOR THE CERTIFICATE OF ORIGIN NUMBER <xsl:value-of select="$certNum"/> DATE <xsl:value-of select="$certDate"/></xsl:when>
														<xsl:when test="seav:SertificatKindInfo/seav:SertificatKind=3"> ISSUED RETROACTIVELY</xsl:when>
													</xsl:choose>
													<xsl:if test="position()!=last()"><br/></xsl:if>
												</xsl:if>
											</xsl:for-each-->
										</td>
									</tr>
									<tr valign="top">
										<td class="bordered" colspan="3">
											5. Страна происхождения<br/>
											<xsl:apply-templates select="sef:OriginCountry"/>
										</td>
										<td class="bordered" colspan="3">
											6. Дополнительные сведения<br/>
										</td>
									</tr>
									<tr valign="top">
										<td class="bordered">7. №</td>
										<td class="bordered" colspan="3">8. Описание товара</td>
										<td class="bordered">9. Количество и вид упаковки</td>
										<td class="bordered">10. Общий вес или другое количество</td>
									</tr>
									<xsl:for-each select="sef:ItemList">
										<tr valign="top">
											<td class="bordered">
												<xsl:value-of select="sef:ItemOrder"/>
												<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
											</td>
											<td class="bordered" colspan="3">
												<xsl:for-each select="sef:Description">
													<xsl:value-of select="."/>
												</xsl:for-each>
											</td>
											<td class="bordered">
												<xsl:value-of select="sef:PackageInfo"/>
												<br/>
												<xsl:value-of select="sef:GoodsPlacesQuantity"/>
											</td>
											<td class="bordered">
												<xsl:if test="(sef:GoodsQuantity and sef:MeasureUnitQualifierCode)">
													<xsl:value-of select="sef:GoodsQuantity"/> <xsl:value-of select="sef:MeasureUnitQualifierCode"/>
												</xsl:if>
												<xsl:if test="(sef:SupplementaryGoodsQuantity and sef:SupplementaryMeasureUnitQualifierCode)">,<br/>
													<xsl:value-of select="sef:SupplementaryGoodsQuantity"/> <xsl:value-of select="sef:SupplementaryMeasureUnitQualifierCode"/>
												</xsl:if>
											</td>
										</tr>
									</xsl:for-each>
									<tr valign="top">
										<td class="bordered" colspan="3" style="border-bottom: 0;">
											11. Удостоверение
											<br/>
											<br/>
											Настоящим удостоверяется, что декларация экспотрера верна
										</td>
										<td class="bordered" colspan="3" style="border-bottom: 0;">
											12. Декларация экспортера
											<br/>
											<br/>
											Нижеподписавшийся заявляет, что вышеприведенные сведения соответствуют действительности, что все товары имеют происхождение страны, указанной в графе №5 настоящего сертификата, что товары экспортируются в
											<xsl:call-template name="inlinetable">
												<xsl:with-param name="data">
													<!--xsl:value-of select="sef:OriginCountry"/-->
												</xsl:with-param>
												<xsl:with-param name="data_align" select="'center'"/>
												<xsl:with-param name="description" select="'импортирующая страна'"/>
											</xsl:call-template>
										</td>
									</tr>
									<tr>
										<td class="bordered" colspan="3" style="border-top: 0;height:100%;">
											<table>
												<tbody>
													<tr valign="bottom" class="bordered">
														<td width="30%">
															<xsl:value-of select="sef:IssueOrganization/catSert_ru:FactAddress/RUScat_ru:AddressText"/>
														</td>
														<td>
															<xsl:call-template name="russian_date">
																<xsl:with-param name="dateIn" select="sef:IssueDate"/>
															</xsl:call-template>
														</td>
														<td>
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
														<td>
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
													</tr>
													<tr class="bordered" style="height: 5mm;">
														<td style="border-top:1px dashed black;">Место</td>
														<td style="border-top:1px dashed black;">Дата</td>
														<td style="border-top:1px dashed black;">Подпись</td>
														<td style="border-top:1px dashed black;">Печать</td>
													</tr>
												</tbody>
											</table>
										</td>
										<td class="bordered" colspan="3" style="border-top: 0;height:100%;">
											<table>
												<tbody>
													<tr valign="bottom" class="bordered">
														<td width="30%">
															<!--xsl:apply-templates mode="address" select="seav:AppDeclaration/seav:Place"/-->
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
														<td>
															<!--xsl:call-template name="russian_date">
																<xsl:with-param name="dateIn" select="seav:AppDeclaration/seav:DateInf"/>
															</xsl:call-template-->
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
														<td>
															<!--xsl:value-of select="seav:AppDeclaration/seav:FIO"/-->
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
														<td>
															<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
														</td>
													</tr>
													<tr class="bordered" style="height:5mm;">
														<td style="border-top:1px dashed black;">Место</td>
														<td style="border-top:1px dashed black;">Дата</td>
														<td style="border-top:1px dashed black;">Подпись</td>
														<td style="border-top:1px dashed black;">Печать</td>
													</tr>
												</tbody>
											</table>								
										</td>
									</tr>
								</tbody>
							</table>
						</div>
					
					</xsl:otherwise>
				</xsl:choose>
			</body>
		</html>
	</xsl:template>

	<!-- Шаблон для типа catSert_ru:SertifOrgBaseType -->
	<xsl:template match="sef:Sender | sef:Recipient">
		<xsl:value-of select="cat_ru:OrganizationName"/>
		<br/>
		<xsl:if test="catSert_ru:OKPOID">Код организации по ОКПО:
			<xsl:value-of select="catSert_ru:OKPOID"/>
			<br/>
		</xsl:if>
		<xsl:if test="catSert_ru:LegalAddress">Юридический адрес:<br/></xsl:if>
		<xsl:for-each select="catSert_ru:LegalAddress">
			<xsl:apply-templates select="."/>
			<br/>
		</xsl:for-each>
		<xsl:if test="catSert_ru:FactAddress">Фактический адрес:<br/></xsl:if>
		<xsl:for-each select="catSert_ru:FactAddress">
			<xsl:apply-templates select="."/>
			<br/>
		</xsl:for-each>
		<xsl:if test="catSert_ru:Phone">Тел.: 
			<xsl:for-each select="catSert_ru:Phone">
				<xsl:value-of select="."/>
				<xsl:if test="position()!=last()">
					<xsl:text>, </xsl:text>
				</xsl:if>
			</xsl:for-each>
			<br/>
		</xsl:if>	
		<xsl:if test="catSert_ru:Fax">Факс: 
			<xsl:for-each select="catSert_ru:Fax">
				<xsl:value-of select="."/>
				<xsl:if test="position()!=last()">
					<xsl:text>, </xsl:text>
				</xsl:if>
			</xsl:for-each>
			<br/>
		</xsl:if>	
		<xsl:if test="catSert_ru:Email">Email: 
			<xsl:for-each select="catSert_ru:Email">
				<xsl:value-of select="."/>
				<xsl:if test="position()!=last()">
					<xsl:text>, </xsl:text>
				</xsl:if>
			</xsl:for-each>
			<br/>
		</xsl:if>	
	</xsl:template>

	<!-- Шаблон для типа RUScat_ru:RUAddressType -->
	<xsl:template match="catSert_ru:LegalAddress | catSert_ru:FactAddress">
		<xsl:if test="RUScat_ru:AddressKindCode">
			<xsl:text> Вид адреса - </xsl:text>
			<xsl:value-of select="RUScat_ru:AddressKindCode"/>
			<xsl:text>: </xsl:text>
		</xsl:if>
		<xsl:value-of select="RUScat_ru:PostalCode"/>
		<xsl:if test="RUScat_ru:CountryCode or RUScat_ru:CounryName">
			<xsl:if test="RUScat_ru:PostalCode">, </xsl:if>
			<xsl:if test="RUScat_ru:CountryCode">
				<xsl:if test="RUScat_ru:CounryName">(<xsl:value-of select="RUScat_ru:CountryCode"/>) </xsl:if>
				<xsl:value-of select="RUScat_ru:CounryName"/>
			</xsl:if>
		</xsl:if>
		<xsl:if test="RUScat_ru:Region">
			<xsl:if test="RUScat_ru:PostalCode or RUScat_ru:CountryCode or RUScat_ru:CounryName">, </xsl:if>
			<xsl:value-of select="RUScat_ru:Region"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:District">
			<xsl:if test="RUScat_ru:PostalCode or RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region">, </xsl:if>
			<xsl:value-of select="RUScat_ru:District"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:Town">
			<xsl:if test="RUScat_ru:PostalCode or RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region or RUScat_ru:District">, </xsl:if>
			<xsl:value-of select="RUScat_ru:Town"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:City">
			<xsl:if test="RUScat_ru:PostalCode or RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region or RUScat_ru:District or RUScat_ru:Town">, </xsl:if>
			<xsl:value-of select="RUScat_ru:City"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:StreetHouse">
			<xsl:if test="RUScat_ru:PostalCode or RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region or RUScat_ru:District or RUScat_ru:Town or RUScat_ru:City">, </xsl:if>
			<xsl:value-of select="RUScat_ru:StreetHouse"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:House">
			<xsl:if test="RUScat_ru:PostalCode or RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region or RUScat_ru:District or RUScat_ru:Town or RUScat_ru:City or RUScat_ru:StreetHouse">, </xsl:if>
			<xsl:value-of select="RUScat_ru:House"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:Room">
			<xsl:if test="RUScat_ru:PostalCode or RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region or RUScat_ru:District or RUScat_ru:Town or RUScat_ru:City or RUScat_ru:StreetHouse or RUScat_ru:House">, </xsl:if>
			<xsl:value-of select="RUScat_ru:Room"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:AddressText">
			<xsl:if test="RUScat_ru:PostalCode or RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region or RUScat_ru:District or RUScat_ru:Town or RUScat_ru:City or RUScat_ru:StreetHouse or RUScat_ru:House or RUScat_ru:Room">, </xsl:if>
			<xsl:value-of select="RUScat_ru:AddressText"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:PostOfficeBoxId">
			<xsl:if test="RUScat_ru:PostalCode or RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region or RUScat_ru:District or RUScat_ru:Town or RUScat_ru:City or RUScat_ru:StreetHouse or RUScat_ru:House or RUScat_ru:Room or RUScat_ru:AddressText">, </xsl:if>
			<xsl:text> номер а/я: </xsl:text>
			<xsl:value-of select="RUScat_ru:PostOfficeBoxId"/>
		</xsl:if>
		<!-- xsl:if test="RUScat_ru:OKTMO or RUScat_ru:OKATO or RUScat_ru:KLADR or RUScat_ru:AOGUID or RUScat_ru:AOID or RUScat_ru:TerritoryCode"-->
		<xsl:if test="RUScat_ru:OKTMO or RUScat_ru:OKATO or RUScat_ru:TerritoryCode">
			<xsl:text>, (</xsl:text>
			<xsl:if test="RUScat_ru:OKTMO">ОКТМО: <xsl:value-of select="RUScat_ru:OKTMO"/></xsl:if>
			<xsl:if test="RUScat_ru:OKATO"> ОКАТО: <xsl:value-of select="RUScat_ru:OKATO"/></xsl:if>
			<!--xsl:if test="RUScat_ru:KLADR"> Код КЛАДР: <xsl:value-of select="RUScat_ru:KLADR"/></xsl:if>
			<xsl:if test="RUScat_ru:AOGUID"> Глобальный ИД по ФИАС: <xsl:value-of select="RUScat_ru:AOGUID"/></xsl:if>
			<xsl:if test="RUScat_ru:AOID"> Уникальный ИД по ФИАС: <xsl:value-of select="RUScat_ru:AOID"/></xsl:if-->
			<xsl:if test="RUScat_ru:TerritoryCode"> Код единицы административно-территориального деления: <xsl:value-of select="RUScat_ru:TerritoryCode"/></xsl:if>
			<xsl:text>)</xsl:text>
		</xsl:if>
	</xsl:template>

	<xsl:template name="inlinetable">
		<xsl:param name="data"/>
		<xsl:param name="description"/>
		<xsl:param name="width"/>
		<xsl:param name="data_align"/>
		<xsl:param name="comma" select="0"/>
		<xsl:variable name="width_td1">
			<xsl:choose>
				<xsl:when test="$comma=0">
					<xsl:value-of select="'100%'"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="'99%'"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<table class="inlinetable" style="width: {$width};">
			<tbody>
				<tr align="{$data_align}">
					<td class="value" width="{$width_td1}">
						<xsl:value-of select="$data"/>
						<br/>
					</td>
					<xsl:if test="$comma != 0">
						<td width="1%" valign="bottom">,</td>
					</xsl:if>
				</tr>
				<tr align="center">
					<td class="descr" width="{$width_td1}">
						<xsl:value-of select="$description"/>
					</td>
					<xsl:if test="$comma != 0">
						<td class="descr" width="1%">
							<br/>
						</td>
					</xsl:if>
				</tr>
			</tbody>
		</table>
	</xsl:template>

	<xsl:template match="/">
		<xsl:apply-templates/>
	</xsl:template>

	<xsl:template name="russian_date">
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
</xsl:stylesheet>