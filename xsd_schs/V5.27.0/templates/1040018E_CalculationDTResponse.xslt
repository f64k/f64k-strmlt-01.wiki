<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.27.0" xmlns:cltESAD_cu="urn:customs.ru:CUESADCommonLeafTypes:5.17.0" xmlns:cdtr="urn:customs.ru:Information:CustomsDocuments:CalculationDTResponse:5.27.0">
	<!-- Шаблон для типа CalculationDTResponseType -->
	<xsl:template match="cdtr:CalculationDTResponse">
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



                  .bordered { border-collapse: collapse; font-family: Arial;}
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
										<b>Результат контроля сумм таможенных платежей, начисляемых к оплате в ходе декларирования товаров</b>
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
							<td class="annot graphMain" style="width:50%">Дата и время формирования результата</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="cdtr:CheckDate" mode="russian_date_time"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Код результата</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="cdtr:CheckResultCode"/>
								<xsl:text> </xsl:text>
								<xsl:choose>
									<xsl:when test="cdtr:CheckResultCode='00'">успешный расчет</xsl:when>
									<xsl:when test="cdtr:CheckResultCode='01'">расчет невозможен - не указано направление перемещения</xsl:when>
									<xsl:when test="cdtr:CheckResultCode='02'">расчет невозможен - не указана дата, на которую производится расчет</xsl:when>
									<xsl:when test="cdtr:CheckResultCode='03'">расчет невозможен - не указан код таможенной процедуры</xsl:when>
									<xsl:when test="cdtr:CheckResultCode='09'">расчет невозможен - иные ошибки</xsl:when>
									<xsl:when test="cdtr:CheckResultCode='99'">cформирован отличающийся расчет</xsl:when>
								</xsl:choose>
							</td>
						</tr>
					</table>
					<xsl:if test="cdtr:CheckResultText">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Комментарий</td>
								<td class="graphMain value" style="width:50%">
									<xsl:for-each select="cdtr:CheckResultText">
										<xsl:apply-templates select="."/>
										<!--xsl:if test="position()!=last()">
											<xsl:text>, </xsl:text>
										</xsl:if-->
									</xsl:for-each>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:for-each select="cdtr:CalculationDT">
						<div class="title marg-top" style="background-color:#aaa">#<xsl:value-of select="position()"/></div>
						<xsl:if test="cdtr:ObjectOrdinal">
							<table>
								<tr>
									<td class="annot graphMain" style="width:50%">Порядковый номер индивидуальной накладной ДТЭГ</td>
									<td class="graphMain value" style="width:50%">
										<xsl:apply-templates select="cdtr:ObjectOrdinal"/>
									</td>
								</tr>
							</table>
						</xsl:if>
						<xsl:if test="cdtr:HouseWaybill">
							<table>
								<tr>
									<td class="annot graphMain" style="width:50%">Номер индивидуальной накладной в реестре ЭГ</td>
									<td class="graphMain value" style="width:50%">
										<xsl:apply-templates select="cdtr:HouseWaybill"/>
									</td>
								</tr>
							</table>
						</xsl:if>
						<xsl:if test="cdtr:DifferentTable">
							<br/>
							<table>
								<tbody>
									<tr class="title" align="center" valign="middle">
										<td class="graphMain bordered" rowspan="2">№№ товара</td>
										<td class="graphMain bordered" rowspan="2">Код ТН ВЭД ЕАЭС</td>
										<td class="graphMain bordered" colspan="5">Таможенные платежи из ДТ</td>
										<td class="graphMain bordered" rowspan="2">Код невозможности расчета</td>
										<td class="graphMain bordered" rowspan="2">Код причины расхождения</td>
										<td class="graphMain bordered" colspan="5">Рассчитанные таможенные платежи, необходимые к уплате</td>
									</tr>
									<tr class="title" align="center" valign="middle">
										<td class="graphMain bordered">сборы</td>
										<td class="graphMain bordered">пошлина</td>
										<td class="graphMain bordered">акциз</td>
										<td class="graphMain bordered">НДС</td>
										<td class="graphMain bordered">Общая сумма</td>
										<td class="graphMain bordered">сборы</td>
										<td class="graphMain bordered">пошлина</td>
										<td class="graphMain bordered">акциз</td>
										<td class="graphMain bordered">НДС</td>
										<td class="graphMain bordered">Общая сумма</td>
									</tr>
									<xsl:for-each select="cdtr:DifferentTable">
										<tr valign="top">
											<td class="bordered" align="center">
												<xsl:if test="cdtr:DifferentText">
													<xsl:attribute name="rowspan"><xsl:value-of select="'2'"/></xsl:attribute>
												</xsl:if>
												<xsl:variable name="tovarNum" select="cdtr:GoodsNumeric"/>
												<a href="#tovar{$tovarNum}">
													<xsl:value-of select="$tovarNum"/>
												</a>
											</td>
											<td class="bordered">
												<xsl:apply-templates select="cdtr:GoodsTNVEDCode"/>
											</td>
											<td class="bordered">
												<xsl:apply-templates select="cdtr:CustomsTax"/>
											</td>
											<td class="bordered">
												<xsl:apply-templates select="cdtr:CustomsDuty"/>
											</td>
											<td class="bordered">
												<xsl:apply-templates select="cdtr:Excise"/>
											</td>
											<td class="bordered">
												<xsl:apply-templates select="cdtr:NDS"/>
											</td>
											<td class="bordered">
												<xsl:apply-templates select="cdtr:Sum"/>
											</td>
											<td class="bordered" align="center">
												<!--xsl:choose>
													<xsl:when test="cdtr:CheckGoodsResultCode='00'">успешный расчет</xsl:when>
													<xsl:when test="cdtr:CheckGoodsResultCode='01'">расчет невозможен - не указан действующий код ТН ВЭД ЕАЭС</xsl:when>
													<xsl:when test="cdtr:CheckGoodsResultCode='02'">расчет невозможен - отсутствуют сведения о количестве в единицах измерения, являющихся основой начисления платежей</xsl:when>
													<xsl:when test="cdtr:CheckGoodsResultCode='03'">расчет невозможен - не указана таможенная стоимость товара, являющейся основой начисления платежей</xsl:when>
													<xsl:when test="cdtr:CheckGoodsResultCode='04'">расчет невозможен - не указана страна происхождения для товаров, подлежащих обложению специальными, антидемпинговыми, компенсационными пошлинами</xsl:when>
													<xsl:when test="cdtr:CheckGoodsResultCode='08'">параметры расчета на подлежат автоматическому контролю</xsl:when>
													<xsl:when test="cdtr:CheckGoodsResultCode='09'">расчет невозможен - иные ошибки</xsl:when>
													<xsl:when test="cdtr:CheckGoodsResultCode='99'">сформирован отличающийся расчет (если производится проверка)</xsl:when>
													<xsl:otherwise><xsl:value-of select="cdtr:CheckGoodsResultCode"/></xsl:otherwise>
												</xsl:choose-->
												<!--xsl:value-of select="cdtr:CheckGoodsResultCode"/-->
												<xsl:choose>
													<xsl:when test="cdtr:CheckGoodsResultCode='00' or cdtr:CheckGoodsResultCode='99'">-</xsl:when>
													<xsl:otherwise>
														<xsl:apply-templates select="cdtr:CheckGoodsResultCode"/>
													</xsl:otherwise>
												</xsl:choose>
											</td>
											<td class="bordered">
												<xsl:for-each select="cdtr:DifferentCode">
													<!--xsl:choose>
														<xsl:when test=".='00'">отличий не обнаружено</xsl:when>
														<xsl:when test=".='01'">ставка не совпадает</xsl:when>
														<xsl:when test=".='02'">сумма не совпадает</xsl:when>
														<xsl:when test=".='03'">СП не совпадает</xsl:when>
														<xsl:when test=".='04'">формат представления данных не совпадает</xsl:when>
														<xsl:when test=".='09'">иное</xsl:when>
														<xsl:otherwise><xsl:value-of select="."/></xsl:otherwise>
													</xsl:choose-->
													<xsl:apply-templates select="."/>
													<xsl:if test="position()!=last()">; </xsl:if>
												</xsl:for-each>
												<!--xsl:if test="cdtr:DifferentText">
													<br/>
													<xsl:text>комментарии: </xsl:text>
													<xsl:apply-templates select="cdtr:DifferentText"/>
												</xsl:if-->
											</td>
											<td class="bordered">
												<xsl:apply-templates select="cdtr:CustomsTaxReCalc"/>
											</td>
											<td class="bordered">
												<xsl:apply-templates select="cdtr:CustomsDutyReCalc"/>
											</td>
											<td class="bordered">
												<xsl:apply-templates select="cdtr:ExciseReCalc"/>
											</td>
											<td class="bordered">
												<xsl:apply-templates select="cdtr:NDSReCalc"/>
											</td>
											<td class="bordered">
												<xsl:apply-templates select="cdtr:SumReCalc"/>
											</td>
										</tr>
										<xsl:if test="cdtr:DifferentText">
											<tr valign="top">
												<td class="bordered" colspan="13">
													<xsl:for-each select="cdtr:DifferentText">
														<xsl:apply-templates select="."/>
														<xsl:if test="position()!=last()">
															<br/>
														</xsl:if>
													</xsl:for-each>
												</td>
											</tr>
										</xsl:if>
									</xsl:for-each>
								</tbody>
							</table>
						</xsl:if>
						<div class="title marg-top">Данные по расчетной части ДТ</div>
						<div>
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:for-each>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:LicenseGoodsType -->
	<xsl:template match="catESAD_cu:LicenseGoods">
		<!--xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
		<xsl:if test="catESAD_cu:AppNumber">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">№ приложения </td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="catESAD_cu:AppNumber"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<table>
			<tr>
				<td class="annot graphMain" style="width:50%">Порядковый номер товара</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="catESAD_cu:GoodsNumericLic"/>
				</td>
			</tr>
		</table>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:RFBasePresentedDocIDType -->
	<xsl:template match="catESAD_cu:RFG44PresentedDocId">
		<!--xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
		<xsl:if test="catESAD_cu:ElectronicDocumentID">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ID документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="catESAD_cu:ElectronicDocumentID"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="catESAD_cu:ElectronicArchID">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ID хранилища ЭД</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="catESAD_cu:ElectronicArchID"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="catESAD_cu:DocumentModeID">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код вида</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="catESAD_cu:DocumentModeID"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа cdtr:CalculationDTType -->
	<xsl:template match="cdtr:CalculationDT">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cdtr:ReferenceData">
				<div class="title marg-top">Справочные данные из ДТ</div>
				<div>
					<xsl:apply-templates select="cdtr:ReferenceData">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="cdtr:CurrencyReCalc">
				<div class="title marg-top">Дата и курсы валют при перерасчете </div>
				<div>
					<xsl:apply-templates select="cdtr:CurrencyReCalc">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="cdtr:PaymentsGrB">
				<div class="title marg-top">Cуммарные платежи  </div>
				<div>
					<xsl:apply-templates select="cdtr:PaymentsGrB">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="cdtr:CheckResultGoods">
				<div class="title marg-top">Товары - платежи</div>
				<xsl:for-each select="cdtr:CheckResultGoods">
					<xsl:apply-templates select=".">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</xsl:for-each>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cdtr:CheckResultGoodType -->
	<xsl:template match="cdtr:CheckResultGoods">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<xsl:variable name="tovarNumHref" select="cdtr:GoodsNumeric"/>
					<td class="annot graphMain" style="width:50%; background-color: #aaa;border-top: 2px solid black;">
						<a name="tovar{$tovarNumHref}"/>Номер товара по ДТ</td>
					<td class="value graphMain" style="width:50%; background-color: #aaa;border-top: 2px solid black;">
						<xsl:value-of select="$tovarNumHref"/>
					</td>
				</tr>
			</table>
			<div class="title marg-top">Справочные данные по товару, которые могут использоваться в расчетах платежей</div>
			<xsl:apply-templates select="cdtr:ReferenceGoodsData">
				<xsl:with-param name="wdth" select="$w"/>
			</xsl:apply-templates>
			<!-- добавлено 25.06.2019 start-->
			<xsl:if test="cdtr:CurrencyReCalc">
				<div class="title marg-top">Дата ставок и курсы валют по товару</div>
				<div>
					<xsl:apply-templates select="cdtr:CurrencyReCalc">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<!-- добавлено 25.06.2019 end -->
			<xsl:if test="cdtr:PaymentCalculation">
				<div class="title marg-top">Платежи по товару - расчет и перерасчет</div>
				<xsl:apply-templates select="cdtr:PaymentCalculation">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</xsl:if>
			<!--xsl:if test="cdtr:PaymentReCalculation">
				<div class="title marg-top">Данные платежей по товару из ДТ - перерасчет</div>
				<xsl:apply-templates select="cdtr:PaymentReCalculation">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</xsl:if-->
			<table>
				<tr>
					<td>&#13;&#10;</td>
				</tr>
				<tr>
					<td>&#13;&#10;</td>
				</tr>
				<tr>
					<td>&#13;&#10;</td>
				</tr>
				<tr>
					<td>&#13;&#10;</td>
				</tr>
				<tr>
					<xsl:variable name="red">
						<xsl:if test="cdtr:CheckGoodsResultCode != '00'">
							<xsl:text>color: red;</xsl:text>
						</xsl:if>
					</xsl:variable>
					<td class="annot graphMain" style="width:50%">Код результата расчета по товару</td>
					<td class="value graphMain" style="width:50%;{$red}">
						<xsl:apply-templates select="cdtr:CheckGoodsResultCode"/>
						<!--xsl:choose>
							<xsl:when test="cdtr:CheckGoodsResultCode='00'">успешный расчет</xsl:when>
							<xsl:when test="cdtr:CheckGoodsResultCode='01'">расчет невозможен - не указан действующий код ТН ВЭД ЕАЭС</xsl:when>
							<xsl:when test="cdtr:CheckGoodsResultCode='02'">расчет невозможен - отсутствуют сведения о количестве в единицах измерения, являющихся основой начисления платежей</xsl:when>
							<xsl:when test="cdtr:CheckGoodsResultCode='03'">расчет невозможен - не указана таможенная стоимость товара, являющейся основой начисления платежей</xsl:when>
							<xsl:when test="cdtr:CheckGoodsResultCode='04'">расчет невозможен - не указана страна происхождения для товаров, подлежащих обложению специальными, антидемпинговыми, компенсационными пошлинами</xsl:when>
							<xsl:when test="cdtr:CheckGoodsResultCode='08'">параметры расчета не подлежат автоматическому контролю</xsl:when>
							<xsl:when test="cdtr:CheckGoodsResultCode='09'">расчет невозможен - иные ошибки</xsl:when>
							<xsl:when test="cdtr:CheckGoodsResultCode='99'">сформирован отличающийся расчет</xsl:when>
							<xsl:otherwise><xsl:value-of select="cdtr:CheckGoodsResultCode"/></xsl:otherwise>
						</xsl:choose-->
					</td>
				</tr>
				<tr>
					<td>&#13;&#10;</td>
				</tr>
				<tr>
					<td>&#13;&#10;</td>
				</tr>
				<tr>
					<td>&#13;&#10;</td>
				</tr>
				<tr>
					<td>&#13;&#10;</td>
				</tr>
			</table>
			<xsl:if test="cdtr:CommentTovar">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Комментарий по товару</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdtr:CommentTovar"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cdtr:CountriesType -->
	<xsl:template match="cdtr:Countries">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cdtr:DispatchCountryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Страна отправления</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdtr:DispatchCountryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdtr:DestinationCountryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Страна назначения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdtr:DestinationCountryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdtr:TradeCountryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Буквенный код торгующей страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdtr:TradeCountryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdtr:OriginCountryName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Страна происхождения товара</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdtr:OriginCountryName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cdtr:Currency -->
	<xsl:template match="cdtr:Currency">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cdtr:CurrencyRate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Курс валюты контракта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdtr:CurrencyRate" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdtr:CurrencyCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код валюты контракта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdtr:CurrencyCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdtr:CurrencyUSD">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Курс доллара</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdtr:CurrencyUSD" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdtr:CurrencyEURO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Курс ЕВРО</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdtr:CurrencyEURO" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата курсов валют</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cdtr:CurrencyDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cdtr:CurrencyReCalc -->
	<xsl:template match="cdtr:CurrencyReCalc">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cdtr:CurrencyDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cdtr:CurrencyRate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Курс валюты контракта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdtr:CurrencyRate" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdtr:CurrencyCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код валюты контракта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdtr:CurrencyCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdtr:CurrencyUSD">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Курс доллара</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdtr:CurrencyUSD" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdtr:CurrencyEURO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Курс ЕВРО</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdtr:CurrencyEURO" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		
		</div>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:ESADCustomsProcedureType -->
	<xsl:template match="cdtr:ESADCustomsProcedure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:for-each select="*">
			<xsl:value-of select="."/>
			<xsl:if test="position()!=last()">
				<xsl:text> </xsl:text>
			</xsl:if>
		</xsl:for-each>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код заявляемой таможенной процедуры в соответствии с классификатором видов таможенных процедур / «00» - для припасов</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="catESAD_cu:MainCustomsModeCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код предшествующей таможенной процедуры в соответствии с классификатором видов таможенных процедур / «00» - для припасов</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="catESAD_cu:PrecedingCustomsModeCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Особенность перемещения товаров в соответствии с классификатором особенностей перемещения товаров</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="catESAD_cu:GoodsTransferFeature"/>
					</td>
				</tr>
			</table>
		</div-->
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:CUPresentedDocumentsType -->
	<xsl:template match="cdtr:ESADout_CUPresentedDocument">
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
					<xsl:apply-templates select="catESAD_cu:CustomsCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:PresentedDocumentModeCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:DocumentBeginActionsDate" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:DocumentEndActionsDate" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:PresentingLackingDate" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="catESAD_cu:TemporaryImportCode=1">
							<xsl:text>если срок временного ввоз/вывоза менее 1 года</xsl:text>
						</xsl:when>
						<xsl:when test="catESAD_cu:TemporaryImportCode=2">
							<xsl:text>если срок временного ввоз/вывоза более 1 года</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="catESAD_cu:TemporaryImportCode"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:TemporaryStorageImportDate" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:CustomsPaymentModeCodeType"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:SupplyStatus"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:CountryCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:SpecialSimplifiedCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:TotalDocuments"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:PreferenciiCountryCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:PreferenciiDocID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:ProcessingGoodsCost" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="catESAD_cu:ProvidingIndicationMark=0">
							<xsl:text>документ не представлен при подаче ДТ</xsl:text>
						</xsl:when>
						<xsl:when test="catESAD_cu:ProvidingIndicationMark=1">
							<xsl:text>документ представлен при подаче ДТ</xsl:text>
						</xsl:when>
						<xsl:when test="catESAD_cu:ProvidingIndicationMark=2">
							<xsl:text>документ не представлен в соответствии с частью 2 п</xsl:text>
						</xsl:when>
						<xsl:when test="catESAD_cu:ProvidingIndicationMark=3">
							<xsl:text>документ представлен (будет представлен) после выпуска товаров</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:apply-templates select="catESAD_cu:ProvidingIndicationMark"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:RecordID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:ExecutiveBodyID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="catESAD_cu:LicenseGoods">
						<xsl:apply-templates select="catESAD_cu:LicenseGoods">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="catESAD_cu:RFG44PresentedDocId">
						<xsl:apply-templates select="catESAD_cu:RFG44PresentedDocId">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:TIRPageNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:TIRHolderID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:RegNumberDocument"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:AutomobileType -->
	<xsl:template match="cdtr:GoodsAutomobile">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:Model"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:Mark"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:MarkCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:OfftakeYear"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates mode="Quanity1" select="catESAD_cu:EngineVolumeQuanity"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:VINID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:BodyID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:EngineID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:ChassisID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:CabID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:EmergencyDeviceID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:IdentityCardNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:CarCostInfo/catESAD_cu:CarCost" mode="translate_number"/>
					<xsl:text> </xsl:text>
					<xsl:apply-templates select="catESAD_cu:CarCostInfo/catESAD_cu:CarCostCurrencyCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="catESAD_cu:EngineMaxPowerMeasure">
						<xsl:apply-templates mode="Quanity1" select="."/>
						<br/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates mode="Quanity1" select="catESAD_cu:PassedKilometerQuantity"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:ESADout_CUCustomsPaymentType -->
	<xsl:template match="cdtr:GrB_FromDT">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:PaymentModeCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:PaymentAmount" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:PaymentCurrencyCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:CurrencyRate" mode="translate_number"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:ESADout_CUCustomsPaymentType -->
	<xsl:template match="cdtr:GrB_ReCalc">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:PaymentModeCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:PaymentAmount" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:PaymentCurrencyCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:CurrencyRate" mode="translate_number"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:CUCustomsPaymentCalculationType -->
	<xsl:template match="cdtr:PaymentCalculation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cdtr:PaymentLineCalculation">
				<div class="title marg-top" style="background-color:#aaaaaa">Платеж из ДТ (47 гр.)</div>
				<table style="width: 100%;">
					<tr class="title">
						<td class="graphMain bordered" width="16%">Вид</td>
						<td class="graphMain bordered" width="16%">Основа начисления</td>
						<td class="graphMain bordered" width="16%">Ставка</td>
						<td class="graphMain bordered" width="16%">Сумма</td>
						<td class="graphMain bordered" width="16%">СП</td>
						<td class="graphMain bordered">Дата</td>
					</tr>
					<xsl:for-each select="cdtr:PaymentLineCalculation">
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</table>
				<!--xsl:apply-templates select="cdtr:PaymentLineCalculation">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates-->
			</xsl:if>
			<xsl:if test="cdtr:PaymentLineRecalculation">
				<div class="title marg-top">Перерасчитанный платеж</div>
				<table style="width:100%">
					<xsl:for-each select="cdtr:PaymentLineRecalculation">
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</table>
			</xsl:if>
			<xsl:if test="cdtr:DifferentCode">
				<xsl:variable name="red">
					<xsl:if test="cdtr:DifferentCode != '00'">
						<xsl:text>color: red;</xsl:text>
					</xsl:if>
				</xsl:variable>
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код отличий</td>
						<td class="value graphMain" style="width:50%;{$red}">
							<xsl:value-of select="cdtr:DifferentCode"/>
							<xsl:text> </xsl:text>
							<xsl:choose>
								<xsl:when test="cdtr:DifferentCode='00'">
									<xsl:text> - отличий не обнаружено</xsl:text>
								</xsl:when>
								<xsl:when test="cdtr:DifferentCode='01'">
									<xsl:text> - ставка не совпадает</xsl:text>
								</xsl:when>
								<xsl:when test="cdtr:DifferentCode='02'">
									<xsl:text> - сумма не совпадает</xsl:text>
								</xsl:when>
								<xsl:when test="cdtr:DifferentCode='03'">
									<xsl:text> - СП не совпадает</xsl:text>
								</xsl:when>
								<xsl:when test="cdtr:DifferentCode='04'">
									<xsl:text> - формат представления данных не совпадает</xsl:text>
								</xsl:when>
								<xsl:when test="cdtr:DifferentCode='05'">
									<xsl:text> - основа начисления не совпадает</xsl:text>
								</xsl:when>
								<xsl:when test="cdtr:DifferentCode='06'">
									<xsl:text> - дата курсов валют не совпадает</xsl:text>
								</xsl:when>
								<xsl:when test="cdtr:DifferentCode='07'">
									<xsl:text> - преференция неприменима</xsl:text>
								</xsl:when>
								<xsl:when test="cdtr:DifferentCode='09'">
									<xsl:text> - иное</xsl:text>
								</xsl:when>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdtr:DifferentText">
				<xsl:variable name="diffText">
					<xsl:for-each select="cdtr:DifferentText">
						<xsl:value-of select="."/>
					</xsl:for-each>
				</xsl:variable>
				<xsl:choose>
					<!--xsl:when test="cdtr:CriterionGroup and cdtr:CriterionNum"></xsl:when-->
					<xsl:when test="contains($diffText,'авторег') or contains($diffText, 'автовып')"/>
					<xsl:otherwise>
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Комментарий по отличиям</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="cdtr:DifferentText"/>
								</td>
							</tr>
						</table>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:CUCustomsPaymentCalculationType -->
	<xsl:template match="cdtr:PaymentLineRecalculation|cdtr:PaymentLineCalculation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
		<tr>
			<td class="bordered" width="16%">
				<xsl:apply-templates select="catESAD_cu:PaymentModeCode"/>
			</td>
			<td class="bordered" width="16%">
				<xsl:if test="catESAD_cu:TaxBase">
					<xsl:apply-templates select="catESAD_cu:TaxBase"/>
					<xsl:if test="catESAD_cu:TaxBaseCurrencyCode">
						<xsl:text> (</xsl:text>
						<xsl:apply-templates select="catESAD_cu:TaxBaseCurrencyCode"/>
						<xsl:text>)</xsl:text>
					</xsl:if>
					<xsl:text> </xsl:text>
				</xsl:if>
				<xsl:apply-templates select="catESAD_cu:NumberGroup"/>
			</td>
			<td class="bordered" width="16%">
				<xsl:choose>
					<xsl:when test="local-name(.)='PaymentLineRecalculation'">
						<xsl:if test="not(catESAD_cu:ComparisonResult) or catESAD_cu:ComparisonResult=1 or catESAD_cu:ComparisonResult='true'">
							<xsl:call-template name="rate">
								<xsl:with-param name="rate" select="."/>
							</xsl:call-template>
						</xsl:if>
						<xsl:if test="catESAD_cu:ComparisonResult=0 or catESAD_cu:ComparisonResult='false'">
							<xsl:call-template name="rate2">
								<xsl:with-param name="rate2" select="."/>
							</xsl:call-template>
						</xsl:if>
					</xsl:when>
					<xsl:otherwise>
						<xsl:call-template name="rate">
							<xsl:with-param name="rate" select="."/>
						</xsl:call-template>
					</xsl:otherwise>
				</xsl:choose>
			</td>
			<td class="bordered" width="16%">
				<xsl:if test="catESAD_cu:PaymentAmount">
					<xsl:value-of select="format-number(catESAD_cu:PaymentAmount,'0.00')"/>
				</xsl:if>
			</td>
			<td class="bordered" width="16%">
				<xsl:apply-templates select="catESAD_cu:PaymentCode"/>
			</td>
			<td class="bordered">
				<xsl:apply-templates select="catESAD_cu:RateUseDate" mode="russian_date"/>
			</td>
		</tr>
		<!--/div-->
	</xsl:template>
	<xsl:template name="rate">
		<xsl:param name="rate"/>
		<xsl:value-of select="$rate/catESAD_cu:Rate"/>
		<xsl:if test="$rate/catESAD_cu:PaymentModeCode != 10">
			<xsl:text> </xsl:text>
			<xsl:choose>
				<xsl:when test="$rate/catESAD_cu:RateTypeCode = '*'">
					<xsl:text> (</xsl:text>
					<xsl:apply-templates select="$rate/catESAD_cu:RateCurrencyCode"/>
					<xsl:if test="$rate/catESAD_cu:RateTNVEDQualifierCode">
						<xsl:if test="$rate/catESAD_cu:RateCurrencyCode">
							<xsl:text>/</xsl:text>
						</xsl:if>
						<xsl:apply-templates select="$rate/catESAD_cu:RateTNVEDQualifierCode"/>
					</xsl:if>
					<xsl:text>)</xsl:text>
				</xsl:when>
				<xsl:otherwise>
					<xsl:if test="$rate/catESAD_cu:Rate">%</xsl:if>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:if>
		<xsl:if test="$rate/catESAD_cu:NumberDays">
			<xsl:text>x</xsl:text>
			<xsl:apply-templates select="$rate/catESAD_cu:NumberDays"/>
		</xsl:if>
	</xsl:template>
	<xsl:template name="rate2">
		<xsl:param name="rate2"/>
		<xsl:apply-templates select="$rate2/catESAD_cu:Rate2"/>
		<xsl:if test="$rate2/catESAD_cu:PaymentModeCode != 10">
			<xsl:text> </xsl:text>
			<xsl:choose>
				<xsl:when test="$rate2/catESAD_cu:RateTypeCode2 = '*'">
					<xsl:text> (</xsl:text>
					<xsl:apply-templates select="$rate2/catESAD_cu:RateCurrencyCode2"/>
					<xsl:if test="$rate2/catESAD_cu:RateTNVEDQualifierCode2">
						<xsl:if test="$rate2/catESAD_cu:RateCurrencyCode2">
							<xsl:text>/</xsl:text>
						</xsl:if>
						<xsl:apply-templates select="$rate2/catESAD_cu:RateTNVEDQualifierCode2"/>
					</xsl:if>
					<xsl:text>)</xsl:text>
				</xsl:when>
				<xsl:otherwise>
					<xsl:if test="$rate2/catESAD_cu:Rate2">%</xsl:if>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:if>
		<xsl:if test="$rate2/catESAD_cu:NumberDays2">
			<xsl:text>x</xsl:text>
			<xsl:apply-templates select="$rate2/catESAD_cu:NumberDays2"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cdtr:PaymentReCalculationType -->
	<xsl:template match="cdtr:PaymentReCalculation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:if test="cdtr:PaymentLineRecalculation">
						<xsl:apply-templates select="cdtr:PaymentLineRecalculation">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="cdtr:DifferentCode='00'">
							<xsl:text>отличий не обнаружено</xsl:text>
						</xsl:when>
						<xsl:when test="cdtr:DifferentCode='01'">
							<xsl:text>ставка не совпадает</xsl:text>
						</xsl:when>
						<xsl:when test="cdtr:DifferentCode='02'">
							<xsl:text>сумма не совпадает</xsl:text>
						</xsl:when>
						<xsl:when test="cdtr:DifferentCode='03'">
							<xsl:text>СП не совпадает</xsl:text>
						</xsl:when>
						<xsl:when test="cdtr:DifferentCode='04'">
							<xsl:text>формат представления данных не совпадает</xsl:text>
						</xsl:when>
						<xsl:when test="cdtr:DifferentCode='09'">
							<xsl:text>иное</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:apply-templates select="cdtr:DifferentCode"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="cdtr:DifferentText">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cdtr:PaymentsGrBType -->
	<xsl:template match="cdtr:PaymentsGrB">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cdtr:GrB_FromDT">
				<div class="title marg-top">Суммарные платежи из ДТ (гр.B)</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Код вида таможенного платежа по классификатору видов налогов, сборов и иных платежей, взимание которых возложено на таможенные органы</td>
							<td class="graphMain bordered">Сумма платежа </td>
							<td class="graphMain bordered">Цифровой код валюты суммы платежа</td>
							<td class="graphMain bordered">Курс валюты платежа </td>
						</tr>
						<xsl:for-each select="cdtr:GrB_FromDT">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="cdtr:GrB_ReCalc">
				<div class="title marg-top">Cуммарные платежи - перерасчет</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Код вида таможенного платежа по классификатору видов налогов, сборов и иных платежей, взимание которых возложено на таможенные органы</td>
							<td class="graphMain bordered">Сумма платежа </td>
							<td class="graphMain bordered">Цифровой код валюты суммы платежа</td>
							<td class="graphMain bordered">Курс валюты платежа </td>
						</tr>
						<xsl:for-each select="cdtr:GrB_ReCalc">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:CUPreferenciiType -->
	<xsl:template match="cdtr:Preferencii">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Таможенные сборы</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="catESAD_cu:CustomsTax"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Таможенная пошлина</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="catESAD_cu:CustomsDuty"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Акцизы</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="catESAD_cu:Excise"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Налог на добавленную стоимость</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="catESAD_cu:Rate"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cdtr:ReferenceDataType -->
	<xsl:template match="cdtr:ReferenceData">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<!--td class="annot graphMain" style="width:50%">ИМ, ЭК, ТТ. Первый подраздел гр.1 ДТ/ТД</td-->
					<td class="annot graphMain" style="width:50%">Гр.1</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cdtr:CustomsProcedure"/>
						<xsl:text> </xsl:text>
						<xsl:apply-templates select="cdtr:CustomsModeCode"/>
					</td>
				</tr>
			</table>
			<!--xsl:if test="cdtr:CustomsModeCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код таможенной процедуры в соответствии с классификатором видов таможенных процедур. Гр. 1. Второй подраздел ДТ. Первый элемент первого подраздела гр. 37/«00» – для припасов</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cdtr:CustomsModeCode"/>
						</td>
					</tr>
				</table>
			</xsl:if-->
			<xsl:if test="cdtr:DeclarationKind">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код особенности декларирования товаров по классификатору особенностей таможенного декларирования товаров. Гр.7 ДТ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdtr:DeclarationKind"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата составления (представления)  ДТ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cdtr:ExecutionDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cdtr:Countries">
				<div class="title marg-top">Коды стран</div>
				<div>
					<xsl:apply-templates select="cdtr:Countries">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="cdtr:Currency">
				<div class="title marg-top">Дата и курсы валют из ДТ</div>
				<div>
					<xsl:apply-templates select="cdtr:Currency">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cdtr:ReferenceGoodsDataType -->
	<xsl:template match="cdtr:ReferenceGoodsData">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cdtr:GoodsDescription">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование товаров Гр.31</td>
						<td class="graphMain value" style="width:50%">
							<!--
							<xsl:for-each select="cdtr:GoodsDescription">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
     оставлен 1-ый эл-т, а то бывают очень длинные описания - здесь они вроде не нужны-->
							<xsl:apply-templates select="cdtr:GoodsDescription"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdtr:GrossWeightQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вес товара, брутто (кг). Гр.35</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdtr:GrossWeightQuantity" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdtr:NetWeightQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вес товара, нетто (кг). Гр.38</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdtr:NetWeightQuantity" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdtr:NetWeightQuantity2">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вес товара, нетто без учета всех видов упаковки. Гр.38</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdtr:NetWeightQuantity2" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdtr:InvoicedCost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Цена/ стоимость товара. Гр.42</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdtr:InvoicedCost" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdtr:CustomsCost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Таможенная стоимость товара. Гр.45</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdtr:CustomsCost" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdtr:GoodsTNVEDCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код товара по ТН ВЭД ЕАЭС. Гр.33</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdtr:GoodsTNVEDCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdtr:GoodsAddTNVEDCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код товара в соответствии с классификатором дополнительной таможенной информации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdtr:GoodsAddTNVEDCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdtr:OriginCountryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код страны происхождения. Гр.34</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdtr:OriginCountryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cdtr:Preferencii">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Преференции Гр.36</td>
						<td class="value graphMain" style="width:50%">
							<xsl:for-each select="cdtr:Preferencii/*">
								<xsl:apply-templates select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text> </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
				<!--div class="title marg-top">Преференции Гр.36</div>
				<div>
					<xsl:apply-templates select="cdtr:Preferencii">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div-->
			</xsl:if>
			<!--xsl:if test="cdtr:ESADout_CUPresentedDocument">
				<div class="title marg-top">Представленные документы. Гр. 44</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Наименование</td>
							<td class="graphMain bordered">Номер</td>
							<td class="graphMain bordered">Дата</td>
							<td class="graphMain bordered">Код ТО</td>
							<td class="graphMain bordered">Код вида</td>
							<td class="graphMain bordered">Дата начала действия</td>
							<td class="graphMain bordered">Дата окончания действия</td>
							<td class="graphMain bordered">Дата представления недостающего документа</td>
							<td class="graphMain bordered">Код срока временного ввоза</td>
							<td class="graphMain bordered">Заявляемый срок</td>
							<td class="graphMain bordered">Код вида таможенного платежа</td>
							<td class="graphMain bordered">Статус поставки</td>
							<td class="graphMain bordered">Код страны в которой выдан сертификат</td>
							<td class="graphMain bordered">Код вида специальных упрощений</td>
							<td class="graphMain bordered">Общее количество документов</td>
							<td class="graphMain bordered">Код страны классификации документов</td>
							<td class="graphMain bordered">Идентификатор документа</td>
							<td class="graphMain bordered">Стоимость операций</td>
							<td class="graphMain bordered">Признак представления документа</td>
							<td class="graphMain bordered">Уникальный ID записи</td>
							<td class="graphMain bordered">ID исполнительного органа</td>
							<td class="graphMain bordered">Сведения о декларируемом товаре по лицензии</td>
							<td class="graphMain bordered">Дополнительные технологические идентификаторы</td>
							<td class="graphMain bordered">Порядковый номер листа книжки МДП</td>
							<td class="graphMain bordered">ID держателя книжки МДП</td>
							<td class="graphMain bordered">Рег.номер таможенного документа</td>
						</tr>
						<xsl:for-each select="cdtr:ESADout_CUPresentedDocument">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if-->
			<xsl:if test="cdtr:SupplementaryGoodsQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Количество товара в ДЕИ Гр.41</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdtr:SupplementaryGoodsQuantity"/>
						</td>
					</tr>
				</table>
				<!--div class="title marg-top">Количество товара в ДЕИ. Гр.41</div>
				<div>
					<xsl:apply-templates select="cdtr:SupplementaryGoodsQuantity">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div-->
			</xsl:if>
			<xsl:if test="cdtr:SupplementaryGoodsQuantity1">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Количество товара в единице измерения, отличной от основной и дополнительной</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdtr:SupplementaryGoodsQuantity1"/>
						</td>
					</tr>
				</table>
				<!--div class="title marg-top">Количество товара в единице измерения, отличной от основной и дополнительной (элемент 1 Гр.31)</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Количество товара в единице измерения</td>
							<td class="graphMain bordered">Условное обозначение единицы измерения</td>
							<td class="graphMain bordered">Код единицы измерения в соответствии с единицами измерения, применяемыми в ТН ВЭД ЕАЭС</td>
						</tr>
						<xsl:for-each select="cdtr:SupplementaryGoodsQuantity1">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table-->
			</xsl:if>
			<xsl:if test="cdtr:ESADCustomsProcedure">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Процедура. Гр.37</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cdtr:ESADCustomsProcedure"/>
						</td>
					</tr>
				</table>
				<!--div class="title marg-top">Процедура.Гр 37</div>
				<div>
					<xsl:apply-templates select="cdtr:ESADCustomsProcedure">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div-->
			</xsl:if>
			<xsl:if test="cdtr:GoodsAutomobile">
				<div class="title marg-top">Сведения об автомобилях. Гр. 31</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Марка, модель</td>
							<td class="graphMain bordered">Наименование марки</td>
							<td class="graphMain bordered">Код марки</td>
							<td class="graphMain bordered">Год изготовления</td>
							<td class="graphMain bordered">Рабочий объем двигателя</td>
							<td class="graphMain bordered">ID (VIN)</td>
							<td class="graphMain bordered">ID кузова (прицепа)</td>
							<td class="graphMain bordered">ID двигателя</td>
							<td class="graphMain bordered">ID шасси</td>
							<td class="graphMain bordered">ID кабины</td>
							<td class="graphMain bordered">ID экстренных оперативных служб</td>
							<td class="graphMain bordered">Удостоверение</td>
							<td class="graphMain bordered">Стоимость</td>
							<td class="graphMain bordered">Примечание: грузоподъемность / мощность</td>
							<td class="graphMain bordered">Пробег</td>
						</tr>
						<xsl:for-each select="cdtr:GoodsAutomobile">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:SupplementaryQuantityType -->
	<xsl:template match="cdtr:SupplementaryGoodsQuantity|cdtr:SupplementaryGoodsQuantity1">
		<xsl:value-of select="translate(cat_ru:GoodsQuantity, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="cat_ru:MeasureUnitQualifierName"/>
		<xsl:text/>
		<xsl:if test="cat_ru:MeasureUnitQualifierCode">
			<xsl:text> (</xsl:text>
			<xsl:apply-templates select="cat_ru:MeasureUnitQualifierCode"/>
			<xsl:text>)</xsl:text>
		</xsl:if>
		<xsl:if test="position()!=last()">
			<xsl:text>; </xsl:text>
		</xsl:if>
		<!--xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Количество товара в единице измерения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="translate(cat_ru:GoodsQuantity, '.', ',')"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:MeasureUnitQualifierName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Условное обозначение единицы измерения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:MeasureUnitQualifierName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:MeasureUnitQualifierCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код единицы измерения в соответствии с единицами измерения, применяемыми в ТН ВЭД ЕАЭС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:MeasureUnitQualifierCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div-->
	</xsl:template>
	<!-- Шаблон для типа cat_ru:SupplementaryQuantityType -->
	<!--xsl:template match="cdtr:SupplementaryGoodsQuantity1">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="translate(cat_ru:GoodsQuantity, '.', ',')"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="cat_ru:MeasureUnitQualifierName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="cat_ru:MeasureUnitQualifierCode"/>
				</td>
			</tr>
		</div>
	</xsl:template-->
	<xsl:template mode="Quanity1" match="*">
		<xsl:apply-templates select="catESAD_cu:MeasuredAmount" mode="translate_number"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="catESAD_cu:MeasureUnitQualifierName"/>
		<xsl:text/>
		<xsl:if test="catESAD_cu:MeasureUnitQualifierCode">
			<xsl:text> (</xsl:text>
			<xsl:apply-templates select="catESAD_cu:MeasureUnitQualifierCode"/>
			<xsl:text>)</xsl:text>
		</xsl:if>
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
	<xsl:template match="//*[local-name()='CalculationDTResponse']//*" priority="-1">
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
	<xsl:template match="*" mode="russian_date_time">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
			<xsl:text> </xsl:text>
			<xsl:value-of select="substring(., 12, 8)"/>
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
			<xsl:value-of select="translate(.,'.', ',')"/>
		</element>
	</xsl:template>
</xsl:stylesheet>
