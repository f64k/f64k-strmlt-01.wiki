<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:cat_crd="urn:customs.ru:CardCommonAggregateTypes:5.21.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:conf="urn:customs.ru:Information:ELSDocuments:ELSConfirmationInfo:5.24.0">
	<!-- Приказ ФТС России от 28.02.2019 N 340 "Об утверждении формы подтверждения уплаты таможенных пошлин, налогов"-->
	<xsl:template match="conf:ELSConfirmationInfo">
		<html>
			<head>
				<title>
					<xsl:text>Подтверждение уплаты таможенных пошлин, налогов</xsl:text>
				</title>
				<style>
				  body {
					background: #cccccc;
					font-family: Arial;
					}

					div
					{
					white-space: nowrap;
					}

					div.page{
					  width: 180mm;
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
					border: 1px solid black;
					}

					.graphMain {
					font-family: Arial;
					font-size: 11pt;
					}

					.value
					{
					font-family: Arial;
					font-size: 11pt;
					font-style: Italic;
					border-bottom: 1px solid black;
					}

					div.title, tr.title td { font-weight:bold;  }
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

					.graphHeader
					{
					font-family: Arial;
					font-size: 11pt;
					font-weight:bold;
					}

					.graphLittle {
					font-family: Arial;
					font-size: 7pt;
					}

					.underwrite{
					font-family: Arial;
					font-size: 7pt;
					}

					.delim {
						height: 7pt;
					}

					.underlined {
					border-bottom: 1px solid black;
					}

					.delim_3 {
						height: 3pt;
					}
        </style>
			</head>
			<body>
				<div class="page">
					<table class="graphMain" width="100%">
						<tbody>
							<tr>
								<td align="center">
									<font size="4">
										<b>
											<xsl:text>Подтверждение уплаты таможенных пошлин, налогов</xsl:text>
										</b>
									</font>
								</td>
							</tr>
							<tr>
								<td class="delim_3">
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<table class="graphMain" width="100%">
										<tbody>
											<tr>
												<td class="value" align="center" width="33%">
													<xsl:choose>
														<xsl:when test="conf:CustomsDetails">
															<xsl:if test="conf:CustomsDetails/cat_ru:OfficeName">
																<xsl:value-of select="conf:CustomsDetails/cat_ru:OfficeName"/>
																<xsl:text> (</xsl:text>
															</xsl:if>
															<xsl:value-of select="conf:CustomsDetails/cat_ru:Code"/>
															<xsl:if test="conf:CustomsDetails/cat_ru:OfficeName">
																<xsl:text>)</xsl:text>
															</xsl:if>
														</xsl:when>
														<xsl:otherwise>
															<xsl:text>ФТС России</xsl:text>
														</xsl:otherwise>
													</xsl:choose>
												</td>
												<td width="34%"/>
												<td class="value" align="center" width="33%">
													<xsl:apply-templates mode="russian_date" select="conf:ReportDate"/>
												</td>
											</tr>
											<tr>
												<td align="center" class="graphLittle">
													<xsl:text>(наименование таможенного органа)     </xsl:text>
												</td>
												<td/>
												<td align="center" class="graphLittle">
													<xsl:text>(дата формирования)     </xsl:text>
												</td>
											</tr>
										</tbody>
									</table>
								</td>
							</tr>
							<tr>
								<td class="delim_3">
									<br/>
								</td>
							</tr>
							<tr>
								<td align="center" class="value">
									<xsl:value-of select="conf:OrganizationName"/>
								</td>
							</tr>
							<tr>
								<td align="center" class="graphLittle">
									<xsl:text>(наименование юридического лица, фамилия, имя, отчество (при наличии) индивидуального предпринимателя или физического лица)</xsl:text>
								</td>
							</tr>
							<tr>
								<td class="delim_3">
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<table>
										<tbody>
											<tr>
												<td align="right" width="15%">
													<xsl:text>ИНН *</xsl:text>
												</td>
												<td align="center" class="value" width="30%">
													<xsl:value-of select="conf:INN"/>
												</td>
												<td align="right" width="15%">
													<xsl:text>СНИЛС **</xsl:text>
												</td>
												<td align="center" class="value" width="30%"/>
											</tr>
											<tr>
												<td class="delim_3" colspan="4">
													<br/>
												</td>
											</tr>
											<tr>
												<td colspan="4" valign="bottom" align="center">
													<xsl:text>от </xsl:text>
													<xsl:choose>
														<xsl:when test="conf:ApplicationInfo/cat_ru:PrDocumentDate">
															<span class="value">
																<xsl:apply-templates mode="russian_date" select="conf:ApplicationInfo/cat_ru:PrDocumentDate"/>
															</span>
														</xsl:when>
														<xsl:otherwise>______</xsl:otherwise>
													</xsl:choose>
													<xsl:text> № </xsl:text>
													<xsl:choose>
														<xsl:when test="conf:ApplicationInfo/cat_ru:PrDocumentNumber">
															<span class="value">
																<xsl:value-of select="conf:ApplicationInfo/cat_ru:PrDocumentNumber"/>
															</span>
														</xsl:when>
														<xsl:otherwise>______</xsl:otherwise>
													</xsl:choose>
												</td>
											</tr>
											<tr>
												<td colspan="4" align="center" class="graphLittle">
													<xsl:text>(дата, номер заявления юридического лица,</xsl:text>
													<br>индивидуального предпринимателя или физического лица)</br>
												</td>
											</tr>
										</tbody>
									</table>
								</td>
							</tr>
							<tr>
								<td class="delim_3">
									<br/>
								</td>
							</tr>
							<tr>
								<td align="center">
									<xsl:text>За период с </xsl:text>
									<span class="value">
										<xsl:text>&#160;</xsl:text>
										<xsl:apply-templates select="conf:PeriodBegin" mode="russian_date"/>
										<xsl:text>&#160;</xsl:text>
									</span>
									<xsl:text> по </xsl:text>
									<span class="value">
										<xsl:text>&#160;</xsl:text>
										<xsl:apply-templates select="conf:PeriodEnd" mode="russian_date"/>
										<xsl:text>&#160;</xsl:text>
									</span>
								</td>
							</tr>
							<tr>
								<td class="delim_3">
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<table class="graphMain" style="font-size: 10pt;" width="100%">
										<tbody>
											<tr>
												<td width="5%"/>
												<td width="11%"/>
												<td width="11%"/>
												<td width="11%"/>
												<td width="12%"/>
												<td width="10%"/>
												<td width="18%"/>
												<td width="10%"/>
												<td width="13%"/>
											</tr>
											<tr align="center">
												<td rowspan="3" style="font-size: 10pt;" class="bordered">№ п/п</td>
												<td colspan="8" style="font-size: 10pt;" class="bordered">Реквизиты документа</td>
											</tr>
											<tr align="center">
												<td style="font-size: 10pt;" rowspan="2" class="bordered">кодовое обозначение документа ***</td>
												<td style="font-size: 10pt;" rowspan="2" class="bordered">код таможенного органа</td>
												<td style="font-size: 10pt;" rowspan="2" class="bordered">дата документа</td>
												<td style="font-size: 10pt;" rowspan="2" class="bordered">номер документа</td>
												<td style="font-size: 10pt;" rowspan="2" class="bordered">вид платежа</td>
												<td style="font-size: 10pt;" rowspan="2" class="bordered">сумма</td>
												<td style="font-size: 10pt;" colspan="2" class="bordered">таможенный представитель</td>
											</tr>
											<tr style="font-size: 10pt;" align="center">
												<td class="bordered">ИНН*</td>
												<td class="bordered">наименование</td>
											</tr>
											<tr style="font-size: 10pt;" align="center">
												<td class="bordered">1</td>
												<td class="bordered">2</td>
												<td class="bordered">3</td>
												<td class="bordered">4</td>
												<td class="bordered">5</td>
												<td class="bordered">6</td>
												<td class="bordered">7</td>
												<td class="bordered">8</td>
												<td class="bordered">9</td>
											</tr>
											<xsl:for-each select="conf:PaymentInformation">
												<tr align="center">
													<td class="bordered">
														<xsl:value-of select="position()"/>
													</td>
													<td class="bordered">
														<xsl:value-of select="conf:DocumentReq/cat_ru:PrDocumentName"/>
													</td>
													<td class="bordered">
														<xsl:value-of select="substring(conf:DocumentReq/cat_ru:PrDocumentNumber,0,9)"/>
													</td>
													<td class="bordered">
														<xsl:apply-templates mode="russian_date" select="conf:DocumentReq/cat_ru:PrDocumentDate"/>
													</td>
													<td class="bordered">
														<xsl:value-of select="conf:DocumentReq/cat_ru:PrDocumentNumber"/>
													</td>
													<td class="bordered">
														<xsl:value-of select="conf:DocumentAmount/conf:PaymentModeCode"/>
													</td>
													<td class="bordered" align="right">
														<xsl:value-of select="translate(translate(format-number(conf:DocumentAmount/conf:Amount, '#,###.00'), ',', ' '), '.', ',')"/>
													</td>
													<td class="bordered">
														<xsl:value-of select="conf:Broker/conf:BrokerINN"/>
													</td>
													<td class="bordered">
														<xsl:value-of select="conf:Broker/conf:BrokerName"/>
													</td>
												</tr>
											</xsl:for-each>
										</tbody>
									</table>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<table class="graphMain" width="100%">
										<tbody>
											<tr>
												<td width="25%">
													<xsl:text>Должностное лицо таможенного органа</xsl:text>
												</td>
												<td width="5%"/>
												<td class="value" width="20%"/>
												<td width="5%"/>
												<td valign="bottom" align="center" class="value" width="45%">
													<xsl:value-of select="conf:CustomsPerson/cat_ru:PersonName"/>
													<xsl:if test="conf:CustomsPerson/cat_ru:LNP">
														<xsl:text> (</xsl:text>
														<xsl:value-of select="conf:CustomsPerson/cat_ru:LNP"/>
														<xsl:text>)</xsl:text>
													</xsl:if>
												</td>
											</tr>
											<tr>
												<td/>
												<td/>
												<td align="center" class="graphLittle">
													<xsl:text>(дата, подпись)</xsl:text>
												</td>
												<td/>
												<td align="center" class="graphLittle">
													<xsl:text>(должность, инициалы (отчество при наличии), фамилия)</xsl:text>
												</td>
											</tr>
										</tbody>
									</table>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<table class="graphLittle" width="100%">
										<tbody>
											<tr>
												<td class="value" width="30%"/>
												<td width="70%"/>
											</tr>
											<tr>
												<td colspan="2">
													<xsl:text>* Идентификационный номер налогоплательщика.</xsl:text>
													<br/>
													<xsl:text>** Страховой номер индивидуального лицевого счета указывается для физического лица.</xsl:text>
													<br/>
													<xsl:text>*** Указывается согласно приведенным в приложении кодовым обозначениям документов, применяемых в форме подтверждения уплаты таможенных пошлин, налогов.</xsl:text>
												</td>
											</tr>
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
	<xsl:template mode="russian_date" match="*">
		<xsl:param name="dateIn" select="."/>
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
