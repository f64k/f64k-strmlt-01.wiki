<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:dacd="urn:customs.ru:Information:DebtAutoDecision:5.24.0" xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.24.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<!-- Шаблон для типа DebtAutoDecisionType -->
	<xsl:template match="dacd:DebtAutoDecision">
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
										<b>Решение по результатам таможенного контроля в отношении транспортного средства личного пользования</b>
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
							<xsl:value-of select="cat_ru:DocumentID" />
						  </td>
						</tr>
					</table>
					<xsl:if test="cat_ru:RefDocumentID">
						<table>
						  <tr>
							<td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
							<td class="value graphMain" style="width:50%">
							  <xsl:value-of select="cat_ru:RefDocumentID" />
							</td>
						  </tr>
						</table>
					</xsl:if-->
					<xsl:if test="dacd:CustomCode">
						<div class="title marg-top">Таможенный орган, вынесший решение</div>
						<div>
							<xsl:apply-templates select="dacd:CustomCode">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="dacd:DecisionNumber">
						<div class="title marg-top">Регистрационный номер решения</div>
						<div>
							<xsl:apply-templates select="dacd:DecisionNumber" mode="doctype">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="dacd:KorrNumber">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Порядковый номер корректировки решения</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="dacd:KorrNumber"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="dacd:DTNumber">
						<div class="title marg-top">Регистрационный номер декларации (при наличии)</div>
						<div>
							<xsl:apply-templates select="dacd:DTNumber">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="dacd:StateInfo">
						<div class="title marg-top">Сведения об изменении состояния</div>
						<div>
							<xsl:apply-templates select="dacd:StateInfo">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="dacd:VechileInfo">
						<div class="title marg-top">Сведения о транспортном средстве</div>
						<div>
							<xsl:apply-templates select="dacd:VechileInfo">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="dacd:ViolatorInfo">
						<div class="title marg-top">Сведения о нарушителе</div>
						<div>
							<xsl:apply-templates select="dacd:ViolatorInfo" mode="ViolatorInfo">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="dacd:LiableTrader">
						<div class="title marg-top">Сведения о лицах, несущих солидарную обязанность</div>
						<xsl:for-each select="dacd:LiableTrader">
							<xsl:if test="position()!=1"><br/></xsl:if>
							<div>
								<center><b><xsl:value-of select="position()"/></b></center>
								<br/>
								<xsl:apply-templates select="." mode="ViolatorInfo">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</div>
						</xsl:for-each>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата исполнения обязанности по уплате (срок уплаты)</td>
							<td class="value graphMain" style="width:50%">
								<xsl:call-template name="russian_date">
									<xsl:with-param name="dateIn" select="dacd:DayExecutePay"/>
								</xsl:call-template>
							</td>
						</tr>
					</table>
					<xsl:if test="dacd:EnterDate">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дата временного ввоза ТСЛП</td>
								<td class="value graphMain" style="width:50%">
									<xsl:call-template name="russian_date">
										<xsl:with-param name="dateIn" select="dacd:EnterDate"/>
									</xsl:call-template>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="dacd:DebtReason">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Причина возникновения задолженности</td>
								<td class="value graphMain" style="width:50%">
									<xsl:choose>
										<xsl:when test="dacd:DebtReason='А19'">
											<xsl:text>невывоз иностранным физическим лицом временно ввезенного транспортного средства</xsl:text>
										</xsl:when>
										<xsl:when test="dacd:DebtReason='А20'">
											<xsl:text>нарушение иностранным физическим лицом установленного таможенным органом срока вывоза временно ввезенного транспортного средства (вывоз с нарушением срока)</xsl:text>
										</xsl:when>
										<xsl:when test="dacd:DebtReason='А22'">
											<xsl:text>передача иностранным физическим лицом временно ввезенного транспортного средства другим лицам без разрешения таможенного органа</xsl:text>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="dacd:DebtReason"/>
										</xsl:otherwise>
									</xsl:choose>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="dacd:ControlDept">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Проверяющее подразделение</td>
								<td class="value graphMain" style="width:50%">
									<xsl:choose>
										<xsl:when test="dacd:ControlDept='1'">
											<xsl:text>таможенный пост</xsl:text>
										</xsl:when>
										<xsl:when test="dacd:ControlDept='2.1'">
											<xsl:text>направление контроля таможенной стоимости</xsl:text>
										</xsl:when>
										<xsl:when test="dacd:ControlDept='2.2'">
											<xsl:text>направление товарной номенклатуры, происхождения товаров и торговых ограничений</xsl:text>
										</xsl:when>
										<xsl:when test="dacd:ControlDept='2.3'">
											<xsl:text>направление таможенных платежей</xsl:text>
										</xsl:when>
										<xsl:when test="dacd:ControlDept='2.4.1'">
											<xsl:text>подразделение после выпуска товаров (без правоохранительного блока)</xsl:text>
										</xsl:when>
										<xsl:when test="dacd:ControlDept='2.4.2'">
											<xsl:text>подразделение после выпуска товаров (правоохранительный блок)</xsl:text>
										</xsl:when>
										<xsl:when test="dacd:ControlDept='2.5'">
											<xsl:text>направление таможенных процедур и таможенного контроля</xsl:text>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="dacd:ControlDept"/>
										</xsl:otherwise>
									</xsl:choose>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="dacd:ObligDocNumber">
						<div class="title marg-top">Регистрационный номер решения</div>
						<div>
							<xsl:apply-templates select="dacd:ObligDocNumber" mode="doctype">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="dacd:PersonPerformControl">
						<div class="title marg-top">Сведения о должностном лице, проводившем проверку</div>
						<div>
							<xsl:apply-templates select="dacd:PersonPerformControl">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="dacd:AddDocs">
						<div class="title marg-top">Прилагаемые документы</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Наименование документа</td>
									<td class="graphMain bordered">Номер документа</td>
									<td class="graphMain bordered">Дата документа</td>
									<td class="graphMain bordered">Ссылка на просмотр документа</td>
								</tr>
								<xsl:for-each select="dacd:AddDocs">
									<xsl:apply-templates select=".">
										<xsl:with-param name="wdth" select="$w"/>
									</xsl:apply-templates>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа dacd:ViolatorDocType -->
	<xsl:template match="dacd:AddDocs">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="cat_ru:PrDocumentName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="cat_ru:PrDocumentNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="dacd:DocumentURL"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:CustomsType -->
	<xsl:template match="dacd:CustomCode">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код таможенного органа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:Code"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:OfficeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование таможенного органа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:OfficeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<xsl:template match="dacd:StateInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Состояние</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="dacd:State = 1">Отменен</xsl:when>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Причина изменения состояния решения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="dacd:Reason"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="dacd:DTNumber">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код таможенного органа, зарегистрировавшего документ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:CustomsCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата регистрации документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="cat_ru:RegistrationDate"/>
						</xsl:call-template>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Порядковый номер документа по журналу регистрации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:GTDNumber"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="*" mode="doctype">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:PrDocumentName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:PrDocumentName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:PrDocumentNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
							</xsl:call-template>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:CustomsType -->
	<xsl:template match="dacd:DepartmentCode">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код таможенного органа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:Code"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:OfficeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование таможенного органа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:OfficeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:CUIdentityCardType -->
	<xsl:template match="dacd:PassInfo">
		<xsl:for-each select="*">
			<xsl:choose>
				<xsl:when test="local-name()='IdentityCardDate'">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="."/>
					</xsl:call-template>
				</xsl:when>
				<xsl:when test="local-name()='DocValidityDate'">
					<xsl:text>(окончание срока действия: </xsl:text>
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="."/>
					</xsl:call-template>
					<xsl:text>)</xsl:text>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="."/>
				</xsl:otherwise>
			</xsl:choose>
			<xsl:if test="position()!=last()">
				<xsl:text> </xsl:text>
			</xsl:if>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа dacd:PersonType -->
	<xsl:template match="dacd:PersonPerformControl">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ФИО должностного лица таможенного органа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:PersonName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:LNP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ЛНП должностного лица таможенного органа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:LNP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Должность</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="dacd:PersonPost"/>
					</td>
				</tr>
			</table>
			<xsl:if test="dacd:DepartmentCode">
				<div class="title marg-top">Структурное подразделение</div>
				<div>
					<xsl:apply-templates select="dacd:DepartmentCode">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GoodsBaseType -->
	<xsl:template match="dacd:TNVEDInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер товара по порядку</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:GoodsNumeric"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:GoodsTNVEDCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код товара по ТН ВЭД ЕАЭС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:GoodsTNVEDCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Описание товара</td>
					<td class="graphMain value" style="width:50%">
						<xsl:for-each select="cat_ru:GoodsDescription">
							<xsl:value-of select="."/>
							<xsl:if test="position()!=last()">
								<xsl:text>, </xsl:text>
							</xsl:if>
						</xsl:for-each>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:GrossWeightQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вес товара брутто (кг)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="translate(cat_ru:GrossWeightQuantity, '.', ',')"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:NetWeightQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вес товара нетто (кг)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="translate(cat_ru:NetWeightQuantity, '.', ',')"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа dacd:VechileInfoType -->
	<xsl:template match="dacd:VechileInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование модели транспортного средства</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="catESAD_cu:Model"/>
					</td>
				</tr>
			</table>
			<xsl:if test="catESAD_cu:Mark">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование марки транспортного средства в соответствии с классификатором марок дорожных транспортных средств</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="catESAD_cu:Mark"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_cu:MarkCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код марки транспортного средства в соответствии с классификатором марок дорожных транспортных средств</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="catESAD_cu:MarkCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_cu:OfftakeYear">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Год изготовления транспортного средства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="catESAD_cu:OfftakeYear"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_cu:EngineVolumeQuanity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Рабочий объем двигателя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_cu:EngineVolumeQuanity"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_cu:VINID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификационный номер (VIN)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="catESAD_cu:VINID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_cu:BodyID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификационный номер кузова (прицепа), присвоенный и нанесенный на него организацией-изготовителем</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="catESAD_cu:BodyID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_cu:EngineID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Присвоенный организацией - изготовителем идентификационный номер двигателя, нанесенный на блоке двигателя. Идентификационный номер может состоять из групп раздельных цифр, из которых последняя группа, состоящая из двух цифр, указывает год выпуска двигателя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="catESAD_cu:EngineID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_cu:ChassisID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификационный номер шасси (рамы), присвоенные и нанесенные на них организацией-изготовителем</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="catESAD_cu:ChassisID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_cu:CabID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификационный номер кабины</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="catESAD_cu:CabID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_cu:EmergencyDeviceID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификационный номер устройства или системы вызова экстренных оперативных служб, которыми оборудовано транспортное средство. Для РФ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="catESAD_cu:EmergencyDeviceID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="dacd:TransportRegNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер свидетельства о регистрации транспортного средства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="dacd:TransportRegNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="dacd:TNVEDInfo">
				<div class="title marg-top">Информация о товаре по ТН ВЭД</div>
				<div>
					<xsl:apply-templates select="dacd:TNVEDInfo">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="dacd:CustCost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Таможенная стоимость для ТС, до 3х лет</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="translate(dacd:CustCost, '.', ',')"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<xsl:template match="catESAD_cu:EngineVolumeQuanity">
		<xsl:apply-templates select="catESAD_cu:MeasuredAmount"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="catESAD_cu:MeasureUnitQualifierName"/>
		<xsl:text> </xsl:text>
		<xsl:text> (</xsl:text>
		<xsl:apply-templates select="catESAD_cu:MeasureUnitQualifierCode"/>
		<xsl:text>)</xsl:text>
	</xsl:template>
	<!-- Шаблон для типа dacd:ViolatorType -->
	<xsl:template match="*" mode="ViolatorInfo">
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
			<xsl:if test="dacd:PassInfo">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Сведения о документе, удостоверяющем личность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="dacd:PassInfo"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="dacd:TaxPayID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="dacd:TaxPayID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="dacd:SurnameLat">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Фамилия латиницей</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="dacd:SurnameLat"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="dacd:NameLat">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Имя латиницей</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="dacd:NameLat"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="dacd:PatronymicLat">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество латиницей</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="dacd:PatronymicLat"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="dacd:BirthPlace">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Место рождения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="dacd:BirthPlace"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="dacd:BirthDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата рождения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="dacd:BirthDate"/>
							</xsl:call-template>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="dacd:Gender">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Пол</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="dacd:Gender='true' or dacd:Gender='1' or dacd:Gender='t' or dacd:Gender='TRUE' or dacd:Gender='True'">
									<xsl:text>женский</xsl:text>
								</xsl:when>
								<xsl:when test="dacd:Gender='false' or dacd:Gender='0' or dacd:Gender='f' or dacd:Gender='FALSE' or dacd:Gender='False'">
									<xsl:text>мужской</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="dacd:Gender"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="dacd:RegAddress">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Адрес проживания</td>
						<td class="value graphMain" style="width:50%">
							<xsl:for-each select="dacd:RegAddress">
								<xsl:apply-templates select="."/>
								<xsl:if test="position()!=last()">;<br/></xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="dacd:AddInformation">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дополнительная информация</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="dacd:AddInformation"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="dacd:AddInformation">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Контактные данные</td>
						<td class="value graphMain" style="width:50%">
							<xsl:if test="dacd:Contacts/cat_ru:Phone">
								<xsl:text>тел. - </xsl:text>
								<xsl:for-each select="dacd:Contacts/cat_ru:Phone">
									<xsl:if test="position()!=1">, </xsl:if>
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</xsl:if>
							<xsl:if test="dacd:Contacts/cat_ru:Fax">
								<xsl:if test="dacd:Contacts/cat_ru:Phone"><br/></xsl:if>
								<xsl:text>факс - </xsl:text>
								<xsl:apply-templates select="dacd:Contacts/cat_ru:Fax"/>
							</xsl:if>
							<xsl:if test="dacd:Contacts/cat_ru:Telex">
								<xsl:if test="dacd:Contacts/cat_ru:Phone or dacd:Contacts/cat_ru:Fax"><br/></xsl:if>
								<xsl:text>телекс - </xsl:text>
								<xsl:apply-templates select="dacd:Contacts/cat_ru:Telex"/>
							</xsl:if>
							<xsl:if test="dacd:Contacts/cat_ru:E_mail">
								<xsl:if test="dacd:Contacts/cat_ru:Phone or dacd:Contacts/cat_ru:Fax or dacd:Contacts/cat_ru:Telex"><br/></xsl:if>
								<xsl:text>эл. почта - </xsl:text>
								<xsl:for-each select="dacd:Contacts/cat_ru:E_mail">
									<xsl:if test="position()!=1">, </xsl:if>
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</xsl:if>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:AddressType -->
	<xsl:template match="dacd:RegAddress">
		<xsl:for-each select="*">
			<xsl:if test="local-name()='PostalCode'">Почтовый индекс: </xsl:if>
			<xsl:if test="local-name()='TerritoryCode'">Код административно - территориальной единицы: </xsl:if>
			<xsl:choose>
				<xsl:when test="local-name()='CountryCode'">
					<xsl:if test="not(../cat_ru:CounryName)">
						<xsl:value-of select="."/>
					</xsl:if>	
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="."/>
					<xsl:if test="local-name()='CounryName'">
						<xsl:if test="../cat_ru:CountryCode"> (<xsl:value-of select="../cat_ru:CountryCode"/>)</xsl:if>
					</xsl:if>
				</xsl:otherwise>
			</xsl:choose>
			<xsl:if test="position()!=last() and ((local-name()!='CountryCode') or (local-name()='CountryCode' and not(../cat_ru:CounryName)))">, </xsl:if>
		</xsl:for-each>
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
