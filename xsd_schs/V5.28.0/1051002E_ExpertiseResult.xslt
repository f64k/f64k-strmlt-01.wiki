<?xml version="1.0" encoding="utf-8"?>
<!--Приказ ФТС России № 2082 от 20 декабря 2018 года -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exr="urn:customs.ru:Information:CustomsDocuments:ExpertiseResult:5.27.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.27.0" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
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
	<xsl:template match="//*[local-name()='ExpertiseResult']//*" priority="-1">
		<xsl:variable name="xpath">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="current()"/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath}">
			<xsl:apply-templates/>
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
	<xsl:template match="*" mode="number_date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="number_date">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<!-- Шаблон для типа ExpertiseResultType -->
	<xsl:template match="exr:ExpertiseResult">
		<html>
			<head>
				<meta content="text/html; charset=UTF-8" http-equiv="Content-Type"/>
				<style>
									body {
									background: #cccccc;
									font-family: Arial;
									}

									div
									{
									white-space: nowrap;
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
									margin-top: 1px;
									padding:0;
									margin: 0;
									}

									table.border tr td
									{
									border: 1px solid gray;
									}

									.graph {
									font-family: Arial;
									font-size: 10pt;
									}
									
									.underlined {
									border-bottom: solid 1px;
									}

									.value
									{
									border-bottom: solid 1px black;
									}

									div.title, tr.title td { font-weight:bold;  }
									.bordered { border-collapse: collapse; }
									td.bordered
									{
									border: solid 1px windowtext;
									font-size: 10pt;
									}
									.italic {
										font-style: italic;
									}
									.bold {
										font-weight: bold;
									}
									td.graphMain
									{
									vertical-align:top;
									}
									td.value.graphMain
									{
									vertical-align:bottom;
									}
									div.page {
										border: solid 1pt #ffffff;
									}
									.notop{
										border-top: 0px;
										border-left: 1px solid black;
										border-bottom: 1px solid black;
										border-right: 1px solid black;
										font-size: 10pt;
									}
									.size7{
										font-size: 7pt;
									}
								</style>
			</head>
			<body>
				<div class="page">
					<table class="w190">
						<tbody>
							<tr>
								<th>
									<font size="4">СВЕДЕНИЯ</font>
									<br/>по результатам проведенных таможенных экспертиз, судебных экспертиз и<br/>исследований, экспертиз, назначаемых по делам об административных<br/> правонарушениях<br/>
								</th>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr style="font-weight: bold;" align="center" valign="top">
								<td class="bordered" colspan="2">
									Таможенный орган, назначивший таможенную экспертизу, судебную экспертизу, исследование, экспертизу по делу об административном правонарушении
								</td>
								<td class="bordered" colspan="2">
									Таможенный орган, проводивший таможенную экспертизу, судебную экспертизу, исследование, экспертизу по делу об административном правонарушении (его региональный филиал)
								</td>
							</tr>
							<tr align="center" valign="top">
								<td class="bordered" width="15%">
									Код
								</td>
								<td class="bordered" width="35%">
									Наименование подразделения
								</td>
								<td class="bordered" width="15%">
									Код
								</td>
								<td class="bordered" width="35%">
									Наименование подразделения
								</td>
							</tr>
							<tr align="center" valign="middle" class="italic">
								<td class="bordered" width="15%">
									<xsl:apply-templates select="exr:InitiatorDecision/cat_ru:Code"/>
								</td>
								<td class="bordered" width="35%">
									<xsl:apply-templates select="exr:InitiatorDecision/cat_ru:OfficeName"/>
									<xsl:if test="exr:InitiatorDecision/exr:Address">
										<br/>
										<xsl:apply-templates select="exr:InitiatorDecision/exr:Address"/>
									</xsl:if>
								</td>
								<td class="bordered" width="15%">
									<xsl:apply-templates select="exr:CEKTUDivision/cat_ru:Code"/>
								</td>
								<td class="bordered" width="35%">
									<xsl:apply-templates select="exr:CEKTUDivision/cat_ru:OfficeName"/>
									<xsl:if test="exr:CEKTUDivision/exr:Address">
										<br/>
										<xsl:apply-templates select="exr:CEKTUDivision/exr:Address"/>
									</xsl:if>
								</td>
							</tr>
						</tbody>
					</table>
					<xsl:variable name="showAll" select="1"/>
					<table>
						<tbody>
							<tr align="center" valign="top" class="notop">
								<td style="background-color: #ccc;font-weight: bold;">
									I. ОСНОВАНИЕ ПРОВЕДЕНИЯ<br/>таможенной экспертизы, судебной экспертизы, исследования, экспертиз, назначаемых по делам об административных правонарушениях
								</td>
							</tr>
						</tbody>
					</table>
					<xsl:if test="exr:SolutionInfo/exr:ExpertiseSTO or $showAll=1">
						<table>
							<tbody>
								<tr align="center">
									<td class="notop italic bold " colspan="2">Таможенный контроль</td>
								</tr>
								<tr align="center" valign="top">
									<td class="bordered" width="50%">
										Код примененной меры по минимизации рисков
									</td>
									<td class="bordered" width="50%">
										Код таможенной операции, при которой выявляется риск
									</td>
								</tr>
								<tr align="center" valign="top">
									<td class="bordered" width="50%">
										<xsl:if test="not(exr:SolutionInfo/exr:ExpertiseSTO)">
											<br/>
										</xsl:if>
										<xsl:for-each select="exr:SolutionInfo//exr:ActionCode">
											<xsl:if test="position() &gt; 1">, </xsl:if>
											<xsl:apply-templates select="."/>
										</xsl:for-each>
									</td>
									<td class="bordered" width="50%">
										<xsl:apply-templates select="exr:SolutionInfo/exr:ExpertiseSTO/exr:RiskOperCode"/>
									</td>
								</tr>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="exr:SolutionInfo/exr:ExpertisePostControl or $showAll=1">
						<table>
							<tbody>
								<tr align="center">
									<td class="notop italic bold " colspan="3">Правоохранительная деятельность</td>
								</tr>
								<tr align="center" valign="top">
									<td class="bordered" width="34%">
										Категория дела (дело об административном правонарушении/уголовное дело)
									</td>
									<td class="bordered" width="33%">
										от
									</td>
									<td class="bordered" width="34%">
										номер
									</td>
								</tr>
								<tr align="center" valign="top">
									<td class="bordered italic bold">
										<xsl:if test="exr:SolutionInfo/exr:ExpertisePostControl/exr:Administrative">дело об административном правонарушении</xsl:if>
										<xsl:if test="exr:SolutionInfo/exr:ExpertisePostControl/exr:Criminal">уголовное дело</xsl:if>
									</td>
									<td class="bordered italic bold">
										<xsl:if test="not(exr:SolutionInfo/exr:ExpertisePostControl)">
											<br/>
										</xsl:if>
										<xsl:apply-templates select="exr:SolutionInfo/exr:ExpertisePostControl/exr:Administrative/exr:AdmCaseDate|exr:SolutionInfo/exr:ExpertisePostControl/exr:Criminal/exr:CriminalCaseDate" mode="russian_date"/>
									</td>
									<td class="bordered italic bold">
										<xsl:apply-templates select="exr:SolutionInfo/exr:ExpertisePostControl/exr:Administrative/exr:AdmCaseNumber|exr:SolutionInfo/exr:ExpertisePostControl/exr:Criminal/exr:CriminalCaseNumber"/>
									</td>
								</tr>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="exr:SolutionInfo/exr:Research or $showAll=1">
						<table>
							<tbody>
								<tr align="center">
									<td class="notop italic bold" colspan="2">Запрос на проведение исследования</td>
								</tr>
								<tr align="center">
									<td class="bordered" width="30%">от</td>
									<td class="bordered" width="70%">номер</td>
								</tr>
								<tr class="italic bold" align="center" valign="middle">
									<td class="bordered">
										<xsl:if test="not(exr:SolutionInfo/exr:Research)">
											<br/>
										</xsl:if>
										<xsl:apply-templates select="exr:SolutionInfo/exr:Research/exr:ExpertiseDate" mode="russian_date"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exr:SolutionInfo/exr:Research/exr:ExpertiseNumber"/>
									</td>
								</tr>
							</tbody>
						</table>
					</xsl:if>
					<table>
						<tbody>
							<tr align="center" valign="top" class="notop">
								<td style="background-color: #ccc;font-weight: bold;">
									II. СВЕДЕНИЯ О ТОВАРЕ
								</td>
							</tr>
						</tbody>
					</table>
					<xsl:if test="exr:SolutionInfo/exr:ExpertiseSTO or $showAll=1">
						<table>
							<tbody>
								<tr align="center">
									<td class="notop italic bold" colspan="2">Таможенный контроль</td>
								</tr>
								<tr valign="middle" align="center">
									<td class="bordered" width="30%">
										Номер декларации на товары (или наименование и реквизиты иного таможенного документа)
									</td>
									<td class="bordered" width="70%">
										Наименование товара (товаров)
									</td>
								</tr>
								<xsl:variable name="rowspan">
									<xsl:value-of select="count(exr:SolutionInfo/exr:ExpertiseSTO/exr:GoodsDescription)"/>
								</xsl:variable>
								<tr>
									<td class="bordered" align="center" valign="middle">
										<xsl:if test="not(exr:SolutionInfo/exr:ExpertiseSTO)">
											<br/>
										</xsl:if>
										<xsl:if test="$rowspan &gt; 1">
											<xsl:attribute name="rowspan"><xsl:value-of select="$rowspan"/></xsl:attribute>
										</xsl:if>
										<xsl:apply-templates select="exr:SolutionInfo/exr:ExpertiseSTO/exr:DTNum"/>
										<xsl:if test="exr:SolutionInfo/exr:ExpertiseSTO/exr:CustDocNum and not(exr:SolutionInfo/exr:ExpertiseSTO/exr:DTNum)">
											<xsl:apply-templates mode="doc" select="exr:SolutionInfo/exr:ExpertiseSTO/exr:CustDocNum"/>
										</xsl:if>
									</td>
									<td class="bordered italic">
										<xsl:apply-templates mode="goodDescr" select="exr:SolutionInfo/exr:ExpertiseSTO/exr:GoodsDescription[1]"/>
									</td>
								</tr>
								<xsl:for-each select="exr:SolutionInfo/exr:ExpertiseSTO/exr:GoodsDescription[position() &gt; 1]">
									<tr>
										<td class="bordered italic">
											<xsl:apply-templates mode="goodDescr" select="."/>
										</td>
									</tr>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="exr:SolutionInfo/exr:ExpertisePostControl or $showAll=1">
						<table>
							<tbody>
								<tr align="center">
									<td class="notop italic bold" colspan="4">Правоохранительная деятельность</td>
								</tr>
								<xsl:variable name="rowspan" select="count(exr:SolutionInfo/exr:ExpertisePostControl/exr:Object)"/>
								<tr align="center" valign="middle">
									<td class="bordered">Вид экспертизы</td>
									<td class="bordered">Наименование объекта (ов)<br/>исследования</td>
									<td class="bordered">Количество<br/>(шт., л)</td>
									<td class="bordered">Результат экспертизы</td>
								</tr>
								<tr>
									<td class="bordered">
										<xsl:if test="not(exr:SolutionInfo/exr:ExpertisePostControl)">
											<br/>
										</xsl:if>
										<xsl:if test="$rowspan &gt; 1">
											<xsl:attribute name="rowspan"><xsl:value-of select="$rowspan"/></xsl:attribute>
										</xsl:if>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exr:SolutionInfo/exr:ExpertisePostControl/exr:Object[1]/exr:ObjectDesc"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exr:SolutionInfo/exr:ExpertisePostControl/exr:Object[1]/exr:Quantity"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exr:SolutionInfo/exr:ExpertisePostControl/exr:Object[1]/exr:Result"/>
									</td>
								</tr>
								<xsl:for-each select="exr:SolutionInfo/exr:ExpertisePostControl/exr:Object[position() &gt; 1]">
									<tr>
										<td class="bordered">
											<xsl:apply-templates select="exr:ObjectDesc"/>
										</td>
										<td class="bordered">
											<xsl:apply-templates select="exr:Quantity"/>
										</td>
										<td class="bordered">
											<xsl:apply-templates select="exr:Result"/>
										</td>
									</tr>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="exr:SolutionInfo/exr:Research or $showAll=1">
						<table>
							<tbody>
								<tr align="center">
									<td class="notop italic bold" colspan="2">Запрос на проведение исследования</td>
								</tr>
								<xsl:variable name="rowspan" select="count(exr:SolutionInfo/exr:Research/exr:GoodsDescription)"/>
								<tr>
									<td class="bordered" align="center" valign="middle" width="30%">
										<xsl:if test="$rowspan &gt; 1">
											<xsl:attribute name="rowspan"><xsl:value-of select="$rowspan"/></xsl:attribute>
										</xsl:if>
										Наименование товара (товаров)
									</td>
									<td class="bordered italic bold" width="70%">
										<xsl:apply-templates select="exr:SolutionInfo/exr:Research/exr:GoodsDescription[1]"/>
									</td>
								</tr>
								<xsl:for-each select="exr:SolutionInfo/exr:Research/exr:GoodsDescription[position() &gt; 1]">
									<tr class="italic bold">
										<td class="bordered italic bold">
											<xsl:apply-templates select="."/>
										</td>
									</tr>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
					<table>
						<tbody>
							<tr align="center" valign="top" class="notop">
								<td style="background-color: #ccc;font-weight: bold;">
									III. ПРИМЕНЕНИЕ<br/>таможенной экспертизы, судебной экспертизы, исследования, экспертиз, назначаемых по делам об административных правонарушениях
								</td>
							</tr>
						</tbody>
					</table>
					<xsl:if test="exr:SolutionInfo/exr:ExpertiseSTO or $showAll=1">
						<table>
							<tbody>
								<tr>
									<td class="notop italic bold" align="center" colspan="4">Таможенный контроль</td>
								</tr>
								<tr>
									<td class="bordered" colspan="2" rowspan="3" width="60%" align="center">
										Дата, номер принятия решения о необходимости внесения изменений в декларацию на товары должностным лицом таможенного органа на основании заключения таможенного эксперта
									</td>
									<td class="bordered" colspan="2" width="40%">
										<xsl:apply-templates select="exr:SolutionInfo/exr:ExpertiseSTO/exr:ResultDocNum/cat_ru:PrDocumentName"/>
									</td>
								</tr>
								<tr>
									<td class="bordered italic bold" colspan="2">
										<xsl:apply-templates select="exr:SolutionInfo/exr:ExpertiseSTO/exr:ResultDocNum/cat_ru:PrDocumentDate" mode="russian_date"/>
									</td>
								</tr>
								<tr>
									<td class="bordered italic bold" colspan="2">
										<xsl:apply-templates select="exr:SolutionInfo/exr:ExpertiseSTO/exr:ResultDocNum/cat_ru:PrDocumentNumber"/>
									</td>
								</tr>
								<tr>
									<td class="bordered" align="center" valign="middle" rowspan="2">Экспертиза</td>
									<td class="bordered" align="center">от</td>
									<td class="bordered" align="center" colspan="2">номер</td>
								</tr>
								<tr>
									<td class="bordered italic bold" align="center">
										<xsl:if test="not(exr:SolutionInfo/exr:ExpertiseSTO)">
											<br/>
										</xsl:if>
										<xsl:apply-templates select="exr:SolutionInfo/exr:ExpertiseSTO/exr:ExpertiseDate" mode="russian_date"/>
									</td>
									<td class="bordered italic bold" align="center" colspan="2">
										<xsl:apply-templates select="exr:SolutionInfo/exr:ExpertiseSTO/exr:ExpertiseNumber"/>
									</td>
								</tr>
								<tr align="center" valign="middle">
									<td class="bordered" width="30%" rowspan="2">Номер пробы/образца товара</td>
									<td class="bordered" width="30%" rowspan="2">Код результата применения мер по минимизации рисков</td>
									<td class="bordered" width="40%" colspan="2">Экономический эффект<br/>(доначисления)</td>
								</tr>
								<tr align="center">
									<td class="bordered" width="20%">Сумма<br/>тыс.руб.</td>
									<td class="bordered" width="20%">Код<br/>начислений</td>
								</tr>
								<xsl:if test="not(exr:SolutionInfo/exr:ExpertiseSTO)">
									<tr>
										<td class="bordered">
											<br/>
										</td>
										<td class="bordered">
											<br/>
										</td>
										<td class="bordered">
											<br/>
										</td>
										<td class="bordered">
											<br/>
										</td>
									</tr>
								</xsl:if>
								<xsl:variable name="rowspan" select="count(exr:SolutionInfo/exr:ExpertiseSTO/exr:GoodsDescription)"/>
								<xsl:for-each select="exr:SolutionInfo/exr:ExpertiseSTO/exr:GoodsDescription">
									<tr class="italic bold">
										<td class="bordered">
											<xsl:text>Товар № </xsl:text>
											<xsl:apply-templates select="exr:GoodsNumeric"/>
										</td>
										<td class="bordered">
											<xsl:for-each select="exr:RiskProfile">
												<xsl:if test="position()!=1">, </xsl:if>
												<xsl:for-each select="exr:RiskAction">
													<xsl:if test="position()!=1">, </xsl:if>
													<xsl:for-each select="exr:ActionResultCode">
														<xsl:if test="position()!=1">, </xsl:if>
														<xsl:apply-templates select="."/>
													</xsl:for-each>
												</xsl:for-each>
											</xsl:for-each>
										</td>
										<td class="bordered" align="center">
											<xsl:for-each select="exr:ReceivedEconomicEffect">
												<xsl:if test="position()!=1">
													<br/>
												</xsl:if>
												<xsl:apply-templates select="exr:Amount"/>
											</xsl:for-each>
										</td>
										<td class="bordered" align="center">
											<xsl:for-each select="exr:ReceivedEconomicEffect">
												<xsl:if test="position()!=1">
													<br/>
												</xsl:if>
												<xsl:apply-templates select="exr:AmountType"/>
											</xsl:for-each>
										</td>
									</tr>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="exr:SolutionInfo/exr:ExpertisePostControl or $showAll=1">
						<table>
							<tbody>
								<tr align="center">
									<td class="notop italic bold" colspan="4">Правоохранительная деятельность</td>
								</tr>
								<tr align="center" valign="middle">
									<td class="bordered" width="30%" rowspan="2">Производство по делу прекращено</td>
									<td class="bordered" width="25%">Наименование органа (должностного лица), прекратившего дело</td>
									<td class="bordered" width="20%">Дата, номер</td>
									<td class="bordered" width="25%">Основание для прекращения дела<br/>(нормы Кодекса Российской Федерации об административных правонарушениях, Уголовно-процессуального кодекса Российской Федерации)</td>
								</tr>
								<tr class="italic bold">
									<td class="bordered">
										<br/>
									</td>
									<td class="bordered"/>
									<td class="bordered"/>
								</tr>
							</tbody>
						</table>
						<table>
							<tbody>
								<tr>
									<td class="notop" align="center" colspan="4">Судебный акт, которым лицо привлечено к</td>
								</tr>
								<tr align="center" valign="middle">
									<td class="bordered" width="30%" rowspan="2">административной ответственности</td>
									<td class="bordered" width="25%">наименование</td>
									<td class="bordered" width="20%">от</td>
									<td class="bordered" width="25%">номер</td>
								</tr>
								<tr class="italic bold">
									<td class="bordered">
										<xsl:if test="not(exr:SolutionInfo/exr:ExpertisePostControl/exr:Administrative)">
											<br/>
										</xsl:if>
										<xsl:apply-templates select="exr:SolutionInfo/exr:ExpertisePostControl/exr:Administrative/exr:Act/cat_ru:PrDocumentName"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exr:SolutionInfo/exr:ExpertisePostControl/exr:Administrative/exr:Act/cat_ru:PrDocumentDate" mode="russian_date"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exr:SolutionInfo/exr:ExpertisePostControl/exr:Administrative/exr:Act/cat_ru:PrDocumentNumber"/>
									</td>
								</tr>
								<tr align="center">
									<td class="bordered">уголовной ответственности</td>
									<td class="bordered italic bold">
										<xsl:apply-templates select="exr:SolutionInfo/exr:ExpertisePostControl/exr:Criminal/exr:Act/cat_ru:PrDocumentName"/>
									</td>
									<td class="bordered italic bold">
										<xsl:apply-templates select="exr:SolutionInfo/exr:ExpertisePostControl/exr:Criminal/exr:Act/cat_ru:PrDocumentDate" mode="russian_date"/>
									</td>
									<td class="bordered italic bold">
										<xsl:apply-templates select="exr:SolutionInfo/exr:ExpertisePostControl/exr:Criminal/exr:Act/cat_ru:PrDocumentNumber"/>
									</td>
								</tr>
							</tbody>
						</table>
						<table>
							<tbody>
								<tr align="center" valign="middle">
									<td class="notop" width="30%" colspan="2">Экспертиза</td>
									<td class="notop" width="25%" rowspan="2">Штраф на сумму,<br/>тыс. руб.</td>
									<td class="notop" width="25%" rowspan="2">Конфискация товара на сумму, тыс. руб</td>
									<td class="notop" width="20%" rowspan="2">Иное</td>
								</tr>
								<tr align="center">
									<td class="bordered">от</td>
									<td class="bordered">номер</td>
								</tr>
								<tr class="italic bold" align="center" valign="middle">
									<td class="bordered">
										<xsl:apply-templates select="exr:SolutionInfo/exr:ExpertisePostControl/exr:ExpertiseDate" mode="russian_date"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exr:SolutionInfo/exr:ExpertisePostControl/exr:ExpertiseNumber"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exr:SolutionInfo/exr:ExpertisePostControl/exr:ReceivedEconomicEffect/exr:Fines"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exr:SolutionInfo/exr:ExpertisePostControl/exr:ReceivedEconomicEffect/exr:ConfiscatedGoods"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exr:SolutionInfo/exr:ExpertisePostControl/exr:ReceivedEconomicEffect/exr:OtherAmount"/>
										<br/>
										<xsl:apply-templates select="exr:SolutionInfo/exr:ExpertisePostControl/exr:ReceivedEconomicEffect/exr:Other"/>
									</td>
								</tr>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="exr:SolutionInfo/exr:Research or $showAll=1">
						<table>
							<tbody>
								<tr align="center">
									<td class="notop italic bold" colspan="6">Запрос на проведение исследования</td>
								</tr>
								<tr align="center" valign="middle">
									<td class="bordered" colspan="2" width="30%">Исследование</td>
									<td class="bordered" rowspan="2" width="20%">Возбуждено дело<br/>(дело об административном правонарушении/<br/>уголовное дело)</td>
									<td class="bordered" colspan="2" width="30%">Экономический эффект<br/>(доначисления)</td>
									<td class="bordered" rowspan="2" width="20%">Иное</td>
								</tr>
								<tr align="center">
									<td class="bordered" width="10%">от</td>
									<td class="bordered" width="20%">номер</td>
									<td class="bordered" width="20%">Сумма,<br/>тыс. руб.</td>
									<td class="bordered" width="10%">Код начислений</td>
								</tr>
								<xsl:variable name="rowspan" select="count(exr:SolutionInfo/exr:Research/exr:ReceivedEconomicEffect)"/>
								<tr class="italic bold" align="center" valign="top">
									<td class="bordered">
										<xsl:if test="not(exr:SolutionInfo/exr:Research)">
											<br/>
										</xsl:if>
										<xsl:if test="$rowspan &gt; 1">
											<xsl:attribute name="rowspan"><xsl:value-of select="$rowspan"/></xsl:attribute>
										</xsl:if>
										<xsl:apply-templates select="exr:SolutionInfo/exr:Research/exr:RequestResearch/cat_ru:PrDocumentDate" mode="russian_date"/>
									</td>
									<td class="bordered">
										<xsl:if test="$rowspan &gt; 1">
											<xsl:attribute name="rowspan"><xsl:value-of select="$rowspan"/></xsl:attribute>
										</xsl:if>
										<xsl:apply-templates select="exr:SolutionInfo/exr:Research/exr:RequestResearch/cat_ru:PrDocumentNumber"/>
									</td>
									<td class="bordered">
										<xsl:if test="$rowspan &gt; 1">
											<xsl:attribute name="rowspan"><xsl:value-of select="$rowspan"/></xsl:attribute>
										</xsl:if>
										<xsl:variable name="xpath_Delo">
											<xsl:call-template name="get_xpath">
												<xsl:with-param name="node" select="exr:SolutionInfo/exr:Research/exr:Delo"/>
											</xsl:call-template>
										</xsl:variable>
										<element xml_node="{$xpath_Delo}">
											<xsl:choose>
												<xsl:when test="exr:SolutionInfo/exr:Research/exr:Delo=0">дело не заводилось</xsl:when>
												<xsl:when test="exr:SolutionInfo/exr:Research/exr:Delo=1">дело об административном правонарушении</xsl:when>
												<xsl:when test="exr:SolutionInfo/exr:Research/exr:Delo=2">уголовное дело</xsl:when>
												<xsl:otherwise>
													<xsl:apply-templates select="exr:SolutionInfo/exr:Research/exr:Delo"/>
												</xsl:otherwise>
											</xsl:choose>
										</element>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exr:SolutionInfo/exr:Research/exr:ReceivedEconomicEffect[1]/exr:Amount"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="exr:SolutionInfo/exr:Research/exr:ReceivedEconomicEffect[1]/exr:AmountType"/>
									</td>
									<td class="bordered">
										<xsl:if test="$rowspan &gt; 1">
											<xsl:attribute name="rowspan"><xsl:value-of select="$rowspan"/></xsl:attribute>
										</xsl:if>
										<xsl:apply-templates select="exr:SolutionInfo/exr:Research/exr:Other"/>
									</td>
								</tr>
								<xsl:for-each select="exr:SolutionInfo/exr:Research/exr:ReceivedEconomicEffect[position() &gt; 1]">
									<tr class="italic bold" align="center">
										<td class="bordered">
											<xsl:apply-templates select="exr:Amount"/>
										</td>
										<td class="bordered">
											<xsl:apply-templates select="exr:AmountType"/>
										</td>
									</tr>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
					<!-- Подвал с подписью -->
					<table>
						<tbody>
							<tr>
								<td class="notop" colspan="5">
									<br/>
								</td>
							</tr>
							<tr align="center" valign="middle">
								<td class="bordered size7" width="20%" rowspan="2">Уполномоченное должностное лицо таможенного органа</td>
								<td class="bordered italic bold" width="20%">
									<xsl:apply-templates select="exr:InspectorInfo/cat_ru:PersonPost"/>
								</td>
								<td class="bordered italic bold" width="20%">
									<xsl:apply-templates select="exr:InspectorInfo/cat_ru:PersonName"/>
									<xsl:text> </xsl:text>
									<xsl:apply-templates select="exr:InspectorInfo/cat_ru:PersonMiddleName"/>
									<xsl:text> </xsl:text>
									<xsl:apply-templates select="exr:InspectorInfo/cat_ru:PersonSurname"/>
								</td>
								<td class="bordered italic bold" width="20%">
									<xsl:apply-templates select="exr:InspectorInfo/RUScat_ru:LNP"/>
									<xsl:if test="exr:InspectorInfo/RUScat_ru:CustomsCode">
										<xsl:text> (код ТО: </xsl:text>
										<xsl:apply-templates select="exr:InspectorInfo/RUScat_ru:CustomsCode"/>
										<xsl:text>)</xsl:text>
									</xsl:if>
								</td>
								<td class="bordered italic bold" width="20%">
									<xsl:apply-templates select="exr:DateDoc" mode="russian_date"/>
								</td>
							</tr>
							<tr align="center">
								<td class="bordered size7">(должность)</td>
								<td class="bordered size7">(инициалы, фамилия)</td>
								<td class="bordered size7">(подпись)</td>
								<td class="bordered size7">(дата)</td>
							</tr>
							<tr align="center" valign="middle">
								<td class="bordered size7">
									Наименование информационно-программного средства Единой автоматизированной информационной системы таможенных органов, сформировавшей Сведения по результатам проведенных экспертиз/исследований
								</td>
								<td class="bordered" colspan="4">
									<xsl:variable name="xpath_SoftKind">
										<xsl:call-template name="get_xpath">
											<xsl:with-param name="node" select="exr:SoftKind"/>
										</xsl:call-template>
									</xsl:variable>
									<element xml_node="{$xpath_SoftKind}">
										<xsl:choose>
											<xsl:when test="exr:SoftKind=1">АИС АИСТ-М</xsl:when>
											<xsl:when test="exr:SoftKind=2">АС КТТ-2</xsl:when>
											<xsl:when test="exr:SoftKind=3">АС ПП</xsl:when>
											<xsl:when test="exr:SoftKind=4">КПС "Правоохрана"</xsl:when>
											<xsl:when test="exr:SoftKind=5">КПС "Постконтроль"</xsl:when>
											<xsl:when test="exr:SoftKind=9">иное</xsl:when>
										</xsl:choose>
									</element>
								</td>
							</tr>
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Тип exr:DocIDType-->
	<xsl:template match="exr:DTNum">
		<xsl:for-each select="*">
			<xsl:choose>
				<xsl:when test="local-name()='DTRegNum'">
					<xsl:text>ДТ </xsl:text>
					<xsl:apply-templates mode="gtd_num" select="."/>
				</xsl:when>
				<xsl:when test="local-name()='TDRegNum'">
					<xsl:text>ТД </xsl:text>
					<xsl:apply-templates mode="gtd_num" select="."/>
				</xsl:when>
				<xsl:when test="local-name()='AppRelNum'">
					<xsl:text>Заявление о выпуске до подачи </xsl:text>
					<xsl:apply-templates mode="gtd_num" select="."/>
				</xsl:when>
				<xsl:when test="local-name()='MPORegNum'">
					<xsl:text>МПО </xsl:text>
					<xsl:apply-templates mode="gtd_num" select="."/>
				</xsl:when>
				<xsl:when test="local-name()='TIRIdDetails'">
					<xsl:text>Книжка МДП </xsl:text>
					<xsl:apply-templates select="./catESAD_cu:TIRSeries"/>
					<xsl:text> </xsl:text>
					<xsl:apply-templates select="./catESAD_cu:TIRID"/>
				</xsl:when>
				<xsl:when test="local-name()='DTMDocDetails'">
					<xsl:text>Декларация на ТС </xsl:text>
					<xsl:apply-templates mode="gtd_num" select="."/>
				</xsl:when>
				<xsl:when test="local-name()='PassengerRegNum'">
					<xsl:text>ПТД </xsl:text>
					<xsl:apply-templates mode="gtd_num" select="."/>
				</xsl:when>
				<xsl:when test="local-name()='TransportPP'">
					<xsl:text>Уведомление о прибытии / убытии </xsl:text>
					<xsl:apply-templates mode="gtd_num" select="."/>
				</xsl:when>
				<xsl:when test="local-name()='FizPerson'">
					<xsl:text>Сведения о физ.лице </xsl:text>
					<xsl:apply-templates select="./exr:PersonSurname"/>
					<xsl:text> </xsl:text>
					<xsl:apply-templates select="./exr:PersonName"/>
					<xsl:if test="./exr:PersonMiddleName">
						<xsl:text> </xsl:text>
						<xsl:apply-templates select="./exr:PersonMiddleName"/>
					</xsl:if>
					<xsl:if test="./exr:PersonIdCard">
						<xsl:text> </xsl:text>
						<xsl:apply-templates select="./exr:PersonIdCard"/>
					</xsl:if>
				</xsl:when>
				<xsl:when test="local-name()='ExpressNumber'">
					<xsl:text>Сведения из реестра экспресс-грузов </xsl:text>
					<xsl:apply-templates mode="gtd_num" select="."/>
				</xsl:when>
				<xsl:when test="local-name()='OtherDoc'">
					<xsl:if test="./cat_ru:PrDocumentName">
						<xsl:apply-templates select="./cat_ru:PrDocumentName"/>
						<xsl:text> </xsl:text>
					</xsl:if>
					<xsl:if test="./cat_ru:PrDocumentDate">
						<xsl:text>от </xsl:text>
						<xsl:apply-templates select="./cat_ru:PrDocumentDate" mode="russian_date"/>
						<xsl:text> </xsl:text>
					</xsl:if>
					<xsl:if test="./cat_ru:PrDocumentNumber">
						<xsl:text>№ </xsl:text>
						<xsl:apply-templates select="./cat_ru:PrDocumentNumber"/>
					</xsl:if>
				</xsl:when>
			</xsl:choose>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:RUIdentityCardType -->
	<xsl:template match="exr:PersonIdCard">
		<xsl:if test="RUScat_ru:IdentityCardCode or RUScat_ru:IdentityCardName or RUScat_ru:FullIdentityCardName">
			<xsl:apply-templates select="RUScat_ru:IdentityCardCode"/>
			<xsl:text> </xsl:text>
			<xsl:apply-templates select="RUScat_ru:IdentityCardName"/>
			<xsl:if test="not(RUScat_ru:IdentityCardName) and RUScat_ru:FullIdentityCardName">
				<xsl:apply-templates select="RUScat_ru:FullIdentityCardName"/>
			</xsl:if>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:CountryCode">
			<xsl:text>(</xsl:text>
			<xsl:apply-templates select="RUScat_ru:CountryCode"/>
			<xsl:text>) </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardSeries">
			<xsl:text>серия </xsl:text>
			<xsl:apply-templates select="RUScat_ru:IdentityCardSeries"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardNumber">
			<xsl:text>№ </xsl:text>
			<xsl:apply-templates select="RUScat_ru:IdentityCardNumber"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardDate or RUScat_ru:OrganizationName or RUScat_ru:IssuerCode"> выдан </xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardDate">
		<xsl:apply-templates select="RUScat_ru:IdentityCardDate" mode="russian_date"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:OrganizationName or RUScat_ru:IssuerCode">
			<xsl:apply-templates select="RUScat_ru:OrganizationName"/>
			<xsl:if test="RUScat_ru:IssuerCode"> код подразделения: <xsl:apply-templates select="RUScat_ru:IssuerCode"/>
			</xsl:if>
			<xsl:text> </xsl:text>
		</xsl:if>
	</xsl:template>
	<xsl:template mode="goodDescr" match="*">
		<xsl:text>Товар № </xsl:text>
		<xsl:apply-templates select="exr:GoodsNumeric"/>
		<xsl:text> - </xsl:text>
		<xsl:apply-templates select="exr:GoodsDescription"/>
	</xsl:template>
	<xsl:template mode="doc" match="*">
		<xsl:apply-templates select="cat_ru:PrDocumentName"/>
		<xsl:if test="cat_ru:PrDocumentNumber">
			<xsl:text> № </xsl:text>
			<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
		</xsl:if>
		<xsl:if test="cat_ru:PrDocumentDate">
			<xsl:text> от </xsl:text>
			<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
		</xsl:if>
	</xsl:template>
	<xsl:template mode="gtd_num" match="*">
		<xsl:apply-templates select="cat_ru:CustomsCode"/>
		<xsl:apply-templates select="exr:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:if test="cat_ru:RegistrationDate"><xsl:apply-templates select="cat_ru:RegistrationDate" mode="number_date"/></xsl:if>
		<xsl:if test="exr:RegistrationDate"><xsl:apply-templates select="exr:RegistrationDate" mode="number_date"/></xsl:if>
		<xsl:text>/</xsl:text>
		<xsl:if test="exr:AddNumber and exr:AddNumber != ''">
			<xsl:choose>
				<xsl:when test="exr:AddNumber = 'ЗВ'">
					<xsl:variable name="xpath_AddNumber">
						<xsl:call-template name="get_xpath">
							<xsl:with-param name="node" select="exr:AddNumber"/>
						</xsl:call-template>
					</xsl:variable>
					<element xml_node="{$xpath_AddNumber}">
						<xsl:text>В</xsl:text>
					</element>
				</xsl:when>
				<xsl:otherwise>
					<xsl:apply-templates select="exr:AddNumber"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:if>
		<xsl:if test="cat_ru:GTDNumber"><xsl:apply-templates select="cat_ru:GTDNumber"/></xsl:if>
		<xsl:if test="exr:MPO_Number"><xsl:apply-templates select="exr:MPO_Number"/></xsl:if>
		<xsl:if test="catESAD_cu:TransportModeCode">
			<xsl:text> </xsl:text>
			<xsl:apply-templates select="catESAD_cu:TransportModeCode"/>
		</xsl:if>
		<xsl:if test="exr:ObjectOrdinal or exr:HouseWaybill">
			<xsl:text> индивидуальная накладная: № п/п </xsl:text>
			<xsl:apply-templates select="exr:ObjectOrdinal"/>
			<xsl:text> № </xsl:text>
			<xsl:apply-templates select="exr:HouseWaybill"/>
		</xsl:if>
	</xsl:template>
	<xsl:template name="number_date">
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
