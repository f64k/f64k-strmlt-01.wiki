<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:ggpi_req="urn:customs.ru:Information:SQDocuments:GisGmpPaymentImportRequest:5.24.0">
	<!-- Шаблон для типа GisGmpPaymentImportRequestType -->
	<xsl:template match="ggpi_req:GisGmpPaymentImportRequest">
		<html>
			<head>
				<style>
									body {
									background: #cccccc;
									}

									div
									{
									/*white-space: nowrap;*/
									}

									div.page {
									width: 190mm;
									margin-top: 3pt;
									margin-bottom: 3pt;
									padding: 5mm 5mm 5mm 5mm;
									background: #ffffff;
									border: solid 0pt #000000;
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
									border: 1px solid gray;
									}
									
									table.w190 tr
									{
									font-family: Arial;
									font-size: 12pt;
									}


									.graph {
									font-family: Arial;
									font-size: 10pt;
									}

									.value
									{
									border-bottom: solid 0px black;
									}

									div.title, tr.title td { font-weight:bold;  }
									.bordered { border-collapse: collapse; }
									td.bordered
									{
									border: solid 1px windowtext;
									}

									td.graphMain
									{
									vertical-align:top;
									padding: 1mm 2mm 1mm 2mm;
									border: 1px solid black;
									font-family: Arial;
									font-size: 10pt;
									}
									td.value.graphMain
									{
									padding: 1mm 2mm 1mm 2mm;
									vertical-align:top;
									border: 1px solid black;
									font-family: Arial;
									font-size: 10pt;
									}
								</style>
			</head>
			<body>
				<div class="page">
					<table class="w190">
						<tbody>
							<tr>
								<td align="center">
									<font size="5">
										<b>Сведения о начислении, направленном в ГИС ГМП</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/> 
					<table class="w190">
						<tr>
							<td style="width:50%">Уникальный идентификатор документа</td>
							<td style="width:50%">
								<xsl:value-of select="cat_ru:DocumentID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="ggpi_req:ChargeTemplate">
						<xsl:apply-templates select="ggpi_req:ChargeTemplate"/>
					</xsl:if>
					<xsl:if test="ggpi_req:ChangeTemplate">
						<xsl:apply-templates select="ggpi_req:ChangeTemplate"/>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	
	<!-- Шаблон для типа ggpi_req:ChangeTemplateType -->
	<xsl:template match="ggpi_req:ChangeTemplate">
		<xsl:if test="position() &gt; 1">
			<br/>
		</xsl:if>
		<xsl:if test="ggpi_req:OriginatorID">
			<table class="w190">
				<tr>
					<td style="width:50%">УРН участника косвенного взаимодействия, сформировавшего запрос</td>
					<td style="width:50%"><xsl:value-of select="ggpi_req:OriginatorID"/></td>
				</tr>
			</table>
		</xsl:if>
		<table class="w190">
			<tr>
				<td style="width:50%">Уникальный идентификатор начисления (УИН)</td>
				<td style="width:50%"><xsl:value-of select="ggpi_req:SupplierBillID"/></td>
			</tr>
		</table>
		<table class="w190">
			<tr>
				<td style="width:50%">Статус начисления</td>
				<td style="width:50%">
					<xsl:choose>
						<xsl:when test="ggpi_req:ChangeStatus/ggpi_req:Meaning='1'">НОВОЕ</xsl:when>
						<xsl:when test="ggpi_req:ChangeStatus/ggpi_req:Meaning='2'">УТОЧНЕННОЕ</xsl:when>
						<xsl:when test="ggpi_req:ChangeStatus/ggpi_req:Meaning='3'">АННУЛИРОВАННОЕ</xsl:when>
						<xsl:when test="ggpi_req:ChangeStatus/ggpi_req:Meaning='4'">ДЕАННУЛИРОВАННОЕ</xsl:when>
						<xsl:otherwise><xsl:value-of select="ggpi_req:ChangeStatus/ggpi_req:Meaning"/></xsl:otherwise>
					</xsl:choose>
				</td>
			</tr>
		</table>
		<xsl:if test="ggpi_req:ChangeStatus/ggpi_req:Reason">
			<table class="w190">
				<tr>
					<td style="width:50%">Причина изменения начисления</td>
					<td style="width:50%">
						<xsl:value-of select="ggpi_req:ChangeStatus/ggpi_req:Reason"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="ggpi_req:ChangeStatus/ggpi_req:ChangeDate">
			<table class="w190">
				<tr>
					<td style="width:50%">Дата изменения начисления</td>
					<td style="width:50%">
						<xsl:call-template name="russian_date"><xsl:with-param name="dateIn" select="ggpi_req:ChangeStatus/ggpi_req:ChangeDate"/></xsl:call-template>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="ggpi_req:Change">
			<table class="w190">
				<tr>
					<br/> 
					<div align="center"  class="annot graphMain">
						<font size="5"><b>Сведения об измененных реквизитах начисления</b></font>
					</div>
					<br/> 
				</tr>
				<tr>
					<td class="annot graphMain" align="center" style="width:6%" colspan="3"><b>Код</b></td>
					<td class="annot graphMain" align="center" style="width:54%"><b>Наименование поля</b></td>
					<td class="value graphMain" align="center" style="width:40%"><b>Новое значение поля</b></td>
				</tr>
				<xsl:for-each select="ggpi_req:Change">
					<tr>
						<td class="annot graphMain" style="width:6%" colspan="3"><xsl:value-of select="ggpi_req:FieldNum"/></td>
						<td class="annot graphMain" style="width:54%">
							<xsl:choose>
								<xsl:when test="ggpi_req:FieldNum='4'">Дата начисления суммы денежных средств, подлежащих уплате</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='7'">Сумма начисления</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='8'">Плательщик</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='13'">Наименование структурного подразделения кредитной организации или подразделения Банка России, в котором открыт счет</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='14'">БИК структурного подразделения кредитной организации или подразделения Банка России, в котором открыт счет</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='15'">Номер корреспондентского счета кредитной организации, открытый в подразделении Банка России</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='16'">Наименование организации, являющейся получателем средств</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='17'">Номер банковского счета получателя платежа</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='19'">Срок оплаты начисления в соответствии с нормативным правовым (правовым) актом</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='24'">Назначение платежа</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='37'">Дата отсылки (вручения) плательщику документа с начислением в случае, если этот документ был отослан (вручен) получателем средств плательщику</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='61'">ИНН организации, являющейся получателем средств</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='101'">Статус плательщика — реквизит 101 Распоряжения</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='103'">КПП организации, являющейся получателем средств</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='104'">КБК</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='105'">Код ОКТМО</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='106'">Основание платежа — реквизит 106 Распоряжения</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='107'">Код таможенного органа – реквизит 107 Распоряжения</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='108'">Номер документа – реквизит 108 Распоряжения</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='109'">Дата документа – реквизит 109 Распоряжения</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='200'">ОГРН организации, являющейся получателем средств</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='201'">Основной идентификатор плательщика</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='202'">Основной идентификатор плательщика</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='1001'">Дата, до которой (включительно) актуально выставленное начисление</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='1002'">Признак предварительного начисления</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='1003'">Идентификаторы начислений, на основании которых выставлено данное начисление</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='1004'">Сумма скидки от полной суммы начисления</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='1005'">Срок действия скидки</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='1006'">Процент скидки от суммы начисления</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='1007'">Срок действия скидки</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='1008'">Коэффициент, понижающий размер начисления</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='1009'">Срок действия учета коэффициента, понижающего размер начисления</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='1010'">Информация о нормативном правовом (правовом) акте, являющемся основанием для исчисления суммы денежных средств, подлежащих уплате</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='1011'">Количество дней от даты начисления, подлежащей уплате плательщиком, по истечении которых необходимо повторно предоставлять уведомление о начислении по подписке в случае, если оно не оплачено или сумма платежей меньше суммы к оплате, указанной в начислении</xsl:when> 
								<xsl:when test="ggpi_req:FieldNum='1201'">Дополнительный идентификатор плательщика</xsl:when> 
								<xsl:otherwise>
									<xsl:value-of select="ggpi_req:FieldNum"/> 
								</xsl:otherwise>
							</xsl:choose>

						</td>
						<td class="value graphMain" style="width:40%">
							<xsl:for-each select="ggpi_req:ChangeValue">
								<xsl:if test="position() &gt; 1"><br/></xsl:if>
								<xsl:value-of select="ggpi_req:Value"/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:for-each>
			</table>
		</xsl:if>	
	</xsl:template>
	
	
	
	
	<!-- Шаблон для типа ggpi_req:ChargeTemplateType -->
	<xsl:template match="ggpi_req:ChargeTemplate">
		<xsl:if test="position() &gt; 1">
			<br/>
		</xsl:if>
		<table class="w190">
			<br/> 
			<tr>
				<td class="annot graphMain" style="width:100%" align="center" colspan="2"><b>Реквизиты извещения о начислении</b></td>
			</tr>
			<xsl:if test="ggpi_req:OriginatorID">
				<tr>
					<td style="width:50%">УРН участника косвенного взаимодействия, сформировавшего запрос</td>
					<td style="width:50%"><xsl:value-of select="ggpi_req:OriginatorID"/></td>
				</tr>
			</xsl:if>
			<tr>
				<td class="annot graphMain" style="width:50%">Уникальный идентификатор начисления (УИН)</td>
				<td class="annot graphMain" style="width:50%">
					<xsl:value-of select="ggpi_req:SupplierBillID"/>
				</td>
			</tr>
			<tr>
				<td class="annot graphMain" style="width:50%">Дата начисления суммы, подлежащей уплате плательщиком</td>
				<td class="annot graphMain" style="width:50%">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="ggpi_req:BillDate"/>
					</xsl:call-template>
				</td>
			</tr>
			<tr>
				<td class="annot graphMain" style="width:50%">Сумма начисления (в копейках)</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="translate(ggpi_req:TotalAmount, '.', ',')"/>
				</td>
			</tr>
			<tr>
				<td class="annot graphMain" style="width:50%">Назначение платежа</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="ggpi_req:Purpose"/>
				</td>
			</tr>
			<tr>
				<td class="annot graphMain" style="width:50%">КБК</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="ggpi_req:KBK"/>
				</td>
			</tr>
			<tr>
				<td class="annot graphMain" style="width:50%">ОКТМО</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="ggpi_req:OKTMO"/>
				</td>
			</tr>
			<xsl:if test="ggpi_req:DeliveryDate">
				<tr>
					<td class="annot graphMain" style="width:50%">Дата отсылки</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date"><xsl:with-param name="dateIn" select="ggpi_req:DeliveryDate"/></xsl:call-template>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="ggpi_req:LegalAct">
				<tr>
					<td class="annot graphMain" style="width:50%">Информация о нормативном (правовом) акте</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ggpi_req:LegalAct"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="ggpi_req:PaymentTerm">
				<tr>
					<td class="annot graphMain" style="width:50%">Срок оплаты начисления</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date"><xsl:with-param name="dateIn" select="ggpi_req:PaymentTerm"/></xsl:call-template>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="ggpi_req:Origin">
				<tr>
					<td class="annot graphMain" style="width:50%">Признак предварительного начисления</td>
					<td class="value graphMain" style="width:50%">
						<xsl:if test="ggpi_req:LegalAct = 'PRIOR'">предварительные начисления, загруженные в ГИС ГМП участником</xsl:if>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="ggpi_req:NoticeTerm">
				<tr>
					<td class="annot graphMain" style="width:50%">Количество дней от даты начисления, подлежащей уплате плательщиком</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ggpi_req:NoticeTerm"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="ggpi_req:LinkedChargesIdentifiers">
				<tr>
					<td class="annot graphMain" style="width:50%">Идентафикаторы начислений</td>
					<td class="value graphMain" style="width:50%">
						<xsl:for-each select="ggpi_req:LinkedChargesIdentifiers/ggpi_req:SupplierBillID">
							<xsl:if test="position() &gt; 1"><br/></xsl:if>
							<xsl:value-of select="."/>
						</xsl:for-each>
					</td>
				</tr>
			</xsl:if>
			<tr>
				<td class="annot graphMain" style="width:100%"  align="center" colspan="2">Сведения о плательщике денежных средств</td>
			</tr>
			<xsl:if test="ggpi_req:Payer/ggpi_req:PayerName">
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование плательщика</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ggpi_req:Payer/ggpi_req:PayerName"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="ggpi_req:Payer/ggpi_req:PayerIdentifier">
				<tr>
					<td class="annot graphMain" style="width:50%">Основной идентификатор плательщика</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ggpi_req:Payer/ggpi_req:PayerIdentifier"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="ggpi_req:Payer/ggpi_req:AdditionalPayerIdentifier">
				<tr>
					<td class="annot graphMain" style="width:50%">Дополнительный идентификатор плательщика</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ggpi_req:Payer/ggpi_req:AdditionalPayerIdentifier"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="ggpi_req:Payer/ggpi_req:PayerAccount">
				<tr>
					<td class="annot graphMain" style="width:50%">Номер счета плательщика</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ggpi_req:Payer/ggpi_req:PayerAccount"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="ggpi_req:Payee">
				<tr>
					<td class="annot graphMain"  align="center" colspan="2">Сведения о получателе денежных средств</td>
				</tr>
			</xsl:if>
			<xsl:if test="ggpi_req:Payee/ggpi_req:Name">
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование получателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ggpi_req:Payee/ggpi_req:Name"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="ggpi_req:Payee/ggpi_req:INN">
				<tr>
					<td class="annot graphMain" style="width:50%">ИНН получателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ggpi_req:Payee/ggpi_req:INN"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="ggpi_req:Payee/ggpi_req:KPP">
				<tr>
					<td class="annot graphMain" style="width:50%">КПП получателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ggpi_req:Payee/ggpi_req:KPP"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="ggpi_req:Payee/ggpi_req:OGRN">
				<tr>
					<td class="annot graphMain" style="width:50%">ОГРН получателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ggpi_req:Payee/ggpi_req:OGRN"/>
					</td>
				</tr>
			</xsl:if>
			<tr>
				<td class="annot graphMain" style="width:100%"  align="center" colspan="2">Сведения о счете получателя денежный средств</td>
			</tr>
			<xsl:if test="ggpi_req:Payee/ggpi_req:OrgAccount/ggpi_req:AccountNumber">
				<tr>
					<td class="annot graphMain" style="width:50%">Номер банковского счёта</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ggpi_req:Payee/ggpi_req:OrgAccount/ggpi_req:AccountNumber"/>
					</td>
				</tr>
			</xsl:if>	
			<xsl:if test="ggpi_req:Payee/ggpi_req:OrgAccount/ggpi_req:Bank/ggpi_req:Name">
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование кредитной организации или подразделения Банка России, в котором открыт счет</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ggpi_req:Payee/ggpi_req:OrgAccount/ggpi_req:Bank/ggpi_req:Name"/>
					</td>
				</tr>
			</xsl:if>	
			<tr>
				<td class="annot graphMain" style="width:50%">БИК кредитной организации или подразделения Банка России, в котором открыт счет</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="ggpi_req:Payee/ggpi_req:OrgAccount/ggpi_req:Bank/ggpi_req:BIK"/>
				</td>
			</tr>
			<xsl:if test="ggpi_req:Payee/ggpi_req:OrgAccount/ggpi_req:Bank/ggpi_req:CorrespondentBankAccount">
				<tr>
					<td class="annot graphMain" style="width:50%">Номер корреспондентского счета кредитной организации, открытый в подразделении Банка России</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ggpi_req:Payee/ggpi_req:OrgAccount/ggpi_req:AccountNumber/ggpi_req:Bank/ggpi_req:CorrespondentBankAccount"/>
					</td>
				</tr>
			</xsl:if>	
			<xsl:if test="ggpi_req:BudgetIndex">
				<tr>
					<td class="annot graphMain" style="width:100%" align="center" colspan="2"><b>Дополнительные реквизиты извещения о начислении</b></td>
				</tr>
				<xsl:if test="ggpi_req:BudgetIndex/ggpi_req:Status">
					<tr>
						<td class="annot graphMain" style="width:50%">Статус плательщика — реквизит 101</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ggpi_req:BudgetIndex/ggpi_req:Status"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="ggpi_req:BudgetIndex/ggpi_req:PaytReason">
					<tr>
						<td class="annot graphMain" style="width:50%">Основание платежа — реквизит 106</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ggpi_req:BudgetIndex/ggpi_req:PaytReason"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="ggpi_req:BudgetIndex/ggpi_req:TaxPeriod">
					<tr>
						<td class="annot graphMain" style="width:50%">Код таможенного органа – реквизит 107</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ggpi_req:BudgetIndex/ggpi_req:TaxPeriod"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="ggpi_req:BudgetIndex/ggpi_req:TaxDocNumber">
					<tr>
						<td class="annot graphMain" style="width:50%">Номер документа – реквизит 108</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ggpi_req:BudgetIndex/ggpi_req:TaxDocNumber"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="ggpi_req:BudgetIndex/ggpi_req:TaxDocDate">
					<tr>
						<td class="annot graphMain" style="width:50%">Дата документа – реквизит 109</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ggpi_req:BudgetIndex/ggpi_req:TaxDocDate"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="ggpi_req:BudgetIndex/ggpi_req:PaymentType">
					<tr>
						<td class="annot graphMain" style="width:50%">Тип платежа – реквизит 110</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ggpi_req:BudgetIndex/ggpi_req:PaymentType"/>
						</td>
					</tr>
				</xsl:if>
			</xsl:if>
			<xsl:if test="ggpi_req:Discount">
				<xsl:if test="ggpi_req:Discount/ggpi_req:DiscountFixed">
					<tr>
						<td class="annot graphMain" style="width:100%" align="center" colspan="2">Условия оплаты с фиксированной суммой скидки</td>
					</tr>
					<tr>
						<td class="annot graphMain" style="width:50%">Сумма скидки от полной суммы начисления</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ggpi_req:Discount/ggpi_req:DiscountFixed/ggpi_req:Value"/>
						</td>
					</tr>
					<tr>
						<td class="annot graphMain" style="width:50%">Срок действия скидки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ggpi_req:Discount/ggpi_req:DiscountFixed/ggpi_req:Expiry"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="ggpi_req:Discount/ggpi_req:DiscountSize">
					<tr>
						<td class="annot graphMain" style="width:100%" align="center" colspan="2">Условия оплаты со скидкой (процент)</td>
					</tr>
					<tr>
						<td class="annot graphMain" style="width:50%">Процент скидки от суммы начисления</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ggpi_req:Discount/ggpi_req:DiscountSize/ggpi_req:Value"/>
						</td>
					</tr>
					<tr>
						<td class="annot graphMain" style="width:50%">Срок действия скидки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ggpi_req:Discount/ggpi_req:DiscountSize/ggpi_req:Expiry"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="ggpi_req:Discount/ggpi_req:MultiplierSize">
					<tr>
						<td class="annot graphMain" style="width:100%" align="center" colspan="2">Условия оплаты с применением понижающего размер коэффициента</td>
					</tr>
					<tr>
						<td class="annot graphMain" style="width:50%">Коэффициент, понижающий размер начисления</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ggpi_req:Discount/ggpi_req:MultiplierSize/ggpi_req:Value"/>
						</td>
					</tr>
					<tr>
						<td class="annot graphMain" style="width:50%">Срок действия учета коэффициента, понижающего размер начисления</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ggpi_req:Discount/ggpi_req:MultiplierSize/ggpi_req:Expiry"/>
						</td>
					</tr>
				</xsl:if>
			</xsl:if>
			<xsl:if test="ggpi_req:AdditionalData">
				<tr>
					<td class="annot graphMain" style="width:100%" align="center" colspan="2">Дополнительные поля</td>
				</tr>
				<tr align="center">
					<td class="annot graphMain" style="width:50%">Наименование</td>
					<td class="value graphMain" style="width:50%">Значение</td>
				</tr>
				<xsl:for-each select="ggpi_req:AdditionalData">
					<tr>
						<td class="annot graphMain" style="width:50%">
							<xsl:value-of select="ggpi_req:Name"/>
						</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ggpi_req:Value"/>
						</td>
					</tr>
				</xsl:for-each>
			</xsl:if>
			
		</table>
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
