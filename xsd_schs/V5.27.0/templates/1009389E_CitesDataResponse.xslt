<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:cdres="urn:customs.ru:Information:SQDocuments:CitesDataResponse:5.24.0">
	<!-- Шаблон для типа CitesDataResponseType -->
	<xsl:template match="cdres:CitesDataResponse">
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
										<b>Ответ на запрос на предоставление данных из реестра СИТЕС</b>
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
					<xsl:if test="cdres:Permit">
						<div class="title marg-top">Сведения из разрешения</div>
						<div>
							<xsl:apply-templates select="cdres:Permit">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа cdres:ComponentType -->
	<xsl:template match="cdres:Component">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<table style="width:100%; border: solid 0px windowtext">
			<tr>
				<td>
					<xsl:apply-templates select="cdres:Name"/>
					<xsl:text>, количество: </xsl:text>
					<xsl:apply-templates select="cdres:Quantity"/>
					<xsl:text>, величина: </xsl:text>
					<xsl:apply-templates select="cdres:Value" mode="translate_number"/>
					 (<xsl:apply-templates select="cdres:UnitsOfMeasure"/> )
				</td>
			</tr>
		</table>
	</xsl:template>
	<!-- Шаблон для типа cdres:PermitType -->
	<xsl:template match="cdres:Permit">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cdres:BDRDID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор документа по БД РД</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdres:BDRDID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер разрешения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cdres:Number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата выдачи разрешения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cdres:Date" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Должность подписанта</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cdres:Position"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ФИО подписанта</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cdres:Signer"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cdres:IsCancelled">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Является аннулированным</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="cdres:IsCancelled='true' or cdres:IsCancelled='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="cdres:IsCancelled='false' or cdres:IsCancelled='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="cdres:IsCancelled"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Срок действия разрешения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cdres:Validity" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Входящий номер заявления на выдачу разрешения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cdres:Incoming"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ИНН</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cdres:INN"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование юридического или физического лица</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cdres:Title"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Адрес юридического или физического лица</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cdres:Address"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cdres:DestinationPersonDetails">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Куда вывозится (импортер / экспортер) с указанием адреса</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="cdres:DestinationPersonDetails">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Вид разрешения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="cdres:Kind='1'">
								<xsl:text>импорт</xsl:text>
							</xsl:when>
							<xsl:when test="cdres:Kind='2'">
								<xsl:text>экспорт</xsl:text>
							</xsl:when>
							<xsl:when test="cdres:Kind='3'">
								<xsl:text>реэкспорт</xsl:text>
							</xsl:when>
							<xsl:when test="cdres:Kind='4'">
								<xsl:text>передвижные выставки</xsl:text>
							</xsl:when>
							<xsl:when test="cdres:Kind='5'">
								<xsl:text>сертификат о происхождении</xsl:text>
							</xsl:when>
							<xsl:when test="cdres:Kind='6'">
								<xsl:text>преконвенционный сертификат</xsl:text>
							</xsl:when>
							<xsl:when test="cdres:Kind='7'">
								<xsl:text>заявление на интродукцию</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="cdres:Kind"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<xsl:if test="cdres:Purpose">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Цель перемещения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdres:Purpose"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdres:Import">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Страна импорта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdres:Import"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdres:ImporterDetails">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование и адрес импортера</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="cdres:ImporterDetails">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
								  <xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdres:Export">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Страна экспорта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdres:Export"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdres:ExporterDetails">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование и адрес экспортера или реэкспортера</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="cdres:ExporterDetails">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdres:Reexport">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Страна предыдущего реэкспорта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdres:Reexport"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdres:Origin">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Страна происхождения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdres:Origin"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdres:Birth">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата приобретения или происхождения образцов</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdres:Birth" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdres:Source">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Источник происхождения, способ получения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdres:Source"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdres:Specials">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Особые условия</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdres:Specials"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<div class="title marg-top">Образец</div>
			<table class="bordered">
				<tbody>
					<tr class="title" align="center">
						<td class="graphMain bordered">Русское наименование животного или растения</td>
						<td class="graphMain bordered">Латинское наименование животного или растения</td>
						<td class="graphMain bordered">Приложение СИТЕС №</td>
						<td class="graphMain bordered">Пункт по порядку</td>
						<td class="graphMain bordered">Часть образца</td>
					</tr>
					<xsl:for-each select="cdres:Sample">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cdres:SampleType -->
	<xsl:template match="cdres:Sample">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cdres:DesignationRus"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cdres:DesignationLat"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="cdres:AppendiceNumber='1'">
							<xsl:text>I</xsl:text>
						</xsl:when>
						<xsl:when test="cdres:AppendiceNumber='2'">
							<xsl:text>II</xsl:text>
						</xsl:when>
						<xsl:when test="cdres:AppendiceNumber='3'">
							<xsl:text>III</xsl:text>
						</xsl:when>
						<xsl:when test="cdres:AppendiceNumber='4'">
							<xsl:text>II / I</xsl:text>
						</xsl:when>
						<xsl:when test="cdres:AppendiceNumber='5'">
							<xsl:text>I / II</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="cdres:AppendiceNumber"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cdres:Ordinal"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cdres:Component">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
			</tr>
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
	<xsl:template match="//*[local-name()='CitesDataResponse']//*" priority="-1">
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