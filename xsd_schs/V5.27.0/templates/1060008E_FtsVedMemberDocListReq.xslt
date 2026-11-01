<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:vmdl_req="urn:customs.ru:Information:SQDocuments:FtsVedMemberDocListReq:5.24.0">
	<!-- Шаблон для типа FtsVedMemberDocListReqType -->
	<xsl:template match="vmdl_req:FtsVedMemberDocListReq">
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
										<b>Запрос на предоставление сведений о доступном перечне электронных документов по субъекту - участнику ВЭД и параметрах их отбора или ссылках, режим по требованию</b>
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
							<td class="annot graphMain" style="width:50%">Идентификатор субъекта, в отношении которого производится запрос перечня документов</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="vmdl_req:SubjectIdentifier"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Код вида информации</td>
							<td class="graphMain value" style="width:50%">
								<xsl:for-each select="vmdl_req:InfoTypeCode">
									<xsl:choose>
										<xsl:when test=".='24'">24 - Перечень деклараций на товары</xsl:when>
										<xsl:when test=".='25'">25 - Разрешительный документ о допущении транспортных средств международной перевозки к перевозке товаров под таможенными пломбами и печатями</xsl:when>
										<xsl:when test=".='26'">26 - Документ, подтверждающий право использования тарифных преференций</xsl:when>
										<xsl:when test=".='27'">27 - Перечень сведений о документах, предоставляемых с декларацией на товары</xsl:when>
										<xsl:otherwise><xsl:value-of select="."/></xsl:otherwise>
									</xsl:choose>
									<xsl:if test="position()!=last()">
										<xsl:text>, </xsl:text>
									</xsl:if>
								</xsl:for-each>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Период, за который был предоставлен документ, с</td>
							<td class="value graphMain" style="width:50%">
								<xsl:call-template name="russian_date">
									<xsl:with-param name="dateIn" select="vmdl_req:DateFrom"/>
								</xsl:call-template>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Период, за который был предоставлен документ, по</td>
							<td class="value graphMain" style="width:50%">
								<xsl:call-template name="russian_date">
									<xsl:with-param name="dateIn" select="vmdl_req:DateTo"/>
								</xsl:call-template>
							</td>
						</tr>
					</table>
					<xsl:if test="vmdl_req:DTSelectionOptions">
						<div class="title marg-top">Уточняющие параметры отбора документов для блока 24 (Перечень деклараций на товары)</div>
						<div>
							<xsl:apply-templates select="vmdl_req:DTSelectionOptions">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="vmdl_req:DTDocumentSelectionOptions">
						<div class="title marg-top">Уточняющие параметры отбора документов для блока 27 (Перечень сведений о документах, предоставляемых с декларацией на товары)</div>
						<div>
							<xsl:apply-templates select="vmdl_req:DTDocumentSelectionOptions">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа vmdl_req:DTDocumentSelectionOptionsType -->
	<xsl:template match="vmdl_req:DTDocumentSelectionOptions">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Тип информации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="vmdl_req:InfoType"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ДТ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="vmdl_req:DT"/>
					</td>
				</tr>
			</table>
			<xsl:if test="vmdl_req:DocTypeCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код вида документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="vmdl_req:DocTypeCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа vmdl_req:DTSelectionOptionsType -->
	<xsl:template match="vmdl_req:DTSelectionOptions">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Тип перемещения (01 – Экспорт, 02 – Импорт)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="vmdl_req:TypeMove"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Участник ВЭД</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="vmdl_req:Member"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Контрагент участника ВЭД</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="vmdl_req:Contractor"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Таможенная процедура (Первый подраздел гр.1 ДТ/ТД)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="vmdl_req:CustomProc"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Вид используемого упрощения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="vmdl_req:SimplificationType"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код ТНВЭД</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="vmdl_req:Tnved"/>
					</td>
				</tr>
			</table>
			<xsl:if test="vmdl_req:CollateralType">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вид обеспечения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="vmdl_req:CollateralType"/>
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
