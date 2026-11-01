<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:rdrf="urn:customs.ru:Information:SQDocuments:RegistrationDossierResponseFull:5.24.0">
	<!-- Шаблон для типа RegistrationDossierResponseFullType -->
	<xsl:template match="rdrf:RegistrationDossierResponseFull">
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
										<b>Предоставление регистрационного досье о регистрации граждан РФ (полное)</b>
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
					<xsl:if test="cat_ru:INNSign">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">ИНН владельца МЧД</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="cat_ru:INNSign"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="cat_ru:MCD_ID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Единый регистрационный номер доверенности в формате МЧД</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="cat_ru:MCD_ID"/>
								</td>
							</tr>
						</table>
					</xsl:if-->
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Фамилия</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="rdrf:CitizenLastname"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Имя</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="rdrf:CitizenFirstname"/>
							</td>
						</tr>
					</table>
					<xsl:if test="rdrf:CitizenGivenname">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Отчество</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="rdrf:CitizenGivenname"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rdrf:CitizenBirthday">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дата рождения</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="rdrf:CitizenBirthday" mode="russian_date"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Тип документа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="rdrf:DocType"/>
							</td>
						</tr>
					</table>
					<xsl:if test="rdrf:DocSeries">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Серия документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="rdrf:DocSeries"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Номер документа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="rdrf:DocNumber"/>
							</td>
						</tr>
					</table>
					<xsl:if test="rdrf:DocIssuedate">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дата выдачи документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="rdrf:DocIssuedate" mode="russian_date"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rdrf:RegType">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Тип регистрации</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="rdrf:RegType"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rdrf:DossierItem">
						<div class="title marg-top">Адрес регистрации ФЛ</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Начало регистрации</td>
									<td class="graphMain bordered">Окончание регистрации</td>
									<td class="graphMain bordered">Полный адрес  регистрации</td>
									<td class="graphMain bordered">Тип регистрации</td>
								</tr>
								<xsl:for-each select="rdrf:DossierItem">
									<xsl:apply-templates select=".">
										<xsl:with-param name="wdth" select="$w"/>
									</xsl:apply-templates>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="rdrf:Attachments">
						<div class="title marg-top">Приложение</div>
						<div>
							<xsl:apply-templates select="rdrf:Attachments">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа rdrf:AttachmentType -->
	<xsl:template match="rdrf:Attachment">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rdrf:FileName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rdrf:FileType"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="rdrf:IsZipped='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rdrf:FileSchema"/>
				</td>
				<!--td class="graphMain bordered">
					<xsl:apply-templates select="rdrf:FileData"/>
				</td-->
			</tr>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа rdrf:AttachmentsType -->
	<xsl:template match="rdrf:Attachments">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top">Описание вложения</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Имя (идентификатор) файла вложения</td>
						<td class="graphMain bordered">Тип (формат) файла вложения</td>
						<td class="graphMain bordered">Признак, упакован ли файл в zip-архив</td>
						<td class="graphMain bordered">Имя схемы, по которой сформирован файл вложения</td>
						<!--td class="graphMain bordered">Данные файла в кодировке BASE64</td-->
					</tr>
					<xsl:for-each select="rdrf:Attachment">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rdrf:DossierItem -->
	<xsl:template match="rdrf:DossierItem">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rdrf:DateFrom" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rdrf:DateTo" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rdrf:FullAddress"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rdrf:RegType"/>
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
	<xsl:template match="//*[local-name()='RegistrationDossierResponseFull']//*" priority="-1">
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
