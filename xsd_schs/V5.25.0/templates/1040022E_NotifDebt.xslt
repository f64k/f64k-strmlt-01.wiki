<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:ndbt="urn:customs.ru:Information:SQDocuments:NotifDebt:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<!-- Шаблон для типа NotifDebtType -->
	<xsl:template match="ndbt:NotifDebt">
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
				  width: 267mm;
				  /*max-width:267mm;*/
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
				<div class="page">
					<table width="100%">
						<tbody>
							<tr>
								<td colspan="2" align="center" class="title">
									<font size="4">
										<b>Сведения о задолженности по уплате таможенных и иных платежей</b>
									</font>
								</td>
							</tr>
							<xsl:if test="ndbt:InfoDate">
								<tr>
									<td class="annot graphMain" style="width:50%">Дата формирования сведений</td>
									<td class="value graphMain" style="width:50%">
										<xsl:call-template name="russian_date">
											<xsl:with-param name="dateIn" select="ndbt:InfoDate"/>
										</xsl:call-template>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="ndbt:InfoTime">
								<tr>
									<td class="annot graphMain" style="width:50%">Время формирования сведений</td>
									<td class="value graphMain" style="width:50%">
										<xsl:value-of select="substring(ndbt:InfoTime, 1,8)"/>
									</td>
								</tr>
							</xsl:if>
							<tr>
								<td class="annot graphMain" style="width:50%">Тип сведений о задолженности</td>
								<td class="value graphMain" style="width:50%">
									<xsl:choose>
										<xsl:when test="ndbt:DebtInfoType='0'">
											<xsl:text>изменение состояния задолженностей за период</xsl:text>
										</xsl:when>
										<xsl:when test="ndbt:DebtInfoType='1'">
											<xsl:text>полные сведения о дебиторской задолженности участника ВЭД</xsl:text>
										</xsl:when>
										<xsl:when test="ndbt:DebtInfoType='2'">
											<xsl:text>изменение состояния задолженностей за период для участника ВЭД</xsl:text>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="ndbt:DebtInfoType"/>
										</xsl:otherwise>
									</xsl:choose>
								</td>
							</tr>
							<xsl:if test="ndbt:DebtPeriodBegin">
								<tr>
									<td class="annot graphMain" style="width:50%">Начальная дата отчета по задолженностям</td>
									<td class="value graphMain" style="width:50%">
										<xsl:call-template name="russian_date">
											<xsl:with-param name="dateIn" select="ndbt:DebtPeriodBegin"/>
										</xsl:call-template>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="ndbt:DebtPeriodEnd">
								<tr>
									<td class="annot graphMain" style="width:50%">Конечная дата отчета по задолженностям</td>
									<td class="value graphMain" style="width:50%">
										<xsl:call-template name="russian_date">
											<xsl:with-param name="dateIn" select="ndbt:DebtPeriodEnd"/>
										</xsl:call-template>
									</td>
								</tr>
							</xsl:if>
							<tr>
								<td colspan="2">
									<xsl:for-each select="ndbt:DebtInfo">
										<table class="annot graphMain" width="100%">
											<tbody>
												<tr>
													<td colspan="2">
														<br/>
														<br/>
													</td>
												</tr>
												<tr bgcolor="#e3e3e3">
													<td width="width:50%" class="title marg-top">
														<xsl:text>Сведения о задолженностях</xsl:text>
													</td>
													<td width="width:50%" class="title marg-top">
														<xsl:if test="ndbt:DebtPassport">Номер паспорта задолженности: <xsl:value-of select="ndbt:DebtPassport"/>
														</xsl:if>
													</td>
												</tr>
												<xsl:if test="ndbt:CustomsOffice">
													<tr>
														<td class="annot graphMain" style="width:50%">Код и наименование таможенного органа</td>
														<td class="value graphMain" style="width:50%">
															<xsl:apply-templates mode="CustomsOffice" select="ndbt:CustomsOffice"/>
														</td>
													</tr>
												</xsl:if>
												<xsl:if test="ndbt:DebtDocument">
													<tr>
														<td class="annot graphMain" style="width:50%">Документ-основание</td>
														<td class="value graphMain" style="width:50%">
															<xsl:apply-templates mode="docBase" select="ndbt:DebtDocument"/>
														</td>
													</tr>
												</xsl:if>
												<xsl:if test="ndbt:Organization">
													<tr>
														<td class="annot graphMain" style="width:50%">Сведения об участнике ВЭД</td>
														<td class="value graphMain" style="width:50%">
															<xsl:apply-templates mode="organization" select="ndbt:Organization"/>
														</td>
													</tr>
												</xsl:if>
												<xsl:if test="ndbt:DebtReason">
													<tr>
														<td class="annot graphMain" style="width:50%">Причина возникновения задолженности</td>
														<td class="value graphMain" style="width:50%">
															<xsl:value-of select="ndbt:DebtReason"/>
														</td>
													</tr>
												</xsl:if>
												<xsl:if test="ndbt:DebtBase">
													<tr>
														<td class="annot graphMain" style="width:50%">Основание для проведения таможенного контроля</td>
														<td class="value graphMain" style="width:50%">
															<xsl:value-of select="ndbt:DebtBase"/>
														</td>
													</tr>
												</xsl:if>
												<xsl:if test="ndbt:DebtState">
													<tr>
														<td class="annot graphMain" style="width:50%">Текущее состояние задолженности</td>
														<td class="value graphMain" style="width:50%">
															<xsl:value-of select="ndbt:DebtState"/>
														</td>
													</tr>
												</xsl:if>
												<xsl:if test="ndbt:DebtTotalAmount">
													<tr>
														<td class="annot graphMain" style="width:50%">Общая текущая сумма задолженности</td>
														<td class="value graphMain" style="width:50%">
															<xsl:value-of select="translate(ndbt:DebtTotalAmount, '.', ',')"/>
														</td>
													</tr>
												</xsl:if>
												<xsl:if test="ndbt:DebtDutyType">
													<tr>
														<td class="annot graphMain" style="width:50%">Тип обязательства по уплате задолженности</td>
														<td class="value graphMain" style="width:50%">
															<xsl:choose>
																<xsl:when test="ndbt:DebtDutyType=0">основной должник</xsl:when>
																<xsl:when test="ndbt:DebtDutyType=1">солидарная ответственность</xsl:when>
															</xsl:choose>
														</td>
													</tr>
												</xsl:if>
												<xsl:if test="ndbt:PaymentTerm">
													<tr>
														<td class="annot graphMain" style="width:50%">Срок уплаты</td>
														<td class="value graphMain" style="width:50%">
															<xsl:call-template name="russian_date">
																<xsl:with-param name="dateIn" select="ndbt:PaymentTerm"/>
															</xsl:call-template>
														</td>
													</tr>
												</xsl:if>
												<xsl:if test="ndbt:DebtPeriodBegin">
													<tr>
														<td class="annot graphMain" style="width:50%">Начальная дата отчета по задолженностям</td>
														<td class="value graphMain" style="width:50%">
															<xsl:call-template name="russian_date">
																<xsl:with-param name="dateIn" select="ndbt:DebtPeriodBegin"/>
															</xsl:call-template>
														</td>
													</tr>
												</xsl:if>
												<xsl:if test="ndbt:DebtPeriodEnd">
													<tr>
														<td class="annot graphMain" style="width:50%">Конечная дата отчета по задолженностям</td>
														<td class="value graphMain" style="width:50%">
															<xsl:call-template name="russian_date">
																<xsl:with-param name="dateIn" select="ndbt:DebtPeriodEnd"/>
															</xsl:call-template>
														</td>
													</tr>
												</xsl:if>
												<xsl:if test="ndbt:DebtSumDetailes">
													<tr>
														<td colspan="2">
															<br/>
														</td>
													</tr>
													<tr>
														<td colspan="2">
															<div class="title marg-top">Информация о суммах задолженности в разрезе видов таможенных платежей</div>
														</td>
													</tr>
													<tr>
														<td colspan="2">
															<table class="annot graphMain" width="100%">
																<tbody>
																	<tr align="center" class="title">
																		<td width="20%" class="bordered">Код вида платежа</td>
																		<td width="20%" class="bordered">Тип платежа/начисления</td>
																		<td width="25%" class="bordered">КБК</td>
																		<td width="20%" class="bordered">Сумма платежа</td>
																		<td width="15%" class="bordered">Валюта платежа</td>
																	</tr>
																	<xsl:for-each select="ndbt:DebtSumDetailes">
																		<xsl:apply-templates select="." mode="PaymentDetails"/>
																	</xsl:for-each>
																</tbody>
															</table>
														</td>
													</tr>
												</xsl:if>
												<xsl:if test="ndbt:DebtMeasureInfo">
													<tr>
														<td colspan="2">
															<br/>
														</td>
													</tr>
													<tr>
														<td colspan="2">
															<div class="title marg-top">Меры по взысканию задолженности</div>
														</td>
													</tr>
													<tr>
														<td colspan="2">
															<table class="annot graphMain" width="100%">
																<tbody>
																	<tr>
																		<td width="10%"/>
																		<td width="12%"/>
																		<td width="10%"/>
																		<td width="8%"/>
																		<td width="7%"/>
																		<td width="15%"/>
																		<td width="14%"/>
																		<td width="6%"/>
																		<td width="9%"/>
																		<td width="9%"/>
																	</tr>
																	<tr align="center" class="title">
																		<td rowspan="2" class="bordered">Наименование меры</td>
																		<td rowspan="2" class="bordered">Плательщик</td>
																		<td rowspan="2" class="bordered">Документ меры по взысканию задолженности</td>
																		<td colspan="5" class="bordered">Информация о сумме принудительного взыскания задолженности</td>
																		<td rowspan="2" class="bordered">Предельный срок исполнения </td>
																		<td rowspan="2" class="bordered">Дата модификации записи</td>
																	</tr>
																	<tr align="center" class="title">
																		<td class="bordered">Код вида платежа</td>
																		<td class="bordered">Тип платежа/начисления</td>
																		<td class="bordered">КБК</td>
																		<td class="bordered">Сумма платежа</td>
																		<td class="bordered">Валюта платежа</td>
																	</tr>
																	<xsl:for-each select="ndbt:DebtMeasureInfo">
																		<xsl:apply-templates select="." mode="DebtMeasureInfo"/>
																	</xsl:for-each>
																</tbody>
															</table>
														</td>
													</tr>
												</xsl:if>
												<xsl:if test="ndbt:FinTransactionsDetailes">
													<tr>
														<td colspan="2">
															<br/>
														</td>
													</tr>
													<tr>
														<td colspan="2">
															<div class="title marg-top">Финансовые операции по задолженности</div>
														</td>
													</tr>
													<tr>
														<td colspan="2">
															<table width="100%" class="annot graphMain">
																<tbody>
																	<tr align="center" class="title">
																		<td rowspan="2" class="bordered">Вид финансово-расчетной операции</td>
																		<td rowspan="2" class="bordered">Дата финансово-расчетной операции</td>
																		<td colspan="5" class="bordered">Информация о сумме принудительного взыскания задолженности</td>
																		<td rowspan="2" class="bordered">Документ по финансово-расчетной операции</td>
																		<td rowspan="2" class="bordered">Дата модификации записи</td>
																	</tr>
																	<tr align="center" class="title">
																		<td class="bordered">Код вида платежа</td>
																		<td class="bordered">Тип платежа/начисления</td>
																		<td class="bordered">КБК</td>
																		<td class="bordered">Сумма платежа</td>
																		<td class="bordered">Валюта платежа</td>
																	</tr>
																	<xsl:for-each select="ndbt:FinTransactionsDetailes/ndbt:TransactionSum">
																		<xsl:apply-templates select="." mode="FinTransactionsDetailes"/>
																	</xsl:for-each>
																</tbody>
															</table>
														</td>
													</tr>
												</xsl:if>
											</tbody>
										</table>
									</xsl:for-each>
								</td>
							</tr>
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	<xsl:template mode="DebtMeasureInfo" match="*">
		<tr>
			<td class="graphMain bordered">
				<xsl:value-of select="ndbt:MeasureType"/>
			</td>
			<td class="graphMain bordered">
				<xsl:if test="ndbt:Payer">
					<xsl:apply-templates mode="organization" select="ndbt:Payer"/>
				</xsl:if>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates mode="docBase" select="ndbt:MeasureDocument"/>
			</td>
			<td align="center" class="graphMain bordered">
				<xsl:value-of select="ndbt:MeasureSumDetailes/ndbt:PaymentModeCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:choose>
					<xsl:when test="ndbt:MeasureSumDetailes/ndbt:PaymentType='1'">
						<xsl:text>основная сумма</xsl:text>
					</xsl:when>
					<xsl:when test="ndbt:MeasureSumDetailes/ndbt:PaymentType='0'">
						<xsl:text>пени</xsl:text>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="ndbt:MeasureSumDetailes/ndbt:PaymentType"/>
					</xsl:otherwise>
				</xsl:choose>
			</td>
			<td align="center" class="graphMain bordered">
				<xsl:value-of select="translate(ndbt:MeasureSumDetailes/ndbt:PaymentKBK, '.', ',')"/>
			</td>
			<td align="right" class="graphMain bordered">
				<xsl:value-of select="translate(ndbt:MeasureSumDetailes/ndbt:PaymentAmount, '.', ',')"/>
			</td>
			<td align="center" class="graphMain bordered">
				<xsl:value-of select="ndbt:MeasureSumDetailes/ndbt:PaymentCurrencyCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:call-template name="russian_date">
					<xsl:with-param name="dateIn" select="ndbt:MeasureTerm"/>
				</xsl:call-template>
			</td>
			<td class="graphMain bordered">
				<xsl:call-template name="russian_date">
					<xsl:with-param name="dateIn" select="ndbt:ModificationDate"/>
				</xsl:call-template>
			</td>
		</tr>
	</xsl:template>
	<xsl:template mode="PaymentDetails" match="*">
		<tr>
			<td align="center" class="graphMain bordered">
				<xsl:value-of select="ndbt:PaymentModeCode"/>
			</td>
			<td align="center" class="graphMain bordered">
				<xsl:choose>
					<xsl:when test="ndbt:PaymentType='1'">
						<xsl:text>основная сумма</xsl:text>
					</xsl:when>
					<xsl:when test="ndbt:PaymentType='0'">
						<xsl:text>пени</xsl:text>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="ndbt:PaymentType"/>
					</xsl:otherwise>
				</xsl:choose>
			</td>
			<td align="center" class="graphMain bordered">
				<xsl:value-of select="translate(ndbt:PaymentKBK, '.', ',')"/>
			</td>
			<td align="right" class="graphMain bordered">
				<xsl:value-of select="translate(ndbt:PaymentAmount, '.', ',')"/>
			</td>
			<td align="center" class="graphMain bordered">
				<xsl:value-of select="ndbt:PaymentCurrencyCode"/>
			</td>
		</tr>
	</xsl:template>
	<xsl:template mode="FinTransactionsDetailes" match="*">
		<tr>
			<td class="graphMain bordered">
				<xsl:value-of select="../ndbt:TransactionType"/>
			</td>
			<td class="graphMain bordered">
				<xsl:call-template name="russian_date">
					<xsl:with-param name="dateIn" select="../ndbt:TransactionDate"/>
				</xsl:call-template>
			</td>
			<td align="center" class="graphMain bordered">
				<xsl:value-of select="ndbt:PaymentModeCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:choose>
					<xsl:when test="ndbt:PaymentType='1'">
						<xsl:text>основная сумма</xsl:text>
					</xsl:when>
					<xsl:when test="ndbt:PaymentType='0'">
						<xsl:text>пени</xsl:text>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="ndbt:PaymentType"/>
					</xsl:otherwise>
				</xsl:choose>
			</td>
			<td align="center" class="graphMain bordered">
				<xsl:value-of select="translate(ndbt:PaymentKBK, '.', ',')"/>
			</td>
			<td align="right" class="graphMain bordered">
				<xsl:value-of select="translate(ndbt:PaymentAmount, '.', ',')"/>
			</td>
			<td align="center" class="graphMain bordered">
				<xsl:value-of select="ndbt:PaymentCurrencyCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:if test="../ndbt:TransactionDocument">
					<xsl:apply-templates mode="docBase" select="../ndbt:TransactionDocument"/>
				</xsl:if>
			</td>
			<td class="graphMain bordered">
				<xsl:call-template name="russian_date">
					<xsl:with-param name="dateIn" select="../ndbt:ModificationDate"/>
				</xsl:call-template>
			</td>
		</tr>
	</xsl:template>
	<xsl:template mode="organization" match="*">
		<xsl:if test="cat_ru:OrganizationName">
			<xsl:value-of select="cat_ru:OrganizationName"/>
		</xsl:if>
		<xsl:if test="cat_ru:ShortName">
			<xsl:if test="string-length(cat_ru:OrganizationName) &gt; 0"> (</xsl:if>
			<xsl:value-of select="cat_ru:ShortName"/>
			<xsl:if test="string-length(cat_ru:OrganizationName) &gt; 0">)</xsl:if>
		</xsl:if>
		<xsl:if test="cat_ru:RFOrganizationFeatures or cat_ru:RKOrganizationFeatures or cat_ru:RBOrganizationFeatures or cat_ru:RAOrganizationFeatures or cat_ru:KGOrganizationFeatures and (cat_ru:OrganizationName or cat_ru:ShortName)">&#032;<xsl:apply-templates select="cat_ru:RFOrganizationFeatures"/>
			<xsl:apply-templates select="cat_ru:RKOrganizationFeatures"/>
			<xsl:apply-templates select="cat_ru:RBOrganizationFeatures"/>
			<xsl:apply-templates select="cat_ru:RAOrganizationFeatures"/>
			<xsl:apply-templates select="cat_ru:KGOrganizationFeatures"/>
		</xsl:if>
		<xsl:if test="cat_ru:OKPOID">,&#032;ОКПО:&#032;<xsl:value-of select="cat_ru:OKPOID"/>
		</xsl:if>
		<xsl:if test="cat_ru:Address">,&#032;Адрес:&#032;<xsl:for-each select="cat_ru:Address">
				<xsl:for-each select="*">
					<xsl:value-of select="."/>
					<xsl:if test="position()!=last()">
						<xsl:text>, </xsl:text>
					</xsl:if>
				</xsl:for-each>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="cat_ru:OKATOCode">,&#032;ОКАТО:&#032;<xsl:value-of select="cat_ru:OKATOCode"/>
		</xsl:if>
		<xsl:if test="cat_ru:Contact">,&#032;<xsl:for-each select="cat_ru:Contact">
				<xsl:call-template name="Contact"/>
			</xsl:for-each>
		</xsl:if>
	</xsl:template>
	<xsl:template match="cat_ru:RFOrganizationFeatures">
		<xsl:if test="string-length(cat_ru:INN) &gt; 0 or string-length(cat_ru:KPP) &gt; 0">
			<span class="normal">,&#032;</span>
			<span class="italic">
				<xsl:if test="string-length(cat_ru:INN) &gt; 0">
					<span class="italic">ИНН</span>
				</xsl:if>
				<xsl:if test="string-length(cat_ru:INN) &gt; 0 and string-length(cat_ru:KPP) &gt; 0">
					<span class="normal">/</span>
				</xsl:if>
				<xsl:if test="string-length(cat_ru:KPP) &gt; 0">
					<span class="italic">КПП</span>
				</xsl:if>
				<span class="normal">:&#032;</span>
			</span>
		</xsl:if>
		<xsl:if test="cat_ru:INN">
			<xsl:value-of select="cat_ru:INN"/>
		</xsl:if>
		<xsl:if test="cat_ru:KPP">
			<xsl:if test="string-length(cat_ru:INN) &gt; 0">
				<span class="normal">&#032;/&#032;</span>
			</xsl:if>
			<xsl:value-of select="cat_ru:KPP"/>
		</xsl:if>
		<xsl:if test="cat_ru:OGRN">
			<span class="normal">,&#032;</span>
			<span class="italic">ОГРН</span>
			<span class="normal">:&#032;</span>
			<xsl:value-of select="cat_ru:OGRN"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="cat_ru:RKOrganizationFeatures">
		<xsl:if test="cat_ru:BIN">
			<span class="normal">,&#032;</span>
			<span class="italic">БИН</span>
			<span class="normal">:&#032;</span>
			<xsl:value-of select="cat_ru:BIN"/>
		</xsl:if>
		<xsl:if test="cat_ru:IIN">
			<xsl:if test="string-length(cat_ru:BIN) &gt; 0">
				<span class="normal">&#032;/&#032;</span>
			</xsl:if>
			<xsl:if test="string-length(cat_ru:BIN) = 0">
				<span class="normal">,&#032;</span>
			</xsl:if>
			<span class="italic">ИИН</span>
			<span class="normal">:&#032;</span>
			<xsl:value-of select="cat_ru:IIN"/>
		</xsl:if>
		<xsl:if test="cat_ru:ITN">
			<span class="normal">,&#032;</span>
			<span class="italic">ИТН</span>
			<span class="normal">:&#032;</span>
			<xsl:value-of select="cat_ru:CategoryCode"/>
			<span class="normal">&#032;/&#032;</span>
			<xsl:value-of select="cat_ru:KATOCode"/>
			<xsl:if test="cat_ru:RNN">
				<span class="normal">&#032;/&#032;</span>
				<xsl:value-of select="cat_ru:RNN"/>
			</xsl:if>
			<xsl:if test="cat_ru:ITNReserv">
				<span class="normal">&#032;/&#032;</span>
				<xsl:value-of select="cat_ru:ITNReserv"/>
			</xsl:if>
		</xsl:if>
	</xsl:template>
	<xsl:template match="cat_ru:RBOrganizationFeatures">
		<xsl:if test="cat_ru:UNP">
			<span class="normal">,&#032;</span>
			<span class="italic">УНП</span>
			<span class="normal">:&#032;</span>
			<xsl:value-of select="cat_ru:UNP"/>
		</xsl:if>
		<xsl:if test="cat_ru:RBIdentificationNumber">
			<span class="normal">,&#032;</span>
			<span class="italic">ИНФЛ</span>
			<span class="normal">:&#032;</span>
			<xsl:value-of select="cat_ru:RBIdentificationNumber"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="cat_ru:RAOrganizationFeatures">
		<xsl:if test="cat_ru:UNN">
			<span class="normal">,&#032;</span>
			<span class="italic">УНН</span>
			<span class="normal">:&#032;</span>
			<xsl:value-of select="cat_ru:UNN"/>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceNumber">
			<span class="normal">,&#032;</span>
			<span class="italic">НЗОУ</span>
			<span class="normal">:&#032;</span>
			<xsl:value-of select="cat_ru:SocialServiceNumber"/>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceCertificate">
			<span class="normal">,&#032;</span>
			<span class="italic">N справки об отсутв. НЗОУ</span>
			<span class="normal">:&#032;</span>
			<xsl:value-of select="cat_ru:SocialServiceCertificate"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="cat_ru:KGOrganizationFeatures">
		<xsl:if test="cat_ru:KGINN">
			<span class="italic">, ИНН(ПИН)</span>
			<span class="normal">:&#032;</span>
			<xsl:value-of select="cat_ru:KGINN"/>
		</xsl:if>
		<xsl:if test="cat_ru:KGOKPO">
			<span class="italic">, ОКПО</span>
			<span class="normal">:&#032;</span>
			<xsl:value-of select="cat_ru:KGOKPO"/>
		</xsl:if>
	</xsl:template>
	<xsl:template name="Contact" match="*">
		<xsl:if test="cat_ru:Phone"> Тел: <xsl:for-each select="cat_ru:Phone">
				<xsl:value-of select="."/>,&#032;</xsl:for-each>
		</xsl:if>
		<xsl:if test="cat_ru:Fax">Факс: <xsl:value-of select="cat_ru:Fax"/>,&#032;</xsl:if>
		<xsl:if test="cat_ru:Telex">Телекс: <xsl:value-of select="cat_ru:Telex"/>,&#032;</xsl:if>
		<xsl:if test="cat_ru:E_mail">Email: <xsl:for-each select="cat_ru:E_mail">
				<xsl:value-of select="."/>
				<xsl:if test="position()!=last()">,&#032;</xsl:if>
			</xsl:for-each>
		</xsl:if>
	</xsl:template>
	<xsl:template mode="docBase" match="*">
		<xsl:for-each select="*">
			<xsl:choose>
				<xsl:when test="local-name(.)='PrDocumentName'">
					<xsl:value-of select="."/>
				</xsl:when>
				<xsl:when test="local-name(.)='PrDocumentNumber'">
					<xsl:text> № </xsl:text>
					<xsl:value-of select="."/>
				</xsl:when>
				<xsl:when test="local-name(.)='PrDocumentDate'">
					<xsl:text> от </xsl:text>
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="."/>
					</xsl:call-template>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="."/>
				</xsl:otherwise>
			</xsl:choose>
			<xsl:if test="position()!=last()">
				<xsl:text> </xsl:text>
			</xsl:if>
		</xsl:for-each>
	</xsl:template>
	<xsl:template mode="CustomsOffice" match="*">
		<xsl:value-of select="cat_ru:OfficeName"/>
		<xsl:if test="cat_ru:OfficeName">
			<xsl:text> (</xsl:text>
		</xsl:if>
		<xsl:value-of select="cat_ru:Code"/>
		<xsl:if test="cat_ru:OfficeName">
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
