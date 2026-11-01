<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:els_agr="urn:customs.ru:Information:ELSDocuments:ELSAggregateTypes:5.27.0" xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.27.0" xmlns:elspr="urn:customs.ru:Informational:ELSDocuments:ELSDclPaymentRequest:5.27.0">
	<xsl:decimal-format name="format1" decimal-separator="," grouping-separator=":"/>
	<!-- Шаблон для типа ELSDclPaymentRequestType -->
	<xsl:template match="elspr:ELSDclPaymentRequest">
		<html>
			<head>
				<style>
					body
					{background: #cccccc;
					font-family: Arial;}

					div.page
					{width: 277mm;
					margin: 10px auto;
					margin-top: 6pt;
					margin-bottom: 6pt;
					padding: 10mm 10mm 10mm 20mm;
					background: #ffffff;
					border: solid 1pt #000000;}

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

					.graph
					{font-family: Arial;
					font-size: 10pt;}

					.value
					{border-bottom: solid 1px black;}

					div.title, tr.title td
					{font-weight:bold;}

					.bordered
					{border-collapse: collapse;}

					td.bordered
					{border: solid 1px windowtext;}

					td.graphMain
					{vertical-align:top;}

					td.value.graphMain
					{vertical-align:bottom;}
				</style>
			</head>
			<body>
				<div class="page">
					<table class="w180">
						<tbody>
							<tr>
								<td align="center" class="graphMain">
									<font size="4">
										<b>Запрос списания платежей</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<!--table class="w180">
						<tr>
							<td class="annot graphMain" style="width:50%">Уникальный идентификатор документа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="cat_ru:DocumentID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="cat_ru:RefDocumentID">
						<table class="w180">
							<tr>
								<td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="cat_ru:RefDocumentID"/>
								</td>
							</tr>
						</table>
					</xsl:if-->
					<xsl:variable name="cnt" select="count(elspr:DocChargeInfo)"/>
					<xsl:if test="elspr:DocChargeInfo and $cnt = 1">
						<div class="title marg-top">Сведения о документе-основании начисления/списания</div>
					</xsl:if>
					<xsl:for-each select="elspr:DocChargeInfo">
						<xsl:if test="$cnt &gt; 1">
							<xsl:if test="position()!=1"><br/></xsl:if>
							<table width="100%">
								<tbody>
									<tr>
										<th bgcolor="#e3e3e3"><div class="title marg-top"><xsl:value-of select="position()"/>. Сведения о документе-основании начисления/списания <br/></div></th>
									</tr>
								</tbody>
							</table>
						</xsl:if>
						<xsl:apply-templates select="."/>
					</xsl:for-each>
					<br/>
					<table width="100%">
						<tbody>
							<tr>
								<th bgcolor="#e3e3e3"><div class="title marg-top">Отсрочка платежей<br/></div></th>
							</tr>
						</tbody>
					</table>
					<table class="bordered w180">
						<tbody>
							<tr class="title">
								<td class="graphMain bordered" width="30%" rowspan="2">Код вида таможенного платежа</td>
								<td class="graphMain bordered" width="30%" rowspan="2">Последний день срока отсрочки уплаты платежа</td>
								<td class="graphMain bordered" width="40%" colspan="2">Сведения об этапе рассрочки уплаты платежа</td>
							</tr>
							<tr class="title">
								<td class="graphMain bordered" width="20%">Порядковый номер этапа</td>
								<td class="graphMain bordered" width="20%">Последний день этапа</td>
							</tr>
							<xsl:for-each select="elspr:DelayPayments">
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:AddressType -->
	<xsl:template match="els_agr:Address | elspr:Address">
		<xsl:if test="cat_ru:PostalCode">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Почтовый индекс</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:PostalCode"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:CountryCode">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Буквенный код страны в соответствии с классификатором стран мира</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:CountryCode"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:CounryName">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Краткое название страны в соответствии с классификатором стран мира</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:CounryName"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:Region">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Область (регион, штат, провинция и т.п.)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:Region"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:City">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Населенный пункт</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:City"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:StreetHouse">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Улица, номер дома, номер офиса</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:StreetHouse"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cat_ru:TerritoryCode">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Код административно-территориальной единицы в соответствии с ГК СОАТЕ (для Кыргызской Республики)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:TerritoryCode"/>
					</td>
				</tr>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа els_agr:AdjustmentInfoType -->
	<xsl:template match="els_agr:AdjustmentInfo">
		<xsl:param name="docChargeType"/>
		<tr>
			<td class="graphMain bordered">
				<xsl:apply-templates select="els_agr:AdjustDocNumber"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="els_agr:AdjustDocDate" mode="russian_date"/>
			</td>
			<xsl:if test="//els_agr:ReceiveDate">
				<td class="graphMain bordered">
					<xsl:apply-templates select="els_agr:ReceiveDate" mode="russian_date"/>
				</td>
			</xsl:if>
			<xsl:if test="//els_agr:DecisionDate">
				<td class="graphMain bordered">
					<xsl:apply-templates select="els_agr:DecisionDate" mode="russian_date"/>
				</td>
			</xsl:if>
			<td class="graphMain bordered">
				<xsl:choose>
					<xsl:when test="els_agr:PersonType=0">
						<xsl:text>декларант</xsl:text>
					</xsl:when>
					<xsl:when test="els_agr:PersonType=1">
						<xsl:text>должностное лицо ТО</xsl:text>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="els_agr:PersonType"/>
					</xsl:otherwise>
				</xsl:choose>
			</td>
			<xsl:if test="//els_agr:CustomsPerson">
				<td class="graphMain bordered">
					<xsl:apply-templates select="els_agr:CustomsPerson/cat_ru:PersonName"/>
				</td>
			</xsl:if>
			<xsl:if test="$docChargeType = '0'">
				<td class="graphMain bordered">
					<xsl:apply-templates select="els_agr:ChangeCode/els_agr:PhaseChanges"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="els_agr:ChangeCode/els_agr:BasisCompilation"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="els_agr:ChangeCode/els_agr:QuantityChanges"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="els_agr:ChangeCode/els_agr:CountryChanges"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="els_agr:ChangeCode/els_agr:TNVEDChanges"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="els_agr:ChangeCode/els_agr:CustCostChanges"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="els_agr:ChangeCode/els_agr:CustomsPaymentChanges"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="els_agr:ChangeCode/els_agr:OtherChanges"/>
				</td>
			</xsl:if>
			<td class="graphMain bordered">
				<xsl:apply-templates select="els_agr:Reason/els_agr:CustomsCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="els_agr:Reason/els_agr:Strukture_P"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="els_agr:Reason/els_agr:ReasonChange"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="els_agr:Reason/els_agr:ReasonDT"/>
			</td>
			<xsl:if test="//els_agr:CourtOrderNumber">
				<td class="graphMain bordered">
					<xsl:apply-templates select="els_agr:CourtOrderNumber"/>
				</td>
			</xsl:if>
			<xsl:if test="//els_agr:CourtOrderDate">
				<td class="graphMain bordered">
					<xsl:apply-templates select="els_agr:CourtOrderDate" mode="russian_date"/>
				</td>
			</xsl:if>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа els_agr:AccPaymentAmountType -->
	<xsl:template match="els_agr:AmountInfo">
		<xsl:param name="docType"/>
		<tr>
			<td class="graphMain bordered">
				<xsl:apply-templates select="els_agr:BCC"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="els_agr:PaymentModeCode"/>
			</td>
			<td class="graphMain bordered" align="right">
				<xsl:apply-templates select="els_agr:Amount" mode="translate_number"/>
			</td>
			<xsl:if test="$docType != '1'">
				<td class="graphMain bordered">
					<xsl:apply-templates select="els_agr:AdjustDocNumber"/>
				</td>
			</xsl:if>
			<td class="graphMain bordered">
				<xsl:choose>
					<xsl:when test="els_agr:IsWorked='true' or els_agr:IsWorked='1'">
						<xsl:text>есть</xsl:text>
					</xsl:when>
					<xsl:otherwise>
						<xsl:text>нет</xsl:text>
					</xsl:otherwise>
				</xsl:choose>
			</td>
			<td class="graphMain bordered">
				<xsl:for-each select="els_agr:CustomsReceipt">
					<xsl:apply-templates select="."/>
					<xsl:if test="position()!=last()">
						<xsl:text>, </xsl:text>
					</xsl:if>
				</xsl:for-each>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="els_agr:PayerID"/>
			</td>
			<td class="graphMain bordered">
				<xsl:choose>
					<xsl:when test="els_agr:Recount='0' or els_agr:Recount='f' or els_agr:Recount='false'">
						<xsl:text>Нет</xsl:text>
					</xsl:when>
					<xsl:when test="els_agr:Recount='1' or els_agr:Recount='t' or els_agr:Recount='true'">
						<xsl:text>Да</xsl:text>
					</xsl:when>
				</xsl:choose>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="els_agr:UIN"/>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа els_agr:BrokerInfoType -->
	<xsl:template match="els_agr:BrokerInfo">
		<table class="w180">
			<tr>
				<td class="annot graphMain" style="width:50%">ИНН</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="els_agr:INN"/>
				</td>
			</tr>
		</table>
		<table class="w180">
			<tr>
				<td class="annot graphMain" style="width:50%">КПП</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="els_agr:KPP"/>
				</td>
			</tr>
		</table>
	</xsl:template>
	<!-- Шаблон для типа els_agr:ChangeCodeType -->
	<xsl:template match="els_agr:ChangeCode">
		<table class="w180">
			<tr>
				<td class="annot graphMain" style="width:50%">Элемент 1.</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="els_agr:PhaseChanges" mode="translate_number"/>
				</td>
			</tr>
		</table>
		<table class="w180">
			<tr>
				<td class="annot graphMain" style="width:50%">Элемент 2.</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="els_agr:BasisCompilation" mode="translate_number"/>
				</td>
			</tr>
		</table>
		<table class="w180">
			<tr>
				<td class="annot graphMain" style="width:50%">Элемент 3.</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="els_agr:QuantityChanges" mode="translate_number"/>
				</td>
			</tr>
		</table>
		<table class="w180">
			<tr>
				<td class="annot graphMain" style="width:50%">Элемент 4.</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="els_agr:CountryChanges" mode="translate_number"/>
				</td>
			</tr>
		</table>
		<table class="w180">
			<tr>
				<td class="annot graphMain" style="width:50%">Элемент 5.</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="els_agr:TNVEDChanges" mode="translate_number"/>
				</td>
			</tr>
		</table>
		<table class="w180">
			<tr>
				<td class="annot graphMain" style="width:50%">Элемент 6.</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="els_agr:CustCostChanges" mode="translate_number"/>
				</td>
			</tr>
		</table>
		<table class="w180">
			<tr>
				<td class="annot graphMain" style="width:50%">Элемент 7.</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="els_agr:CustomsPaymentChanges" mode="translate_number"/>
				</td>
			</tr>
		</table>
		<table class="w180">
			<tr>
				<td class="annot graphMain" style="width:50%">Элемент 8.</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="els_agr:OtherChanges" mode="translate_number"/>
				</td>
			</tr>
		</table>
	</xsl:template>
	<!-- Шаблон для типа els_agr:DclPaymentInfoType -->
	<xsl:template match="els_agr:DclPaymentInfo">
		<!--xsl:variable name="docType" select="../els_agr:DocumentChargeType"/-->
		<xsl:variable name="docType" select="'0'"/>
		<xsl:if test="els_agr:PrecedingDocument">
			<div class="title marg-top">Предшествующие ДН</div>
			<table class="bordered w180">
				<tbody>
					<!--tr class="title">
						<td class="graphMain bordered">Код таможенного органа</td>
						<td class="graphMain bordered">Дата регистрации документа.</td>
						<td class="graphMain bordered">Порядковый номер ДТ/ рег. номер ТПО/ типографский номер ТР / номер МПО</td>
					</tr-->
					<xsl:for-each select="els_agr:PrecedingDocument">
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="els_agr:PayableAmount">
			<div class="title marg-top">Суммы, подлежащие уплате</div>
			<table class="bordered w180">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">КБК</td>
						<td class="graphMain bordered">Код<br/>вида<br/>платежа</td>
						<td class="graphMain bordered" width="20%">Сумма</td>
						<xsl:if test="$docType != '1'">
							<td class="graphMain bordered">№ корректировки</td>
						</xsl:if>
						<td class="graphMain bordered">Признак<br/>отработки<br/>в предыдущих<br/>запросах</td>
					</tr>
					<xsl:for-each select="els_agr:PayableAmount">
						<xsl:sort select="els_agr:PaymentModeCode" data-type="text" order="ascending"/>
						<xsl:apply-templates select=".">
							<xsl:with-param name="docType" select="$docType"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="els_agr:AmountInfo">
			<div class="title marg-top">Суммы, списываемые с лицевого счета</div>
			<table class="bordered w180">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">КБК</td>
						<td class="graphMain bordered">Код<br/>вида<br/>платежа</td>
						<td class="graphMain bordered" width="15%">Сумма</td>
						<xsl:if test="$docType != '1'">
							<td class="graphMain bordered">№ корректировки</td>
						</xsl:if>
						<td class="graphMain bordered">Признак<br/>отработки<br/>в предыдущих<br/>запросах</td>
						<td class="graphMain bordered">Номер<br/>таможенной<br/>расписки<br/>при списании<br/>платежей<br/>за счет<br/>денежного<br/>залога</td>
						<td class="graphMain bordered">Идентификатор плательщика</td>
						<td class="graphMain bordered">Признак перерасчета</td>
						<td class="graphMain bordered">УИН</td>
					</tr>
					<xsl:for-each select="els_agr:AmountInfo">
						<xsl:sort select="els_agr:PaymentModeCode" data-type="text" order="ascending"/>
						<xsl:apply-templates select=".">
							<xsl:with-param name="docType" select="$docType"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="els_agr:DelayPaymentInfo">
			<div class="title marg-top">График начислений</div>
			<table class="bordered w180">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">№ п/п</td>
						<td class="graphMain bordered">Код вида платежа</td>
						<td class="graphMain bordered">Доля в процентах</td>
						<td class="graphMain bordered">Сумма</td>
						<td class="graphMain bordered">Дата начисления</td>
					</tr>
					<xsl:for-each select="els_agr:DelayPaymentInfo">
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</tbody>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа els_agr:DeclarantInfoType -->
	<xsl:template match="els_agr:DeclarantInfo">
		<table class="w180">
			<tr>
				<td class="annot graphMain" style="width:50%">Наименование организации / ФИО физического лица</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="els_agr:OrganizationName"/>
				</td>
			</tr>
		</table>
		<xsl:if test="els_agr:ShortName">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Краткое наименование организации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="els_agr:ShortName"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="els_agr:OrganizationLanguage">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Код языка для заполнения наименования</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="els_agr:OrganizationLanguage"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="els_agr:OKSM">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Буквенный код страны в соответствии с классификатором стран мира</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="els_agr:OKSM"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="els_agr:Classification">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Классификация лицевого счета: </td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="els_agr:Classification=0">
								<xsl:text>юридическое лицо</xsl:text>
							</xsl:when>
							<xsl:when test="els_agr:Classification=1">
								<xsl:text>физическое лицо</xsl:text>
							</xsl:when>
							<xsl:when test="els_agr:Classification=2">
								<xsl:text>ИП</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="els_agr:Classification"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="els_agr:INN">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">ИНН</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="els_agr:INN"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="els_agr:KPP">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">КПП</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="els_agr:KPP"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="els_agr:TaxpayerId">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор иностранного лица</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="els_agr:TaxpayerId"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="els_agr:OKTMO">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Код ОКТМО</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="els_agr:OKTMO"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="els_agr:Birthdate">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Дата рождения физического лица</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="els_agr:Birthdate" mode="russian_date"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="els_agr:Address"/>
		<xsl:if test="els_agr:Address">
			<div class="title marg-top">Адрес организации / физического лица</div>
		</xsl:if>
		<xsl:apply-templates select="els_agr:Address"/>
		<xsl:if test="els_agr:IdentityCard"/>
		<xsl:if test="els_agr:IdentityCard">
			<div class="title marg-top">Документ, удостоверяющий личность</div>
		</xsl:if>
		<xsl:apply-templates select="els_agr:IdentityCard"/>
	</xsl:template>
	<!-- Шаблон для типа els_agr:DelayPaymentInfoType -->
	<xsl:template match="els_agr:DelayPaymentInfo">
		<tr>
			<td class="graphMain bordered">
				<xsl:apply-templates select="els_agr:StageNumb"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="els_agr:PaymentModeCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="els_agr:Percent"/>
			</td>
			<td class="graphMain bordered" align="right">
				<xsl:apply-templates select="els_agr:Amount" mode="translate_number"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="els_agr:PayDate" mode="russian_date"/>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:CUDelayPaymentsType -->
	<xsl:template match="elspr:DelayPayments">
		<tr>
			<td class="graphMain bordered">
				<xsl:apply-templates select="catESAD_cu:PaymentModeCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="catESAD_cu:EndDate" mode="russian_date"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="catESAD_cu:PaymentSheduleDetails/catESAD_cu:ObjectOrdinal"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="catESAD_cu:PaymentSheduleDetails/catESAD_cu:EndDate" mode="russian_date"/>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа elspr:GoodsInfoType -->
	<xsl:template match="elspr:GoodsInfo">
		<tr>
			<td class="graphMain bordered">
				<xsl:apply-templates select="elspr:GoodsNumeric"/>
			</td>
			<td class="graphMain bordered">
				<xsl:for-each select="elspr:KDTInfo">
					<xsl:if test="position()!=1"><br/><br/></xsl:if>
					<xsl:text>Номер корректировки - </xsl:text>
					<xsl:choose>
						<xsl:when test="elspr:KTDNumber='0'">ДТ</xsl:when>
						<xsl:otherwise>
							<xsl:apply-templates select="elspr:KTDNumber"/>
						</xsl:otherwise>
					</xsl:choose>
					<br/>
					<xsl:text>Платежи:</xsl:text>
					<xsl:for-each select="elspr:PaymentDetails">
						<br/>
						<xsl:text>код вида платежа - </xsl:text>
						<xsl:apply-templates select="elspr:PaymentModeCode"/>
						<xsl:text>; сумма начисления - </xsl:text>
						<xsl:apply-templates select="elspr:PaymentAmount" mode="translate_number"/>
						<xsl:text>; способ уплаты - </xsl:text>
						<xsl:apply-templates select="elspr:PaymentCode"/>
					</xsl:for-each>
				</xsl:for-each>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="elspr:DecisionCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="elspr:DateInf" mode="russian_date"/>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:RUIdentityCardType -->
	<xsl:template match="els_agr:IdentityCard | elspr:IdentityCard">
		<xsl:if test="RUScat_ru:IdentityCardCode">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Код вида документа, удостоверяющего личность. Для РФ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="RUScat_ru:IdentityCardCode"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardName">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Краткое наименование документа, удостоверяющего личность</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="RUScat_ru:IdentityCardName"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardSeries">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Серия документа, удостоверяющего личность</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="RUScat_ru:IdentityCardSeries"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardNumber">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Номер документа, удостоверяющего личность</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="RUScat_ru:IdentityCardNumber"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardDate">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Дата выдачи документа, удостоверяющего личность</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="RUScat_ru:IdentityCardDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="RUScat_ru:DocValidityDate">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Дата окончания срока действия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="RUScat_ru:DocValidityDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="RUScat_ru:OrganizationName">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование организации, выдавшей документ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="RUScat_ru:OrganizationName"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="RUScat_ru:IssuerCode">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Код подразделения органа, выдавшего документ, удостоверяющий личность</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="RUScat_ru:IssuerCode"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="RUScat_ru:FullIdentityCardName">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование вида документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="RUScat_ru:FullIdentityCardName"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="RUScat_ru:AuthorityId">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Строка, идентифицирующая орган государственной власти государства-члена либо уполномоченную им организацию, выдавшую документ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="RUScat_ru:AuthorityId"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="RUScat_ru:CountryCode">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Кодовое обозначение страны</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="RUScat_ru:CountryCode"/>
					</td>
				</tr>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа elspr:PayerInfoType -->
	<xsl:template match="elspr:PayerInfo">
		<table class="w180">
			<tr>
				<td class="annot graphMain" style="width:50%">Наименование организации / ФИО физического лица</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="elspr:OrganizationName"/>
				</td>
			</tr>
		</table>
		<xsl:if test="elspr:ShortName">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Краткое наименование организации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="elspr:ShortName"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="elspr:OrganizationLanguage">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Код языка для заполнения наименования</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="elspr:OrganizationLanguage"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="elspr:OKSM">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Буквенный код страны в соответствии с классификатором стран мира</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="elspr:OKSM"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="elspr:Classification">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Классификация лицевого счета: </td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="elspr:Classification=0">
								<xsl:text>юридическое лицо</xsl:text>
							</xsl:when>
							<xsl:when test="elspr:Classification=1">
								<xsl:text>физическое лицо</xsl:text>
							</xsl:when>
							<xsl:when test="elspr:Classification=2">
								<xsl:text>ИП</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="elspr:Classification"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="elspr:INN">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">ИНН</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="elspr:INN"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="elspr:KPP">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">КПП</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="elspr:KPP"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="elspr:TaxpayerId">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор иностранного лица</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="elspr:TaxpayerId"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="elspr:OKTMO">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Код ОКТМО</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="elspr:OKTMO"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="elspr:Birthdate">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Дата рождения физического лица</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="elspr:Birthdate" mode="russian_date"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="elspr:Address"/>
		<xsl:if test="elspr:Address">
			<div class="title marg-top">Адрес организации / физического лица</div>
		</xsl:if>
		<xsl:apply-templates select="elspr:Address"/>
		<xsl:if test="elspr:IdentityCard"/>
		<xsl:if test="elspr:IdentityCard">
			<div class="title marg-top">Документ, удостоверяющий личность</div>
		</xsl:if>
		<xsl:apply-templates select="elspr:IdentityCard"/>
	</xsl:template>
	<!-- Шаблон для типа els_agr:ReqPayableAmountType -->
	<xsl:template match="els_agr:PayableAmount">
		<xsl:param name="docType"/>
		<tr>
			<td class="graphMain bordered">
				<xsl:apply-templates select="els_agr:BCC"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="els_agr:PaymentModeCode"/>
			</td>
			<td class="graphMain bordered" align="right">
				<xsl:apply-templates select="els_agr:Amount" mode="translate_number"/>
			</td>
			<xsl:if test="$docType != '1'">
				<td class="graphMain bordered">
					<xsl:apply-templates select="els_agr:AdjustDocNumber"/>
				</td>
			</xsl:if>
			<td class="graphMain bordered">
				<xsl:choose>
					<xsl:when test="els_agr:IsWorked='true' or els_agr:IsWorked='1'">
						<xsl:text>есть</xsl:text>
					</xsl:when>
					<xsl:otherwise>
						<xsl:text>нет</xsl:text>
					</xsl:otherwise>
				</xsl:choose>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа els_agr:RegistrationNumberType -->
	<xsl:template match="els_agr:PrecedingDocument">
		<tr>
			<td class="graphMain bordered">
				<xsl:apply-templates select="els_agr:CustomsCode"/>
				<xsl:text>/</xsl:text>
				<!--/td>
			<td class="graphMain bordered"-->
				<xsl:apply-templates select="els_agr:RegistrationDate" mode="gtd_date"/>
				<xsl:text>/</xsl:text>
				<!--/td>
			<td class="graphMain bordered"-->
				<xsl:apply-templates select="els_agr:DocNumber"/>
				<xsl:if test="els_agr:NumPP">
					<xsl:text>/</xsl:text>
					<xsl:apply-templates select="els_agr:NumPP"/>
				</xsl:if>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа els_agr:RegistrationNumberType -->
	<xsl:template match="els_agr:RegistrationNumber">
		<table class="w180">
			<tr>
				<td class="annot graphMain" style="width:50%">Рег. номер</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="els_agr:CustomsCode"/>
					<xsl:text>/</xsl:text>
					<xsl:apply-templates select="els_agr:RegistrationDate" mode="gtd_date"/>
					<xsl:text>/</xsl:text>
					<xsl:apply-templates select="els_agr:DocNumber"/>
					<xsl:if test="els_agr:NumPP">
						<xsl:text>/</xsl:text>
						<xsl:apply-templates select="els_agr:NumPP"/>
					</xsl:if>
				</td>
			</tr>
		</table>
	</xsl:template>
	<!-- Шаблон для типа els_agr:DocChargeInfoType -->
	<xsl:template match="elspr:DocChargeInfo">
		<xsl:if test="els_agr:RegistrationNumber">
			<div class="title marg-top">Регистрационный номер документа начислений</div>
		</xsl:if>
		<xsl:apply-templates select="els_agr:RegistrationNumber"/>
		<table class="w180">
			<tr>
				<td class="annot graphMain" style="width:50%">Тип документа начислений</td>
				<td class="value graphMain" style="width:50%">
					<xsl:choose>
						<xsl:when test="els_agr:DocumentChargeType=0">
							<xsl:text>ДТ</xsl:text>
						</xsl:when>
						<xsl:when test="els_agr:DocumentChargeType=1">
							<xsl:text>ТПО</xsl:text>
						</xsl:when>
						<xsl:when test="els_agr:DocumentChargeType=2">
							<xsl:text>ТР</xsl:text>
						</xsl:when>
						<xsl:when test="els_agr:DocumentChargeType=3">
							<xsl:text>Постановление об АП</xsl:text>
						</xsl:when>
						<xsl:when test="els_agr:DocumentChargeType=4">
							<xsl:text>МПО</xsl:text>
						</xsl:when>
						<xsl:when test="els_agr:DocumentChargeType=5">
							<xsl:text>Уголовное дело</xsl:text>
						</xsl:when>
						<xsl:when test="els_agr:DocumentChargeType=6">
							<xsl:text>Уголовное дело (штраф)</xsl:text>
						</xsl:when>
						<xsl:when test="els_agr:DocumentChargeType=7">
							<xsl:text>Постановление о распоряжении изъятым ищуществом</xsl:text>
						</xsl:when>
						<xsl:when test="els_agr:DocumentChargeType=8">
							<xsl:text>Расчеты таможенных платежей</xsl:text>
						</xsl:when>
						<xsl:when test="els_agr:DocumentChargeType=9">
							<xsl:text>Заявление о совершении операций с ТСМП</xsl:text>
						</xsl:when>
						<xsl:when test="els_agr:DocumentChargeType=10">
							<xsl:text>Документ уплаты</xsl:text>
						</xsl:when>
						<xsl:when test="els_agr:DocumentChargeType=11">
							<xsl:text>Заявление о зачете авансовых платежей в отношении товаров, перемещаемых трубопроводным транспортом</xsl:text>
						</xsl:when>
						<xsl:when test="els_agr:DocumentChargeType=12">
							<xsl:text>накладная реестра ЭГ</xsl:text>
						</xsl:when>
						<xsl:when test="els_agr:DocumentChargeType=13">
							<xsl:text>реестр ДТЭГ</xsl:text>
						</xsl:when>
						<xsl:when test="els_agr:DocumentChargeType=14">
							<xsl:text>возмещение причиненного ущерба</xsl:text>
						</xsl:when>
						<xsl:when test="els_agr:DocumentChargeType=15">
							<xsl:text>судебный штраф</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:apply-templates select="els_agr:DocumentChargeType"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
			</tr>
		</table>
		<xsl:if test="els_agr:DocumentChargeKind">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Вид документа начислений</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="els_agr:DocumentChargeKind=0 and els_agr:DocumentChargeType=0">
								<xsl:text>обычная</xsl:text>
							</xsl:when>
							<xsl:when test="els_agr:DocumentChargeKind=1 and els_agr:DocumentChargeType=0">
								<xsl:text>Временный ввоз</xsl:text>
							</xsl:when>
							<xsl:when test="els_agr:DocumentChargeKind=2 and els_agr:DocumentChargeType=0">
								<xsl:text>Временный вывоз</xsl:text>
							</xsl:when>
							<xsl:when test="els_agr:DocumentChargeKind=3 and els_agr:DocumentChargeType=0">
								<xsl:text>ВД</xsl:text>
							</xsl:when>
							<xsl:when test="els_agr:DocumentChargeKind=4 and els_agr:DocumentChargeType=0">
								<xsl:text>ПД</xsl:text>
							</xsl:when>
							<xsl:when test="els_agr:DocumentChargeKind=5 and els_agr:DocumentChargeType=0">
								<xsl:text>ПДЗ</xsl:text>
							</xsl:when>
							<xsl:when test="els_agr:DocumentChargeKind=0 and els_agr:DocumentChargeType=1">
								<xsl:text>ИМ</xsl:text>
							</xsl:when>
							<xsl:when test="els_agr:DocumentChargeKind=1 and els_agr:DocumentChargeType=1">
								<xsl:text>ИД</xsl:text>
							</xsl:when>
							<xsl:when test="els_agr:DocumentChargeKind=2 and els_agr:DocumentChargeType=1">
								<xsl:text>ИВ</xsl:text>
							</xsl:when>
							<xsl:when test="els_agr:DocumentChargeKind=3 and els_agr:DocumentChargeType=1">
								<xsl:text>ИЮ</xsl:text>
							</xsl:when>
							<xsl:when test="els_agr:DocumentChargeKind=4 and els_agr:DocumentChargeType=1">
								<xsl:text>ЭЮ</xsl:text>
							</xsl:when>
							<xsl:when test="els_agr:DocumentChargeKind=5 and els_agr:DocumentChargeType=1">
								<xsl:text>РЗ</xsl:text>
							</xsl:when>
							<xsl:when test="els_agr:DocumentChargeKind=6 and els_agr:DocumentChargeType=1">
								<xsl:text>СХ</xsl:text>
							</xsl:when>
							<xsl:when test="els_agr:DocumentChargeKind=7 and els_agr:DocumentChargeType=1">
								<xsl:text>УС</xsl:text>
							</xsl:when>
							<xsl:when test="els_agr:DocumentChargeKind=8 and els_agr:DocumentChargeType=1">
								<xsl:text>АК</xsl:text>
							</xsl:when>
							<xsl:when test="els_agr:DocumentChargeKind=9 and els_agr:DocumentChargeType=1">
								<xsl:text>РЕ</xsl:text>
							</xsl:when>
							<xsl:when test="els_agr:DocumentChargeKind=10 and els_agr:DocumentChargeType=1">
								<xsl:text>МИ</xsl:text>
							</xsl:when>
							<xsl:when test="els_agr:DocumentChargeKind=11 and els_agr:DocumentChargeType=1">
								<xsl:text>ДЗ</xsl:text>
							</xsl:when>
							<xsl:when test="els_agr:DocumentChargeKind=12 and els_agr:DocumentChargeType=1">
								<xsl:text>ПЛ</xsl:text>
							</xsl:when>
							<xsl:when test="els_agr:DocumentChargeKind=13 and els_agr:DocumentChargeType=1">
								<xsl:text>иной</xsl:text>
							</xsl:when>
							<xsl:when test="els_agr:DocumentChargeKind=0 and els_agr:DocumentChargeType=2">
								<xsl:text>Обычная</xsl:text>
							</xsl:when>
							<xsl:when test="els_agr:DocumentChargeKind=1 and els_agr:DocumentChargeType=2">
								<xsl:text>ГО</xsl:text>
							</xsl:when>
							<xsl:when test="els_agr:DocumentChargeKind=0 and els_agr:DocumentChargeType=8">
								<xsl:text>юр.лицо</xsl:text>
							</xsl:when>
							<xsl:when test="els_agr:DocumentChargeKind=1 and els_agr:DocumentChargeType=8">
								<xsl:text>физ.лицо</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:apply-templates select="els_agr:DocumentChargeKind"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
		</xsl:if>
		<table class="w180">
			<tr>
				<td class="annot graphMain" style="width:50%">Cостояние ДН</td>
				<td class="value graphMain" style="width:50%">
					<xsl:choose>
						<xsl:when test="els_agr:DocumentStatus=0">Не зарегистрирован</xsl:when>
						<xsl:when test="els_agr:DocumentStatus=1">Оформляется</xsl:when>
						<xsl:when test="els_agr:DocumentStatus=2">Оформлен</xsl:when>
						<xsl:when test="els_agr:DocumentStatus=3">Аннулирован</xsl:when>
						<xsl:when test="els_agr:DocumentStatus=4">Выпущен</xsl:when>
						<xsl:when test="els_agr:DocumentStatus=5">Отозвано / Отказано в выпуске</xsl:when>
						<xsl:when test="els_agr:DocumentStatus=6">Признание безнадежной</xsl:when>
						<xsl:when test="els_agr:DocumentStatus=7">Исключение</xsl:when>
						<xsl:when test="els_agr:DocumentStatus=8">Восстановлена задолженность</xsl:when>
						<xsl:when test="els_agr:DocumentStatus=9">Отозвано</xsl:when>
						<xsl:when test="els_agr:DocumentStatus=10">Отказано в выпуске</xsl:when>
						<xsl:when test="els_agr:DocumentStatus=11">Выпущено, разные решения</xsl:when>
						<xsl:otherwise>
							<xsl:apply-templates select="els_agr:DocumentStatus"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
			</tr>
		</table>
		<xsl:if test="els_agr:ConfirmationDocument">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Документ-основание</td>
					<td class="value graphMain" style="width:50%">
						<xsl:for-each select="els_agr:ConfirmationDocument">
							<xsl:if test="position()!=1">
								<xsl:text>, </xsl:text>
							</xsl:if>
							<xsl:apply-templates mode="doc" select="."/>
						</xsl:for-each>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="elspr:DocRelease">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Дата и время выпуска документа начисления</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="elspr:DocRelease"/>
						</xsl:call-template>
						<xsl:text> </xsl:text>
						<xsl:value-of select="substring(elspr:DocRelease, 12, 5)"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="els_agr:CustomsProcedure">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Таможенная процедура</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="els_agr:CustomsProcedure"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="els_agr:FinalDeclarationIndicator">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">ДТ является последней полной таможенной декларацией</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="els_agr:FinalDeclarationIndicator='true' or els_agr:FinalDeclarationIndicator=1">
								<xsl:text>да</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:text>нет</xsl:text>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="els_agr:PaymentDate">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Дата окончания срока добровольной уплаты</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="els_agr:PaymentDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="els_agr:LowDate">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Дата вступления ДН в законную силу</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="els_agr:LowDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="els_agr:IssueDate">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Дата выпуска ДН</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="els_agr:IssueDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="els_agr:ArchID">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор архива</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="els_agr:ArchID"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="els_agr:ArchDocID">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор ДН в архиве декларанта</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="els_agr:ArchDocID"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="elspr:TSMPInfo">
			<table class="w180">
				<tr>
					<td class="annot graphMain" style="width:50%">Сведения о заявлениях об операциях с ТСМП</td>
					<td class="value graphMain" style="width:50%">
						<xsl:for-each select="elspr:TSMPInfo">
							<xsl:apply-templates select="."/>
							<xsl:if test="position()!=last()">; </xsl:if>
						</xsl:for-each>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="elspr:GoodsInfo">
			<div class="title marg-top">Сведения о товарах</div>
			<table class="bordered w180">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered" width="5%">Номер товара</td>
						<td class="graphMain bordered" width="75%">Сведения о платежах в ДТ/КДТ</td>
						<td class="graphMain bordered" width="10%">Код решения о выпуске</td>
						<td class="graphMain bordered" width="10%">Дата решения о выпуске</td>
					</tr>
					<xsl:for-each select="elspr:GoodsInfo">
						<xsl:sort case-order="lower-first" data-type="number" order="ascending" select="elspr:GoodsNumeric"/>
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="elspr:PayerInfo"/>
		<xsl:if test="elspr:PayerInfo">
			<div class="title marg-top">Сведения о плательщике</div>
		</xsl:if>
		<xsl:apply-templates select="elspr:PayerInfo"/>
		<xsl:if test="els_agr:DeclarantInfo"/>
		<xsl:if test="els_agr:DeclarantInfo">
			<div class="title marg-top">Сведения о декларанте</div>
		</xsl:if>
		<xsl:apply-templates select="els_agr:DeclarantInfo"/>
		<xsl:if test="els_agr:BrokerInfo"/>
		<xsl:if test="els_agr:BrokerInfo">
			<div class="title marg-top">Сведения о таможенном представителе</div>
		</xsl:if>
		<xsl:apply-templates select="els_agr:BrokerInfo"/>
		<xsl:if test="els_agr:DclPaymentInfo">
			<div class="title marg-top">Сведения о платежах по ДН</div>
		</xsl:if>
		<xsl:apply-templates select="els_agr:DclPaymentInfo"/>
		<xsl:if test="els_agr:AdjustmentInfo">
			<xsl:variable name="docChargeType" select="els_agr:DocumentChargeType"/>
			<xsl:variable name="rowspan">
				<xsl:choose>
					<xsl:when test="$docChargeType != 0">1</xsl:when>
					<xsl:otherwise>2</xsl:otherwise>
				</xsl:choose>
			</xsl:variable>
			<div class="title marg-top">Сведения о корректировках ДН</div>
			<table class="bordered w180">
				<tbody>
					<tr class="title">
						<td rowspan="{$rowspan}" class="graphMain bordered">Номер корректировки</td>
						<td rowspan="{$rowspan}" class="graphMain bordered">Дата составления / регистрации корректировки</td>
						<xsl:if test="//els_agr:ReceiveDate">
							<td rowspan="{$rowspan}" class="graphMain bordered">Дата получения корректировки от декларанта</td>
						</xsl:if>
						<xsl:if test="//els_agr:DecisionDate">
							<td rowspan="{$rowspan}" class="graphMain bordered">Дата решения таможенного органа о внесении изменений (дополнений) в сведения, заявленные в ДТ</td>
						</xsl:if>
						<td rowspan="{$rowspan}" class="graphMain bordered">Лицо, составившее корректировку</td>
						<xsl:if test="//els_agr:CustomsPerson">
							<td rowspan="{$rowspan}" class="graphMain bordered">ФИО должностного лица ТО (инспектора)</td>
						</xsl:if>
						<xsl:if test="$docChargeType = '0'">
							<td colspan="8" class="graphMain bordered">Код изменений гр 45а</td>
						</xsl:if>
						<td rowspan="{$rowspan}" class="graphMain bordered">Код ТО, сформировавшего КДТ/проект</td>
						<td rowspan="{$rowspan}" class="graphMain bordered">Код структурного подразделения, сформировавшего КДТ/проект</td>
						<td rowspan="{$rowspan}" class="graphMain bordered">Код причины корректировки</td>
						<td rowspan="{$rowspan}" class="graphMain bordered">Код основания внесения изменений в ДТ</td>
						<xsl:if test="//els_agr:CourtOrderNumber">
							<td rowspan="{$rowspan}" class="graphMain bordered">Номер судебного акта</td>
						</xsl:if>
						<xsl:if test="//els_agr:CourtOrderDate">
							<td rowspan="{$rowspan}" class="graphMain bordered">Дата судебного акта</td>
						</xsl:if>
					</tr>
					<xsl:if test="$docChargeType = '0'">
						<tr valign="top">
							<td class="graphMain bordered">Графа 45а. Элемент 1. Этап внесения изменений и (или) дополнений в сведения, указанных в ДТ</td>
							<td class="graphMain bordered">Графа 45а. Элемент 2. Обстоя-<br/>тельства, послужившие основанием для  внесения изменений и (или) дополнений в сведения, указанных в ДТ</td>
							<td class="graphMain bordered">Графа 45а. Элемент 3. Изменение и (или) дополнение сведений, указанных в ДТ, в отношении количества (веса) товаров</td>
							<td class="graphMain bordered">Графа 45а. Элемент 4. Изменение и (или) дополнение сведений , указанных в ДТ, о стране происхож-<br/>дения товаров и (или) тарифных преференциях</td>
							<td class="graphMain bordered">Графа 45а. Элемент 5. Изменение сведений, указанных в ДТ,  в отношении классифика-<br/>ционного кода товара по ТН ВЭД ЕАЭС</td>
							<td class="graphMain bordered">Графа 45а. Элемент 6. Изменение и (или) дополнение сведений, указанных в ДТ, в отношении таможенной стоимости товаров</td>
							<td class="graphMain bordered">Графа 45а. Элемент 7. Изменение и (или) дополнение сведений, указанных в ДТ, в отношении исчисленных (уплаченных) таможенных, иных платежей</td>
							<td class="graphMain bordered">Графа 45а. Элемент 8. Изменение и (или) дополнение иных сведений, указанных в ДТ</td>
						</tr>
					</xsl:if>
					<xsl:for-each select="els_agr:AdjustmentInfo">
						<xsl:apply-templates select=".">
							<xsl:with-param name="docChargeType" select="$docChargeType"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</xsl:if>
	</xsl:template>
	<xsl:template match="*" mode="doc">
		<xsl:apply-templates select="cat_ru:PrDocumentName"/>
		<xsl:if test="cat_ru:PrDocumentNumber">
			<xsl:text> № </xsl:text>
			<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
		</xsl:if>
		<xsl:if test="cat_ru:PrDocumentDate">
			<xsl:text> от </xsl:text>
			<xsl:apply-templates mode="russian_date" select="cat_ru:PrDocumentDate"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа elspr:TSMPInfoType-->
	<xsl:template match="elspr:TSMPInfo">
		<xsl:apply-templates select="elspr:TSMPRegNum/cat_ru:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="elspr:TSMPRegNum/cat_ru:RegistrationDate" mode="gtd_date"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="elspr:TSMPRegNum/cat_ru:GTDNumber"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="elspr:TSMPNumPP"/>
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
	<xsl:template name="gtd_date">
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
	<xsl:template match="//*[local-name()='ELSDclPaymentRequest']//*" priority="-1">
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
	<xsl:template match="*" mode="gtd_date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="gtd_date">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="time">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:value-of select="substring(., 1, 8)"/>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="translate_number">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<!--xsl:value-of select="translate(.,'.', ',')"/-->
			<xsl:value-of select="format-number(., '0,00', 'format1')"/>
		</element>
	</xsl:template>
</xsl:stylesheet>
