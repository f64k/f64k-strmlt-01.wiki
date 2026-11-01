<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:els_agr="urn:customs.ru:Information:ELSDocuments:ELSAggregateTypes:5.27.0" xmlns:elspd="urn:customs.ru:Information:ELSDocuments:ELSPaymentDocument:5.27.0">
	<xsl:decimal-format name="format1" decimal-separator="," grouping-separator=":"/>
	<xsl:param name="BusinessProcessType"/>

	<!-- Шаблон для типа ELSPaymentDocumentType -->
	<xsl:template match="elspd:ELSPaymentDocument">
		<html>
			<head>
				<style>
									body {
									background: #cccccc;
									font-family: Arial;
									}

									div
									{
									white-space: nowrap;
									}

									div.page {
									width: 277mm; /*190mm;*/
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
									border: 1px solid gray;
									}

									.graph {
									font-family: Arial;
									font-size: 10pt;
									}

									.value
									{
									border-bottom: solid 1px black;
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
									}
									td.value.graphMain
									{
									vertical-align:bottom;
									}
								</style>
			</head>
			<body>
				<div class="page">
					<table class="w190">
						<tbody>
							<tr>
								<td align="center" class="graphMain">
									<font size="4">
										<b>Состояние расчетов по 
											<xsl:choose>
												<xsl:when test="$BusinessProcessType = 'TPO'">ТПО</xsl:when>
												<xsl:otherwise>ДН</xsl:otherwise>
											</xsl:choose>
										</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<!--table class="w190">
						<tr>
							<td class="annot graphMain" style="width:50%">Уникальный идентификатор документа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="cat_ru:DocumentID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="cat_ru:RefDocumentID">
						<table class="w190">
							<tr>
								<td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="cat_ru:RefDocumentID"/>
								</td>
							</tr>
						</table>
					</xsl:if-->
					<xsl:apply-templates select="elspd:ELSPaymentDocuments"/>
				</div>
			</body>
		</html>
	</xsl:template>
	<xsl:template match="elspd:ELSPaymentDocuments">
		<div class="title marg-top" style="width: 100%; background-color: #ccc;">Состояние расчетов по документам начисления # <xsl:value-of select="position()"/></div>
		<xsl:if test="elspd:RegistrationNumber">
			<xsl:choose>
				<xsl:when test="$BusinessProcessType = 'TPO'">
					<div class="title marg-top">Регистрационный номер ТПО</div>
				</xsl:when>
				<xsl:otherwise>
					<div class="title marg-top">Регистрационный номер ДТ/справочный номер ТПО/справочный номер ТР / номер МПО</div>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:if>
		<xsl:apply-templates select="elspd:RegistrationNumber"/>
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Состояние ДН</td>
				<td class="value graphMain" style="width:50%">
					<xsl:choose>
						<xsl:when test="elspd:DocumentStatus=0">Не зарегистрирован</xsl:when>
						<xsl:when test="elspd:DocumentStatus=1">Оформляется</xsl:when>
						<xsl:when test="elspd:DocumentStatus=2">Оформлен/Действует</xsl:when>
						<xsl:when test="elspd:DocumentStatus=3">Аннулирован</xsl:when>
						<xsl:when test="elspd:DocumentStatus=4">Выпущен</xsl:when>
						<xsl:when test="elspd:DocumentStatus=5">Отозван / Отказ в выпуске</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="elspd:DocumentStatus"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
			</tr>
		</table>
		<xsl:if test="elspd:ProccessStatus">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Статус выполнения запроса</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="elspd:ProccessStatus=0">
								<xsl:text>выполнен полностью</xsl:text>
							</xsl:when>
							<xsl:when test="elspd:ProccessStatus=1">
								<xsl:text>не выполнен</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="elspd:ProccessStatus"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="elspd:DclPaymentInfo">
			<div class="title marg-top">Сведения о платежах по ДН</div>
		</xsl:if>
		<xsl:apply-templates select="elspd:DclPaymentInfo"/>
	</xsl:template>
	<!-- Шаблон для типа els_agr:AccPaymentAmountType -->
	<xsl:template match="els_agr:AmountInfo">
		<tr>
			<td class="graphMain bordered">
				<xsl:value-of select="els_agr:BCC"/>
			</td>
			<td class="graphMain bordered" align="center">
				<xsl:value-of select="els_agr:PaymentModeCode"/>
			</td>
			<td class="graphMain bordered" align="right">
				<xsl:if test="els_agr:Amount">
					<xsl:value-of select="format-number(els_agr:Amount, '0,00', 'format1')"/>
				</xsl:if>
			</td>
			<!--xsl:if test="$BusinessProcessType != 'TPO'"-->
				<td class="graphMain bordered">
					<xsl:value-of select="els_agr:AdjustDocNumber"/>
				</td>
			<!--/xsl:if-->
			<td class="graphMain bordered">
				<xsl:choose>
					<xsl:when test="els_agr:IsWorked='true'">
						<xsl:text>есть</xsl:text>
					</xsl:when>
					<xsl:otherwise>
						<xsl:text>нет</xsl:text>
					</xsl:otherwise>
				</xsl:choose>
			</td>
			<td class="graphMain bordered">
				<xsl:for-each select="els_agr:CustomsReceipt">
					<xsl:value-of select="."/>
					<xsl:if test="position()!=last()">
						<xsl:text>, </xsl:text>
					</xsl:if>
				</xsl:for-each>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="els_agr:PayerID"/>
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
				<xsl:value-of select="els_agr:UIN"/>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа els_agr:DelayPaymentInfoType -->
	<xsl:template match="els_agr:DelayPaymentInfo">
		<tr>
			<td class="graphMain bordered">
				<xsl:value-of select="els_agr:StageNumb"/>
			</td>
			<td class="graphMain bordered" align="center">
				<xsl:value-of select="els_agr:PaymentModeCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="els_agr:Percent"/>
			</td>
			<td class="graphMain bordered" align="right">
				<xsl:if test="els_agr:Amount">
					<xsl:value-of select="format-number(els_agr:Amount, '0,00', 'format1')"/>
				</xsl:if>
			</td>
			<td class="graphMain bordered">
				<xsl:call-template name="russian_date">
					<xsl:with-param name="dateIn" select="els_agr:PayDate"/>
				</xsl:call-template>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа els_agr:ReqPayableAmountType -->
	<xsl:template match="els_agr:PayableAmount">
		<tr>
			<td class="graphMain bordered">
				<xsl:value-of select="els_agr:BCC"/>
			</td>
			<td class="graphMain bordered" align="center">
				<xsl:value-of select="els_agr:PaymentModeCode"/>
			</td>
			<td class="graphMain bordered" align="right">
				<!--xsl:value-of select="translate(els_agr:Amount, '.', ',')"/-->
				<xsl:if test="els_agr:Amount">
					<xsl:value-of select="format-number(els_agr:Amount, '0,00', 'format1')"/>
				</xsl:if>
			</td>
			<!--xsl:if test="$BusinessProcessType != 'TPO'"-->
				<td class="graphMain bordered">
					<xsl:value-of select="els_agr:AdjustDocNumber"/>
				</td>
			<!--/xsl:if-->
			<td class="graphMain bordered">
				<xsl:choose>
					<xsl:when test="els_agr:IsWorked='true'">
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
				<xsl:value-of select="els_agr:CustomsCode"/>
				<xsl:text>/</xsl:text>
				<!--/td>
			<td class="graphMain bordered"-->
				<xsl:call-template name="num_date">
					<xsl:with-param name="dateIn" select="els_agr:RegistrationDate"/>
				</xsl:call-template>
				<xsl:text>/</xsl:text>
				<!--/td>
			<td class="graphMain bordered"-->
				<xsl:value-of select="els_agr:DocNumber"/>
				<xsl:if test="els_agr:NumPP">
					<xsl:text>/</xsl:text>
					<xsl:value-of select="els_agr:NumPP"/>
				</xsl:if>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа els_agr:DclPaymentInfoType -->
	<xsl:template match="elspd:DclPaymentInfo">
		<xsl:if test="els_agr:PrecedingDocument">
			<div class="title marg-top">Предшествующие ДН</div>
			<table class="bordered w190">
				<tbody>
					<!--tr class="title">
						<td class="graphMain bordered">Код таможенного органа</td>
						<td class="graphMain bordered">Дата регистрации документа.</td>
						<td class="graphMain bordered">Порядковый (регистрационный) номер ДТ/ регистрационный номер (серия, типографский номер) ТПО/ типографский номер ТР / номер МПО</td>
					</tr-->
					<xsl:for-each select="els_agr:PrecedingDocument">
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="els_agr:PayableAmount">
			<div class="title marg-top">Суммы, подлежащие уплате</div>
			<table class="bordered" style="width:150mm;">
				<tbody>
					<tr class="title" valign="top" align="center">
						<td class="graphMain bordered" width="20%">КБК</td>
						<td class="graphMain bordered">Код<br/>вида<br/>платежа</td>
						<td class="graphMain bordered" width="20%">Сумма</td>
						<!--xsl:if test="$BusinessProcessType != 'TPO'"-->
						<td class="graphMain bordered" width="5%">Номер<br/>коррек-<br/>тировки</td>
						<!--/xsl:if-->
						<td class="graphMain bordered" width="25%">Признак отработки в предыдущих запросах /<br/>Успешной отработки последнего запроса</td>
					</tr>
					<xsl:for-each select="els_agr:PayableAmount">
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="els_agr:AmountInfo">
			<div class="title marg-top">Суммы, списываемые с лицевого счета</div>
			<table class="bordered w190">
				<tbody>
					<tr class="title" valign="top" align="center">
						<td class="graphMain bordered">КБК</td>
						<td class="graphMain bordered">Код вида платежа</td>
						<td class="graphMain bordered" width="15%">Сумма</td>
						<!--xsl:if test="$BusinessProcessType != 'TPO'"-->
						<td class="graphMain bordered">Номер<br/>коррек-<br/>тировки</td>
						<!--/xsl:if-->
						<td class="graphMain bordered">Признак<br/>отработки<br/>в предыдущих<br/>запросах/<br/>Успешной<br/>отработки<br/>последнего<br/>запроса</td>
						<td class="graphMain bordered">Номер<br/>таможенной<br/>расписки<br/>при списании<br/>платежей<br/>за счет<br/>денежного<br/>залога</td>
						<td class="graphMain bordered">Иденти-<br/>фикатор<br/>плательщика</td>
						<td class="graphMain bordered">Признак перезачета</td>
						<td class="graphMain bordered">УИН</td>
					</tr>
					<xsl:for-each select="els_agr:AmountInfo">
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="els_agr:DelayPaymentInfo">
			<div class="title marg-top">График начислений</div>
			<table class="bordered w190">
				<tbody>
					<tr class="title" valign="top" align="center">
						<td class="graphMain bordered">№ п/п</td>
						<td class="graphMain bordered">Код вида платежа</td>
						<td class="graphMain bordered">Доля процентов</td>
						<td class="graphMain bordered" width="20%">Сумма</td>
						<td class="graphMain bordered">Дата начисления</td>
					</tr>
					<xsl:for-each select="els_agr:DelayPaymentInfo">
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</tbody>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа els_agr:RegistrationNumberType -->
	<xsl:template match="elspd:RegistrationNumber">
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Рег. номер</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="els_agr:CustomsCode"/>
					<xsl:text>/</xsl:text>
					<!--/td>
			</tr>
		</table>
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Дата регистрации документа.</td>
				<td class="value graphMain" style="width:50%"-->
					<xsl:call-template name="num_date">
						<xsl:with-param name="dateIn" select="els_agr:RegistrationDate"/>
					</xsl:call-template>
					<xsl:text>/</xsl:text>
					<!--/td>
			</tr>
		</table>
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Порядковый (регистрационный) номер ДТ/ регистрационный номер (серия, типографский номер) ТПО/ типографский номер ТР / номер МПО</td>
				<td class="value graphMain" style="width:50%"-->
					<xsl:value-of select="els_agr:DocNumber"/>
					<xsl:if test="els_agr:NumPP">
						<xsl:text>/</xsl:text>
						<xsl:value-of select="els_agr:NumPP"/>
					</xsl:if>
				</td>
			</tr>
		</table>
	</xsl:template>
	<xsl:template name="num_date">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>
				<xsl:text/>
				<xsl:value-of select="substring($dateIn,6,2)"/>
				<xsl:text/>
				<xsl:value-of select="substring($dateIn,3,2)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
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
