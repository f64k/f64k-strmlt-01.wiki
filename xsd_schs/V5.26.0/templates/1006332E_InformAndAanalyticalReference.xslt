<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:iar="urn:customs.ru:Information:CustomsDocuments:InformAndAanalyticalReference:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<xsl:param name="signatures"/>
	<!-- формат данных в signatures
		<root>
			<cert id="4D2B4C8000010003BFAC" owner="Семенов Виталий Александрович" from="2022-12-06T15:59:18" to="2023-12-05T16:09:18" />
			<cert ... />
		</root>
	-->
	<xsl:include href="ElSign.xslt"/>
	
	<!-- Шаблон для типа InformAndAanalyticalReferenceType -->
	<xsl:template match="iar:InformAndAanalyticalReference">
		<xsl:param name="w" select="210"/>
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
										<b>Федеральная таможенная служба</b>
									</font>
								</td>
							</tr>
							<tr>
								<td align="center" style="border-bottom: 1px solid black;">
									<xsl:apply-templates select="iar:GeneralInformation/iar:CustomsOfficeName"/>
								</td>
							</tr>
							<tr>
								<td align="center" style="font-size: 8pt">
									(наименование таможенного органа)
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<br/>
					<table>
						<tbody>
							<tr>
								<td align="center">
									<b>Информационно-аналитическая справка</b><br/>
									<xsl:text>№ </xsl:text>
									<xsl:apply-templates select="iar:GeneralInformation/iar:ReferenceRegNumber"/>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr>
								<td width="30%">
									<xsl:apply-templates select="iar:GeneralInformation/iar:PreparationDocDate" mode="full_date"/>
								</td>
								<td width="40%"></td>
								<td width="30%">
									
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<br/>
					<table>
						<tbody>
							<tr>
								<td>
									<b>Должностными лицами:</b><br/>
								</td>
							</tr>
							<xsl:for-each select="iar:OfficialsMonitoringAndAnalysis">
								<tr>
									<td align="left" style="border-bottom: 1px solid black;">
										<xsl:apply-templates select="."/>
									</td>
								</tr>
							</xsl:for-each>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr>
								<td>
									<b>в отношении</b><br/>
									<xsl:apply-templates select="iar:MonitoringAndAnalysisObject"/>
									
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr>
								<td>
									<b>проведен анализ возможных рисков нарушения международных договоров и актов, составляющих право Евразийского экономического союза в сфере таможенного регулирования, и (или) законодательства Российской Федерации (
										<xsl:apply-templates select="iar:GeneralInformation/iar:IARNumber"/>
									) по следующим направлениям (целям):</b>
									<xsl:apply-templates select="iar:GeneralInformation/iar:AnalyticalWorkDirection"/>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr>
								<td>
									<b>проведен анализ возможных рисков нарушения международных договоров и актов, составляющих право Евразийского экономического союза в сфере таможенного регулирования, и (или) законодательства Российской Федерации (
										<xsl:apply-templates select="iar:GeneralInformation/iar:IARNumber"/>
									) по следующим направлениям (целям): </b>
									<xsl:apply-templates select="iar:GeneralInformation/iar:AnalyticalWorkDirection"/>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr>
								<td>
									<b>по декларациям на товары, другим документам </b>
								</td>
							</tr>
							<xsl:for-each select="iar:MonitoringAndAnalysisGoods/iar:Declaration">
								<tr>
									<td style="border-bottom: 1px solid black;">
										<xsl:apply-templates select="iar:GTDNumber"/>
									</td>
								</tr>
							</xsl:for-each>
							<xsl:for-each select="iar:MonitoringAndAnalysisGoods/iar:AnotherDoc">
								<tr>
									<td style="border-bottom: 1px solid black;">
										<xsl:apply-templates select="."/>
									</td>
								</tr>
							</xsl:for-each>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr>
								<td>
									<b>По товарам:</b>
								</td>
							</tr>
							<xsl:for-each select="iar:MonitoringAndAnalysisGoods/iar:Declaration">
								<tr>
									<td style="border-bottom: 1px solid black;">
										<xsl:apply-templates select="iar:GoodsNumber"/>
										<xsl:text> - </xsl:text>
										<xsl:apply-templates select="iar:GoodsDescription"/>
									</td>
								</tr>
							</xsl:for-each>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr>
								<td>
									<b>Анализируемый период:</b>
									<xsl:text> </xsl:text>
									<xsl:apply-templates select="iar:GeneralInformation/iar:AnalyzedPeriod"/>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr>
								<td>
									<b>Основание проведения аналитической работы (мониторинга и анализа):</b>
									<xsl:text> </xsl:text>
									<xsl:apply-templates select="iar:GeneralInformation/iar:BasisForWorkCode"/>
									<xsl:text> </xsl:text>
									<xsl:apply-templates select="iar:GeneralInformation/iar:AnotherDocNumber"/>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr>
								<td>
									<b>Информационные ресурсы: </b>
									<xsl:for-each select="iar:QuestionsToBeVerified/iar:InformationalResources">
										<xsl:if test="position()!=1">, </xsl:if>
										<xsl:apply-templates select="."/>
									</xsl:for-each>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr>
								<td>
									<b>Информативно-справочная информация: </b>
									<xsl:choose>
										<xsl:when test="not(iar:QuestionsToBeVerified/iar:ReferenceInformation)"> - </xsl:when>
										<xsl:otherwise>
											<xsl:apply-templates select="iar:QuestionsToBeVerified/iar:ReferenceInformation"/>
										</xsl:otherwise>
									</xsl:choose>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr>
								<td>
									<b>В ходе анализа установлено: </b>
									<xsl:apply-templates select="iar:MonitoringAndAnalysisResults/iar:Results/iar:TextResults"/>
								</td>
							</tr>
						</tbody>
					</table>
					<xsl:if test="iar:MonitoringAndAnalysisResults/iar:RequestsSentAndResponsesReceived">
						<br/>
						<table>
							<tbody>
								<tr>
									<td>
										<b><i>Направлены запросы по представлению документов и сведений: </i></b>
									</td>
								</tr>
								<xsl:apply-templates select="iar:MonitoringAndAnalysisResults/iar:RequestsSentAndResponsesReceived"/>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="iar:MonitoringAndAnalysisResults/iar:RequestsSentAndResponsesReceived">
						<br/>
						<table>
							<tbody>
								<tr>
									<td>
										<b><i>По результатам анализа подготовлены: </i></b>
										<i>
											<xsl:for-each select="iar:MonitoringAndAnalysisConclusions/iar:NewRiskProfileNumber">
												<xsl:if test="position()!= 1">, </xsl:if>
												<xsl:apply-templates select="."/>
											</xsl:for-each>
										</i>
									</td>
								</tr>
							</tbody>
						</table>
					</xsl:if>
					<br/>
					<table>
						<tbody>
							<tr>
								<td>
									<b>Суммы таможенных платежей, которые могут быть доначислены по результатам таможенного контроля после выпуска товаров: </b>
									<br/>
									<xsl:apply-templates select="iar:PreliminaryDamage"/>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr>
								<td>
									<b>Выводы и предложения: </b>
								</td>
							</tr>
							<tr>
								<td>
									<b>По результатам анализа </b>
									<xsl:choose>
										<xsl:when test="iar:MonitoringAndAnalysisConclusions[iar:ResumeResults = 0 or translate(substring(iar:ResumeResults, 1, 1), 'f', 'F') = 'F']">не целесообразно</xsl:when>
										<xsl:when test="iar:MonitoringAndAnalysisConclusions[iar:ResumeResults = 1 or translate(substring(iar:ResumeResults, 1, 1), 't', 'T') = 'T']">целесообразно</xsl:when>
									</xsl:choose>
									<b> провести таможенный контроль после выпуска товаров</b>
								</td>
							</tr>
							<tr>
								<td>
									<b>1. По результатам анализа выявлены признаки нарушения таможенного законодательства по следующим товарам:</b>
									<xsl:for-each select="iar:MonitoringAndAnalysisGoods/iar:Declaration[iar:MarkOnExpediency = 1 or translate(substring(iar:MarkOnExpediency, 1, 1), 't', 'T') = 'T']">
										<xsl:if test="position()!=1"><br/></xsl:if>
										<xsl:apply-templates select="iar:GTDNumber"/>
										<xsl:text>, </xsl:text>
										<xsl:apply-templates select="iar:GoodsNumber"/>
										<xsl:text>, </xsl:text>
										<xsl:apply-templates select="iar:GoodsTNVEDCode"/>
										<xsl:text>, </xsl:text>
										<xsl:apply-templates select="iar:GoodsDescription"/>
									</xsl:for-each>
								</td>
							</tr>
							<tr>
								<td>
									<b>2. Предложения по проведению ТКПВТ в форма конроля (мерах, обеспечивающих его проведение):</b>
									<br/>
									<xsl:for-each select="iar:MonitoringAndAnalysisConclusions/iar:MeasuresInformation">
										<xsl:if test="position()!=1">, </xsl:if>
										<xsl:apply-templates select="."/>
									</xsl:for-each>
								</td>
							</tr>
							<tr>
								<td>
									<b>3. Предполагаемые направления проведения ТКПВТ:</b>
									<br/>
									<xsl:for-each select="iar:MonitoringAndAnalysisGoods/iar:Declaration[iar:MarkOnExpediency = 1 or translate(substring(iar:MarkOnExpediency, 1, 1), 't', 'T') = 'T']">
										<xsl:if test="position()!=1"><br/></xsl:if>
										<xsl:apply-templates select="iar:DirectionOfAnalysis"/>
									</xsl:for-each>
								</td>
							</tr>
							<tr>
								<td>
									<b>4. Предложения в части перечня дополнительных документов и сведений, которые требуется запросить у проверяемого лица при проведении таможенного контроля после выпуска товаров:</b>
									<br/>
									<xsl:for-each select="iar:MonitoringAndAnalysisGoods/iar:AnotherDoc">
										<xsl:if test="position() != 1"><br/></xsl:if>
										<xsl:apply-templates select="."/>
									</xsl:for-each>
								</td>
							</tr>
							<tr>
								<td>
									<b>5. Преложения о проведении иных действий, предусмотренных международными договорами и актами, составляющими право Евразийского экономического союза в сфере таможенного регулирования, и законодательством Российской Федерации:</b>
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<b>6. Предложения о необходимости привлечения к проведению таможенного контроля должностных лиц инициирующего подразделения или иных должностных лиц таможенных органов, специалистов (экспертов):</b>
									<br/>
									<xsl:for-each select="iar:InvOtherCustomsAuthoritiesOrExperts">
										<xsl:if test="position()!=1"><br/></xsl:if>
										<xsl:apply-templates select="."/>
									</xsl:for-each>
								</td>
							</tr>
							<tr>
								<td>
									<b>7. Иные предолжения:</b>
									<br/>
									<xsl:apply-templates select="iar:MonitoringAndAnalysisConclusions/iar:ConclusionsAndSuggestions"/>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr>
								<td>
									<b>Приложение: </b>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<br/>
					<table>
						<tbody>
							<tr>
								<td>
									<b>Должностные лица, проводившие аналитическую работу (мониторинг и анализ): </b>
								</td>
							</tr>
						</tbody>
					</table>
					<xsl:apply-templates select="iar:OfficialsMonitoringAndAnalysis" mode="signature"/>
					<br/>
					<br/>
					<table>
						<tbody>
							<tr>
								<td>
									<b>Согласовано: </b>
								</td>
							</tr>
						</tbody>
					</table>
					<xsl:apply-templates select="iar:Agreed" mode="signature"/>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:ITNKZType -->
	<xsl:template match="cat_ru:ITN">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Категория лица. Двухзначный цифровой код категории лица согласно учредительным документам или свидетельству о регистрации в качестве индивидуального предпринимателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:CategoryCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код КАТО. Двухзначный код КАТО в соответствии с классификатором кодов административно-территориальных объектов</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:KATOCode"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:RNN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">РНН. Регистрационный налоговый номер, присваиваемый налоговыми органами Республики Казахстан</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:RNN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:ITNReserv">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Резерв для ИТН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:ITNReserv"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:KGOrganizationFeaturesType -->
	<xsl:template match="cat_ru:KGOrganizationFeatures">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:KGINN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН - идентификационный налоговый номер налогоплательщика, ПИН - персональный идентификационный номер</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="cat_ru:KGINN='ИНН'">
									<xsl:text>идентификационный налоговый номер налогоплательщика</xsl:text>
								</xsl:when>
								<xsl:when test="cat_ru:KGINN='ПИН'">
									<xsl:text>персональный идентификационный номер</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="cat_ru:KGINN"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:KGOKPO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код Общереспубликанского классификатора предприятий и организаций (ОКПО) для юридических лиц и индивидуальных предпринимателей</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:KGOKPO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RAOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RAOrganizationFeatures">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:UNN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Учетный номер налогоплательщика (УНН)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:UNN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:SocialServiceNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номерной знак общественных услуг (НЗОУ)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:SocialServiceNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:SocialServiceCertificate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер справки об отсутствии номерного знака общественных услуг (НЗОУ)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:SocialServiceCertificate"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RBOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RBOrganizationFeatures">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:UNP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Учетный номер плательщика (УНП)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:UNP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:RBIdentificationNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификационный номер физического лица</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:RBIdentificationNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RFOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RFOrganizationFeatures">
		<xsl:if test="cat_ru:OGRN">
			<xsl:text>, ОГРН </xsl:text>
			<xsl:apply-templates select="cat_ru:OGRN"/>
		</xsl:if>
		<xsl:if test="cat_ru:INN">
			<xsl:text>, ИНН </xsl:text>
			<xsl:apply-templates select="cat_ru:INN"/>
		</xsl:if>
		<xsl:if test="cat_ru:KPP">
			<xsl:text>, КПП </xsl:text>
			<xsl:apply-templates select="cat_ru:KPP"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RKOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RKOrganizationFeatures">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:BIN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Бизнес-идентификационный номер (БИН)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:BIN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:IIN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Индивидуальный идентификационный номер (ИИН)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:IIN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:ITN">
				<div class="title marg-top">Идентификационный таможенный номер (ИТН)</div>
				<div>
					<xsl:apply-templates select="cat_ru:ITN">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:PersonSignatureType -->
	<xsl:template match="iar:Agreed">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Фамилия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:PersonSurname"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Имя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:PersonName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:PersonMiddleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PersonMiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PersonPost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Должность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PersonPost"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:IssueDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата подписания</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:IssueDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа iar:TermType -->
	<xsl:template match="iar:AnalyzedPeriod">
		<xsl:apply-templates select="iar:BeginDate" mode="russian_date"/>
		<xsl:text> - </xsl:text>
		<xsl:apply-templates select="iar:EndDate" mode="russian_date"/>
	</xsl:template>
	<!-- Шаблон для типа iar:AnotherDocType -->
	<xsl:template match="iar:AnotherDoc|iar:AnotherDocNumber">

		<xsl:apply-templates select="cat_ru:PrDocumentName"/>
		<xsl:if test="cat_ru:PrDocumentNumber">
		<xsl:text> № </xsl:text>
			<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
		</xsl:if>
		<xsl:if test="cat_ru:PrDocumentDate">
			<xsl:text> от </xsl:text>
			<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа iar:AnotherGoodsType -->
	<xsl:template match="iar:AnotherGoods">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="iar:GoodsTNVEDCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="iar:GoodsDescription">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="iar:AnswersDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		
		<xsl:apply-templates select="cat_ru:PrDocumentName"/>
		<xsl:if test="cat_ru:PrDocumentNumber">
			<xsl:text> № </xsl:text>
			<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
		</xsl:if>
		<xsl:if test="cat_ru:PrDocumentDate">
			<xsl:text> от </xsl:text>
			<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
		</xsl:if>
		
	</xsl:template>
	<!-- Шаблон для типа iar:CustomsMarkType -->
	<xsl:template match="iar:CustomsMark">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="iar:AnalyticalWorkTerm" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="iar:AnalyticalWorkTermMinusRequests" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="iar:ShareOfQuantityDeclarations" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="iar:ShareOfQuantityStatisticalValue" mode="translate_number"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="iar:GTDNumber">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->

			<xsl:apply-templates select="cat_ru:CustomsCode"/>
			<xsl:text>/</xsl:text>
			<xsl:apply-templates select="cat_ru:RegistrationDate" mode="num_date"/>
			<xsl:text>/</xsl:text>
			<xsl:apply-templates select="cat_ru:GTDNumber"/>
						
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа iar:FileType -->
	<xsl:template match="iar:GraphsndAndTables">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="iar:FileName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="iar:FileMimeType"/>
				</td>
				<!--td class="graphMain bordered">
					<xsl:apply-templates select="iar:FileData"/>
				</td-->
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа iar:IARNumberType -->
	<xsl:template match="iar:IARNumber">
		<xsl:apply-templates select="iar:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="iar:Number"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="iar:RegistrationYear"/>
	</xsl:template>
	<!-- Шаблон для типа iar:InformationalResourcesType -->
	<xsl:template match="iar:InformationalResources">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<xsl:apply-templates select="iar:InformationalResourcesCode"/>
			<xsl:text> - </xsl:text>
			<xsl:apply-templates select="iar:InformationalResourcesName"/>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа iar:InvOtherCustomsAuthoritiesOrExpertsType -->
	<xsl:template match="iar:InvOtherCustomsAuthoritiesOrExperts">
		<xsl:apply-templates select="cat_ru:PersonSurname"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="cat_ru:PersonName"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="cat_ru:PersonMiddleName"/>
		<xsl:if test="cat_ru:PersonPost">
			<xsl:text>, </xsl:text>
			<xsl:apply-templates select="cat_ru:PersonPost"/>
		</xsl:if>
		<xsl:if test="iar:CustomsAuthorities">
			<xsl:text>, </xsl:text>
			<xsl:apply-templates select="iar:CustomsAuthorities"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа iar:MeasuresInformationType -->
	<xsl:template match="iar:MeasuresInformation">
		<xsl:apply-templates select="iar:MeasuresCode"/>
		<xsl:text> - </xsl:text>
		<xsl:apply-templates select="iar:MeasuresDescription"/>
	</xsl:template>
	<!-- Шаблон для типа iar:MonitoringAndAnalysisObjectType -->
	<xsl:template match="iar:MonitoringAndAnalysisObject">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
			<xsl:apply-templates select="cat_ru:OrganizationName"/>
			<xsl:if test="not(cat_ru:OrganizationName) and cat_ru:ShortName">
				<xsl:apply-templates select="cat_ru:ShortName"/>
			</xsl:if>
			<xsl:if test="cat_ru:RFOrganizationFeatures">
				<xsl:apply-templates select="cat_ru:RFOrganizationFeatures">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</xsl:if>
			<xsl:text>; </xsl:text>
			<xsl:if test="iar:PlaceOfStateRegistration">
				<xsl:text>адрес регистрации: </xsl:text>
				<xsl:apply-templates select="iar:PlaceOfStateRegistration" mode="address"/>
			</xsl:if>
			<xsl:if test="iar:PlaceOfActualActivity">
				<xsl:text>, фактический адрес:</xsl:text>
				<xsl:apply-templates select="iar:PlaceOfActualActivity" mode="address"/>
			</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа iar:NewRiskProfileType -->
	<xsl:template match="iar:NewRiskProfileNumber">
		<xsl:choose>
			<xsl:when test="iar:RiskProfileSign = 0">проект профиля риска </xsl:when>
			<xsl:when test="iar:RiskProfileSign = 1">профиль риска </xsl:when>
		</xsl:choose>
		<xsl:text> № </xsl:text>
		<xsl:apply-templates select="iar:RiskProfileKind"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="iar:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="iar:RegistryDate" mode="num_date"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="iar:SequenceNumber"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="iar:RiskProfileNumberVersion"/>
		<xsl:if test="iar:TechnologicalOperationCode">
			<xsl:text> (технологическая операция </xsl:text>
			<xsl:apply-templates select="iar:TechnologicalOperationCode"/>
			<xsl:text>)</xsl:text>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа iar:OfficialsMonitoringAndAnalysisType -->
	<xsl:template match="iar:OfficialsMonitoringAndAnalysis">

		<xsl:apply-templates select="cat_ru:PersonSurname"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="cat_ru:PersonName"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="cat_ru:PersonMiddleName"/>
		<xsl:if test="cat_ru:PersonPost">
			<xsl:text>, </xsl:text>
			<xsl:apply-templates select="cat_ru:PersonPost"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="*" mode="signature">
		<table>
			<tbody>
				<tr align="center" valign="bottom">
					<td width="30%" style="border-bottom: 1px solid black;">
						<xsl:apply-templates select="*[local-name() = 'PersonPost']"/>
					</td>
					<td width="20%" style="border-bottom: 1px solid black;">
						<xsl:if test="$signatures">
							<xsl:variable name="FIO">
								<xsl:for-each select="*[local-name() = 'PersonSurname' or local-name() = 'PersonName' or local-name() = 'PersonMiddleName']">
									<xsl:if test="position() != 1"><xsl:text> </xsl:text></xsl:if>
									<xsl:value-of select="."/>
								</xsl:for-each>
							</xsl:variable>
							<xsl:apply-templates select="$signatures/cert[contains(@owner, $FIO)]" mode="Signature"/>
						</xsl:if>
					</td>
					<td width="50%" style="border-bottom: 1px solid black;">
						<xsl:apply-templates select="*[local-name() = 'PersonSurname']"/>
						<xsl:text> </xsl:text>
						<xsl:apply-templates select="*[local-name() = 'PersonName']"/>
						<xsl:text> </xsl:text>
						<xsl:apply-templates select="*[local-name() = 'PersonMiddleName']"/>
					</td>
				</tr>
				<tr align="center" valign="top">
					<td style="font-size:8pt;">(должность)</td>
					<td style="font-size:8pt;">(подпись)</td>
					<td style="font-size:8pt;">(Ф.И.О.)</td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:CountryDetailsType -->
	<xsl:template match="iar:OriginCountryCode">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->

			<xsl:apply-templates select="RUScat_ru:CountryCode"/>
			<xsl:text> </xsl:text>
			<xsl:apply-templates select="RUScat_ru:CountryName"/>

		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа iar:TermType -->
	<xsl:template match="iar:PeriodOfWork">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата начала периода</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="iar:BeginDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата окончания периода</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="iar:EndDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:RUAddressType -->
	<xsl:template match="*" mode="address">
		<xsl:choose>
			<xsl:when test="*[local-name() = 'AddressText']">
				<xsl:apply-templates select="RUScat_ru:AddressText"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:for-each select="*[local-name() != 'AddressText' and local-name() != 'AddressKindCode']">
					<xsl:if test="position() != 1">, </xsl:if>
					<xsl:apply-templates select="."/>
				</xsl:for-each>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<!-- Шаблон для типа iar:PreliminaryDamageType -->
	<xsl:template match="iar:PreliminaryDamage">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
			<xsl:if test="iar:PossibleAdditionalCustomsDuties">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Таможенная пошлина</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="iar:PossibleAdditionalCustomsDuties" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="iar:PossibleAdditionalNDS">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">НДС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="iar:PossibleAdditionalNDS" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="iar:PossibleAdditionalAnotherPayments">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Иные платежи</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="iar:PossibleAdditionalAnotherPayments" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="iar:TotalPreliminaryDamage">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Итоговая сумма предварительного ущерба</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="iar:TotalPreliminaryDamage" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="iar:PossiblePenalties">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Сумма возможных штрафных санкций</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="iar:PossiblePenalties" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="iar:Note">
				<b>Информация о возможности взыскания указанных сумм: </b>
				<table>
					<tr>
						<td class="graphMain value">
							<xsl:apply-templates select="iar:Note"/>
						</td>
					</tr>
				</table>
			</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа iar:ReferenceRegNumberType -->
	<xsl:template match="iar:ReferenceRegNumber">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:apply-templates select="iar:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="iar:CustomsSubdivisionCode"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="iar:RegistrationDate" mode="num_date"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="iar:DocNumber"/>
	</xsl:template>
	<!-- Шаблон для типа iar:RequestsInvitedToSendType -->
	<xsl:template match="iar:RequestsInvitedToSend">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="iar:Destination"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="iar:EssenceOfQuestions"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа iar:RequestsSentAndResponsesReceivedType -->
	<xsl:template match="iar:RequestsSentAndResponsesReceived">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td>
					<b><i>- в адрес </i></b>
					<xsl:choose>
						<xsl:when test="iar:SendingMethod='1'">
							<xsl:text>СМЭВ</xsl:text>
						</xsl:when>
						<xsl:when test="iar:SendingMethod='2'">
							<xsl:text>почта</xsl:text>
						</xsl:when>
						<xsl:when test="iar:SendingMethod='3'">
							<xsl:text>электронная почта</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="iar:SendingMethod"/>
						</xsl:otherwise>
					</xsl:choose>
					<xsl:text>, срок: </xsl:text>
					<xsl:apply-templates select="iar:Deadline" mode="russian_date"/>
					<xsl:text>, содержание: </xsl:text>
					<xsl:apply-templates select="iar:ContentOfQuestions"/>
				</td>
			</tr>
			<tr>
				<td>
					<b><i>Анализ полученной информации по запросу в соответствии с письмом:</i></b>
					<xsl:choose>
						<xsl:when test="iar:ReceivingMethod='1'">
							<xsl:text>СМЭВ</xsl:text>
						</xsl:when>
						<xsl:when test="iar:ReceivingMethod='2'">
							<xsl:text>почта</xsl:text>
						</xsl:when>
						<xsl:when test="iar:ReceivingMethod='3'">
							<xsl:text>электронная почта</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="iar:ReceivingMethod"/>
						</xsl:otherwise>
					</xsl:choose>
					<xsl:text>, </xsl:text>
					<xsl:apply-templates select="iar:AnswersDetails"/>
					<xsl:text>, содержание: </xsl:text>
					<xsl:apply-templates select="iar:ContentOfAnswers"/>
					<xsl:text>, сведения о результатах рассмотрения ответов</xsl:text>
					<xsl:apply-templates select="iar:ResultsOfConsideration"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа iar:ResultsType -->
	<xsl:template match="iar:Results">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Описательная часть
анализа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="iar:TextResults"/>
					</td>
				</tr>
			</table>
			<xsl:if test="iar:GraphsndAndTables">
				<div class="title marg-top">Результаты в виде графиков, таблиц</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Название файла</td>
							<td class="graphMain bordered">Расширение файла (image/jpeg или image/pjpeg).</td>
							<!--td class="graphMain bordered">Данные файлов-вложений в кодировке BASE64</td-->
						</tr>
						<xsl:for-each select="iar:GraphsndAndTables">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа iar:RiskProfileType -->
	<xsl:template match="iar:RiskProfileNumber">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="iar:RiskProfileKind"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="iar:CustomsCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="iar:RegistryDate" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="iar:SequenceNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="iar:RiskProfileNumberVersion"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<xsl:template match="iar:RiskProfileNumber" mode="intable">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->

		<xsl:apply-templates select="iar:RiskProfileKind"/>
		<xsl:text> - </xsl:text>
		<xsl:apply-templates select="iar:CustomsCode"/>
		<xsl:text> - </xsl:text>
		<xsl:apply-templates select="iar:RegistryDate" mode="russian_date"/>
		<xsl:text> - </xsl:text>
		<xsl:apply-templates select="iar:SequenceNumber"/>
		<xsl:text> - </xsl:text>
		<xsl:apply-templates select="iar:RiskProfileNumberVersion"/>
		
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="iar:SuperiorCustomsOrderNumber">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:PrDocumentName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа iar:TaskPlanNumberType -->
	<xsl:template match="iar:TaskPlanNumber">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер квартала выгрузки проектов планов-заданий в КПС «Постконтроль»</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="iar:QuarterNumber" mode="translate_number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Год выгрузки проектов планов-заданий в КПС «Постконтроль» </td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="iar:Year"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ИНН лица, предлагаемого для включения в план проверочных мероприятий на следующий календарный год</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="iar:INN"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">КПП лица, предлагаемого для включения в план проверочных мероприятий на следующий календарный год</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="iar:KPP"/>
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
	<xsl:template name="full_date">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:text>"</xsl:text>
				<xsl:value-of select="substring($dateIn,9,2)"/>
				<xsl:text>" </xsl:text>
				<xsl:variable name="month" select="substring($dateIn,6,2)"/>
				<span style="display:inline-block; width:30mm; text-align: center;">
				<xsl:choose>
					<xsl:when test="$month = '01'">января</xsl:when>
					<xsl:when test="$month = '02'">февраля</xsl:when>
					<xsl:when test="$month = '03'">марта</xsl:when>
					<xsl:when test="$month = '04'">апреля</xsl:when>
					<xsl:when test="$month = '05'">мая</xsl:when>
					<xsl:when test="$month = '06'">июня</xsl:when>
					<xsl:when test="$month = '07'">июля</xsl:when>
					<xsl:when test="$month = '08'">августа</xsl:when>
					<xsl:when test="$month = '09'">сентября</xsl:when>
					<xsl:when test="$month = '10'">октября</xsl:when>
					<xsl:when test="$month = '11'">ноября</xsl:when>
					<xsl:when test="$month = '12'">декабря</xsl:when>
				</xsl:choose>
				</span>
				<xsl:text> </xsl:text>
				<xsl:value-of select="substring($dateIn,1,4)"/>
				<xsl:text> г.</xsl:text>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="//*[local-name()='InformAndAanalyticalReference']//*" priority="-1">
		<xsl:variable name="xpath">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="current()"/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath}">
			<xsl:apply-templates/>
		</element>
	</xsl:template>
	<xsl:template name="get_xpath">
		<xsl:param name="node" select="."/>
		<xsl:variable name="xpath">
			<xsl:for-each select="$node/ancestor-or-self::*">
				<xsl:variable name="name">
					<xsl:value-of select="name()"/>
				</xsl:variable>
				<xsl:variable name="pos">
					<xsl:value-of select="count(node()/parent::*/preceding-sibling::*[name()=$name])"/>
				</xsl:variable>
				<xsl:choose>
					<xsl:when test="position()=last()">
						<xsl:value-of select="concat($name,'[',$pos,']')"/>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="concat($name,'[',$pos,']','/')"/>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:for-each>
		</xsl:variable>
		<xsl:value-of select="$xpath"/>
	</xsl:template>
	<xsl:template match="*" mode="date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="russian_date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="num_date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="num_date">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="full_date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="full_date">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="translate_number">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:value-of select="translate(.,'.', ',')"/>
		</element>
	</xsl:template>
</xsl:stylesheet>
