<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:ro="urn:customs.ru:Information:CustomsDocuments:Review_Order:5.24.0">
	<!-- Шаблон для типа Review_OrderType -->
	<xsl:output indent="no"/>
	<xsl:template match="ro:Review_Order">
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
										<b>Поручение</b><br/>
										<xsl:text>на проведение рецензирования № </xsl:text>
										<xsl:apply-templates select="ro:OrderNumber"/>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr>
								<td>
									<xsl:text>На основании заявки на проведение рецензирования № </xsl:text>
									<xsl:apply-templates select="ro:ApplicationNumber"/> поручаю рецензенту(ам):
								</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:apply-templates select="ro:Reviewer"/>
								</td>
							</tr>
							<tr>
								<td>
									<xsl:text>провести рецензирование заключения эксперта</xsl:text>
								</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:text>№ </xsl:text>
									<xsl:apply-templates select="ro:ExpertSummary/ro:ExpertSummaryNumber"/>
									<xsl:text> от </xsl:text>
									<xsl:apply-templates select="ro:ExpertSummary/ro:ExpertSummaryDate" mode="russian_date"/>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
									<xsl:text>Рецензию подготовить и направить председателю НМС</xsl:text>
									<br/>
									<xsl:text>до </xsl:text>
									<xsl:apply-templates select="ro:ReviewDate" mode="russian_date"/>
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
									<xsl:apply-templates select="ro:SMSHead"/>
								</td>
								<td width="20%" valign="bottom"><br/>подпись</td>
							</tr>
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа ro:ReviewNumberType -->
	<xsl:template match="ro:ApplicationNumber|ro:OrderNumber">
		<xsl:apply-templates select="*[local-name() = 'Letter']"/><xsl:apply-templates select="*[local-name() = 'SMSCode']"/><xsl:text>.</xsl:text><xsl:apply-templates select="*[local-name() = 'Date']" mode="num_date"/><xsl:text>.</xsl:text><xsl:apply-templates select="*[local-name() = 'Number']"/>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:CustomsType -->
	<xsl:template match="ro:CustomsCode">
		<xsl:apply-templates select="*[local-name() = 'Code']"/>
		<xsl:if test="*[local-name() = 'OfficeName']">
			<xsl:text>, </xsl:text>
			<xsl:apply-templates select="*[local-name() = 'OfficeName']"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа ro:ExpertSummaryType -->
	<xsl:template match="ro:ExpertSummary">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер заключения эксперта</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="ro:ExpertSummaryNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата заключения эксперта</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="ro:ExpertSummaryDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ro:ReviewPersonType -->
	<xsl:template match="ro:Reviewer">
		<xsl:if test="position() != 1"><br/></xsl:if>
		<xsl:value-of select="position()"/>
		<xsl:text>. </xsl:text>
		<xsl:apply-templates select="cat_ru:PersonSurname"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="cat_ru:PersonName"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="cat_ru:PersonMiddleName"/>
		<xsl:if test="cat_ru:PersonPost">
			<xsl:text>, </xsl:text>
			<xsl:apply-templates select="cat_ru:PersonPost"/>
		</xsl:if>
		<xsl:text>, </xsl:text>
		<xsl:apply-templates select="ro:CustomsCode"/>
	</xsl:template>
	<!-- Шаблон для типа ro:ReviewPersonType -->
	<xsl:template match="ro:SMSHead">
		<xsl:if test="ro:CustomsCode">
			<br/>
			<xsl:apply-templates select="ro:CustomsCode"/>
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
	<xsl:template match="//*[local-name()='Review_Order']//*" priority="-1">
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
