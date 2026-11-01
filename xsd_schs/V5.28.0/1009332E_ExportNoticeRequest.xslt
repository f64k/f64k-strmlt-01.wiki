<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:enrq="urn:customs.ru:Information:SQDocuments:ExportNoticeRequest:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0">
	<!-- Шаблон для типа ExportNoticeRequestType -->
	<xsl:template match="enrq:ExportNoticeRequest">
		<xsl:param name="w" select="190"/>
		<html>
			<head>
				<style>
                  body {
                  background: #cccccc;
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
										<b>Запрос на предоставление из ГИС ГМП уведомлений по подписке</b>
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
								<xsl:apply-templates select="cat_ru:DocumentID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="cat_ru:RefDocumentID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="cat_ru:RefDocumentID"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Идентификатор запроса</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="enrq:Id"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата и время формирования сообщения</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="enrq:Timestamp" mode="russian_date"/>
								<xsl:text> </xsl:text>
								<xsl:value-of select="substring(enrq:Timestamp, 12,8)"/>
							</td>
						</tr>
					</table>
					<xsl:if test="enrq:Destination">
						<div class="title marg-top">Идентификаторы получателя уведомлений по подписке</div>
						<div>
							<xsl:apply-templates select="enrq:Destination">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="enrq:NoticeCharge">
						<div class="title marg-top">Уведомления о начислении, уточнении или аннулировании начисления</div>
						<xsl:for-each select="enrq:NoticeCharge">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</xsl:if>
					<xsl:if test="enrq:NoticePayment">
						<div class="title marg-top">Уведомления о поступившем платеже, уточнении или аннулировании платежа</div>
						<xsl:for-each select="enrq:NoticePayment">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</xsl:if>
					<xsl:if test="enrq:NoticeQuittance">
						<div class="title marg-top">Уведомления о формировании квитанции</div>
						<xsl:for-each select="enrq:NoticeQuittance">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</xsl:if>
					<xsl:if test="enrq:NoticeRuling">
						<div class="title marg-top">Уведомление о поступившем извещении о постановлении</div>
						<xsl:for-each select="enrq:NoticeRuling">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</xsl:if>
					<xsl:if test="enrq:NoticeChargeExecutive">
						<div class="title marg-top">Уведомления о неуплате начисления в установленный законодательством срок</div>
						<xsl:for-each select="enrq:NoticeChargeExecutive">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</xsl:if>
					<xsl:if test="enrq:NoticeIncome">
						<div class="title marg-top">Уведомления о поступившем зачислении, уточнении или аннулировании зачисления</div>
						<xsl:for-each select="enrq:NoticeIncome">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</xsl:if>
					<xsl:if test="enrq:NoticeParticipant">
						<div class="title marg-top">Уведомление об изменении или регистрации косвенных участников взаимодействия</div>
						<xsl:for-each select="enrq:NoticeParticipant">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</xsl:if>
					<xsl:if test="enrq:NoticeAcknowledgement">
						<div class="title marg-top">Уведомление о принудительном квитировании</div>
						<xsl:for-each select="enrq:NoticeAcknowledgement">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</xsl:if>
					<xsl:if test="enrq:NoticeRefund">
						<div class="title marg-top">Уведомление о поступившем возврате, уточнении или аннулировании возврата</div>
						<div>
							<xsl:apply-templates select="enrq:NoticeRefund">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="enrq:NoticeClarification">
						<div class="title marg-top">Уведомление о поступлении уточнения  вида и принадлежности платежа</div>
						<div>
							<xsl:apply-templates select="enrq:NoticeClarification">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа enrq:AccDocType -->
	<xsl:template match="enrq:AccDoc">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="enrq:AccDocNo">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 3. Для частичного платежа поле номер 40:
                        Номер платежного документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:AccDocNo"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 4. Для частичного платежа поле номер 41:
                        Дата платежного документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:AccDocDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:AdditionalDataType -->
	<xsl:template match="enrq:AdditionalData">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="enrq:Name"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="enrq:Value"/>
				</td>
			</tr>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа enrq:ApproverType -->
	<xsl:template match="enrq:Approver">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код должности СПИ/должностного лица ФССП России, утвердившего документ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:PositionCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование должности лица, утвердившего документ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:PositionName"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ФИО лица, утвердившего документ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:PersonApproving"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата утверждения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:ApprovalDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:AssignInfoType -->
	<xsl:template match="enrq:AssignInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="enrq:Urn"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="enrq:Name"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="enrq:INN"/>
				</td>
				<xsl:if test="enrq:OGRN">
					<td class="graphMain bordered">
						<xsl:value-of select="enrq:OGRN"/>
					</td>
				</xsl:if>
				<xsl:if test="enrq:KPP">
					<td class="graphMain bordered">
						<xsl:value-of select="enrq:KPP"/>
					</td>
				</xsl:if>
				<td class="graphMain bordered">
					<xsl:value-of select="enrq:AssigAuthorutyInfo/enrq:Authority"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="enrq:AssigAuthorutyInfo/enrq:StatusAuthority"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="enrq:AssigAuthorutyInfo/enrq:RegisterAuthority" mode="russian_date"/>
				</td>
				<xsl:if test="enrq:AssigAuthorutyInfo/enrq:ChangeAuthority">
					<td class="graphMain bordered">
						<xsl:apply-templates select="enrq:AssigAuthorutyInfo/enrq:ChangeAuthority" mode="russian_date"/>
					</td>
				</xsl:if>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:AuthorutyInfoType -->
	<xsl:template match="enrq:AuthorutyInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="enrq:Authority"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="enrq:StatusAuthority"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="enrq:RegisterAuthority" mode="russian_date"/>
				</td>
				<xsl:if test="enrq:ChangeAuthority">
					<td class="graphMain bordered">
						<xsl:apply-templates select="enrq:ChangeAuthority" mode="russian_date"/>
					</td>
				</xsl:if>
				<xsl:if test="enrq:AssignInfo">
					<td class="graphMain bordered">
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered" rowspan="2">УРН участника</td>
									<td class="graphMain bordered" rowspan="2">Наименование организации</td>
									<td class="graphMain bordered" rowspan="2">ИНН организации</td>
									<xsl:if test="enrq:AssignInfo/enrq:OGRN">
										<td class="graphMain bordered" rowspan="2">ОГРН организации</td>
									</xsl:if>
									<xsl:if test="enrq:AssignInfo/enrq:KPP">
										<td class="graphMain bordered" rowspan="2">КПП организации</td>
									</xsl:if>
									<xsl:if test="not(enrq:AssignInfo/enrq:AssigAuthorutyInfo/enrq:ChangeAuthority)">
										<td class="graphMain bordered" colspan="3">Сведения о полномочие правопреемника</td>
									</xsl:if>
									<xsl:if test="enrq:AssignInfo/enrq:AssigAuthorutyInfo/enrq:ChangeAuthority">
										<td class="graphMain bordered" colspan="4">Сведения о полномочие правопреемника</td>
									</xsl:if>
								</tr>
								<tr class="title">
									<td class="graphMain bordered">Полномочие участника</td>
									<td class="graphMain bordered">Статус полномочия</td>
									<td class="graphMain bordered">Дата регистрация полномочия</td>
									<xsl:if test="enrq:AssignInfo/enrq:AssigAuthorutyInfo/enrq:ChangeAuthority">
										<td class="graphMain bordered">Дата смены статуса полномочия</td>
									</xsl:if>
								</tr>
								<xsl:for-each select="enrq:AssignInfo">
									<xsl:apply-templates select=".">
										<xsl:with-param name="wdth" select="$w"/>
									</xsl:apply-templates>
								</xsl:for-each>
							</tbody>
						</table>
					</td>
				</xsl:if>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:BankType -->
	<xsl:template match="enrq:Bank">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="enrq:CorrespondentBankAccount">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 15 для получателя средств. Поле номер 12 для организации, принявшей платеж.
                        Номер единого казначейского счета или корреспондентского счета кредитной организации, открытый в подразделении Банка России.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:CorrespondentBankAccount"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:Name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 13 для получателя средств. Поле номер 10 для организации, принявшей платеж.
                        Наименование ТОФК, структурного подразделения кредитной организации или подразделения Банка России, в котором открыт счет.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:Name"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 14 для получателя средств. Поле номер 11 для организации, принявшей платеж.      БИК ТОФК, структурного подразделения кредитной организации или подразделения Банка России, в котором открыт счет</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:BIK"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:BudgetIndexType -->
	<xsl:template match="enrq:BudgetIndex">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 101: Статус плательщика - реквизит 101 Распоряжения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:Status"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 106: Показатель основания платежа - реквизит 106 Распоряжения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:PaytReason"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 109: Показатель даты документа - реквизит 109 Распоряжения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:TaxDocDate"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 108: Показатель номера документа - реквизит 108 Распоряжения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:TaxDocNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 107:
                        Показатель налогового периода или код таможенного органа, осуществляющего в соответствии с законодательством РФ функции по выработке государственной политики и нормативному регулированию, контролю и надзору в области таможенного дела – реквизит 107 Распоряжения.</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:TaxPeriod"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:ChangeStatusInfoType -->
	<xsl:template match="enrq:ChangeStatusInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Статус, отражающий изменение данных</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="enrq:Meaning='1'">новый</xsl:when>
							<xsl:when test="enrq:Meaning='2'">уточнение</xsl:when>
							<xsl:when test="enrq:Meaning='3'">аннулирование</xsl:when>
							<xsl:when test="enrq:Meaning='4'">деаннулировании</xsl:when>
							<xsl:otherwise>
								<xsl:apply-templates select="enrq:Meaning"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:Reason">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Основание изменения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:Reason"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:ChangeDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата и время уточнения информации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:ChangeDate" mode="russian_date"/>
							<xsl:text> </xsl:text>
							<xsl:value-of select="substring(enrq:ChangeDate, 12,8)"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:ChargeDetailsType -->
	<xsl:template match="enrq:ChargeDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сумма, отражающая остаток денежных средств налогоплательщика на ЕНС</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:AmountBalance"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:AmountDebt">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Общая подлежащая к уплате сумма средств с наступившим сроком уплаты (задолженность)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:AmountDebt"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:AmountUpcoming">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Общая подлежащая к уплате сумма средств с ненаступившим сроком уплаты (предстоящие платежи)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:AmountUpcoming"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:DetailsInfo">
				<div class="title marg-top">Расширенная информация о подлежащей уплате сумме средств</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Тип налога, сбора, недоимки и пени к налогу, сбору или страховому взносу</td>
							<td class="graphMain bordered">Наименование налога, сбора, недоимки и пени к налогу, сбору или страховому взносу</td>
							<td class="graphMain bordered">Сумма, подлежащая уплате</td>
							<td class="graphMain bordered">Срок уплаты</td>
						</tr>
						<xsl:for-each select="enrq:DetailsInfo">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:ClaimerType -->
	<xsl:template match="enrq:Claimer">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1200: Тип взыскателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:ClaimerType"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1107: Адрес взыскателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:ClaimerAdr"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1203: Взыскатель</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:ClaimerName"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:ExecutorType -->
	<xsl:template match="enrq:Executor">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код ВКСП</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:VKSPCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование структурного подразделения ФССП</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:StructuralUnitName"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Адрес структурного подразделения ФССП России</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:StructuralUnitAddress"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Населенный пункт структурного подразделения ФССП России</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:StructuralLocality"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ФИО судебного пристава-исполнителя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:ExecutorFullName"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:DeedInfoType -->
	<xsl:template match="enrq:DeedInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1109: Код вида исполнительного документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:IDType"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1110: Номер исполнительного документа, присвоенный органом, выдавшим исполнительный документ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:IdDocNo"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1111: Дата выдачи исполнительного документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:IdDocDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1112: Код предмета исполнения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:SubjCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1113: Предмет исполнения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:SubjName"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:DebtorType -->
	<xsl:template match="enrq:Debtor">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1121: Тип должника</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:DebtorType"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1202: Должник</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:DebtorName"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1122: Адрес должника</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:DebtorAdr"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:DebtorAdrFakt">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 1123: Адрес должника фактический</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:DebtorAdrFakt"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:DebtorCountryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 1124: Код страны принадлежности должника по Общероссийскому классификатору стран мира</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:DebtorCountryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:DebtorRegPlace">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 1125: Место регистрации должника - индивидуального предпринимателя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:DebtorRegPlace"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:DebtorBirthDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 1126: Дата рождения должника</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:DebtorBirthDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:DebtorGender">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 1127: Пол должника</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:DebtorGender"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:DebtorBirthPlace">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 1128: Место рождения должника</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:DebtorBirthPlace"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:DebtorSnils">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 1129: Cтраховой номер индивидуального лицевого счета должника</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:DebtorSnils"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:DebtorInn">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 1130: Идентификационный номер налогоплательщика должника</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:DebtorInn"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:DebtorKpp">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 1131: Код причины постановки на учет должника</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:DebtorKpp"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:DebtorOgrn">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 1140: Основной государственный регистрационный номер должника</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:DebtorOgrn"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:DebtorDriveLicenseNum">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 1132: Водительское удостоверение должника</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:DebtorDriveLicenseNum"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:DebtorInfoType -->
	<xsl:template match="enrq:DebtorInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1202: Должник</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:DebtorName"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1122: Адрес должника</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:DebtorAdr"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:DestinationType -->
	<xsl:template match="enrq:Destination">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">УРН участника получателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:RecipientIdentifier"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код маршрутизации участника для предоставления информации по ВС с табличной маршрутизацией</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:RoutingCode"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:DetailsInfoType -->
	<xsl:template match="enrq:DetailsInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="enrq:Type"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="enrq:Name"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="enrq:AmountPayments"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="enrq:DueDate" mode="russian_date"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:DiscountType -->
	<xsl:template match="enrq:DiscountFixed | enrq:DiscountSize | enrq:MultiplierSize">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="enrq:Value">
				<div class="title marg-top">Значение</div>
				<div>
					<xsl:apply-templates select="enrq:Value">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Срок действия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:Expiry" mode="russian_date"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:ExecutOrganType -->
	<xsl:template match="enrq:ExecutOrgan">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1114: Код по Общероссийскому классификатору органов государственной власти и управления (ОКОГУ) органа, выдавшего исполнительный документ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:OrganOkogu"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1115: Код подразделения органа, выдавшего исполнительный документ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:OrganCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1116: Наименование подразделения уполномоченного органа, выдавшего исполнительный документ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:Organ"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1117: Адрес органа, выдавшего исполнительный документ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:OrganAdr"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1118: Код должности лица, выдавшего исполнительный документ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:OrganSignCodePost"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1119: Должность лица, выдавшего исполнительный документ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:OrganSign"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1120: Фамилия, имя, отчество должностного лица, выдавшего исполнительный документ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:OrganSignFIO"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:ExecutiveProcedureInfoType -->
	<xsl:template match="enrq:ExecutiveProcedureInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1100: Идентификатор документа, присвоенный АИС внешнего контрагента</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:ExternalKey"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1101: Номер дела или материалов</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:IdDeloNo"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:DeloPlace">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 1102: Место рассмотрения дела</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:DeloPlace"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1103: Дата принятия решения по делу</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:IdDesDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1104: Дата вступления решения в законную силу</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:AktDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1105: Срок предъявления исполнительного документа к исполнению</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:SrokPrIsp"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1106: Тип периода срока предъявления исполнительного документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:SrokPrIspType"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1108: Дата уведомления ФССП России о неуплате штрафа в установленный законом</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:NotifFSSPDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:Claimer">
				<div class="title marg-top">Информация о взыскателе</div>
				<div>
					<xsl:apply-templates select="enrq:Claimer">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:DeedInfo">
				<div class="title marg-top">Данные исполнительного документа</div>
				<div>
					<xsl:apply-templates select="enrq:DeedInfo">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:ExecutOrgan">
				<div class="title marg-top">Данные органа, выдавшего исполнительный документ</div>
				<div>
					<xsl:apply-templates select="enrq:ExecutOrgan">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:Debtor">
				<div class="title marg-top">Сведения о должнике</div>
				<div>
					<xsl:apply-templates select="enrq:Debtor">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:MvvDatumIdentificatorDebtor">
				<div class="title marg-top">Документ, удостоверяющий личность должника</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Поле номер 1133: Тип документа</td>
							<td class="graphMain bordered">Поле номер 1134: Номер документа</td>
							<td class="graphMain bordered">Поле номер 1135: Серия документа</td>
							<td class="graphMain bordered">Поле номер 1136: Дата выдачи документа</td>
							<td class="graphMain bordered">Поле номер 1137: Код подразделения</td>
							<td class="graphMain bordered">Поле номер 1138: Кем выдан</td>
							<td class="graphMain bordered">Поле номер 1139: Актуальность сведений</td>
						</tr>
						<xsl:for-each select="enrq:MvvDatumIdentificatorDebtor">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="enrq:Recall">
				<div class="title marg-top">Информация об отзыве или возврате исполнительного документа</div>
				<div>
					<xsl:apply-templates select="enrq:Recall">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:IncomeInfoType -->
	<xsl:template match="enrq:IncomeInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Статус сопоставление платежа и зачислений</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:ReceiptIncomeStatus"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:IncomeId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор зачисления, сопоставленного с платежом</td>
						<td class="value graphMain" style="width:50%">
							<xsl:for-each select="enrq:IncomeId">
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
	<!-- Шаблон для типа enrq:IncomeIndexType -->
	<xsl:template match="enrq:IncomeIndex">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="enrq:KBK">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 4011: КБК после обработки и классификации кредитовых распоряжений</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:KBK"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:OKTMO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 4012: ОКТМО после обработки и классификации кредитовых распоряжений</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:OKTMO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 4013: ИНН получателя после обработки и классификации кредитовых распоряжений</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:KPP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 4014: КПП получателя после обработки и классификации кредитовых распоряжений</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:KPP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:AccountNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 4015: Номер казначейского счета получателя средств после обработки и классификации кредитовых распоряжений</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:AccountNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:MvvDatumType -->
	<xsl:template match="enrq:MvvDatumIdentificatorDebtor">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="enrq:TypeDoc"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="enrq:NumDoc"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="enrq:SerDoc"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="enrq:DateDoc" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="enrq:CodeDep"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="enrq:IssuedDoc"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="enrq:ActDate"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:NoticeChargeType -->
	<xsl:template match="enrq:NoticeCharge">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">УИН</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="enrq:SupplierBillID"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата и время начисления суммы денежных средств, подлежащих уплате</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:BillDate" mode="russian_date"/>
						<xsl:text> </xsl:text>
						<xsl:value-of select="substring(enrq:BillDate, 12,8)"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Назначение платежа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:Purpose"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сумма начисления (в копейках)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:TotalAmount"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">КБК</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:KBK"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код по ОКТМО, указываемый АН или ГАН в соответствии с НПА</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:OKTMO"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:PaymentTerm">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Срок оплаты начисления в соответствии с нормативным правовым (правовым) актом</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:PaymentTerm" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:ChargeOffense">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак автоматической фиксации факта правонарушения, зафиксированного с применением средств фото (видео) фиксации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:ChargeOffense"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Остаток суммы подлежащей оплате, указанной в начислении (в копейках)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:AmountToPay"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:AcknowledgmentStatus">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Статус присвоенный начислению при создании квитанции</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:AcknowledgmentStatus"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:ValidUntil">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата, вплоть до которой актуально выставленное начисление</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:ValidUntil" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:Payee">
				<div class="title marg-top">Данные организации, являющейся получателем средств</div>
				<div>
					<xsl:apply-templates select="enrq:Payee">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:Payer">
				<div class="title marg-top">Сведения о плательщике</div>
				<div>
					<xsl:apply-templates select="enrq:Payer" mode="PayerType">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:ChargeDetails">
				<div class="title marg-top">Расширенная информация о подлежащей к уплате сумме средств</div>
				<div>
					<xsl:apply-templates select="enrq:ChargeDetails">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:ChangeStatusInfo">
				<div class="title marg-top">Сведения о статусе извещения о начислении и основаниях изменения</div>
				<div>
					<xsl:apply-templates select="enrq:ChangeStatusInfo">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:DiscountFixed">
				<div class="title marg-top">Дополнительные условия оплаты</div>
				<div>
					<xsl:apply-templates select="enrq:DiscountFixed">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:DiscountSize">
				<div class="title marg-top">Условия оплаты со скидкой (процент)</div>
				<div>
					<xsl:apply-templates select="enrq:DiscountSize">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:MultiplierSize">
				<div class="title marg-top">Условия оплаты с применением понижающего размер коэффициента</div>
				<div>
					<xsl:apply-templates select="enrq:MultiplierSize">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код события для направления уведомлении о начислении</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:EventNotification"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:NoticePaymentType -->
	<xsl:template match="enrq:NoticePayment">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">УИП, присвоенный участником, принявшим платеж</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="enrq:PaymentId"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 7: Сумма платежа в копейках</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:Amount"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:KBK">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 104: КБК.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:KBK"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:OKTMO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 105: Код ОКТМО, указанный в распоряжении о переводе денежных средств.   </td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:OKTMO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 2001: Дата приема к исполнению распоряжения плательщика</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:PaymentDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 24: Назначение платежа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:Purpose"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:ReceiptDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 62:
                        Дата поступления распоряжения в банк плательщика. Обязательно для заполнения в случае поступления распоряжения в кредитную организацию</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:ReceiptDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:SupplierBillID">
				<div class="title marg-top">Поле номер 1000: УИН</div>
				<div>
					<xsl:apply-templates select="enrq:SupplierBillID">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 18: Вид операции</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="enrq:TransKind='01'">платежное поручение</xsl:when>
							<xsl:when test="enrq:TransKind='06'">инкассовое поручение</xsl:when>
							<xsl:when test="enrq:TransKind='16'">платежный ордер</xsl:when>
							<xsl:otherwise>
								<xsl:apply-templates select="enrq:TransKind"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:DeliveryDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 37: Дата отсылки (вручения) плательщику документа с начислением в случае, если этот документ был отослан (вручен) получателем средств плательщику</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:DeliveryDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:ESIA_ID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 2002: Идентификатор учетной записи пользователя в ЕСИА</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:ESIA_ID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:PaymentOrg">
				<div class="title marg-top">Данные организации, принявшей платеж</div>
				<div>
					<xsl:apply-templates select="enrq:PaymentOrg">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:Payer">
				<div class="title marg-top">Поле номер 2006: Сведения о плательщике</div>
				<div>
					<xsl:apply-templates select="enrq:Payer" mode="AccPayerType">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:Payee">
				<div class="title marg-top">Сведения о получателе средств</div>
				<div>
					<xsl:apply-templates select="enrq:Payee">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:BudgetIndex">
				<div class="title marg-top">Поле номер 2007:
                        Реквизиты платежа 101, 106-109, предусмотренные приказом Минфина России от 12 ноября 2013г. №107н                </div>
				<div>
					<xsl:apply-templates select="enrq:BudgetIndex">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:AccDoc">
				<div class="title marg-top">Поле номер 2008: Реквизиты платежного документа</div>
				<div>
					<xsl:apply-templates select="enrq:AccDoc">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:AdditionalData">
				<div class="title marg-top">Поле номер 202: Дополнительные поля</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Наименование поля</td>
							<td class="graphMain bordered">Значение поля</td>
						</tr>
						<xsl:for-each select="enrq:AdditionalData">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="enrq:PartialPayt">
				<div class="title marg-top">Информация о частичном платеже</div>
				<div>
					<xsl:apply-templates select="enrq:PartialPayt">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:IncomeInfo">
				<div class="title marg-top">Сведения о сопоставлении платежа и зачисления</div>
				<div>
					<xsl:apply-templates select="enrq:IncomeInfo">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:ChangeStatusInfo">
				<div class="title marg-top">Статус, отражающий изменение данных</div>
				<div>
					<xsl:apply-templates select="enrq:ChangeStatusInfo">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:NoticeQuittanceType -->
	<xsl:template match="enrq:NoticeQuittance">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">УИН</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="enrq:SupplierBillID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:TotalAmount">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Сумма, указанная в начислении</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:TotalAmount"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:Balance">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Разность между суммой, указанной в начислении и суммой платежей с учетом возвратов</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:Balance"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Статус, присвоенный начислению при создании квитанции</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:BillStatus"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:IsRevoked">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак аннулирования квитанции</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="enrq:IsRevoked='true' or enrq:IsRevoked='1'">
									<xsl:text>квитанция аннулирована</xsl:text>
								</xsl:when>
								<xsl:when test="enrq:IsRevoked='false' or enrq:IsRevoked='0'">
									<xsl:text>квитанция действующая</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="enrq:IsRevoked"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:PaymentId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">УИП, присвоенный участником, принявшим платеж</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="enrq:PaymentId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:AmountPayment">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Сумма, указанная в платеже</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:AmountPayment"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата квитирования (создания квитанции)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:CreationDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:BIK">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">БИК банка получателя средств (равен соответствующему значению из платежа).
                        Присутствует в квитанции в случае несовпадения значения этого реквизита в платеже и начислении</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:BIK"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:AccountNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер счета получателя средств (равен соответствующему значению из платежа).
                        Присутствует в квитанции в случае несовпадения значения этого реквизита в платеже и начислении</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:AccountNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:KBK">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">КБК (равен соответствующему значению из платежа).
                        Заполняется в случае несовпадения этого реквизита в данных платежа с данными начисления</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:KBK"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:OKTMO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код по ОКТМО (равен соответствующему значению из платежа).
                        Присутствует в квитанции в случае несовпадения значения этого реквизита в платеже и начислении</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:OKTMO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:PayeeINN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН получателя средств (равен соответствующему значению из платежа).
                        Присутствует в квитанции в случае несовпадения значения этого реквизита в платеже и начислении</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:PayeeINN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:PayeeKPP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">КПП получателя средств (равен соответствующему значению из платежа).
                        Присутствует в квитанции в случае несовпадения значения этого реквизита в платеже и начислении</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:PayeeKPP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:PayerIdentifier">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор плательщика (равен соответствующему значению из платежа).
                        Присутствует в квитанции в случае несовпадения значения этого реквизита в платеже и начислении</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:PayerIdentifier"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:PaymentPortal">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак уплаты с использованием ЕПГУ, РПГУ и иных порталов, интегрированных с ЕСИА</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:PaymentPortal"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:DiscountFixed">
				<div class="title marg-top">Дополнительные условия оплаты</div>
				<div>
					<xsl:apply-templates select="enrq:DiscountFixed">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:DiscountSize">
				<div class="title marg-top">Условия оплаты со скидкой (процент)</div>
				<div>
					<xsl:apply-templates select="enrq:DiscountSize">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:MultiplierSize">
				<div class="title marg-top">Условия оплаты с применением понижающего размер коэффициента</div>
				<div>
					<xsl:apply-templates select="enrq:MultiplierSize">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:Refund">
				<div class="title marg-top">Сведения о возврате денежных средств. Присутствует в квитанции в случае осуществления возврата денежных средств по платежу, с которым сквитировано начисление
                    </div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Уникальный идентификатор возврата (УИВ)</td>
							<td class="graphMain bordered">Сумма возврата</td>
						</tr>
						<xsl:for-each select="enrq:Refund">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="enrq:Income">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Сведения о зачислениях денежных средств. Уникальный идентификатор зачисления (УИЗ)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:for-each select="enrq:Income">
								<xsl:value-of select="enrq:IncomeId"/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:Clarification">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Сведения об уточнениях вида и принадлежности платежа. Уникальный идентификатор уточнения вида и принадлежности платежа (УВПП)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:for-each select="enrq:Clarification">
								<xsl:value-of select="enrq:ClarificationId"/>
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
	<!-- Шаблон для типа enrq:NoticeRulingType -->
	<xsl:template match="enrq:NoticeRuling">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="enrq:RulingError">
				<div class="title marg-top">Технический отказ в приеме уведомления о неуплате в установленный законодательством Российской Федерации срок денежных взысканий (штрафов) за нарушение законодательства Российской Федерации, а также технический отказ в приёме уведомления об отзыве</div>
				<div>
					<xsl:apply-templates select="enrq:RulingError">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:RulingDoc">
				<div class="title marg-top">Информация о постановлении исполнительного производства</div>
				<div>
					<xsl:apply-templates select="enrq:RulingDoc">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:NoticeChargeExecutiveType -->
	<xsl:template match="enrq:NoticeChargeExecutive">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">УИН</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="enrq:SupplierBillID"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата и время начисления суммы денежных средств, подлежащих уплате</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:BillDate" mode="russian_date"/>
						<xsl:text> </xsl:text>
						<xsl:value-of select="substring(enrq:BillDate, 12,8)"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:ValidUntil">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата, вплоть до которой актуально выставленное начисление</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:ValidUntil" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:PaymentTerm">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Срок оплаты начисления в соответствии с нормативным правовым (правовым) актом</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:PaymentTerm" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сумма начисления (в копейках)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:TotalAmount"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Назначение платежа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:Purpose"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">КБК</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:KBK"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код по ОКТМО, указываемый АН или ГАН в соответствии с НПА</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:OKTMO"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:ChargeOffense">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак автоматической фиксации факта правонарушения, зафиксированного с применением средств фото (видео) фиксации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:ChargeOffense"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Остаток суммы подлежащей оплате, указанной в начислении (в копейках)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:AmountToPay"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:AcknowledgmentStatus">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Статус присвоенный начислению при создании квитанции</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:AcknowledgmentStatus"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:LegalAct">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование организации, являющейся получателем средств</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:LegalAct"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:Payee">
				<div class="title marg-top">Данные организации, являющейся получателем средств</div>
				<div>
					<xsl:apply-templates select="enrq:Payee">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:Payer">
				<div class="title marg-top">Сведения о плательщике</div>
				<div>
					<xsl:apply-templates select="enrq:Payer" mode="PayerType">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:BudgetIndex">
				<div class="title marg-top">Поле номер 2007:
                        Реквизиты платежа 101, 106-109, предусмотренные приказом Минфина России от 12 ноября 2013г. №107н                </div>
				<div>
					<xsl:apply-templates select="enrq:BudgetIndex">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:ExecutiveProcedureInfo">
				<div class="title marg-top">Информация, необходимая для осуществления исполнительного производства</div>
				<div>
					<xsl:apply-templates select="enrq:ExecutiveProcedureInfo">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:ChangeStatusInfo">
				<div class="title marg-top">Сведения о статусе извещения о начислении и основаниях изменения</div>
				<div>
					<xsl:apply-templates select="enrq:ChangeStatusInfo">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:DiscountFixed">
				<div class="title marg-top">Дополнительные условия оплаты</div>
				<div>
					<xsl:apply-templates select="enrq:DiscountFixed">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:DiscountSize">
				<div class="title marg-top">Условия оплаты со скидкой (процент)</div>
				<div>
					<xsl:apply-templates select="enrq:DiscountSize">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:MultiplierSize">
				<div class="title marg-top">Условия оплаты с применением понижающего размер коэффициента</div>
				<div>
					<xsl:apply-templates select="enrq:MultiplierSize">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код события уведомления о неуплате в установленный законодательством Российской Федерации срок денежных взысканий (штрафов) за нарушение законодательства Российской Федерации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:EventNotification"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:NoticeIncomeType -->
	<xsl:template match="enrq:NoticeIncome">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="enrq:SupplierBillID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 1000: УИН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:SupplierBillID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:Purpose">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 24: Назначение платежа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:Purpose"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 7: Сумма платежа в копейках</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:Amount"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:ReceiptDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 62: Дата поступления распоряжения в банк плательщика. Обязательно для заполнения в случае поступления распоряжения в кредитную организацию</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:ReceiptDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:KBK">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 104: КБК</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:KBK"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:OKTMO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 105: Код ОКТМО, указанный в распоряжении о переводе денежных средств</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:OKTMO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:TransKind">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 18: Вид операции</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="enrq:TransKind='01'">платежное поручение</xsl:when>
								<xsl:when test="enrq:TransKind='06'">инкассовое поручение</xsl:when>
								<xsl:when test="enrq:TransKind='16'">платежный ордер</xsl:when>
								<xsl:otherwise>
									<xsl:apply-templates select="enrq:TransKind"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:TransactionID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 4004: Номер записи в реестре</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:TransactionID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:EdDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 4005: Дата составления электронного сообщения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:EdDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Уникальный идентификатор зачисления</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:IncomeId"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 4001: Дата и время формирования документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:IncomeDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:EdNo">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 4200: Номер электронного сообщения в течение опердня</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:EdNo"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 4002: Обозначение электронного сообщения в унифицированных форматах электронных банковских сообщений Банка России, на основании которого сформировано зачисление</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:EdCode"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:ChargeOffDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 71: Дата списания денежных средств со счета плательщика</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:ChargeOffDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 4003: Признак отнесения платежа к невыясненным</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:IsUncertain"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:PaymentId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 2000: УПНО</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:PaymentId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор зачисления в ИС, формирующей зачисление</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:SourceIDDoc"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код ИС, формирующей зачисление</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:SourceIDIS"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Статус сопоставления зачисления и платежа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:ReceiptPaymentStatus"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:PaymentOrg">
				<div class="title marg-top">Данные организации, принявшей платеж</div>
				<div>
					<xsl:apply-templates select="enrq:PaymentOrg">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:Payer">
				<div class="title marg-top">Поле номер 2006: Сведения о плательщике</div>
				<div>
					<xsl:apply-templates select="enrq:Payer" mode="AccPayerType">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:Payee">
				<div class="title marg-top">Сведения о получателе средств</div>
				<div>
					<xsl:apply-templates select="enrq:Payee">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:BudgetIndex">
				<div class="title marg-top">Поле номер 2007: Реквизиты платежа 101, 106-109, предусмотренные приказом Минфина России от 12 ноября 2013г. №107н</div>
				<div>
					<xsl:apply-templates select="enrq:BudgetIndex">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:AccDoc">
				<div class="title marg-top">Поле номер 2008: Реквизиты платежного документа</div>
				<div>
					<xsl:apply-templates select="enrq:AccDoc">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:AdditionalData">
				<div class="title marg-top">Поле номер 202: Дополнительные поля</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Наименование поля</td>
							<td class="graphMain bordered">Значение поля</td>
						</tr>
						<xsl:for-each select="enrq:AdditionalData">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="enrq:IncomeIndex">
				<div class="title marg-top">Поле 4010: Реквизиты зачисления после обработки и классификации кредитовых распоряжений</div>
				<div>
					<xsl:apply-templates select="enrq:IncomeIndex">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:ChangeStatusInfo">
				<div class="title marg-top">Статус, отражающий изменение данных</div>
				<div>
					<xsl:apply-templates select="enrq:ChangeStatusInfo">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:NoticeParticipantType -->
	<xsl:template match="enrq:NoticeParticipant">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код события для направления уведомления</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:EventParticipantNotification"/>
					</td>
				</tr>
			</table>
			<div class="title marg-top">Сведения об участнике</div>
			<div>
				<xsl:apply-templates select="enrq:ParticipantInfo">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</div>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:NoticeAcknowledgementType -->
	<xsl:template match="enrq:NoticeAcknowledgement">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="enrq:SupplierBillID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">УИН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:SupplierBillID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:TotalAmount">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Сумма, указанная в начислении</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:TotalAmount"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата квитирования (создания квитанции)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:CreationDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Статус, присвоенный начислению при создании квитанции</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:BillStatus"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:Balance">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Разность между суммой, указанной в начислении и суммой платежей с учетом возвратов</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:Balance"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">УПНО</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="enrq:PaymentId"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:AmountPayment">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Сумма, указанная в платеже</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:AmountPayment"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:IsRevoked">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак аннулирования квитанции</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="enrq:IsRevoked='true' or enrq:IsRevoked='1'">
									<xsl:text>квитанция аннулирована</xsl:text>
								</xsl:when>
								<xsl:when test="enrq:IsRevoked='false' or enrq:IsRevoked='0'">
									<xsl:text>квитанция действующая</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="enrq:IsRevoked"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:OrgAccountType -->
	<xsl:template match="enrq:OrgAccount">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="enrq:AccountNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 17: Номер казначейского счета или номер счета получателя средств в банке получателя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:AccountNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:Bank">
				<div class="title marg-top">Данные ТОФК, структурного подразделения кредитной организации или подразделения Банка России, в котором открыт счет</div>
				<div>
					<xsl:apply-templates select="enrq:Bank">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:PartialPaytType -->
	<xsl:template match="enrq:PartialPayt">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 39: Вид операции</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="enrq:TransKind='01'">платежное поручение</xsl:when>
							<xsl:when test="enrq:TransKind='06'">инкассовое поручение</xsl:when>
							<xsl:when test="enrq:TransKind='16'">платежный ордер</xsl:when>
							<xsl:otherwise>
								<xsl:apply-templates select="enrq:TransKind"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:PaytNo">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 38:
                        Номер частичного платежа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:PaytNo"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:TransContent">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 70:
                        Содержание операции</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:TransContent"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:SumResidualPayt">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 42:
                        Сумма остатка платежа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:SumResidualPayt"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:AccDoc">
				<div class="title marg-top">Реквизиты платежного документа (по которому осуществляется частичное
                        исполнение)
                    </div>
				<div>
					<xsl:apply-templates select="enrq:AccDoc">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:PayeeType -->
	<xsl:template match="enrq:Payee">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ИНН юр. лица</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:INN"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:OGRN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 200: ОГРН организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:OGRN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 103: КПП организации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:KPP"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 16: Наименование организации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:Name"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:OrgAccount">
				<div class="title marg-top">Счет организации</div>
				<div>
					<xsl:apply-templates select="enrq:OrgAccount">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:ParticipantInfoType -->
	<xsl:template match="enrq:ParticipantInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">УРН участника</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:Urn"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование организации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:Name"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ИНН организации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:INN"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:OGRN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ОГРН организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:OGRN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:KPP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">КПП организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:KPP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:AuthorutyInfo">
				<div class="title marg-top">Сведения о полномочиях участника</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Полномочие участника</td>
							<td class="graphMain bordered">Статус полномочия</td>
							<td class="graphMain bordered">Дата регистрация полномочия</td>
							<xsl:if test="enrq:AuthorutyInfo/enrq:ChangeAuthority">
								<td class="graphMain bordered">Дата смены статуса полномочия</td>
							</xsl:if>
							<xsl:if test="enrq:AuthorutyInfo/enrq:AssignInfo">
								<td class="graphMain bordered">Сведение о правопреемнике</td>
							</xsl:if>
						</tr>
						<xsl:for-each select="enrq:AuthorutyInfo">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:AccPayerType -->
	<xsl:template match="*" mode="AccPayerType">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="enrq:PayerAccount">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 9:
                        Номер счета плательщика (при наличии) в организации, принявшей платеж  </td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:PayerAccount"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор плательщика</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:PayerIdentifier"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 8: Плательщик</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:PayerName"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:PayerType -->
	<xsl:template match="*" mode="PayerType">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор плательщика</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:PayerIdentifier"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:AdditionalPayerIdentifier">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дополнительный идентификатор плательщика</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:AdditionalPayerIdentifier"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Плательщик</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:PayerName"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:PaymentIdQuittanceType -->
	<xsl:template match="enrq:PaymentId">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">УИП</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:PaymentId"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">PaymentNotLoaded</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:PaymentNotLoaded"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:PaymentOrgType -->
	<xsl:template match="enrq:PaymentOrg">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="enrq:Bank">
				<div class="title marg-top">Поле номер 2005: Данные банка плательщика</div>
				<div>
					<xsl:apply-templates select="enrq:Bank">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:UFK">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 2003: Код ТОФК и БИК ТОФК/УРН ТОФК</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:UFK"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:Other">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 2004: Признак иного способа проведения платежа.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:Other"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:RecallType -->
	<xsl:template match="enrq:Recall">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Уникальный идентификатор возврата (УИВ)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:RecallCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1141: Дата отзыва или возврата исполнительного документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:RecallDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 1142: Причина отзыва или возврата исполнительного документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:RecallReason"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:RefundType -->
	<xsl:template match="enrq:Refund">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="enrq:RefundId"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="enrq:Amount"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:RulingErrorType -->
	<xsl:template match="enrq:RulingError">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор уведомления о неуплате начисления</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="enrq:ExternalKey"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Уникальный идентификатор начисления (УИН)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="enrq:SupplierBillID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:Code">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код результата обработки информации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:Code"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:Description">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание результата обработки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:Description"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:RulingDocType -->
	<xsl:template match="enrq:RulingDoc">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор уведомления о неуплате начисления</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="enrq:ExternalKey"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Тип объекта</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="enrq:RulingDocType"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Уникальный идентификатор начисления (УИН)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="enrq:SupplierBillID"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор постановления</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="enrq:RulingID"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата постановления</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:RulingDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер постановления</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="enrq:RulingNum"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:RefusalGround">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Обстоятельства, послужившие основанием постановления</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:RefusalGround"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:Approver">
				<div class="title marg-top">Информация об утверждении постановления</div>
				<div>
					<xsl:apply-templates select="enrq:Approver">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:Executor">
				<div class="title marg-top">Данные должностного лица (исполнителя), вынесшего постановление</div>
				<div>
					<xsl:apply-templates select="enrq:Executor">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:DeedInfo">
				<div class="title marg-top">Данные исполнительного документа</div>
				<div>
					<xsl:apply-templates select="enrq:DeedInfo">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:DebtorInfo">
				<div class="title marg-top">Информация о должнике</div>
				<div>
					<xsl:apply-templates select="enrq:DebtorInfo">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:SupplierBillIDQuittanceType -->
	<xsl:template match="enrq:SupplierBillID">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">УИН</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:SupplierBill"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор длиной 15 символов</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:ID"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:DiscountValueType -->
	<xsl:template match="enrq:Value">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="enrq:FloatValue">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Число с плавающей точкой</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:FloatValue" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:NonNegativeIntegerValue">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Целое положительное число</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:NonNegativeIntegerValue"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:NoticeRefundType -->
	<xsl:template match="enrq:NoticeRefund">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Уникальный идентификатор извещения о возврате (УИВ)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:refundId"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 3001:
Дата и время формирования извещения о возврате</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:refundDocDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:budgetLevel">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 3002:
Уровень бюджета. Допустимые значения: 
1 - «федеральный»;
2 – «бюджет субъекта РФ»;
3 – «местный бюджет»;
4 – «бюджет ГВФ РФ»;
5 – «бюджет ТГВФ РФ»;
6 – «средства ЮЛ».
                </td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:budgetLevel"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:KBK">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 104:
КБК. Для БУ в позициях с 18 по 20 указывается код по бюджетной классификации. Для АУ, ФГУП, ГУП, МУП в случаях, предусмотренных НПА, в позициях с 18 по 20 указывается код по бюджетной классификации.
В случае отсутствия следует указывать значение «0».
                </td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:KBK"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:OKTMO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 105:
Код ОКТМО. В случае отсутствия следует указывать значение «0».</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:OKTMO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:sourceIDDoc">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле 3009:
Идентификатор зачисления в ИС, формирующей возврат</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:sourceIDDoc"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:sourceIDIS">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле 3010: 
Код ИС, формирующей возврат</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:sourceIDIS"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:RefundPayer">
				<div class="title marg-top">Сведения об организации, осуществляющей возврат денежных средств</div>
				<div>
					<xsl:apply-templates select="enrq:RefundPayer">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:RefundApplication">
				<div class="title marg-top">Данные заявки на возврат</div>
				<div>
					<xsl:apply-templates select="enrq:RefundApplication">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:RefundBasis">
				<div class="title marg-top">Реквизиты документа, которым исполнена заявка на возврат</div>
				<div>
					<xsl:apply-templates select="enrq:RefundBasis">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:RefundPayee">
				<div class="title marg-top">Получатель денежных средств</div>
				<div>
					<xsl:apply-templates select="enrq:RefundPayee" mode="AccPayerType">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:AdditionalDataType">
				<div class="title marg-top">Поле номер 202:
Дополнительные поля</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Наименование поля</td>
							<td class="graphMain bordered">Значение поля</td>
						</tr>
						<xsl:for-each select="enrq:AdditionalDataType">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="enrq:ChangeStatusInfo">
				<div class="title marg-top">Сведения о статусе и основаниях его изменения</div>
				<div>
					<xsl:apply-templates select="enrq:ChangeStatusInfo">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:OrganizationIncomeType -->
	<xsl:template match="enrq:RefundPayer">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 16:
Наименование организации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:name"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 61:
ИНН организации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:INN"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 103:
КПП организации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:KPP"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:OGRN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 200:
ОГРН организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:OGRN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 3003:
Код организации. Особенности заполнения:
- для организаций, отсутствующих в Сводном реестре, указывается код органа в соответствии с регистрационными данными, присвоенными органами ФК, равный 5 знакам.
- для остальных клиентов указывается уникальный код организации по Сводному реестру, равный 8 знакам;
- для налоговых органов указывается код УФНС России, передающего информацию в ТОФК.
                        </td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:codeUBP"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:RefundPayeeType -->
	<xsl:template match="enrq:RefundPayee">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="enrq:payerIdentifier">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 201: Идентификатор плательщика</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:payerIdentifier"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 8:			Наименование получателя денежных средств Особенности заполнения:
- для ЮЛ указывается наименование организации;
- для ФЛ указывается фамилия, имя, отчество (при наличии);
- для ИП указывается фамилия, имя, отчество (при наличии) ИП.
                       </td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:name"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:KBK">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 3104:
КБК. Заполняется в случае, если получателем платежа является контрагент, соответствующий лицевой счет которого открыт ТОФК или финансовой организацией
                      </td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:KBK"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:OKTMO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 3105:
Код ОКТМО. Заполняется в случае перечисления денежных средств в бюджетную систему Российской Федерации
                       </td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:OKTMO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:BankAccountNumber">
				<div class="title marg-top">Номер счета получателя платежа</div>
				<div>
					<xsl:apply-templates select="enrq:BankAccountNumber">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:PayeeAccount">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 3008:
Номер лицевого счета получателя платежа. Заполняется только в случае, если документ исполняется вне банковской операцией на счета ТОФК, отличных от счета по учету поступлений.
                       </td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:PayeeAccount"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:RefundApplicationType -->
	<xsl:template match="enrq:RefundApplication">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 3: Номер, присвоенный организацией, формирующей Заявку на возврат в ТОФК
                </td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:appNum"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 4: Дата, на которую сформирована Заявка на возврат в ТОФК</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:appDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:paymentId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 2000: УПНО</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:paymentId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 3004: Вид средств для осуществления возврата.</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:cashType"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 7: Сумма возврата в копейках</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:amount"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:purpose">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Поле номер 24: Назначение платежа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:purpose"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:RefundBasisType -->
	<xsl:template match="enrq:RefundBasis">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 3005: Вид документа-основания для осуществления возврата для осуществления возврата
                    </td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:docKind"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 3006: Номер документа-основания для осуществления возврата</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:docNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Поле номер 3007: Дата документа-основания для осуществления возврата</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:docDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:NoticeClarificationType -->
	<xsl:template match="enrq:NoticeClarification">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Указывается уникальный цифровой порядковый номер распоряжения о совершении казначейского платежа (далее - распоряжение), присвоенный прямым участником системы казначейских платежей, в пределах даты составления распоряжения.</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:clarificationNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Указывается дата составления распоряжения, не превышающая дату его представления в орган Федерального казначейства. В распоряжении на бумажном носителе указываются день, месяц и год составления распоряжения цифрами в формате "ДД.ММ.ГГГГ". В распоряжении в электронной форме указываются день, месяц и год составления распоряжения цифрами.</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:clarificationDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор уточнении вида и принадлежности платежа - УВПП</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:clarificationId"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:paymentId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">УПНО</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:paymentId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:SupplierBillID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">УИН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:SupplierBillID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:authorAccount">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер лицевого счета ПБС/АДБ/АИФДБ. Указывается номер лицевого счета прямого участника системы казначейских платежей, соответствующий номеру лицевого счета, открытого в территориальном органе Федерального казначейства.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:authorAccount"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Указывается наименование получателя бюджетных средств, администратора доходов бюджета или администратора источников финансирования дефицита бюджета - прямого участника системы казначейских платежей, формирующего распоряжение.</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:authorName"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Указывается уникальный код плательщика - прямого участника системы казначейских платежей в соответствии со Сводным реестром</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:codeUBP"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:mainAuthorName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается полное наименование главного распорядителя бюджетных средств, главного администратора доходов бюджета или главного администратора источников финансирования дефицита бюджета, в ведении которого находится прямой участник системы казначейских платежей, формирующий распоряжение</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:mainAuthorName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:kbkGlavaCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается код главы по бюджетной классификации вышестоящего участника бюджетного процесса, в ведении которого находится прямой участник системы казначейских платежей, в соответствии со Сводным реестром.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:kbkGlavaCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:budgetLevel">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Уровень бюджета. Допустимые значения: 1 - «федеральный»; 2 – «бюджет субъекта РФ»; 3 – «местный бюджет»; 4 – «бюджет ГВФ РФ»; 5 – «бюджет ТГВФ РФ»; 6 – «средства ЮЛ».</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:budgetLevel"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:OKPO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается код финансового органа, органа управления государственным внебюджетным фондом по Общероссийскому классификатору предприятий и организаций.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:OKPO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:finBodyAccount">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается номер лицевого счета прямого участника системы казначейских платежей (финансового органа), соответствующий номеру лицевого счета, открытого в территориальном органе Федерального казначейства.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:finBodyAccount"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:financialBody">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается:для прямого участника системы казначейских платежей, являющегося участником бюджетного процесса федерального уровня, - "Министерство финансов Российской Федерации"; для прямого участника системы казначейских платежей, являющегося участником бюджетного процесса субъекта Российской Федерации, муниципального образования, государственного внебюджетного фонда - полное наименование финансового органа соответствующего бюджета, органа управления государственным внебюджетным фондом.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:financialBody"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Указывается полное наименование территориального органа Федерального казначейства, в котором осуществляется обслуживание лицевого счета прямого участника системы казначейских платежей.</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:tofkName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:tofkCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается код территориального органа Федерального казначейства, в котором осуществляется обслуживание лицевого счета прямого участника системы казначейских платежей, присвоенный Федеральным казначейством.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:tofkCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:payerName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается наименование учреждения, организации-плательщика или фамилия, имя, отчество физического лица - плательщика в соответствии с полученным территориальным органом Федерального казначейства в качестве приложения к выписке из казначейского счета распоряжением.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="enrq:payerName='организации'">
									<xsl:text>плательщика или фамилия</xsl:text>
								</xsl:when>
								<xsl:when test="enrq:payerName='лица'">
									<xsl:text>плательщика в соответствии с полученным территориальным органом Федерального казначейства в качестве приложения к выписке из казначейского счета распоряжением</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="enrq:payerName"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:payerIdentifier">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается идентификационный номер плательщика.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:payerIdentifier"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается ИНН плательщика.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:KPP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается код причины постановки на учет в налоговом органе плательщика.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:KPP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:payerDocument">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указываются для физического лица - плательщика - серия и номер паспорта, кем и когда выдан соответствующий документ в соответствии с полученным территориальным органом Федерального казначейства в качестве приложения к выписке из казначейского счета распоряжением (при необходимости). Для учреждения, организации-плательщика строка не заполняется.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:payerDocument"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:payerAccount">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается номер банковского счета или казначейского счета плательщика</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:payerAccount"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:findingoutRequestNum">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается номер Запроса на выяснение принадлежности платежа, направленного прямому участнику системы казначейских платежей.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:findingoutRequestNum"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:findingoutRequestDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается дата Запроса на выяснение принадлежности платежа, направленного прямому участнику системы казначейских платежей.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:findingoutRequestDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:ClarificationApplication">
				<div class="title marg-top">Реквизиты платежного документа</div>
				<div>
					<xsl:apply-templates select="enrq:ClarificationApplication">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:Signs">
				<div class="title marg-top">Подписи и отметка ТОФК</div>
				<div>
					<xsl:apply-templates select="enrq:Signs">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:ChangeStatusInfo">
				<div class="title marg-top">Сведения о статусе и основаниях его изменения</div>
				<div>
					<xsl:apply-templates select="enrq:ChangeStatusInfo">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:ClarificationApplicationType -->
	<xsl:template match="enrq:ClarificationApplication">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Указывается уникальный цифровой порядковый номер строки распоряжения в пределах оформляемого распоряжения.</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:ordinalNumber"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:applicationName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается наименование уточняемого документа.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:applicationName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:appCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код платежного документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:appCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:appNum">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер уточняемого платежного документа.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:appNum"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:appDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата уточняемого платежного документа.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:appDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:IncomeId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается УИЗ извещения о зачислении, в отношении которого формируется уведомление об уточнении вида и принадлежности платежа.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:IncomeId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:sourceIDDoc">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор зачисления в ИС, формирующей уточнение вида и принадлежности платежа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:sourceIDDoc"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:sourceIDIS">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код ИС, формирующей уточнение вида и принадлежности платежа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:sourceIDIS"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:applicationNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается номер распоряжения, полученного территориальным органом Федерального казначейства в качестве приложения к выписке из казначейского счета.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:applicationNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:applicationDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается дата распоряжения, полученного территориальным органом Федерального казначейства в качестве приложения к выписке из казначейского счета.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:applicationDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:OriginalDetails">
				<div class="title marg-top">Реквизиты уточняемого платежного документа.</div>
				<div>
					<xsl:apply-templates select="enrq:OriginalDetails">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="enrq:SetDetails">
				<div class="title marg-top">Новые реквизиты платежного документа.</div>
				<div>
					<xsl:apply-templates select="enrq:SetDetails">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:originalDetailType -->
	<xsl:template match="enrq:OriginalDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="enrq:payeeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается наименование получателя уточняемого распоряжения.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:payeeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается идентификационный номер налогоплательщика - получателя средств.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:KPP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается код причины постановки на учет в налоговом органе получателя средств.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:KPP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:payeeAccount">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается лицевой счет получателя средств.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:payeeAccount"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:OKTMO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается 8-значный код по Общероссийскому классификатору территорий муниципальных образований.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:OKTMO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:KBK">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается код классификации доходов бюджетов, в соответствии с действующей бюджетной классификацией Российской Федерации.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:KBK"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:subsidy">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается код цели субсидии (субвенции).</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:subsidy"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:purpose">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается назначение платежа.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:purpose"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:description">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается прочая необходимая информация.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:description"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Целое число, показывающее сумму в копейках.</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:amount" mode="translate_number"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:setDetailType -->
	<xsl:template match="enrq:SetDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="enrq:payeeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается наименование получателя уточняемого распоряжения.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:payeeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается идентификационный номер налогоплательщика - получателя средств.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:KPP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается код причины постановки на учет в налоговом органе получателя средств.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:KPP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:payeeAccount">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается лицевой счет получателя средств.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:payeeAccount"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:OKTMO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается 8-значный код по Общероссийскому классификатору территорий муниципальных образований.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:OKTMO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:KBK">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается код классификации доходов бюджетов, в соответствии с действующей бюджетной классификацией Российской Федерации.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:KBK"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:subsidy">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается код цели субсидии (субвенции).</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:subsidy"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:purpose">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается назначение платежа.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:purpose"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:description">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается прочая необходимая информация.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:description"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:amount">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Целое число, показывающее сумму в копейках.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:amount" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа enrq:SignsClarificationType -->
	<xsl:template match="enrq:Signs">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="enrq:HeadPost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Руководитель (уполномоченное лицо), должность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:HeadPost"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:HeadName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Руководитель (уполномоченное лицо), расшифровка подписи</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:HeadName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Ответственный исполнитель, должность</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:ExecutorPost"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ФИО ответственного исполнителя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:ExecutorName"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Телефон ответственного исполнителя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="enrq:ExecutorNum"/>
					</td>
				</tr>
			</table>
			<xsl:if test="enrq:SignDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Указывается дата подписания распоряжения.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:SignDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:TOFKheadPost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ТОФК Руководитель (уполномоченное лицо), должность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:TOFKheadPost"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:TOFKheadName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ТОФК Руководитель (уполномоченное лицо), расшифровка подписи</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:TOFKheadName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:TOFKexecutorPost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Должность исполнителя ТОФК</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:TOFKexecutorPost"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:TOFKexecutorName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Исполнитель ТОФК</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:TOFKexecutorName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:TOFKexecutorNum">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Телефон исполнителя ТОФК</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:TOFKexecutorNum"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="enrq:TOFKsignDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата отметки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="enrq:TOFKsignDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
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
	<xsl:template match="//*[local-name()='ExportNoticeRequest']//*" priority="-1">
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
