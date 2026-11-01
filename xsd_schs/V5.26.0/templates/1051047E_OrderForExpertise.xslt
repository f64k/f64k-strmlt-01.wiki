<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:ofp="urn:customs.ru:Information:CustomsDocuments:OrderForExpertise:5.25.0">
	<!-- Шаблон для типа OrderForExpertiseType -->
	<xsl:template match="ofp:OrderForExpertise">
		<xsl:param name="w" select="190" />
		<html>
			<head>
				<style>
					body
					{
						background: #cccccc;
						font-family: Arial;
					}

					div
					{white-space: normal;}

					div.page
					{margin: 10px auto;
					margin-top: 6pt;
					margin-bottom: 6pt;
					padding: 10mm 10mm 10mm 20mm;
					background: #ffffff;
					border: solid 1pt #000000;}

					.marg-top
					{margin-top:5mm;}

					table
					{width: 100%;
					border: 0;
					empty-cells: show;
					border-collapse: collapse;
					margin-top: 1px;}

					table.border tr td
					{border: 1px solid windowtext;}

					.value
					{border-bottom: solid 1px black;
					font-family: Arial;
					font-size: 11pt;
					font-style: italic;}

					.notvalue
					{font-family: Arial;
					font-size: 11pt;}

					.annot
					{font-family: Arial;
					font-size: 11pt;}

					.title
					{font-weight:bold;
					font-family: Arial;
					font-size: 11pt;}

					tr.title td
					{font-weight:bold;
					font-family: Arial;
					font-size: 9pt;}

					.bordered
					{border-collapse: collapse;}

					td.bordered
					{border: solid 1px windowtext;}

					td.graphMain
					{vertical-align:top;}

					td.value.graphMain
					{vertical-align:bottom;}
				</style>
			</head>
			<body>
				<div class="page" style="width: {$w}mm;">
					<table>
						<tbody>
							<tr>
								<td align="center" class="graphMain">
									<font size="4">ФЕДЕРАЛЬНАЯ ТАМОЖЕННАЯ СЛУЖБА</font>
									<br/><br/>
								</td>
							</tr>
						</tbody>
					</table>
					<table class="w180">
						<tbody>
							<tr>
								<td class="graphMain" align="center">
									Поручение на производство экспертно-исследовательской работы
								</td>
							</tr>
							<tr>
								<td class="underwrite delim_3"/>
							</tr>
							<tr>
								<td class="graphMain" align="center">
									к ЭИР № 
									<span class="value">
										<xsl:apply-templates select="ofp:ExpertiseNumber" mode="GTDID"/>
									</span>
								</td>
							</tr>
						</tbody>
					</table>
					<br/><br/>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата формирования</td>
							<td class="notvalue graphMain" style="width:50%">
								<xsl:apply-templates select="ofp:OrderDate" mode="russian_date"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Код подразделения, сформировавшего Поручение</td>
							<td class="notvalue graphMain" style="width:50%">
								<xsl:apply-templates select="ofp:InitiatorOrder/ofp:CustomsCode"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Наименование подразделения, сформировавшего Поручение</td>
							<td class="notvalue graphMain" style="width:50%">
								<xsl:apply-templates select="ofp:InitiatorOrder/ofp:Name"/>
							</td>
						</tr>
						</table>
					<xsl:if test="ofp:ReceivedDocument">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Документ, на основании которого выполняется ЭИР</td>
								<td class="notvalue graphMain" style="width:50%">
									<xsl:apply-templates select="ofp:ReceivedDocument"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Способ проведения ЭИР</td>
							<td class="notvalue graphMain" style="width:50%">
								<xsl:choose>
									<xsl:when test="ofp:ExpertiseMethod='1'">
										<xsl:text>Единоличная</xsl:text>
									</xsl:when>
									<xsl:when test="ofp:ExpertiseMethod='2'">
										<xsl:text>Комиссионная</xsl:text>
									</xsl:when>
									<xsl:when test="ofp:ExpertiseMethod='3'">
										<xsl:text>Комплексная</xsl:text>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="ofp:ExpertiseMethod"/>
									</xsl:otherwise>
								</xsl:choose>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Вид ЭИР</td>
							<td class="graphMain notvalue" style="width:50%">
								<xsl:for-each select="ofp:ExpertiseKind">
									<xsl:value-of select="."/>
									<xsl:if test="position()!=last()">
										<xsl:text>, </xsl:text>
									</xsl:if>
								</xsl:for-each>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата поступления объектов для исследования</td>
							<td class="notvalue graphMain" style="width:50%">
								<xsl:apply-templates select="ofp:ResearchObjectsDate" mode="russian_date"/>
								<xsl:text> </xsl:text>
								<xsl:value-of select="substring(ofp:ResearchObjectsDate,12,8)" />
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Предполагаемая дата окончания производства</td>
							<td class="notvalue graphMain" style="width:50%">
								<xsl:apply-templates select="ofp:EstimatedProdEndDate" mode="russian_date"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Категория сложности ЭИР, установленная вручную</td>
							<td class="notvalue graphMain" style="width:50%">
								<xsl:apply-templates select="ofp:ExpertiseCategory"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Подозрение на экстремизм</td>
							<td class="notvalue graphMain" style="width:50%">
								<xsl:choose>
									<xsl:when test="ofp:SuspectedExtremism='1' or ofp:SuspectedExtremism='true' or ofp:SuspectedExtremism='t'">
										<xsl:text>да</xsl:text>
									</xsl:when>
									<xsl:when test="ofp:SuspectedExtremism='0' or ofp:SuspectedExtremism='false' or ofp:SuspectedExtremism='f'">
										<xsl:text>нет</xsl:text>
									</xsl:when>
								</xsl:choose>
							</td>
						</tr>
					</table>
					<br/>
					<div class="marg-top">ФИО экспертов/специалистов, назначенных на проведение ЭИР</div>
					<br/>
					<div>
						<xsl:apply-templates select="ofp:CustomsExpertPerson">
							<xsl:with-param name="wdth" select="$w" />
						</xsl:apply-templates>
					</div>
					<xsl:if test="ofp:InvolvedExpertPerson">
						<div class="marg-top">Информация о привлечении сторонних экспертов:</div>
						<xsl:for-each select="ofp:InvolvedExpertPerson">
							<xsl:value-of select="." />
							<xsl:if test="position()!=last()">
								<xsl:text>, </xsl:text>
							</xsl:if>
						</xsl:for-each>
						<br/>
					</xsl:if>
					<xsl:if test="ofp:Notes">
						<div class="marg-top">Примечание к поручению:</div>
						<xsl:apply-templates select="ofp:Notes"/>
						<br/>
					</xsl:if>
					<xsl:if test="ofp:CustomsPerson">
						<br/><br/>
						<div class="marg-top">Информация о должностном лице, составившем Поручение</div>
						<div>
							<xsl:apply-templates select="ofp:CustomsPerson">
								<xsl:with-param name="wdth" select="$w" />
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>

	<!-- Шаблон для типа ofp:CustomsExpertPersonType -->
	<xsl:template match="ofp:CustomsExpertPerson">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:value-of select="position()"/>
			<xsl:text>. </xsl:text>
			<xsl:value-of select="cat_ru:PersonSurname"/>
			<xsl:text> </xsl:text>
			<xsl:value-of select="cat_ru:PersonName"/>
			<xsl:text> </xsl:text>
			<xsl:value-of select="cat_ru:PersonMiddleName"/>
			<xsl:if test="cat_ru:PersonPost">
				<xsl:text>, </xsl:text>
				<xsl:value-of select="cat_ru:PersonPost"/>
			</xsl:if>
			<xsl:text>, дата назначения - </xsl:text>
			<xsl:apply-templates select="ofp:AppointmentDate" mode="russian_date"/>
			<xsl:text>, </xsl:text>
			<xsl:if test="ofp:Customs/ofp:OfficeName">
				<xsl:value-of select="ofp:Customs/ofp:OfficeName"/>
				<xsl:text> (</xsl:text>
			</xsl:if>
			<xsl:value-of select="ofp:Customs/ofp:Code"/>
			<xsl:if test="ofp:Customs/ofp:OfficeName">
				<xsl:text>)</xsl:text>
			</xsl:if>
			<xsl:choose>
				<xsl:when test="ofp:ExpertSign='1' or ofp:ExpertSign='true' or ofp:ExpertSign='t'">
					<xsl:text>, </xsl:text><xsl:text>главный</xsl:text>
				</xsl:when>
				<xsl:when test="ofp:ExpertSign='0' or ofp:ExpertSign='false' or ofp:ExpertSign='f'">
					<xsl:text><!--не основной эксперт--></xsl:text>
				</xsl:when>
				<!--xsl:otherwise>
					<xsl:value-of select="ofp:MainExpertSign"/>
				</xsl:otherwise-->
			</xsl:choose>
			<br/>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ofp:CustomsPersonType -->
	<xsl:template match="ofp:CustomsPerson">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:PersonPost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Должность</td>
						<td class="notvalue graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PersonPost"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PersonSurname">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ФИО</td>
						<td class="notvalue graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PersonSurname"/>
							<xsl:text> </xsl:text>
							<xsl:apply-templates select="cat_ru:PersonName"/>
							<xsl:text> </xsl:text>
							<xsl:apply-templates select="cat_ru:PersonMiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ofp:Phone">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Телефон</td>
						<td class="notvalue graphMain" style="width:50%">
							<xsl:apply-templates select="ofp:Phone"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="*" mode="GTDID">
		<xsl:apply-templates select="cat_ru:CustomsCode"/><xsl:text>/</xsl:text><xsl:apply-templates select="cat_ru:RegistrationDate" mode="gtd_date"/><xsl:text>/</xsl:text><xsl:apply-templates select="cat_ru:GTDNumber"/>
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
		<xsl:param name="dateIn" />
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)" />
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,6,2)" />
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,1,4)" />
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn" />
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="//*[local-name()='OrderForExpertise']//*" priority="-1">
		<xsl:variable name="xpath">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="current()" />
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath}">
			<xsl:apply-templates />
		</element>
	</xsl:template>
	<xsl:template name="get_xpath">
		<xsl:param name="node" select="." />
		<xsl:variable name="xpath">
			<xsl:for-each select="$node/ancestor-or-self::*">
				<xsl:variable name="name">
					<xsl:value-of select="name()" />
				</xsl:variable>
				<xsl:variable name="pos">
					<xsl:value-of select="count(node()/parent::*/preceding-sibling::*[name()=$name])" />
				</xsl:variable>
				<xsl:choose>
					<xsl:when test="position()=last()">
						<xsl:value-of select="concat($name,'[',$pos,']')" />
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="concat($name,'[',$pos,']','/')" />
					</xsl:otherwise>
				</xsl:choose>
			</xsl:for-each>
		</xsl:variable>
		<xsl:value-of select="$xpath" />
	</xsl:template>
	<xsl:template match="*" mode="date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="." />
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="." />
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="russian_date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="." />
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="." />
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="gtd_date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="gtd_date">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="translate_number">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="." />
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:value-of select="translate(.,'.', ',')" />
		</element>
	</xsl:template>
</xsl:stylesheet>