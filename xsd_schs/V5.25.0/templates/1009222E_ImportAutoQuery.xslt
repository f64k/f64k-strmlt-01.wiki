<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:iaq="urn:customs.ru:Information:SQDocuments:ImportAutoQuery:5.24.0">
	<!-- Шаблон для типа ImportAutoQueryType -->
	<xsl:template match="iaq:ImportAutoQuery">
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
										<b>Запрос сведений в отношении автомобилей, ввезенных и выпущенных для внутреннего потребления (в свободное обращение)</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<xsl:if test="iaq:EECEDocHeaderAddInfo">
						<div class="title marg-top">Дополнительные технологические реквизиты электронного документа (сведений)</div>
						<div>
							<xsl:apply-templates select="iaq:EECEDocHeaderAddInfo">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<br/>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Код государства-члена, сформировавшего запрос</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="iaq:UnifiedCountryCode"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Код таможенного органа, сформировавшего запрос</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="iaq:CustomsCode"/>
							</td>
						</tr>
					</table>
					<br/>
					<xsl:if test="iaq:CustomsDocIdDetails">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Регистрационный номер таможенной декларации</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates mode="GTD_num" select="iaq:CustomsDocIdDetails"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="iaq:TPOID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Сведения о справочном номере ТПО</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates mode="GTD_num" select="iaq:TPOID"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					
					<xsl:if test="iaq:VehicleIdDetails">
						<div class="title marg-top">Совокупность идентификаторов транспортного средства</div>
						<div>
							<xsl:apply-templates select="iaq:VehicleIdDetails">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<br/>
					<xsl:if test="iaq:TNVEDCode">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код группы (класса) товаров в соответствии с ТН ВЭД ЕАЭС</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="iaq:TNVEDCode"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="iaq:CustomsPerson">
						<div class="title marg-top">Должностное лицо ТО, сформировавшее запрос</div>
						<div>
							<xsl:apply-templates select="iaq:CustomsPerson">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template mode="GTD_num" match="*">

		<xsl:value-of select="cat_ru:CustomsCode|iaq:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:call-template name="num_date">
			<xsl:with-param name="dateIn" select="cat_ru:RegistrationDate|iaq:DocCreationDate"/>
		</xsl:call-template>
		<xsl:text>/</xsl:text>
		<xsl:value-of select="cat_ru:GTDNumber|iaq:OrderNumber"/>

	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:CustomsPersonDetails -->
	<xsl:template match="iaq:CustomsPerson">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Фамилия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:PersonSurname"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Имя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:PersonName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:PersonMiddleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:PersonMiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PersonPost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Должность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:PersonPost"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:LNP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ЛНП должностного лица таможенного органа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="RUScat_ru:LNP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:CustomsCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код таможенного органа, указанный на оттиске ЛНП</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="RUScat_ru:CustomsCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:EECEDocHeaderAddInfoType -->
	<xsl:template match="iaq:EECEDocHeaderAddInfo">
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

	<!-- Шаблон для типа iaq:VehicleIdDetailsType -->
	<xsl:template match="iaq:VehicleIdDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="iaq:VINID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">VIN</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="iaq:VINID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="iaq:ChassisID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ID шасси (рамы)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="iaq:ChassisID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="iaq:BodyID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ID кузова (кабины)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="iaq:BodyID"/>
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
