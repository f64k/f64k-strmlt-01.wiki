<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:is_req="urn:customs.ru:Information:SQDocuments:FtsInformationFEASubjectsReq:5.24.0">
	<!-- Шаблон для типа FtsInformationFEASubjectsReqType -->
	<xsl:template match="is_req:FtsInformationFEASubjectsReq">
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
										<b>Запрос на предоставление сведений по субъектам - участникам ВЭД</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<!--table>
						<tr>
							<td class="annot graphMain" style="width:50%">Уникальный идентификатор документа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="cat_ru:DocumentID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="cat_ru:RefDocumentID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="cat_ru:RefDocumentID"/>
								</td>
							</tr>
						</table>
					</xsl:if-->
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Вид запрашиваемой информации:6 - Запрос на предоставление по списку субъектов - участников ВЭД за период, режим по требованию</td>
							<td class="value graphMain" style="width:50%">
								<xsl:choose>
									<xsl:when test="is_req:InfoKind=1">Запрос на предоставление сведений об идентификаторах субъектов в качестве участников ВЭД (режим по требованию)</xsl:when>
									<xsl:when test="is_req:InfoKind=2">Запрос на предоставление полных сведений о субъектах в качестве участников ВЭД за период, режим по требованию</xsl:when>
									<xsl:when test="is_req:InfoKind=3">Запрос на предоставление сведений по всем субъектам - участникам ВЭД за отчётный период, регламентный режим</xsl:when>
									<xsl:when test="is_req:InfoKind=4">Запрос на предоставление сведений по списку субъектов - участников ВЭД за отчётный период, регламентный режим</xsl:when>
									<xsl:when test="is_req:InfoKind=5">Запрос на предоставление сведений по всем субъектам - участникам ВЭД, режим по требованию</xsl:when>
									<xsl:when test="is_req:InfoKind=6">Запрос на предоставление по списку субъектов - участников ВЭД за период, режим по требованию</xsl:when>
									<xsl:otherwise><xsl:value-of select="is_req:InfoKind"/></xsl:otherwise>
								</xsl:choose>
								
							</td>
						</tr>
					</table>
					<xsl:if test="is_req:InformationCodeEnum">
						<div class="title marg-top">Перечисление кодов видов информации</div>
						<div>
							<xsl:apply-templates select="is_req:InformationCodeEnum">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="is_req:IdentifierList">
						<div class="title marg-top">Перечень идентификаторов субъектов</div>
						<div>
							<xsl:apply-templates select="is_req:IdentifierList">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="is_req:DateFrom">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дата начала периода</td>
								<td class="value graphMain" style="width:50%">
									<xsl:call-template name="russian_date">
										<xsl:with-param name="dateIn" select="is_req:DateFrom"/>
									</xsl:call-template>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="is_req:DateTo">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дата окончания периода</td>
								<td class="value graphMain" style="width:50%">
									<xsl:call-template name="russian_date">
										<xsl:with-param name="dateIn" select="is_req:DateTo"/>
									</xsl:call-template>
								</td>
							</tr>
						</table>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа is_req:IdentifierListType -->
	<xsl:template match="is_req:IdentifierList">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор субъекта</td>
					<td class="graphMain value" style="width:50%">
						<xsl:for-each select="is_req:SubjectINN">
							<xsl:value-of select="."/>
							<xsl:if test="position()!=last()">
								<xsl:text>, </xsl:text>
							</xsl:if>
						</xsl:for-each>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_req:InformationCodeEnumType -->
	<xsl:template match="is_req:InformationCodeEnum">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код вида информации</td>
					<td class="graphMain value" style="width:50%">
						<xsl:for-each select="is_req:InformationCode">
							<xsl:value-of select="."/>
							<xsl:if test="position()!=last()">
								<xsl:text>, </xsl:text>
							</xsl:if>
						</xsl:for-each>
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
</xsl:stylesheet>
