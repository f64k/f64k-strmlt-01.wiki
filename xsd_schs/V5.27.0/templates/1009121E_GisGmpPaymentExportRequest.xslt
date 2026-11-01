<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:pe_req="urn:customs.ru:Information:SQDocuments:GisGmpPaymentExportRequest:5.24.0">
	<!-- Шаблон для типа GisGmpPaymentExportRequestType -->
	<xsl:template match="pe_req:GisGmpPaymentExportRequest">
		<xsl:param name="w" select="190"/>
		<html>
			<head>
				<style>
					body
					{background: #cccccc;}

					div
					{white-space: normal;}

					div.page
					{margin: 10px auto;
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
					{border: 1px solid windowtext;}

					.value
					{border-bottom: solid 1px black;
					font-family: Arial;
					font-size: 11pt;
					font-style: italic;}

					.annot
					{font-family: Arial;
					font-size: 11pt;}

					.title
					{font-weight:bold;
					font-family: Arial;
					font-size: 11pt;}

					tr.title td
					{font-weight:bold;
					font-family: Arial;
					font-size: 9pt;}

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
				<div class="page" style="width: {$w}mm;">
					<table>
						<tbody>
							<tr>
								<td align="center" class="title">
									<font size="4">
										<b>Экспорт платежей (запрос)</b>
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
					<xsl:if test="pe_req:ReqPaging">
						<div class="title marg-top">Параметры постраничной выдачи</div>
						<div>
							<xsl:apply-templates select="pe_req:ReqPaging">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Тип запроса</td>
							<td class="value graphMain" style="width:50%">
								<xsl:choose>
									<xsl:when test="pe_req:GisGmpEPRequestKind='PAYMENT'">
										<xsl:text>все активные (неаннулированные) платежи</xsl:text>
									</xsl:when>
									<xsl:when test="pe_req:GisGmpEPRequestKind='PAYMENTMODIFIED'">
										<xsl:text>все платежи, имеющие статус уточнения (ChangeStatus@meaning имеет значение «2») или статус аннулирования (ChangeStatus@meaning имеет значение «3»)</xsl:text>
									</xsl:when>
									<xsl:when test="pe_req:GisGmpEPRequestKind='PAYMENTUNMATCHED'">
										<xsl:text>все активные (неаннулированные) платежи, которым в системе не поставлена в соответствие (не создана) ни одна квитанция</xsl:text>
									</xsl:when>
									<xsl:when test="pe_req:GisGmpEPRequestKind='PAYMENTCANCELLED'">
										<xsl:text>аннулированные платежи (ChangeStatus@meaning имеет значение «3»)</xsl:text>
									</xsl:when>
									<xsl:when test="pe_req:GisGmpEPRequestKind='PAYMENTMAINCHARGE'">
										<xsl:text>запрос платежей по связанным начислениям (используется только ФССП)</xsl:text>
									</xsl:when>
									<xsl:when test="pe_req:GisGmpEPRequestKind='PAYMENT-PART-SERVICE'">
										<xsl:text>запрос неаннулированных платежей, содержащих дополнительную информацию о частичном предоставлении услуги</xsl:text>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="pe_req:GisGmpEPRequestKind"/>
									</xsl:otherwise>
								</xsl:choose>
							</td>
						</tr>
					</table>
					<xsl:if test="pe_req:OriginatorID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">УРН участника косвенного взаимодействия, сформировавшего запрос</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="pe_req:OriginatorID"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="pe_req:Conditions">
						<div class="title marg-top">Условие для получения сущностей из ГИС ГМП</div>
						<div>
							<xsl:apply-templates select="pe_req:Conditions">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа pe_req:BeneficiaryType -->
	<xsl:template match="pe_req:Beneficiary">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="pe_req:INN"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="pe_req:KPP"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа pe_req:ChargesConditionsType -->
	<xsl:template match="pe_req:Charges">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">УИН</td>
					<td class="graphMain value" style="width:50%">
						<xsl:for-each select="pe_req:SupplierBillID">
							<xsl:value-of select="."/>
							<xsl:if test="position()!=last()">
								<xsl:text>, </xsl:text>
							</xsl:if>
						</xsl:for-each>
					</td>
				</tr>
			</table>
			<xsl:if test="pe_req:PaymentMethod">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Способ оплаты</td>
						<td class="graphMain value" style="width:50%">
							<xsl:choose>
								<xsl:when test="pe_req:PaymentMethod='1'">Оплата начисления через СБП</xsl:when>
								<xsl:otherwise>Оплата начисления не через СБП</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="pe_req:TimeInterval">
				<div class="title marg-top">Временной интервал, за который запрашивается информация из ГИС ГМП</div>
				<div>
					<xsl:apply-templates select="pe_req:TimeInterval">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа pe_req:ConditionsType -->
	<xsl:template match="pe_req:Conditions">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="pe_req:Charges">
				<div class="title marg-top">Условия для получения извещений о приеме к исполнению распоряжений по УИН с указанием дополнительных параметров (при необходимости)</div>
				<div>
					<xsl:apply-templates select="pe_req:Charges">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="pe_req:Payers">
				<div class="title marg-top">Условия для получения извещений о приеме к исполнению распоряжений по идентификатору плательщика с указанием дополнительных параметров (при необходимости)</div>
				<div>
					<xsl:apply-templates select="pe_req:Payers">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="pe_req:Payments">
				<div class="title marg-top">Условия для получения извещений о приеме к исполнению распоряжений по УИП</div>
				<div>
					<xsl:apply-templates select="pe_req:Payments">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="pe_req:Time">
				<div class="title marg-top">Условия для получения извещений о приеме к исполнению распоряжений за временной интервал с указанием дополнительных параметров (при необходимости)</div>
				<div>
					<xsl:apply-templates select="pe_req:Time">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа pe_req:PayersConditionsType -->
	<xsl:template match="pe_req:Payers">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:choose>
				<xsl:when test="pe_req:PayerIdentifier">
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Идентификатор плательщика</td>
							<td class="graphMain value" style="width:50%">
								<xsl:for-each select="pe_req:PayerIdentifier">
									<xsl:value-of select="."/>
									<xsl:if test="position()!=last()">
										<xsl:text>, </xsl:text>
									</xsl:if>
								</xsl:for-each>
							</td>
						</tr>
					</table>
				</xsl:when>
				<xsl:when test="pe_req:PayerINN">
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">ИНН юридического лица</td>
							<td class="graphMain value" style="width:50%">
								<xsl:for-each select="pe_req:PayerINN">
									<xsl:value-of select="."/>
									<xsl:if test="position()!=last()">
										<xsl:text>, </xsl:text>
									</xsl:if>
								</xsl:for-each>
							</td>
						</tr>
					</table>
				</xsl:when>
			</xsl:choose>
			<xsl:if test="pe_req:TimeInterval">
				<div class="title marg-top">Временной интервал, за который запрашивается информация из ГИС ГМП</div>
				<div>
					<xsl:apply-templates select="pe_req:TimeInterval">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="pe_req:KBK">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Перечень КБК</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="pe_req:KBK">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="pe_req:Beneficiary">
				<div class="title marg-top">Идентификация получателя средств</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">ИНН получателя средств</td>
							<td class="graphMain bordered">КПП получателя средств</td>
						</tr>
						<xsl:for-each select="pe_req:Beneficiary">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа pe_req:PaymentsConditionsType -->
	<xsl:template match="pe_req:Payments">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">УИП</td>
					<td class="graphMain value" style="width:50%">
						<xsl:for-each select="pe_req:PaymentId">
							<xsl:value-of select="."/>
							<xsl:if test="position()!=last()">
								<xsl:text>, </xsl:text>
							</xsl:if>
						</xsl:for-each>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа pe_req:ReqPagingType -->
	<xsl:template match="pe_req:ReqPaging">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер страницы выдачи</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="pe_req:PageNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Количество элементов на странице выдачи</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="pe_req:PageLength"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа pe_req:TimeConditionsType -->
	<xsl:template match="pe_req:Time">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="pe_req:TimeInterval">
				<div class="title marg-top">Временной интервал, за который запрашивается информация из ГИС ГМП</div>
				<div>
					<xsl:apply-templates select="pe_req:TimeInterval">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="pe_req:Beneficiary">
				<div class="title marg-top">Идентификация получателя средств</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">ИНН получателя средств</td>
							<td class="graphMain bordered">КПП получателя средств</td>
						</tr>
						<xsl:for-each select="pe_req:Beneficiary">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="pe_req:KBK">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">КБК</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="pe_req:KBK">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа pe_req:TimeslotType -->
	<xsl:template match="pe_req:TimeInterval">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Начальная дата временного интервала запроса</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="pe_req:StartDate"/>
						</xsl:call-template>
						<xsl:text> </xsl:text>
						<xsl:value-of select="substring(pe_req:StartDate, 12, 8)"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Конечная дата временного интервала запроса</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="pe_req:EndDate"/>
						</xsl:call-template>
						<xsl:text> </xsl:text>
						<xsl:value-of select="substring(pe_req:EndDate, 12, 8)"/>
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
</xsl:stylesheet>
