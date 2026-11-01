<?xml version="1.0" encoding="utf-8"?>
<!--Функциональные требования, разработанные ГУИТ в соответствии с пунктом 2.4 протокола совещания у заместителя руководителя ФТС России Терещенко Д.В. в рамках посещения ОТОиТК №1 таможенного поста Международный почтамт Московской таможни и ММПО Москва - Внуково ММПО от 17.03.2021 №6 и направленные в ГУОТОиТК служебной запиской ГУИТ от 30.04.2021 №04-11/1891 Таблица №2-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:piii="urn:customs.ru:Information:CustomsDocuments:PostalItemsInvoiceInfo:5.24.0">
	<xsl:template match="piii:PostalItemsInvoiceInfo">
		<html>
			<head>
				<style>
					body
					{background: #cccccc;}

					div
					{white-space: nowrap;}

					div.page
					{width: 267mm;
					/*max-width:267mm;*/
					width: 100%;
					max-width: 100%;
					margin: 10px auto;
					margin-top: 6pt;
					margin-bottom: 6pt;
					padding: 10mm;
					padding-left: 20mm;
					background: #ffffff;
					border: solid 1pt #000000;
					page-break-after: always;}

					.marg-top
					{margin-top:5mm;}

					table
					{width: 100%;
					border: 1;
					empty-cells: show;
					border-collapse: collapse;
					margin-top: 1px;}

					table.border tr td
					{border: 1px solid windowtext;
					vertical-align:top;}

					.graph
					{font-family: Arial;
					font-size: 10pt;}

					.value
					{border-bottom: solid 1px black;}

					.hide_line
					{border-top: hide;
					border-bottom: hide;
					border-right: solid 1px black;
					border-left: solid 1px black;}			

					div.title, tr.title td
					{font-weight:bold;}

					.bordered
					{border-collapse: collapse;}

					td.bordered
					{border: solid 1px windowtext;
					vertical-align:top;}

					.border_bottom
					{border-bottom: 1px solid black;}

					.graphMain
					{font-family: Arial;
					font-size: 8pt;}

					.graphLittle 
					{font-family: Arial;
					font-size: 7pt;}

					.graphDelim 
					{font-family: Arial;
					font-size: 4pt;}

					td.graphMain
					{vertical-align:top;}

					td.value.graphMain
					{vertical-align:top;}

					.graphHeader
					{font-family: Arial;
					font-size: 12pt;
					font-weight:bold;}

					td.graphHeader
					{vertical-align:top;}

					td.value.graphHeader
					{vertical-align:bottom;}

					.normal
					{font-size: 8pt;
					font-family:Arial;}			

					.bold
					{font-weight: bold;
					font-family:Arial;
					font-size: 9pt;}			

					.italic
					{font-style: italic;
					font-family:Arial;
					font-size: 11pt;}		

					.delim
					{height: 7pt;}

					.delim_3
					{height: 3pt;}
				</style>
			</head>
			<body>
				<div class="page">
					<br/>
					<table>
						<tbody width="100%" class="graphMain">
							<tr align="center" class="graphHeader">
								<td>Сведения из накладной на почтовые отправления (ф.16) с отметками таможенного органа</td>
							</tr>
							<tr>
								<td class="delim">
									<br/>
								</td>
							</tr>
						</tbody>
					</table>
					<table>
						<tbody width="100%" class="graphMain" align="center">
							<tr>
								<td class="bordered">№ п/п</td>
								<td class="bordered">Дата и время</td>
								<td class="bordered">Наименование почтового отправления</td>
								<td class="bordered">Идентификатор почтового отправления</td>
								<td class="bordered">Подавательский номер почтового отправления</td>
								<td class="bordered">ФИО отправителя</td>
								<td class="bordered">Адрес отправки</td>
								<td class="bordered">Адрес доставки</td>
								<td class="bordered">Вес подават. (кг)</td>
								<td class="bordered">Вес факт. (кг)</td>
								<td class="bordered">Стоимость (евро)</td>
								<td class="bordered">ФИО получателя</td>
								<td class="bordered">Дата и номер ТПО</td>
								<td class="bordered">Номер уведомления о направлении МПО</td>
								<td class="bordered">Решение ТО</td>
								<td class="bordered">Дата и время проставления решения ТО</td>
								<td class="bordered">ФИО, должность должностного лица ТО</td>
							</tr>
							<tr>
								<td class="bordered">1</td>
								<td class="bordered">2</td>
								<td class="bordered">3</td>
								<td class="bordered">4</td>
								<td class="bordered">5</td>
								<td class="bordered">6</td>
								<td class="bordered">7</td>
								<td class="bordered">8</td>
								<td class="bordered">9</td>
								<td class="bordered">10</td>
								<td class="bordered">11</td>
								<td class="bordered">12</td>
								<td class="bordered">13</td>
								<td class="bordered">14</td>
								<td class="bordered">15</td>
								<td class="bordered">16</td>
								<td class="bordered">17</td>
							</tr>
							<xsl:for-each select="piii:PostalItem">
								<tr>
									<td class="bordered">
										<xsl:value-of select="piii:ListNumeric"/>
									</td>
									<td class="bordered">
										<xsl:call-template name="date_time">
											<xsl:with-param name="dateTimeIn" select="piii:InvoiceDate"/>
										</xsl:call-template>
									</td>
									<td class="bordered">
										<xsl:value-of select="piii:PostalItemName"/>
									</td>
									<td class="bordered">
										<xsl:value-of select="piii:PostalItemID"/>
									</td>
									<td class="bordered">
										<xsl:value-of select="piii:PostalItemFeederNumber"/>
									</td>
									<td class="bordered">
										<xsl:value-of select="piii:SenderFIO"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates mode="address" select="piii:SendingAddress"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates mode="address" select="piii:DeliveryAddress"/>
									</td>
									<td class="bordered">
										<xsl:value-of select="piii:FeederWeight"/>
									</td>
									<td class="bordered">
										<xsl:value-of select="piii:FactWeight"/>
									</td>
									<td class="bordered">
										<xsl:value-of select="piii:EuroAmount"/>
									</td>
									<td class="bordered">
										<xsl:value-of select="piii:Recipient"/>
									</td>
									<td class="bordered">
										<xsl:value-of select="piii:TPODetails/piii:CustomsCode"/>
										<xsl:text>/</xsl:text>
										<xsl:call-template name="russian_date_gtd">
											<xsl:with-param name="dateIn" select="piii:TPODetails/piii:RegistrationDate"/>
										</xsl:call-template>
										<xsl:text>/</xsl:text>
										<xsl:value-of select="piii:TPODetails/piii:DocNumber"/>
										<xsl:if test="piii:TPODetails/piii:NumPP">
											<xsl:text>/</xsl:text>
											<xsl:value-of select="piii:TPODetails/piii:NumPP"/>
										</xsl:if>
										<xsl:text> от </xsl:text>
										<xsl:call-template name="russian_date">
											<xsl:with-param name="dateIn" select="piii:TPODetails/piii:RegistrationDate"/>
										</xsl:call-template>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="piii:MPONotifNumber"/>
									</td>
									<td class="bordered">
										<xsl:choose>
											<xsl:when test="piii:CustomsDecision/piii:DecisionType='1'">
												<xsl:text>Отказ в регистрации</xsl:text>
												<xsl:if test="piii:CustomsDecision/piii:RefusalReason">
													<xsl:text>; причина: </xsl:text>
													<xsl:apply-templates select="piii:CustomsDecision/piii:RefusalReason"/>
												</xsl:if>
												<xsl:if test="piii:CustomsDecision/piii:Recommendation">
													<xsl:text>; рекомендации: </xsl:text>
													<xsl:apply-templates select="piii:CustomsDecision/piii:Recommendation"/>
												</xsl:if>
											</xsl:when>
											<xsl:when test="piii:CustomsDecision/piii:DecisionType='2'">
												<xsl:text>Выпуск</xsl:text>
											</xsl:when>
											<xsl:when test="piii:CustomsDecision/piii:DecisionType='3'">
												<xsl:text>Отказ в выпуске</xsl:text>
												<xsl:if test="piii:CustomsDecision/piii:RefusalReason">
													<xsl:text>; причина: </xsl:text>
													<xsl:apply-templates select="piii:CustomsDecision/piii:RefusalReason"/>
												</xsl:if>
												<xsl:if test="piii:CustomsDecision/piii:Recommendation">
													<xsl:text>; рекомендации: </xsl:text>
													<xsl:apply-templates select="piii:CustomsDecision/piii:Recommendation"/>
												</xsl:if>
											</xsl:when>
											<xsl:when test="piii:CustomsDecision/piii:DecisionType='4'">
												<xsl:text>Убытие разрешено</xsl:text>
											</xsl:when>
											<xsl:when test="piii:CustomsDecision/piii:DecisionType='5'">
												<xsl:text>В убытии отказано</xsl:text>
											</xsl:when>
											<xsl:when test="piii:CustomsDecision/piii:DecisionType='6'">
												<xsl:text>Возврат разрешен</xsl:text>
											</xsl:when>
											<xsl:when test="piii:CustomsDecision/piii:DecisionType='7'">
												<xsl:text>Осмотрено</xsl:text>
											</xsl:when>
											<xsl:when test="piii:CustomsDecision/piii:DecisionType='8'">
												<xsl:text>Срок выпуска продлен</xsl:text>
												<xsl:if test="piii:CustomsDecision/piii:ProlongBase">
													<xsl:text>; основание продления: </xsl:text>
													<xsl:apply-templates select="piii:CustomsDecision/piii:ProlongBase"/>
												</xsl:if>
												<xsl:if test="piii:CustomsDecision/piii:ProlongReason">
													<xsl:text>; причина продления: </xsl:text>
													<xsl:apply-templates select="piii:CustomsDecision/piii:ProlongReason"/>
												</xsl:if>
											</xsl:when>
											<xsl:when test="piii:CustomsDecision/piii:DecisionType='9'">
												<xsl:text>Выпуск товаров приостановлен</xsl:text>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="piii:CustomsDecision/piii:DecisionType"/>
											</xsl:otherwise>
										</xsl:choose>
									</td>
									<td class="bordered">
										<xsl:call-template name="date_time">
											<xsl:with-param name="dateTimeIn" select="piii:DecisionDate"/>
										</xsl:call-template>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="piii:CustomsPerson"/>
									</td>
								</tr>
							</xsl:for-each>
							<tr>
								<td class="bordered" colspan="8" align="right">ИТОГО:</td>
								<td class="bordered">
									<xsl:value-of select="piii:TotalFeederWeight"/>
								</td>
								<td class="bordered">
									<xsl:value-of select="piii:TotalFactWeight"/>
								</td>
								<td class="bordered">
									<xsl:value-of select="piii:TotalEuroAmount"/>
								</td>
								<td class="bordered" colspan="6"></td>
							</tr>
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:AddressType -->
	<xsl:template mode="address" match="*">
		<xsl:for-each select="*">
			<xsl:if test="position()!=1">, </xsl:if>
			<xsl:value-of select="."/>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:PersonBaseType -->
	<xsl:template match="piii:CustomsPerson">
		<xsl:if test="cat_ru:PersonPost">
			<xsl:value-of select="cat_ru:PersonPost"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:value-of select="cat_ru:PersonSurname"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="cat_ru:PersonName"/>
		<xsl:if test="cat_ru:PersonMiddleName">
			<xsl:text> </xsl:text>
			<xsl:value-of select="cat_ru:PersonMiddleName"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="piii:MPONotifNumber">
		<xsl:value-of select="cat_ru:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:call-template name="russian_date_gtd">
			<xsl:with-param name="dateIn" select="cat_ru:RegistrationDate"/>
		</xsl:call-template>
		<xsl:text>/</xsl:text>
		<xsl:value-of select="cat_ru:GTDNumber"/>
	</xsl:template>

	<xsl:template name="date_time">
		<xsl:param name="dateTimeIn"/>
		<xsl:call-template name="russian_date">
			<xsl:with-param name="dateIn" select="substring($dateTimeIn,1,10)"/>
		</xsl:call-template>
		<xsl:text> </xsl:text>
		<xsl:value-of select="substring($dateTimeIn,12,5)"/>
	</xsl:template>

	<xsl:template name="russian_date_gtd">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>
				<xsl:value-of select="substring($dateIn,6,2)"/>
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
				<span class="normal">
					<xsl:value-of select="substring($dateIn,9,2)"/>
				</span>
				<span class="normal">.</span>
				<span class="normal">
					<xsl:value-of select="substring($dateIn,6,2)"/>
				</span>
				<span class="normal">.</span>
				<span class="normal">
					<xsl:value-of select="substring($dateIn,1,4)"/>
				</span>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
</xsl:stylesheet>