<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:vbd_res="urn:customs.ru:Information:SQDocuments:FtsVedBinaryDocRes:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<!-- Шаблон для типа FtsVedBinaryDocResType -->
	<xsl:template match="vbd_res:FtsVedBinaryDocRes">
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
										<b>
											<xsl:choose>
												<xsl:when test="vbd_res:InfoKind=1">Ответ на запрос на предоставление сведений об идентификаторах субъектов в качестве участников ВЭД (режим по требованию)</xsl:when>
												<xsl:when test="vbd_res:InfoKind=2">Ответ на запрос на предоставление полных сведений о субъектах в качестве участников ВЭД за период, режим по требованию</xsl:when>
												<xsl:when test="vbd_res:InfoKind=3">Ответ на запрос на предоставление сведений по всем субъектам - участникам ВЭД за отчётный период, регламентный режим</xsl:when>
												<xsl:when test="vbd_res:InfoKind=4">Ответ на запрос на предоставление сведений по списку субъектов - участников ВЭД за отчётный период, регламентный режим</xsl:when>
												<xsl:when test="vbd_res:InfoKind=5">Ответ на запрос на предоставление сведений по всем субъектам - участникам ВЭД, режим по требованию</xsl:when>
												<xsl:when test="vbd_res:InfoKind=6">Ответ на запрос на предоставление сведений по списку субъектов - участников ВЭД за период, режим по требованию</xsl:when>
												<xsl:when test="vbd_res:InfoKind=7">Ответ на запрос на предоставление сведений о доступном перечне электронных документов по субъекту - участнику ВЭД и параметрах их отбора или ссылках, режим по требованию</xsl:when>
												<xsl:when test="vbd_res:InfoKind=8">Ответ на запрос на предоставление электронного документа по субъекту - участнику ВЭД, режим по требованию</xsl:when>
												<xsl:otherwise>Ответ на запрос на предоставление сведений об участниках ВЭД</xsl:otherwise>
											</xsl:choose>
										</b>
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
					<xsl:if test="vbd_res:AttachmentFS">
						<div class="title marg-top">Вложение передается через файловое хранилище (ФХ)</div>
						<div>
							<xsl:apply-templates select="vbd_res:AttachmentFS">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Признак передачи вложения методом MTOM</td>
							<td class="value graphMain" style="width:50%">
								<xsl:choose>
									<xsl:when test="vbd_res:IsMTOMAttachmentContent='true' or vbd_res:IsMTOMAttachmentContent=1">
										<xsl:text>есть</xsl:text>
									</xsl:when>
									<xsl:otherwise>
										<xsl:text>нет</xsl:text>
									</xsl:otherwise>
								</xsl:choose>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Признак того, является или нет вложение неструктурированным</td>
							<td class="value graphMain" style="width:50%">
								<xsl:choose>
									<xsl:when test="vbd_res:IsUnstructuredFormat='true' or vbd_res:IsUnstructuredFormat=1">
										<xsl:text>есть</xsl:text>
									</xsl:when>
									<xsl:otherwise>
										<xsl:text>нет</xsl:text>
									</xsl:otherwise>
								</xsl:choose>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Признак того, будет ли вложение помещено в zip-архив</td>
							<td class="value graphMain" style="width:50%">
								<xsl:choose>
									<xsl:when test="vbd_res:IsZippedPacket='true' or vbd_res:IsZippedPacket=1">
										<xsl:text>есть</xsl:text>
									</xsl:when>
									<xsl:otherwise>
										<xsl:text>нет</xsl:text>
									</xsl:otherwise>
								</xsl:choose>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Код документа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="vbd_res:CodeDocument"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Оригинальное имя файла</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="vbd_res:OriginalFileName"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Оригинальное расширение файла (text/xml)</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="vbd_res:OriginalFileMimeType"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Имя файла внутри архива</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="vbd_res:FileName"/>
							</td>
						</tr>
					</table>
					<!--xsl:if test="vbd_res:FileData">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Данные файла  в кодировке BASE64</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="vbd_res:FileData"/>
								</td>
							</tr>
						</table>
					</xsl:if-->
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа vbd_res:AttachmentFSType -->
	<xsl:template match="vbd_res:AttachmentFS">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Ссылка на папку ФХ, в которой содержится передаваемое вложение
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="vbd_res:AttachmentFSLink"/>
					</td>
				</tr>
			</table>
			<xsl:if test="vbd_res:AttachmentSignatureFSLink">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Блок передачи файла отсоединенной электронной подписи вложения
					</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="vbd_res:AttachmentSignatureFSLink"/>
						</td>
					</tr>
				</table>
			</xsl:if>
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
