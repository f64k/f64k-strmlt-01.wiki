<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:fsbngp="urn:customs.ru:Information:SQDocuments:FsbNonGrataPerson:5.19.0">
	<!-- Шаблон для типа FsbNonGrataPersonRequestType -->
	<xsl:template match="fsbngp:FsbNonGrataPersonRequest">
		<xsl:param name="w" select="190"/>
		<html>
			<head>
				<style>
                  body {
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
									<font size="4">
										<b>Запрос сведений о лицах, в отношении которых приняты решения о неразрешении въезда в РФ, решения об отмене решения о неразрешении въезда в РФ </b>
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
								<xsl:apply-templates select="cat_ru:DocumentID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="cat_ru:RefDocumentID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="cat_ru:RefDocumentID"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата и время формирования запроса</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="fsbngp:TimeStamp"/>
							</td>
						</tr>
					</table>
					<xsl:if test="fsbngp:UID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Уникальный идентификатор (UID) АИС</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="fsbngp:UID"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Код ФОИВ (Общероссийский классификатор органов государственной власти и управления ОК 006-2011 )</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="fsbngp:CodeFOIV"/>
							</td>
						</tr>
					</table>
					<xsl:if test="fsbngp:StopEntranceFTS">
						<div class="title marg-top">Неразрешение въезда (ФТС)</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">ФИО латинское написание</td>
									<td class="graphMain bordered">ФИО кириллическое написание</td>
									<td class="graphMain bordered">Пол (ОК 018-2014)</td>
									<td class="graphMain bordered">Дата рождения</td>
									<td class="graphMain bordered">Место рождения (при наличии)</td>
									<td class="graphMain bordered">Сведения о документе личности</td>
									<td class="graphMain bordered">Сведения о подразделении</td>
									<td class="graphMain bordered">Сведения о решении о неразрешении въезда в Российскую Федерацию в отношении иностранного гражданина или лица без гражданства</td>
									<td class="graphMain bordered">Дополнительные сведения, имеющиеся у ФОИВ и способствующие однозначной идентификации лица (при наличии)</td>
									<td class="graphMain bordered">Фотография лица, дактилоскопическая информация  сканированные копии документов, способствующие однозначной идентификации лица (при наличии)</td>
								</tr>
								<xsl:for-each select="fsbngp:StopEntranceFTS">
									<xsl:apply-templates select=".">
										<xsl:with-param name="wdth" select="$w"/>
									</xsl:apply-templates>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="fsbngp:CancelEntranceFTS">
						<div class="title marg-top">Въезд в РФ разрешен (ФТС)</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">ФИО латиница</td>
									<td class="graphMain bordered">ФИО кириллица</td>
									<td class="graphMain bordered">Пол (ОК 018-2014)</td>
									<td class="graphMain bordered">Дата рождения</td>
									<td class="graphMain bordered">Гражданство Общероссийский классификатор стран мира ОК (МК (ИСО 3166) 004-97) 025-2001 (ОКСМ)</td>
									<td class="graphMain bordered">Сведения о подразделении</td>
									<td class="graphMain bordered">Решение об отмене решения о неразрешении въезда в Российскую Федерацию в отношении иностранного гражданина или лица без гражданства</td>
									<td class="graphMain bordered">Дополнительные сведения, имеющиеся у ФОИВ и способствующие однозначной идентификации лица (при наличии)</td>
								</tr>
								<xsl:for-each select="fsbngp:CancelEntranceFTS">
									<xsl:apply-templates select=".">
										<xsl:with-param name="wdth" select="$w"/>
									</xsl:apply-templates>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа fsbngp:AppliedDocumentType -->
	<xsl:template match="fsbngp:AppliedDocument">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:for-each select="*">
			<xsl:if test="position()!=1">, </xsl:if>
			<xsl:apply-templates select="."/>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа fsbngp:CancelEntranceFTSType -->
	<xsl:template match="fsbngp:CancelEntranceFTS">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:if test="fsbngp:PhysicalPersonLatin">
						<xsl:apply-templates select="fsbngp:PhysicalPersonLatin">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="fsbngp:PhysicalPersonCyrillic">
						<xsl:apply-templates select="fsbngp:PhysicalPersonCyrillic">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="fsbngp:Sex" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="fsbngp:Birthday" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="fsbngp:Citizenship">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:apply-templates select="." mode="no_mode"/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="fsbngp:Subdivision">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="fsbngp:DecisionCancel">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="fsbngp:Additional_Information"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа fsbngp:CitizenshipType -->
	<xsl:template match="fsbngp:Citizenship">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:apply-templates select="fsbngp:Nationality"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="fsbngp:NumberDocument"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="fsbngp:DateDelivery" mode="russian_date"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="fsbngp:PersonalNo"/>
	</xsl:template>
	<!-- Шаблон для типа fsbngp:ContactType -->
	<xsl:template match="fsbngp:Contact">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:apply-templates select="fsbngp:Employee"/>
		<xsl:apply-templates select="fsbngp:Phone"/>
	</xsl:template>
	<!-- Шаблон для типа fsbngp:DecisionStopType -->
	<xsl:template match="fsbngp:Decision">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:for-each select="*">
			<xsl:if test="position()!=1">, </xsl:if>
			<xsl:choose>
				<xsl:when test="contains(local-name(), 'Date')">
					<xsl:apply-templates select="." mode="russian_date"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:apply-templates select="."/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа fsbngp:DecisionCancelFTSType -->
	<xsl:template match="fsbngp:DecisionCancel">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:for-each select="*">
			<xsl:if test="position()!=1">, </xsl:if>
			<xsl:choose>
				<xsl:when test="contains(local-name(), 'Date')">
					<xsl:apply-templates select="." mode="russian_date"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:apply-templates select="."/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа fsbngp:PersonCyrillicType -->
	<xsl:template match="fsbngp:Employee">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:apply-templates select="fsbngp:FamilyName"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="fsbngp:FirstName"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="fsbngp:Patronymic"/>
	</xsl:template>
	<!-- Шаблон для типа fsbngp:PhysicalPersonCyrillicType -->
	<xsl:template match="fsbngp:OptionalPhysicalPersonCyrillic">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:apply-templates select="fsbngp:FamilyName"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="fsbngp:FirstName"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="fsbngp:Patronymic"/>
	</xsl:template>
	<!-- Шаблон для типа fsbngp:PhysicalPersonLatinType -->
	<xsl:template match="fsbngp:OptionalPhysicalPersonLatin">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:apply-templates select="fsbngp:FamilyName"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="fsbngp:FirstName"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="fsbngp:Patronymic"/>
	</xsl:template>
	<!-- Шаблон для типа fsbngp:PhysicalPersonCyrillicType -->
	<xsl:template match="fsbngp:PhysicalPersonCyrillic">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:apply-templates select="fsbngp:FamilyName"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="fsbngp:FirstName"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="fsbngp:Patronymic"/>
	</xsl:template>
	<!-- Шаблон для типа fsbngp:PhysicalPersonLatinType -->
	<xsl:template match="fsbngp:PhysicalPersonLatin">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:apply-templates select="fsbngp:FamilyName"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="fsbngp:FirstName"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="fsbngp:Patronymic"/>
	</xsl:template>
	<!-- Шаблон для типа fsbngp:StopEntranceFTSType -->
	<xsl:template match="fsbngp:StopEntranceFTS">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="fsbngp:OptionalPhysicalPersonLatin"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="fsbngp:OptionalPhysicalPersonCyrillic"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="fsbngp:Sex" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="fsbngp:Birthday" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="fsbngp:PlaceBirthday"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="fsbngp:Citizenship">
						<xsl:apply-templates select="fsbngp:Citizenship">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="fsbngp:Subdivision">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="fsbngp:Decision">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="fsbngp:Additional_Information"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="fsbngp:AppliedDocument">
						<xsl:apply-templates select="fsbngp:AppliedDocument">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа fsbngp:SubdivisionType -->
	<xsl:template match="fsbngp:Subdivision">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:apply-templates select="fsbngp:NameSubdivision"/>
		<br/>
		<xsl:for-each select="fsbngp:Contact">
			<xsl:apply-templates select=".">
				<xsl:with-param name="wdth" select="$w"/>
			</xsl:apply-templates>
		</xsl:for-each>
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
	<xsl:template match="//*[local-name()='FsbNonGrataPersonRequest']//*" priority="-1">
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
