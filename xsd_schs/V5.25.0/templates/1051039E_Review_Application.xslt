<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:ra="urn:customs.ru:Information:CustomsDocuments:Review_Application:5.24.0">
	<!-- Шаблон для типа Review_ApplicationType -->
	<xsl:output indent="no"/>
	<xsl:template match="ra:Review_Application">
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



                  .bordered { 
					  border-collapse: collapse; 
					  bordere: 1px solid black;
					}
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
									<font size="4">
										<b>
											<xsl:text>ЗАЯВКА НА ПРОВЕДЕНИЕ РЕЦЕНЗИРОВАНИЯ</xsl:text><br/>
											<xsl:text>№ </xsl:text><xsl:apply-templates select="ra:ApplicationNumber"/>
										</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tr>
							<td>
								<xsl:text>На основании </xsl:text>
							</td>
						</tr>
						<tr>
							<td class="bordered" style="padding: 5px;">
								<xsl:apply-templates select="ra:BasisOfReview"/>
							</td>
						</tr>
						<tr>
							<td>
								<xsl:text>провести рецензирование</xsl:text>
							</td>
						</tr>
						<tr>
							<td align="center">
								<xsl:apply-templates select="ra:ReviewKind"/>
							</td>
						</tr>
						<tr>
							<td>
								<xsl:text>заключения(ий) таможенного эксперта (эксперта)</xsl:text>
							</td>
						</tr>
						<tr>
							<td class="bordered" style="padding: 5px;">
								<xsl:apply-templates select="ra:ExpertSummary"/>
							</td>
						</tr>
					</table>
					<br/>
					<br/>
					<table width="100%">
						<tbody>
							<tr>
								<td>Поручить председателю НМС</td>
							</tr>
							<tr>
								<td class="bordered" style="padding: 5px;">
									<xsl:apply-templates select="ra:SMSInfo"/>
									<br/>
								</td>
							</tr>
							<tr>
								<td><br/>Организовать рецензирование заключения(ий) таможенного эксперта (эксперта) по экспертной специальности</td>
							</tr>
							<tr>
								<td class="bordered" style="padding: 5px;">
									<xsl:apply-templates select="ra:Speciality"/>
									<br/>
								</td>
							</tr>
							<tr>
								<td><br/>вид экспертизы</td>
							</tr>
							<tr>
								<td class="bordered" style="padding: 5px;">
									<xsl:for-each select="ra:ExpertiseType">
										<xsl:if test="position() != 1"><br/></xsl:if>
										<xsl:apply-templates select="."/>
									</xsl:for-each>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
									<xsl:text>Дата, до которой должен быть представлен отчет о рецензировании</xsl:text>
								</td>
							</tr>
							<tr>
								<td class="bordered" style="padding: 5px;">
									<xsl:apply-templates select="ra:ReportDate" mode="russian_date"/>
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
									<xsl:text>Инициатор рецензирования</xsl:text>
									<xsl:apply-templates select="ra:ReviewInitiator"/>
								</td>
								<td width="20%" valign="bottom"><br/>подпись</td>
							</tr>
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	<xsl:template match="ra:ReviewKind">
		<table style="table-layout:fixed; width: 50%;">
			<tbody>
				<tr>
					<td width="25%">
						<span style="display: inline-block; width:4mm; height: 4mm; border: 1px solid black; text-align: center;">
							<xsl:if test=". = 1 or translate(substring(., 1, 1), 't', 'T') = 'T'">X</xsl:if>
						</span>
						<xsl:text> плановое</xsl:text>
					</td>
					<td width="25%">
						<span style="display: inline-block; width:4mm; height: 4mm; border: 1px solid black; text-align: center;">
							<xsl:if test=". = 2 or translate(substring(., 1, 1), 'f', 'F') = 'F'">X</xsl:if>
						</span>
						<xsl:text> внеплановое</xsl:text>
					</td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	<!-- Шаблон для типа ra:ReviewNumberType -->
	<xsl:template match="ra:ApplicationNumber">
		<xsl:apply-templates select="ra:Letter"/><xsl:apply-templates select="ra:SMSCode"/><xsl:text>.</xsl:text><xsl:apply-templates select="ra:Date" mode="num_date"/><xsl:text>.</xsl:text><xsl:apply-templates select="ra:Number"/>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:CustomsType -->
	<xsl:template match="ra:CustomsCode">
		<xsl:apply-templates select="*[local-name() = 'Code']"/>
		<xsl:if test="*[local-name() = 'OfficeName']">
			<xsl:text>, </xsl:text>
			<xsl:apply-templates select="*[local-name() = 'OfficeName']"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа ra:ExpertSummaryType -->
	<xsl:template match="ra:ExpertSummary">
		<xsl:if test="position() != 1"><br/></xsl:if>
		<xsl:text>№ </xsl:text>
		<xsl:apply-templates select="ra:ExpertSummaryNumber"/>
		<xsl:text> от </xsl:text>
		<xsl:apply-templates select="ra:ExpertSummaryDate" mode="russian_date"/>
	</xsl:template>
	<!-- Шаблон для типа ra:ReviewInitiatorType -->
	<xsl:template match="ra:ReviewInitiator">
		<xsl:if test="ra:CustomsCode">
			<br/>
			<xsl:apply-templates select="ra:CustomsCode"/>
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
	<!-- Шаблон для типа ra:SMSInfoType -->
	<xsl:template match="ra:SMSInfo">
		<xsl:apply-templates select="ra:SMSCode"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="ra:Name"/>
	</xsl:template>
	<!-- Шаблон для типа ra:SpecialityType -->
	<xsl:template match="ra:Speciality">
		<xsl:if test="position() != 1"><br/></xsl:if>
		<xsl:apply-templates select="ra:SpecialityCode"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="ra:Name"/>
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
	<xsl:template match="//*[local-name()='Review_Application']//*" priority="-1">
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
