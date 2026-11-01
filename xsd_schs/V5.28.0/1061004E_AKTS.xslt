<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:akts="urn:customs.ru:Information:CustomsDocuments:AKTS:5.24.0">
	<!-- Шаблон для типа AKTSType -->
	<xsl:template match="akts:AKTS">
		<xsl:param name="w" select="190"/>
		<html>
			<head>
				<style>
                  body {
                  background: #cccccc;
                  font-family: Arial;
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
										<b>Протокол автоматизированного контроля таможенной стоимости</b>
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
					<xsl:if test="akts:HeaderInfo">
						<div class="title marg-top">Основные сведения</div>
						<xsl:for-each select="akts:HeaderInfo">
							<div class="title marg-top" style="background-color:#aaa;">
								<xsl:value-of select="position()"/>
							</div>
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа akts:FieldType -->
	<xsl:template match="akts:Field">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="akts:PathGUID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="akts:D_EDOC_ID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="akts:FullXPath"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="akts:SchemeAnnotation"/>
				</td>
			</tr>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="akts:GTDNumber">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>

			<xsl:value-of select="cat_ru:CustomsCode"/>
			<xsl:text>/</xsl:text>
			<xsl:call-template name="num_date">
				<xsl:with-param name="dateIn" select="cat_ru:RegistrationDate"/>
			</xsl:call-template>
			<xs:text>/</xs:text>
			<xsl:value-of select="cat_ru:GTDNumber"/>
			
	</xsl:template>
	<!-- Шаблон для типа akts:HeaderInfoType -->
	<xsl:template match="akts:HeaderInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Уникальный идентификатор протокола</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="akts:EDOC_GUID"/>
						</td>
					</tr>
				</table>
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Регистрационный номер ДТ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="akts:GTDNumber"/>
						</td>
					</tr>
				</table>
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Ссылка на идентификатор документа в пакете</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="akts:P_EDOC_ID"/>
						</td>
					</tr>
				</table>
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Версия протокола</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="akts:Version"/>
						</td>
					</tr>
				</table>
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата и время проведения проверок</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date"><xsl:with-param name="dateIn" select="akts:DateTime"/></xsl:call-template>
						</td>
					</tr>
				</table>
				<xsl:if test="akts:LNP">
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">ЛНП должностного лица, сформировавшего Протокол</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="akts:LNP"/>
							</td>
						</tr>
					</table>
				</xsl:if>
				<xsl:if test="akts:ConsigneeCategory">
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Категория участника ВЭД</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="akts:ConsigneeCategory"/>
							</td>
						</tr>
					</table>
				</xsl:if>
				<xsl:if test="akts:Score">
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Сумма баллов сообщений</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="akts:Score"/>
							</td>
						</tr>
					</table>
				</xsl:if>
				<xsl:if test="akts:Note">
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Примечания. Комментарий инспектора</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="akts:Note"/>
							</td>
						</tr>
					</table>
				</xsl:if>
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак внесения изменений в ДТ после принятого решения в отношении таможенной стоимости</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="akts:ChangeFlag='true' or akts:ChangeFlag='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="akts:ChangeFlag='false' or akts:ChangeFlag='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="akts:ChangeFlag"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Принятое решение</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="akts:Result"/>
						</td>
					</tr>
				</table>
				<xsl:if test="akts:PostControlFlag">
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Признак необходимости контроля после выпуска</td>
							<td class="value graphMain" style="width:50%">
								<xsl:choose>
									<xsl:when test="akts:PostControlFlag='true' or akts:PostControlFlag='1'">
										<xsl:text>ДА</xsl:text>
									</xsl:when>
									<xsl:when test="akts:PostControlFlag='false' or akts:PostControlFlag='0'">
										<xsl:text>НЕТ</xsl:text>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="akts:PostControlFlag"/>
									</xsl:otherwise>
								</xsl:choose>
							</td>
						</tr>
					</table>
				</xsl:if>

				<xsl:if test="akts:Message">
					<xsl:for-each select="akts:Message">
						<div class="title marg-top" style="background-color:#ccc;">
							<xsl:text>Протокол АКТС – сообщения </xsl:text>
							<xsl:value-of select="position()"/>
						</div>
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</xsl:if>

		</div>
	</xsl:template>
	<!-- Шаблон для типа akts:MessageType -->
	<xsl:template match="akts:Message">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
					
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Уникальный идентификатор сообщения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="akts:MSG_GUID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="akts:MessageCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код сообщения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="akts:MessageCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="akts:SchemeAnnotation">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Аннотация схемы xsd узла документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="akts:SchemeAnnotation"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="akts:FullXPath">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">XPath  путь к узлу документа в XML</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="akts:FullXPath"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="akts:FullMesage">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Полный текст сообщения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="akts:FullMesage"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="akts:ShortlMesage">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Краткое сообщение</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="akts:ShortlMesage"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="akts:Passed">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Проверка пройдена</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="akts:Passed='0'">
									<xsl:text>не соответствует</xsl:text>
								</xsl:when>
								<xsl:when test="akts:Passed='1'">
									<xsl:text>соответствует</xsl:text>
								</xsl:when>
								<xsl:when test="akts:Passed='2'">
									<xsl:text>не определено</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="akts:Passed"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="akts:GoodsNum">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер товара, к которому относится сообщение</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="akts:GoodsNum"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="akts:VerificationError">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Тип проверки, выявившей ошибку</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="akts:VerificationError"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="akts:NotesFlag">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак возможности закрытия при наличии комментария инспектора</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="akts:NotesFlag='true' or akts:NotesFlag='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="akts:NotesFlag='false' or akts:NotesFlag='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="akts:NotesFlag"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="akts:Categories">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Категории участников ВЭД, сработавшие при проверке</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="akts:Categories"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер (код) раздела Протокола</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="akts:Code"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Балл сообщения (критичность)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="translate(akts:CorrectedErrorLevel, '.', ',')"/>
					</td>
				</tr>
			</table>

			<xsl:if test="akts:Field">
				<div class="title marg-top" style="background-color:#eee;">
					<xsl:text>Перечень полей с обнаруженными ошибками</xsl:text>
				</div>
				<table>
					<tbody>
						<tr>
							<td class="graphMain bordered">ID записи</td>
							<td class="graphMain bordered">ID документа, содержащего ошибку</td>
							<td class="graphMain bordered">Xpath  путь к узлу документа в XML</td>
							<td class="graphMain bordered">Аннотация схемы xsd узла документа</td>
						</tr>
						<xsl:apply-templates select="akts:Field">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<xsl:template name="num_date">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>
				<xsl:text></xsl:text>
				<xsl:value-of select="substring($dateIn,6,2)"/>
				<xsl:text></xsl:text>
				<xsl:value-of select="substring($dateIn,3,2)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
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
