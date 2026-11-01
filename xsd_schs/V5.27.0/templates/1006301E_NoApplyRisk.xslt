<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.27.0" xmlns:nar="urn:customs.ru:Information:CustomsDocuments:NoApplyRisk:5.27.0">
	<!--Предложение о не применении мер по минимизации рисков, предусмотренных профилями рисков, или применении мер по минимизации рисков не в соответствии с характеристиками и примечаниями, предусмотренными профилями рисков-->
	<!-- Шаблон для типа NoApplyRiskType -->
	<xsl:template match="//*[local-name()='NoApplyRisk']//*" priority="-1">
		<xsl:variable name="xpath">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="current()"/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath}">
			<xsl:apply-templates/>
		</element>
	</xsl:template>
	<xsl:template name="get_xpath">
		<xsl:param name="node" select="."/>
		<xsl:variable name="xpath">
			<xsl:for-each select="$node/ancestor-or-self::*">
				<xsl:variable name="name">
					<xsl:value-of select="name()"/>
				</xsl:variable>
				<xsl:variable name="pos">
					<xsl:value-of select="count(node()/parent::*/preceding-sibling::*[name()=$name])"/>
				</xsl:variable>
				<xsl:choose>
					<xsl:when test="position()=last()">
						<xsl:value-of select="concat($name,'[',$pos,']')"/>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="concat($name,'[',$pos,']','/')"/>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:for-each>
		</xsl:variable>
		<xsl:value-of select="$xpath"/>
	</xsl:template>
	<xsl:template match="nar:NoApplyRisk">
		<html>
			<head>
				<style>
			body {
			background: #cccccc;
			}

			div
			{
			/*white-space: nowrap;*/
			}

			div.page {
			width: 180mm;
			margin: 10px auto;
			margin-top: 6pt;
			margin-bottom: 6pt;
			padding: 10mm;
			padding-left: 20mm;
			background: #ffffff;
			border: solid 1pt #000000;
			page-break-after: always;
			}

			.marg-top
			{
			margin-top:5mm;
			}

			table
			{
			width: 100%;
            table-layout: fixed;			
			word-wrap: break-word;
			border: 0;
			empty-cells: show;
			border-collapse: collapse;
			margin-top: 1px;
			}

			table.border tr td
			{
			border: 1px solid windowtext;
			}

			.graph {
			font-family: Arial;
			font-size: 10pt;
			}

			.value
			{
			border-bottom: solid 1px black;
			font-style: italic;
			}

			div.title, tr.title td { font-weight:bold;  }
			.bordered { border-collapse: collapse; }
			td.bordered
			{
			border: solid 1px windowtext;
			}

			.border_bottom
			{
			border-bottom: 1px solid black;
			}

			.graphMain
			{
			font-family: Arial;
			font-size: 11pt;
			}

			.graphLittle 
			{
			font-family: Arial;
			font-size: 7pt;
			vertical-align:top;
			text-align: center;
			}
	
			.graphDelim 
			{
			font-family: Arial;
			font-size: 4pt;
			}

			td.graphMain
			{
			vertical-align:top;
			}
			td.value.graphMain
			{
			vertical-align:top;
			}

			.graphHeader
			{
			font-family: Arial;
			font-size: 11pt;
			font-weight:bold;
			}

			td.graphHeader
			{
			vertical-align:top;
			}
			td.value.graphHeader
			{
			vertical-align:bottom;
			}

			.normal
			{
			font-size: 11pt;
			font-family:Arial;
			}			

			.bold
			{
			font-weight: bold;
			font-family:Arial;
			font-size: 9pt;
			}			

			.italic
			{
			font-style: italic;
			font-family:Arial;
			font-size: 11pt;
			}		
			
			.delim {
				height: 7pt;
			}

			.delim_3 {
				height: 3pt;
			}

		</style>
			</head>
			<body>
				<div class="page">
					<table class="graphMain">
						<tbody align="center">
							<tr>
								<td width="30%"/>
								<td class="bordered" width="15%">Текущий статус</td>
								<td class="bordered" width="25%">
									<xsl:choose>
										<xsl:when test="nar:Status='0'">
											<xsl:text>Зарегистрировано</xsl:text>
										</xsl:when>
										<xsl:when test="nar:Status='1'">
											<xsl:text>На рассмотрении</xsl:text>
										</xsl:when>
										<xsl:when test="nar:Status='2'">
											<xsl:text>Согласовано</xsl:text>
										</xsl:when>
										<xsl:when test="nar:Status='3'">
											<xsl:text>Не согласовано</xsl:text>
										</xsl:when>
										<xsl:when test="nar:Status='4'">
											<xsl:text>На доработке</xsl:text>
										</xsl:when>
									</xsl:choose>
								</td>
								<td class="bordered" width="20%">
									<xsl:call-template name="date_time">
										<xsl:with-param name="dateTimeIn" select="nar:StatusDate"/>
									</xsl:call-template>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<br/>
					<table>
						<tbody align="left" class="graphMain">
							<tr align="center" class="graphHeader">
								<td>ПРЕДЛОЖЕНИЕ № <xsl:apply-templates select="nar:RegNum" mode="GTDID"/>
									<br/>о <span class="border_bottom">неприменении мер </span>по минимизации рисков, предусмотренных профилями рисков, или <span class="border_bottom">применении мер </span>по минимизации рисков <span class="border_bottom">не в соответствии </span>с характеристиками и примечаниями, предусмотренными <span class="border_bottom">профилями рисков</span>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
									<br/>
								</td>
							</tr>
							<tr>
								<td style="text-align: justify; text-indent: 5%">В соответствии с пунктом 114 Тактики применения таможенными органами системы управления рисками, утвержденной приказом ФТС России от 15 марта 2021 г. № 200дсп, предлагаю:</td>
							</tr>
							<tr>
								<td>
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<table align="left" class="graphMain">
										<tbody>
											<tr>
												<td valign="bottom" class="border_bottom" width="39%">
													<b>меру по минимизации риска</b>
												</td>
												<td width="2%"/>
												<td valign="bottom" width="10%" class="bordered">
													<table>
														<tbody>
															<tr>
																<td align="center">
																	<xsl:apply-templates select="nar:ActionCode"/>
																</td>
															</tr>
														</tbody>
													</table>
												</td>
												<td width="2%"/>
												<td style="text-align: justify" class="bordered" width="45%">
													<xsl:apply-templates select="nar:ActionName"/>
												</td>
												<td valign="bottom" width="2%">, </td>
											</tr>
											<tr>
												<td class="graphLittle"/>
												<td class="graphLittle"/>
												<td class="graphLittle">(код меры)</td>
												<td class="graphLittle"/>
												<td class="graphLittle">(наименование меры по минимизации риска)</td>
												<td class="graphLittle"/>
											</tr>
											<tr>
												<td colspan="6">
													<br/>
												</td>
											</tr>
											<tr align="left">
												<td valign="bottom" class="border_bottom" colspan="3">
													<b>предусмотренную профилем(ями) риска(ов) №</b>
												</td>
												<td/>
												<td style="text-align: justify" class="bordered">
													<xsl:for-each select="nar:RevealledRisks">
														<xsl:apply-templates mode="RevealledRisks" select="."/>
														<xsl:if test="position()!=last()">, </xsl:if>
													</xsl:for-each>
												</td>
												<td valign="bottom" width="2%">, </td>
											</tr>
										</tbody>
									</table>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<table class="graphMain">
										<tbody>
											<tr>
												<td width="18%"/>
												<td width="3%"/>
												<td width="55%"/>
												<td width="1%"/>
												<td width="20%"/>
												<td width="1%"/>
											</tr>
											<tr>
												<td/>
												<td align="center" class="bordered">
													<xsl:choose>
														<xsl:when test="nar:NonActionType='0'">
															<b>x</b>
														</xsl:when>
														<xsl:otherwise> &#160;</xsl:otherwise>
													</xsl:choose>
												</td>
												<td colspan="4">
													<b> - не применять</b>
												</td>
											</tr>
											<tr>
												<td colspan="6">
													<br/>
												</td>
											</tr>
											<tr>
												<td/>
												<td align="center" class="bordered">
													<xsl:choose>
														<xsl:when test="nar:NonActionType='1'">
															<b>x</b>
														</xsl:when>
														<xsl:otherwise> &#160;</xsl:otherwise>
													</xsl:choose>
												</td>
												<td colspan="4">
													<b> - применять не в соответствии с характеристиками и </b>
												</td>
											</tr>
											<tr>
												<td/>
												<td colspan="5">
													<b>примечаниями, предусмотренными прифилем(лями) риска(ов)</b>
												</td>
											</tr>
											<tr>
												<td class="border_bottom" colspan="6"/>
											</tr>
											<tr>
												<td colspan="6" class="graphLittle">(выбрать знаком Х одно из значений)</td>
											</tr>
											<tr>
												<td colspan="6">
													<br/>
												</td>
											</tr>
											<tr>
												<td valign="bottom">
													<b>в отношении:</b>
												</td>
												<td align="center" class="bordered">
													<xsl:choose>
														<xsl:when test="(nar:Consigment = '1' or not(nar:Consigment)) and nar:GoodsNumeric='0'">
															<b>x</b>
														</xsl:when>
														<xsl:otherwise> &#160;</xsl:otherwise>
													</xsl:choose>
												</td>
												<td colspan="4">
													<b> - всей товарной партии</b>
												</td>
											</tr>
											<tr>
												<td class="border_bottom"/>
												<td valign="bottom" class="border_bottom" align="center">
													<table class="graphMain">
														<tbody>
															<tr>
																<td class="bordered" align="center">
																	<xsl:choose>
																		<xsl:when test="nar:GoodsNumeric">
																			<b>x</b>
																		</xsl:when>
																		<xsl:otherwise> &#160;</xsl:otherwise>
																	</xsl:choose>
																</td>
															</tr>
														</tbody>
													</table>
												</td>
												<td valign="bottom" class="border_bottom">
													<b> - отдельных товаров</b> (номер(а) товара(ов)<sup class="graphLittle">1</sup>
												</td>
												<td/>
												<td class="bordered">
													<xsl:for-each select="nar:GoodsNumeric">
														<xsl:apply-templates select="."/>
														<xsl:if test="position()!=last()">, </xsl:if>
													</xsl:for-each>
												</td>
												<td valign="bottom">, </td>
											</tr>
											<tr>
												<td class="graphLittle" colspan="3">(выбрать знаком Х одно из значений)</td>
												<td/>
												<td class="graphLittle">(номер(а) товара(ов)</td>
											</tr>
										</tbody>
									</table>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<b>перемещаемых по:</b>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<table class="graphMain">
										<tbody>
											<tr>
												<td width="43%"/>
												<td width="2%"/>
												<td width="10%"/>
												<td width="1%"/>
												<td width="43%"/>
												<td width="1%"/>
											</tr>
											<tr>
												<td class="border_bottom">таможенному документу</td>
												<td/>
												<td align="center" class="bordered">
													<xsl:apply-templates select="nar:CustDocumentModeCode"/>
												</td>
												<td/>
												<td align="center" class="bordered">
													<xsl:for-each select="nar:CustomsDocument">
														<xsl:apply-templates mode="CustomsDoc" select="."/>
													</xsl:for-each>
												</td>
												<td valign="bottom">,</td>
											</tr>
											<tr>
												<td/>
												<td/>
												<td align="center" class="graphLittle">(код вида документа)</td>
												<td/>
												<td align="center" class="graphLittle">(номер документа)</td>
												<td/>
											</tr>
											<tr>
												<td colspan="6">
													<br/>
												</td>
											</tr>
											<tr>
												<td class="border_bottom">транспортному(ым) документу(ам)</td>
												<td/>
												<td align="center" class="bordered">
													<xsl:apply-templates select="nar:PresentedDocumentModeCode"/>
												</td>
												<td/>
												<td align="center" class="bordered">
													<xsl:if test="nar:TrDocument/cat_ru:PrDocumentNumber">№ <xsl:apply-templates select="nar:TrDocument/cat_ru:PrDocumentNumber"/>
													</xsl:if>
													<xsl:if test="nar:TrDocument/cat_ru:PrDocumentDate"> от <xsl:call-template name="russian_date">
															<xsl:with-param select="nar:TrDocument/cat_ru:PrDocumentDate" name="dateIn"/>
														</xsl:call-template>
													</xsl:if>
												</td>
												<td>,</td>
											</tr>
											<tr>
												<td/>
												<td/>
												<td align="center" class="graphLittle">(код вида документа)</td>
												<td/>
												<td align="center" class="graphLittle">(дата и номер документа)</td>
												<td/>
											</tr>
											<tr>
												<td colspan="6">
													<br/>
												</td>
											</tr>
											<tr>
												<td valign="bottom" class="border_bottom">
													<b>с использованием транспортного средства международной перевозки</b>
												</td>
												<td/>
												<td valign="bottom">
													<table class="graphMain">
														<tbody>
															<tr>
																<td class="bordered" align="center">
																	<xsl:choose>
																		<xsl:when test="nar:TransportModeCode">
																			<xsl:apply-templates select="nar:TransportModeCode"/>
																		</xsl:when>
																		<xsl:otherwise>&#160;</xsl:otherwise>
																	</xsl:choose>
																</td>
															</tr>
														</tbody>
													</table>
												</td>
												<td/>
												<td valign="bottom">
													<table class="graphMain">
														<tbody>
															<tr>
																<td class="bordered" align="center">
																	<xsl:choose>
																		<xsl:when test="nar:TransportIdentifier">
																			<xsl:for-each select="nar:TransportIdentifier">
																				<xsl:apply-templates select="."/>
																				<xsl:if test="position()!=last()">, </xsl:if>
																			</xsl:for-each>
																		</xsl:when>
																		<xsl:otherwise>&#160;</xsl:otherwise>
																	</xsl:choose>
																</td>
															</tr>
														</tbody>
													</table>
												</td>
												<td valign="bottom">,</td>
											</tr>
											<tr>
												<td/>
												<td/>
												<td align="center" class="graphLittle">(код вида транспорта)</td>
												<td/>
												<td align="center" class="graphLittle">(регистрационный номер транспортного средства, контейнера, ж/д вагона)</td>
												<td/>
											</tr>
										</tbody>
									</table>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
								</td>
							</tr>
							<tr>
								<td class="bordered">
									<b>Описание причин целесообразности подготовки предложения</b>
								</td>
							</tr>
							<tr>
								<td style="text-align: justify" class="bordered">
									<xsl:apply-templates select="nar:Reason"/>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<table class="graphMain">
										<tbody>
											<tr>
												<td width="88%" style="text-align: justify" class="border_bottom">Код причины неприменения мер по минимизации рисков, предусмотренных профилями рисков, или применения мер по минимизации рисков не в соответствии с характеристиками и примечаниями, предусмотренными профилями рисков<br/>
												</td>
												<td width="2%"/>
												<td valign="bottom" align="center" class="bordered" width="10%">
													<xsl:apply-templates select="nar:NonActionCode"/>
												</td>
											</tr>
											<tr>
												<td/>
												<td/>
												<td align="center" class="graphLittle">(код)</td>
											</tr>
										</tbody>
									</table>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
								</td>
							</tr>
							<tr>
								<td class="bordered">
									<b>Сведения о мерах, принятых в целях обеспечения применения меры по минимизации риска</b>
								</td>
							</tr>
							<tr>
								<td style="text-align: justify" class="bordered">
									<xsl:apply-templates select="nar:Action"/>&#160;</td>
							</tr>
							<tr>
								<td>
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<table class="graphMain">
										<tbody>
											<tr>
												<td width="95%"/>
												<td width="2%"/>
												<td width="3%"/>
											</tr>
											<tr>
												<td colspan="3" style="text-align: justify">Признак подготовки предложения таможенным органом, отличным от таможенного органа, в регионе деятельности которого осуществляется</td>
											</tr>
											<tr>
												<td style="text-align: justify">декларирование товаров</td>
												<td width="2%"/>
												<td align="center" class="bordered" width="3%">
													<xsl:choose>
														<xsl:when test="nar:TUV='true' or nar:TUV='t' or nar:TUV='1'">
															<b>x</b>
														</xsl:when>
														<xsl:otherwise> &#160;</xsl:otherwise>
													</xsl:choose>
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
								<td class="bordered">
									<table class="graphMain">
										<tbody>
											<tr>
												<td width="2%"/>
												<td width="31%"/>
												<td width="2%"/>
												<td width="41%"/>
												<td width="2%"/>
												<td width="20%"/>
												<td width="2%"/>
											</tr>
											<tr>
												<td colspan="7" class="border_bottom">
													<b>Сведения о должностном лице таможенного органа, подготовившем предложение</b>
												</td>
											</tr>
											<tr>
												<td colspan="7">
													<br/>
													<br/>
												</td>
											</tr>
											<tr>
												<td/>
												<td align="center" valign="bottom" class="border_bottom">
													<xsl:apply-templates select="nar:OfferPerson/cat_ru:PersonPost"/>
												</td>
												<td/>
												<td align="center" valign="bottom" class="border_bottom">
													<xsl:apply-templates select="nar:OfferPerson/cat_ru:PersonSurname"/><xsl:text> </xsl:text><xsl:apply-templates select="nar:OfferPerson/cat_ru:PersonName"/>
													<xsl:if test="nar:OfferPerson/cat_ru:PersonMiddleName"><br/></xsl:if>
													<xsl:apply-templates select="nar:OfferPerson/cat_ru:PersonMiddleName"/>
												</td>
												<td/>
												<td align="center" valign="bottom" class="border_bottom">
													<xsl:apply-templates select="nar:OfferPerson/nar:LNP"/>
													<xsl:if test="nar:OfferPerson/nar:LNPCustomsCode">
														<xsl:text> (код ТО: </xsl:text>
														<xsl:apply-templates select="nar:OfferPerson/nar:LNPCustomsCode"/>
														<xsl:text>)</xsl:text>
													</xsl:if>
												</td>
												<td/>
											</tr>
											<tr>
												<td/>
												<td class="graphLittle">(наименование должности должностного лица таможенного органа)</td>
												<td/>
												<td class="graphLittle">(фамилия и инициалы должностного лица таможенного органа)  </td>
												<td/>
												<td class="graphLittle">(номер ЛНП)</td>
												<td/>
											</tr>
											<tr>
												<td colspan="7">
													<br/>
												</td>
											</tr>
											<tr>
												<td colspan="3"/>
												<td align="center" colspan="3" class="border_bottom">
													<xsl:call-template name="date_time">
														<xsl:with-param name="dateTimeIn" select="nar:OfferPerson/nar:StatusDate"/>
													</xsl:call-template>
												</td>
												<td/>
											</tr>
											<tr>
												<td colspan="3"/>
												<td colspan="3" class="graphLittle">(дата и время направления предложения должностному лицу таможенного органа, уполномоченному на рассмотрение предложений)</td>
												<td/>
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
								<td class="bordered">
									<table class="graphMain">
										<tbody>
											<tr>
												<td width="2%"/>
												<td width="30%"/>
												<td width="2%"/>
												<td width="42%"/>
												<td width="2%"/>
												<td width="20%"/>
												<td width="2%"/>
											</tr>
											<tr>
												<td colspan="7" class="border_bottom">
													<b>Сведения об уполномоченном должностном лице таможенного органа, рассмотревшем предложение, и принятом им решении</b>
												</td>
											</tr>
											<tr>
												<td colspan="7">
													<br/>
													<br/>
												</td>
											</tr>
											<tr>
												<td/>
												<td valign="bottom" align="center" class="border_bottom">
													<xsl:apply-templates select="nar:CoordPerson/cat_ru:PersonPost"/>
												</td>
												<td/>
												<td valign="bottom" align="center" class="border_bottom">
													<xsl:apply-templates select="nar:CoordPerson/cat_ru:PersonSurname"/><xsl:text> </xsl:text><xsl:apply-templates select="nar:CoordPerson/cat_ru:PersonName"/>
													<xsl:if test="nar:CoordPerson/cat_ru:PersonMiddleName"><br/></xsl:if>
													<xsl:apply-templates select="nar:CoordPerson/cat_ru:PersonMiddleName"/>
												</td>
												<td/>
												<td valign="bottom" align="center" class="border_bottom">
													<xsl:apply-templates select="nar:CoordPerson/nar:LNP"/>
													<xsl:if test="nar:CoordPerson/nar:LNPCustomsCode">
														<xsl:text> (код ТО: </xsl:text>
														<xsl:apply-templates select="nar:CoordPerson/nar:LNPCustomsCode"/>
														<xsl:text>)</xsl:text>
													</xsl:if>
												</td>
												<td/>
											</tr>
											<tr>
												<td/>
												<td class="graphLittle">(наименование должности должностного лица таможенного органа)</td>
												<td/>
												<td class="graphLittle">(фамилия и инициалы должностного лица таможенного органа)  </td>
												<td/>
												<td class="graphLittle">(номер ЛНП)</td>
												<td/>
											</tr>
											<tr>
												<td colspan="7">
													<br/>
													<br/>
												</td>
											</tr>
											<tr>
												<td colspan="3"/>
												<td align="center" class="border_bottom">
													<xsl:choose>
														<xsl:when test="nar:CoordPerson/nar:CurDecision/nar:Decision='0'">не согласовано (требуется применение ММР)</xsl:when>
														<xsl:when test="nar:CoordPerson/nar:CurDecision/nar:Decision='1'">согласовано</xsl:when>
														<xsl:when test="nar:CoordPerson/nar:CurDecision/nar:Decision='2'">требуется доработка</xsl:when>
													</xsl:choose>
												</td>
												<td/>
												<td valign="bottom" align="center" colspan="3" class="border_bottom">
													<xsl:call-template name="date_time">
														<xsl:with-param name="dateTimeIn" select="nar:CoordPerson/nar:CurDecision/nar:StatusDate"/>
													</xsl:call-template>
												</td>
												<td/>
											</tr>
											<tr>
												<td colspan="3"/>
												<td class="graphLittle">(сведения о принятом решении)</td>
												<td/>
												<td class="graphLittle" colspan="3">(дата и время принятия решения)</td>
												<td/>
											</tr>
											<xsl:if test="nar:CoordPerson/nar:CurDecision/nar:DecisionText">
												<tr>
													<td colspan="6">
														<b>Причины принятия решения: </b> <xsl:apply-templates select="nar:CoordPerson/nar:CurDecision/nar:DecisionText"/>
													</td>
												</tr>
											</xsl:if>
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
								<td class="bordered">
									<table class="graphMain">
										<tbody>
											<tr>
												<td width="2%"/>
												<td width="30%"/>
												<td width="2%"/>
												<td width="42%"/>
												<td width="2%"/>
												<td width="20%"/>
												<td width="2%"/>
											</tr>
											<tr>
												<td colspan="7" class="border_bottom">
													<b>История принятых уполномоченным должностным лицом таможенного органа, рассмотревшем предложение, решений</b>
												</td>
											</tr>
											<tr>
												<td colspan="7">
													<br/>
													<br/>
												</td>
											</tr>
											<xsl:for-each select="nar:CoordPerson/nar:HistoryDecision">
												<xsl:if test="position()!=1">
													<tr>
														<td colspan="7">
															<br/>
															<br/>
														</td>
													</tr>
												</xsl:if>
												<tr>
													<td/>
													<td align="center" colspan="3" class="border_bottom">
														<xsl:choose>
															<xsl:when test="nar:Decision='0'">не согласовано (требуется применение ММР)</xsl:when>
															<xsl:when test="nar:Decision='1'">согласовано</xsl:when>
															<xsl:when test="nar:Decision='2'">требуется доработка</xsl:when>
															<xsl:when test="nar:Decision='3'">доработка возможна/доработано</xsl:when>
															<xsl:when test="nar:Decision='4'">доработка невозможна</xsl:when>
														</xsl:choose>
													</td>
													<td/>
													<td valign="bottom" align="center" colspan="3" class="border_bottom">
														<xsl:call-template name="date_time">
															<xsl:with-param name="dateTimeIn" select="nar:StatusDate"/>
														</xsl:call-template>
													</td>
													<td/>
												</tr>
												<tr>
													<td/>
													<td colspan="3" class="graphLittle">(сведения о принятом решении)</td>
													<td/>
													<td class="graphLittle" colspan="3">(дата и время принятия решения)</td>
													<td/>
												</tr>
												<xsl:if test="nar:DecisionText">
													<tr>
														<td colspan="6">
															<b>Причины принятия решения: </b> <xsl:apply-templates select="nar:DecisionText"/>
														</td>
													</tr>
												</xsl:if>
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
							<xsl:if test="nar:TUV='true' or nar:TUV='t' or nar:TUV='1'">
								<tr>
									<td class="bordered">
										<table class="graphMain">
											<tbody>
												<tr>
													<td width="2%"/>
													<td width="30%"/>
													<td width="2%"/>
													<td width="42%"/>
													<td width="2%"/>
													<td width="20%"/>
													<td width="2%"/>
												</tr>
												<tr>
													<td colspan="7" class="border_bottom">
														<b>Сведения об уполномоченном  должностном лице таможенного органа (в регионе деятельности которого осуществляется декларирование товаров), рассмотревшем предложение, и принятом им решении</b>
													</td>
												</tr>
												<tr>
													<td colspan="7">
														<br/>
														<br/>
													</td>
												</tr>
												<tr>
													<td/>
													<td valign="bottom" align="center" class="border_bottom">
														<xsl:apply-templates select="nar:CustomsDeclPerson/cat_ru:PersonPost"/>
													</td>
													<td/>
													<td valign="bottom" align="center" class="border_bottom">
														<xsl:apply-templates select="nar:CustomsDeclPerson/cat_ru:PersonSurname"/><xsl:text> </xsl:text><xsl:apply-templates select="nar:CustomsDeclPerson/cat_ru:PersonName"/>
														<xsl:if test="nar:CustomsDeclPerson/cat_ru:PersonMiddleName"><br/></xsl:if>
														<xsl:apply-templates select="nar:CustomsDeclPerson/cat_ru:PersonMiddleName"/>
													</td>
													<td/>
													<td valign="bottom" align="center" class="border_bottom">
														<xsl:apply-templates select="nar:CustomsDeclPerson/nar:LNP"/>
														<xsl:if test="nar:CustomsDeclPerson/nar:LNPCustomsCode">
															<xsl:text> (код ТО: </xsl:text>
															<xsl:apply-templates select="nar:CustomsDeclPerson/nar:LNPCustomsCode"/>
															<xsl:text>)</xsl:text>
														</xsl:if>
													</td>
													<td/>
												</tr>
												<tr>
													<td/>
													<td class="graphLittle">(наименование должности должностного лица таможенного органа)</td>
													<td/>
													<td class="graphLittle">(фамилия и инициалы должностного лица таможенного органа)  </td>
													<td/>
													<td class="graphLittle">(номер ЛНП)</td>
													<td/>
												</tr>
												<tr>
													<td colspan="7">
														<br/>
														<br/>
													</td>
												</tr>
												<tr>
													<td colspan="3"/>
													<td align="center" class="border_bottom">
														<xsl:choose>
															<xsl:when test="nar:CustomsDeclPerson/nar:CurDecision/nar:Decision='0'">не согласовано (требуется применение ММР)</xsl:when>
															<xsl:when test="nar:CustomsDeclPerson/nar:CurDecision/nar:Decision='1'">согласовано</xsl:when>
															<xsl:when test="nar:CustomsDeclPerson/nar:CurDecision/nar:Decision='2'">требуется доработка</xsl:when>
														</xsl:choose>
													</td>
													<td/>
													<td valign="bottom" align="center" colspan="3" class="border_bottom">
														<xsl:call-template name="date_time">
															<xsl:with-param name="dateTimeIn" select="nar:CustomsDeclPerson/nar:CurDecision/nar:StatusDate"/>
														</xsl:call-template>
													</td>
													<td/>
												</tr>
												<tr>
													<td colspan="3"/>
													<td class="graphLittle">(сведения о принятом решении)</td>
													<td/>
													<td class="graphLittle" colspan="3">(дата и время принятия решения)</td>
													<td/>
												</tr>
												<xsl:if test="nar:CustomsDeclPerson/nar:CurDecision/nar:DecisionText">
													<tr>
														<td colspan="6">
															<b>Причины принятия решения: </b> <xsl:apply-templates select="nar:CustomsDeclPerson/nar:CurDecision/nar:DecisionText"/>
														</td>
													</tr>
												</xsl:if>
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
									<td class="bordered">
										<table class="graphMain">
											<tbody>
												<tr>
													<td width="2%"/>
													<td width="30%"/>
													<td width="2%"/>
													<td width="42%"/>
													<td width="2%"/>
													<td width="20%"/>
													<td width="2%"/>
												</tr>
												<tr>
													<td colspan="7" class="border_bottom">
														<b>История принятых уполномоченным должностным лицом таможенного органа (в регионе деятельности которого осуществляется декларирование товаров), рассмотревшем предложение, решений</b>
													</td>
												</tr>
												<tr>
													<td colspan="7">
														<br/>
														<br/>
													</td>
												</tr>
												<xsl:for-each select="nar:CustomsDeclPerson/nar:HistoryDecision">
													<xsl:if test="position()!=1">
														<tr>
															<td colspan="7">
																<br/>
																<br/>
															</td>
														</tr>
													</xsl:if>
													<tr>
														<td/>
														<td align="center" colspan="3" class="border_bottom">
															<xsl:choose>
																<xsl:when test="nar:Decision='0'">не согласовано (требуется применение ММР)</xsl:when>
																<xsl:when test="nar:Decision='1'">согласовано</xsl:when>
																<xsl:when test="nar:Decision='2'">требуется доработка</xsl:when>
																<xsl:when test="nar:Decision='3'">доработка возможна/доработано</xsl:when>
																<xsl:when test="nar:Decision='4'">доработка невозможна</xsl:when>
															</xsl:choose>
														</td>
														<td/>
														<td valign="bottom" align="center" colspan="3" class="border_bottom">
															<xsl:call-template name="date_time">
																<xsl:with-param name="dateTimeIn" select="nar:StatusDate"/>
															</xsl:call-template>
														</td>
														<td/>
													</tr>
													<tr>
														<td/>
														<td colspan="3" class="graphLittle">(сведения о принятом решении)</td>
														<td/>
														<td class="graphLittle" colspan="3">(дата и время принятия решения)</td>
														<td/>
													</tr>
													<xsl:if test="nar:DecisionText">
														<tr>
															<td colspan="6">
																<b>Причины принятия решения: </b> <xsl:apply-templates select="nar:DecisionText"/>
															</td>
														</tr>
													</xsl:if>
												</xsl:for-each>
											</tbody>
										</table>
									</td>
								</tr>
							</xsl:if>
							<tr>
								<td>
									<table class="graphMain">
										<tbody>
											<tr>
												<td width="30%" class="border_bottom">
													<br/>
													<br/>
												</td>
												<td width="70%"/>
											</tr>
											<tr>
												<td style="text-align: justify; text-indent: 5%" colspan="2" class="graphLittle" align="left">
													<sup>1</sup>Сведения о номере товара(ов) указываются в случаях, когда структурой таможенного документа предусмотрена нумерация товаров по порядку.</td>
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
	<xsl:template match="*" mode="RevealledRisks">
		<xsl:apply-templates select="nar:TerrActionCode"/>/<xsl:apply-templates select="nar:CustomsActionCode"/>/<xsl:call-template name="gtd_date">
			<xsl:with-param name="dateIn" select="nar:RiskProfileRegDate"/>
		</xsl:call-template>/<xsl:apply-templates select="nar:RiskProfileNumber"/>(<xsl:apply-templates select="nar:RiskProfileNumberVersion"/>)</xsl:template>
	<xsl:template match="*" mode="GTDID">
		<xsl:apply-templates select="cat_ru:CustomsCode"/>/<xsl:call-template name="gtd_date">
			<xsl:with-param name="dateIn" select="cat_ru:RegistrationDate"/>
		</xsl:call-template>/<xsl:apply-templates select="cat_ru:GTDNumber"/>
	</xsl:template>
	<xsl:template match="*" mode="CustomsDoc">
		<xsl:for-each select="nar:DTRegNum">
			<xsl:apply-templates select="." mode="GTDID"/>
		</xsl:for-each>
		<xsl:for-each select="nar:TDRegNum">
			<xsl:apply-templates select="." mode="GTDID"/>
		</xsl:for-each>
		<xsl:for-each select="nar:AppRelNum">
			<xsl:apply-templates select="." mode="GTDID"/>
			<xsl:if test="nar:AddNumber">/<xsl:apply-templates select="nar:AddNumber"/>
			</xsl:if>
		</xsl:for-each>
		<xsl:for-each select="nar:MPORegNum">
			<xsl:apply-templates select="nar:Number"/>
			<xsl:if test="nar:MPONumber">/<xsl:apply-templates select="nar:MPONumber"/>
			</xsl:if>
		</xsl:for-each>
		<xsl:for-each select="nar:TIRIdDetails">
			<xsl:apply-templates select="catESAD_cu:TIRSeries"/>
			<xsl:apply-templates select="catESAD_cu:TIRID"/>
		</xsl:for-each>
		<xsl:for-each select="nar:DTMDocDetails">
			<xsl:apply-templates select="cat_ru:CustomsCode"/>/<xsl:call-template name="gtd_date">
				<xsl:with-param name="dateIn" select="cat_ru:RegistrationDate"/>
			</xsl:call-template>/<xsl:apply-templates select="catESAD_cu:TransportModeCode"/>
			<xsl:apply-templates select="cat_ru:GTDNumber"/>
		</xsl:for-each>
		<xsl:for-each select="nar:PassengerRegNum">
			<xsl:apply-templates select="." mode="GTDID"/>
		</xsl:for-each>
		<xsl:for-each select="nar:TransportPP">
			<xsl:apply-templates select="." mode="GTDID"/>
		</xsl:for-each>
		<xsl:for-each select="nar:ExpressNumber">
			<xsl:apply-templates select="." mode="GTDID"/>
		</xsl:for-each>
		<xsl:for-each select="nar:OtherDoc">
			<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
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
				<span class="normal">
					<xsl:value-of select="substring($dateIn,9,2)"/>
				</span>
				<span class="normal">.</span>
				<span class="normal">
					<xsl:value-of select="substring($dateIn,6,2)"/>
				</span>
				<span class="normal">.</span>
				<span class="normal">
					<xsl:value-of select="substring($dateIn,1,4)"/>
				</span>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template name="Date">
		<xsl:param name="date"/>
		<table>
			<tbody align="center" class="graphMain">
				<tr>
					<td width="2%" align="right">" </td>
					<td width="13%" class="border_bottom">
						<xsl:value-of select="substring($date,9,2)"/>
					</td>
					<td width="5%" align="left"> "</td>
					<td width="2%"> </td>
					<td width="48%" class="border_bottom">
						<xsl:variable name="month" select="substring($date, 6, 2)"/>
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
						</xsl:choose> 					
					</td>
					<td width="5%"> </td>
					<td width="9%" align="right">
						<xsl:value-of select="substring($date,1,2)"/>
					</td>
					<td width="9%" class="border_bottom" align="left">
						<xsl:value-of select="substring($date,3,2)"/>
					</td>
					<td width="2%"> </td>
					<td width="5%"> г.</td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template name="date_time">
		<xsl:param name="dateTimeIn"/>
		<xsl:call-template name="russian_date">
			<xsl:with-param name="dateIn" select="substring($dateTimeIn,1,10)"/>
		</xsl:call-template>
		<xsl:text> </xsl:text>
		<xsl:value-of select="substring($dateTimeIn,12,5)"/>
	</xsl:template>
</xsl:stylesheet>
