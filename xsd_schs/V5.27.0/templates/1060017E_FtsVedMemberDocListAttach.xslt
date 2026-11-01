<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:vmdl_att="urn:customs.ru:Information:SQDocuments:FtsVedMemberDocListAttach:5.24.0">
	<!-- Шаблон для типа FtsVedMemberDocListAttachType -->
	<xsl:template match="vmdl_att:FtsVedMemberDocListAttach">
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
										<b>Ответ на запрос на предоставление сведений о доступном перечне электронных документов по субъекту - участнику ВЭД и параметрах их отбора или ссылках, режим по требованию (содержимое вложения)</b>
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
					<xsl:if test="vmdl_att:FileContent">
						<!--div class="title marg-top">Содержимое вложения ответа на запрос на предоставление сведений о доступном перечне электронных документов по субъекту - участнику ВЭД и параметрах их отбора или ссылках, режим по требованию</div-->
						<div>
							<xsl:apply-templates select="vmdl_att:FileContent">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа vmdl_att:DTDocumentInformationType -->
	<xsl:template match="vmdl_att:DTDocumentInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">
						<b>
							<xsl:value-of select="position()"/>
						</b>
					</td>
				</tr>
			</table>
			
			<xsl:apply-templates select="vmdl_att:DocSelectionOptions" mode="mode1">
				<xsl:with-param name="wdth" select="$w"/>
			</xsl:apply-templates>
			
			<xsl:if test="vmdl_att:DocInfo">
				<div class="title marg-top">Сведения о документе</div>
				<table>
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Вид</td>
							<td class="graphMain bordered">Номер</td>
							<td class="graphMain bordered">Дата</td>
							<td class="graphMain bordered">Идентификатор в электронном архиве документов</td>
						</tr>
						<xsl:apply-templates select="vmdl_att:DocInfo">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа vmdl_att:DTInformationType -->
	<xsl:template match="vmdl_att:DTInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">
						<b>
							<xsl:value-of select="position()"/>
						</b>
					</td>
				</tr>
			</table>
			<xsl:apply-templates select="vmdl_att:DocSelectionOptions">
				<xsl:with-param name="wdth" select="$w"/>
			</xsl:apply-templates>
			<xsl:if test="vmdl_att:DocumentInformation">
				<div class="title marg-top">Сведения о документе</div>
				<table>
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Регистрационный номер ДТ</td>
							<td class="graphMain bordered">Дата ДТ</td>
							<td class="graphMain bordered">Дата выпуска товаров</td>
							<td class="graphMain bordered">Ссылка на ДТ</td>
						</tr>
						<xsl:apply-templates select="vmdl_att:DocumentInformation">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа vmdl_att:DocInfoType -->
	<xsl:template match="vmdl_att:DocInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="vmdl_att:DocType"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="vmdl_att:DocNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
					<xsl:with-param name="dateIn" select="vmdl_att:DocDate"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="vmdl_att:DocID"/>
				</td>
			</tr>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа vmdl_att:DTSelectionOptionsType -->
	<xsl:template match="vmdl_att:DocSelectionOptions">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Тип перемещения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="vmdl_att:TypeMove='01'">Экспорт</xsl:when>
							<xsl:when test="vmdl_att:TypeMove='02'">Импорт</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="vmdl_att:TypeMove"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Участник ВЭД</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="vmdl_att:Member"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Контрагент участника ВЭД</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="vmdl_att:Contractor"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Таможенная процедура</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="vmdl_att:CustomProc"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Вид используемого упрощения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="vmdl_att:SimplificationType"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код ТНВЭД</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="vmdl_att:Tnved"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Вид обеспечения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="vmdl_att:CollateralType"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<xsl:template match="vmdl_att:DocSelectionOptions" mode="mode1">
		<xsl:param name="wdth" select="0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"/>
		<xsl:variable name="w" select="$wdth - 5" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Тип информации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="vmdl_att:InfoType" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ДТ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="vmdl_att:DT" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"/>
					</td>
				</tr>
			</table>
			<xsl:if test="vmdl_att:DocTypeCode" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код вида документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="vmdl_att:DocTypeCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа vmdl_att:DTDocumentInfoType -->
	<xsl:template match="vmdl_att:DocumentInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="vmdl_att:ND">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="vmdl_att:RegistrationDate"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="vmdl_att:IssueDate"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="vmdl_att:NdLink"/>
				</td>
			</tr>
		<!--/div-->
	</xsl:template>
	<xsl:template match="vmdl_att:DocumentInformation" mode="mode1">
		<xsl:param name="wdth" select="0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"/>
		<xsl:variable name="w" select="$wdth - 5" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<tr>
				<!--td class="graphMain bordered">
					<xsl:value-of select="vmdl_att:BlockID"/>
				</td-->
				<td class="graphMain bordered">
					<xsl:value-of select="vmdl_att:DocNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="vmdl_att:DocDate"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="vmdl_att:DocKind"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="vmdl_att:DocName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="vmdl_att:OrganizationName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="vmdl_att:DocRef"/>
				</td>
			</tr>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа vmdl_att:FileContentType -->
	<xsl:template match="vmdl_att:FileContent">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="vmdl_att:DTInformation">
				<div class="title marg-top">Код 24: Перечень деклараций на товары</div>
				<xsl:apply-templates select="vmdl_att:DTInformation">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</xsl:if>
			<xsl:if test="vmdl_att:DocumentInformation">
				<div class="title marg-top">Код 25: Разрешительный документ о допущении транспортных средств международной перевозки к перевозке товаров под таможенными пломбами и печатями</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<!--td class="graphMain bordered">Номер блока (возможное значение: 25 - Разрешительный документ о допущении транспортных средств международной перевозки к перевозке товаров под таможенными пломбами и печатями)</td-->
							<td class="graphMain bordered">Номер документа</td>
							<td class="graphMain bordered">Дата документа</td>
							<td class="graphMain bordered">Вида документа</td>
							<td class="graphMain bordered">Наименование документа</td>
							<td class="graphMain bordered">Орган, выдавший документ</td>
							<td class="graphMain bordered">Ссылка на документ</td>
						</tr>
						<xsl:for-each select="vmdl_att:DocumentInformation">
							<xsl:apply-templates select="." mode="mode1">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="vmdl_att:PreferencesDocumentInformation">
				<div class="title marg-top">Код 26: Документ, подтверждающий право использования тарифных преференций</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<!--td class="graphMain bordered">Номер блока (возможное значение: 26 - Документ, подтверждающий право использования тарифных преференций)</td-->
							<td class="graphMain bordered">Номер документа</td>
							<td class="graphMain bordered">Дата документа</td>
							<td class="graphMain bordered">Вид документа</td>
							<td class="graphMain bordered">Наименование документа</td>
							<td class="graphMain bordered">Орган, выдавший документ</td>
							<td class="graphMain bordered">Ссылка на документ</td>
						</tr>
						<xsl:for-each select="vmdl_att:PreferencesDocumentInformation">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="vmdl_att:DTDocumentInformation">
				<div class="title marg-top">Код 27: Перечень сведений о документах, предоставляемых с декларацией на товары</div>

				<xsl:apply-templates select="vmdl_att:DTDocumentInformation">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>

			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="vmdl_att:ND">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="cat_ru:CustomsCode"/>
		<xsl:text/>
		<xsl:call-template name="num_date">
			<xsl:with-param name="dateIn" select="cat_ru:RegistrationDate"/>
		</xsl:call-template>
		<xsl:text>/</xsl:text>
		<xsl:value-of select="cat_ru:GTDNumber"/>
	</xsl:template>
	<!-- Шаблон для типа vmdl_att:PreferencesDocumentInformationType -->
	<xsl:template match="vmdl_att:PreferencesDocumentInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<tr>
				<!--td class="graphMain bordered">
					<xsl:value-of select="vmdl_att:BlockID"/>
				</td-->
				<td class="graphMain bordered">
					<xsl:value-of select="vmdl_att:DocNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="vmdl_att:DocDate"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="vmdl_att:DocKind"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="vmdl_att:DocName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="vmdl_att:OrganizationName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="vmdl_att:DocRef"/>
				</td>
			</tr>
		<!--/div-->
	</xsl:template>
	<xsl:template name="num_date">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>
				<xsl:text/>
				<xsl:value-of select="substring($dateIn,6,2)"/>
				<xsl:text/>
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
