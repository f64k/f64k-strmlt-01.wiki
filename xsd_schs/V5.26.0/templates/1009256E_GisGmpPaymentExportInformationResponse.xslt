<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:hfp="http://www.w3.org/2001/XMLSchema-hasFacetAndProperty" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:pei_res="urn:customs.ru:Information:SQDocuments:GisGmpPaymentExportInformationResponse:5.24.0">
	<!-- Шаблон для типа GisGmpForcedConfirmationResponseType -->
	<xsl:template match="pei_res:GisGmpPaymentExportInformationResponse">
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
							<td class="graphMain"  style="width:50%">
								<xsl:value-of select="cat_ru:RefDocumentID"/>
							</td>
						</tr>
					</table>
					<br/> 
					<table>
						<tr>
							<td class="graphMain" style="width:50%">Идентификатор сообщения-ответа</td>
							<td class="graphMain"  style="width:50%">
								<xsl:value-of select="pei_res:Id"/>
							</td>
						</tr>
						<tr>
							<td class="graphMain" style="width:50%">Идентификатор сообщения-запроса</td>
							<td class="graphMain"  style="width:50%">
								<xsl:value-of select="pei_res:Rgid"/>
							</td>
						</tr>
						<tr>
							<td class="graphMain" style="width:50%">УРН участника – ФТС России</td>
							<td class="graphMain"  style="width:50%">
								<xsl:value-of select="pei_res:RecipientIdentifier"/>
							</td>
						</tr>
						<tr>
							<td class="graphMain" style="width:50%">Дата и время формирования сообщения-ответа</td>
							<td class="graphMain"  style="width:50%">
								<xsl:call-template name="russian_date">
									<xsl:with-param name="dateIn" select="pei_res:Timestamp"/>
								</xsl:call-template>
								<xsl:text> </xsl:text>
								<xsl:value-of select="substring(pei_res:Timestamp, 12, 8)"/>
							</td>
						</tr>
						<xsl:if test="pei_res:HasMore">
							<tr>
								<td class="graphMain" style="width:50%">Признак окончания выборки</td>
								<td class="graphMain"  style="width:50%">
									<xsl:choose>
										<xsl:when test="pei_res:HasMore='false'">Достигнут конец выборки</xsl:when>
										<xsl:when test="pei_res:HasMore='true'">После последнего предоставленного элемента в выборке имеются другие</xsl:when>
									</xsl:choose>
								</td>
							</tr>
						</xsl:if>
						<xsl:if test="pei_res:Result/pei_res:PaymentInfo">
							<xsl:variable name="kol_vo">
								<xsl:value-of select="count(pei_res:Result/pei_res:PaymentInfo)"/> 
							</xsl:variable>
							<xsl:if test="$kol_vo = 1">
								<tr>
									<td class="graphMain" style="width:100%" align="center" colspan="2">
										<font size="4"><b>Информация о платеже</b></font>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="$kol_vo > 1">
								<tr>
									<td class="graphMain" style="width:100%" align="center" colspan="2">
										<font size="4"><b>Информация о платежах</b></font>
									</td>
								</tr>
							</xsl:if>
							<xsl:for-each select="pei_res:Result/pei_res:PaymentInfo">
								<xsl:if test="$kol_vo > 1">
									<tr>
										<td class="graphMain" style="width:100%" align="center" colspan="2">
											<b>Платежный документ № <xsl:value-of select="position()" /></b>
										</td>
									</tr>
								</xsl:if>
								<xsl:apply-templates select="."  /> 
							</xsl:for-each>
						</xsl:if>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	
	<!--  Шаблон для типа pei_res:Result\pei_res:PaymentInfoType --> 
	<xsl:template match="pei_res:PaymentInfo">
		<tr>
			<td class="graphMain" style="width:50%">Идентификатор платежа в ГИС ГМП</td>
			<td class="graphMain"  style="width:50%">
				<xsl:value-of select="pei_res:PaymentId"/>
			</td>
		</tr>
		<tr>
			<td class="graphMain" style="width:50%">Уникальный идентификатор начисления (УИН)</td>
			<td class="graphMain"  style="width:50%">
				<xsl:choose>
					<xsl:when test="pei_res:SupplierBillID">
						<xsl:value-of select="pei_res:SupplierBillID"/>
					</xsl:when>
					<xsl:otherwise>0</xsl:otherwise>
				</xsl:choose>
			</td>
		</tr>
		<tr>
			<td class="graphMain" style="width:50%">Назначение платежа</td>
			<td class="graphMain"  style="width:50%">
				<xsl:value-of select="pei_res:Purpose"/>
			</td>
		</tr>
		<tr>
			<td class="graphMain" style="width:50%">Сумма платежа в копейках</td>
			<td class="graphMain"  style="width:50%">
				<xsl:value-of select="pei_res:Amount"/>
			</td>
		</tr>
		<tr>
			<td class="graphMain" style="width:50%">Дата приема к исполнению распоряжения плательщика</td>
			<td class="graphMain"  style="width:50%">
				<xsl:call-template name="russian_date">
					<xsl:with-param name="dateIn" select="pei_res:PaymentDate" /> 
				</xsl:call-template>
				<xsl:text> </xsl:text>
				<xsl:value-of select="substring(pei_res:PaymentDate, 12, 8)"/>
			</td>
		</tr>
		<xsl:if test="pei_res:ReceiptDate">
			<tr>
				<td class="graphMain" style="width:50%">Дата поступления распоряжения в банк плательщика</td>
				<td class="graphMain"  style="width:50%">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="pei_res:ReceiptDate" /> 
					</xsl:call-template>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="pei_res:PaymentExecDate">
			<tr>
				<td class="graphMain" style="width:50%">Дата исполнения распоряжения о переводе денежных средств</td>
				<td class="graphMain"  style="width:50%">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="pei_res:PaymentExecDate" /> 
					</xsl:call-template>
				</td>
			</tr>
		</xsl:if>
		<tr>
			<td class="graphMain" style="width:50%">Код бюджетной классификации (КБК)</td>
			<td class="graphMain"  style="width:50%">
				<xsl:choose>
					<xsl:when test="pei_res:KBK">
						<xsl:value-of select="pei_res:KBK"/>
					</xsl:when>
					<xsl:otherwise>0</xsl:otherwise>
				</xsl:choose>
			</td>
		</tr>
		<tr>
			<td class="graphMain" style="width:50%">Код ОКТМО</td>
			<td class="graphMain"  style="width:50%">
				<xsl:choose>
					<xsl:when test="pei_res:OKTMO">
						<xsl:value-of select="pei_res:OKTMO"/>
					</xsl:when>
					<xsl:otherwise>0</xsl:otherwise>
				</xsl:choose>
			</td>
		</tr>
		<xsl:if test="pei_res:DeliveryDate">
			<tr>
				<td class="graphMain" style="width:50%">Дата отсылки</td>
				<td class="graphMain"  style="width:50%">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="pei_res:DeliveryDate"/>
					</xsl:call-template>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="pei_res:ESIAID">
			<tr>
				<td class="graphMain" style="width:50%">Идентификатор учетной записи пользователя в ЕСИА</td>
				<td class="graphMain"  style="width:50%">
					<xsl:value-of select="pei_res:ESIAID"/>
				</td>
			</tr>
		</xsl:if>
		<tr>
			<td class="graphMain" style="width:50%">Вид операции</td>
			<td class="graphMain"  style="width:50%">
				<xsl:choose>
					<xsl:when test="pei_res:TransKind='01'">Платежное поручение</xsl:when>
					<xsl:when test="pei_res:TransKind='06'">Инкассовое поручение</xsl:when>
					<xsl:when test="pei_res:TransKind='16'">Платежный ордер</xsl:when>
					<xsl:otherwise><xsl:value-of select="pei_res:TransKind"/></xsl:otherwise>
				</xsl:choose>
			</td>
		</tr>
		<tr>
			<td class="graphMain" style="width:100%" align="center" colspan="2">Данные организации, принявшей платеж</td>
		</tr>
		<xsl:choose>
			<xsl:when test="pei_res:PaymentInfo/pei_res:PaymentOrg/pei_res:Bank">
				<xsl:if test="pei_res:PaymentInfo/pei_res:PaymentOrg/pei_res:Bank/pei_res:Name">
					<tr>
						<td class="graphMain" style="width:50%">Наименование кредитной организации, в которой открыт счет</td>
						<td class="graphMain"  style="width:50%">
							<xsl:value-of select="pei_res:PaymentOrg/pei_res:Bank/pei_res:Name"/>
						</td>
					</tr>
				</xsl:if>
				<tr>
					<td class="graphMain" style="width:50%">БИК кредитной организации в которой открыт счет</td>
					<td class="graphMain"  style="width:50%">
						<xsl:value-of select="pei_res:PaymentOrg/pei_res:Bank/pei_res:BIK"/>
					</td>
				</tr>
				<xsl:if test="pei_res:PaymentInfo/pei_res:PaymentOrg/pei_res:Bank/pei_res:CorrespondentBankAccount">
					<tr>
						<td class="graphMain" style="width:50%">Номер корреспондентского счета кредитной организации</td>
						<td class="graphMain"  style="width:50%">
							<xsl:value-of select="pei_res:PaymentInfo/pei_res:PaymentOrg/pei_res:Bank/pei_res:CorrespondentBankAccount"/>
						</td>
					</tr>
				</xsl:if>
			</xsl:when>
			<xsl:when test="pei_res:PaymentInfo/pei_res:PaymentOrg/pei_res:UFK">
				<xsl:if test="pei_res:PaymentInfo/pei_res:PaymentOrg/pei_res:UFK">
					<tr>
						<td class="graphMain" style="width:50%">Код ТОФК/УРН ТОФК</td>
						<td class="graphMain"  style="width:50%">
							<xsl:value-of select="pei_res:PaymentInfo/pei_res:PaymentOrg/pei_res:UFK"/>
						</td>
					</tr>
				</xsl:if>
			</xsl:when>
			<xsl:when test="pei_res:PaymentInfo/pei_res:PaymentOrg/pei_res:Other">
				<xsl:if test="pei_res:PaymentInfo/pei_res:PaymentOrg/pei_res:Other">
					<tr>
						<td class="graphMain" style="width:50%">Признак иного способа проведения платежа</td>
						<td class="graphMain"  style="width:50%">
							<xsl:choose>
								<xsl:when test="pei_res:PaymentInfo/pei_res:PaymentOrg/pei_res:Other='CASH'">Прием в кассу получателя платежа наличных денежных средств от плательщика</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="pei_res:PaymentInfo/pei_res:PaymentOrg/pei_res:Other"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</xsl:if>
			</xsl:when>
		</xsl:choose>
		<xsl:if test="pei_res:Payer">
			<tr>
				<td class="graphMain" style="width:100%" align="center" colspan="2">Сведения о плательщике</td>
			</tr>
			<tr>
				<td class="graphMain" style="width:50%">Идентификатор плательщика</td>
				<td class="graphMain"  style="width:50%">
					<xsl:value-of select="pei_res:Payer/pei_res:PayerIdentifier"/>
				</td>
			</tr>
			<xsl:if test="pei_res:Payer/pei_res:PayerName">
				<tr>
					<td class="graphMain" style="width:50%">Наименование плательщика</td>
					<td class="graphMain"  style="width:50%">
						<xsl:value-of select="pei_res:Payer/pei_res:PayerName"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="pei_res:Payer/pei_res:PayerAccount">
				<tr>
					<td class="graphMain" style="width:50%">Номер счета плательщика в организации, принявшей платеж</td>
					<td class="graphMain"  style="width:50%">
						<xsl:value-of select="pei_res:Payer/pei_res:PayerAccount"/>
					</td>
				</tr>
			</xsl:if>
		</xsl:if>
		<tr>
			<td class="graphMain" style="width:100%" align="center" colspan="2">Сведения о получателе платежа</td>
		</tr>
		<tr>
			<td class="graphMain" style="width:50%">Наименование органа Федерального казначейства (Наименование организации)</td>
			<td class="graphMain"  style="width:50%">
				<xsl:value-of select="pei_res:Payee/pei_res:Name"/>
			</td>
		</tr>
		<tr>
			<td class="graphMain" style="width:50%">ИНН организации</td>
			<td class="graphMain"  style="width:50%">
				<xsl:value-of select="pei_res:Payee/pei_res:INN"/>
			</td>
		</tr>				
		<tr>
			<td class="graphMain" style="width:50%">КПП организации</td>
			<td class="graphMain"  style="width:50%">
				<xsl:value-of select="pei_res:Payee/pei_res:KPP"/>
			</td>
		</tr>
		<xsl:if test="pei_res:Payee/pei_res:OGRN">
			<tr>
				<td class="graphMain" style="width:50%">ОГРН организации</td>
				<td class="graphMain"  style="width:50%">
					<xsl:value-of select="pei_res:Payee/pei_res:OGRN"/>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="pei_res:Payee/pei_res:OrgAccount/pei_res:AccountNumber">
			<tr>
				<td class="graphMain" style="width:50%">Номер банковского счета получателя платежа</td>
				<td class="graphMain"  style="width:50%">
					<xsl:value-of select="pei_res:Payee/pei_res:OrgAccount/pei_res:AccountNumber"/>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="pei_res:Payee/pei_res:OrgAccount/pei_res:Bank/pei_res:Name">
			<tr>
				<td class="graphMain" style="width:50%">Наименование структурного подразделения кредитной организации</td>
				<td class="graphMain"  style="width:50%">
					<xsl:value-of select="pei_res:Payee/pei_res:OrgAccount/pei_res:Bank/pei_res:Name"/>
				</td>
			</tr>	
		</xsl:if>
		<tr>
			<td class="graphMain" style="width:50%">БИК кредитной организации в которой открыт счет получателя платежа</td>
			<td class="graphMain"  style="width:50%">
				<xsl:value-of select="pei_res:Payee/pei_res:OrgAccount/pei_res:Bank/pei_res:BIK"/>
			</td>
		</tr>
		<xsl:if test="pei_res:Payee/pei_res:OrgAccount/pei_res:Bank/pei_res:CorrespondentBankAccount">
			<tr>
				<td class="graphMain" style="width:50%">Номер корреспондентского счета кредитной организации</td>
				<td class="graphMain"  style="width:50%">
					<xsl:value-of select="pei_res:Payee/pei_res:OrgAccount/pei_res:Bank/pei_res:CorrespondentBankAccount"/>
				</td>
			</tr>	
		</xsl:if>
		<xsl:if test="pei_res:BudgetIndex">
			<tr>
				<td class="graphMain" style="width:100%" align="center" colspan="2">Дополнительные поля платежа</td>
			</tr>	
			<tr>
				<td class="graphMain" style="width:50%">Статус плательщика (реквизит 101)</td>
				<td class="graphMain"  style="width:50%">
					<xsl:value-of select="pei_res:BudgetIndex/pei_res:Status"/>
				</td>
			</tr>	
			<tr>
				<td class="graphMain" style="width:50%">Показатель основания платежа (реквизит 106)</td>
				<td class="graphMain"  style="width:50%">
					<xsl:value-of select="pei_res:BudgetIndex/pei_res:PaytReason"/>
				</td>
			</tr>	
			<tr>
				<td class="graphMain" style="width:50%">Код таможенного органа (реквизит 107)</td>
				<td class="graphMain"  style="width:50%">
					<xsl:value-of select="pei_res:BudgetIndex/pei_res:TaxPeriod"/>
				</td>
			</tr>	
			<tr>
				<td class="graphMain" style="width:50%">Показатель номера документа (реквизит 108)</td>
				<td class="graphMain"  style="width:50%">
					<xsl:value-of select="pei_res:BudgetIndex/pei_res:TaxDocNumber"/>
				</td>
			</tr>	
			<tr>
				<td class="graphMain" style="width:50%">Показатель даты документа (реквизит 109)</td>
				<td class="graphMain"  style="width:50%">
					<xsl:call-template name="russian_date_2">
						<xsl:with-param name="dateIn" select="pei_res:BudgetIndex/pei_res:TaxDocDate"/>
					</xsl:call-template>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="pei_res:AccDoc">
			<tr>
				<td class="graphMain" style="width:100%" align="center" colspan="2">Реквизиты платежного документа</td>
			</tr>
			<xsl:if test="pei_res:AccDoc/pei_res:AccDocNo">
				<tr>
					<td class="graphMain" style="width:50%">Номер платежного документа</td>
					<td class="graphMain"  style="width:50%">
						<xsl:value-of select="pei_res:AccDoc/pei_res:AccDocNo"/>
					</td>
				</tr>
			</xsl:if>
			<tr>
				<td class="graphMain" style="width:50%">Дата платежного документа</td>
				<td class="graphMain"  style="width:50%">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="pei_res:AccDoc/pei_res:AccDocDate" /> 
					</xsl:call-template>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="pei_res:PartialPayt">
			<tr>
				<td class="graphMain" style="width:100%" align="center" colspan="2">Информация о частичном платеже</td>
			</tr>	
			<tr>
				<td class="graphMain" style="width:50%">Вид операции</td>
				<td class="graphMain"  style="width:50%">
					<xsl:choose>
						<xsl:when test="pei_res:PartialPayt/pei_res:TransKind='01'">платежное поручение</xsl:when>
						<xsl:when test="pei_res:PartialPayt/pei_res:TransKind='06'">инкассовое поручение</xsl:when>
						<xsl:when test="pei_res:PartialPayt/pei_res:TransKind='16'">платежный ордер</xsl:when>
						<xsl:otherwise><xsl:value-of select="pei_res:PartialPayt/pei_res:TransKind"/></xsl:otherwise>
					</xsl:choose>
				</td>
			</tr>
			<xsl:if test="pei_res:PartialPayt/pei_res:PaytNo">
				<tr>
					<td class="graphMain" style="width:50%">Номер частичного платежа</td>
					<td class="graphMain"  style="width:50%">
						<xsl:value-of select="pei_res:PartialPayt/pei_res:PaytNo"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="pei_res:PartialPayt/pei_res:TransContent">
				<tr>
					<td class="graphMain" style="width:50%">Содержание операции</td>
					<td class="graphMain"  style="width:50%">
						<xsl:value-of select="pei_res:PartialPayt/pei_res:TransContent"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="pei_res:PartialPayt/pei_res:SumResidualPayt">
				<tr>
					<td class="graphMain" style="width:50%">Сумма остатка платежа</td>
					<td class="graphMain"  style="width:50%">
						<xsl:value-of select="pei_res:PartialPayt/pei_res:SumResidualPayt"/>
					</td>
				</tr>
			</xsl:if>
			<tr>
				<td class="graphMain" style="width:50%">Реквизиты платежного документа, по которому осуществляется частичное исполнение</td>
				<td class="graphMain"  style="width:50%">
					<xsl:for-each select="pei_res:PartialPayt/pei_res:AccDoc">
						<xsl:if test="pei_res:AccDocNo">
							<xsl:text>№ </xsl:text>
							<xsl:value-of select="pei_res:AccDocNo"/>
							<xsl:text> </xsl:text>
						</xsl:if>
						<xsl:text>от </xsl:text>
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="pei_res:AccDocDate"/>
						</xsl:call-template>
					</xsl:for-each>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="pei_res:AdditionalData">
			<tr>
				<td class="graphMain" style="width:100%" align="center" colspan="2">Дополнительные поля платежа</td>
			</tr>
			<tr align="center">
				<td class="graphMain" style="width:50%">Наименование</td>
				<td class="graphMain"  style="width:50%">Значение</td>
			</tr>
			<xsl:for-each select="pei_res:AdditionalData">
				<tr>
					<td class="graphMain" style="width:50%">
						<xsl:value-of select="pei_res:Name"/>
					</td>
					<td class="graphMain"  style="width:50%">
						<xsl:value-of select="pei_res:Value"/>
					</td>
				</tr>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="pei_res:AcknowledgmentInfo">
			<tr>
				<td class="graphMain" style="width:100%" align="center" colspan="2">Обозначение факта квитирования платежа с начислением</td>
			</tr>
			<xsl:choose>
				<xsl:when test="pei_res:AcknowledgmentInfo/pei_res:SupplierBillID">
					<tr>
						<td class="graphMain" style="width:50%">УИН, с которым сквитирован платеж</td>
						<td class="graphMain"  style="width:50%">
							<xsl:value-of select="pei_res:AcknowledgmentInfo/pei_res:SupplierBillID"/>
						</td>
					</tr>
				</xsl:when>
				<xsl:when test="pei_res:AcknowledgmentInfo/pei_res:ServiceProvidedInfo">
					<tr>
						<td class="graphMain" style="width:50%">Обозначение у платежа статуса «Услуга предоставлена»</td>
						<td class="graphMain"  style="width:50%">
							<xsl:text>Услуга предоставлена</xsl:text>
						</td>
					</tr>
					<tr>
						<td class="graphMain" style="width:50%">Разность между суммой, указанной в платеже и сумм учета платежа</td>
						<td class="graphMain"  style="width:50%">
							<xsl:value-of select="pei_res:AcknowledgmentInfo/pei_res:ServiceProvidedInfo/pei_res:AdditionalRepaymenInfo/pei_res:ResidualAmount"/>
						</td>
					</tr>
					<tr>
						<td class="graphMain" style="width:100%" align="center" colspan="2">Дополнительные сведения о предоставлении услуги/ об учете платежа</td>
					</tr>
					<xsl:for-each select="pei_res:AcknowledgmentInfo/pei_res:ServiceProvidedInfo/pei_res:AdditionalRepaymenInfo/pei_res:ServiceData">
						<tr>
							<td class="graphMain" style="width:50%">Сумма, на которую была предоставлена услуга, в копейках</td>
							<td class="graphMain"  style="width:50%">
								<xsl:value-of select="pei_res:Amount"/>
							</td>
						</tr>
						<tr>
							<td class="graphMain" style="width:50%">Наименование организации, принявшей решение об учете платежа</td>
							<td class="graphMain"  style="width:50%">
								<xsl:value-of select="pei_res:CourtName"/>
							</td>
						</tr>
						<tr>
							<td class="graphMain" style="width:50%">Реквизиты делопроизводства</td>
							<td class="graphMain"  style="width:50%">
								<xsl:value-of select="pei_res:LawsuitInfo"/>
							</td>
						</tr>
						<tr>
							<td class="graphMain" style="width:50%">Идентификатор информации об учете платежа</td>
							<td class="graphMain"  style="width:50%">
								<xsl:value-of select="pei_res:ServiceDataID"/>
							</td>
						</tr>
						<tr>
							<td class="graphMain" style="width:50%">Лицо, принявшее решение об учете факта оплаты</td>
							<td class="graphMain"  style="width:50%">
								<xsl:value-of select="pei_res:PersoneOfficial/pei_res:OfficialPosition"/>
								<xsl:text>, </xsl:text>
								<xsl:value-of select="pei_res:PersoneOfficial/pei_res:Name"/>
							</td>
						</tr>
					</xsl:for-each>
				</xsl:when>
			</xsl:choose>
		</xsl:if>
		<xsl:if test="pei_res:RefundInfo">
			<tr>
				<td class="graphMain" style="width:100%" align="center" colspan="2">Сведения о возвратах денежных средств</td>
			</tr>	
			<tr align="center">
				<td class="graphMain" style="width:50%">УИВ</td>
				<td class="graphMain"  style="width:50%">Сумма</td>
			</tr>
			<xsl:for-each select="pei_res:RefundInfo">
				<tr>
					<td class="graphMain" style="width:50%">
						<xsl:value-of select="pei_res:RefundId"/>
					</td>
					<td class="graphMain"  style="width:50%">
						<xsl:value-of select="pei_res:Amount"/>
					</td>
				</tr>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="pei_res:IncomeInfo">
			<tr>
				<td class="graphMain" style="width:100%" align="center" colspan="2">Сведения о сопоставлении платежа и зачисления</td>
			</tr>
			<tr>
				<td class="graphMain" style="width:50%">Статус сопоставления платежа и зачислений</td>
				<td class="graphMain"  style="width:50%">
					<xsl:value-of select="pei_res:IncomeInfo/pei_res:receiptIncomeStatus"/>
				</td>
			</tr>
			<xsl:for-each select="pei_res:IncomeInfo/pei_res:IncomeData">
				<tr>
				<td class="graphMain" style="width:100%" align="center" colspan="2">Данные сопоставленного зачисления</td>
				</tr>
				<tr>
					<td class="graphMain" style="width:50%">Идентификатор зачисления, сопоставленного с платежом</td>
					<td class="graphMain"  style="width:50%">
						<xsl:value-of select="pei_res:IncomeId"/>
					</td>
				</tr>
				<tr>
					<td class="graphMain" style="width:50%">Признак отнесения зачисления к невыясненным поступлениям</td>
					<td class="graphMain"  style="width:50%">
						<xsl:value-of select="pei_res:isUncertain"/>
					</td>
				</tr>
				<tr>
					<td class="graphMain" style="width:50%">Идентификатор зачисления в ИС, формирующей зачисление</td>
					<td class="graphMain"  style="width:50%">
						<xsl:value-of select="pei_res:sourceIDDoc"/>
					</td>
				</tr>
				<tr>
					<td class="graphMain" style="width:50%">Код ИС, формирующей зачисление</td>
					<td class="graphMain"  style="width:50%">
						<xsl:value-of select="pei_res:sourceIDIS"/>
					</td>
				</tr>
				<xsl:if test="pei_res:amount">
					<tr>
						<td class="graphMain" style="width:50%">Сумма, указанная в извещении о зачислении</td>
						<td class="graphMain"  style="width:50%">
							<xsl:value-of select="pei_res:amount"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="pei_res:KBK">
					<tr>
						<td class="graphMain" style="width:50%">КБК, указанный в извещении о зачислении</td>
						<td class="graphMain"  style="width:50%">
							<xsl:value-of select="pei_res:KBK"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="pei_res:OKTMO">
					<tr>
						<td class="graphMain" style="width:50%">Код по ОКТМО, указанный в извещении о зачислении</td>
						<td class="graphMain"  style="width:50%">
							<xsl:value-of select="pei_res:OKTMO"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="pei_res:payerIdentifier">
					<tr>
						<td class="graphMain" style="width:50%">Идентификатор плательщика, указанный в извещении о зачислении</td>
						<td class="graphMain"  style="width:50%">
							<xsl:value-of select="pei_res:payerIdentifier"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="pei_res:INN">
					<tr>
						<td class="graphMain" style="width:50%">ИНН получателя средств, указанный в извещении о зачислении</td>
						<td class="graphMain"  style="width:50%">
							<xsl:value-of select="pei_res:INN"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="pei_res:KPP">
					<tr>
						<td class="graphMain" style="width:50%">КПП получателя средств, указанный в извещении о зачислении</td>
						<td class="graphMain"  style="width:50%">
							<xsl:value-of select="pei_res:KPP"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="pei_res:AccountNumber">
					<tr>
						<td class="graphMain" style="width:50%">Номер казначейского счета получателя средств, указанный в извещении о зачислении</td>
						<td class="graphMain"  style="width:50%">
							<xsl:value-of select="pei_res:AccountNumber"/>
						</td>
					</tr>
				</xsl:if>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="pei_res:ChangeStatusInfo">
			<tr>
				<td class="graphMain" style="width:100%" align="center" colspan="2">Сведения о статусе извещения о приеме к исполнению распоряжения и основаниях изменения</td>
			</tr>	
			<tr>
				<td class="graphMain" style="width:50%">Статус, отражающий изменение данных платежа</td>
				<td class="graphMain"  style="width:50%">
					<xsl:choose>
						<xsl:when test="pei_res:ChangeStatusInfo/pei_res:Meaning='1'">Новое</xsl:when>
						<xsl:when test="pei_res:ChangeStatusInfo/pei_res:Meaning='2'">Уточнение</xsl:when>
						<xsl:when test="pei_res:ChangeStatusInfo/pei_res:Meaning='3'">Уточнение об аннулировании</xsl:when>
						<xsl:when test="pei_res:ChangeStatusInfo/pei_res:Meaning='4'">Уточнение о деаннулировании (отмена аннулирования)</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="pei_res:ChangeStatusInfo/pei_res:Meaning"/> 
						</xsl:otherwise>
					</xsl:choose>
					</td>
			</tr>
			<xsl:if test="pei_res:ChangeStatusInfo/pei_res:Reason">
				<tr>
					<td class="graphMain" style="width:50%">Основание изменения</td>
					<td class="graphMain" style="width:50%">
						<xsl:value-of select="pei_res:ChangeStatusInfo/pei_res:Reason"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="pei_res:ChangeStatusInfo/pei_res:ChangeDate">
				<tr>
					<td class="graphMain" style="width:50%">Дата, а также сведения о периоде времени, в который осуществлено уточнение информации об уплате, либо время уточнения информации об уплате</td>
					<td class="graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="pei_res:ChangeStatusInfo/pei_res:ChangeDate"/>
						</xsl:call-template>
					</td>
				</tr>
			</xsl:if>
		</xsl:if>
</xsl:template>

	<!--  Шаблон для типа russian_dateType --> 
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

	<!--  Шаблон для типа russian_dateType --> 
	<xsl:template name="russian_date_2">
		<xsl:param name="dateIn" /> 
		<xsl:choose>
			<xsl:when test="substring($dateIn,3,1)='.' and substring($dateIn,6,1)='.'">
				<xsl:value-of select="substring($dateIn,1,2)" /> 
				<xsl:text>.</xsl:text> 
				<xsl:value-of select="substring($dateIn,4,2)" /> 
				<xsl:text>.</xsl:text> 
				<xsl:value-of select="substring($dateIn,7,4)" /> 
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn" /> 
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
</xsl:stylesheet>
