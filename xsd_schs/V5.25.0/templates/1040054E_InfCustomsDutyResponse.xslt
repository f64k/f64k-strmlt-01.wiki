<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:icds="urn:customs.ru:ELSDocuments:InfCustomsDutyResponse:5.24.0">
	<!-- Шаблон для типа InfCustomsDutyResponseType -->
	<xsl:template match="icds:InfCustomsDutyResponse">
		<xsl:param name="w" select="190" />
		<html>
			<head>
				<style>
					body
					{background: #cccccc;}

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
							<td align="center" class="title">
								<font size="4">
									<b>Ответ на запрос предоставления сведений о суммах ввозных таможенных пошлин, подлежащих к зачислению в Федеральный Бюджет</b>
								</font>
							</td>
						</tr>
					</tbody>
				</table>
				<!--br />
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Уникальный идентификатор документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:DocumentID" />
						</td>
					</tr>
				</table>
				<xsl:if test="cat_ru:RefDocumentID">
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="cat_ru:RefDocumentID" />
							</td>
						</tr>
					</table>
				</xsl:if-->
				<table class="bordered">
					<tbody>
						<tr>
							<td class="graphMain bordered" colspan="3"><b>Наименование резидента:</b></td>
							<td class="graphMain bordered" colspan="4">
								<xsl:apply-templates select="icds:OrganizationName" />
							</td>
						</tr>
						<tr>
							<td class="graphMain bordered" colspan="2"><b>ИНН:</b></td>
							<td class="graphMain bordered" colspan="2">
								<xsl:apply-templates select="icds:INN" />
							</td>
							<td class="graphMain bordered"><b>КПП:</b></td>
							<td class="graphMain bordered" colspan="2">
								<xsl:if test="icds:KPP">
									<xsl:apply-templates select="icds:KPP" />
								</xsl:if>
							</td>
						</tr>
						<tr class="title" align="center">
							<td class="graphMain bordered"><b>№ п/п</b></td>
							<td class="graphMain bordered"><b>Номер документа начислений</b></td>
							<td class="graphMain bordered"><b>Сумма уплаченной ввозной таможенной пошлины (руб)</b></td>
							<td class="graphMain bordered"><b>Сумма ввозной таможенной пошлины после распределения (руб)</b></td>
							<td class="graphMain bordered"><b>Норматив распределения сумм ввозных таможенных пошлин</b></td>
							<td class="graphMain bordered"><b>Дата поступления запроса из Минпромторга России</b></td>
							<td class="graphMain bordered"><b>Дата направления сведений в Минпромторг России</b></td>
						</tr>
						<xsl:for-each select="icds:DeclarationInfo">
							<xsl:variable name="pos" select="position()"/>
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w" />
								<xsl:with-param name="pos" select="$pos" />
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
				</div>
			</body>
		</html>
	</xsl:template>

	<!-- Шаблон для типа icds:DeclarationInfoType -->
	<xsl:template match="icds:DeclarationInfo">
		<xsl:param name="wdth" select="0" />
		<xsl:param name="pos" select="1" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="$pos" />
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="icds:DocumentInfo">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="icds:PaidCustDuty" mode="translate_number" />
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="icds:SharedCustDuty" mode="translate_number" />
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="icds:CustDutyNorm" mode="translate_number" />
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="icds:RequestReceiptDate"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="icds:ResponseDirectionDate"/>
					</xsl:call-template>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="icds:DocumentInfo">
		<xsl:value-of select="cat_ru:CustomsCode"/>/
		<xsl:call-template name="gdt_date">
			<xsl:with-param name="dateIn" select="cat_ru:RegistrationDate"/>
		</xsl:call-template>/
		<xsl:value-of select="cat_ru:GTDNumber"/>
	</xsl:template>
	<xsl:template name="gdt_date">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/><xsl:value-of select="substring($dateIn,6,2)"/><xsl:value-of select="substring($dateIn,3,2)"/>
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
	<xsl:template match="//*[local-name()='InfCustomsDutyResponse']//*" priority="-1">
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