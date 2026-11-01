<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:iai="urn:customs.ru:Information:SQDocuments:ImportAutoInformation:5.24.0">
	<!-- Шаблон для типа ImportAutoInformationType -->
	<xsl:template match="iai:ImportAutoInformation">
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
										<b>Сведения в отношении автомобилей, ввезенных и выпущенных для внутреннего потребления (в свободное обращение)</b>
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
					<xsl:if test="iai:EECEDocHeaderAddInfo">
						<div class="title marg-top">Дополнительные технологические реквизиты электронного документа (сведений)</div>
						<div>
							<xsl:apply-templates select="iai:EECEDocHeaderAddInfo">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<!--div class="title marg-top">Сведения о выпуске автомобильного транспортного средства в свободное обращение (для внутреннего потребления)</div-->
					<xsl:for-each select="iai:ImportCarInfoDetails">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:AmountType -->
	<xsl:template match="iai:CustomsCostAmount">
		<xsl:value-of select="translate(RUScat_ru:Amount, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="RUScat_ru:CurrencyCode"/>
	</xsl:template>
	<!-- Шаблон для типа iai:DTExchAutomobileInfoType -->
	<xsl:template match="iai:DTExchAutomobileInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="iai:VINID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">VIN</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="iai:VINID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="iai:ChassisID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ID шасси</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="iai:ChassisID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="iai:BodyID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ID кузова (кабины)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="iai:BodyID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="iai:MarkCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код марки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="iai:MarkCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="iai:Mark">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование марки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="iai:Mark"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="iai:Model">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование модели транспортного средства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="iai:Model"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="iai:OfftakeYear">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Год выпуска</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="iai:OfftakeYear"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="iai:EngineID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ID двигателя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="iai:EngineID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="iai:EngineVolumeMeasure">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Объем двигателя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="iai:EngineVolumeMeasure"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="iai:DocId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер удостоверения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="iai:DocId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:EECEDocHeaderAddInfoType -->
	<xsl:template match="iai:EECEDocHeaderAddInfo">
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
						<xsl:value-of select="RUScat_ru:EDocDateTime"/>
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
	<!-- Шаблон для типа iai:EngineVolumeMeasureType -->
	<xsl:template match="iai:EngineVolumeMeasure">

			<xsl:value-of select="translate(iai:EngineVolumeQuantity, '.', ',')"/>
			<xsl:if test="iai:MeasureUnitQualifierName">
				<xsl:text> </xsl:text>
				<xsl:value-of select="iai:MeasureUnitQualifierName"/>
			</xsl:if>
			<xsl:if test="iai:MeasureUnitQualifierCode">
				<xsl:text> (</xsl:text>
				<xsl:value-of select="iai:MeasureUnitQualifierCode"/>
				<xsl:text>)</xsl:text>
			</xsl:if>

	</xsl:template>
	<!-- Шаблон для типа iai:FLAvtoDetailsType -->
	<xsl:template match="iai:FLAvtoDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
		
			<div class="title marg-top" style="background-color:#bbb;">Сведения об автомобильном транспортном средстве</div>
			
					<xsl:apply-templates select="iai:DTExchAutomobileInfo">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
					<br/>
					<xsl:if test="iai:TNVEDCode">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код товара по ТН ВЭД ЕАЭС</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="iai:TNVEDCode"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					
					<xsl:if test="iai:VehicleDescriptionText">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Описание транспортного средства</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="iai:VehicleDescriptionText"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					
					<xsl:if test="iai:CustomsCostAmount">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Таможенная стоимость товара</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="iai:CustomsCostAmount"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					
					<xsl:if test="iai:GoodsIssueDate">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дата выпуска товара</td>
								<td class="value graphMain" style="width:50%">
									<xsl:call-template name="russian_date">
										<xsl:with-param name="dateIn" select="iai:GoodsIssueDate"/>
									</xsl:call-template>
								</td>
							</tr>
						</table>
					</xsl:if>
					
					<xsl:if test="iai:TaxPaySignCode">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Признак уплаты таможенных пошлин по ставкам ЕТТ ЕАЭС</td>
								<td class="value graphMain" style="width:50%">
									<xsl:choose>
										<xsl:when test="iai:TaxPaySignCode=1">Таможенная пошлина уплачена по ставкам ЕТТ ЕАЭС</xsl:when>
										<xsl:when test="iai:TaxPaySignCode=2">Таможенная пошлина уплачена по ставкам, отличным от ставок, установленных ЕТТ ЕАЭС</xsl:when>
										<xsl:otherwise><xsl:value-of select="iai:TaxPaySignCode"/></xsl:otherwise>
									</xsl:choose>
								</td>
							</tr>
						</table>
					</xsl:if>
					
					<xsl:if test="iai:AdditionalInfoText">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Сведения о выпущенном автомобиле</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="iai:AdditionalInfoText"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					

		</div>
	</xsl:template>
	<!-- Шаблон для типа iai:ImportCarInfoDetailsType -->
	<xsl:template match="iai:ImportCarInfoDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
		
			<div class="title marg-top" style="background-color:#aaa;">Сведения о выпуске автомобильного транспортного средства в свободное обращение (для внутреннего потребления)</div>
			
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код государства-члена, представившего сведения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="iai:UnifiedCountryCode"/>
					</td>
				</tr>
			</table>
			
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Регистрационный номер ДТ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="GTD_num" select="iai:CustomsDocIdDetails"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сведения о справочном номере ТПО</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="GTD_num" select="iai:TPOID"/>
					</td>
				</tr>
			</table>

				<td class="graphMain bordered">
					<xsl:apply-templates select="iai:FLAvtoDetails">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>

		</div>
	</xsl:template>
	<!-- Шаблон для типа iai:TPOIDType -->
	<xsl:template mode="GTD_num" match="*">
		<xsl:value-of select="cat_ru:CustomsCode|iai:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:call-template name="num_date">
			<xsl:with-param name="dateIn" select="cat_ru:RegistrationDate|iai:DocCreationDate"/>
		</xsl:call-template>
		<xsl:text>/</xsl:text>
		<xsl:value-of select="cat_ru:GTDNumber|iai:OrderNumber"/>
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
