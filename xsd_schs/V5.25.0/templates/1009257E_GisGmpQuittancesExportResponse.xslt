<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:gcqe_res="urn:customs.ru:Information:SQDocuments:GisGmpQuittancesExportResponse:5.24.0">
	<!-- Шаблон для типа GisGmpQuittancesExportResponseType -->
	<xsl:template match="gcqe_res:GisGmpQuittancesExportResponse">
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

					.bordered
					{border-collapse: collapse;}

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
									<font size="4">
										<b>Представление информации о результатах квитирования начисления в ГИС ГМП</b>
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
								<xsl:value-of select="gcqe_res:Id"/>
							</td>
						</tr>
						<tr>
							<td class="graphMain" style="width:50%">Идентификатор сообщения-запроса</td>
							<td class="graphMain" style="width:50%">
								<xsl:value-of select="gcqe_res:Rgid"/>
							</td>
						</tr>
						<tr>
							<td class="graphMain" style="width:50%">УРН участника – ФТС России</td>
							<td class="graphMain" style="width:50%">
								<xsl:value-of select="gcqe_res:RecipientIdentifier"/>
							</td>
						</tr>
						<tr>
							<td class="graphMain" style="width:50%">Дата и время формирования сообщения-ответа</td>
							<td class="graphMain" style="width:50%">
								<xsl:call-template name="russian_date"><xsl:with-param name="dateIn" select="gcqe_res:Timestamp"/></xsl:call-template>
								<xsl:text> </xsl:text>
								<xsl:value-of select="substring(gcqe_res:Timestamp, 12, 8)"/>
							</td>
						</tr>
						<tr>
							<td class="graphMain" style="width:50%">Признак окончания выборки</td>
							<td class="graphMain" style="width:50%">
								<xsl:choose>
									<xsl:when test="gcqe_res:HasMore='false'">Достигнут конец выборки</xsl:when>
									<xsl:when test="gcqe_res:HasMore='true'">После последнего предоставленного элемента в выборке имеются другие</xsl:when>
								</xsl:choose>
							</td>
						</tr>
						<xsl:apply-templates select="gcqe_res:Result/gcqe_res:Quittance"/>
						<xsl:apply-templates select="gcqe_res:Result/gcqe_res:PossibleData"/>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	
	<xsl:template match="gcqe_res:PossibleData">
		<tr>
			<td class="graphMain" style="width:100%" align="center" colspan="2">
				<b>Дополнительные сведения об извещениях #<xsl:value-of select="position()"/></b>
			</td>
		</tr>
		<tr>
			<td class="graphMain" style="width:50%">Уникальный идентификатор начисления</td>
			<td class="graphMain" style="width:50%">
				<xsl:value-of select="gcqe_res:SupplierBillID"/>
			</td>
		</tr>
		<xsl:if test="gcqe_res:TotalAmount">
			<tr>
				<td class="graphMain" style="width:50%">Сумма, указанная в начислении. Целое число, показывающее сумму в копейках</td>
				<td class="graphMain" style="width:50%">
					<xsl:value-of select="gcqe_res:TotalAmount"/>
				</td>
			</tr>
		</xsl:if>
		<xsl:for-each select="gcqe_res:ComparisonResult">
			<tr>
				<td class="graphMain" style="width:100%" align="center" colspan="2">
					Результат дополнителного сопоставления #<xsl:value-of select="position()"/>
				</td>
			</tr>
			<tr>
				<td class="graphMain" style="width:50%">УИП</td>
				<td class="graphMain" style="width:50%">
					<xsl:value-of select="gcqe_res:PaymentId"/>
				</td>
			</tr>
			<tr>
				<td class="graphMain" style="width:50%">Вес совпадения реквизитов</td>
				<td class="graphMain" style="width:50%">
					<xsl:value-of select="gcqe_res:ComparisonWeight"/>
				</td>
			</tr>
			<xsl:if test="gcqe_res:ComparisonDate">
				<tr>
					<td class="graphMain" style="width:50%">Дата сопоставления</td>
					<td class="graphMain" style="width:50%">
						<xsl:call-template name="russian_date"><xsl:with-param name="dateIn" select="gcqe_res:ComparisonWeight"/></xsl:call-template>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="gcqe_res:AmountPayment">
				<tr>
					<td class="graphMain" style="width:50%">Сумма</td>
					<td class="graphMain" style="width:50%">
						<xsl:value-of select="gcqe_res:AmountPayment"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="gcqe_res:KBK">
				<tr>
					<td class="graphMain" style="width:50%">КБК</td>
					<td class="graphMain" style="width:50%">
						<xsl:value-of select="gcqe_res:KBK"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="gcqe_res:OKTMO">
				<tr>
					<td class="graphMain" style="width:50%">Код ОКТМО</td>
					<td class="graphMain" style="width:50%">
						<xsl:value-of select="gcqe_res:OKTMO"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="gcqe_res:AccountNumber">
				<tr>
					<td class="graphMain" style="width:50%">Номер счета получателя</td>
					<td class="graphMain" style="width:50%">
						<xsl:value-of select="gcqe_res:AccountNumber"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="gcqe_res:BIK">
				<tr>
					<td class="graphMain" style="width:50%">БИК банка</td>
					<td class="graphMain" style="width:50%">
						<xsl:value-of select="gcqe_res:BIK"/>
					</td>
				</tr>
			</xsl:if>
		</xsl:for-each>
	</xsl:template>
	
	<xsl:template match="gcqe_res:Quittance">
		<tr>
			<td class="graphMain" style="width:100%" align="center" colspan="2">
				<b>Информация о квитанции сформированной в ГИС ГМП</b>
			</td>
		</tr>
		<tr>
			<td class="graphMain" style="width:50%">Уникальный идентификатор начисления</td>
			<td class="graphMain" style="width:50%">
				<xsl:value-of select="gcqe_res:SupplierBillID"/>
			</td>
		</tr>
		<xsl:if test="gcqe_res:TotalAmount">
			<tr>
				<td class="graphMain" style="width:50%">Сумма, указанная в начислении. Целое число, показывающее сумму в копейках</td>
				<td class="graphMain" style="width:50%">
					<xsl:value-of select="gcqe_res:TotalAmount"/>
				</td>
			</tr>
		</xsl:if>
		<tr>
			<td class="graphMain" style="width:50%">Дата квитирования (создания квитанции)</td>
			<td class="graphMain" style="width:50%">
				<xsl:call-template name="russian_date"><xsl:with-param name="dateIn" select="gcqe_res:CreationDate"/></xsl:call-template>
			</td>
		</tr>
		<tr>
			<td class="graphMain" style="width:50%">Статус, присвоенный начислению при создании квитанции</td>
			<td class="graphMain" style="width:50%">
				<xsl:choose>
					<xsl:when test="gcqe_res:BillStatus='1'">1 – сквитировано (полностью совпали все параметры квитирования). Статус устанавливается в результате автоматического квитирования</xsl:when>
					<xsl:when test="gcqe_res:BillStatus='2'">2 – предварительно сквитировано (не совпал хотя бы один из параметров квитирования, за исключением УИН). Статус устанавливается в результате автоматического квитирования</xsl:when>
					<xsl:when test="gcqe_res:BillStatus='3'">3 – не сквитировано (не был получен ни один платеж, соответствующий начислению)</xsl:when>
					<xsl:when test="gcqe_res:BillStatus='4'">4 – сквитировано по инициативе АН/ГАН с отсутствующим платежом. Статус устанавливается в результате обработки запроса от АН/ГАН на квитирование начисления с отсутствующим в ГИС ГМП платежом</xsl:when>
					<xsl:when test="gcqe_res:BillStatus='5'">5 – принудительно сквитировано по инициативе АН/ГАН с платежом. Статус устанавливается в результате обработки запроса на принудительное квитирование с платежом по инициативе АН/ГАН</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="gcqe_res:BillStatus"/>
					</xsl:otherwise>
				</xsl:choose>
			</td>
		</tr>
		<xsl:if test="gcqe_res:Balance">
			<tr>
				<td class="graphMain" style="width:50%">Разность между суммой, указанной в начислении, и суммой платежей с учетом возвратов.
										Целое число, показывающее сумму в копейках. Отрицательное значение информирует о переплате</td>
				<td class="graphMain" style="width:50%">
					<xsl:value-of select="gcqe_res:Balance"/>
				</td>
			</tr>
		</xsl:if>
		<tr>
			<td class="graphMain" style="width:50%">УИП, присвоенный участником, принявшим платеж</td>
			<td class="graphMain" style="width:50%">
				<xsl:value-of select="gcqe_res:PaymentId"/>
			</td>
		</tr>
		<xsl:if test="gcqe_res:AmountPayment">
			<tr>
				<td class="graphMain" style="width:50%">Сумма, указанная в платеже. Целое число, показывающее сумму в копейках.</td>
				<td class="graphMain" style="width:50%">
					<xsl:value-of select="gcqe_res:AmountPayment"/>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="gcqe_res:PayeeINN">
			<tr>
				<td class="graphMain" style="width:50%">ИНН получателя средств</td>
				<td class="graphMain" style="width:50%">
					<xsl:value-of select="gcqe_res:PayeeINN"/>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="gcqe_res:PayeeKPP">
			<tr>
				<td class="graphMain" style="width:50%">КПП получателя средств</td>
				<td class="graphMain" style="width:50%">
					<xsl:value-of select="gcqe_res:PayeeKPP"/>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="gcqe_res:KBK">
			<tr>
				<td class="graphMain" style="width:50%">КБК</td>
				<td class="graphMain" style="width:50%">
					<xsl:value-of select="gcqe_res:KBK"/>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="gcqe_res:OKTMO">
			<tr>
				<td class="graphMain" style="width:50%">Код ОКТМО</td>
				<td class="graphMain" style="width:50%">
					<xsl:value-of select="gcqe_res:OKTMO"/>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="gcqe_res:PayerIdentifier">
			<tr>
				<td class="graphMain" style="width:50%">Идентификатор плательщика</td>
				<td class="graphMain" style="width:50%">
					<xsl:value-of select="gcqe_res:PayerIdentifier"/>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="gcqe_res:AccountNumber">
			<tr>
				<td class="graphMain" style="width:50%">Номер счета получателя средств</td>
				<td class="graphMain" style="width:50%">
					<xsl:value-of select="gcqe_res:AccountNumber"/>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="gcqe_res:BIK">
			<tr>
				<td class="graphMain" style="width:50%">БИК банка получателя средств</td>
				<td class="graphMain" style="width:50%">
					<xsl:value-of select="gcqe_res:BIK"/>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="gcqe_res:IsRevoked">
			<tr>
				<td class="graphMain" style="width:50%">Признак аннулирования квитанции</td>
				<td class="graphMain" style="width:50%">
					<xsl:choose>
						<xsl:when test="gcqe_res:IsRevoked='false' or gcqe_res:IsRevoked=0">Квитанция действующая</xsl:when>
						<xsl:when test="gcqe_res:IsRevoked='true' or gcqe_res:IsRevoked=1">Квитанция аннулирована</xsl:when>
					</xsl:choose>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="gcqe_res:PaymentPortal">
			<tr>
				<td class="graphMain" style="width:50%">Признак уплаты с использованием ЕПГУ, РПГУ и иных порталов, интегрированных с ЕСИА</td>
				<td class="graphMain" style="width:50%">
					<xsl:choose>
						<xsl:when test="gcqe_res:PaymentPortal='false' or gcqe_res:PaymentPortal=0">Нет</xsl:when>
						<xsl:when test="gcqe_res:PaymentPortal='true' or gcqe_res:PaymentPortal=1">Да</xsl:when>
					</xsl:choose>
				</td>
			</tr>
		</xsl:if>
		<xsl:apply-templates select="gcqe_res:Discount"/>
		<xsl:if test="gcqe_res:Refund">
			<tr>
				<td class="graphMain" style="width:100%" align="center" colspan="2">
					<xsl:text>Сведения о возврате денежных средств</xsl:text>
				</td>
			</tr>
			<tr>
				<td class="graphMain" style="width:50%">УИВ</td>
				<td class="graphMain" style="width:50%">Сумма</td>
			</tr>
			<xsl:for-each select="gcqe_res:Refund">
				<tr>
					<td class="graphMain" style="width:50%">
						<xsl:value-of select="gcqe_res:RefundId"/>
					</td>
					<td class="graphMain" style="width:50%">
						<xsl:value-of select="gcqe_res:Amount"/>
					</td>
				</tr>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="gcqe_res:Income">
			<tr>
				<td class="graphMain" style="width:100%" align="center" colspan="2">
					<xsl:text>Сведения о зачислениях денежных средств</xsl:text>
				</td>
			</tr>
			<xsl:for-each select="gcqe_res:Income">
				<tr>
					<td class="graphMain" style="width:50%">УИЗ #<xsl:value-of select="position()"/></td>
					<td class="graphMain" style="width:50%">
						<xsl:value-of select="gcqe_res:IncomeId"/>
					</td>
				</tr>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="gcqe_res:Clarification">
			<tr>
				<td class="graphMain" style="width:100%" align="center" colspan="2">
					<xsl:text>Сведения об уточнениях вида и принадлежности платежа</xsl:text>
				</td>
			</tr>
			<xsl:for-each select="gcqe_res:Clarification">
				<tr>
					<td class="graphMain" style="width:50%">УВПП #<xsl:value-of select="position()"/></td>
					<td class="graphMain" style="width:50%">
						<xsl:value-of select="gcqe_res:ClarificationId"/>
					</td>
				</tr>
			</xsl:for-each>
		</xsl:if>
	</xsl:template>
	
	<xsl:template match="gcqe_res:Discount">
		<tr>
			<td class="graphMain" style="width:100%" align="center" colspan="2">
				<xsl:text>Дополнительные условия оплаты</xsl:text>
			</td>
		</tr>
		<xsl:if test="gcqe_res:DiscountFixed">
			<tr>
				<td class="graphMain" style="width:50%">Условия оплаты с фиксированной суммой скидки</td>
				<td class="graphMain" style="width:50%">
					<xsl:text>сумма: </xsl:text>
					<xsl:value-of select="gcqe_res:DiscountFixed/gcqe_res:DiscountValue"/>
					<br/>
					<xsl:text>срок действия: </xsl:text>
					<xsl:value-of select="gcqe_res:DiscountFixed/gcqe_res:DiscountDate"/>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="gcqe_res:DiscountSize">
			<tr>
				<td class="graphMain" style="width:50%">Условия оплаты со скидкой</td>
				<td class="graphMain" style="width:50%">
					<xsl:text>процент: </xsl:text>
					<xsl:value-of select="gcqe_res:DiscountSize/gcqe_res:DiscountValue"/>
					<br/>
					<xsl:text>срок действия: </xsl:text>
					<xsl:value-of select="gcqe_res:DiscountSize/gcqe_res:DiscountDate"/>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="gcqe_res:MultiplierSize">
			<tr>
				<td class="graphMain" style="width:50%">Условия оплаты с применением понижающего размер коэффициента</td>
				<td class="graphMain" style="width:50%">
					<xsl:text>коэффициент: </xsl:text>
					<xsl:value-of select="gcqe_res:MultiplierSize/gcqe_res:DiscountValue"/>
					<br/>
					<xsl:text>срок действия: </xsl:text>
					<xsl:value-of select="gcqe_res:MultiplierSize/gcqe_res:DiscountDate"/>
				</td>
			</tr>
		</xsl:if>
	</xsl:template>

	<!--  Шаблон для типа russian_dateType -->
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
