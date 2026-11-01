<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:vmd_req="urn:customs.ru:Information:SQDocuments:FtsVedMemberDocReq:5.24.0">
	<!-- Шаблон для типа FtsVedMemberDocReqType -->
	<xsl:template match="vmd_req:FtsVedMemberDocReq">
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
										<b>Запрос на предоставление электронного документа по субъекту - участнику ВЭД, режим по требованию</b>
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
					<xsl:if test="vmd_req:SubjectIdentifier">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Идентификатор субъекта, в отношении которого производится запрос документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="vmd_req:SubjectIdentifier"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="vmd_req:InfoTypeCode">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код вида информации</td>
								<td class="value graphMain" style="width:50%">
									<xsl:choose>
										<xsl:when test="vmd_req:InfoTypeCode='24'">24 - Перечень деклараций на товары</xsl:when>
										<xsl:when test="vmd_req:InfoTypeCode='25'">25 - Разрешительный документ о допущении транспортных средств международной перевозки к перевозке товаров под таможенными пломбами и печатями</xsl:when>
										<xsl:when test="vmd_req:InfoTypeCode='26'">26 - Документ, подтверждающий право использования тарифных преференций</xsl:when>
										<xsl:when test="vmd_req:InfoTypeCode='27'">27 - Перечень сведений о документах, предоставляемых с декларацией на товары</xsl:when>
										<xsl:otherwise><xsl:value-of select="vmd_req:InfoTypeCode"/></xsl:otherwise>
									</xsl:choose>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="vmd_req:DocInfo">
						<div class="title marg-top">Номер и дата электронного документа</div>
						<xsl:apply-templates select="vmd_req:DocInfo">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
					<xsl:if test="vmd_req:DocId">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Идентификатор, позволяющий однозначно идентифицировать электронный документ на стороне ФТС России</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="vmd_req:DocId"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="vmd_req:AID">
						<div class="title marg-top">Архив юридически значимых документов</div>
						<xsl:apply-templates select="vmd_req:AID">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	
	<xsl:template match="vmd_req:DocInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">

			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="vmd_req:DocNumber"/>
					</td>
				</tr>
			</table>

			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="vmd_req:DocDate"/>
						</xsl:call-template>
					</td>
				</tr>
			</table>
				
		</div>
	</xsl:template>
	
	<xsl:template match="vmd_req:AID">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">

			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор архива</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="vmd_req:ED_AID"/>
					</td>
				</tr>
			</table>

			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор документа в архиве</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="vmd_req:ED_ADID"/>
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
