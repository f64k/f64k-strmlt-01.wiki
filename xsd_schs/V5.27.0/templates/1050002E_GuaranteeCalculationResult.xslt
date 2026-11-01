<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" 
	xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.27.0" 
	xmlns:gclc_rslt="urn:customs.ru:Information:GuaranteeDocuments:GuaranteeCalculationResult:5.27.0" 
	xmlns:grn_cat="urn:customs.ru:Information:GuaranteeDocuments:GuaranteeCommonAggregateTypesCust:5.24.0" 
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
	xmlns:msxsl="urn:schemas-microsoft-com:xslt">
	<xsl:output encoding="UTF-8" indent="yes" method="html" version="1.0"/>
	<xsl:template match="/gclc_rslt:GuaranteeCalculationResult">
		<html xmlns="http://www.w3.org/1999/xhtml">
			<head>
				<meta content="text/html; charset=utf-8" http-equiv="Content-Type"/>
				<title>Сведения о рассчитанном Обеспечении</title>
				<style type="text/css">
				body {
						text-align: center;
						font-family: Arial;
						background: #cccccc;
						}
						   
						div.page {
						width: 190mm;
						border: solid 1pt #000000;
						margin-top: 6pt;
						margin-bottom: 6pt;
						padding: 10mm;
						/*padding-left: 15mm;*/
						background: #ffffff;
						}

						table { 
						width:180mm;
						/*border: solid  2pt #ffffff;*/
						border-collapse: collapse; 
						cellspacing:0;
						}
						
						.soft2{
							width: 100%;
							border-collapse: collapse;
							cellspacing: 0;
						}
						
						.bheader {
						border: solid 1pt #bbbbbb;
						padding-left:	5pt;
						padding-top:4pt;
						padding-bottom:4pt;
						font-family: Arial;
						font-size: 11pt;
						font-weight: bold;
						background: #CAE1FF
               <!--#fff0f5-->;
						}			
						
					    .b0 {
						border: solid 1pt;
					    padding-top:4pt;
						padding-bottom:4pt;
						font-family: Arial;
						font-size: 10pt;
						font-weight: bold;
						background: #ffffff;
   					    }
					    
					    .b1 {
						border: solid 1pt;
					    /*text-indent: 20pt;	*/
						padding-top:4pt;
						padding-bottom:4pt;
						font-family: Arial;
						font-size: 9pt;
						background: #ffffff;
						}
						
					    .b1h {
						border: solid 1pt #bbbbbb;
					    text-indent: 20pt;	
						padding-top:4pt;
						padding-bottom:4pt;
						font-family: Arial;
						font-size: 9pt;
						font-weight: bold;
						background: #ffffff;
						}
						
						.b2 {
						border: solid 1pt #bbbbbb;
					    text-indent: 40pt;	
						padding-top:4pt;
						padding-bottom:4pt;
						font-family: Arial;
						font-size: 9pt;
						background: #ffffff;
						}
						
						
						.b3 {
						border: solid 1pt #bbbbbb;
					    text-indent: 60pt;	
						padding-top:4pt;
						padding-bottom:4pt;
						font-family: Arial;
						font-size: 9pt;
						background: #ffffff;					
						}
						
						.b4 {
						border: solid 1pt #bbbbbb;
					    text-indent: 80pt;	
						padding-top:4pt;
						padding-bottom:4pt;
						font-family: Arial;
						font-size: 9pt;
						background: #ffffff;						
						}
						
						.btext {
						border: solid 1pt #bbbbbb;
					    padding-left:	5pt;
					    padding-top:4pt;
						padding-bottom:4pt;
						font-family: Arial;
						font-size: 9pt;
						background: #ffffff;
						}
				</style>
			</head>
			<body>
				<xsl:if test="gclc_rslt:SoftInfo = 0 or gclc_rslt:SoftInfo = 1">
					<div class="page">
						<h2>Результат расчета сумм обеспечения уплаты таможенных пошлин, налогов</h2>
						<br/>
						<table width="100%">
							<tbody>
								<xsl:if test="gclc_rslt:GuaranteeCalculation/gclc_rslt:GoodsAmount/gclc_rslt:CheckedAmount[gclc_rslt:Absent='true'] or gclc_rslt:GuaranteeCalculation/gclc_rslt:GoodsAmount/gclc_rslt:CheckedAmount[gclc_rslt:Absent='1'] or gclc_rslt:GuaranteeCalculation/gclc_rslt:GoodsAmount/gclc_rslt:CheckedAmount[gclc_rslt:Absent='t'] or gclc_rslt:GuaranteeCalculation/gclc_rslt:GoodsAmount/gclc_rslt:CheckedAmount[gclc_rslt:Absent='TRUE']">
									<tr>
										<td align="center">
											<font style="font-weight:bold; color: red;">Внимание, в запросе на расчет присутствуют ставки платажей, не актуальные на дату расчета!</font>
											<br/>
											<br/>
										</td>
									</tr>
								</xsl:if>
								<tr>
									<td>
										<xsl:text>Дата и время формирования электронного докумена: </xsl:text>
										<xsl:call-template name="russian_date">
											<xsl:with-param name="dateIn" select="gclc_rslt:DocumentDateTime"/>
										</xsl:call-template>
										<xsl:text> </xsl:text>
										<xsl:value-of select="substring(gclc_rslt:DocumentDateTime, 12, 8)"/>
									</td>
								</tr>
								<tr>
									<td>
										<xsl:text>Уникальный идентификатор документа расчета: </xsl:text>
										<xsl:value-of select="gclc_rslt:IDOU"/>
									</td>
								</tr>
								<tr>
									<td>
										<xsl:text>Номер расчета по порядку: </xsl:text>
										<xsl:value-of select="gclc_rslt:NumOU"/>
									</td>
								</tr>
								<tr>
									<td>
										<xsl:text>ИПС, сформировавшее запрос: </xsl:text>
										<xsl:choose>
											<xsl:when test="gclc_rslt:SoftInfo='0'">АИС АИСТ-М</xsl:when>
											<xsl:when test="gclc_rslt:SoftInfo='1'">АС КТТ-2</xsl:when>
											<xsl:when test="gclc_rslt:SoftInfo='2'">АПС Личный кабинет</xsl:when>
											<xsl:when test="gclc_rslt:SoftInfo='3'">Постконтроль</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="gclc_rslt:SoftInfo"/>
											</xsl:otherwise>
										</xsl:choose>
									</td>
								</tr>
								<xsl:if test="gclc_rslt:Exemption">
									<td>
										<xsl:text>Признак возможности непредоставления обеспечения таможенным представителем: </xsl:text>
										<xsl:choose>
											<xsl:when test="gclc_rslt:Exemption='0' or gclc_rslt:Exemption='false'">нет</xsl:when>
											<xsl:when test="gclc_rslt:Exemption='1' or gclc_rslt:Exemption='true'">есть</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="gclc_rslt:Exemption"/>
											</xsl:otherwise>
										</xsl:choose>
									</td>
								</xsl:if>
								<xsl:if test="gclc_rslt:Billion7">
									<tr>
										<td>
											<xsl:text>Признак: </xsl:text>
											<xsl:choose>
												<xsl:when test="gclc_rslt:SoftInfo='0'">
													<b style="background-color:#8da;">Уведомление о возможности непредоставления декларантом обеспечения в связи с наличием декларанта в справочнике «7 млрдр»</b>
												</xsl:when>
												<xsl:otherwise>
													<b>
														<xsl:value-of select="gclc_rslt:Billion7"/>
													</b>
												</xsl:otherwise>
											</xsl:choose>
										</td>
									</tr>
								</xsl:if>
							</tbody>
						</table>
						<xsl:choose>
							<xsl:when test="gclc_rslt:GuaranteeCalculation">
								<xsl:for-each select="gclc_rslt:GuaranteeCalculation">
									<xsl:if test="gclc_rslt:CheckDate">
										<br/>
										<table width="100%">
											<tr>
												<td style="background-color: #B0E0E6;">
													<br/>
													<b>Дата, на которую рассчитана сумма обеспечения: 
														<xsl:call-template name="russian_date">
															<xsl:with-param name="dateIn" select="gclc_rslt:CheckDate"/>
														</xsl:call-template>
													</b>
												</td>
											</tr>
										</table>
									</xsl:if>
									<xsl:if test="gclc_rslt:ReservedSumAll">
										<table width="100%">
											<tr>
												<td>
													<br/>
													Общая сумма обеспечения по всем товарам, предполагаемая к резевированию по текущему расчету: 
													<b>
														<xsl:value-of select="translate(translate(format-number(gclc_rslt:ReservedSumAll, '#,###.00'),',',' '),'.',',')"/>
													</b>
												</td>
											</tr>
										</table>
									</xsl:if>
									<xsl:if test="gclc_rslt:Obligation">
										<table width="100%">
											<tr>
												<td>
													<br/>
													Вид обязательства: 
													<b>
														<xsl:value-of select="gclc_rslt:Obligation/grn_cat:ObligationCode"/>
														<xsl:if test="gclc_rslt:Obligation/grn_cat:ObligationName">
															<xsl:text> (</xsl:text>
															<xsl:value-of select="gclc_rslt:Obligation/grn_cat:ObligationName"/>
															<xsl:text>)</xsl:text>
														</xsl:if>
													</b>
												</td>
											</tr>
										</table>
									</xsl:if>
									<table width="100%">
										<xsl:if test="gclc_rslt:TotalDeltaAmount">
											<tr>
												<td>
													<br/>
													<b>Суммы обеспечения за вычетом уже уплаченных сумм </b>
												</td>
											</tr>
											<tr>
												<td>
													<table width="50%">
														<tr>
															<td class="b1" align="center">
																<b>Код вида платежа</b>
															</td>
															<td class="b1" align="center">
																<b>Сумма обеспечения, руб</b>
															</td>
														</tr>
														<xsl:apply-templates select="gclc_rslt:TotalDeltaAmount"/>
														<tr>
															<td class="b1" align="center" style="background-color: #ccc;">Итого:</td>
															<td class="b1" align="right" style="background-color: #ccc;">
																<xsl:value-of select="format-number(sum(gclc_rslt:TotalDeltaAmount/grn_cat:Amount), '0.00')"/>
															</td>
														</tr>
													</table>
												</td>
											</tr>
										</xsl:if>
										<tr>
											<td>
												<br/>
												<b>Детализация сумм обеспечения по товарам:</b>
											</td>
										</tr>
										<tr>
											<td>
												<table width="100%">
													<tr valign="top">
														<td class="b1" align="center">
															<b>№</b>
														</td>
														<td class="b1" align="center">
															<b>Номер товара в ДТ/ТД</b>
														</td>
														<td class="b1" align="center">
															<b>Код товара по ТН ВЭД ЕАЭС</b>
														</td>
														<td class="b1" align="center">
															<b>Код вида платежа</b>
														</td>
														<td class="b1" align="center">
															<b>Начисленные таможенные платежи</b>
														</td>
														<td class="b1" align="center">
															<b>Таможенные платежи, подлежащие уплате</b>
														</td>
														<td class="b1" align="center">
															<b>Сумма обеспечения</b>
														</td>
														<td class="b1" align="center">
															<b>Расчетная ставка</b>
														</td>
														<td class="b1" align="center">
															<b>Исходная ставка</b>
														</td>
													</tr>
													<xsl:apply-templates select="gclc_rslt:GoodsAmount"/>
												</table>
											</td>
										</tr>
										<tr>
											<td>
												<br/>
												<b>Общие суммы таможенных платежей, рассчитанные по запросу</b>
											</td>
										</tr>
										<tr>
											<td>
												<table width="50%">
													<tr>
														<td class="b1" align="center">
															<b>Код вида платежа</b>
														</td>
														<td class="b1" align="center">
															<b>Сумма, руб</b>
														</td>
													</tr>
													<xsl:apply-templates select="gclc_rslt:TotalAmount"/>
													<tr>
														<td class="b1" align="center" style="background-color: #ccc;">Итого:</td>
														<td class="b1" align="right" style="background-color: #ccc;">
															<xsl:value-of select="format-number(sum(gclc_rslt:TotalAmount/grn_cat:Amount), '0.00')"/>
														</td>
													</tr>
												</table>
											</td>
										</tr>
									</table>
								</xsl:for-each>
							</xsl:when>
							<xsl:when test="gclc_rslt:ReasonsImpossibility">
								<table width="100%">
									<tr>
										<td>
											<br/>
											<b>
												(код причины: <xsl:value-of select="gclc_rslt:ReasonsImpossibility/gclc_rslt:ReasonsImpossibilityCode"/>)&#160;
												<xsl:value-of select="gclc_rslt:ReasonsImpossibility/gclc_rslt:ReasonsImpossibility"/>
											</b>
										</td>
									</tr>
								</table>
							</xsl:when>
						</xsl:choose>
					</div>
				</xsl:if>
				<xsl:if test="gclc_rslt:SoftInfo = 2">
					<div class="page">
						<xsl:if test="gclc_rslt:GuaranteeCalculation/gclc_rslt:Obligation[grn_cat:ObligationCode = '010080']">
							<h2>Результат расчета суммы обеспечения</h2>
							<table class="soft2">
								<tbody>
									<tr>
										<td class="b1" colspan="8" align="center">
											<xsl:value-of select="gclc_rslt:GuaranteeCalculation/gclc_rslt:Obligation[grn_cat:ObligationCode = '010080']/grn_cat:ObligationName"/>
										</td>
									</tr>
									<tr align="center" valign="top">
										<td class="b1">Дата, на которую рассчитаны суммы обеспечения</td>
										<td class="b1">№№ товара</td>
										<td class="b1">Код ТН ВЭД ЕАЭС</td>
										<td class="b1">Сумма обеспечения по таможенной пошлине</td>
										<td class="b1">Сумма обеспечения по акцизу</td>
										<td class="b1">Сумма обеспечения по НДС</td>
										<td class="b1">Общая сумма обеспечения по товару</td>
										<td class="b1">Государство-член ЕАЭС, ставки акциза и НДС которого использованы при расчете суммы обеспечения</td>
									</tr>
									<xsl:for-each select="gclc_rslt:GuaranteeCalculation[gclc_rslt:Obligation/grn_cat:ObligationCode = '010080']">
										<xsl:variable name="rowspan" select="count(gclc_rslt:GoodsAmount)"/>
										<tr align="center" valign="top">
											<td class="b1">
												<xsl:if test="$rowspan &gt; 1">
													<xsl:attribute name="rowspan"><xsl:value-of select="$rowspan"/></xsl:attribute>
												</xsl:if>
												<xsl:call-template name="russian_date">
													<xsl:with-param name="dateIn" select="gclc_rslt:CheckDate"/>
												</xsl:call-template>
											</td>
											<td class="b1">
												<xsl:value-of select="gclc_rslt:GoodsAmount[1]/gclc_rslt:Numeric"/>
											</td>
											<td class="b1">
												<xsl:value-of select="gclc_rslt:GoodsAmount[1]/gclc_rslt:TNVEDCode"/>
											</td>
											<td class="b1">
												<xsl:for-each select="gclc_rslt:GoodsAmount[1]/gclc_rslt:DeltaAmount[starts-with(grn_cat:CUCustomsPaymentCode, '2') or starts-with(grn_cat:CUCustomsPaymentCode, '3')]">
													<xsl:if test="position() &gt; 1">, </xsl:if>
													<xsl:value-of select="grn_cat:Amount"/>
												</xsl:for-each>
											</td>
											<td class="b1">
												<xsl:for-each select="gclc_rslt:GoodsAmount[1]/gclc_rslt:DeltaAmount[starts-with(grn_cat:CUCustomsPaymentCode, '4')]">
													<xsl:if test="position() &gt; 1">, </xsl:if>
													<xsl:value-of select="grn_cat:Amount"/>
												</xsl:for-each>
											</td>
											<td class="b1">
												<xsl:for-each select="gclc_rslt:GoodsAmount[1]/gclc_rslt:DeltaAmount[starts-with(grn_cat:CUCustomsPaymentCode, '5')]">
													<xsl:if test="position() &gt; 1">, </xsl:if>
													<xsl:value-of select="grn_cat:Amount"/>
												</xsl:for-each>
											</td>
											<td class="b1">
												<xsl:value-of select="gclc_rslt:GoodsAmount[1]/gclc_rslt:ReservedSum"/>
											</td>
											<td class="b1">
												<xsl:if test="$rowspan &gt; 1">
													<xsl:attribute name="rowspan"><xsl:value-of select="$rowspan"/></xsl:attribute>
												</xsl:if>
												<xsl:value-of select="gclc_rslt:GoodsAmount[1]/gclc_rslt:GuaranteeAmount/gclc_rslt:CustomsCountryCode"/>
											</td>
										</tr>
										<xsl:for-each select="gclc_rslt:GoodsAmount[position() &gt; 1]">
											<tr align="center" valign="top">
												<td class="b1">
													<xsl:value-of select="gclc_rslt:Numeric"/>
												</td>
												<td class="b1">
													<xsl:value-of select="gclc_rslt:TNVEDCode"/>
												</td>
												<td class="b1">
													<xsl:for-each select="gclc_rslt:DeltaAmount[starts-with(grn_cat:CUCustomsPaymentCode, '2') or starts-with(grn_cat:CUCustomsPaymentCode, '3')]">
														<xsl:if test="position() &gt; 1">, </xsl:if>
														<xsl:value-of select="grn_cat:Amount"/>
													</xsl:for-each>
												</td>
												<td class="b1">
													<xsl:for-each select="gclc_rslt:DeltaAmount[starts-with(grn_cat:CUCustomsPaymentCode, '4')]">
														<xsl:if test="position() &gt; 1">, </xsl:if>
														<xsl:value-of select="grn_cat:Amount"/>
													</xsl:for-each>
												</td>
												<td class="b1">
													<xsl:for-each select="gclc_rslt:DeltaAmount[starts-with(grn_cat:CUCustomsPaymentCode, '5')]">
														<xsl:if test="position() &gt; 1">, </xsl:if>
														<xsl:value-of select="grn_cat:Amount"/>
													</xsl:for-each>
												</td>
												<td class="b1">
													<xsl:value-of select="gclc_rslt:ReservedSum"/>
												</td>
												<!--td class="b1">
													<xsl:value-of select="gclc_rslt:GuaranteeAmount/gclc_rslt:CustomsCountryCode"/>
												</td-->
											</tr>
										</xsl:for-each>
										<tr>
											<td class="b1" colspan="7">
												Общая сумма обеспечения по всем товарам, по которым осуществлен запрос на расчет суммы обеспечения
											</td>
											<td class="b1" align="center">
												<xsl:value-of select="gclc_rslt:ReservedSumAll"/>
											</td>
										</tr>
									</xsl:for-each>
								</tbody>
							</table>
							<br/>
						</xsl:if>
						<xsl:if test="gclc_rslt:GuaranteeCalculation/gclc_rslt:Obligation[grn_cat:ObligationCode != '010080']">
							<h2>Результат расчета суммы обеспечения</h2>
							<table class="soft2">
								<tbody>
									<tr>
										<td class="b1" colspan="7" align="center">
											<xsl:value-of select="gclc_rslt:GuaranteeCalculation/gclc_rslt:Obligation[grn_cat:ObligationCode != '010080']/grn_cat:ObligationName"/>
										</td>
									</tr>
									<tr align="center" valign="top">
										<td class="b1">Дата, на которую рассчитаны суммы обеспечения</td>
										<td class="b1">№№ товара</td>
										<td class="b1">Код ТН ВЭД ЕАЭС</td>
										<td class="b1">Сумма обеспечения по таможенной пошлине</td>
										<td class="b1">Сумма обеспечения по акцизу</td>
										<td class="b1">Сумма обеспечения по НДС</td>
										<td class="b1">Общая сумма обеспечения по товару</td>
									</tr>
									<xsl:for-each select="gclc_rslt:GuaranteeCalculation[gclc_rslt:Obligation/grn_cat:ObligationCode != '010080']">
										<xsl:variable name="rowspan" select="count(gclc_rslt:GoodsAmount)"/>
										<tr align="center" valign="top">
											<td class="b1">
												<xsl:if test="$rowspan &gt; 1">
													<xsl:attribute name="rowspan"><xsl:value-of select="$rowspan"/></xsl:attribute>
												</xsl:if>
												<xsl:call-template name="russian_date">
													<xsl:with-param name="dateIn" select="gclc_rslt:CheckDate"/>
												</xsl:call-template>
											</td>
											<td class="b1">
												<xsl:value-of select="gclc_rslt:GoodsAmount[1]/gclc_rslt:Numeric"/>
											</td>
											<td class="b1">
												<xsl:value-of select="gclc_rslt:GoodsAmount[1]/gclc_rslt:TNVEDCode"/>
											</td>
											<td class="b1">
												<xsl:for-each select="gclc_rslt:GoodsAmount[1]/gclc_rslt:DeltaAmount[starts-with(grn_cat:CUCustomsPaymentCode, '2') or starts-with(grn_cat:CUCustomsPaymentCode, '3')]">
													<xsl:if test="position() &gt; 1">, </xsl:if>
													<xsl:value-of select="grn_cat:Amount"/>
												</xsl:for-each>
											</td>
											<td class="b1">
												<xsl:for-each select="gclc_rslt:GoodsAmount[1]/gclc_rslt:DeltaAmount[starts-with(grn_cat:CUCustomsPaymentCode, '4')]">
													<xsl:if test="position() &gt; 1">, </xsl:if>
													<xsl:value-of select="grn_cat:Amount"/>
												</xsl:for-each>
											</td>
											<td class="b1">
												<xsl:for-each select="gclc_rslt:GoodsAmount[1]/gclc_rslt:DeltaAmount[starts-with(grn_cat:CUCustomsPaymentCode, '5')]">
													<xsl:if test="position() &gt; 1">, </xsl:if>
													<xsl:value-of select="grn_cat:Amount"/>
												</xsl:for-each>
											</td>
											<td class="b1">
												<xsl:value-of select="gclc_rslt:GoodsAmount[1]/gclc_rslt:ReservedSum"/>
											</td>
										</tr>
										<xsl:for-each select="gclc_rslt:GoodsAmount[position() &gt; 1]">
											<tr align="center" valign="top">
												<td class="b1">
													<xsl:value-of select="gclc_rslt:Numeric"/>
												</td>
												<td class="b1">
													<xsl:value-of select="gclc_rslt:TNVEDCode"/>
												</td>
												<td class="b1">
													<xsl:for-each select="gclc_rslt:DeltaAmount[starts-with(grn_cat:CUCustomsPaymentCode, '2') or starts-with(grn_cat:CUCustomsPaymentCode, '3')]">
														<xsl:if test="position() &gt; 1">, </xsl:if>
														<xsl:value-of select="grn_cat:Amount"/>
													</xsl:for-each>
												</td>
												<td class="b1">
													<xsl:for-each select="gclc_rslt:DeltaAmount[starts-with(grn_cat:CUCustomsPaymentCode, '4')]">
														<xsl:if test="position() &gt; 1">, </xsl:if>
														<xsl:value-of select="grn_cat:Amount"/>
													</xsl:for-each>
												</td>
												<td class="b1">
													<xsl:for-each select="gclc_rslt:DeltaAmount[starts-with(grn_cat:CUCustomsPaymentCode, '5')]">
														<xsl:if test="position() &gt; 1">, </xsl:if>
														<xsl:value-of select="grn_cat:Amount"/>
													</xsl:for-each>
												</td>
												<td class="b1">
													<xsl:value-of select="gclc_rslt:ReservedSum"/>
												</td>
												<!--td class="b1">
													<xsl:value-of select="gclc_rslt:GuaranteeAmount/gclc_rslt:CustomsCountryCode"/>
												</td-->
											</tr>
										</xsl:for-each>
										<tr>
											<td class="b1" colspan="6">
												Общая сумма обеспечения по всем товарам, по которым осуществлен запрос на расчет суммы обеспечения
											</td>
											<td class="b1" align="center">
												<xsl:value-of select="gclc_rslt:ReservedSumAll"/>
											</td>
										</tr>
									</xsl:for-each>
								</tbody>
							</table>
							<br/>
						</xsl:if>
						<xsl:if test="gclc_rslt:GuaranteeCalculation/gclc_rslt:Obligation[grn_cat:ObligationCode != '040153' and grn_cat:ObligationCode != '040253']">
							<h2>Параметры для расчета суммы обеспечения</h2>
							<table class="soft2">
								<tbody>
									<tr>
										<td class="b1" colspan="5" align="center">
											<xsl:value-of select="gclc_rslt:GuaranteeCalculation/gclc_rslt:Obligation[grn_cat:ObligationCode = '010080']/grn_cat:ObligationName|gclc_rslt:GuaranteeCalculation/gclc_rslt:Obligation[grn_cat:ObligationCode != '010080']/grn_cat:ObligationName"/>
										</td>
									</tr>
									<tr align="center" valign="top">
										<td class="b1" style="width:20mm;">Дата расчета</td>
										<td class="b1" style="width:20mm;">№№ товара</td>
										<td class="b1" style="width:55mm;">Наименование параметров для расчета</td>
										<td class="b1" style="width:55mm;">Значения параметров (введены пользователем)</td>
										<td class="b1" style="width:20mm;">Сумма обеспечения уплаты таможенных пошлин, налогов (в рублях)</td>
									</tr>
									<xsl:for-each select="gclc_rslt:GuaranteeCalculation[gclc_rslt:Obligation/grn_cat:ObligationCode != '040153' and gclc_rslt:Obligation/grn_cat:ObligationCode != '040253']">
										<xsl:variable name="rowspan" select="count(gclc_rslt:GoodsAmount)"/>
										<tr valign="top">
											<td class="b1" align="center">
												<xsl:if test="$rowspan &gt; 1">
													<xsl:attribute name="rowspan"><xsl:value-of select="$rowspan"/></xsl:attribute>
												</xsl:if>
												<xsl:call-template name="russian_date">
													<xsl:with-param name="dateIn" select="gclc_rslt:CheckDate"/>
												</xsl:call-template>
											</td>
											<td class="b1" align="center">
												<xsl:value-of select="gclc_rslt:GoodsAmount[1]/gclc_rslt:Numeric"/>
											</td>
											<td class="b1" align="center" colspan="2" style="padding: 0px;">
												<xsl:apply-templates select="gclc_rslt:GoodsAmount[1]/gclc_rslt:CorrectedItem" mode="soft2"/>
											</td>
											<td class="b1" align="center">
												<xsl:value-of select="gclc_rslt:GoodsAmount[1]/gclc_rslt:ReservedSum"/>
											</td>
										</tr>
										<xsl:for-each select="gclc_rslt:GoodsAmount[position() &gt; 1]">
											<tr valign="top">
												<td class="b1" align="center">
													<xsl:value-of select="gclc_rslt:Numeric"/>
												</td>
												<td class="b1" align="center" colspan="2" style="padding: 0px;">
													<xsl:apply-templates select="gclc_rslt:CorrectedItem" mode="soft2"/>
												</td>
												<td class="b1" align="center">
													<xsl:value-of select="gclc_rslt:ReservedSum"/>
												</td>
											</tr>
										</xsl:for-each>
										<tr>
											<td class="b1" colspan="4">
												Общая сумма обеспечения по запросу
											</td>
											<td class="b1" align="center">
												<xsl:value-of select="gclc_rslt:ReservedSumAll"/>
											</td>
										</tr>
									</xsl:for-each>
								</tbody>
							</table>
						</xsl:if>
					</div>
				</xsl:if>
			</body>
		</html>
	</xsl:template>
	<xsl:template match="gclc_rslt:CorrectedItem" mode="soft2">
		<table style="border:0px solid white; margin:0px;min-width:110mm;max-width:110mm;">
			<tbody>
				<xsl:if test="gclc_rslt:TNVEDCode">
					<tr>
						<td class="b1" style="width:55mm;border-left:0px;">Код ТН ВЭД</td>
						<td class="b1" style="width:55mm;border-right:0px;">
							<xsl:value-of select="gclc_rslt:TNVEDCode"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="gclc_rslt:TNVEDCode">
					<tr>
						<td class="b1" style="width:55mm;border-left:0px;">Таможенная стоимость товара</td>
						<td class="b1" style="width:55mm;border-right:0px;">
							<xsl:value-of select="gclc_rslt:CustomsCost"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="gclc_rslt:RouteInfo">
					<tr>
						<td class="b1" style="width:55mm;border-left:0px;">Маршрут</td>
						<td class="b1" style="width:55mm;border-right:0px;">
							<xsl:for-each select="gclc_rslt:RouteInfo">
								<xsl:if test="position() &gt; 1">, </xsl:if>
								<xsl:value-of select="grn_cat:CountryCode"/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="gclc_rslt:GrossWeightQuantity">
					<tr>
						<td class="b1" style="width:55mm;border-left:0px;">Вес брутто</td>
						<td class="b1" style="width:55mm;border-right:0px;">
							<xsl:value-of select="gclc_rslt:GrossWeightQuantity"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="gclc_rslt:WeightQuantity">
					<tr>
						<td class="b1" style="width:55mm;border-left:0px;">Вес нетто</td>
						<td class="b1" style="width:55mm;border-right:0px;">
							<xsl:value-of select="gclc_rslt:WeightQuantity"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="gclc_rslt:NetWeightQuantity2">
					<tr>
						<td class="b1" style="width:55mm;border-left:0px;">Вес нетто без всех видов упаковки</td>
						<td class="b1" style="width:55mm;border-right:0px;">
							<xsl:value-of select="gclc_rslt:NetWeightQuantity2"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="gclc_rslt:OriginCountry">
					<tr>
						<td class="b1" style="width:55mm;border-left:0px;">Код страны происхождения</td>
						<td class="b1" style="width:55mm;border-right:0px;">
							<xsl:value-of select="gclc_rslt:OriginCountry"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="gclc_rslt:OriginCountrySign">
					<tr>
						<td class="b1" style="width:55mm;border-left:0px;">Признак страны происхождения</td>
						<td class="b1" style="width:55mm;border-right:0px;">
							<xsl:value-of select="gclc_rslt:OriginCountrySign"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="gclc_rslt:SupplementaryQuantity">
					<tr>
						<td class="b1" style="width:55mm;border-left:0px;">Кол-во в ДЕИ</td>
						<td class="b1" style="width:55mm;border-right:0px;">
							<xsl:apply-templates mode="quantity" select="gclc_rslt:SupplementaryQuantity"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="gclc_rslt:AddSupplementaryQuantity">
					<tr>
						<td class="b1" style="width:55mm;border-left:0px;">Кол-во в ЕИ, отличной от основной и дополнительной</td>
						<td class="b1" style="width:55mm;border-right:0px;">
							<xsl:for-each select="gclc_rslt:AddSupplementaryQuantity">
								<xsl:if test="position() &gt; 1">
									<br/>
								</xsl:if>
								<xsl:apply-templates select="." mode="quantity"/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="gclc_rslt:FullPartialPayFree">
					<tr>
						<td class="b1" style="width:55mm;border-left:0px;">Отметка о полном/частичном условном освобождении от уплаты таможенных пошлин, налогов при временном ввозе (допуске)</td>
						<td class="b1" style="width:55mm;border-right:0px;">
							<xsl:choose>
								<xsl:when test="gclc_rslt:FullPartialPayFree = 0">полное освобождение</xsl:when>
								<xsl:when test="gclc_rslt:FullPartialPayFree = 1">частичное освобождение</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="gclc_rslt:FullPartialPayFree"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="gclc_rslt:TemporaryStorageImportMounth">
					<tr>
						<td class="b1" style="width:55mm;border-left:0px;">Количество полных и неполных месяцев временного ввоза</td>
						<td class="b1" style="width:55mm;border-right:0px;">
							<xsl:value-of select="gclc_rslt:TemporaryStorageImportMounth"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="gclc_rslt:TobaccoCost">
					<tr>
						<td class="b1" style="width:55mm;border-left:0px;">Максимальная розничная цена всей партии табачных изделий (в руб)</td>
						<td class="b1" style="width:55mm;border-right:0px;">
							<xsl:value-of select="gclc_rslt:TobaccoCost"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="gclc_rslt:QuantityTobaccoPack">
					<tr>
						<td class="b1" style="width:55mm;border-left:0px;">Количество упаковок табачных изделий (в штуках)</td>
						<td class="b1" style="width:55mm;border-right:0px;">
							<xsl:value-of select="gclc_rslt:QuantityTobaccoPack"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="gclc_rslt:QuantityPack">
					<tr>
						<td class="b1" style="width:55mm;border-left:0px;">Количество сигарет в упаковке</td>
						<td class="b1" style="width:55mm;border-right:0px;">
							<xsl:value-of select="gclc_rslt:QuantityPack"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="gclc_rslt:Concentration">
					<tr>
						<td class="b1" style="width:55mm;border-left:0px;">Процент содержания этилового спирта</td>
						<td class="b1" style="width:55mm;border-right:0px;">
							<xsl:value-of select="gclc_rslt:Concentration"/>
						</td>
					</tr>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template mode="quantity" match="*">
		<xsl:value-of select="cat_ru:GoodsQuantity"/>
		<xsl:if test="cat_ru:MeasureUnitQualifierName">
			<xsl:text> </xsl:text>
			<xsl:value-of select="cat_ru:MeasureUnitQualifierName"/>
		</xsl:if>
		<xsl:if test="cat_ru:MeasureUnitQualifierCode">
			<xsl:text> (</xsl:text>
			<xsl:value-of select="cat_ru:MeasureUnitQualifierCode"/>
			<xsl:text>)</xsl:text>
		</xsl:if>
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
	<xsl:template name="date_time">
		<xsl:param name="dateTimeIn"/>
		<xsl:call-template name="russian_date">
			<xsl:with-param name="dateIn" select="substring($dateTimeIn,1,10)"/>
		</xsl:call-template>
		<xsl:text> </xsl:text>
		<xsl:value-of select="substring($dateTimeIn,12,5)"/>
	</xsl:template>
	<xsl:template match="gclc_rslt:TotalAmount | gclc_rslt:TotalDeltaAmount">
		<tr>
			<td align="center" class="b1">
				<xsl:value-of select="grn_cat:CUCustomsPaymentCode"/>
			</td>
			<td align="right" class="b1">
				<xsl:value-of select="grn_cat:Amount"/>
			</td>
		</tr>
	</xsl:template>
	<xsl:template name="distinctCodes">
		<xsl:param name="goods"/>
		<xsl:variable name="allcodes">
			<xsl:for-each select="$goods//grn_cat:CUCustomsPaymentCode[parent::gclc_rslt:GuaranteeAmount or parent::gclc_rslt:CheckedAmount]">
				<xsl:copy>
					<xsl:apply-templates select="@*|node()"/>
				</xsl:copy>
			</xsl:for-each>
		</xsl:variable>
		<xsl:for-each select="msxsl:node-set($allcodes)/*[not(.=preceding::*)]">
			<xsl:sort select="."/>
			<xsl:copy>
				<xsl:apply-templates select="@*|node()"/>
			</xsl:copy>
		</xsl:for-each>
	</xsl:template>
	<xsl:template name="CustomsPaymentCode">
		<xsl:param name="code"/>
		<xsl:param name="goods"/>
		<xsl:variable name="absent">
			<xsl:value-of select="$goods/gclc_rslt:CheckedAmount[grn_cat:CUCustomsPaymentCode = $code]/gclc_rslt:Absent"/>
		</xsl:variable>
		<td class="b1" align="center">
			<xsl:value-of select="$code"/>
			<xsl:choose>
				<xsl:when test="$absent='true' or $absent='1' or $absent='t' or $absent='TRUE'">
					<br/>
					<font style="font-weight:bold;color:red;">ставка не актуальна по НСИ</font>
				</xsl:when>
			</xsl:choose>
		</td>
		<td class="b1" align="right">
			<xsl:for-each select="$goods/gclc_rslt:GuaranteeAmount[grn_cat:CUCustomsPaymentCode = $code]/grn_cat:Amount">
				<xsl:if test="position() != 1"><br/></xsl:if>
				<xsl:value-of select="."/>
			</xsl:for-each>
			<!--xsl:apply-templates select="$goods/gclc_rslt:GuaranteeAmount[grn_cat:CUCustomsPaymentCode = $code]/grn_cat:Amount"/-->
		</td>
		<td class="b1" align="right">
			<xsl:for-each select="$goods/gclc_rslt:CheckedAmount[grn_cat:CUCustomsPaymentCode = $code]/grn_cat:Amount">
				<xsl:if test="position() != 1"><br/></xsl:if>
				<xsl:value-of select="."/>
			</xsl:for-each>
			<!--xsl:apply-templates select="$goods/gclc_rslt:CheckedAmount[grn_cat:CUCustomsPaymentCode = $code]/grn_cat:Amount"/-->
		</td>
		<td class="b1" align="right">
			<xsl:for-each select="$goods/gclc_rslt:DeltaAmount[grn_cat:CUCustomsPaymentCode = $code]/grn_cat:Amount">
				<xsl:if test="position() != 1"><br/></xsl:if>
				<xsl:value-of select="."/>
			</xsl:for-each>
			<!--xsl:apply-templates select="$goods/gclc_rslt:DeltaAmount[grn_cat:CUCustomsPaymentCode = $code]/grn_cat:Amount"/-->
		</td>
		<td class="b1">
			<xsl:for-each select="$goods/gclc_rslt:GuaranteeAmount[grn_cat:CUCustomsPaymentCode = $code]">
				<xsl:if test="position() != 1"><br/></xsl:if>
				<xsl:apply-templates select="." mode="rate"/>
			</xsl:for-each>
			<!--xsl:apply-templates mode="rate" select="$goods/gclc_rslt:GuaranteeAmount[grn_cat:CUCustomsPaymentCode = $code]"/-->
		</td>
		<td class="b1">
			<xsl:for-each select="$goods/gclc_rslt:CheckedAmount[grn_cat:CUCustomsPaymentCode = $code]">
				<xsl:if test="position() != 1"><br/></xsl:if>
				<xsl:apply-templates select="." mode="rate"/>
			</xsl:for-each>
			<!--xsl:apply-templates mode="rate" select="$goods/gclc_rslt:CheckedAmount[grn_cat:CUCustomsPaymentCode = $code]"/-->
		</td>
	</xsl:template>
	<xsl:template match="gclc_rslt:GoodsAmount">
		<!--xsl:variable name="rowCount" select="count(gclc_rslt:GuaranteeAmount) + 1"/-->
		<xsl:variable name="currentGoods" select="."/>
		<xsl:variable name="distinctCodes">
			<xsl:call-template name="distinctCodes">
				<xsl:with-param name="goods" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<xsl:variable name="add_rowForCorrectedItem">
			<xsl:choose>
				<xsl:when test="gclc_rslt:CorrectedItem">1</xsl:when>
				<xsl:otherwise>0</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<xsl:variable name="add_rowForPreviousOU">
			<xsl:choose>
				<xsl:when test="gclc_rslt:PreviousOU">1</xsl:when>
				<xsl:otherwise>0</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<xsl:variable name="add_rowForReservedSum">
			<xsl:choose>
				<xsl:when test="gclc_rslt:ReservedSum">1</xsl:when>
				<xsl:otherwise>0</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<xsl:variable name="rowCount" select="count(msxsl:node-set($distinctCodes)/*) + 1 + $add_rowForCorrectedItem + $add_rowForPreviousOU + $add_rowForReservedSum"/>
		<tr valign="top">
			<td class="b1" rowspan="{$rowCount}" align="center">
				<xsl:value-of select="gclc_rslt:Numeric"/>
			</td>
			<td class="b1" rowspan="{$rowCount}" align="center">
				<xsl:value-of select="gclc_rslt:NumericDT"/>
			</td>
			<td class="b1" rowspan="{$rowCount}" align="center">
				<xsl:value-of select="gclc_rslt:TNVEDCode"/>
			</td>
			<!--xsl:apply-templates select="gclc_rslt:GuaranteeAmount[1]"/-->
			<xsl:call-template name="CustomsPaymentCode">
				<xsl:with-param name="code" select="msxsl:node-set($distinctCodes)/*[1]"/>
				<xsl:with-param name="goods" select="$currentGoods"/>
			</xsl:call-template>
		</tr>
		<xsl:for-each select="msxsl:node-set($distinctCodes)/*[position() &gt; 1]">
			<tr valign="top">
				<xsl:call-template name="CustomsPaymentCode">
					<xsl:with-param name="code" select="."/>
					<xsl:with-param name="goods" select="$currentGoods"/>
				</xsl:call-template>
			</tr>
		</xsl:for-each>
		<!--xsl:for-each select="gclc_rslt:GuaranteeAmount[position() &gt; 1]">
			<tr>
				<xsl:apply-templates select="."/>
			</tr>
		</xsl:for-each-->
		<tr>
			<td class="b1" style="background-color:#ccc;" align="center">Итого:</td>
			<td class="b1" style="background-color:#ccc;" align="right">
				<xsl:value-of select="format-number(sum(gclc_rslt:GuaranteeAmount/grn_cat:Amount),'#.00')"/>
			</td>
			<td class="b1" style="background-color:#ccc;" align="right">
				<xsl:value-of select="format-number(sum(gclc_rslt:CheckedAmount/grn_cat:Amount),'#.00')"/>
			</td>
			<td class="b1" style="background-color:#ccc;" align="right">
				<xsl:value-of select="format-number(sum(gclc_rslt:DeltaAmount/grn_cat:Amount),'#.00')"/>
			</td>
			<td class="b1" style="background-color:#ccc;"/>
			<td class="b1" style="background-color:#ccc;"/>
		</tr>
		<xsl:if test="gclc_rslt:CorrectedItem">
			<tr>
				<td colspan="6" align="left" class="b1">
					<xsl:apply-templates select="gclc_rslt:CorrectedItem"/>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="gclc_rslt:PreviousOU">
			<tr>
				<td colspan="6" align="left" class="b1">
					<xsl:text>Ранее зарезервированные суммы обеспечения:</xsl:text>
					<br/>
					<xsl:variable name="cnt_PreviousOU">
						<xsl:value-of select="count(gclc_rslt:PreviousOU)"/>
					</xsl:variable>
					<xsl:for-each select="gclc_rslt:PreviousOU">
						<xsl:if test="$cnt_PreviousOU &gt; 1">
							<xsl:value-of select="concat(position(),') ')"/>
						</xsl:if>
						<xsl:apply-templates select="."/>
						<xsl:if test="position()!=last()">
							<br/>
						</xsl:if>
					</xsl:for-each>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="gclc_rslt:ReservedSum">
			<tr>
				<td colspan="6" align="left" class="b1">
					<xsl:text>Общая сумма обеспечения по товару, предполагаемая к резевированию по текущему расчету:</xsl:text>
					<br/>
					<xsl:value-of select="translate(translate(format-number(gclc_rslt:ReservedSum, '#,###.00'),',',' '),'.',',')"/>
				</td>
			</tr>
		</xsl:if>
	</xsl:template>
	<!-- gclc_rslt:PreviousOUType -->
	<xsl:template match="gclc_rslt:PreviousOU">
		<xsl:if test="gclc_rslt:IDOU">
			<xsl:text>Уникальный идентификатор документа расчета: </xsl:text>
			<xsl:value-of select="gclc_rslt:IDOU"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:NumOU">
			<xsl:text>; № п/п расчета: </xsl:text>
			<xsl:value-of select="gclc_rslt:NumOU"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:Numeric">
			<xsl:text>; № п/п товара в предшествующем расчете: </xsl:text>
			<xsl:value-of select="gclc_rslt:Numeric"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:NumericDT">
			<xsl:text>; № товара в ДТ/ТД: </xsl:text>
			<xsl:value-of select="gclc_rslt:NumericDT"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:DeltaAmount">
			<xsl:text>;</xsl:text>
			<br/>
			<xsl:text>Суммы обеспечения по видам платежей: </xsl:text>
			<br/>
			<xsl:for-each select="gclc_rslt:DeltaAmount">
				<xsl:text>Код вида платежа: </xsl:text>
				<xsl:value-of select="grn_cat:CUCustomsPaymentCode"/>
				<xsl:text>, Сумма: </xsl:text>
				<xsl:value-of select="translate(translate(format-number(grn_cat:Amount, '#,###.00'),',',' '),'.',',')"/>
				<xsl:text> (</xsl:text>
				<xsl:value-of select="grn_cat:CurrencyCode"/>
				<xsl:text>)</xsl:text>
				<xsl:if test="position()!=last()">
					<br/>
				</xsl:if>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="gclc_rslt:ReservedSum">
			<br/>
			<xsl:text>Общая сумма обеспечения по товару, зарезервированная по предшествующему расчету: </xsl:text>
			<xsl:value-of select="translate(translate(format-number(gclc_rslt:ReservedSum, '#,###.00'),',',' '),'.',',')"/>
		</xsl:if>
	</xsl:template>
	<!-- gclc_rslt:GuaranteeGoodsType -->
	<xsl:template match="gclc_rslt:CorrectedItem">
		<xsl:text>Данные по товару и платежам по нему из документа расчета должностного лица: </xsl:text>
		<br/>
		<xsl:if test="gclc_rslt:Numeric">
			<xsl:text>№ товара п/п: </xsl:text>
			<xsl:value-of select="gclc_rslt:Numeric"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:Numeric">
			<xsl:text>; № товара в ДТ/ТД: </xsl:text>
			<xsl:value-of select="gclc_rslt:NumericDT"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:TNVEDCode">
			<xsl:text>; Код товара по ТН ВЭД ЕАЭС: </xsl:text>
			<xsl:value-of select="gclc_rslt:TNVEDCode"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:OriginCountry">
			<xsl:text>; Код страны происхождения: </xsl:text>
			<xsl:value-of select="gclc_rslt:OriginCountry"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:OriginCountrySign">
			<xsl:text>; Признак страны происхождения - коэффициент, применяющийся к базовой ставке ввозной таможенной пошлины: </xsl:text>
			<xsl:value-of select="gclc_rslt:OriginCountrySign"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:WeightQuantity">
			<xsl:text>; Вес товара, нетто (кг): </xsl:text>
			<xsl:value-of select="gclc_rslt:WeightQuantity"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:NetWeightQuantity2">
			<xsl:text>; Вес товара, нетто без учета всех видов упаковки (кг): </xsl:text>
			<xsl:value-of select="gclc_rslt:NetWeightQuantity2"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:GrossWeightQuantity">
			<xsl:text>; Вес товара, брутто (кг): </xsl:text>
			<xsl:value-of select="gclc_rslt:GrossWeightQuantity"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:ObligationCode">
			<xsl:text>; Код обязательства: </xsl:text>
			<xsl:value-of select="gclc_rslt:ObligationCode"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:AdditionalCheckSign">
			<xsl:text>; Признак дополнительной проверки для кода обязательства 040440: </xsl:text>
			<xsl:choose>
				<xsl:when test="gclc_rslt:AdditionalCheckSign='1'">стоимость+код ТН ВЭД ЕАЭС</xsl:when>
				<xsl:when test="gclc_rslt:AdditionalCheckSign='2'">стоимость+страна происхождения</xsl:when>
				<xsl:when test="gclc_rslt:AdditionalCheckSign='3'">страна происхождения+код ТН ВЭД ЕАЭС</xsl:when>
				<xsl:when test="gclc_rslt:AdditionalCheckSign='4'">стоимость+страна происхождения+код ТН ВЭД ЕАЭС</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="gclc_rslt:AdditionalCheckSign"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:if>
		<xsl:if test="gclc_rslt:SupplementaryQuantity">
			<xsl:text>; Кол-во товара в доп. ед. изм.: </xsl:text>
			<xsl:apply-templates select="gclc_rslt:SupplementaryQuantity"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:AddSupplementaryQuantity">
			<xsl:text>; Кол-во товара в ед. изм., отличной от осн. и доп.: </xsl:text>
			<xsl:for-each select="gclc_rslt:AddSupplementaryQuantity">
				<xsl:apply-templates select="."/>
				<xsl:if test="position()!=last()">; </xsl:if>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="gclc_rslt:Preferencii">
			<xsl:text>; Преференции (виды льгот): </xsl:text>
			<xsl:text>Таможенные сборы -  </xsl:text>
			<xsl:value-of select="gclc_rslt:Preferencii/catESAD_cu:CustomsTax"/>
			<xsl:text>, Таможенная пошлина -  </xsl:text>
			<xsl:value-of select="gclc_rslt:Preferencii/catESAD_cu:CustomsDuty"/>
			<xsl:text>, Акцизы -  </xsl:text>
			<xsl:value-of select="gclc_rslt:Preferencii/catESAD_cu:Excise"/>
			<xsl:text>, Налог на добавленную стоимость -  </xsl:text>
			<xsl:value-of select="gclc_rslt:Preferencii/catESAD_cu:Rate"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:FullPartialPayFree">
			<xsl:text>; Отметка о полном/частичном условном освобождении от уплаты таможенных пошлин, налогов при временном ввозе (допуске): </xsl:text>
			<xsl:choose>
				<xsl:when test="gclc_rslt:FullPartialPayFree='0'">полное освобождение</xsl:when>
				<xsl:when test="gclc_rslt:FullPartialPayFree='1'">частичное освобождение</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="gclc_rslt:FullPartialPayFree"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:if>
		<xsl:if test="gclc_rslt:TemporaryStorageImportMounth">
			<xsl:text>; Количество полных и неполных месяцев временного ввоза: </xsl:text>
			<xsl:apply-templates select="gclc_rslt:TemporaryStorageImportMounth"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:Cost">
			<xsl:text>; Цена товара: </xsl:text>
			<xsl:apply-templates select="gclc_rslt:Cost"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:CustomsCost">
			<xsl:text>; Таможенная стоимость товара: </xsl:text>
			<xsl:value-of select="translate(gclc_rslt:CustomsCost, '.', ',')"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:CostCurrencyCode">
			<xsl:text>; Валюта стоимости товара: </xsl:text>
			<xsl:value-of select="gclc_rslt:CostCurrencyCode"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:TobaccoCost">
			<xsl:text>; Максимальная розничная цена всей партии табачных изделий (для зависящих от неё ставок платежей): </xsl:text>
			<xsl:value-of select="translate(gclc_rslt:TobaccoCost, '.', ',')"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:TobaccoMax">
			<xsl:text>; Максимальная розничная цена упаковки табачных изделий: </xsl:text>
			<xsl:value-of select="translate(gclc_rslt:TobaccoMax, '.', ',')"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:QuantityTobaccoPack">
			<xsl:text>; Кол-во упаковок табачных изделий (в штуках): </xsl:text>
			<xsl:value-of select="gclc_rslt:QuantityTobaccoPack"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:QuantityPack">
			<xsl:text>; Количество сигарет в упаковке: </xsl:text>
			<xsl:value-of select="gclc_rslt:QuantityPack"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:Concentration">
			<xsl:text>; Процент содержания этилового спирта: </xsl:text>
			<xsl:value-of select="translate(gclc_rslt:Concentration, '.', ',')"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:RouteInfo">
			<xsl:text>; Маршрут перевозки при транзите: </xsl:text>
			<xsl:for-each select="gclc_rslt:RouteInfo">
				<xsl:if test="grn_cat:NumPP">
					<xsl:value-of select="grn_cat:NumPP"/>
					<xsl:text>. </xsl:text>
					<xsl:value-of select="grn_cat:CountryCode"/>
				</xsl:if>
				<xsl:if test="position()!=last()">, </xsl:if>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="gclc_rslt:CorrectedAmount">
			<br/>
			<xsl:text>Суммы начисленных таможенных платежей по виду (из документа расчета): </xsl:text>
			<br/>
			<xsl:variable name="cnt_CorrectedAmount">
				<xsl:value-of select="count(gclc_rslt:CorrectedAmount)"/>
			</xsl:variable>
			<xsl:for-each select="gclc_rslt:CorrectedAmount">
				<xsl:if test="$cnt_CorrectedAmount &gt; 1">
					<xsl:value-of select="concat(position(),') ')"/>
				</xsl:if>
				<xsl:apply-templates select="."/>
				<xsl:if test="position()!=last()">
					<br/>
				</xsl:if>
			</xsl:for-each>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа gclc_rslt:GoodsAmountKindType -->
	<xsl:template match="gclc_rslt:CorrectedAmount">
		<xsl:text>Сумма: </xsl:text>
		<xsl:value-of select="translate(grn_cat:Amount, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="grn_cat:CurrencyCode"/>
		<xsl:text>; Код вида платежа: </xsl:text>
		<xsl:value-of select="grn_cat:CUCustomsPaymentCode"/>
		<xsl:if test="gclc_rslt:Rate">
			<xsl:text>; Ставка: </xsl:text>
			<xsl:value-of select="translate(gclc_rslt:Rate, '.', ',')"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:RateTypeCode">
			<xsl:text>; Вид ставки: </xsl:text>
			<xsl:choose>
				<xsl:when test="gclc_rslt:RateTypeCode='%'">адвалорная</xsl:when>
				<xsl:when test="gclc_rslt:RateTypeCode='S'">признак сборов для РК</xsl:when>
				<xsl:when test="gclc_rslt:RateTypeCode='*'">специфическая</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="gclc_rslt:RateTypeCode"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:if>
		<xsl:if test="gclc_rslt:RateCurrencyCode">
			<xsl:text>; Валюта  (специфическая ставка): </xsl:text>
			<xsl:value-of select="gclc_rslt:RateCurrencyCode"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:RateTNVEDQualifierCode">
			<xsl:text>; Код ед. изм. ставки (специфическая ставка): </xsl:text>
			<xsl:value-of select="gclc_rslt:RateTNVEDQualifierCode"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:WeightingFactor">
			<xsl:text>; Весовой коэффициент ед. изм. (специфическая ставка): </xsl:text>
			<xsl:value-of select="translate(gclc_rslt:WeightingFactor, '.', ',')"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:WeightType">
			<xsl:text>;Тип веса, как основы начисления (специфическая ставка): </xsl:text>
			<xsl:choose>
				<xsl:when test="gclc_rslt:WeightType='1'">вес НЕТТО</xsl:when>
				<xsl:when test="gclc_rslt:WeightType='2'">чистый вес НЕТТО</xsl:when>
				<xsl:when test="gclc_rslt:WeightType='3'">вес БРУТТО</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="gclc_rslt:WeightType"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:if>
		<xsl:if test="gclc_rslt:ComparisonOperationsSign">
			<xsl:text>; Знак операции сравнения: </xsl:text>
			<xsl:choose>
				<xsl:when test="gclc_rslt:ComparisonOperationsSign='1'">меньше</xsl:when>
				<xsl:when test="gclc_rslt:ComparisonOperationsSign='2'">больше</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="gclc_rslt:ComparisonOperationsSign"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:if>
		<xsl:if test="gclc_rslt:Rate2">
			<xsl:text>; Ставка: </xsl:text>
			<xsl:value-of select="translate(gclc_rslt:Rate2, '.', ',')"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:RateTypeCode2">
			<xsl:text>; Вид ставки: </xsl:text>
			<xsl:choose>
				<xsl:when test="gclc_rslt:RateTypeCode2='%'">адвалорная</xsl:when>
				<xsl:when test="gclc_rslt:RateTypeCode2='S'">признак сборов для РК</xsl:when>
				<xsl:when test="gclc_rslt:RateTypeCode2='*'">специфическая</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="gclc_rslt:RateTypeCode2"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:if>
		<xsl:if test="gclc_rslt:RateCurrencyCode2">
			<xsl:text>; Валюта (специфическая ставка): </xsl:text>
			<xsl:value-of select="gclc_rslt:RateCurrencyCode2"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:RateTNVEDQualifierCode2">
			<xsl:text>; Код ед. изм. ставки (специфическая ставка): </xsl:text>
			<xsl:value-of select="gclc_rslt:RateTNVEDQualifierCode2"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:WeightingFactor2">
			<xsl:text>; Весовой коэффициент ед. изм. (специфическая ставка): </xsl:text>
			<xsl:value-of select="translate(gclc_rslt:WeightingFactor2, '.', ',')"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:WeightType2">
			<xsl:text>;Тип веса, как основы начисления (специфическая ставка): </xsl:text>
			<xsl:choose>
				<xsl:when test="gclc_rslt:WeightType2='1'">вес НЕТТО</xsl:when>
				<xsl:when test="gclc_rslt:WeightType2='2'">чистый вес НЕТТО</xsl:when>
				<xsl:when test="gclc_rslt:WeightType2='3'">вес БРУТТО</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="gclc_rslt:WeightType2"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:if>
		<xsl:if test="gclc_rslt:OperationsSign">
			<xsl:text>; Знак операции: </xsl:text>
			<xsl:value-of select="gclc_rslt:OperationsSign"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:Rate3">
			<xsl:text>; Ставка: </xsl:text>
			<xsl:value-of select="translate(gclc_rslt:Rate3, '.', ',')"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:RateTypeCode3">
			<xsl:text>; Вид ставки: </xsl:text>
			<xsl:choose>
				<xsl:when test="gclc_rslt:RateTypeCode3='%'">адвалорная</xsl:when>
				<xsl:when test="gclc_rslt:RateTypeCode3='*'">специфическая</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="gclc_rslt:RateTypeCode3"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:if>
		<xsl:if test="gclc_rslt:RateCurrencyCode3">
			<xsl:text>; Валюта (специфическая ставка): </xsl:text>
			<xsl:value-of select="gclc_rslt:RateCurrencyCode3"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:RateTNVEDQualifierCode3">
			<xsl:text>; Код ед. изм. ставки (специфическая ставка): </xsl:text>
			<xsl:value-of select="gclc_rslt:RateTNVEDQualifierCode3"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:WeightingFactor3">
			<xsl:text>; Весовой коэффициент ед. изм. (специфическая ставка): </xsl:text>
			<xsl:value-of select="translate(gclc_rslt:WeightingFactor3, '.', ',')"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:WeightType3">
			<xsl:text>;Тип веса, как основы начисления (специфическая ставка): </xsl:text>
			<xsl:choose>
				<xsl:when test="gclc_rslt:WeightType3='1'">вес НЕТТО</xsl:when>
				<xsl:when test="gclc_rslt:WeightType3='2'">чистый вес НЕТТО</xsl:when>
				<xsl:when test="gclc_rslt:WeightType3='3'">вес БРУТТО</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="gclc_rslt:WeightType3"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:if>
		<xsl:if test="gclc_rslt:ComparisonResult">
			<xsl:text>; Результат выполнения операции сравнения: </xsl:text>
			<xsl:choose>
				<xsl:when test="gclc_rslt:ComparisonResult='1' or gclc_rslt:ComparisonResult='true' or gclc_rslt:ComparisonResult='t' or gclc_rslt:ComparisonResult='True' or gclc_rslt:ComparisonResult='TRUE'">ИСТИНА</xsl:when>
				<xsl:otherwise>ЛОЖЬ</xsl:otherwise>
			</xsl:choose>
		</xsl:if>
		<xsl:if test="gclc_rslt:RateUseDate">
			<xsl:text>; Дата применения ставки таможенного платежа: </xsl:text>
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="gclc_rslt:RateUseDate"/>
			</xsl:call-template>
		</xsl:if>
		<xsl:if test="gclc_rslt:CustomsCountryCode">
			<xsl:text>; Страна применения ставки: </xsl:text>
			<xsl:value-of select="gclc_rslt:CustomsCountryCode"/>
		</xsl:if>
		<xsl:if test="gclc_rslt:Absent">
			<font style="font-weight:bold;color:red;">
				<xsl:text> Признак отсутствия этой ставки в НСИ при перерасчете: </xsl:text>
				<xsl:choose>
					<xsl:when test="gclc_rslt:Absent='1' or gclc_rslt:Absent='true' or gclc_rslt:Absent='t' or gclc_rslt:Absent='True' or gclc_rslt:Absent='TRUE'">Есть</xsl:when>
					<xsl:otherwise>Нет</xsl:otherwise>
				</xsl:choose>
			</font>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа gclc_rslt:CostType -->
	<xsl:template match="gclc_rslt:Cost">
		<xsl:text>цена за ед. товара: </xsl:text>
		<xsl:value-of select="translate(gclc_rslt:UnitPrice, '.', ',')"/>
		<xsl:text>, код валюты котировки цены: </xsl:text>
		<xsl:value-of select="gclc_rslt:CurrencyCode"/>
		<xsl:text>, ед.изм.: </xsl:text>
		<xsl:value-of select="gclc_rslt:MeasureUnitQualifierName"/>
		<xsl:if test="gclc_rslt:MeasureUnitQualifierCode">
			<xsl:text> (</xsl:text>
			<xsl:value-of select="gclc_rslt:MeasureUnitQualifierCode"/>
			<xsl:text>)</xsl:text>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:SupplementaryQuantityType -->
	<xsl:template match="gclc_rslt:SupplementaryQuantity|gclc_rslt:AddSupplementaryQuantity">
		<xsl:value-of select="translate(cat_ru:GoodsQuantity, '.', ',')"/>
		<xsl:if test="cat_ru:MeasureUnitQualifierName">
			<xsl:text> </xsl:text>
			<xsl:value-of select="cat_ru:MeasureUnitQualifierName"/>
		</xsl:if>
		<xsl:if test="cat_ru:MeasureUnitQualifierCode">
			<xsl:text> (</xsl:text>
			<xsl:value-of select="cat_ru:MeasureUnitQualifierCode"/>
			<xsl:text>)</xsl:text>
		</xsl:if>
	</xsl:template>
	<!--xsl:template match="gclc_rslt:GuaranteeAmount">
		<xsl:variable name="keyCode" select="grn_cat:CUCustomsPaymentCode"/>
		<td class="b1" align="center">
			<xsl:value-of select="$keyCode"/>
		</td>
		<td class="b1" align="right">
			<xsl:value-of select="grn_cat:Amount"/>
		</td>
		<td class="b1" align="right">
			<xsl:value-of select="../gclc_rslt:CheckedAmount[grn_cat:CUCustomsPaymentCode = $keyCode]/grn_cat:Amount"/>
		</td>
		<td class="b1" align="right">
			<xsl:value-of select="../gclc_rslt:DeltaAmount[grn_cat:CUCustomsPaymentCode = $keyCode]/grn_cat:Amount"/>
		</td>
		<td class="b1">
			<xsl:apply-templates mode="rate" select="."/>
		</td>
		<td class="b1">
			<xsl:apply-templates mode="rate" select="../gclc_rslt:CheckedAmount[grn_cat:CUCustomsPaymentCode = $keyCode][1]"/>
		</td>
	</xsl:template-->
	<xsl:template match="*" mode="rate">
		<!--xsl:if test="gclc_rslt:RateTypeCode='%' or not(gclc_rslt:Rate2)"-->
		<xsl:apply-templates mode="rate1" select="."/>
		<xsl:if test="gclc_rslt:Rate3">
			<xsl:if test="gclc_rslt:OperationsSign='+' or not(gclc_rslt:OperationsSign)"> + </xsl:if>
			<xsl:if test="gclc_rslt:OperationsSign='-'">- </xsl:if>
			<xsl:apply-templates mode="rate3" select="."/>
		</xsl:if>
		<xsl:if test="gclc_rslt:Rate2">
			<xsl:if test="gclc_rslt:ComparisonOperationsSign='1' or not(gclc_rslt:ComparisonOperationsSign)">, но не менее </xsl:if>
			<xsl:if test="gclc_rslt:ComparisonOperationsSign='2'">, но не более </xsl:if>
			<xsl:apply-templates mode="rate2" select="."/>
		</xsl:if>
		<!--/xsl:if-->
		<!--xsl:if test="gclc_rslt:RateTypeCode2='%'">
			<xsl:apply-templates mode="rate2" select="."/>
			<xsl:if test="gclc_rslt:Rate">
				<xsl:if test="gclc_rslt:ComparisonOperationsSign='1' or not(gclc_rslt:ComparisonOperationsSign)">, но не менее </xsl:if>
				<xsl:if test="gclc_rslt:ComparisonOperationsSign='2'">, но не более </xsl:if>
				<xsl:apply-templates mode="rate1" select="."/>
			</xsl:if>
		</xsl:if-->
		<xsl:if test="gclc_rslt:CustomsCountryCode">
			<br/>код страны применения ставки: <xsl:value-of select="gclc_rslt:CustomsCountryCode"/>
			<br/>
		</xsl:if>
		<!--	<xsl:if test="gclc_rslt:Absent">
			<br/>признак отсутствия этой ставки в НСИ при расчете: 
				<xsl:choose>
					<xsl:when test="gclc_rslt:Absent='true' or gclc_rslt:Absent='1' or gclc_rslt:Absent='t' or gclc_rslt:Absent='TRUE'">Есть</xsl:when>
					<xsl:otherwise>Нет</xsl:otherwise>
				</xsl:choose>
		</xsl:if>  -->
	</xsl:template>
	<!-- Шаблон для ставки 1-->
	<xsl:template match="*" mode="rate1">
		<xsl:variable name="rateval">
			<xsl:choose>
				<xsl:when test="gclc_rslt:Rate or gclc_rslt:Rate!=''">
					<xsl:value-of select="gclc_rslt:Rate"/>
				</xsl:when>
				<xsl:otherwise>0</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<xsl:value-of select="format-number($rateval,'0.######')"/>
		<xsl:choose>
			<xsl:when test="gclc_rslt:RateTypeCode='%'">%</xsl:when>
			<xsl:when test="gclc_rslt:RateTypeCode!='%' or not(gclc_rslt:RateTypeCode)">
				<xsl:choose>
					<xsl:when test="gclc_rslt:RateCurrencyCode">
						<xsl:text> </xsl:text>
						<xsl:apply-templates select="gclc_rslt:RateCurrencyCode"/>
						<xsl:if test="gclc_rslt:RateTNVEDQualifierCode">
							<xsl:text> за </xsl:text>
							<xsl:value-of select="gclc_rslt:WeightingFactor"/>
							<xsl:text> </xsl:text>
							<xsl:apply-templates select="gclc_rslt:RateTNVEDQualifierCode"/>
							<xsl:if test="gclc_rslt:WeightingFactor">
								<xsl:text> (тип веса: </xsl:text>
								<xsl:choose>
									<xsl:when test="gclc_rslt:WeightingFactor='1'">вес НЕТТО</xsl:when>
									<xsl:when test="gclc_rslt:WeightingFactor='2'">чистый вес НЕТТО</xsl:when>
									<xsl:when test="gclc_rslt:WeightingFactor='3'">вес БРУТТО</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="gclc_rslt:WeightingFactor"/>
									</xsl:otherwise>
								</xsl:choose>
								<xsl:text>)</xsl:text>
							</xsl:if>
						</xsl:if>
					</xsl:when>
					<xsl:otherwise>%</xsl:otherwise>
				</xsl:choose>
			</xsl:when>
		</xsl:choose>
	</xsl:template>
	<!-- Шаблон для ставки 2-->
	<xsl:template match="*" mode="rate2">
		<xsl:value-of select="format-number(gclc_rslt:Rate2,'0.######')"/>
		<xsl:choose>
			<xsl:when test="gclc_rslt:RateTypeCode2='%'">%</xsl:when>
			<xsl:when test="gclc_rslt:RateTypeCode2!='%' or not(gclc_rslt:RateTypeCode2)">
				<xsl:choose>
					<xsl:when test="gclc_rslt:RateCurrencyCode2">
						<xsl:text> </xsl:text>
						<xsl:apply-templates select="gclc_rslt:RateCurrencyCode2"/>
						<xsl:if test="gclc_rslt:RateTNVEDQualifierCode2">
							<xsl:text> за </xsl:text>
							<xsl:value-of select="gclc_rslt:WeightingFactor2"/>
							<xsl:text> </xsl:text>
							<xsl:apply-templates select="gclc_rslt:RateTNVEDQualifierCode2"/>
							<xsl:if test="gclc_rslt:WeightingFactor2">
								<xsl:text> (тип веса: </xsl:text>
								<xsl:choose>
									<xsl:when test="gclc_rslt:WeightingFactor2='1'">вес НЕТТО</xsl:when>
									<xsl:when test="gclc_rslt:WeightingFactor2='2'">чистый вес НЕТТО</xsl:when>
									<xsl:when test="gclc_rslt:WeightingFactor2='3'">вес БРУТТО</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="gclc_rslt:WeightingFactor2"/>
									</xsl:otherwise>
								</xsl:choose>
								<xsl:text>)</xsl:text>
							</xsl:if>
						</xsl:if>
					</xsl:when>
					<xsl:otherwise>%</xsl:otherwise>
				</xsl:choose>
			</xsl:when>
		</xsl:choose>
	</xsl:template>
	<!-- Шаблон для ставки 3-->
	<xsl:template match="*" mode="rate3">
		<xsl:value-of select="format-number(gclc_rslt:Rate3,'0.######')"/>
		<xsl:choose>
			<xsl:when test="gclc_rslt:RateTypeCode3='%'">%</xsl:when>
			<xsl:when test="gclc_rslt:RateTypeCode3!='%' or not(gclc_rslt:RateTypeCode3)">
				<xsl:choose>
					<xsl:when test="gclc_rslt:RateCurrencyCode3">
						<xsl:text> </xsl:text>
						<xsl:apply-templates select="gclc_rslt:RateCurrencyCode3"/>
						<xsl:if test="gclc_rslt:RateTNVEDQualifierCode3">
							<xsl:text> за </xsl:text>
							<xsl:value-of select="gclc_rslt:WeightingFactor3"/>
							<xsl:text> </xsl:text>
							<xsl:apply-templates select="gclc_rslt:RateTNVEDQualifierCode3"/>
							<xsl:if test="gclc_rslt:WeightingFactor3">
								<xsl:text> (тип веса: </xsl:text>
								<xsl:choose>
									<xsl:when test="gclc_rslt:WeightingFactor3='1'">вес НЕТТО</xsl:when>
									<xsl:when test="gclc_rslt:WeightingFactor3='2'">чистый вес НЕТТО</xsl:when>
									<xsl:when test="gclc_rslt:WeightingFactor3='3'">вес БРУТТО</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="gclc_rslt:WeightingFactor3"/>
									</xsl:otherwise>
								</xsl:choose>
								<xsl:text>)</xsl:text>
							</xsl:if>
						</xsl:if>
					</xsl:when>
					<xsl:otherwise>%</xsl:otherwise>
				</xsl:choose>
			</xsl:when>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="gclc_rslt:RateCurrencyCode|gclc_rslt:RateCurrencyCode2|gclc_rslt:RateCurrencyCode3">
		<xsl:choose>
			<xsl:when test=".='643'">RUB</xsl:when>
			<xsl:when test=".='840'">USD</xsl:when>
			<xsl:when test=".='978'">EUR</xsl:when>
			<xsl:otherwise>
				<xsl:text>(код:</xsl:text>
				<xsl:value-of select="."/>
				<xsl:text>) </xsl:text>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="gclc_rslt:RateTNVEDQualifierCode|gclc_rslt:RateTNVEDQualifierCode2|gclc_rslt:RateTNVEDQualifierCode3">
		<xsl:choose>
			<xsl:when test=".='006'">МЕТР</xsl:when>
			<xsl:when test=".='055'">КВАДРАТНЫЙ МЕТР</xsl:when>
			<xsl:when test=".='111'">КУБИЧЕСКИЙ САНТИМЕТР</xsl:when>
			<xsl:when test=".='112'">ЛИТР</xsl:when>
			<xsl:when test=".='113'">КУБИЧЕСКИЙ МЕТР</xsl:when>
			<xsl:when test=".='114'">1000 КУБИЧЕСКИХ МЕТРОВ</xsl:when>
			<xsl:when test=".='117'">ТОННУ ПОЛНОЙ МАССЫ</xsl:when>
			<xsl:when test=".='118'">КУБИЧЕСКИЙ МЕТР ПОЛНОГО ОБЪЕМА КУЗОВА</xsl:when>
			<xsl:when test=".='130'">1000 ЛИТРОВ</xsl:when>
			<xsl:when test=".='162'">МЕТРИЧЕСКИЙ КАРАТ</xsl:when>
			<xsl:when test=".='163'">ГРАММ</xsl:when>
			<xsl:when test=".='166'">КИЛОГРАММ</xsl:when>
			<xsl:when test=".='168'">ТОННУ ВЕСА НЕТТО</xsl:when>
			<xsl:when test=".='185'">ГРУЗОПОДЪЕМНОСТЬ В ТОННАХ</xsl:when>
			<xsl:when test=".='214'">КИЛОВАТТ</xsl:when>
			<xsl:when test=".='246'">1000 КИЛОВАТТ В ЧАС</xsl:when>
			<xsl:when test=".='251'">ЛОШАДИНУЮ СИЛУ</xsl:when>
			<xsl:when test=".='305'">КЮРИ</xsl:when>
			<xsl:when test=".='306'">ГРАММ ДЕЛЯЩИХСЯ ИЗОТОПОВ</xsl:when>
			<xsl:when test=".='715'">ПАРУ</xsl:when>
			<xsl:when test=".='796'">ШТУКУ</xsl:when>
			<xsl:when test=".='797'">СТО ШТУК</xsl:when>
			<xsl:when test=".='798'">ТЫСЯЧУ ШТУК</xsl:when>
			<xsl:when test=".='831'">ЛИТР ЧИСТОГО (100%) СПИРТА</xsl:when>
			<xsl:when test=".='841'">КИЛОГРАММ ПЕРОКСИДА ВОДОРОДА</xsl:when>
			<xsl:when test=".='845'">КИЛОГРАММ СУХОГО НА 90% ВЕЩЕСТВА</xsl:when>
			<xsl:when test=".='852'">КИЛОГРАММ ОКСИДА КАЛИЯ</xsl:when>
			<xsl:when test=".='859'">КИЛОГРАММ ГИДРОКСИДА КАЛИЯ</xsl:when>
			<xsl:when test=".='861'">КИЛОГРАММ АЗОТА</xsl:when>
			<xsl:when test=".='863'">КИЛОГРАММ ГИДРОКСИДА НАТРИЯ</xsl:when>
			<xsl:when test=".='865'">КИЛОГРАММ ПЯТИОКСИДА ФОСФОРА</xsl:when>
			<xsl:when test=".='867'">КИЛОГРАММ УРАНА</xsl:when>
			<xsl:otherwise>
				<xsl:text>(код ед.изм.:</xsl:text>
				<xsl:value-of select="."/>
				<xsl:text>)</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
</xsl:stylesheet>
