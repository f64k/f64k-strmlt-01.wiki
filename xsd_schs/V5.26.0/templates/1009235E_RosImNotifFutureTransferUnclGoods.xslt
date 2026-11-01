<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:ri_nftug="urn:customs.ru:Information:SQDocuments:RosImNotifFutureTransferUnclGoods:5.24.0">
	<!-- Шаблон для типа RosImNotifFutureTransferUnclGoodsType -->
	<xsl:template match="ri_nftug:RosImNotifFutureTransferUnclGoods">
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
										<b>Уведомление Росимущества о предстоящей передаче невостребованных товаров</b>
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
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Номер уведомления о предстоящей передаче Товаров</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nftug:NotifFutureTransfNumber"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата уведомления о предстоящей передаче Товаров</td>
							<td class="value graphMain" style="width:50%">
								<xsl:call-template name="russian_date">
									<xsl:with-param name="dateIn" select="ri_nftug:NotifFutureTransfDate"/>
								</xsl:call-template>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Сведения о категории имущества (невостребованное задержанное имущество)</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nftug:CategoriesInfo"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Наименование таможенного органа, направившего уведомление</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nftug:CustomsOfficeFullName"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Адрес таможенного органа, направившего уведомление</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nftug:CustomsAddress"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Наименование Территориального органа Росимущества</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nftug:TerrOrgRosImName"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Тип документа-основания</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nftug:BasisDocKind"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Серия протокола задержания товаров</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nftug:SerReportDetentionGoods"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">№ протокола задержания товаров</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nftug:NumReportDetentionGoods"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата протокола задержания</td>
							<td class="value graphMain" style="width:50%">
								<xsl:call-template name="russian_date">
									<xsl:with-param name="dateIn" select="ri_nftug:DateReportDetentionGoods"/>
								</xsl:call-template>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">№ акта об истечении сроков хранения</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nftug:NumActExpiryStorage"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата акта об истечении сроков хранения</td>
							<td class="value graphMain" style="width:50%">
								<xsl:call-template name="russian_date">
									<xsl:with-param name="dateIn" select="ri_nftug:DateActExpiryStorage"/>
								</xsl:call-template>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Размер рассчитанной суммы таможенных пошлин, налогов, исчисленных на день задержания товаров</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="translate(ri_nftug:SizeCalcAmount, '.', ',')"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Наименование организации, осуществляющей хранение имущества</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nftug:OrgStorageGoods"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Фактический адрес хранения имущества</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nftug:AddressStorageGoods"/>
							</td>
						</tr>
					</table>
					<xsl:if test="ri_nftug:PersonSignNotif">
						<div class="title marg-top">Лицо, подписавшее уведомление</div>
						<div>
							<xsl:apply-templates select="ri_nftug:PersonSignNotif">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Номер телефона исполнителя</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nftug:ExecutorPhone"/>
							</td>
						</tr>
					</table>
					<xsl:if test="ri_nftug:Executor">
						<div class="title marg-top">ФИО исполнителя</div>
						<div>
							<xsl:apply-templates select="ri_nftug:Executor">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Номер дела учета</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nftug:NumberCaseAcc"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Полное наименование вида или группы однородных товаров с указанием их идентификационных и иных отличительных признаков (полное соответствие документу-основанию по описанию и количеству позиций. Запрещено объединение или разъединение позиций товара)</td>
							<td class="graphMain value" style="width:50%">
								<xsl:for-each select="ri_nftug:GoodsInfo">
									<xsl:value-of select="."/>
									<xsl:if test="position()!=last()">
										<xsl:text>, </xsl:text>
									</xsl:if>
								</xsl:for-each>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Идентификационный номер позиции Товара</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nftug:GoodsID"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Количество товаров</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="translate(ri_nftug:CountGoods, '.', ',')"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Наименование единицы измерения (шт., кг, литры и т.п.)</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_nftug:MeasureUnitCountName"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Стоимость единицы товара (руб.)</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="translate(ri_nftug:AmountUnitGoods, '.', ',')"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Общая стоимость вида товара (руб.)</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="translate(ri_nftug:AmountKindGoods, '.', ',')"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Общая стоимость товарной партии (руб.)</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="translate(ri_nftug:AmountPartGoods, '.', ',')"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дополнительные сведения об Имуществе</td>
							<td class="graphMain value" style="width:50%">
								<xsl:for-each select="ri_nftug:AddGoodsInfo">
									<xsl:value-of select="."/>
									<xsl:if test="position()!=last()">
										<xsl:text>, </xsl:text>
									</xsl:if>
								</xsl:for-each>
							</td>
						</tr>
					</table>
					<xsl:if test="ri_nftug:DetailsTransferFunds">
						<div class="title marg-top">Реквизиты для перечисления денежных средств</div>
						<div>
							<xsl:apply-templates select="ri_nftug:DetailsTransferFunds">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<div class="title marg-top">Электронный образ (копии) сканированных  документов, прикрепленных к делам учета имущества: документ-основание (решения суда, ГТД и иные), экспертные заключения и иные документы</div>
					<table class="bordered">
						<tbody>
							<tr class="title">
								<td class="graphMain bordered">Ссылка на приложенные материалы (например, к запросу могут быть приложены фотографии физического лица)</td>
								<td class="graphMain bordered">Описание приложенных материалов</td>
							</tr>
							<xsl:for-each select="ri_nftug:AttachmentInfo">
								<xsl:apply-templates select=".">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</xsl:for-each>
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа ri_nftug:AttachmentInfoType -->
	<xsl:template match="ri_nftug:AttachmentInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="ri_nftug:AttachmentLink"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="ri_nftug:AttachmentDescr"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ri_nftug:DetailsTransferFundsType -->
	<xsl:template match="ri_nftug:DetailsTransferFunds">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование получателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ri_nftug:NameRecipient"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Банк получателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ri_nftug:BankRecipient"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">БИК банка получателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ri_nftug:BICBankRecipient"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Расчетный счет получателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ri_nftug:AccountRecipient"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ИНН получателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ri_nftug:INNRecipient"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">КПП получателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ri_nftug:KPPRecipient"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ОКТМО</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ri_nftug:OKTMO"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">КБК</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ri_nftug:KBK"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Лицевой счет</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ri_nftug:PersonalAccount"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:PersonBaseType -->
	<xsl:template match="ri_nftug:Executor">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Фамилия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:PersonSurname"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Имя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:PersonName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:PersonMiddleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:PersonMiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PersonPost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Должность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:PersonPost"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:PersonBaseType -->
	<xsl:template match="ri_nftug:PersonSignNotif">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Фамилия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:PersonSurname"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Имя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:PersonName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:PersonMiddleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:PersonMiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PersonPost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Должность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:PersonPost"/>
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
</xsl:stylesheet>
