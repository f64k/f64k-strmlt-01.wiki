<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exri="urn:customs.ru:Information:CustomsDocuments:ExpertiseResultsInformation:5.24.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:ns1="urn:customs.ru:Information:CustomsDocuments:ExpertiseResultsInformation:5.24.0">
	<!-- Шаблон для типа ExpertiseResultsInformationType -->
	<xsl:template match="exri:ExpertiseResultsInformation">
		<xsl:param name="w" select="277"/>
		<html>
			<head>
				<style>
                  body {
					  font-family: Arial;
					  background: #cccccc;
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
									<b style="font-size:11pt;">Сведения по итогам применения или о причинах неприменения результатов проведенных экспертиз/исследований</b><br/><br/>
								</td>
							</tr>
							<tr>
								<td align="center">
									<xsl:text>к заключению по результатам проведенных экспертиз/исследований № </xsl:text>
									<span style="display:inline-block;width:70mm" class="value">
									<xsl:apply-templates select="exri:ConclusionNumber" mode="gtd_number"/>
									</span>
									<xsl:text> от </xsl:text>
									<span style="display:inline-block;width:40mm;" class="value">
									<xsl:apply-templates select="exri:ConclusionNumber/cat_ru:RegistrationDate" mode="date_month"/>
									</span>
									<br/><br/>
								</td>
							</tr>
							<tr>
								<td>
									<xsl:text>Принято решение (необходимо указать соответствующий вариант принятого решения):</xsl:text>
								</td>
							</tr>
							<tr>
								<td>
									<span style="display:inline-block;width:5mm; height:4mm; border:1px solid black; text-align: center;">
										<xsl:text> </xsl:text>
										<xsl:if test="exri:AcceptConclusionSign = '1' or translate(substring(exri:AcceptConclusionSign, 1, 1), 't', 'T') = 'T'">x</xsl:if>
										<xsl:text> </xsl:text>
									</span>
									<xsl:text> - принять заключение в таможенных целях;</xsl:text>
								</td>
							</tr>
							<tr>
								<td>
									<span style="display:inline-block;width:5mm; height:4mm; border:1px solid black; text-align: center;">
										<xsl:if test="exri:AcceptConclusionSign = '0' or translate(substring(exri:AcceptConclusionSign, 1, 1), 'f', 'F') = 'F'">x</xsl:if>
									</span>
									<xsl:text> - не принимать заключение в таможенных целях по причине </xsl:text>
									<xsl:if test="exri:ReasonForRejection and (exri:AcceptConclusionSign = '0' or translate(substring(exri:AcceptConclusionSign, 1, 1), 'f', 'F') = 'F')">
										<u>
											<xsl:apply-templates select="exri:ReasonForRejection"/>
										</u>
									</xsl:if>
									<xsl:text>.</xsl:text>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<xsl:text>I. Тип экспертизы</xsl:text><sup>1</sup><xsl:text> </xsl:text>
					<span style="display: inline-block; width: 50mm;" class="value">
						<xsl:variable name="xpath_date_list">
							<xsl:call-template name="get_xpath">
								<xsl:with-param name="node" select="exri:ExpertiseKind"/>
							</xsl:call-template>
						</xsl:variable>
						<element xml_node="{$xpath_date_list}">
							<xsl:choose>
								<xsl:when test="exri:ExpertiseKind = '1'">экспертиза в рамках ТК</xsl:when>
								<xsl:when test="exri:ExpertiseKind = '2'">исследование в рамках ОРД</xsl:when>
								<xsl:when test="exri:ExpertiseKind = '3'">экспертиза в рамках АП</xsl:when>
								<xsl:when test="exri:ExpertiseKind = '4'">экспертиза в рамках УД</xsl:when>
								<xsl:when test="exri:ExpertiseKind = '5'">исследование в интересах таможенных органов</xsl:when>
								<xsl:when test="exri:ExpertiseKind = '6'">исследование в интересах иных ФОИВ</xsl:when>
								<xsl:when test="exri:ExpertiseKind = '7'">исследование в рамках НЭО</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="exri:ExpertiseKind"/>
								</xsl:otherwise>
							</xsl:choose>
						</element>
					</span>
					<br/><br/>
					<table>
						<tbody>
							<tr>
								<td class="bordered" colspan="10" align="center">II. Сведения об объектах (образцах) экспертизы/исследования и полученных результатах<sup>2</sup></td>
							</tr>
							<tr align="center">
								<td class="bordered" rowspan="2">№ п/п</td>
								<td class="bordered" rowspan="2">№ объекта экспертизы/ исследования (образца в запросе на ЭИР)</td>
								<td class="bordered" rowspan="2">описание объекта (образца) экспертизы/ исследования</td>
								<td class="bordered" colspan="3">ПР<sup>3</sup></td>
								<td class="bordered" colspan="2">экономический эффект</td>
								<td class="bordered" colspan="2">принятое решение по товару</td>
							</tr>
							<tr align="center" valign="top">
								<td class="bordered" style="width:10mm;">№ ПР</td>
								<td class="bordered" style="width:15mm;">код ММР</td>
								<td class="bordered" style="width: 20mm;">код результата применения ММР</td>
								<td class="bordered">код начисления<sup>4</sup></td>
								<td class="bordered">сумма, руб.</td>
								<td class="bordered">код ТНВЭД ЕАЭС (принятый/ подтвержденный таможенным органом)<sup>5</sup></td>
								<td class="bordered">иное решение (при отсутствии результата, указанного в графе 7)</td>
							</tr>
							<tr align="center">
								<td class="bordered">1</td>
								<td class="bordered">2</td>
								<td class="bordered">3</td>
								<td class="bordered">4</td>
								<td class="bordered">5</td>
								<td class="bordered">6</td>
								<td class="bordered">7</td>
								<td class="bordered">8</td>
								<td class="bordered">9</td>
								<td class="bordered">10</td>
							</tr>
							<xsl:for-each select="exri:ObjectsAndResults">
								<xsl:variable name="risks" select=".//exri:RiskAction"/>
								<xsl:variable name="rowspan">
									<xsl:choose>
										<xsl:when test="count($risks) &gt; 0">
											<xsl:value-of select="count($risks)"/>
										</xsl:when>
										<xsl:otherwise>1</xsl:otherwise>
									</xsl:choose>
								</xsl:variable>
								<tr valign="top">
									<td class="bordered" rowspan="{$rowspan}">
										<xsl:apply-templates select="exri:SequentialNumber"/>
									</td>
									<td class="bordered" rowspan="{$rowspan}">
										<xsl:apply-templates select="exri:ObjectNumber"/>
									</td>
									<td class="bordered" rowspan="{$rowspan}">
										<xsl:apply-templates select="exri:ObjectDescription"/>
									</td>
	
									<td class="bordered">
										<xsl:apply-templates select="$risks[1]/parent::exri:RiskProfile[1]/exri:RiskProfileNumber"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="$risks[1]/exri:ActionCode"/>
									</td>
									<td class="bordered">
										<xsl:for-each select="$risks[1]/exri:ActionResultCode">
											<xsl:if test="position()!=1">, </xsl:if>
											<xsl:apply-templates select="."/>
										</xsl:for-each>
									</td>
									
									<td class="bordered" rowspan="{$rowspan}">
										<xsl:for-each select="exri:ReceivedEconomicEffect">
											<xsl:if test="position()!=1"><br/></xsl:if>
											<xsl:apply-templates select="exri:AccrualCode" mode="table2"/>
										</xsl:for-each>
									</td>
									<td class="bordered" rowspan="{$rowspan}">
										<xsl:for-each select="exri:ReceivedEconomicEffect">
											<xsl:if test="position()!=1"><br/></xsl:if>
											<xsl:apply-templates select="exri:Amount"/>
										</xsl:for-each>
									</td>
									<td class="bordered" rowspan="{$rowspan}">
										<xsl:apply-templates select="exri:GoodsNomenclatuerCode"/>
									</td>
									<td class="bordered" rowspan="{$rowspan}">
										<xsl:apply-templates select="exri:OtherDecision"/>
									</td>
								</tr>
								<xsl:for-each select="$risks[position() &gt; 1]">
									<tr valign="top">
										<td class="bordered">
											<xsl:apply-templates select="current()/../exri:RiskProfileNumber"/>
										</td>
										<td class="bordered">
											<xsl:apply-templates select="exri:ActionCode"/>
										</td>
										<td class="bordered">
											<xsl:for-each select="exri:ActionResultCode">
												<xsl:if test="position()!=1">, </xsl:if>
												<xsl:apply-templates select="."/>
											</xsl:for-each>
										</td>
									</tr>
								</xsl:for-each>
							</xsl:for-each>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr align="center">
								<td class="bordered" colspan="5">III. Сведения о возбуждении дела</td>
							</tr>
							<tr align="center" valign="top">
								<td class="bordered">вид дела<sup>6</sup></td>
								<td class="bordered">дата возбуждения дела</td>
								<td class="bordered">регистрационный номер дела</td>
								<td class="bordered">код таможенного органа</td>
								<td class="bordered">наименование таможенного органа</td>
							</tr>
							<tr align="center">
								<td class="bordered">1</td>
								<td class="bordered">2</td>
								<td class="bordered">3</td>
								<td class="bordered">4</td>
								<td class="bordered">5</td>
							</tr>
							<xsl:for-each select="exri:InitiationCaseInfo">
								<tr valign="top">
									<td class="bordered">
										<xsl:apply-templates select="exri:CaseKind"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exri:CaseDate" mode="russian_date"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exri:CaseNumber"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exri:CustomsCode"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exri:CustomsOfficeName"/>
									</td>
								</tr>
							</xsl:for-each>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr align="center">
								<td class="bordered" colspan="7">IV. Сведения о назначении наказания по делу об АП или уголовному делу либо о прекращении уголовного дела в связи с возмещением причиненного преступлениями ущерба<sup>7</sup></td>
							</tr>
							<tr align="center" valign="top">
								<td class="bordered" rowspan="2">вид ответственности<sup>8</sup></td>
								<td class="bordered" colspan="3">процессуальный документ</td>
								<td class="bordered" colspan="2">экономический эффект</td>
								<td class="bordered" rowspan="2">иное решение</td>
							</tr>
							<tr align="center" valign="top">
								<td class="bordered">дата</td>
								<td class="bordered">номер</td>
								<td class="bordered">наименование</td>
								<td class="bordered">код<sup>9</sup></td>
								<td class="bordered">сумма, руб.</td>
							</tr>
							<tr align="center">
								<td class="bordered">1</td>
								<td class="bordered">2</td>
								<td class="bordered">3</td>
								<td class="bordered">4</td>
								<td class="bordered">5</td>
								<td class="bordered">6</td>
								<td class="bordered">7</td>
							</tr>
							<xsl:for-each select="exri:PunishmentInfo">
								<xsl:variable name="rowspan">
									<xsl:choose>
										<xsl:when test="count(exri:PunishmentEconomicEffect) &gt; 0">
											<xsl:value-of select="count(exri:PunishmentEconomicEffect)"/>
										</xsl:when>
										<xsl:otherwise>0</xsl:otherwise>
									</xsl:choose>
								</xsl:variable>
								<tr valign="top">
									<td class="bordered" rowspan="{$rowspan}">
										<xsl:apply-templates select="exri:CaseKind"/>
									</td>
									<td class="bordered" rowspan="{$rowspan}">
										<xsl:apply-templates select="exri:CaseDate" mode="russian_date"/>
									</td>
									<td class="bordered" rowspan="{$rowspan}">
										<xsl:apply-templates select="exri:CaseNumber"/>
									</td>
									<td class="bordered" rowspan="{$rowspan}">
										<xsl:apply-templates select="exri:Name"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exri:PunishmentEconomicEffect[1]/exri:AccrualCode"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exri:PunishmentEconomicEffect[1]/exri:Amount"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exri:PunishmentEconomicEffect[1]/exri:OtherDecision"/>
									</td>
								</tr>
								<xsl:for-each select="exri:PunishmentEconomicEffect[position() &gt; 1]">
									<tr valign="top">
										<td class="bordered">
											<xsl:apply-templates select="exri:AccrualCode"/>
										</td>
										<td class="bordered">
											<xsl:apply-templates select="exri:Amount"/>
										</td>
										<td class="bordered">
											<xsl:apply-templates select="exri:OtherDecision"/>
										</td>
									</tr>
								</xsl:for-each>
							</xsl:for-each>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr align="center">
								<td class="bordered" colspan="7">V.	Сведения о прекращении производства по делу (за исключением нереабилитирующих оснований)<sup>10</sup></td>
							</tr>
							<tr align="center" valign="top">
								<td class="bordered" colspan="2">орган, принявший решение</td>
								<td class="bordered" rowspan="2">должностное лицо, принявшее решение<br/>должность</td>
								<td class="bordered" colspan="3">процессуальный документ</td>
								<td class="bordered" rowspan="2">основание для прекращения дела<sup>11</sup></td>
							</tr>
							<tr align="center" valign="top">
								<td class="bordered">код<sup>12</sup></td>
								<td class="bordered">наименование</td>
								<td class="bordered">дата</td>
								<td class="bordered">номер</td>
								<td class="bordered">наименование</td>
							</tr>
							<tr align="center">
								<td class="bordered">1</td>
								<td class="bordered">2</td>
								<td class="bordered">3</td>
								<td class="bordered">4</td>
								<td class="bordered">5</td>
								<td class="bordered">6</td>
								<td class="bordered">7</td>
							</tr>
							<xsl:for-each select="exri:TerminationProceedingsInfo">
								<tr valign="top">
									<td class="bordered">
										<xsl:apply-templates select="exri:CustomsCode"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exri:CustomsOfficeName"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exri:CustomsPerson"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exri:CaseDate" mode="russian_date"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exri:CaseNumber"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exri:CaseName"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exri:GroundsForTermination"/>
									</td>
								</tr>
							</xsl:for-each>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr align="center">
								<td class="bordered" colspan="7">VI.	Сведения о лице, заполнившем документ</td>
							</tr>
							<tr align="center" valign="top">
								<td class="bordered" rowspan="2">способ представления сведений<sup>13</sup></td>
								<td class="bordered" colspan="2">орган</td>
								<td class="bordered" colspan="3">лицо, заполнившее документ<sup>14</sup></td>
								<td class="bordered" rowspan="2">дата заполнения</td>
							</tr>
							<tr align="center" valign="top">
								<td class="bordered">код<sup>15</sup></td>
								<td class="bordered">наименование</td>
								<td class="bordered">должность</td>
								<td class="bordered">фамилия, имя, отчество</td>
								<td class="bordered">подпись</td>
							</tr>
							<xsl:for-each select="exri:PersonDetails">
								<tr>
									<td class="bordered">
										<xsl:apply-templates select="exri:ExpertiseSTO"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exri:CustomsCode"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exri:CustomsOfficeName"/>
									</td>
									<td class="bordered">
										<xsl:choose>
											<xsl:when test="exri:AutoFillFlag = 1 or translate(substring(exri:AutoFillFlag, 1, 1), 't', 'T') = 'T'"></xsl:when>
											<xsl:otherwise><xsl:apply-templates select="exri:PersonSignature/cat_ru:PersonPost"/></xsl:otherwise>
										</xsl:choose>
									</td>
									<td class="bordered">
										<xsl:choose>
											<xsl:when test="exri:AutoFillFlag = 1 or translate(substring(exri:AutoFillFlag, 1, 1), 't', 'T') = 'T'">
												<xsl:text>Заполнен автоматически</xsl:text>
											</xsl:when>
											<xsl:otherwise>
												<xsl:for-each select="exri:PersonSignature">
													<xsl:apply-templates select="cat_ru:PersonSurname"/>
													<xsl:text> </xsl:text>
													<xsl:apply-templates select="cat_ru:PersonName"/>
													<xsl:text> </xsl:text>
													<xsl:apply-templates select="cat_ru:PersonMiddleName"/>
												</xsl:for-each>
											</xsl:otherwise>
										</xsl:choose>
									</td>
									<td class="bordered"></td>
									<td class="bordered">
										<xsl:apply-templates select="exri:IssueDate" mode="russian_date"/>
									</td>
								</tr>
							</xsl:for-each>
						</tbody>
					</table>
					<br/>
					<br/>
					<div style="display: inline-block; width:100mm; border-bottom: 1px solid black;"></div>
					<div style="width:100%;font-size:9pt;">
						<sup>1</sup> 1 – экспертиза в рамках ТК, 2 – исследование в рамках ОРД, 3 – экспертиза в рамках АП, 4 – экспертиза в рамках УД, 5 – исследование в интересах таможенных органов, 6 – исследование в интересах иных ФОИВ, 7 – исследование в рамках НЭО.<br/>
						<sup>2</sup> Кроме следующих типов экспертиз: «экспертиза в рамках АП», «экспертиза в рамках УД».<br/>
						<sup>3</sup> Заполняется только для типа экспертизы «экспертиза в рамках ТК» (указывается в случае назначения таможенной экспертизы в рамках реализации системы управления рисками).<br/>
						<sup>4</sup> 2 – таможенная пошлина, 4 – акциз, 5 – налог на добавленную стоимость, 6 – штраф, 7 – пеня, 8 – конфискация, 9 – иное.<br/>
						<sup>5</sup> Заполняется только для типа экспертизы «экспертиза в рамках ТК».<br/>
						<sup>6</sup> АП, УД.<br/>
						<sup>7</sup> Заполняется только для типа экспертизы «экспертиза в рамках АП», «экспертиза в рамках УД».<br/>
						<sup>8</sup> АП, УД.<br/>
						<sup>9</sup> 6 – штраф, 8 – конфискация, 9 – возмещение ущерба, послужившего основанием применения статей 75, 76.1 или 76.2 УК РФ, 10 – издержки.<br/>
						<sup>10</sup> Заполняется только для типа экспертизы «экспертиза в рамках АП», «экспертиза в рамках УД».<br/>
						<sup>11</sup> Ссылка на пункт, часть и статью УПК РФ/КоАП РФ.<br/>
						<sup>12</sup> Заполняется только для таможенных органов в соответствии с КТАМ.<br/>
						<sup>13</sup> 1 – получен по электронным каналам связи (имеется электронная подпись); 2 – получен в бумажном виде (требуется подпись лица); 3 – иной способ.<br/>
						<sup>14</sup> В случае автоматического заполнения указывается «Заполнен автоматически».<br/>
						<sup>15</sup> Только для таможенных органов. Заполняется код в соответствии с КТАМ.
					</div>
				</div>
			</body>
		</html>
	</xsl:template>
	<xsl:template match="exri:CustomsPerson">
		<xsl:apply-templates select="cat_ru:PersonSurname"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="cat_ru:PersonName"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="cat_ru:PersonMiddleName"/>
		<xsl:if test="cat_ru:PersonPost">
			<br/>
			<xsl:apply-templates select="cat_ru:PersonPost"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="exri:AccrualCode" mode="table2">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:choose>
				<xsl:when test=". = '2'">таможенная пошлина</xsl:when>
				<xsl:when test=". = '4'">акциз</xsl:when>
				<xsl:when test=". = '5'">налог на добавленную стоимость</xsl:when>
				<xsl:when test=". = '6'">штраф</xsl:when>
				<xsl:when test=". = '7'">пеня</xsl:when>
				<xsl:when test=". = '8'">конфискация</xsl:when>
				<xsl:when test=". = '9'">иное</xsl:when>
				<xsl:otherwise><xsl:value-of select="."/></xsl:otherwise>
			</xsl:choose>
		</element>
	</xsl:template>
	<xsl:template match="exri:AccrualCode">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:choose>
				<xsl:when test=". = '6'">штраф</xsl:when>
				<xsl:when test=". = '8'">конфискация</xsl:when>
				<xsl:when test=". = '9'">возмещение ущерба, послужившего основанием применения статей 75, 76.1 или 76.2 УК РФ</xsl:when>
				<xsl:when test=". = '10'">издержки</xsl:when>
				<xsl:when test=". = '11'">административное приостановление деятельности</xsl:when>
				<xsl:when test=". = '12'">административный арест</xsl:when>
				<xsl:when test=". = '13'">дисквалификация</xsl:when>
				<xsl:when test=". = '14'">обязательные работы</xsl:when>
				<xsl:when test=". = '15'">предупреждение</xsl:when>
				<xsl:when test=". = '16'">часть 5 статьи 4.4 КоАП РФ</xsl:when>
				<xsl:when test=". = '17'">часть 6 статьи 4.4 КоАП РФ</xsl:when>
				<xsl:when test=". = '18'">арест</xsl:when>
				<xsl:when test=". = '19'">исправительные работы</xsl:when>
				<xsl:when test=". = '20'">лишение права занимать определенные должности или заниматься определенной деятельностью</xsl:when>
				<xsl:when test=". = '21'">лишение свободы на определенный срок</xsl:when>
				<xsl:when test=". = '22'">лишение специального, воинского или почетного звания, классного чина и государственных наград</xsl:when>
				<xsl:when test=". = '23'">обязательные работы</xsl:when>
				<xsl:when test=". = '24'">ограничение по военной службе</xsl:when>
				<xsl:when test=". = '25'">ограничение свободы</xsl:when>
				<xsl:when test=". = '26'">пожизненное лишение свободы</xsl:when>
				<xsl:when test=". = '27'">принудительные работы</xsl:when>
				<xsl:when test=". = '28'">смертная казнь</xsl:when>
				<xsl:when test=". = '29'">содержание в дисциплинарной воинской части</xsl:when>
				<xsl:when test=". = '99'">иное решение</xsl:when>
				<xsl:otherwise><xsl:value-of select="."/></xsl:otherwise>
			</xsl:choose>
		</element>
	</xsl:template>
	<xsl:template match="exri:CaseKind">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:choose>
				<xsl:when test=". = '1'">АП</xsl:when>
				<xsl:when test=". = '2'">УД</xsl:when>
				<xsl:otherwise><xsl:value-of select="."/></xsl:otherwise>
			</xsl:choose>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="gtd_number">
		<xsl:apply-templates select="cat_ru:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="cat_ru:RegistrationDate" mode="num_date"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="cat_ru:GTDNumber"/>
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
	<xsl:template name="num_date">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>
				<xsl:text></xsl:text>
				<xsl:value-of select="substring($dateIn,6,2)"/>
				<xsl:text></xsl:text>
				<xsl:value-of select="substring($dateIn,3,2)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template name="date_month">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:variable name="day" select="substring($dateIn,9,2)"/>
				<xsl:variable name="month">
					<xsl:variable name="m" select="substring($dateIn,6,2)"/>
					<xsl:choose>
						<xsl:when test="$m = '01'">января</xsl:when>
						<xsl:when test="$m = '02'">февраля</xsl:when>
						<xsl:when test="$m = '03'">марта</xsl:when>
						<xsl:when test="$m = '04'">апреля</xsl:when>
						<xsl:when test="$m = '05'">мая</xsl:when>
						<xsl:when test="$m = '06'">июня</xsl:when>
						<xsl:when test="$m = '07'">июля</xsl:when>
						<xsl:when test="$m = '08'">августа</xsl:when>
						<xsl:when test="$m = '09'">сентября</xsl:when>
						<xsl:when test="$m = '10'">октября</xsl:when>
						<xsl:when test="$m = '11'">ноября</xsl:when>
						<xsl:when test="$m = '12'">декабря</xsl:when>
					</xsl:choose>
				</xsl:variable>
				<xsl:variable name="year" select="substring($dateIn,1,4)"/>
				
				<xsl:text>"</xsl:text>
				<xsl:value-of select="$day"/>
				<xsl:text>" </xsl:text>
				<xsl:value-of select="$month"/>
				<xsl:text> </xsl:text>
				<xsl:value-of select="$year"/>
				<xsl:text> г.</xsl:text>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="//*[local-name()='ExpertiseResultsInformation']//*" priority="-1">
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
	<xsl:template match="*" mode="date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="russian_date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="num_date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="num_date">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="date_month">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="date_month">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="translate_number">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:value-of select="translate(.,'.', ',')"/>
		</element>
	</xsl:template>
</xsl:stylesheet>
