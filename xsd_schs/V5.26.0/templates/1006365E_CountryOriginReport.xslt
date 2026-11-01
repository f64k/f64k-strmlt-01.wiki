<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:cor="urn:customs.ru:Information:CountryOriginReport:5.24.0">
	<!-- Шаблон для типа CountryOriginReportType -->
	<xsl:template match="cor:CountryOriginReport">
		<xsl:param name="w" select="277"/>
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
										<b>Данные о результатах контроля происхождения товаров формы № 77-СПТ</b>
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
					<xsl:if test="cat_ru:INNSign">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">ИНН владельца МЧД</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="cat_ru:INNSign"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="cat_ru:MCD_ID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Единый регистрационный номер доверенности в формате МЧД</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="cat_ru:MCD_ID"/>
								</td>
							</tr>
						</table>
					</xsl:if-->
					<xsl:if test="cor:Customs">
						<div class="title marg-top">Код и наименование таможенного органа</div>
						<div>
							<xsl:apply-templates select="cor:Customs">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Раздел отчета</td>
							<td class="value graphMain" style="width:50%">
								<xsl:choose>
									<xsl:when test="cor:ReportSection='1'">
										<xsl:text>Сведения о внесении изменений (дополнений) в ДТ о происхождении товаров и/или применении антидемпинговых пошлин</xsl:text>
									</xsl:when>
									<xsl:when test="cor:ReportSection='2'">
										<xsl:text>Сведения о внесении изменений (дополнений) в ДТ о непредоставлении тарифных преференций</xsl:text>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="cor:ReportSection"/>
									</xsl:otherwise>
								</xsl:choose>
							</td>
						</tr>
					</table>
					<xsl:if test="cor:DTNumber">
						<div class="title marg-top">Номер ДТ</div>
						<div>
							<xsl:apply-templates select="cor:DTNumber">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Наименование декларанта</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="cor:DeclarantName"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">ИНН декларанта</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="cor:Declarant_INN"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Этап принятия решения</td>
							<td class="value graphMain" style="width:50%">
								<xsl:choose>
									<xsl:when test="cor:DecisionStage='1'">
										<xsl:text>до выпуска товаров</xsl:text>
									</xsl:when>
									<xsl:when test="cor:DecisionStage='2'">
										<xsl:text>после выпуска товаров</xsl:text>
									</xsl:when>
									<xsl:when test="cor:DecisionStage='3'">
										<xsl:text>после выпуска товаров  по результатам дополнительной проверки</xsl:text>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="cor:DecisionStage"/>
									</xsl:otherwise>
								</xsl:choose>
							</td>
						</tr>
					</table>
					<div class="title marg-top">Сведения о товаре</div>
					<table class="bordered">
						<tbody>
							<tr class="title">
								<td class="graphMain bordered">Номер товара по ДТ (графа 32 ДТ)</td>
								<td class="graphMain bordered">Описание товара по ДТ (графа 31 ДТ)</td>
								<td class="graphMain bordered">Код товара по ТН ВЭД ЕАЭС (графа 33 ДТ)</td>
								<td class="graphMain bordered">Код товара после РКТ</td>
								<td class="graphMain bordered">Код страны происхождения, заявленный в ДТ (графа 34а ДТ)</td>
								<td class="graphMain bordered">Измененный код страны происхождения товара</td>
								<td class="graphMain bordered">Документ, подтверждающий страну происхождения товара</td>
								<td class="graphMain bordered">Вес товара (графа 38 ДТ)  (кг)</td>
								<td class="graphMain bordered">Таможенная стоимость товара (гр.45 ДТ)</td>
								<td class="graphMain bordered">Сумма доначисленных таможенных платежей</td>
								<td class="graphMain bordered">Сумма довзысканных таможенных платежей</td>
								<td class="graphMain bordered">Сумма возвращенных таможенных платежей</td>
								<td class="graphMain bordered">Номер профиля риска</td>
							</tr>
							<xsl:for-each select="cor:GoodsInfo">
								<xsl:apply-templates select=".">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</xsl:for-each>
						</tbody>
					</table>
					<xsl:if test="cor:ChangesFoundation">
						<div class="title marg-top">Обоснование внесения изменений</div>
						<div>
							<xsl:apply-templates select="cor:ChangesFoundation">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="cor:Coordination">
						<div class="title marg-top">Согласование</div>
						<div>
							<xsl:apply-templates select="cor:Coordination">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа cor:ChangeOriginCountryCircType -->
	<xsl:template match="cor:ChangeOriginCountry">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Таможенный орган</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="cor:CustomsKind='1'">
								<xsl:text>ФТС России</xsl:text>
							</xsl:when>
							<xsl:when test="cor:CustomsKind='2'">
								<xsl:text>региональное таможенное управление</xsl:text>
							</xsl:when>
							<xsl:when test="cor:CustomsKind='3'">
								<xsl:text>таможня</xsl:text>
							</xsl:when>
							<xsl:when test="cor:CustomsKind='4'">
								<xsl:text>таможенный пост</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="cor:CustomsKind"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Обстоятельства</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="cor:Circumstances='1'">
								<xsl:text>результаты проверки документов и сведений</xsl:text>
							</xsl:when>
							<xsl:when test="cor:Circumstances='2'">
								<xsl:text>результаты таможенного досмотра или осмотра</xsl:text>
							</xsl:when>
							<xsl:when test="cor:Circumstances='3'">
								<xsl:text>результаты камеральной таможенной проверки</xsl:text>
							</xsl:when>
							<xsl:when test="cor:Circumstances='4'">
								<xsl:text>результаты выездной таможенной проверки</xsl:text>
							</xsl:when>
							<xsl:when test="cor:Circumstances='5'">
								<xsl:text>результаты последующей проверки сертификатов о происхождении товаров</xsl:text>
							</xsl:when>
							<xsl:when test="cor:Circumstances='6'">
								<xsl:text>иные обстоятельства</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="cor:Circumstances"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cor:ChangesFoundationType -->
	<xsl:template match="cor:ChangesFoundation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cor:VerificationActivities">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Проведение проверочных мероприятий в отношении товара</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="cor:VerificationActivities='1'">
									<xsl:text>при декларировании товаров</xsl:text>
								</xsl:when>
								<xsl:when test="cor:VerificationActivities='2'">
									<xsl:text>в соответствии с мерами по минимизации рисков</xsl:text>
								</xsl:when>
								<xsl:when test="cor:VerificationActivities='3'">
									<xsl:text>по результатам аналитической работы</xsl:text>
								</xsl:when>
								<xsl:when test="cor:VerificationActivities='4'">
									<xsl:text>по поручению вышестоящего таможенного органа</xsl:text>
								</xsl:when>
								<xsl:when test="cor:VerificationActivities='5'">
									<xsl:text>иные случаи</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="cor:VerificationActivities"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cor:ChangeOriginCountry">
				<div class="title marg-top">Принятия решения о изменении сведений</div>
				<div>
					<xsl:apply-templates select="cor:ChangeOriginCountry">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<div class="title marg-top">Документ - обоснование внесения изменений (дополнений)</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Наименование документа</td>
						<td class="graphMain bordered">Номер документа</td>
						<td class="graphMain bordered">Дата документа</td>
						<td class="graphMain bordered">Вид документа</td>
					</tr>
					<xsl:for-each select="cor:JustificationChangesDoc">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
			<xsl:if test="cor:FactualJustChangingInformation">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Фактическое обоснование изменения сведений</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cor:FactualJustChangingInformation"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cor:IdentifiedViolations">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Выявленные нарушения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="cor:IdentifiedViolations='11'">
									<xsl:text>правила прямой поставки</xsl:text>
								</xsl:when>
								<xsl:when test="cor:IdentifiedViolations='12'">
									<xsl:text>правила непосредственной закупки</xsl:text>
								</xsl:when>
								<xsl:when test="cor:IdentifiedViolations='13'">
									<xsl:text>выполнение критериев достаточной переработки</xsl:text>
								</xsl:when>
								<xsl:when test="cor:IdentifiedViolations='21'">
									<xsl:text>требования заполнения сертификата о происхождении товара</xsl:text>
								</xsl:when>
								<xsl:when test="cor:IdentifiedViolations='31'">
									<xsl:text>отсутствие ответа от уполномоченных (компетентных) органов страны экспорта на запрос ФТС России</xsl:text>
								</xsl:when>
								<xsl:when test="cor:IdentifiedViolations='32'">
									<xsl:text>отсутствие образцов оттисков печатей</xsl:text>
								</xsl:when>
								<xsl:when test="cor:IdentifiedViolations='41'">
									<xsl:text>сертификат о происхождении товара заверен оттиском печати</xsl:text>
								</xsl:when>
								<xsl:when test="cor:IdentifiedViolations='42'">
									<xsl:text>наличие подчисток и/или помарок</xsl:text>
								</xsl:when>
								<xsl:when test="cor:IdentifiedViolations='51'">
									<xsl:text>невозможность идентификации товара</xsl:text>
								</xsl:when>
								<xsl:when test="cor:IdentifiedViolations='52'">
									<xsl:text>расхождение фактического веса товара с весом</xsl:text>
								</xsl:when>
								<xsl:when test="cor:IdentifiedViolations='61'">
									<xsl:text>иные случаи</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="cor:IdentifiedViolations"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cor:Notes">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Примечания</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cor:Notes"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cor:CoordinationType -->
	<xsl:template match="cor:Coordination">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cor:Executor">
				<div class="title marg-top">ФИО ответственного исполнителя</div>
				<div>
					<xsl:apply-templates select="cor:Executor">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="cor:CustomsOfficer">
				<div class="title marg-top">ФИО лица, ответственное за предоставление информации (уполномоченное д/л таможенного поста)</div>
				<div>
					<xsl:apply-templates select="cor:CustomsOfficer">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата подписания</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cor:CoordinationDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:CustomsType -->
	<xsl:template match="cor:Customs">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код таможенного органа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:Code"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:OfficeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование таможенного органа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:OfficeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:PersonBaseType -->
	<xsl:template match="cor:CustomsOfficer">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Фамилия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:PersonSurname"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Имя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:PersonName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:PersonMiddleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PersonMiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PersonPost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Должность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PersonPost"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="cor:DTNumber">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:CustomsCode"/>
						<xsl:text>/</xsl:text>
						<xsl:apply-templates select="cat_ru:RegistrationDate" mode="num_date"/>
						<xsl:text>/</xsl:text>
						<xsl:apply-templates select="cat_ru:GTDNumber"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:PersonBaseType -->
	<xsl:template match="cor:Executor">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Фамилия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:PersonSurname"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Имя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:PersonName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:PersonMiddleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PersonMiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PersonPost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Должность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PersonPost"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cor:GoodsInfoType -->
	<xsl:template match="cor:GoodsInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cor:GoodsNumeric"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="cor:GoodsDescription">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cor:GoodsTNVEDCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cor:ChangedGoodsTNVEDCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cor:OriginCountryCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cor:ChangedOriginCountryCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="cor:OriginCountryDoc">
						<xsl:apply-templates select="cor:OriginCountryDoc">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cor:NetWeightQuantity" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cor:CustomsValue" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cor:AddAmount" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cor:CollectedAmount" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cor:ReturnedAmount" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="cor:RiskProfile">
						<xsl:apply-templates select="cor:RiskProfile">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cor:JustificationChangesDocType -->
	<xsl:template match="cor:JustificationChangesDoc">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cat_ru:PrDocumentName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="cor:DocKind='0'">
							<xsl:text>документ отсутствует</xsl:text>
						</xsl:when>
						<xsl:when test="cor:DocKind='1'">
							<xsl:text>сертификат о происхождении товара</xsl:text>
						</xsl:when>
						<xsl:when test="cor:DocKind='2'">
							<xsl:text>декларация о происхождении товара</xsl:text>
						</xsl:when>
						<xsl:when test="cor:DocKind='3'">
							<xsl:text>акт таможенного досмотра</xsl:text>
						</xsl:when>
						<xsl:when test="cor:DocKind='4'">
							<xsl:text>заключение специалиста Центрального экспертно
криминалистического таможенного управления</xsl:text>
						</xsl:when>
						<xsl:when test="cor:DocKind='5'">
							<xsl:text>письмо ФТС России по результатам последующей проверки сертификатов о происхождении товаров</xsl:text>
						</xsl:when>
						<xsl:when test="cor:DocKind='6'">
							<xsl:text>иной документ</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="cor:DocKind"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:DocBaseV4Type -->
	<xsl:template match="cor:OriginCountryDoc">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:apply-templates select="cat_ru:PrDocumentName"/>
		<xsl:if test="cat_ru:PrDocumentNumber">
			<xsl:text> № </xsl:text>
			<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
		</xsl:if>
		<xsl:if test="cat_ru:PrDocumentDate">
			<xsl:text> от </xsl:text>
			<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:DocKindCode">
			<xsl:text> код </xsl:text>
			<xsl:apply-templates select="RUScat_ru:DocKindCode"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cor:RiskProfileType -->
	<xsl:template match="cor:RiskProfile">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:if test="position() != 1"><br/></xsl:if>
		<xsl:for-each select="*">
			<xsl:if test="position() != 1"> - </xsl:if>
			<xsl:choose>
				<xsl:when test="contains(local-name(.), 'Date')">
					<xsl:apply-templates select="." mode="russian_date"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:apply-templates select="."/>
				</xsl:otherwise>
			</xsl:choose>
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
	<xsl:template name="num_date">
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
	<xsl:template match="//*[local-name()='CountryOriginReport']//*" priority="-1">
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
	<xsl:template match="*" mode="num_date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="num_date">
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
