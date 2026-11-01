<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:sei_att="urn:customs.ru:Information:SQDocuments:FnsSubjectExtInfoAttach:5.24.0">
	<!-- Шаблон для типа FnsSubjectExtInfoAttachType -->
	<xsl:template match="sei_att:FnsSubjectExtInfoAttach">
		<xsl:param name="w" select="190"/>
		<html>
			<head>
				<style>
                  body {
                  background: #cccccc;
                  font-family: Arial;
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
										<b>Ответ на запрос расширенных сведений по субъектам - налогоплательщикам и участникам ВЭД (содержимое вложения)</b>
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
					</xsl:if>
					<xsl:if test="sei_att:File">
						<div class="title marg-top">Файл обмена</div>
						<div>
							<xsl:apply-templates select="sei_att:File">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа sei_att:AddInfoTaxpayerType -->
	<xsl:template match="sei_att:AddInfoTaxpayer">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код категории налогоплательщика (1 – резидент Калининградской области; 2 – налогоплательщик, который по состоянию на 01.04.2006 осуществлял свою деятельность на основании Федерального закона от 22.01.1996 № 13-ФЗ)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="sei_att:CodeKateg"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата исключения резидента из реестра резидентов ОЭЗ в Калининградской области (в случае отсутствия сведений принимает значение – 3000.01.01)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="sei_att:DateExclusion"/>
						</xsl:call-template>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код регистрирующего органа по СПРО</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="sei_att:SPROCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата регистрации юридического лица (индивидуального предпринимателя)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="sei_att:DateReg"/>
						</xsl:call-template>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код налогового органа, осуществляющего учет налогоплательщика по месту нахождения организации (месту жительства индивидуального предпринимателя)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="sei_att:TaxOrganCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата постановки налогоплательщика на учет в налоговом органе по месту нахождения организации (месту жительства индивидуального предпринимателя)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="sei_att:TaxOrganDateReg"/>
						</xsl:call-template>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата снятия с учета налогоплательщика в налоговом органе по месту нахождения организации (месту жительства индивидуального предпринимателя) (в случае отсутствия сведений принимает значение – 3000.01.01)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="sei_att:TaxOrganDateDeReg"/>
						</xsl:call-template>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата снятия с учета в связи прекращением предпринимательской деятельности (реорганизацией, ликвидацией) (в случае отсутствия сведений принимает значение – 3000.01.01)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="sei_att:DateDeReg"/>
						</xsl:call-template>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:AddTaxRiskCriterInfoType -->
	<xsl:template match="sei_att:AddTaxRiskCriterInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="sei_att:LastDateTaxReport">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата представления последней налоговой отчетности</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="sei_att:LastDateTaxReport"/>
							</xsl:call-template>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="sei_att:LastDateFinReport">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата представления последней бухгалтерской отчетности</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="sei_att:LastDateFinReport"/>
							</xsl:call-template>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:AdmOffenceType -->
	<xsl:template match="sei_att:AdmOffence">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:CaseNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="sei_att:CaseDate"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:TaxOrganCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="sei_att:Reason">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:ArticleKOAP"/>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="sei_att:DateSendCaseCourt"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:Court"/>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="sei_att:DateDecisionCase"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:NumDecisionCase"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="sei_att:PunishmentKind">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="translate(sei_att:AmountPenalty, '.', ',')"/>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="sei_att:DateEntryDecision"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="sei_att:DateExecutionDecision"/>
					</xsl:call-template>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:AuditedPeriodInfoType -->
	<xsl:template match="sei_att:AuditedPeriodInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="sei_att:OnSiteTaxAuditPeriod">
				<div class="title marg-top">Проверяемый период для выездной налоговой проверки</div>
				<div>
					<xsl:apply-templates select="sei_att:OnSiteTaxAuditPeriod">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="sei_att:DeskTaxAuditPeriod">
				<div class="title marg-top">Проверяемый период для камеральной налоговой проверки</div>
				<div>
					<xsl:apply-templates select="sei_att:DeskTaxAuditPeriod">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:BlockInfo01Type -->
	<xsl:template match="sei_att:BlockInfo01">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Юрисдикция</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="sei_att:Jurisdiction=1">Российское лицо</xsl:when>
							<xsl:when test="sei_att:Jurisdiction=2">Иностранное лицо</xsl:when>
							<xsl:otherwise><xsl:value-of select="sei_att:Jurisdiction"/></xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Вид лица</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="sei_att:PersonKind=1">ЮЛ</xsl:when>
							<xsl:when test="sei_att:PersonKind=2">ФЛ/ИП</xsl:when>
							<xsl:otherwise><xsl:value-of select="sei_att:PersonKind"/></xsl:otherwise>
						</xsl:choose>
						
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">КПП крупнейшего налогоплательщика</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="sei_att:KPPLargestTaxpayer"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Участие в КГН</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="sei_att:ParticipationKGN=1">да</xsl:when>
							<xsl:when test="sei_att:ParticipationKGN=2">нет</xsl:when>
							<xsl:otherwise><xsl:value-of select="sei_att:ParticipationKGN"/></xsl:otherwise>
						</xsl:choose>
						
					</td>
				</tr>
			</table>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа sei_att:BlockInfo02Type -->
	<xsl:template match="sei_att:BlockInfo02">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="sei_att:AddInfoTaxpayer">
				<div class="title marg-top">Дополнительные сведения о налогоплательщике</div>
				<div>
					<xsl:apply-templates select="sei_att:AddInfoTaxpayer">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<div class="title marg-top">Сведения о применяемых специальных налоговых режимах и упрощениях</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Наименование юридического лица (ФИО индивидуального предпринимателя)</td>
						<td class="graphMain bordered">ОГРН (ОГРНИП) налогоплательщика</td>
						<td class="graphMain bordered">Код вида применяемого упрощения (Принимает значение 11 | 12 | 13 | 14 | 15 | 16 | 21 | 22 | 23 | 25 | 26, где: 11, 21 – единый сельскохозяйственный налог; 12, 22 – упрощенная система налогообложения; 13, 23 – единый налог на вмененный доход; 14 – патентная система налогообложения; 15, 25 – применение статьи 145 Налогового кодекса Российской Федерации; 16, 26 – применение статьи 149 Налогового кодекса Российской Федерации; 99 – сведения о применении упрощений и специальных налоговых режимов отсутствуют)</td>
						<td class="graphMain bordered">Дата, с которой налогоплательщик приобретает право на применение подпункта 1.1 статьи 151 НК РФ (в случае отсутствия сведений принимает значение – 3000.01.01)</td>
						<td class="graphMain bordered">Дата, с которой налогоплательщик утрачивает право на применение подпункта 1.1 статьи 151 НК РФ (в случае отсутствия сведений принимает значение – 3000.01.01)</td>
					</tr>
					<xsl:for-each select="sei_att:SpecialTaxRegAndSimpl">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:BlockInfo03Type -->
	<xsl:template match="sei_att:BlockInfo03">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top">Сведения об уровне риска</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Налоговый период (код) представленной налоговой декларации по НДС к возмещению (01 – январь; 02 – февраль; 03 – март; 04 – апрель; 05 – май; 06 – июнь; 07 – июль; 08 – август; 09 – сентябрь; 10 – октябрь; 11 – ноябрь; 12 – декабрь; 21 – 1 квартал; 22 – 2 квартал; 23 – 3 квартал; 24 – 4 квартал; 51 – 1 квартал при реорганизации (ликвидации) организации; 54 – 2 квартал при реорганизации (ликвидации) организации; 55 – 3 квартал при реорганизации (ликвидации) организации; 56 – 4 квартал при реорганизации (ликвидации) организации; 71 – за январь при реорганизации (ликвидации) организации; 72 – за февраль при реорганизации (ликвидации) организации; 73 – за март при реорганизации (ликвидации) организации; 74 – за апрель при реорганизации (ликвидации) организации; 75 – за май при реорганизации (ликвидации) организации; 76 – за июнь при реорганизации (ликвидации) организации; 77 – за июль при реорганизации (ликвидации) организации; 78 – за август при реорганизации (ликвидации) ликвидации организации; 79 – за сентябрь при реорганизации (ликвидации) организации; 80 – за октябрь при реорганизации (ликвидации) организации; 81 – за ноябрь при реорганизации (ликвидации) организации; 82 – за декабрь при реорганизации (ликвидации) организации)</td>
						<td class="graphMain bordered">Год налогового периода</td>
						<td class="graphMain bordered">Признак налогового риска (1 – высокий; 3 – низкий)</td>
					</tr>
					<xsl:for-each select="sei_att:RiskLevelInfo">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:BlockInfo04Type -->
	<xsl:template match="sei_att:BlockInfo04">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top">Сведения о налоговом риске</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Сведения о присвоенном критерии налогового риска</td>
						<td class="graphMain bordered">Дополнительные сведения о критерии налогового риска</td>
					</tr>
					<xsl:for-each select="sei_att:TaxRiskInfo">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:BlockInfo05Type -->
	<xsl:template match="sei_att:BlockInfo05">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top">Сведения из решения о блокировке счетов</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Дата решения</td>
						<td class="graphMain bordered">Номер решения</td>
						<td class="graphMain bordered">Код налогового органа, вынесшего решение</td>
						<td class="graphMain bordered">Наименование налогового органа, вынесшего решение</td>
						<td class="graphMain bordered">Наименование банка</td>
						<td class="graphMain bordered">БИК банка</td>
						<td class="graphMain bordered">Номер счета, по которому вынесено решение о приостановлении операций</td>
					</tr>
					<xsl:for-each select="sei_att:DecisionBlockAccountInfo">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:BlockInfo06Type -->
	<xsl:template match="sei_att:BlockInfo06">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="sei_att:CalcBudget">
				<div class="title marg-top">Сведения о расчетах с бюджетом</div>
				<div>
					<xsl:apply-templates select="sei_att:CalcBudget">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:BlockInfo07Type -->
	<xsl:template match="sei_att:BlockInfo07">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top">Результаты налоговых проверок</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Количество камеральных налоговых проверок за год</td>
						<td class="graphMain bordered">Количество выездных налоговых проверок за год</td>
						<td class="graphMain bordered">Сумма выявленных недоимок за отчетный период</td>
						<td class="graphMain bordered">Количество протоколов об административных правонарушениях в области налогообложения за год</td>
						<td class="graphMain bordered">Сумма наложенных штрафов по административным делам за год</td>
						<td class="graphMain bordered">Сумма неисполненных штрафных санкций за нарушение налогового законодательства</td>
					</tr>
					<xsl:for-each select="sei_att:TaxAuditResults">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:BlockInfo08Type -->
	<xsl:template match="sei_att:BlockInfo08">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top">Сведения о налоговой проверке</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Вид налоговой проверки (1 – камеральная налоговая проверка; 2 – выездная налоговая проверка)</td>
						<td class="graphMain bordered">Номер решения о проведении проверки</td>
						<td class="graphMain bordered">Дата решения о проведении проверки</td>
						<td class="graphMain bordered">Дата начала проведения проверки</td>
						<td class="graphMain bordered">Результаты налоговой проверки</td>
						<td class="graphMain bordered">Сумма доначислений (налог, пени, штраф) по результатам налоговой проверки</td>
						<td class="graphMain bordered">Сведения о проверяемом периоде</td>
					</tr>
					<xsl:for-each select="sei_att:TaxAuditInfo">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:BlockInfo09Type -->
	<xsl:template match="sei_att:BlockInfo09">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top">Административные правонарушения</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Номер дела</td>
						<td class="graphMain bordered">Дата возбуждения дела</td>
						<td class="graphMain bordered">Код налогового органа, возбудившего дело</td>
						<td class="graphMain bordered">Основание возбуждения дела</td>
						<td class="graphMain bordered">Статья КОАП, по которой возбуждено административное дело</td>
						<td class="graphMain bordered">Дата направления дела в суд</td>
						<td class="graphMain bordered">Судебный орган, рассматривающий дело</td>
						<td class="graphMain bordered">Дата вынесения решения по делу</td>
						<td class="graphMain bordered">Номер решения по делу</td>
						<td class="graphMain bordered">Вид назначенного наказания</td>
						<td class="graphMain bordered">Сумма наложенного штрафа</td>
						<td class="graphMain bordered">Дата вступления решения по делу об административном правонарушении в законную силу</td>
						<td class="graphMain bordered">Дата исполнения решения по делу об административном правонарушении</td>
					</tr>
					<xsl:for-each select="sei_att:AdmOffence">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:BlockInfo10Type -->
	<xsl:template match="sei_att:BlockInfo10">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="sei_att:GeneralInfoDebtCollection">
				<div class="title marg-top">Общие сведения о взыскании задолженности</div>
				<div>
					<xsl:apply-templates select="sei_att:GeneralInfoDebtCollection">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:BlockInfo11Type -->
	<xsl:template match="sei_att:BlockInfo11">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="sei_att:ListMainContractor">
				<div class="title marg-top">Перечень основных контрагентов во внутрироссийском обороте</div>
				<div>
					<xsl:apply-templates select="sei_att:ListMainContractor">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:BlockInfo12Type -->
	<xsl:template match="sei_att:BlockInfo12">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top">Сведения из реестра дисквалифицированных лиц</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Дата рождения дисквалифицированного лица</td>
						<td class="graphMain bordered">Место рождения дисквалифицированного лица</td>
						<td class="graphMain bordered">Дата начала срока дисквалификации</td>
						<td class="graphMain bordered">Дата окончания срока дисквалификации</td>
						<td class="graphMain bordered">Фамилия, имя и отчество дисквалифицированного лица</td>
						<td class="graphMain bordered">Сведения о судье</td>
					</tr>
					<xsl:for-each select="sei_att:DisqualifiedPersonsInfo">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:BlockInfo13Type -->
	<xsl:template match="sei_att:BlockInfo13">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top">Сведения из дела об административном правонарушении, возбужденным налоговым органом по факту нарушения валютного законодательства Российской Федерации и актов органов валютного регулирования</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Номер протокола об административном нарушении</td>
						<td class="graphMain bordered">Дата протокола об административном нарушении</td>
						<td class="graphMain bordered">Статья КОАП, по которой возбуждено административное дело</td>
						<td class="graphMain bordered">Номер определения о возбуждении дела об административном правонарушении и проведении административного расследования</td>
						<td class="graphMain bordered">Дата определения о возбуждении дела об административном правонарушении и проведении административного расследования</td>
						<td class="graphMain bordered">Номер определения об отказе в возбуждении дела об административном правонарушении</td>
						<td class="graphMain bordered">Дата определения об отказе в возбуждении дела об административном правонарушении</td>
						<td class="graphMain bordered">Код налогового органа</td>
						<td class="graphMain bordered">Основание составления протокола об административном правонарушении</td>
						<td class="graphMain bordered">Номер постановления о прекращении производства по делу об административном правонарушении</td>
						<td class="graphMain bordered">Дата постановления о прекращении производства по делу об административном правонарушении</td>
						<td class="graphMain bordered">Номер постановления о назначении административного наказания</td>
						<td class="graphMain bordered">Дата постановления о назначении административного наказания</td>
						<td class="graphMain bordered">Вид назначенного наказания</td>
						<td class="graphMain bordered">Дата вступления решения по делу об административном правонарушении в законную силу</td>
						<td class="graphMain bordered">Дата исполнения решения по делу об административном правонарушении</td>
						<td class="graphMain bordered">Основание прекращения производства по делу</td>
						<td class="graphMain bordered">Номер представления об устранении причин и условий, способствовавших совершению административного правонарушения</td>
						<td class="graphMain bordered">Дата представления об устранении причин и условий, способствовавших совершению административного правонарушения</td>
						<td class="graphMain bordered">Номер предписания об устранении выявленных нарушений актов валютного законодательства</td>
						<td class="graphMain bordered">Дата предписания об устранении выявленных нарушений актов валютного законодательства</td>
					</tr>
					<xsl:for-each select="sei_att:CaseAdmOffenseInfo">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:CalcBudgetType -->
	<xsl:template match="sei_att:CalcBudget">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Задолженность по налогам, сборам, пеням и штрафам</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="translate(sei_att:Debt, '.', ',')"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Суммы предоставленных рассрочек, отсрочек, реструктуризации, налоговых кредитов, инвестиционных налоговых кредитов за период</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="translate(sei_att:Instalment, '.', ',')"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сумма уплаченных за период налогов, сборов, пеней и штрафов</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="translate(sei_att:Paid, '.', ',')"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сумма переплат, взятых в зачёт или возвращённых за период</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="translate(sei_att:OverPayment, '.', ',')"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:CaseAdmOffenseInfoType -->
	<xsl:template match="sei_att:CaseAdmOffenseInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:NumProtocol"/>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="sei_att:DateProtocol"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:ArticleKOAP"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:NumDefinition"/>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="sei_att:DateDefinition"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:NumDefinitionRefusal"/>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="sei_att:DateDefinitionRefusal"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:TaxOrganCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:ReasonProtocol"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:NumRulingStop"/>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="sei_att:DateRulingStop"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:NumRulingStart"/>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="sei_att:DateRulingStart"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:PunishmentImposed"/>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="sei_att:DateEntryDecision"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="sei_att:DateExecutionDecision"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:ReasonTermination"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:NumSubtmission"/>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="sei_att:DateSubtmission"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:NumOrder"/>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="sei_att:DateOrder"/>
					</xsl:call-template>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RFOrganizationFeaturesType -->
	<xsl:template match="sei_att:ContractorFeatures">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:OGRN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ОГРН/ОГРНИП. Основной государственный регистрационный номер</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:OGRN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН - Индивидуальный номер налогоплательщика</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:KPP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">КПП - Код причины постановки на учет</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:KPP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:DecisionBlockAccountInfoType -->
	<xsl:template match="sei_att:DecisionBlockAccountInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="sei_att:DateDecision"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:NumDecision"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:TaxOrganCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:TaxOrganName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:BankName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:BIC"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="sei_att:Account">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:DeskTaxAuditPeriodType -->
	<xsl:template match="sei_att:DeskTaxAuditPeriod">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код отчетного (налогового) периода (принимает значение в соответствии с порядком заполнения налоговой декларации в отношении которой проводится камеральная налоговая проверка)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="sei_att:CodePeriod"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Год</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="sei_att:Year"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:PersonFIOType -->
	<xsl:template match="sei_att:DisqualifiedPersonFIO">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Фамилия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="sei_att:PersonSurname"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Имя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="sei_att:PersonName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="sei_att:PersonMiddleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="sei_att:PersonMiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:DisqualifiedPersonsInfoType -->
	<xsl:template match="sei_att:DisqualifiedPersonsInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="sei_att:BirthDate"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:BirthPlace"/>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="sei_att:DateBeginDisqualified"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="sei_att:DateEndDisqualified"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="sei_att:DisqualifiedPersonFIO">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="sei_att:Judge">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:FileType -->
	<xsl:template match="sei_att:File">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор файла</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="sei_att:FileId"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Версия программы, с помощью которой сформирован файл</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="sei_att:ProgVer"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Версия формата</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="sei_att:FormatVer"/>
					</td>
				</tr>
			</table>
			<div class="title marg-top">Расширенные сведения по субъектам</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Идентификационные показатели субъекта в качестве налогоплательщика</td>
						<td class="graphMain bordered">Сведения о субъекте в качестве налогоплательщика</td>
					</tr>
					<xsl:for-each select="sei_att:SubjectExtInfo">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:GeneralInfoDebtCollectionType -->
	<xsl:template match="sei_att:GeneralInfoDebtCollection">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сумма взысканных недоимок за период</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="translate(sei_att:AmountCollectedArrears, '.', ',')"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:IndividualContractorType -->
	<xsl:template match="sei_att:IndividualContractor">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ИНН индивидуального предпринимателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="sei_att:INNIP"/>
					</td>
				</tr>
			</table>
			<xsl:if test="sei_att:PersonFIO">
				<div class="title marg-top">Фамилия, имя и отчество контрагента - индивидуального предпринимателя</div>
				<div>
					<xsl:apply-templates select="sei_att:PersonFIO">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:IndividualPersonType -->
	<xsl:template match="sei_att:IndividualPerson">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>

						ИНН <xsl:value-of select="sei_att:INNIP"/>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:PersonBaseType -->
	<xsl:template match="sei_att:Judge">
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
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:JuridicalContractorType -->
	<xsl:template match="sei_att:JuridicalContractor">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование организации</td>
					<td class="graphMain value" style="width:50%">
						<xsl:for-each select="sei_att:ContractorName">
							<xsl:value-of select="."/>
							<xsl:if test="position()!=last()">
								<xsl:text>, </xsl:text>
							</xsl:if>
						</xsl:for-each>
					</td>
				</tr>
			</table>
			<xsl:if test="sei_att:ContractorFeatures">
				<div class="title marg-top">Сведения об организации</div>
				<div>
					<xsl:apply-templates select="sei_att:ContractorFeatures">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:JuridicalPersonType -->
	<xsl:template match="sei_att:JuridicalPerson">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>

						ИНН <xsl:value-of select="sei_att:INN"/>
						<br/>
						КПП <xsl:value-of select="sei_att:KPP"/>
	</xsl:template>
	<!-- Шаблон для типа sei_att:ListMainContractorType -->
	<xsl:template match="sei_att:ListMainContractor">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top">Контрагент - юридическое лицо</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Наименование организации</td>
						<td class="graphMain bordered">Сведения об организации</td>
					</tr>
					<xsl:for-each select="sei_att:JuridicalContractor">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
			<div class="title marg-top">Контрагент - индивидуальный предприниматель</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">ИНН индивидуального предпринимателя</td>
						<td class="graphMain bordered">Фамилия, имя и отчество контрагента - индивидуального предпринимателя</td>
					</tr>
					<xsl:for-each select="sei_att:IndividualContractor">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:OnSiteTaxAuditPeriodType -->
	<xsl:template match="sei_att:OnSiteTaxAuditPeriod">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата начала</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="sei_att:DateBegin"/>
						</xsl:call-template>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата окончания</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="sei_att:DateEnd"/>
						</xsl:call-template>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:PersonFIOType -->
	<xsl:template match="sei_att:PersonFIO">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Фамилия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="sei_att:PersonSurname"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Имя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="sei_att:PersonName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="sei_att:PersonMiddleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="sei_att:PersonMiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:PersonInfoType -->
	<xsl:template match="sei_att:PersonInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>

					<xsl:apply-templates select="sei_att:JuridicalPerson">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
					<xsl:apply-templates select="sei_att:IndividualPerson">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
	</xsl:template>
	<!-- Шаблон для типа sei_att:RiskLevelInfoType -->
	<xsl:template match="sei_att:RiskLevelInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:TaxPeriod"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:Year"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:TaxRiskSign"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:SpecialTaxRegAndSimplType -->
	<xsl:template match="sei_att:SpecialTaxRegAndSimpl">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:for-each select="sei_att:PersonName">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:OGRN"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:SimplificationCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="sei_att:DateBegin151"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="sei_att:DateEnd151"/>
					</xsl:call-template>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:SubjectExtInfoType -->
	<xsl:template match="sei_att:SubjectExtInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="sei_att:PersonInfo">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="sei_att:SubjectInfo">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:SubjectInfoType -->
	<xsl:template match="sei_att:SubjectInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<xsl:if test="sei_att:BlockInfo01">
				<!--div class="title marg-top">Общие показатели субъекта в качестве налогоплательщика</div-->
				<div>
					<xsl:apply-templates select="sei_att:BlockInfo01">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="sei_att:BlockInfo02">
				<!--div class="title marg-top">Сведения об использовании налогоплательщиком специальных налоговых режимов и возможности применения подпункта 1.1 статьи 151 НК РФ</div-->
				<div>
					<xsl:apply-templates select="sei_att:BlockInfo02">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="sei_att:BlockInfo03">
				<!--div class="title marg-top">Сведения о высоком или низком уровне налогового риска в отношении налогоплательщика</div-->
				<div>
					<xsl:apply-templates select="sei_att:BlockInfo03">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="sei_att:BlockInfo04">
				<!--div class="title marg-top">Сведения о критериях и показателях налоговых рисков в отношении налогоплательщика</div-->
				<div>
					<xsl:apply-templates select="sei_att:BlockInfo04">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="sei_att:BlockInfo05">
				<!--div class="title marg-top">Сведения о блокировке банковских счетов налогоплательщика</div-->
				<div>
					<xsl:apply-templates select="sei_att:BlockInfo05">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="sei_att:BlockInfo06">
				<!--div class="title marg-top">Сведения о расчетах налогоплательщика с бюджетом</div-->
				<div>
					<xsl:apply-templates select="sei_att:BlockInfo06">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="sei_att:BlockInfo07">
				<!--div class="title marg-top">Сведения о результатах налоговых проверок, проводимых в отношении налогоплательщика</div-->
				<div>
					<xsl:apply-templates select="sei_att:BlockInfo07">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="sei_att:BlockInfo08">
				<!--div class="title marg-top">Сведения о налоговых проверках, проводимых в отношении налогоплательщика</div-->
				<div>
					<xsl:apply-templates select="sei_att:BlockInfo08">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="sei_att:BlockInfo09">
				<!--div class="title marg-top">Сведения из дел об административных правонарушениях, возбужденных в отношении налогоплательщика</div-->
				<div>
					<xsl:apply-templates select="sei_att:BlockInfo09">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="sei_att:BlockInfo10">
				<!--div class="title marg-top">Сведения о взыскании задолженности налогоплательщика</div-->
				<div>
					<xsl:apply-templates select="sei_att:BlockInfo10">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="sei_att:BlockInfo11">
				<!--div class="title marg-top">Сведения об основных контрагентах налогоплательщика во внутрироссийском обороте</div-->
				<div>
					<xsl:apply-templates select="sei_att:BlockInfo11">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="sei_att:BlockInfo12">
				<!--div class="title marg-top">Сведения о дисквалифицированных лицах</div-->
				<div>
					<xsl:apply-templates select="sei_att:BlockInfo12">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="sei_att:BlockInfo13">
				<!--div class="title marg-top">Сведения о нарушении налогоплательщиком валютного законодательства</div-->
				<div>
					<xsl:apply-templates select="sei_att:BlockInfo13">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа sei_att:TaxAuditInfoType -->
	<xsl:template match="sei_att:TaxAuditInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:TaxAuditKind"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:NumDecisionTaxAudit"/>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="sei_att:DateDecisionTaxAudit"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="sei_att:DateBeginTaxAudit"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="sei_att:ResultTaxAudit">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="translate(sei_att:AmountAddCharges, '.', ',')"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="sei_att:AuditedPeriodInfo">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:TaxAuditResultsType -->
	<xsl:template match="sei_att:TaxAuditResults">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:CountDeskTaxAuditYear"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:CountOnSiteTaxAuditYear"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="translate(sei_att:AmountArrears, '.', ',')"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="sei_att:CountProtocolsAdministrative"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="translate(sei_att:AmountPenaltyImposedAdmYear, '.', ',')"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="translate(sei_att:AmountOutstandingPenalty, '.', ',')"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:TaxRiskCriterInfoType -->
	<xsl:template match="sei_att:TaxRiskCriterInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата присвоения критерия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="sei_att:DateAssignCriter"/>
						</xsl:call-template>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата начала действия критерия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="sei_att:DateBeginCriter"/>
						</xsl:call-template>
					</td>
				</tr>
			</table>
			<xsl:if test="sei_att:DateEndCriter">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата окончания действия критерия</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="sei_att:DateEndCriter"/>
							</xsl:call-template>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код критерия налогового риска (10001 – отказ от руководства (установлено налоговым органом); 10002 – отказ от учреждения (участия) (установлено налоговым органом).; 10003 – отказ от руководства (установлено судом); 10004 – отказ от учреждения (участия) (установлено судом); 10051 – отсутствие связи по адресу регистрации (установлено в ходе осмотра); 10052 – отсутствие связи по адресу регистрации (установлено в ходе обследования); 10053 – отсутствие связи по адресу регистрации (установлено в ходе допроса); 10101 – невозможность осуществления руководства (смерть руководителя); 10151 – неисполнение требования о представлении документов (информации); 10501 – массовый адрес регистрации; 10502 – имеется массовый учредитель (участник) – физическое лицо; 10503 – имеется массовый учредитель (участник) – юридическое лицо; 10504 – имеется массовый руководитель – физическое лицо; 10508 – является массовым учредителем (участником) - юридическим лицом; 10551 – недействительный паспорт руководителя; 10552 – недействительный паспорт учредителя (участника); 10601 – дисквалифицированный руководитель; 10651 – частая миграция; 10701 – наличие решения о признании недействительной государственной регистрации создания; 20001 – непредставление бухгалтерской отчетности; 20002 – представление «нулевой» бухгалтерской отчетности; 20051 – непредставление налоговой отчетности; 20052 – представление «нулевой» налоговой отчетности; 20101 – отсутствие основных средств; 20151 – непропорциональный рост дебиторской задолженности в сравнении с выручкой; 20201 – наличие только операций по купле-продаже товаров с низкой рентабельностью; 20501 – отсутствие работников и лиц, привлеченных по договорам гражданско-правового характера; 20551 – отсутствие расчетных счетов; 20552 – отсутствие расчетных счетов в банках по месту нахождения)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="sei_att:CodeCriter"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа sei_att:TaxRiskInfoType -->
	<xsl:template match="sei_att:TaxRiskInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="sei_att:TaxRiskCriterInfo">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="sei_att:AddTaxRiskCriterInfo">
						<xsl:apply-templates select="sei_att:AddTaxRiskCriterInfo">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
			</tr>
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
