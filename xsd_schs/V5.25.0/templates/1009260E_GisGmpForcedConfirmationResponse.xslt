<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:ggfc_res="urn:customs.ru:Information:SQDocuments:GisGmpForcedConfirmationResponse:5.24.0">
	<!-- Шаблон для типа GisGmpForcedConfirmationResponseType -->
	<xsl:template match="ggfc_res:GisGmpForcedConfirmationResponse">
		<html>
			<head>
				<style>
					body
					{background: #cccccc;}

					div
					{/*white-space: nowrap;*/}

					div.page
					{width: 190mm;
					margin-top: 3pt;
					margin-bottom: 3pt;
					padding: 5mm 5mm 5mm 5mm;
					background: #ffffff;
					border: solid 0pt #000000;}

					.marg-top
					{margin-top:5mm;}

					table
					{width: 100%;
					border: 0;
					empty-cells: show;
					border-collapse: collapse;
					margin-top: 1px;}

					table.border tr td
					{border: 1px solid gray;}

					table.w190 tr
					{font-family: Arial;
					font-size: 12pt;
					border: 1px solid black}

					.graph
					{font-family: Arial;
					font-size: 10pt;}

					.value
					{border-bottom: solid 0px black;}

					div.title, tr.title td
					{font-weight:bold;}

					.bordered { border-collapse: collapse; }

					td.bordered
					{border: solid 1px windowtext;}

					td.graphMain
					{vertical-align:top;
					padding: 1mm 2mm 1mm 2mm;
					border: 1px solid black;
					font-family: Arial;
					font-size: 11pt;}

					td.value.graphMain
					{padding: 1mm 2mm 1mm 2mm;
					vertical-align:top;
					border: 1px solid black;
					font-family: Arial;
					font-size: 10pt;}
				</style>
			</head>
			<body>
				<div class="page">
					<table>
						<tbody>
							<tr>
								<td align="center">
									<font size="5">
										<b>Результат обработки запроса в ГИС ГМП</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/> 
					<table class="w190">
						<tr>
							<td class="graphMain" style="width:50%">Уникальный идентификатор документа ЕАИС ТО</td>
							<td class="graphMain" style="width:50%">
								<xsl:value-of select="cat_ru:DocumentID"/>
							</td>
						</tr>
						<tr>
							<td class="graphMain" style="width:50%">Уникальный идентификатор запроса ЕАИС ТО</td>
							<td class="graphMain" style="width:50%">
								<xsl:value-of select="cat_ru:RefDocumentID"/>
							</td>
						</tr>
					</table>
					<br/> 
					<table>
						<tr>
							<td class="graphMain" style="width:50%">Идентификатор сообщения-ответа</td>
							<td class="graphMain" style="width:50%">
								<xsl:value-of select="ggfc_res:Id"/>
							</td>
						</tr>
						<tr>
							<td class="graphMain" style="width:50%">Идентификатор сообщения-запроса</td>
							<td class="graphMain" style="width:50%">
								<xsl:value-of select="ggfc_res:Rgid"/>
							</td>
						</tr>
						<tr>
							<td class="graphMain" style="width:50%">УРН участника – ФТС России</td>
							<td class="graphMain" style="width:50%">
								<xsl:value-of select="ggfc_res:RecipientIdentifier"/>
							</td>
						</tr>
						<tr>
							<td class="graphMain" style="width:50%">Дата и время формирования сообщения-ответа</td>
							<td class="graphMain" style="width:50%">
								<xsl:call-template name="russian_date">
									<xsl:with-param name="dateIn" select="ggfc_res:Timestamp"/>
								</xsl:call-template>
								<xsl:text> </xsl:text>
								<xsl:value-of select="substring(ggfc_res:Timestamp, 12, 8)"/>
							</td>
						</tr>
						<xsl:choose>
							<xsl:when test="ggfc_res:Result">
								<xsl:for-each select="ggfc_res:Result/ggfc_res:Quittance">
									<tr>
										<td class="graphMain" style="width:100%" align="center" colspan="2">
											<b>Информация о квитанции, сформированной в ГИС ГМП #
												<xsl:value-of select="position()"/>
											</b>
										</td>
									</tr>
									<tr>
										<td class="graphMain" style="width:50%">Уникальный идентификатор начисления</td>
										<td class="graphMain" style="width:50%">
											<xsl:value-of select="ggfc_res:SupplierBillID"/>
										</td>
									</tr>
									<xsl:if test="ggfc_res:TotalAmount">
										<tr>
											<td class="graphMain" style="width:50%">Сумма, указанная в начислении</td>
											<td class="graphMain" style="width:50%">
												<xsl:value-of select="ggfc_res:TotalAmount"/>
											</td>
										</tr>
									</xsl:if>
									<tr>
										<td class="graphMain" style="width:50%">Дата квитирования (создания квитанции)</td>
										<td class="graphMain" style="width:50%">
											<xsl:call-template name="russian_date">
												<xsl:with-param name="dateIn" select="ggfc_res:CreationDate"/>
											</xsl:call-template>
										</td>
									</tr>
									<tr>
										<td class="graphMain" style="width:50%">Статус, присвоенный начислению при создании квитанции</td>
										<td class="graphMain" style="width:50%">
											<xsl:choose>
												<xsl:when test="ggfc_res:BillStatus='1'">1 – сквитировано (полностью совпали все параметры квитирования)</xsl:when>
												<xsl:when test="ggfc_res:BillStatus='2'">2 – предварительно сквитировано (не совпал хотя бы один из параметров квитирования, за исключением УИН)</xsl:when>
												<xsl:when test="ggfc_res:BillStatus='3'">3 – не сквитировано (не был получен ни один платеж, соответствующий начислению)</xsl:when>
												<xsl:when test="ggfc_res:BillStatus='4'">4 – сквитировано по инициативе АН/ГАН с отсутствующим платежом</xsl:when>
												<xsl:when test="ggfc_res:BillStatus='5'">5 – принудительно сквитировано по инициативе АН/ГАН с платежом</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="ggfc_res:BillStatus"/>
												</xsl:otherwise>
											</xsl:choose>
										</td>
									</tr>
									<xsl:if test="ggfc_res:Balance">
										<tr>
											<td class="graphMain" style="width:50%">Разность между суммой, указанной в начислении, и суммой платежей с учетом возвратов</td>
											<td class="graphMain" style="width:50%">
												<xsl:value-of select="ggfc_res:Balance"/>
											</td>
										</tr>
									</xsl:if>
									<tr>
										<td class="graphMain" style="width:50%">УИП, присвоенный участником, принявшим платеж</td>
										<td class="graphMain" style="width:50%">
											<!--xsl:choose>
												<xsl:when test="ggfc_res:PaymentId='PaymentNotLoaded'">Платеж отсутствует в ГИС ГМП</xsl:when>
												<xsl:otherwise-->
													<xsl:value-of select="ggfc_res:PaymentId"/>
												<!--/xsl:otherwise>
											</xsl:choose-->
										</td>
									</tr>
									<xsl:if test="ggfc_res:AmountPayment">
										<tr>
											<td class="graphMain" style="width:50%">Сумма, указанная в платеже</td>
											<td class="graphMain" style="width:50%">
												<xsl:value-of select="ggfc_res:AmountPayment"/>
											</td>
										</tr>
									</xsl:if>
									<xsl:if test="ggfc_res:PayeeINN">
										<tr>
											<td class="graphMain" style="width:50%">ИНН плательщика</td>
											<td class="graphMain" style="width:50%">
												<xsl:value-of select="ggfc_res:PayeeINN"/>
											</td>
										</tr>
									</xsl:if>
									<xsl:if test="ggfc_res:PayeeKPP">
										<tr>
											<td class="graphMain" style="width:50%">КПП плательщика</td>
											<td class="graphMain" style="width:50%">
												<xsl:value-of select="ggfc_res:PayeeKPP"/>
											</td>
										</tr>
									</xsl:if>
									<xsl:if test="ggfc_res:KBK">
										<tr>
											<td class="graphMain" style="width:50%">КБК</td>
											<td class="graphMain" style="width:50%">
												<xsl:value-of select="ggfc_res:KBK"/>
											</td>
										</tr>
									</xsl:if>
									<xsl:if test="ggfc_res:OKTMO">
										<tr>
											<td class="graphMain" style="width:50%">ОКТМО</td>
											<td class="graphMain" style="width:50%">
												<xsl:value-of select="ggfc_res:OKTMO"/>
											</td>
										</tr>
									</xsl:if>
									<xsl:if test="ggfc_res:PayerIdentifier">
										<tr>
											<td class="graphMain" style="width:50%">Идентификатор плательщика</td>
											<td class="graphMain" style="width:50%">
												<xsl:value-of select="ggfc_res:PayerIdentifier"/>
											</td>
										</tr>
									</xsl:if>
									<xsl:if test="ggfc_res:AccountNumber">
										<tr>
											<td class="graphMain" style="width:50%">Номер счета плательщика</td>
											<td class="graphMain" style="width:50%">
												<xsl:value-of select="ggfc_res:AccountNumber"/>
											</td>
										</tr>
									</xsl:if>
									<xsl:if test="ggfc_res:BIK">
										<tr>
											<td class="graphMain" style="width:50%">БИК банка получателя средств</td>
											<td class="graphMain" style="width:50%">
												<xsl:value-of select="ggfc_res:BIK"/>
											</td>
										</tr>
									</xsl:if>
									<xsl:if test="ggfc_res:IsRevoked">
										<tr>
											<td class="graphMain" style="width:50%">Признак аннулирования квитанции</td>
											<td class="graphMain" style="width:50%">
												<xsl:choose>
													<xsl:when test="ggfc_res:IsRevoked='false' or ggfc_res:IsRevoked='0'">Квитанция действующая</xsl:when>
													<xsl:when test="ggfc_res:IsRevoked='true' or ggfc_res:IsRevoked='1'">Квитанция аннулирована</xsl:when>
												</xsl:choose>
											</td>
										</tr>
									</xsl:if>
									<xsl:if test="ggfc_res:PaymentPortal">
										<tr>
											<td class="graphMain" style="width:50%">Признак уплаты с использованием ЕПГУ, РПГУ и иных порталов, интегрированных с ЕСИА</td>
											<td class="graphMain" style="width:50%">
												<xsl:choose>
													<xsl:when test="ggfc_res:PaymentPortal='false' or ggfc_res:PaymentPortal='0'">НЕТ</xsl:when>
													<xsl:when test="ggfc_res:PaymentPortal='true' or ggfc_res:PaymentPortal='1'">ДА</xsl:when>
												</xsl:choose>
											</td>
										</tr>
									</xsl:if>
									<xsl:if test="ggfc_res:ReconcileID">
										<tr>
											<td class="graphMain" style="width:50%">Номер операции принудительного квитирования начисления с отсутствующим в ГИС ГМП платежом</td>
											<td class="graphMain" style="width:50%">
												<xsl:value-of select="ggfc_res:ReconcileID"/>
											</td>
										</tr>
									</xsl:if>
									<xsl:if test="ggfc_res:Discount">
										<xsl:choose>
											<xsl:when test="ggfc_res:Discount/ggfc_res:DiscountFixed">
												<tr>
													<td class="graphMain" style="width:50%">Условия оплаты с фиксированной суммой скидки</td>
													<td class="graphMain" style="width:50%">
														<xsl:text>Сумма скидки от полной суммы начисления: </xsl:text>
														<xsl:value-of select="ggfc_res:Discount/ggfc_res:DiscountFixed/ggfc_res:DiscountValue"/>
														<br/>
														<xsl:text>Срок действия скидки: </xsl:text>
														<xsl:value-of select="ggfc_res:Discount/ggfc_res:DiscountFixed/ggfc_res:DiscountDate"/>
													</td>
												</tr>
											</xsl:when>
											<xsl:when test="ggfc_res:Discount/ggfc_res:DiscountSize">
												<tr>
													<td class="graphMain" style="width:50%">Условия оплаты с фиксированной суммой скидки</td>
													<td class="graphMain" style="width:50%">
														<xsl:text>Процент скидки от суммы начисления: </xsl:text>
														<xsl:value-of select="ggfc_res:Discount/ggfc_res:DiscountSize/ggfc_res:DiscountValue"/>
														<br/>
														<xsl:text>Срок действия скидки: </xsl:text>
														<xsl:value-of select="ggfc_res:Discount/ggfc_res:DiscountSize/ggfc_res:DiscountDate"/>
													</td>
												</tr>
											</xsl:when>
											<xsl:when test="ggfc_res:Discount/ggfc_res:MultiplierSize">
												<tr>
													<td class="graphMain" style="width:50%">Коэффициент, понижающий размер начисления</td>
													<td class="graphMain" style="width:50%">
														<xsl:text>Коэффициент, понижающий размер начисления: </xsl:text>
														<xsl:value-of select="ggfc_res:Discount/ggfc_res:MultiplierSize/ggfc_res:DiscountValue"/>
														<br/>
														<xsl:text>Срок действия учета коэффициента, понижающего размер начисления: </xsl:text>
														<xsl:value-of select="ggfc_res:Discount/ggfc_res:MultiplierSize/ggfc_res:DiscountDate"/>
													</td>
												</tr>
											</xsl:when>
										</xsl:choose>
									</xsl:if>
									<xsl:if test="ggfc_res:Refund">
										<tr>
											<td class="graphMain" style="width:100%" align="center" colspan="2">
												Сведения о возврате денежных средств
											</td>
										</tr>
										<tr align="center">
											<td class="graphMain">Уникальный идентификатор возврата (УИВ)</td>
											<td class="graphMain">Сумма возврата</td>
										</tr>
										<xsl:for-each select="ggfc_res:Refund">
											<tr align="center">
												<td class="graphMain">
													<xsl:value-of select="ggfc_res:RefundId"/>
												</td>
												<td class="graphMain">
													<xsl:value-of select="ggfc_res:Amount"/>
												</td>
											</tr>
										</xsl:for-each>
									</xsl:if>
									<xsl:if test="ggfc_res:Income">
										<tr>
											<td class="graphMain" style="width:100%" align="center" colspan="2">
												Сведения о зачислениях денежных средств
											</td>
										</tr>
										<tr align="center">
											<td class="graphMain" style="width:50%">Уникальные идентификаторы зачисления (УИЗ)</td>
											<td class="graphMain" style="width:50%">
												<xsl:for-each select="ggfc_res:Income/ggfc_res:IncomeId">
													<xsl:if test="position() &gt; 1">
														<br/>
													</xsl:if>
													<xsl:value-of select="."/>
												</xsl:for-each>
											</td>
										</tr>
									</xsl:if>
									<xsl:if test="ggfc_res:Clarification">
										<tr>
											<td class="graphMain" style="width:100%" align="center" colspan="2">
												Сведения об уточнениях вида и принадлежности платежа
											</td>
										</tr>
										<tr align="center">
											<td class="graphMain" style="width:50%">Уникальные идентификаторы уточнения вида и принадлежности платежа (УВПП)</td>
											<td class="graphMain" style="width:50%">
												<xsl:for-each select="ggfc_res:Clarification/ggfc_res:ClarificationId">
													<xsl:if test="position() &gt; 1">
														<br/>
													</xsl:if>
													<xsl:value-of select="."/>
												</xsl:for-each>
											</td>
										</tr>
									</xsl:if>
								</xsl:for-each>
							</xsl:when>
							<xsl:when test="ggfc_res:Done">
								<xsl:for-each select="ggfc_res:Done">
									<tr>
										<td class="graphMain" style="width:100%" align="center" colspan="2">
											<b>Результат обработки #
												<xsl:value-of select="position()"/>
											</b>
										</td>
									</tr>
									<xsl:if test="ggfc_res:ServiceDataID">
										<tr>
											<td class="graphMain" style="width:50%">Идентификатор информации об учете платежа</td>
											<td class="graphMain" style="width:50%">
												<xsl:value-of select="ggfc_res:ServiceDataID"/>
											</td>
										</tr>
									</xsl:if>
									<xsl:if test="ggfc_res:PaymentId">
										<tr>
											<td class="graphMain" style="width:50%">УПНО (УИП)</td>
											<td class="graphMain" style="width:50%">
												<xsl:value-of select="ggfc_res:PaymentId"/>
											</td>
										</tr>
									</xsl:if>
									<xsl:if test="ggfc_res:Code">
										<tr>
											<td class="graphMain" style="width:50%">Код результата обработки</td>
											<td class="graphMain" style="width:50%">
												<xsl:value-of select="ggfc_res:Code"/>
											</td>
										</tr>
									</xsl:if>
									<xsl:if test="ggfc_res:Value">
										<tr>
											<td class="graphMain" style="width:50%">Значение результата обработки</td>
											<td class="graphMain" style="width:50%">
												<xsl:value-of select="ggfc_res:Value"/>
											</td>
										</tr>
									</xsl:if>
								</xsl:for-each>
							</xsl:when>
						</xsl:choose>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>

	<!-- Шаблон для типа russian_dateType --> 
	<xsl:template name="russian_date">
		<xsl:param name="dateIn" /> 
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)" /> 
				<xsl:text>.</xsl:text> 
				<xsl:value-of select="substring($dateIn,6,2)" /> 
				<xsl:text>.</xsl:text> 
				<xsl:value-of select="substring($dateIn,1,4)" /> 
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn" /> 
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
</xsl:stylesheet>
