<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:PVRes="urn:customs.ru:Information:SQDocuments:PassportValidationResponse:5.24.0">
	<!-- Шаблон для типа PassportValidationResponseType -->
	<xsl:template match="PVRes:PassportValidationResponse">
		<html>
			<head>
				<style>
									body {
									background: #cccccc;
									font-family: Arial;
									}

									div.page {
									width: 277mm;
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
									border: 1px solid gray;
									}

									.graph {
									font-family: Arial;
									font-size: 10pt;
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
									}

									td.graphMain
									{
									vertical-align:top;
									font-size: 10pt;
									}
									td.value.graphMain
									{
									vertical-align:bottom;
									font-size: 10pt;
									}
								</style>
			</head>
			<body>
				<div class="page">
					<table class="w190">
						<tbody>
							<tr>
								<td align="center" class="graphMain">
									<font size="4">
										<b>Проверка действительности паспорта (ответ)</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<table class="w190">
						<tr>
							<td class="annot graphMain" style="width:50%">Уникальный идентификатор документа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="cat_ru:DocumentID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="cat_ru:RefDocumentID">
						<table class="w190">
							<tr>
								<td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="cat_ru:RefDocumentID"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<div class="title marg-top">Результаты запроса</div>
					<table class="bordered w190">
						<tbody>
							<tr class="title">
								<td class="graphMain bordered">Уникальный идентификатор запроса</td>
								<td class="graphMain bordered" width="30%">Данные паспорта, валидность которого проверяется</td>
								<td class="graphMain bordered" width="30%">Ответ по статусу паспорта</td>
								<td class="graphMain bordered">Информация о ИНН</td>
								<td class="graphMain bordered">Признак ИП</td>
								<td class="graphMain bordered">Виды деятельности</td>
							</tr>
							<xsl:for-each select="PVRes:PassportResponse">
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа PVRes:PassportType -->
	<xsl:template match="PVRes:Passport">
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Серия</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="PVRes:DOC_SERIE"/>
				</td>
			</tr>
		</table>
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Номер</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="PVRes:DOC_NUMBER"/>
				</td>
			</tr>
		</table>
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Дата выдачи</td>
				<td class="value graphMain" style="width:50%">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="PVRes:DOC_ISSUEDATE"/>
					</xsl:call-template>
				</td>
			</tr>
		</table>
		<xsl:if test="PVRes:DOC_ISSUER">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Код выдавшего подразделения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="PVRes:DOC_ISSUER"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="PVRes:CITIZEN_LASTNAME">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Фамилия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="PVRes:CITIZEN_LASTNAME"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="PVRes:CITIZEN_FIRSTNAME">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Имя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="PVRes:CITIZEN_FIRSTNAME"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="PVRes:CITIZEN_GIVENNAME">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Отчество</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="PVRes:CITIZEN_GIVENNAME"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="PVRes:CITIZEN_BIRTHDAY">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Дата рождения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="PVRes:CITIZEN_BIRTHDAY"/>
						</xsl:call-template>
					</td>
				</tr>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа PVRes:PassportResponseType -->
	<xsl:template match="PVRes:PassportResponse">
		<tr style="font-size: 10pt;">
			<td class="graphMain bordered">
				<xsl:value-of select="PVRes:ReqID"/>
			</td>
			<td class="graphMain bordered">
				<xsl:if test="PVRes:Passport">
					<xsl:apply-templates select="PVRes:Passport"/>
				</xsl:if>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="PVRes:Status"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="PVRes:INNInfo"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="PVRes:IPSign"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="PVRes:OKVED"/>
			</td>
		</tr>
	</xsl:template>
	
	<xsl:template match="PVRes:OKVED">
		<xsl:if test="position() != 1"><br/></xsl:if>
		<xsl:value-of select="PVRes:OKVEDCode"/>
	</xsl:template>
	
	<xsl:template match="PVRes:IPSign">
		<xsl:choose>
			<xsl:when test=". = 1 or translate(substring(., 1, 1), 't', 'T') = 'T'">ИП действует</xsl:when>
			<xsl:when test=". = 0 or translate(substring(., 1, 1), 'f', 'F') = 'T'">Нет сведений о действующем ИП</xsl:when>
		</xsl:choose> 
	</xsl:template>
		
	<xsl:template match="PVRes:INNInfo">
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">ИНН</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="PVRes:INN"/>
				</td>
			</tr>
		</table>
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Код статуса</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="PVRes:INNStatusCode"/>
				</td>
			</tr>
		</table>
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Статус</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="PVRes:INNStatus"/>
				</td>
			</tr>
		</table>
	</xsl:template>
	
	<!-- Шаблон для типа PVRes:StatusType -->
	<xsl:template match="PVRes:Status">
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Статус паспорта:</td>
				<td class="value graphMain" style="width:50%">
					<xsl:choose>
						<xsl:when test="PVRes:DOC_STATUS='300' or PVRes:DOC_STATUS='0'">Действителен</xsl:when>
						<xsl:when test="PVRes:DOC_STATUS='302'">Сведения по заданным реквизитам отсутствуют</xsl:when>
						<xsl:otherwise>Не действителен</xsl:otherwise>
					</xsl:choose> (статус: <xsl:value-of select="PVRes:DOC_STATUS"/>)</td>
			</tr>
		</table>
		<xsl:if test="PVRes:INVALIDITY_REASON">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Причина недействительности</td>
					<td class="value graphMain" style="width:50%">
						<xsl:variable name="IR" select="PVRes:INVALIDITY_REASON"/>
						<xsl:choose>
							<xsl:when test="$IR = 601">Истек срок действия</xsl:when>
							<xsl:when test="$IR = 602">Заменен на новый</xsl:when>
							<xsl:when test="$IR = 603">Выдан с нарушением</xsl:when>
							<xsl:when test="$IR = 604">Числится в розыске</xsl:when>
							<xsl:when test="$IR = 605">Изъят, уничтожен</xsl:when>
							<xsl:when test="$IR = 606">В связи со смертью владельца</xsl:when>
							<xsl:when test="$IR = 607">Технический брак</xsl:when>
							<xsl:when test="$IR = 608">Прекращения российского гражданства</xsl:when>
							<xsl:when test="$IR = 609">Утрачен</xsl:when>
							<xsl:otherwise><xsl:value-of select="$IR"/></xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="PVRes:INVALIDITY_SINCE">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Недействительно с даты</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="PVRes:INVALIDITY_SINCE"/>
						</xsl:call-template>
					</td>
				</tr>
			</table>
		</xsl:if>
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
