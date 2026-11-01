<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:brr_req="urn:customs.ru:Information:SQDocuments:BankReestrRegisterReq:5.24.0">
	<!-- Шаблон для типа BankReestrRegisterReqType -->
	<xsl:template match="brr_req:BankReestrRegisterReq">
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
			<b>Сведения, необходимые для ведения реестра банков, обладающих правом выдачи банковских гарантий (реестр банков)</b>
			</font>
			</td>
			</tr>
			</tbody>
			</table>
			<br />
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
			</xsl:if>
			<table>
			<tr>
			<td class="annot graphMain" style="width:50%">Уникальный идентификатор запроса (GUID)</td>
			<td class="value graphMain" style="width:50%">
			<xsl:apply-templates select="brr_req:IdDoc" />
			</td>
			</tr>
			</table>
			<div class="title marg-top">Основные сведения</div>
			<table class="bordered">
			<tbody>
			<tr class="title">
			<td class="graphMain bordered">Дата формирования сведений ЦБ РФ</td>
			<td class="graphMain bordered">Полное наименование банка</td>
			<td class="graphMain bordered">Регистрационный номер банка по КГРКО</td>
			<td class="graphMain bordered">Соответствие банка требованиям</td>
			</tr>
			<xsl:for-each select="brr_req:BasicInfo">
			<xsl:apply-templates select=".">
			<xsl:with-param name="wdth" select="$w" />
			</xsl:apply-templates>
			</xsl:for-each>
			</tbody>
			</table>
			</div>
			</body>
		</html>
	</xsl:template>

	<!-- Шаблон для типа brr_req:AddInfoType -->
	<xsl:template match="brr_req:AddInfo">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Величина собственных средств (капитала) банка</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="brr_req:Capital" mode="translate_number" />
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Участие банка в системе обязательного страхования вкладов в банках Российской Федерации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="brr_req:DIS='true' or brr_req:DIS='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="brr_req:DIS='false' or brr_req:DIS='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="brr_req:DIS" />
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Нахождение банка под прямым или косвенным контролем Центрального банка Российской Федерации или Российской Федерации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="brr_req:CBControl='true' or brr_req:CBControl='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="brr_req:CBControl='false' or brr_req:CBControl='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="brr_req:CBControl" />
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа brr_req:BankCompianceType -->
	<xsl:template match="brr_req:BankCompiance">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="brr_req:AddInfo">
				<div class="title marg-top">Дополнительные сведения</div>
				<div>
					<xsl:apply-templates select="brr_req:AddInfo">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<div class="title marg-top">Сведения о наличии кредитного рейтинга по национальной рейтинговой шкале для Российской Федерации</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Наименование кредитного рейтингового агентства</td>
						<td class="graphMain bordered">Идентификационный номер налогоплательщика кредитного рейтингового агентства</td>
						<td class="graphMain bordered">Уровень кредитного рейтинга по национальной рейтинговой шкале для Российской Федерации</td>
					</tr>
					<xsl:for-each select="brr_req:RA">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w" />
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сведения о несоответствии банка, включенного в реестр банков, обладающих правом выдачи банковских гарантий (БГ)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="brr_req:BankMismatch" />
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа brr_req:BasicInfoType -->
	<xsl:template match="brr_req:BasicInfo">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="brr_req:DateForm" mode="russian_date" />
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="brr_req:BankName" />
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="brr_req:BankRegNum" />
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="brr_req:BankCompiance">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа brr_req:RAType -->
	<xsl:template match="brr_req:RA">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered" style="width:50%">
					<xsl:if test="brr_req:RA_Name">
						<xsl:apply-templates select="brr_req:RA_Name" />
					</xsl:if>
				</td>
				<td class="graphMain bordered" style="width:50%">
					<xsl:apply-templates select="brr_req:RA_INN" />
				</td>
				<td class="graphMain bordered" style="width:50%">
					<xsl:if test="brr_req:RA_BankRating">
						<xsl:apply-templates select="brr_req:RA_BankRating" />
					</xsl:if>
				</td>
			</tr>
		</div>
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
	<xsl:template match="//*[local-name()='BankReestrRegisterReq']//*" priority="-1">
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