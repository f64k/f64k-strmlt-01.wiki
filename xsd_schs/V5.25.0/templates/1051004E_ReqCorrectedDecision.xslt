<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:rcd="urn:customs.ru:Information:CustomsDocuments:ReqCorrectedDecision:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<!-- Шаблон для типа ReqCorrectedDecisionType -->
	<xsl:template match="rcd:ReqCorrectedDecision">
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
										<b>ФЕДЕРАЛЬНАЯ ТАМОЖЕННАЯ СЛУЖБА</b>
									</font>
								</td>
							</tr>
							<tr>
								<td align="center" class="title">
									<br/>
								</td>
							</tr>
							<tr>
								<td align="center" class="graphMain">
									<font size="4">
										<b>Требование на корректировку</b>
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
					<xsl:if test="rcd:DocumentRegNumber">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Номер требования на корректировку</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="rcd:DocumentRegNumber"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rcd:DecisionNumber">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Номер документа-основания проведения ЭИР</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="rcd:DecisionNumber"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:apply-templates select="rcd:CEKTUDivision"/>
					<xsl:if test="rcd:TKPunkt">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Номер статьи, в соответствии с которой направляется документ</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="rcd:TKPunkt"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="not(rcd:TKPunkt)">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Номер статьи, в соответствии с которой направляется документ</td>
								<td class="value graphMain" style="width:50%">б/н</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rcd:Uncertainty">
						<div class="title marg-top">Выявленные несоответствия</div>
						<div>
							<xsl:apply-templates select="rcd:Uncertainty">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="rcd:Instruction">
						<div class="title marg-top">Действия,  необходимые для устранения несоответствий</div>
						<div>
							<table>
								<tr>
									<td class="graphMain value" style="width:100%">
										<xsl:for-each select="rcd:Instruction">
											<xsl:value-of select="."/>
											<!--xsl:if test="position()!=last()">
												<xsl:text>, </xsl:text>
											</xsl:if-->
										</xsl:for-each>
									</td>
								</tr>
							</table>
						</div>
					</xsl:if>
					<xsl:if test="rcd:CustomsPerson">
						<div class="title marg-top">Должностное лицо, сформировавшее Требование на корректировку</div>
						<div>
							<xsl:apply-templates select="rcd:CustomsPerson">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа rcd:CEKTUDivisionInformationType -->
	<xsl:template match="rcd:CEKTUDivision">
		<table>
			<tr>
				<td class="annot graphMain" style="width:50%">Код подразделения ЦЭКТУ</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="rcd:CustomsCode"/>
				</td>
			</tr>
		</table>
		<table>
			<tr>
				<td class="annot graphMain" style="width:50%">Наименование подразделения ЦЭКТУ</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="rcd:Name"/>
				</td>
			</tr>
		</table>
		<xsl:if test="rcd:Address">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Адрес подразделения ЦЭКТУ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="rcd:Address"/>
					</td>
				</tr>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа rcd:PersonType -->
	<xsl:template match="rcd:CustomsPerson">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Должность</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="rcd:PersonPost"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Фамилия Имя Отчество</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="rcd:PersonSurname"/>
						<xsl:text> </xsl:text>
						<xsl:value-of select="rcd:PersonName"/>
						<xsl:if test="rcd:PersonMiddleName">
							<xsl:text> </xsl:text>
							<xsl:value-of select="rcd:PersonMiddleName"/>
						</xsl:if>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Телефон</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="rcd:Phone"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="rcd:DocumentRegNumber">
		<xsl:value-of select="cat_ru:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:call-template name="gtd_date">
			<xsl:with-param name="dateIn" select="cat_ru:RegistrationDate"/>
		</xsl:call-template>
		<xsl:text>/</xsl:text>
		<xsl:value-of select="cat_ru:GTDNumber"/>
	</xsl:template>
	<!-- Шаблон для типа rcd:DecisionNumberType -->
	<xsl:template match="rcd:DecisionNumber">
		<xsl:value-of select="cat_ru:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:call-template name="gtd_date">
			<xsl:with-param name="dateIn" select="cat_ru:RegistrationDate"/>
		</xsl:call-template>
		<xsl:text>/</xsl:text>
		<xsl:value-of select="rcd:ExpertisePoint"/>
		<xsl:text>/</xsl:text>
		<xsl:value-of select="cat_ru:SerialNumber"/>
	</xsl:template>
	<!-- Шаблон для типа rcd:UncertaintyType -->
	<xsl:template match="rcd:Uncertainty">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<table>
				<tr>
					<td class="graphMain value" style="width:100%">
						<xsl:for-each select="rcd:UncertDescription">
							<xsl:value-of select="."/>
							<!--xsl:if test="position()!=last()">
								<xsl:text>, </xsl:text>
							</xsl:if-->
						</xsl:for-each>
					</td>
				</tr>
			</table>
		<!--/div-->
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
	<xsl:template name="gtd_date">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>
				<xsl:value-of select="substring($dateIn,6,2)"/>
				<xsl:value-of select="substring($dateIn,3,2)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
</xsl:stylesheet>
