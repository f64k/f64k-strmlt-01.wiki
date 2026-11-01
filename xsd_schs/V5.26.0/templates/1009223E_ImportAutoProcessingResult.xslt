<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:iapr="urn:customs.ru:Information:SQDocuments:ImportAutoProcessingResult:5.24.0">
	<!-- Шаблон для типа ImportAutoProcessingResultType -->
	<xsl:template match="iapr:ImportAutoProcessingResult">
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
										<b>Уведомление о результате обработки сведений в отношении автомобилей, ввезенных и выпущенных для внутреннего потребления (в свободное обращение)</b>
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
					<xsl:if test="iapr:EECEDocHeaderAddInfo">
						<div class="title marg-top">Дополнительные технологические реквизиты электронного документа (сведений)</div>
						<div>
							<xsl:apply-templates select="iapr:EECEDocHeaderAddInfo">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<br/>
					<xsl:if test="iapr:CustomsDocIdDetails">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Регистрационный номер таможенной декларации</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates mode="GTD_num" select="iapr:CustomsDocIdDetails"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="iapr:TPOID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Сведения о справочном номере ТПО</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates mode="GTD_num" select="iapr:TPOID"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="iapr:VehicleIdDetails">
						<div class="title marg-top">Совокупность идентификаторов транспортного средства</div>
						<div>
							<xsl:apply-templates select="iapr:VehicleIdDetails">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<br/>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата и время окончания обработки сведений</td>
							<td class="value graphMain" style="width:50%">
								<xsl:call-template name="russian_date"><xsl:with-param name="dateIn" select="iapr:EventDateTime"/></xsl:call-template>
								<xsl:text> </xsl:text>
								<xsl:value-of select="substring(iapr:EventDateTime, 12, 8)"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Код результата обработки полученного электронного документа (сведений) информационной системой участника общего процесса</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="iapr:ProcessingResultCode"/>
							</td>
						</tr>
					</table>
					<xsl:if test="iapr:DescriptionText">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Текстовое представление объекта, явления или процесса в свободной форме</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="iapr:DescriptionText"/>
								</td>
							</tr>
						</table>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template mode="GTD_num" match="*">

		<xsl:value-of select="cat_ru:CustomsCode|iapr:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:call-template name="num_date">
			<xsl:with-param name="dateIn" select="cat_ru:RegistrationDate|iapr:DocCreationDate"/>
		</xsl:call-template>
		<xsl:text>/</xsl:text>
		<xsl:value-of select="cat_ru:GTDNumber|iapr:OrderNumber"/>

	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:EECEDocHeaderAddInfoType -->
	<xsl:template match="iapr:EECEDocHeaderAddInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="RUScat_ru:InfEnvelopeCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение сообщения общего процесса</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="RUScat_ru:InfEnvelopeCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Кодовое обозначение электронного документа (сведений) в соответствии с реестром структур электронных документов и сведений</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="RUScat_ru:EDocCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата и время создания электронного документа (сведений)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date"><xsl:with-param name="dateIn" select="RUScat_ru:EDocDateTime"/></xsl:call-template>
						<xsl:text> </xsl:text>
						<xsl:value-of select="substring(RUScat_ru:EDocDateTime, 12, 8)"/>
					</td>
				</tr>
			</table>
			<xsl:if test="RUScat_ru:LanguageCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение языка</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="RUScat_ru:LanguageCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:SourceCountryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код страны - отправителя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="RUScat_ru:SourceCountryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:DestinationCountryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код страны - получателя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="RUScat_ru:DestinationCountryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>

	<!-- Шаблон для типа iapr:VehicleIdDetailsType -->
	<xsl:template match="iapr:VehicleIdDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="iapr:VINID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">VIN</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="iapr:VINID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="iapr:ChassisID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ID шасси (рамы)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="iapr:ChassisID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="iapr:BodyID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ID кузова (кабины)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="iapr:BodyID"/>
						</td>
					</tr>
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
