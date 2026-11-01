<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:ndres="urn:customs.ru:Information:SQDocuments:NotarialRes:5.24.0">
	<!-- Шаблон для типа NotarialResType -->
	<xsl:template match="ndres:NotarialRes">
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
										<b>Ответ на представление сведений ЕИС нотариата</b>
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
                <xsl:value-of select="cat_ru:DocumentID" />
              </td>
            </tr>
          </table>
          <xsl:if test="cat_ru:RefDocumentID">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:value-of select="cat_ru:RefDocumentID" />
                </td>
              </tr>
            </table>
          </xsl:if-->
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">ФИО нотариуса</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ndres:NotaryName"/>
							</td>
						</tr>
					</table>
					<xsl:if test="ndres:Document">
						<div class="title marg-top">Сведения о документе из реестра ЕИС</div>
						<div>
							<xsl:apply-templates select="ndres:Document" mode="DocumentBaseType">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="ndres:Attach">
						<div class="title marg-top">Приложенный файла с отчетом и подписью</div>
						<div>
							<xsl:apply-templates select="ndres:Attach">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="ndres:ReportBatch">
						<div class="title marg-top">Отчёт</div>
						<div>
							<xsl:apply-templates select="ndres:ReportBatch">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа ndres:CheckType -->
	<xsl:template match="ndres:Applicant">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Результат проверки</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="ndres:Result='OK'">
								<xsl:text>Успешно</xsl:text>
							</xsl:when>
							<xsl:when test="ndres:Result='failure'">
								<xsl:text>Неудачно</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="ndres:Result"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<xsl:if test="ndres:Description">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание проверки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ndres:Description"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ndres:AssistantType -->
	<xsl:template match="ndres:Assistant">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Результат проверки</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="ndres:Result='OK'">
								<xsl:text>Успешно</xsl:text>
							</xsl:when>
							<xsl:when test="ndres:Result='failure'">
								<xsl:text>Неудачно</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="ndres:Result"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<xsl:if test="ndres:Description">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание проверки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ndres:Description"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ndres:Name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ФИО</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ndres:Name"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ndres:Order">
				<div class="title marg-top">Приказ о назначении</div>
				<div>
					<xsl:apply-templates select="ndres:Order">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="ndres:License">
				<div class="title marg-top">Лицензия</div>
				<div>
					<xsl:apply-templates select="ndres:License">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ndres:AttachType -->
	<xsl:template match="ndres:Attach">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Имя файла документа с расширением</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ndres:Name"/>
					</td>
				</tr>
			</table>
			<xsl:if test="ndres:Base">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Файл в формате base64</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ndres:Base"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ndres:AttachmentFSLink">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Ссылка на папку ФХ, в которой содержится передаваемое вложение</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ndres:AttachmentFSLink"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ndres:CheckType -->
	<xsl:template match="ndres:Blank">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Результат проверки</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="ndres:Result='OK'">
								<xsl:text>Успешно</xsl:text>
							</xsl:when>
							<xsl:when test="ndres:Result='failure'">
								<xsl:text>Неудачно</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="ndres:Result"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<xsl:if test="ndres:Description">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание проверки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ndres:Description"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ndres:CanDocumentType -->
	<xsl:template match="ndres:CanDocument">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="ndres:NotaryId"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="ndres:NotaryName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="ndres:DocRegNum"/>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="ndres:DocDate"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="ndres:ServerId"/>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="ndres:ServerTime"/>
					</xsl:call-template>
					<xsl:text> </xsl:text>
					<xsl:value-of select="substring(ndres:ServerTime,12,8)"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ndres:CanDocumentsType -->
	<xsl:template match="ndres:CanDocuments">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Результат проверки</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="ndres:Result='OK'">
								<xsl:text>Успешно</xsl:text>
							</xsl:when>
							<xsl:when test="ndres:Result='failure'">
								<xsl:text>Неудачно</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="ndres:Result"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<xsl:if test="ndres:Description">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание проверки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ndres:Description"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ndres:CanDocument">
				<div class="title marg-top">Отменяющий документ</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Фед. №</td>
							<td class="graphMain bordered">ФИО</td>
							<td class="graphMain bordered">Реестровый номер документа</td>
							<td class="graphMain bordered">Дата документа</td>
							<td class="graphMain bordered">Номер в реестре ЕИС</td>
							<td class="graphMain bordered">Дата регистрации в реестре ЕИС</td>
						</tr>
						<xsl:for-each select="ndres:CanDocument">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="ndres:Document" mode="DocumentBaseType">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:PrDocumentName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:PrDocumentName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:PrDocumentNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
							</xsl:call-template>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ndres:DocumentType -->
	<xsl:template match="ndres:Document" mode="ndres_DocumentType">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Результат проверки</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="ndres:Result='OK'">
								<xsl:text>Успешно</xsl:text>
							</xsl:when>
							<xsl:when test="ndres:Result='failure'">
								<xsl:text>Неудачно</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="ndres:Result"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<xsl:if test="ndres:Description">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание проверки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ndres:Description"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ndres:DocId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ndres:DocId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ndres:DocRegNum">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Реестровый номер</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ndres:DocRegNum"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ndres:DocDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="ndres:DocDate"/>
							</xsl:call-template>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ndres:DocName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ndres:DocName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ndres:ServerId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер в реестре ЕИС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ndres:ServerId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ndres:ServerTime">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата регистрации в реестре ЕИС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="ndres:ServerTime"/>
							</xsl:call-template>
							<xsl:text> </xsl:text>
							<xsl:value-of select="substring(ndres:ServerTime,12,8)"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ndres:CheckType -->
	<xsl:template match="ndres:FLK">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Результат проверки</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="ndres:Result='OK'">
								<xsl:text>Успешно</xsl:text>
							</xsl:when>
							<xsl:when test="ndres:Result='failure'">
								<xsl:text>Неудачно</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="ndres:Result"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<xsl:if test="ndres:Description">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание проверки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ndres:Description"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="ndres:License">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:PrDocumentName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:PrDocumentName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:PrDocumentNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
							</xsl:call-template>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ndres:NotaryType -->
	<xsl:template match="ndres:Notary">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Результат проверки</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="ndres:Result='OK'">
								<xsl:text>Успешно</xsl:text>
							</xsl:when>
							<xsl:when test="ndres:Result='failure'">
								<xsl:text>Неудачно</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="ndres:Result"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<xsl:if test="ndres:Description">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание проверки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ndres:Description"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ndres:NotaryId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Фед. №</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ndres:NotaryId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ndres:Name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ФИО</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ndres:Name"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ndres:Phone">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Телефон</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ndres:Phone"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ndres:Address">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Адрес</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ndres:Address"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ndres:Order">
				<div class="title marg-top">Приказ о назначении</div>
				<div>
					<xsl:apply-templates select="ndres:Order">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="ndres:License">
				<div class="title marg-top">Лицензия</div>
				<div>
					<xsl:apply-templates select="ndres:License">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="ndres:Signature">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Образец подписи в формате base64</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ndres:Signature"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ndres:Stamp">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Образец печати в формате base64</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ndres:Stamp"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="ndres:Order">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:PrDocumentName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:PrDocumentName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:PrDocumentNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
							</xsl:call-template>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ndres:QrType -->
	<xsl:template match="ndres:Qr">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Результат проверки</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="ndres:Result='OK'">
								<xsl:text>Успешно</xsl:text>
							</xsl:when>
							<xsl:when test="ndres:Result='failure'">
								<xsl:text>Неудачно</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="ndres:Result"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<xsl:if test="ndres:Description">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание проверки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ndres:Description"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ndres:Text">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Текст</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ndres:Text"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ndres:Cms">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Cms в формате base64</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ndres:Cms"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ndres:ReportBatchType -->
	<xsl:template match="ndres:ReportBatch">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="ndres:FLK">
				<div class="title marg-top">Форматно-логический контроль</div>
				<div>
					<xsl:apply-templates select="ndres:FLK">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="ndres:Notary">
				<div class="title marg-top">Проверка нотаруиса</div>
				<div>
					<xsl:apply-templates select="ndres:Notary">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="ndres:Assistant">
				<div class="title marg-top">Проверка ВРИО</div>
				<div>
					<xsl:apply-templates select="ndres:Assistant">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="ndres:Document">
				<div class="title marg-top">Проверка документа</div>
				<div>
					<xsl:apply-templates select="ndres:Document" mode="ndres_DocumentType">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="ndres:Applicant">
				<div class="title marg-top">Заявитель</div>
				<div>
					<xsl:apply-templates select="ndres:Applicant">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="ndres:Blank">
				<div class="title marg-top">Проверка бланков</div>
				<div>
					<xsl:apply-templates select="ndres:Blank">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="ndres:Qr">
				<div class="title marg-top">Проверка QR-кода</div>
				<div>
					<xsl:apply-templates select="ndres:Qr">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="ndres:CanDocuments">
				<div class="title marg-top">Отменящие документы</div>
				<div>
					<xsl:apply-templates select="ndres:CanDocuments">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="ndres:Resolution">
				<div class="title marg-top">Резолюция</div>
				<div>
					<xsl:apply-templates select="ndres:Resolution">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ndres:ResolutionType -->
	<xsl:template match="ndres:Resolution">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код резолюции</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="ndres:Result='1'">
								<xsl:text>1 - Содержание электронного образа нотариально удостоверенного документа соответствует содержанию нотариально удостоверенного документа</xsl:text>
							</xsl:when>
							<xsl:when test="ndres:Result='2'">
								<xsl:text>2 - Содержание электронного образа нотариально удостоверенного документа не соответствует содержанию нотариально удостоверенного документа</xsl:text>
							</xsl:when>
							<xsl:when test="ndres:Result='3'">
								<xsl:text>3 - Невозможно подтвердить содержание. Электронный образ нотариально удостоверенного документа не поддается прочтению.</xsl:text>
							</xsl:when>
							<xsl:when test="ndres:Result='4'">
								<xsl:text>4 - Невозможно подтвердить содержание. Отсутствует экземпляр нотариально удостоверенного документа.</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="ndres:Result"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Содержание резолюции (соответствующее Result)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ndres:Description"/>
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
