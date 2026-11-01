<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:cltESAD_ru="urn:customs.ru:RUCommonLeafTypes:5.4.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:rcc="urn:customs.ru:Information:CustomsDocuments:ReportCloseControl:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<!-- Шаблон для типа ReportCloseControlType -->
	<xsl:template match="rcc:ReportCloseControl ">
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
										<b>Протокол завершения контроля документа</b>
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
					<xsl:if test="rcc:CheckDate">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дата проведения проверки</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="rcc:CheckDate" mode="russian_date"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rcc:CheckTime">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Время проведения проверки</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="substring(rcc:CheckTime, 1,8)"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rcc:EndCheckDate">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дата, на которую выполнена проверка. Указывается, если отлична от даты составления документа или даты проверки</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="rcc:EndCheckDate" mode="russian_date"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rcc:DBFVersion">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Версия структуры внутреннего формата электронной копии ДТ (формат DBF)</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="rcc:DBFVersion"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Общее количество ошибок ПЗК</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="rcc:ErrorCount"/>
							</td>
						</tr>
					</table>
					<xsl:if test="rcc:ReasonCode">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код причины повторной передачи электронной копии ДТ после ее возврата с вышестоящего уровня системы</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="rcc:ReasonCode"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rcc:Explanation">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Объяснение инспектора о несвоевременности или неполноте представления информации по результатам ФЛК</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="rcc:Explanation"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rcc:ExplanationDate">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дата внесения объяснения инспектором о несвоевременности или неполноте представления информации по результатам ФЛК</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="rcc:ExplanationDate" mode="russian_date"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rcc:Document">
						<div class="title marg-top">Проверенный электронный таможенный документ</div>
						<!--table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Уникальный идентификатор документа с ошибками.</td>
									<td class="graphMain bordered">Код вида ошибочного документа  (значение атрибута DocumentModeID).</td>
									<td class="graphMain bordered">Название документа с ошибками</td>
									<td class="graphMain bordered">Код типа электронного таможенного документа (1-ДТ)</td>
									<td class="graphMain bordered">Ошибки</td>
								</tr-->
						<xsl:for-each select="rcc:Document">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
						<!--/tbody>
						</table-->
					</xsl:if>
					<xsl:if test="rcc:PSCheck">
						<div class="title marg-top">Программное средство, выполнившее проверку</div>
						<div>
							<xsl:apply-templates select="rcc:PSCheck">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа rcc:CheckNormativeDocumentType -->
	<xsl:template match="rcc:CheckNormativeDoc">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="rcc:CodeOrder">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код нормативного документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:CodeOrder"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:DocumentType">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Ссылка на тип нормативного документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:DocumentType"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:OrganizationName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Орган, принявший нормативный документ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:OrganizationName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата принятия нормативного документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rcc:DocumentDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер нормативного документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rcc:DocumentNumber"/>
					</td>
				</tr>
			</table>
			<xsl:if test="rcc:BeginDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата начала действия документа для данного контроля</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:BeginDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:EndDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата окончания действия документа для данного контроля</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:EndDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rcc:NormativeDocumentType -->
	<xsl:template match="rcc:CloseNormativeDoc">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="rcc:CodeOrder">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код нормативного документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:CodeOrder"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:DocumentType">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Ссылка на тип нормативного документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:DocumentType"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:OrganizationName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Орган, принявший нормативный документ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:OrganizationName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата принятия нормативного документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rcc:DocumentDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер нормативного документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rcc:DocumentNumber"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rcc:CloseReasonType -->
	<xsl:template match="rcc:CloseReason">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rcc:ReasonCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rcc:InspectorNotice"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rcc:CloseDate"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="rcc:CloseNormativeDoc">
						<xsl:apply-templates select="rcc:CloseNormativeDoc">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rcc:DocsContentType -->
	<xsl:template match="rcc:DocsContent">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
		<tr>
			<td class="graphMain bordered">
				<xsl:if test="rcc:Document">
					<xsl:apply-templates select="rcc:Document" mode="mode1">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</xsl:if>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rcc:ModeID"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rcc:DocCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rcc:XPath"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rcc:DocContent"/>
			</td>
		</tr>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа rcc:DocumentType -->
	<xsl:template match="rcc:Document">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Уникальный идентификатор документа с ошибками</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rcc:DocID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="rcc:DocModeID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код вида ошибочного документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:DocModeID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:DocName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Название документа с ошибками</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:DocName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:EDCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код типа электронного таможенного документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:EDCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:KDTNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер КДТ/ДТС по порядку</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:KDTNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:PZKErrors">
				<div class="title marg-top">Ошибки</div>
				<xsl:apply-templates select="rcc:PZKErrors">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон с дублирующимся match закомментирован -->
	<xsl:template match="rcc:Document" mode="mode1">
		<xsl:param name="wdth" select="0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"/>
		<xsl:variable name="w" select="$wdth - 5" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:PrDocumentName" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentNumber" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentDate" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rcc:ErrorType -->
	<xsl:template match="rcc:Error">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top">Ошибка ПЗК</div>
			<xsl:if test="rcc:NumPP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Порядковый номер в списке</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:NumPP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код ошибки</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rcc:ErrorCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Уровень ошибки</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rcc:ErrorLevel"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Текст сообщения об ошибке</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rcc:ErrorText"/>
					</td>
				</tr>
			</table>
			<xsl:if test="rcc:ErrorDescription">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание ошибки</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="rcc:ErrorDescription">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:ErrElement">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Путь к ошибочному узлу/элементу/атрибуту </td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:ErrElement"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:ErrField">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер графы ДТ/ДТС/КДТ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:ErrField"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:TrueValue">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Правильное значение</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:TrueValue"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:DocValue">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Значение из главного документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:DocValue"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:DocsContent">
				<div class="title marg-top">Значение из документов</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Сведения о документе</td>
							<td class="graphMain bordered">Код документа в альбоме форматов</td>
							<td class="graphMain bordered">Код вида документа</td>
							<td class="graphMain bordered">XPath к сравниваемому элементу в документах</td>
							<td class="graphMain bordered">Значение из документа</td>
						</tr>
						<xsl:for-each select="rcc:DocsContent">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="rcc:Result">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результат сравнения документов: 0 - полное совпадние, 1 - не совпадение , 2 - частичное совпадение, 3- не совпадение допустимо</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="rcc:Result='0'">
									<xsl:text>полное совпадние</xsl:text>
								</xsl:when>
								<xsl:when test="rcc:Result='1'">
									<xsl:text>не совпадение</xsl:text>
								</xsl:when>
								<xsl:when test="rcc:Result='2'">
									<xsl:text>частичное совпадение</xsl:text>
								</xsl:when>
								<xsl:when test="rcc:Result='3'">
									<xsl:text>не совпадение допустимо</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="rcc:Result"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:ErrElementDesc">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание поля в котором найдена ошибка</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:ErrElementDesc"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:CriterionGroup">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Группа критериев</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:CriterionGroup"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:CriterionNum">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код критерия</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:CriterionNum"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:Stage">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Этапы контроля, к которым относится ошибка</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="rcc:Stage">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rcc:GTDinTableType -->
	<xsl:template match="rcc:GTDinTable">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="rcc:TableName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Имя таблицы внутреннего формата электронной копии ДТ (формат DBF)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:TableName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:AttributeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование атрибута таблицы</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:AttributeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:RecordNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер записи, соответствующий значению поля NZP в таблице</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:RecordNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rcc:PSCheckType -->
	<xsl:template match="rcc:PSCheck">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="rcc:PSID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор ПС, выполнившего проверку</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:PSID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:PSVersion">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Версия ПС, выполнившего проверку</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:PSVersion"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:PSName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование ПС, выполнившего проверку</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:PSName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rcc:PZKErrorsType -->
	<xsl:template match="rcc:PZKErrors">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top">Ошибка</div>
			<xsl:if test="rcc:GTDGoodsNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер товара по ДТ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:GTDGoodsNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:GTDinTable">
				<xsl:apply-templates select="rcc:GTDinTable">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</xsl:if>
			<xsl:apply-templates select="rcc:Error">
				<xsl:with-param name="wdth" select="$w"/>
			</xsl:apply-templates>
			<xsl:if test="rcc:CheckNormativeDoc">
				<xsl:apply-templates select="rcc:CheckNormativeDoc">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</xsl:if>
			<xsl:if test="rcc:CloseInd">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак закрытия ошибки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="rcc:CloseInd='true' or rcc:CloseInd='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="rcc:CloseInd='false' or rcc:CloseInd='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="rcc:CloseInd"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:LNP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ЛНП инспектора, закрывшего ошибку</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:LNP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:CustomsCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код таможенного органа, указанный на оттиске ЛНП</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:CustomsCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:CloseDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата и время закрытия ошибки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rcc:CloseDate" mode="russian_date_time"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rcc:CloseReason">
				<xsl:apply-templates select="rcc:CloseReason">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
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
	<xsl:template name="russian_date_time">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,6,2)"/>
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,1,4)"/>
				<xsl:text> </xsl:text>
				<xsl:value-of select="substring($dateIn, 12, 8)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="//*[local-name()='ReportCloseControl']//*" priority="-1">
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
	<xsl:template match="*" mode="russian_date_time">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date_time">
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
