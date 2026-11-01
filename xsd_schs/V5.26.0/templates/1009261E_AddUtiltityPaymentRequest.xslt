<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:aupreq="urn:customs.ru:Information:SQDocuments:AddUtiltityPaymentRequest:5.24.0">
	<!-- Шаблон для типа AddUtiltityPaymentRequestType -->
	<xsl:template match="aupreq:AddUtiltityPaymentRequest">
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
										<b>Запрос на внесение сведений об утилизационном сборе</b>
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
					<div class="title marg-top">Сведения об уплате утилизационного сбора по одному ТС (шасси)</div>
					<xsl:apply-templates select="aupreq:UtilityPaymentInfoByItem">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа aupreq:RecyclingDutyPaidDetailsType -->
	<xsl:template match="aupreq:RecyclingDutyPaidDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="aupreq:UnifiedCountryCode">
				<div class="title marg-top">Государство - член ЕАЭС</div>
				<div>
					<xsl:apply-templates select="aupreq:UnifiedCountryCode">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<br/>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак уплаты утилизационного сбора</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="aupreq:RecyclingDutyFlag='1'">
								<xsl:text>Уплачен</xsl:text>
							</xsl:when>
							<xsl:when test="aupreq:RecyclingDutyFlag='2'">
								<xsl:text>Не уплачен</xsl:text>
							</xsl:when>
							<xsl:when test="aupreq:RecyclingDutyFlag='3'">
								<xsl:text>Не уплачивается</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="aupreq:RecyclingDutyFlag"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<xsl:if test="aupreq:RecyclingDutyNotPaidReason">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Основание уплаты утилизационного сбора</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="aupreq:RecyclingDutyNotPaidReason='1'">
									<xsl:text>абзац 2 пункта 6 статьи 24.1. Федерального закона от 24.06.1998 № 89-ФЗ</xsl:text>
								</xsl:when>
								<xsl:when test="aupreq:RecyclingDutyNotPaidReason='2'">
									<xsl:text>абзац 3 пункта 6 статьи 24.1. Федерального закона от 24.06.1998 № 89-ФЗ</xsl:text>
								</xsl:when>
								<xsl:when test="aupreq:RecyclingDutyNotPaidReason='3'">
									<xsl:text>абзац 4 пункта 6 статьи 24.1. Федерального закона от 24.06.1998 № 89-ФЗ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="aupreq:RecyclingDutyNotPaidReason"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="aupreq:TPONumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер ТПО, по которому была осуществлена уплата утилизационного сбора</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="aupreq:TPONumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа aupreq:UnifiedCountryCodeType -->
	<xsl:template match="aupreq:UnifiedCountryCode">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Кодовое обозначение</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="aupreq:UnifiedCountryCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Справочник (классификатор)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="aupreq:CodeListId"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа aupreq:UtilityPaymentInfoByItemType -->
	<xsl:template match="aupreq:UtilityPaymentInfoByItem">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<br/>
		
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="position() &gt;1">
				<hr/>
			</xsl:if>
			
			<div class="title marg-top" style="background-color:#aaa;"># <xsl:value-of select="position()"/></div>
		
			<xsl:if test="aupreq:VehicleEPassportKindCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ID электронного паспорта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="aupreq:VehicleEPassportKindCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="aupreq:VehicleEPassportId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ID паспорта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="aupreq:VehicleEPassportId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
	
			<xsl:if test="aupreq:VehicleIdInfoDetails">
				<div class="title marg-top">Идентификационные номера ТС</div>
				<xsl:apply-templates select="aupreq:VehicleIdInfoDetails">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</xsl:if>
	
			<xsl:apply-templates select="aupreq:RecyclingDutyPaidDetails">
				<xsl:with-param name="wdth" select="$w"/>
			</xsl:apply-templates>

		</div>
	</xsl:template>
	<!-- Шаблон для типа aupreq:VehicleIdInfoDetailsType -->
	<xsl:template match="aupreq:VehicleIdInfoDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="aupreq:VehicleIdDetails">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ID</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="aupreq:VehicleIdDetails"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="aupreq:VehicleEngineIdDetails">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ID двигателя</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="aupreq:VehicleEngineIdDetails">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="aupreq:VehicleFrameIdDetails">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ID шасси (рамы)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="aupreq:VehicleFrameIdDetails"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="aupreq:VehicleBodyIdDetails">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ID кузова (кабины, прицепа)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="aupreq:VehicleBodyIdDetails"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="aupreq:MachineBodyIdDetails">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ID кузова (кабины, в том числе кабины оператора, прицепа, рамы) самоходной машины</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="aupreq:MachineBodyIdDetails"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="aupreq:GearboxIdDetails">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ID коробки передач самоходной машины</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="aupreq:GearboxIdDetails"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="aupreq:MainPoweredAxleIdDetails">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ID основного ведущего моста</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="aupreq:MainPoweredAxleIdDetails">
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
