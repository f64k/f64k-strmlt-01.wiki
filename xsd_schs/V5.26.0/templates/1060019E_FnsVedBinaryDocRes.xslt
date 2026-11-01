<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:fnvbd_res="urn:customs.ru:Information:SQDocuments:FnsVedBinaryDocRes:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<!-- Шаблон для типа FnsVedBinaryDocResType -->
	<xsl:template match="fnvbd_res:FnsVedBinaryDocRes">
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
										<b>Ответ на запрос на предоставление сведений об участниках ВЭД</b>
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
							<td class="annot graphMain" style="width:50%">Вид ответа на запрашиваемую информацию</td>
							<td class="value graphMain" style="width:50%">
								<xsl:choose>
									<xsl:when test="fnvbd_res:InfoKind=1">Ответ на запрос сведений об операциях с товарами и анализе цепочек движения товарных партий</xsl:when>
									<xsl:when test="fnvbd_res:InfoKind=2">Ответ на запрос сведений об идентификаторах субъектов - участников ВЭД</xsl:when>
									<xsl:when test="fnvbd_res:InfoKind=3">Ответ на запрос сведений о текущем отчетном периоде расширенных сведений, передаваемым в отношении субъектов - налогоплательщиков и участников ВЭД</xsl:when>
									<xsl:when test="fnvbd_res:InfoKind=4">Ответ на запрос расширенных сведений по субъектам - налогоплательщикам и участникам ВЭД</xsl:when>
									<xsl:otherwise><xsl:value-of select="fnvbd_res:InfoKind"/></xsl:otherwise>
								</xsl:choose>
								
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Идентификатор ответа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="fnvbd_res:ResponseId"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Идентификатор исходного запроса</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="fnvbd_res:RequestId"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата, по состоянию на которую сформированы сведения</td>
							<td class="value graphMain" style="width:50%">
								<xsl:call-template name="russian_date">
									<xsl:with-param name="dateIn" select="fnvbd_res:ResponseDate"/>
								</xsl:call-template>
							</td>
						</tr>
					</table>
					<xsl:if test="fnvbd_res:Attachments">
						<div class="title marg-top">Блок сведений о вложении</div>
						<div>
							<xsl:apply-templates select="fnvbd_res:Attachments">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа fnvbd_res:AttachmentType -->
	<xsl:template match="fnvbd_res:Attachment">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="fnvbd_res:FileName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="fnvbd_res:FileKind"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="fnvbd_res:FileType"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="fnvbd_res:FileFormat"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="fnvbd_res:ArchName"/>
				</td>
				<!--td class="graphMain bordered">
					<xsl:value-of select="fnvbd_res:FileData"/>
				</td-->
			</tr>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа fnvbd_res:AttachmentsType -->
	<xsl:template match="fnvbd_res:Attachments">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top">Описание вложения</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Имя (идентификатор) файла вложения</td>
						<td class="graphMain bordered">Вид информации (наименование сведений) файла вложения</td>
						<td class="graphMain bordered">Тип (формат) файла вложения</td>
						<td class="graphMain bordered">Версия формата файла вложения (имя схемы, по которой сформирован файл вложения)</td>
						<td class="graphMain bordered">Имя архива, в который упакован файл вложения</td>
						<!--td class="graphMain bordered">Данные файла  в кодировке BASE64</td-->
					</tr>
					<xsl:for-each select="fnvbd_res:Attachment">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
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
