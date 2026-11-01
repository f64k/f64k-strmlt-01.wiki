<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:rpimd="urn:customs.ru:Information:SQDocuments:ReportPaymentImportDuty:5.24.0">
	<!-- Шаблон для типа ReportPaymentImportDutyType -->
	<xsl:template match="rpimd:ReportPaymentImportDuty">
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



                  .bordered { border-collapse: collapse; font-family: Arial; font-size: 9pt;}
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
										<b>Отчет о начисленных и уплаченных суммах ввозных таможенных пошлин за отчетный период</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<xsl:if test="rpimd:EECEDocHeaderAddInfo">
						<div class="title marg-top">Дополнительные технологические реквизиты электронного документа (сведений)</div>
						<div>
							<xsl:apply-templates select="rpimd:EECEDocHeaderAddInfo">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<br/>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Код страны, предоставившей информацию</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="rpimd:ReportCountryCode"/>
							</td>
						</tr>
					</table>
					
					<xsl:for-each select="rpimd:PaymentImportDutyInfoReportDetails">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа rpimd:AdditionalDetailsType -->
	<xsl:template match="rpimd:AdditionalDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top" style="background-color:#eee;">Дополнительные сведения, связанные с уплатой ввозных таможенных пошлин</div>
			<xsl:if test="rpimd:DeptRepaymentDutyAmount">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Сумма ввозной таможенной пошлины, зачтенная в счет погашения задолженности</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates mode="amount" select="rpimd:DeptRepaymentDutyAmount"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rpimd:DeferralDutyAmount">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Сумма предоставленных отсрочек и рассрочек уплаты ввозных таможенных пошлин</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates mode="amount" select="rpimd:DeferralDutyAmount"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rpimd:NoteText">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дополнительный поясняющий текст</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="rpimd:NoteText"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>

	<!-- Шаблон для типа rpimd:DocumentDutyDetailsType -->
	<xsl:template match="rpimd:DocumentDutyDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
		
			<div class="title marg-top" style="background-color:#ccc;">Сведения о документально отраженной сумме ввозной таможенной пошлины</div>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Общая документально отраженная сумма ввозной таможенной пошлины в оформленных таможенных документах об уплате (взыскании) ввозной таможенной пошлины</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="amount" select="rpimd:DocumentDutyAmount"/>
					</td>
				</tr>
			</table>

			<div class="title marg-top">Общая документально отраженная сумма ввозной таможенной пошлины в оформленных таможенных документах об уплате (взыскании) ввозной таможенной пошлины</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Код вида налога, сбора или иного платежа</td>
						<td class="graphMain bordered">Сумма ввозной таможенной пошлины, начисленной к уплате</td>
						<td class="graphMain bordered">Сумма ввозной таможенной пошлины, начисленной к уплате (нарастающим итогом)</td>
					</tr>
					<xsl:for-each select="rpimd:PaymentDutyDetails">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:EECEDocHeaderAddInfoType -->
	<xsl:template match="rpimd:EECEDocHeaderAddInfo">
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
						<td class="annot graphMain" style="width:40%">Код страны - отправителя</td>
						<td class="value graphMain" style="width:60%">
							<xsl:apply-templates select="RUScat_ru:SourceCountryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:DestinationCountryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:40%">Код страны - получателя</td>
						<td class="value graphMain" style="width:60%">
							<xsl:apply-templates select="RUScat_ru:DestinationCountryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>

	<!-- Шаблон для типа rpimd:PaymentDutyDetailsType -->
	<xsl:template match="rpimd:PaymentDutyDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="rpimd:PaymentKindCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates mode="amount" select="rpimd:ChargedDutyAmount"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates mode="amount" select="rpimd:TotalChargedDutyAmount"/>
				</td>
			</tr>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа rpimd:PaymentImportDutyInfoReportDetailsType -->
	<xsl:template match="rpimd:PaymentImportDutyInfoReportDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top" style="background-color:#aaa;">Сведения из отчета о начисленных и уплаченных суммах ввозных таможенных пошлин</div>
			
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Среднемесячный курс иностранной валюты к национальной валюте национального (центрального) банка государства-члена за отчетный месяц</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="amount" select="rpimd:CurrencyExchangeRateAmount"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата составления отчета</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="rpimd:ReportDate"/>
						</xsl:call-template>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата последнего дня отчетного месяца, за который был представлен отчет</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="rpimd:EventDate"/>
						</xsl:call-template>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сумма переходящих остатков по КБК ввозной таможенной пошлины на начало отчетного месяца</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="amount" select="rpimd:BeginCarryOverDutyAmount"/>
					</td>
				</tr>
			</table>
			
			<xsl:if test="rpimd:ModificationDateTime">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата и время внесения изменений в документ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="rpimd:ModificationDateTime"/>
							</xsl:call-template>
							<xsl:text> </xsl:text>
							<xsl:value-of select="substring(rpimd:ModificationDateTime, 12, 8)"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сумма переходящих остатков по КБК ввозной таможенной пошлины на конец отчетного месяца</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="amount" select="rpimd:EndCarryOverDutyAmount"/>
					</td>
				</tr>
			</table>

			<xsl:apply-templates select="rpimd:DocumentDutyDetails">
				<xsl:with-param name="wdth" select="$w"/>
			</xsl:apply-templates>
			<br/>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сумма поступившей (уплаченной, взысканной) ввозной таможенной пошлины по коду бюджетной классификации ввозной таможенной пошлины (согласно выписке (информации) по единому счету уполномоченного органа), всего</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="amount" select="rpimd:CollectedDutyAmount"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сумма поступившей (уплаченной, взысканной) ввозной таможенной пошлины по коду бюджетной классификации ввозной таможенной пошлины (согласно выписке (информации) по единому счету уполномоченного органа), в том числе сумма зачтенных ввозных пошлин по коду бюджетной классификации ввозной таможенной пошлины</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="amount" select="rpimd:ConfirmedDutyAmount"/>
					</td>
				</tr>
			</table>
			<xsl:if test="rpimd:RefundDutyAmount">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Сумма возвращенной ввозной таможенной пошлины</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates mode="amount" select="rpimd:RefundDutyAmount"/>
						</td>
					</tr>
				</table>
			</xsl:if>

			<xsl:if test="rpimd:AdditionalDetails">
				<xsl:apply-templates select="rpimd:AdditionalDetails">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</xsl:if>
				
		</div>
		<br/>
	</xsl:template>

	<xsl:template mode="amount" match="*">

			<xsl:value-of select="translate(RUScat_ru:Amount|RUScat_ru:CurrencyRate, '.', ',')"/>
			<xsl:text> </xsl:text>
			<xsl:value-of select="RUScat_ru:CurrencyCode|RUScat_ru:CurrencyA3Code"/>
			<xsl:if test="rpimd:ScaleNumber or RUScat_ru:ScaleNumber">
				<xsl:text> (масштаб: </xsl:text>
				<xsl:value-of select="rpimd:ScaleNumber|RUScat_ru:ScaleNumber"/>
				<xsl:text>)</xsl:text>
			</xsl:if>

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
