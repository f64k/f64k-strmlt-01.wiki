<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:rr="urn:customs.ru:Information:CustomsDocuments:Review_Report:5.24.0">
	<!-- Шаблон для типа Review_ReportType -->
	<xsl:output indent="no"/>
	<xsl:template match="rr:Review_Report">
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



                  .bordered { border-collapse: collapse; border: 1px solid black;}
                  td.bordered
                  {
                  border: solid 1px windowtext;
                  padding: 5px;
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
										<b>
											<xsl:text>ОТЧЕТ О РЕЦЕНЗИРОВАНИИ</xsl:text><br/>
											<xsl:text>№ </xsl:text>
											<xsl:apply-templates select="rr:ReportNumber"/>
										</b>
									</font>
								</td>
							</tr>
							<tr align="center">
								<td>
									<br/>
									<span style="display:inline-block; border-bottom: 1px solid black">
										<xsl:apply-templates select="rr:SMSInfo/rr:Name"/>
									</span>
								</td>
							</tr>
							<tr align="center">
								<td style="font-size:8pt;">(наименование НМС)</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<br/>
					<table>
						<tbody>
							<tr>
								<td>
									<xsl:text>1. Основание для проведения рецензирования</xsl:text>
									<br/>
									<xsl:text>Заявка на проведение рецензирования № </xsl:text>
									<xsl:apply-templates select="rr:ApplicationNumber"/>
									<br/>
									<xsl:text>Поручение(я) на проведение рецензирования</xsl:text>
								</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:for-each select="rr:OrderNumber">
										<xsl:if test="position() != 1"><br/></xsl:if>
										<xsl:text>№ </xsl:text>
										<xsl:apply-templates select="."/>
									</xsl:for-each>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
									<xsl:text>2. Номер и дата заключения(ий) таможенного эксперта (эксперта)</xsl:text>
								</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:apply-templates select="rr:ExpertSummary"/>
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
									<xsl:text>3. По результатам рецензирования установлено</xsl:text>
								</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:apply-templates select="rr:ReviewResults"/>
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
									<xsl:text>4. Установленные факты, свидетельствующие о необоснованности выводв таможенного эксперта (эксперта) (при их наличии), включая информацию о позиции таможенного эксперта (эксперта) по данным фактам и результаты обсуждения членами НМС</xsl:text>
								</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:apply-templates select="rr:UnfoundednessConclFactc"/>
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
									<xsl:text>5. Предложения о проведении внепланового рецензирования таможенных экспертиз (экспертиз) по конкретной экспертной специальности и (или) специализации</xsl:text>
								</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:apply-templates select="rr:ProposalsReviewSpecific"/>
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
									<xsl:text>6. Предложения о проведении внепланового рецензирования таможенных экспертиз (экспертиз) конкретного таможенного эксперта (эксперта)</xsl:text>
								</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:apply-templates select="rr:ProposalsReviewExpert"/>
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
									<xsl:text>7. Рекомендации, направленные на обеспечение единообразных подходв к производству таможенных экспертиз (экспертиз)</xsl:text>
								</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:apply-templates select="rr:Recommendations"/>
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
									<xsl:text>8. Предложения о необходимости либо отсутствии необходимости разработки методических документов</xsl:text>
								</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:apply-templates select="rr:ProposalsMethodological"/>
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
									<xsl:text>9. Предложения о мерах реагирования в отношении таможенных экспертов (экспертов), в заключениях которых установлены иные недостатки (технические ошибки, опечатки и т.д.)</xsl:text>
								</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:apply-templates select="rr:SuggestionsForResponse"/>
									<br/>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<br/>
					<table>
						<tbody>
							<tr valign="top">
								<td width="80%">
									<xsl:text>Председатель НМС</xsl:text>
									<xsl:apply-templates select="rr:SMSHead"/>
								</td>
								<td width="20%" valign="bottom"><br/>подпись</td>
							</tr>
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:CustomsType -->
	<xsl:template match="rr:CustomsCode">
		<xsl:apply-templates select="*[local-name() = 'Code']"/>
		<xsl:if test="*[local-name() = 'OfficeName']">
			<xsl:text>, </xsl:text>
			<xsl:apply-templates select="*[local-name() = 'OfficeName']"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа rr:ExpertSummaryType -->
	<xsl:template match="rr:ExpertSummary">
		<xsl:if test="position() != 1"><br/></xsl:if>
		<xsl:text>№ </xsl:text>
		<xsl:apply-templates select="rr:ExpertSummaryNumber"/>
		<xsl:text> от </xsl:text>
		<xsl:apply-templates select="rr:ExpertSummaryDate" mode="russian_date"/>
	</xsl:template>
	<!-- Шаблон для типа rr:ReviewNumberType -->
	<xsl:template match="rr:ReportNumber|rr:OrderNumber|rr:ApplicationNumber">
		<xsl:apply-templates select="*[local-name() = 'Letter']"/><xsl:apply-templates select="*[local-name() = 'SMSCode']"/><xsl:text>.</xsl:text><xsl:apply-templates select="*[local-name() = 'Date']" mode="num_date"/><xsl:text>.</xsl:text><xsl:apply-templates select="*[local-name() = 'Number']"/>
	</xsl:template>
	<!-- Шаблон для типа rr:SMSHeadType -->
	<xsl:template match="rr:SMSHead">
		<xsl:if test="rr:CustomsCode">
			<br/>
			<xsl:apply-templates select="rr:CustomsCode"/>
		</xsl:if>
		<xsl:if test="cat_ru:PersonPost">
			<br/>
			<xsl:apply-templates select="cat_ru:PersonPost"/>
		</xsl:if>
		<br/>
		<xsl:apply-templates select="cat_ru:PersonSurname"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="cat_ru:PersonName"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="cat_ru:PersonMiddleName"/>
	</xsl:template>
	<!-- Шаблон для типа rr:SMSInfoType -->
	<xsl:template match="rr:SMSInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код НМС</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rr:SMSCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rr:Name"/>
					</td>
				</tr>
			</table>
		</div>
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
	<xsl:template match="//*[local-name()='Review_Report']//*" priority="-1">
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
