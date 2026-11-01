<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:cltESAD_cu="urn:customs.ru:CUESADCommonLeafTypes:5.17.0" xmlns:grn_cat="urn:customs.ru:Information:GuaranteeDocuments:GuaranteeCommonAggregateTypesCust:5.24.0" xmlns:nsi_res="urn:customs.ru:Information:NSIPayResult:5.24.0">
	<!-- Шаблон для типа NSIPayResultType -->
	<xsl:template match="nsi_res:NSIPayResult">
		<html>
			<head>
				<style>
					body {
					background: #cccccc;
					}

					div.page {
					width: 270mm;
					margin: 10px auto;
					margin-top: 6pt;
					margin-bottom: 6pt;
					padding: 10mm;
					background: #ffffff;
					border: solid 1pt #000000;
					}

					.marg-top
					{
					margin-top:5mm;
					margin-bottom:2mm;
					font-family: Verdana;
					font-size: 11pt;
					}

					.marg-topi
					{
					margin-top:3mm;
					margin-bottom:1mm;
					font-family: Verdana;
					font-size: 10pt;
					font-style:italic;
					font-weight:bold;
					}

					table
					{
					width: 100%;
					border: 0;
					empty-cells: show;
					border-collapse: collapse;
					margin-top: 1px;
					font-family: Verdana;
					font-size: 10pt;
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
					font-size: 9pt;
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
					<!-- Заголовок документа -->
					<table class="w190">
						<tbody>
							<tr>
								<td align="center" class="graphMain">
									<font size="3">
										<b>
										Результат выборки данных из НСИ по коду ТН ВЭД
										</b>
										<br/>
										<br/>
                    Необходимо осуществить выбор ставки
                  </font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<!-- Общие данные до товаров  -->
					<table class="w190">
						<tr>
							<!-- Дата и время формирования ответа -->
							<td class="annot graphMain" style="width:50%">Дата и время формирования ответа</td>
							<td class="value graphMain" style="width:50%">
								<!-- дата -->
								<xsl:call-template name="russian_date">
									<xsl:with-param name="dateIn" select="nsi_res:DocumentDateTime"/>
								</xsl:call-template>
								<xsl:text> </xsl:text>
								<!-- время -->
								<xsl:value-of select="substring(nsi_res:DocumentDateTime, 12,8)"/>
							</td>
						</tr>
						<tr>
							<!-- Код результата -->
							<td class="annot graphMain" style="width:50%">Код результата</td>
							<td class="value graphMain" style="width:50%">
								<xsl:choose>
									<xsl:when test="nsi_res:ResultCode=0">успешная выборка</xsl:when>
									<xsl:when test="nsi_res:ResultCode=1">ошибка в запросе - не указано направление перемещения</xsl:when>
									<xsl:when test="nsi_res:ResultCode=2">ошибка в запросе - не указана дата, на которую производится выборка</xsl:when>
									<xsl:when test="nsi_res:ResultCode=9">прочие ошибки</xsl:when>
									<xsl:otherwise>неизвестный код результата : <xsl:value-of select="nsi_res:ResultCode"/>
									</xsl:otherwise>
								</xsl:choose>
							</td>
						</tr>
						<xsl:if test="nsi_res:Comment">
							<!-- Комментарий -->
							<tr>
								<td class="annot graphMain" style="width:50%">Комментарий </td>
								<td class="graphMain value" style="width:50%">
									<xsl:for-each select="nsi_res:Comment">
										<xsl:value-of select="."/>
									</xsl:for-each>
								</td>
							</tr>
						</xsl:if>
						<!-- ОБЩАЯ ИНФОРМАЦИЯ ИЗ ЗАПРОСА  -->
						<xsl:for-each select="nsi_res:CommonInquiryInfo">
							<tr class="title">
								<td class="annot graphMain">Общая информация из запроса : </td>
							</tr>
							<tr>
								<td class="annot graphMain" style="width:50%">Направление перемещения товаров</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="nsi_res:GoodsDirection"/>
								</td>
							</tr>
							<tr>
								<td class="annot graphMain" style="width:50%">Код таможенной процедуры</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="nsi_res:CustomsModeCode"/>
								</td>
							</tr>
							<xsl:if test="nsi_res:CalcSign">
								<tr>
									<td class="annot graphMain" style="width:50%">Признак расчета</td>
									<td class="value graphMain" style="width:50%">
										<xsl:choose>
											<xsl:when test="nsi_res:CalcSign=0">без особенностей</xsl:when>
											<xsl:when test="nsi_res:CalcSign=1">физ. лица</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="nsi_res:CalcSign"/>
											</xsl:otherwise>
										</xsl:choose>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="nsi_res:CheckDate">
								<tr>
									<td class="annot graphMain" style="width:50%">Дата, на которую необходимо произвести выбор данных из НСИ</td>
									<td class="value graphMain" style="width:50%">
										<xsl:call-template name="russian_date">
											<xsl:with-param name="dateIn" select="nsi_res:CheckDate"/>
										</xsl:call-template>
									</td>
								</tr>
							</xsl:if>
							<!--  Инфа по товару из запроса - Маршрут -->
							<xsl:if test="nsi_res:RouteInfo">
								<tr>
									<td class="annot graphMain" style="width:50%">Коды стран-членов ЕАЭС, через которые происходит транзит товаров</td>
									<td class="value graphMain" style="width:50%">
										<xsl:for-each select="nsi_res:RouteInfo">
											<xsl:apply-templates select="."/>
										</xsl:for-each>
									</td>
								</tr>
							</xsl:if>
						</xsl:for-each>
						<!-- ДАННЫЕ ПО ВАЛЮТЕ -->
						<xsl:for-each select="nsi_res:Currency">
							<tr class="title">
								<td class="annot graphMain">Дата и курсы валют :</td>
							</tr>
							<tr>
								<td class="annot graphMain" style="width:50%">Дата курсов валют</td>
								<td class="value graphMain" style="width:50%">
									<xsl:call-template name="russian_date">
										<xsl:with-param name="dateIn" select="nsi_res:CurrencyDate"/>
									</xsl:call-template>
								</td>
							</tr>
							<xsl:if test="nsi_res:CurrencyUSD">
								<tr>
									<td class="annot graphMain" style="width:50%">Курс доллара</td>
									<td class="value graphMain" style="width:50%">
										<xsl:value-of select="nsi_res:CurrencyUSD"/>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="nsi_res:CurrencyEURO">
								<tr>
									<td class="annot graphMain" style="width:50%">Курс ЕВРО</td>
									<td class="value graphMain" style="width:50%">
										<xsl:value-of select="nsi_res:CurrencyEURO"/>
									</td>
								</tr>
							</xsl:if>
							<xsl:for-each select="nsi_res:Currency">
								<tr>
									<td class="annot graphMain" style="width:50%">Код и курс валюты, требуемой для расчетов</td>
									<td class="value graphMain" style="width:50%">
										<xsl:if test="nsi_res:CurrencyCode">
											<xsl:value-of select="nsi_res:CurrencyCode"/>
										</xsl:if>
										<xsl:if test="nsi_res:CurrencyRate">
											<xsl:text> (</xsl:text>
											<xsl:value-of select="nsi_res:CurrencyRate"/>
											<xsl:text>)</xsl:text>
										</xsl:if>
									</td>
								</tr>
							</xsl:for-each>
						</xsl:for-each>
					</table>
					<!-- ДАННЫЕ ПО ТОВАРАМ - заголовок -->
					<div class="title marg-top">Данные по товарам</div>
					<!-- Данные по товарам - таблица начало -->
					<xsl:apply-templates select="nsi_res:GoodsInfo"/>
					<!-- <xsl:for-each select="nsi_res:GoodsInfo">  -->
					<!-- Данные по товарам - таблица конец -->
					
					<xsl:if test="nsi_res:HouseShipment">
						<br/>
						<br/>
						<div class="title marg-top" style="background-color: #aaa;">Данные по индивидуальным накладным ДТЭГ</div>
						<xsl:for-each select="nsi_res:HouseShipment">
							<table class="w190">
								<tbody>
									<tr class="title">
										<td class="value graphMain">
											<br/> Индивидуальная накладная № <xsl:value-of select="nsi_res:ObjectOrdinal"/>
											<br/>
										</td>
										<td class="value graphMain"> </td>
									</tr>
									<tr>
										<td class="annot graphMain" style="width:50%">Уникальный идентификатор партии товаров</td>
										<td class="value graphMain" style="width:50%"><xsl:value-of select="nsi_res:WayBillID"/></td>
									</tr>
								</tbody>
							</table>
							<div class="title marg-top" style="background-color:#ccc;">Данные по товарам</div>
							<xsl:apply-templates select="nsi_res:GoodsInfo">
								<xsl:with-param name="HouseShipment" select="position()"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</xsl:if>
					
				</div>
				<!-- <div class="page">  -->
			</body>
		</html>
	</xsl:template>
	<!-- Завершение Шаблона для типа NSIPayResultType -->
	<!-- Данные по товарам -->
	<xsl:template match="nsi_res:GoodsInfo">
		<xsl:param name="HouseShipment"/>
		<xsl:variable name="HouseShipmentPosition">
			<xsl:choose>
				<xsl:when test="string-length($HouseShipment) &gt; 0">
					<xsl:value-of select="concat( 'HouseShipment[', $HouseShipment - 1, ']/' )"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:text></xsl:text>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<xsl:variable name="GoodsInfoPosition" select="position()-1"/>
		<table class="w190">
			<tr class="title">
				<!-- Товар №   -->
				<td class="value graphMain">
					<br/> Товар № <xsl:value-of select="nsi_res:Numeric"/>
					<br/>
				</td>
				<td class="value graphMain"> </td>
			</tr>
			<tr>
				<!-- Код результата по товару  -->
				<td class="annot graphMain" style="width:50%">Код результата</td>
				<td class="value graphMain" style="width:50%">
					<xsl:choose>
						<xsl:when test="nsi_res:ResultTovarCode=0">успешная выборка</xsl:when>
						<xsl:when test="nsi_res:ResultTovarCode=1">ошибка в запросе - указан несуществующий код ТН ВЭД ЕАЭС</xsl:when>
						<xsl:when test="nsi_res:ResultTovarCode=9">прочие ошибки</xsl:when>
						<xsl:otherwise>неизвестный код результата - <xsl:value-of select="nsi_res:ResultTovarCode"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
			</tr>
			<xsl:if test="nsi_res:CommentTovar">
				<!-- Комментарий по товару   -->
				<tr>
					<td class="annot graphMain" style="width:50%">Комментарий по товару</td>
					<td class="value graphMain" style="width:50%">
						<xsl:for-each select="nsi_res:CommentTovar">
							<xsl:value-of select="."/>
						</xsl:for-each>
					</td>
				</tr>
			</xsl:if>
			<tr>
				<!-- Инфа по товару из запроса - заголовок -->
				<td colspan="2" class="marg-topi">
					<u>Информация по товару из запроса</u>
				</td>
			</tr>
			<tr>
				<!-- Инфа по товару из запроса - код ТН ВЭД -->
				<td class="annot graphMain" style="width:50%">Ориентировочный код товара по ТН ВЭД ЕАЭС</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="nsi_res:GoodsInquiryInfo/nsi_res:TNVEDCode"/>
				</td>
			</tr>
			<xsl:if test="nsi_res:GoodsInquiryInfo/nsi_res:GoodsDescription">
				<!-- Инфа по товару из запроса - описание товара -->
				<tr>
					<td class="annot graphMain" style="width:50%">Описание товара</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="nsi_res:GoodsInquiryInfo/nsi_res:GoodsDescription"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="nsi_res:GoodsInquiryInfo/nsi_res:GoodsDescription">
				<tr>
					<td class="annot graphMain" style="width:50%">Описание марки, упаковки табачного изделия для поиска в НСИ максимальных розничных цен</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="nsi_res:GoodsInquiryInfo/nsi_res:TobaccoNaim"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="nsi_res:GoodsInquiryInfo/nsi_res:CountryA2Code">
				<!-- Инфа по товару из запроса - код страны происхождения/назначения -->
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:text>Код страны </xsl:text>
						<xsl:choose>
							<xsl:when test="//nsi_res:CommonInquiryInfo/nsi_res:GoodsDirection='ИМ'">происхождения</xsl:when>
							<xsl:when test="//nsi_res:CommonInquiryInfo/nsi_res:GoodsDirection='ЭК'">назначения </xsl:when>
							<xsl:otherwise> </xsl:otherwise>
						</xsl:choose>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="nsi_res:GoodsInquiryInfo/nsi_res:CountryA2Code"/>
					</td>
				</tr>
			</xsl:if>
			<!--
								<xsl:if test="nsi_res:GoodsInquiryInfo/nsi_res:TobaccoCost">
									<tr>
										<td class="annot graphMain" style="width:50%">Максимальная розничная цена табачных изделий</td>
										<td class="value graphMain" style="width:50%"><xsl:value-of select="translate(nsi_res:GoodsInquiryInfo/nsi_res:TobaccoCost, '.', ',')"/></td>
									</tr>
								</xsl:if>
                                -->
			<xsl:if test="nsi_res:GoodsInquiryInfo/nsi_res:Currency">
				<!-- Инфа по товару из запроса - дата  -->
				<tr>
					<td class="annot graphMain" colspan="2" style="width:50%">
						<b>
							<u>
								<i>Даты и курсы валют:</i>
							</u>
						</b>
					</td>
				</tr>
				<xsl:for-each select="nsi_res:GoodsInquiryInfo/nsi_res:Currency">
					<xsl:if test="nsi_res:CurrencyDate">
						<tr>
							<td class="annot graphMain" style="width:50%">Дата курсов валют и ставок</td>
							<td class="value graphMain" style="width:50%">
								<xsl:call-template name="russian_date">
									<xsl:with-param name="dateIn" select="nsi_res:CurrencyDate"/>
								</xsl:call-template>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="nsi_res:CurrencyUSD">
						<tr>
							<td class="annot graphMain" style="width:50%">Курс доллара</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="nsi_res:CurrencyUSD"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="nsi_res:CurrencyEURO">
						<tr>
							<td class="annot graphMain" style="width:50%">Курс ЕВРО</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="nsi_res:CurrencyEURO"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:for-each select="nsi_res:Currency">
						<tr>
							<td class="annot graphMain" style="width:50%">Код и курс валюты, требуемой для расчетов</td>
							<td class="value graphMain" style="width:50%">
								<xsl:if test="nsi_res:CurrencyCode">
									<xsl:value-of select="nsi_res:CurrencyCode"/>
								</xsl:if>
								<xsl:if test="nsi_res:CurrencyRate">
									<xsl:text> (</xsl:text>
									<xsl:value-of select="nsi_res:CurrencyRate"/>
									<xsl:text>)</xsl:text>
								</xsl:if>
							</td>
						</tr>
					</xsl:for-each>
				</xsl:for-each>
			</xsl:if>
			<!-- ИНФА ПО КОДУ ТН ВЭД - PaymentRates -->
			<xsl:for-each select="nsi_res:PaymentRates">
				<xsl:variable name="PaymentRatesPosition" select="position()-1"/>
				<!-- код ТН ВЭД-->
				<tr>
					<td colspan="2">
						<b>
							<u>
								<i>Код ТН ВЭД ЕАЭС - <xsl:value-of select="nsi_res:TNVEDCode"/>
								</i>
							</u>
						</b>
					</td>
					<br/>
				</tr>
				<!-- информация из PRIM_PRY.DBF  -->
				<tr>
					<td colspan="2" width="w190">
						<xsl:call-template name="TarifPrefUsable">
							<xsl:with-param name="TypPref" select="nsi_res:TarifPrefUsable/nsi_res:TypPref"/>
							<xsl:with-param name="UsablePrzn" select="nsi_res:TarifPrefUsable/nsi_res:UsablePrzn"/>
						</xsl:call-template>
						<br>
							<xsl:call-template name="TarifPrefUsable">
								<xsl:with-param name="Prim" select="nsi_res:TarifPrefUsable/nsi_res:Prim"/>
							</xsl:call-template>
						</br>
						<xsl:if test="nsi_res:TarifPrefUsable/nsi_res:Attributes/nsi_res:NumBegDoc">
							<xsl:value-of select="nsi_res:TarifPrefUsable/nsi_res:Attributes/nsi_res:NumBegDoc"/>
						</xsl:if>
						<xsl:if test="nsi_res:TarifPrefUsable/nsi_res:Attributes/nsi_res:DatBegDoc">
							<xsl:text> от </xsl:text>
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="nsi_res:TarifPrefUsable/nsi_res:Attributes/nsi_res:DatBegDoc"/>
							</xsl:call-template>
						</xsl:if>
					</td>
				</tr>
				<xsl:for-each select="nsi_res:CountryGroupRates">
					<xsl:variable name="CountryGroupRatesPosition" select="position()-1"/>
					<tr>
						<td colspan="2">
							<br/>
							<b>
								<u>
									<!--		<xsl:if test="./nsi_res:RateCountryA2Code">  -->
									<xsl:text>Ставки установлены на территории страны-члена ЕАЭС : </xsl:text>
									<xsl:choose>
										<xsl:when test="./nsi_res:RateCountryA2Code='RU'">РОССИЯ</xsl:when>
										<xsl:when test="./nsi_res:RateCountryA2Code='BY'">БЕЛАРУСЬ</xsl:when>
										<xsl:when test="./nsi_res:RateCountryA2Code='AM'">АРМЕНИЯ</xsl:when>
										<xsl:when test="./nsi_res:RateCountryA2Code='KG'">КИРГИЗИЯ</xsl:when>
										<xsl:when test="./nsi_res:RateCountryA2Code='KZ'">КАЗАХСТАН</xsl:when>
										<xsl:when test="./nsi_res:RateCountryA2Code">
											<xsl:value-of select="./nsi_res:RateCountryA2Code"/>
										</xsl:when>
										<xsl:otherwise>РОССИЯ</xsl:otherwise>
									</xsl:choose>
									<!--		</xsl:if>	-->
								</u>
							</b>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<table class="bordered w190">
								<!-- по группам платежей -->
								<xsl:for-each select="nsi_res:GroupPaymentRates">
									<xsl:variable name="GroupPaymentRatesPosition" select="position()-1"/>
									<!-- наименование платежа в отдельной строке -->
									<tr>
										<td colspan="7">
											<b>
												<xsl:apply-templates select="nsi_res:PaymentType"/>
											</b>
										</td>
									</tr>
									<!-- таблица ставок -->
									<tr>
										<!--table class="bordered w190"-->
										<!--tr-->
										<!-- cтрока шапки таблицы ставок -->
										<td class="graphMain bordered" style="vertical-align:middle" width="2%">Отметка выбора ставки</td>
										<td class="graphMain bordered" style="vertical-align:middle" width="5%">Код платежа</td>
										<td class="graphMain bordered" style="vertical-align:middle" width="3%">
											<xsl:text>Cтрана </xsl:text>
											<xsl:choose>
												<xsl:when test="//nsi_res:CommonInquiryInfo/nsi_res:GoodsDirection='ИМ'">происх., </xsl:when>
												<xsl:when test="//nsi_res:CommonInquiryInfo/nsi_res:GoodsDirection='ЭК'">назнач., </xsl:when>
												<xsl:otherwise> </xsl:otherwise>
											</xsl:choose>
											<xsl:text>для кот. применима ставка</xsl:text>
										</td>
										<td class="graphMain bordered" style="vertical-align:middle" width="40%">Описание товаров, для которых применима ставка</td>
										<td class="graphMain bordered" style="vertical-align:middle" width="25%">Ставка</td>
										<td class="graphMain bordered" style="vertical-align:middle" width="13%">Действует с</td>
										<td class="graphMain bordered" style="vertical-align:middle" width="12%">Действует до</td>
									</tr>
									<!-- строки таблицы ставок -->
									<xsl:for-each select="nsi_res:PaymentRate">
										<xsl:variable name="PaymentRatePosition" select="position()-1"/>
										<!-- выделение цветом выбранной строки -->
										<xsl:variable name="fon_color">
											<xsl:if test="nsi_res:Select">
												<xsl:choose>
													<xsl:when test="nsi_res:Select='true' or nsi_res:Select='t' or nsi_res:Select='1'">
																				#CCFFCC;
																		</xsl:when>
													<xsl:otherwise>#ffffff;</xsl:otherwise>
												</xsl:choose>
											</xsl:if>
										</xsl:variable>
										<tr style="background-color: {$fon_color}">
											<xsl:variable name="chbName" select="concat('CheckBox',position())"/>
											<xsl:variable name="chbPath" select="concat($HouseShipmentPosition,  'GoodsInfo[',$GoodsInfoPosition,']/PaymentRates[',$PaymentRatesPosition,']/CountryGroupRates[',$CountryGroupRatesPosition,']/GroupPaymentRates[',$GroupPaymentRatesPosition,']/PaymentRate[',$PaymentRatePosition,']')"/>
											<!-- Отметка выбора -->
											<td class="graphMain bordered" align="center" valign="middle" style="vertical-align: middle;">
												<!--xsl:if test="nsi_res:Select"-->
												<xsl:choose>
													<xsl:when test="nsi_res:Select='true' or nsi_res:Select='t' or nsi_res:Select='1'">
														<input type="checkbox" disabled="true" name="{$chbName}" xpath="{$chbPath}" checked="checked"/>
													</xsl:when>
													<xsl:otherwise>
														<input type="checkbox" disabled="true" name="{$chbName}" xpath="{$chbPath}"/>
													</xsl:otherwise>
												</xsl:choose>
												<!--/xsl:if-->
											</td>
											<!-- код платежа -->
											<td class="graphMain bordered" valign="middle" style="vertical-align: middle;">
												<xsl:apply-templates select="nsi_res:PaymentModeCode">
													<xsl:with-param name="xpath" select="$chbPath"/>
												</xsl:apply-templates>
											</td>
											<!-- страна происхождения -->
											<td class="graphMain bordered">
												<xsl:if test="nsi_res:CountryA2Code">
													<xsl:value-of select="nsi_res:CountryA2Code"/>
												</xsl:if>
											</td>
											<!-- описание товара -->
											<td class="graphMain bordered">
												<xsl:if test="nsi_res:GoodsDescription">
													<xsl:value-of select="nsi_res:GoodsDescription"/>
												</xsl:if>
											</td>
											<!-- ставка -->
											<td class="graphMain bordered">
												<xsl:apply-templates mode="rate" select="."/>
											</td>
											<!-- Действует с -->
											<td class="graphMain bordered">
												<xsl:call-template name="russian_date">
													<xsl:with-param name="dateIn" select="nsi_res:Attributes/nsi_res:DatBeg"/>
												</xsl:call-template>
												<xsl:text> </xsl:text>
												<xsl:if test="nsi_res:Attributes/nsi_res:NumBegDoc">
													<xsl:value-of select="nsi_res:Attributes/nsi_res:NumBegDoc"/>
												</xsl:if>
												<xsl:if test="nsi_res:Attributes/nsi_res:DatBegDoc">
													<xsl:text> от </xsl:text>
													<xsl:call-template name="russian_date">
														<xsl:with-param name="dateIn" select="nsi_res:Attributes/nsi_res:DatBegDoc"/>
													</xsl:call-template>
												</xsl:if>
											</td>
											<!-- Действует до -->
											<td class="graphMain bordered">
												<xsl:call-template name="russian_date">
													<xsl:with-param name="dateIn" select="nsi_res:Attributes/nsi_res:DatEnd"/>
												</xsl:call-template>
												<xsl:text> </xsl:text>
												<xsl:if test="nsi_res:Attributes/nsi_res:NumEndDoc">
													<xsl:value-of select="nsi_res:Attributes/nsi_res:NumEndDoc"/>
												</xsl:if>
												<xsl:if test="nsi_res:Attributes/nsi_res:DatEndDoc">
													<xsl:text> от </xsl:text>
													<xsl:call-template name="russian_date">
														<xsl:with-param name="dateIn" select="nsi_res:Attributes/nsi_res:DatEndDoc"/>
													</xsl:call-template>
												</xsl:if>
											</td>
										</tr>
									</xsl:for-each>
									<!--<xsl:for-each select="nsi_res:PaymentRate">-->
								</xsl:for-each>
								<!-- <xsl:for-each select="nsi_res:GroupPaymentRates"> -->
							</table>
							<!-- конец таблицы по группам платежей -->
						</td>
					</tr>
				</xsl:for-each>
				<!-- <xsl:for-each select="nsi_res:CountryGroupRates"> -->
			</xsl:for-each>
			<!--  <xsl:for-each select="nsi_res:PaymentRates">  -->
		</table>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:SupplementaryQuantityType -->
	<xsl:template match="nsi_res:AddSupplementaryQuantity| nsi_res:SupplementaryQuantity">
		<xsl:value-of select="translate(cat_ru:GoodsQuantity, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="cat_ru:MeasureUnitQualifierName"/>
		<xsl:if test="cat_ru:MeasureUnitQualifierCode and not(cat_ru:MeasureUnitQualifierName)">
			<xsl:text> (код: </xsl:text>
			<xsl:value-of select="cat_ru:MeasureUnitQualifierCode"/>
			<xsl:text>)</xsl:text>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа nsi_res:CustomsPaymentCalculationType 
	<xsl:template match="nsi_res:CustomsPaymentCalculation">
		<xsl:param name="f_color"/>
		<td class="graphMain bordered" style="color: {$f_color}"><xsl:value-of select="nsi_res:PaymentModeCode"/></td>
		<td class="graphMain bordered" style="color: {$f_color}; word-break: break-all">
			<xsl:value-of select="translate(nsi_res:PaymentAmount, '.', ',')"/>
			<xsl:if test="nsi_res:PaymentCurrencyCode">
				<xsl:text> </xsl:text>
				<xsl:apply-templates select="nsi_res:PaymentCurrencyCode"/>
			</xsl:if>
		</td>
		<td class="graphMain bordered" style="color: {$f_color}; word-break: break-all">
			<xsl:value-of select="translate(nsi_res:TaxBase, '.', ',')"/>
			<xsl:if test="nsi_res:TaxBaseCurrencyCode">
				<xsl:text> </xsl:text>
				<xsl:apply-templates select="nsi_res:TaxBaseCurrencyCode"/>
			</xsl:if>
		</td>
		<td class="graphMain bordered" style="color: {$f_color}">
			<xsl:apply-templates mode="rate" select="."/>
		</td>
		<td class="graphMain bordered" style="color: {$f_color}">
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="nsi_res:RateUseDate"/>
			</xsl:call-template>
		</td>
		
		<td class="graphMain bordered" style="color: {$f_color}">
			<xsl:apply-templates select="nsi_res:GoodsDescription"/>
		</td>
		<td class="graphMain bordered" style="color: {$f_color}">
			<xsl:apply-templates select="nsi_res:CommentPayment"/>
		</td>
	</xsl:template>-->
	<!-- Шаблон для типа nsi_res:VariantCalcType 
	<xsl:template match="nsi_res:UnSelectedVariants| nsi_res:SelectedVariant">
		<xsl:variable name="font_color" select="black"/>
		<xsl:variable name="kol" select="count(nsi_res:CustomsPaymentCalculation)"/>
		<tr>
			<td class="graphMain bordered" style="color: {$font_color}" rowspan="{$kol}">
				<xsl:choose>
					<xsl:when test="contains(name(.),'UnSelectedVariant')">отвергнутый вариант</xsl:when>
					<xsl:otherwise>выбранный вариант</xsl:otherwise>
				</xsl:choose>
			</td>
			<td class="graphMain bordered" style="color: {$font_color}" rowspan="{$kol}">
				<xsl:value-of select="nsi_res:TNVEDCode"/>
			</td>
			<xsl:choose>
				<xsl:when test="nsi_res:CustomsPaymentCalculation">
					<xsl:apply-templates select="nsi_res:CustomsPaymentCalculation[1]">
						<xsl:with-param name="f_color" select="$font_color"/>
					</xsl:apply-templates>
				</xsl:when>
				<xsl:otherwise>
					<td class="graphMain bordered"/><td class="graphMain bordered"/><td class="graphMain bordered"/><td class="graphMain bordered"/>
					<td class="graphMain bordered"/><td class="graphMain bordered"/><td class="graphMain bordered"/><td class="graphMain bordered"/>
					<td class="graphMain bordered"/>
				</xsl:otherwise>
			</xsl:choose>
			<td class="graphMain bordered" style="color: {$font_color}; word-break: break-all" rowspan="{$kol}">
				<xsl:value-of select="translate(nsi_res:TotalTovAmount, '.', ',')"/>
			</td>
			<td class="graphMain bordered" style="color: {$font_color}" rowspan="{$kol}">
				<xsl:for-each select="nsi_res:CommentVariant"><xsl:value-of select="."/></xsl:for-each>
			</td>
		</tr>
		<xsl:for-each select="nsi_res:CustomsPaymentCalculation[position() &gt; 1]">
			<tr>
				<xsl:apply-templates select=".">
					<xsl:with-param name="f_color" select="$font_color"/>
				</xsl:apply-templates>
			</tr>
		</xsl:for-each>	
	</xsl:template>
	-->
	<!-- Шаблон для формирования описания ставки -->
	<xsl:template match="*" mode="rate">
		<xsl:apply-templates mode="rate1" select="."/>
		<xsl:if test="nsi_res:Rate3">
			<xsl:if test="nsi_res:OperationsSign='+' or not(nsi_res:OperationsSign)"> + </xsl:if>
			<xsl:if test="nsi_res:OperationsSign='-'">- </xsl:if>
			<xsl:apply-templates mode="rate3" select="."/>
		</xsl:if>
		<xsl:if test="nsi_res:Rate2">
			<xsl:if test="nsi_res:ComparisonOperationsSign='1' or not(nsi_res:ComparisonOperationsSign)">, но не менее </xsl:if>
			<xsl:if test="nsi_res:ComparisonOperationsSign='2'">, но не более </xsl:if>
			<xsl:apply-templates mode="rate2" select="."/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для ставки 1-->
	<xsl:template match="*" mode="rate1">
		<xsl:variable name="rateval">
			<xsl:choose>
				<xsl:when test="nsi_res:Rate and nsi_res:Rate!=''">
					<xsl:value-of select="nsi_res:Rate"/>
				</xsl:when>
				<!--xsl:otherwise>0</xsl:otherwise-->
			</xsl:choose>
		</xsl:variable>
		<xsl:if test="$rateval!=''">
			<xsl:value-of select="translate(format-number($rateval,'0.######'), '.', ',')"/>
		</xsl:if>
		<xsl:choose>
			<xsl:when test="nsi_res:RateTypeCode='%'">%</xsl:when>
			<xsl:when test="nsi_res:RateTypeCode!='%' or not(nsi_res:RateTypeCode)">
				<xsl:choose>
					<xsl:when test="nsi_res:RateCurrencyCode">
						<xsl:text> </xsl:text>
						<xsl:apply-templates select="nsi_res:RateCurrencyCode"/>
						<xsl:if test="nsi_res:RateTNVEDQualifierCode">
							<xsl:text> за </xsl:text>
							<xsl:value-of select="translate(nsi_res:WeightingFactor, '.', ',')"/>
							<xsl:text> </xsl:text>
							<xsl:apply-templates select="nsi_res:RateTNVEDQualifierCode"/>
						</xsl:if>
					</xsl:when>
					<xsl:otherwise>
						<xsl:if test="$rateval!=''">%</xsl:if>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:when>
		</xsl:choose>
	</xsl:template>
	<!-- Шаблон для ставки 2-->
	<xsl:template match="*" mode="rate2">
		<xsl:value-of select="translate(format-number(nsi_res:Rate2,'0.######'), '.', ',')"/>
		<xsl:choose>
			<xsl:when test="nsi_res:RateTypeCode2='%'">%</xsl:when>
			<xsl:when test="nsi_res:RateTypeCode2!='%' or not(nsi_res:RateTypeCode2)">
				<xsl:choose>
					<xsl:when test="nsi_res:RateCurrencyCode2">
						<xsl:text> </xsl:text>
						<xsl:apply-templates select="nsi_res:RateCurrencyCode2"/>
						<xsl:if test="nsi_res:RateTNVEDQualifierCode2">
							<xsl:text> за </xsl:text>
							<xsl:value-of select="translate(nsi_res:WeightingFactor2, '.', ',')"/>
							<xsl:text> </xsl:text>
							<xsl:apply-templates select="nsi_res:RateTNVEDQualifierCode2"/>
						</xsl:if>
					</xsl:when>
					<xsl:otherwise>%</xsl:otherwise>
				</xsl:choose>
			</xsl:when>
		</xsl:choose>
	</xsl:template>
	<!-- Шаблон для ставки 3-->
	<xsl:template match="*" mode="rate3">
		<xsl:value-of select="translate(format-number(nsi_res:Rate3,'0.######'), '.', ',')"/>
		<xsl:choose>
			<xsl:when test="nsi_res:RateTypeCode3='%'">%</xsl:when>
			<xsl:when test="nsi_res:RateTypeCode3!='%' or not(nsi_res:RateTypeCode3)">
				<xsl:choose>
					<xsl:when test="nsi_res:RateCurrencyCode3">
						<xsl:text> </xsl:text>
						<xsl:apply-templates select="nsi_res:RateCurrencyCode3"/>
						<xsl:if test="nsi_res:RateTNVEDQualifierCode3">
							<xsl:text> за </xsl:text>
							<xsl:value-of select="translate(nsi_res:WeightingFactor3, '.', ',')"/>
							<xsl:text> </xsl:text>
							<xsl:apply-templates select="nsi_res:RateTNVEDQualifierCode3"/>
						</xsl:if>
					</xsl:when>
					<xsl:otherwise>%</xsl:otherwise>
				</xsl:choose>
			</xsl:when>
		</xsl:choose>
	</xsl:template>
	<!-- Шаблон для даты -->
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
	<!-- Вывод наим.валюты по коду - размерности ставки и основы начисления -->
	<xsl:template match="nsi_res:PaymentCurrencyCode| nsi_res:TaxBaseCurrencyCode| nsi_res:RateCurrencyCode| nsi_res:RateCurrencyCode2| nsi_res:RateCurrencyCode3">
		<xsl:choose>
			<xsl:when test=".='643'">РУБ</xsl:when>
			<xsl:when test=".='840'">USD</xsl:when>
			<xsl:when test=".='978'">EUR</xsl:when>
			<xsl:when test=".='398'">ТЕНГЕ</xsl:when>
			<xsl:when test=".='933'">БЕЛ.РУБ</xsl:when>
			<xsl:when test=".='417'">КИРГ.СОМ</xsl:when>
			<xsl:when test=".='051'">АРМ.ДРАМ</xsl:when>
			<xsl:otherwise>
				<xsl:text>(код вал: </xsl:text>
				<xsl:value-of select="."/>
				<xsl:text>) </xsl:text>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<!-- Вывод наименования ЕДИ -->
	<xsl:template match="nsi_res:RateTNVEDQualifierCode| nsi_res:RateTNVEDQualifierCode2| nsi_res:RateTNVEDQualifierCode3">
		<xsl:choose>
			<xsl:when test=".='006'">МЕТР</xsl:when>
			<xsl:when test=".='055'">КВ.МЕТР</xsl:when>
			<xsl:when test=".='111'">КУБ.СМ</xsl:when>
			<xsl:when test=".='112'">ЛИТР</xsl:when>
			<xsl:when test=".='113'">КУБ.МЕТР</xsl:when>
			<xsl:when test=".='114'">1000 КУБ.МЕТРОВ</xsl:when>
			<xsl:when test=".='117'">ТОННУ ПОЛНОЙ МАССЫ</xsl:when>
			<xsl:when test=".='118'">КУБ.МЕТР ПОЛНОГО ОБЪЕМА КУЗОВА</xsl:when>
			<xsl:when test=".='130'">1000 ЛИТРОВ</xsl:when>
			<xsl:when test=".='162'">МЕТРИЧЕСКИЙ КАРАТ</xsl:when>
			<xsl:when test=".='163'">ГРАММ</xsl:when>
			<xsl:when test=".='166'">КГ</xsl:when>
			<xsl:when test=".='168'">ТОННУ</xsl:when>
			<xsl:when test=".='185'">ГРУЗОПОДЪЕМНОСТЬ В ТОННАХ</xsl:when>
			<xsl:when test=".='214'">КВТ</xsl:when>
			<xsl:when test=".='246'">1000 КВТ/ЧАС</xsl:when>
			<xsl:when test=".='251'">Л.С.</xsl:when>
			<xsl:when test=".='305'">КЮРИ</xsl:when>
			<xsl:when test=".='306'">ГРАММ ДЕЛЯЩИХСЯ ИЗОТОПОВ</xsl:when>
			<xsl:when test=".='715'">ПАРУ</xsl:when>
			<xsl:when test=".='796'">ШТ.</xsl:when>
			<xsl:when test=".='797'">100 ШТ.</xsl:when>
			<xsl:when test=".='798'">1000 ШТ.</xsl:when>
			<xsl:when test=".='831'">Л 100% СПИРТА</xsl:when>
			<xsl:when test=".='841'">КГ ПЕРОКСИДА ВОДОРОДА</xsl:when>
			<xsl:when test=".='845'">КГ СУХОГО НА 90% ВЕЩЕСТВА</xsl:when>
			<xsl:when test=".='852'">КГ ОКСИДА КАЛИЯ</xsl:when>
			<xsl:when test=".='859'">КГ ГИДРОКСИДА КАЛИЯ</xsl:when>
			<xsl:when test=".='861'">КГ АЗОТА</xsl:when>
			<xsl:when test=".='863'">КГ ГИДРОКСИДА НАТРИЯ</xsl:when>
			<xsl:when test=".='865'">КГ ПЯТИОКСИДА ФОСФОРА</xsl:when>
			<xsl:when test=".='867'">КГ УРАНА</xsl:when>
			<xsl:otherwise>
				<xsl:text>(код ЕИ: </xsl:text>
				<xsl:value-of select="."/>
				<xsl:text>)</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<!-- Вывод даты -->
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
	<!-- Вывод названия группы ставок -->
	<xsl:template match="nsi_res:PaymentType">
		<xsl:choose>
			<xsl:when test=".='EXP'">Экспортная пошлина</xsl:when>
			<xsl:when test=".='IMP'">Импортная пошлина</xsl:when>
			<xsl:when test=".='AKC'">Акциз</xsl:when>
			<xsl:when test=".='NDC'">НДС</xsl:when>
			<xsl:when test=".='ADP'">Антидемпинговая пошлина</xsl:when>
			<xsl:otherwise>
				<xsl:text>(ИНОЙ ПЛАТЕЖ: </xsl:text>
				<xsl:value-of select="."/>
				<xsl:text>)</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<!-- Вывод шифра платежа -->
	<xsl:template match="nsi_res:PaymentModeCode">
		<xsl:param name="xpath"/>
		<xsl:variable name="PaymentModeCodePosition" select="position()-1"/>
		<xsl:variable name="chbName" select="concat('pmc_CheckBox',position())"/>
		<xsl:variable name="chbPath" select="concat($xpath,'/PaymentModeCode[',$PaymentModeCodePosition,']')"/>
		<xsl:choose>
			<xsl:when test="nsi_res:Select='true' or nsi_res:Select='t' or nsi_res:Select='1'">
				<input type="checkbox" disabled="true" name="{$chbName}" xpath="{$chbPath}" checked="checked"/>
			</xsl:when>
			<xsl:otherwise>
				<input type="checkbox" disabled="true" name="{$chbName}" xpath="{$chbPath}"/>
			</xsl:otherwise>
		</xsl:choose>
		<!--xsl:if test="nsi_res:Select">
		  <xsl:choose>
				<xsl:when test="nsi_res:Select='true' or nsi_res:Select='t' or nsi_res:Select='1'"><xsl:text>+</xsl:text></xsl:when>
				<xsl:otherwise> </xsl:otherwise>
		  </xsl:choose>
		</xsl:if-->
		<xsl:text> </xsl:text>
		<xsl:value-of select="nsi_res:Shifr"/>
		<xsl:text> </xsl:text>
	</xsl:template>
	<!-- Данные о предоставлении тарифной преференции -->
	<xsl:template name="TarifPrefUsable">
		<xsl:param name="TypPref"/>
		<xsl:param name="UsablePrzn"/>
		<xsl:param name="Prim"/>
		<xsl:choose>
			<xsl:when test="$UsablePrzn='1'">Для данного кода ТН ВЭД возможно предоставление тарифной преференции </xsl:when>
			<xsl:when test="$UsablePrzn='0'">Для данного кода ТН ВЭД не предоставляется тарифная преференция </xsl:when>
			<xsl:otherwise>
				<xsl:text> </xsl:text>
			</xsl:otherwise>
		</xsl:choose>
		<xsl:choose>
			<xsl:when test="$TypPref='1'">
				<xsl:text>для развивающихся стран,</xsl:text>
				<br/>
				<xsl:text>если страна происхождения относится к таковым</xsl:text>
			</xsl:when>
			<xsl:when test="$TypPref='2'">
				<xsl:text>для наименее развитых стран,</xsl:text>
				<br/>
				<xsl:text>если страна происхождения относится к таковым</xsl:text>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text> </xsl:text>
			</xsl:otherwise>
		</xsl:choose>
		<xsl:choose>
			<xsl:when test="$Prim!=''">
				<xsl:text> Примечание: </xsl:text>
				<xsl:value-of select="$Prim"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text> </xsl:text>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<!-- Шаблон для типа nsi_res:RouteInfo -->
	<xsl:template match="nsi_res:RouteInfo">
		<xsl:value-of select="grn_cat:CountryCode"/>
		<xsl:text> </xsl:text>
	</xsl:template>
</xsl:stylesheet>
