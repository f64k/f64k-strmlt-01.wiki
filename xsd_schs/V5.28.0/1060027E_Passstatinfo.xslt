<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.27.0" xmlns:passtat="urn:customs.ru:Information:CustomsDocuments:Passstatinfo:5.27.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0">
	<!-- Шаблон для типа PassstatinfoType -->
	<xsl:template match="passtat:Passstatinfo">
		<xsl:param name="w" select="277"/>
		<html>
			<head>
				<style>
                  body {
                  background: #cccccc;
                  font-family: Arial;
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
										<b>Статистика оформления пассажирских таможенных деклараций и ТПО</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<xsl:if test="passtat:DocDate">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дата и время формирования статистики</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="passtat:DocDate" mode="russian_date"/>
									<xsl:text> </xsl:text>
									<xsl:value-of select="substring(passtat:DocDate, 12, 8)"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="passtat:CodeResult">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код результата</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="passtat:CodeResult"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="passtat:Result">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Описание результата</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="passtat:Result" mode="russian_date"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="passtat:Count">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Количество найденных ПТД</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="passtat:Count" mode="translate_number"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="passtat:CountTPO">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Количество найденных ТПО</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="passtat:CountTPO" mode="translate_number"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="passtat:GoodsShipmentDetails">
						<div class="title marg-top">Сведения о товарах и транспортных средствах для личного пользования, оформленных по пассажирской декларации</div>
						<xsl:apply-templates select="passtat:GoodsShipmentDetails">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
					<xsl:if test="passtat:GoodsShipmentTPO">
						<div class="title marg-top">Сведения о товарах и транспортных средствах для личного пользования, оформленных по ТПО</div>
						<xsl:apply-templates select="passtat:GoodsShipmentTPO">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:CountryDetailsV3Type -->
	<xsl:template match="passtat:CountryDeparture | passtat:CountryDestination">
		<xsl:for-each select="*">
			<xsl:if test="position() != 1">, </xsl:if>
			<xsl:apply-templates select="."/>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:AmountType -->
	<xsl:template match="passtat:CustCost">
		<xsl:apply-templates select="RUScat_ru:Amount" mode="translate_number"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="RUScat_ru:CurrencyCode"/>
	</xsl:template>
	<!-- Шаблон для типа passtat:TPORegNumberType -->
	<xsl:template match="passtat:TPORegNumber">
		<xsl:apply-templates select="passtat:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="passtat:RegistrationDate" mode="num_date"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="passtat:DocNumber"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="passtat:NumPP"/>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="passtat:DTNumber">
		<xsl:apply-templates select="cat_ru:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="cat_ru:RegistrationDate" mode="num_date"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="cat_ru:GTDNumber"/>
	</xsl:template>
	<!-- Шаблон для типа passtat:PersonType -->
	<xsl:template match="passtat:DeclarantPerson">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="passtat:PersonSurname">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Фамилия</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="passtat:PersonSurname"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="passtat:PersonName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Имя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="passtat:PersonName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="passtat:PersonMiddleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="passtat:PersonMiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="passtat:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН декларанта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="passtat:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="passtat:PersonId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Уникальный идентификатор физического лица</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="passtat:PersonId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="passtat:PersonIdCard">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Документ, удостоверящий личность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="passtat:PersonIdCard"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="passtat:BirthDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата рождения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="passtat:BirthDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="passtat:CountryDeparture">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Cведения о стране отправления</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="passtat:CountryDeparture"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="passtat:CountryDestination">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Cведения о стране назначения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="passtat:CountryDestination"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="passtat:CRTaxAllowanceCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак наличия льготы</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="passtat:CRTaxAllowanceCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа passtat:PayerTPOType -->
	<xsl:template match="passtat:PayerTPO">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="passtat:PersonSurname">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Фамилия</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="passtat:PersonSurname"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="passtat:PersonName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Имя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="passtat:PersonName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="passtat:PersonMiddleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="passtat:PersonMiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="passtat:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН декларанта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="passtat:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="passtat:PersonIdCard">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Документ, удостоверящий личность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="passtat:PersonIdCard"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="passtat:BirthDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата рождения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="passtat:BirthDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<xsl:template match="passtat:CRTaxAllowanceCode">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:choose>
				<xsl:when test=". = '1'">переселение в Российскую Федерацию на постоянное место жительства</xsl:when>
				<xsl:when test=". = '6'">беженцы</xsl:when>
				<xsl:when test=". = 'K'">работники посольств</xsl:when>
				<xsl:when test=". = 'S'">физические лица государства-члена, временно проживавшие за границей не менее 1 года</xsl:when>
				<xsl:when test=". = 'I'">лицо не имеет постоянного места жительства в государстве - члене ЕАЭС и освобождается от внесения обеспечения при временном ввозе ТС</xsl:when>
				<xsl:when test=". = '2'">физические лица, получившие наследство</xsl:when>
				<xsl:when test=". = '3'">ввоз культурных ценностей</xsl:when>
				<xsl:when test=". = '4'">физические лица, получившие разрешение на работу</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="."/>
				</xsl:otherwise>
			</xsl:choose>
		</element>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:UnifiedPhysicalMeasureType -->
	<xsl:template match="passtat:EngineVolumeQuanity">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Количество в единице измерения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="catESAD_cu:MeasuredAmount" mode="translate_number"/>
					</td>
				</tr>
			</table>
			<xsl:if test="catESAD_cu:MeasureUnitQualifierName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Условное обозначение единицы измерения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_cu:MeasureUnitQualifierName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код единицы измерения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="catESAD_cu:MeasureUnitQualifierCode"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:AmountType -->
	<xsl:template match="passtat:GoodsCost">
		<xsl:apply-templates select="RUScat_ru:Amount" mode="translate_number"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="RUScat_ru:CurrencyCode"/>
	</xsl:template>
	<!-- Шаблон для типа passtat:GoodsShipmentDetailsType -->
	<xsl:template match="passtat:GoodsShipmentDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:if test="position() != 1"><br/></xsl:if>
		<div class="title marg-top" style="background-color: #aaa;">
			<xsl:value-of select="position()"/>
		</div>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Регистрационный номер ПТД</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="passtat:DTNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Способ перемещения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="passtat:MovingCode"/>
					</td>
				</tr>
			</table>
			<!--table>
				<tr>
					<td class="annot graphMain" style="width:50%">Решение</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="passtat:Decision"/>
					</td>
				</tr>
			</table-->
			<div class="title marg-top" style="background-color: #ccc;">Сведения о декларанте</div>
			<xsl:apply-templates select="passtat:DeclarantPerson">
				<xsl:with-param name="wdth" select="$w"/>
			</xsl:apply-templates>
			<xsl:if test="passtat:PassDeclGoodsInfo">
				<div class="title marg-top" style="background-color: #ccc;">Сведения о товарах</div>
				<xsl:apply-templates select="passtat:PassDeclGoodsInfo">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</xsl:if>
			<xsl:if test="passtat:TransportMeans">
				<div class="title marg-top" style="background-color: #ccc;">Сведения о транспортных средствах</div>
				<xsl:apply-templates select="passtat:TransportMeans">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</xsl:if>
		</div>
	</xsl:template>
	<!--xsl:template match="passtat:Decision">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:choose>
				<xsl:when test=". = 10">выпуск без уплаты</xsl:when>
				<xsl:when test=". = 31">требуется уплата</xsl:when>
				<xsl:when test=". = 32">выпуск с уплатой</xsl:when>
				<xsl:when test=". = 33">выпуск разрешен, ожидание решения по временному ввозу</xsl:when>
				<xsl:when test=". = 40">таможенная декларация отозвана до выпуска</xsl:when>
				<xsl:when test=". = 50">выпуск товаров аннулирован при отзыве ПТД</xsl:when>
				<xsl:when test=". = 90">отказано в выпуске товаров</xsl:when>
				<xsl:otherwise><xsl:value-of select="."/></xsl:otherwise>
			</xsl:choose>
		</element>
	</xsl:template-->
	<xsl:template match="passtat:MovingCode">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:choose>
				<xsl:when test=". = 1">сопровождаемый багаж, включая ручную кладь</xsl:when>
				<xsl:when test=". = 2">несопровождаемый багаж (багаж, следующий отдельно от въезжающего/выезжающего лица)</xsl:when>
				<xsl:when test=". = 3">доставляемые в адрес (пересылаемые) товары без въезда/выезда лица</xsl:when>
				<xsl:otherwise><xsl:value-of select="."/></xsl:otherwise>
			</xsl:choose>
		</element>
	</xsl:template>
	<!-- Шаблон для типа passtat:GoodsShipmentTPOType -->
	<xsl:template match="passtat:GoodsShipmentTPO">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:if test="position() != 1"><br/></xsl:if>
		<div class="title marg-top" style="background-color: #aaa;">
			<xsl:value-of select="position()"/>
		</div>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Справочный номер ТПО</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="passtat:TPORegNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Способ перемещения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="passtat:MovementWay"/>
					</td>
				</tr>
			</table>
			<xsl:if test="passtat:PayerTPO">
				<div class="title marg-top" style="background-color: #ccc;">Фактический плательщик по ТПО</div>
				<xsl:apply-templates select="passtat:PayerTPO">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</xsl:if>
			<xsl:if test="passtat:TPOGoods">
				<div class="title marg-top" style="background-color: #ccc;">Сведения о товарах</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered" rowspan="2">Номер товара по порядку</td>
							<td class="graphMain bordered" rowspan="2">Наименование</td>
							<td class="graphMain bordered" rowspan="2">Код товара по ТН ВЭД ЕАЭС</td>
							<td class="graphMain bordered" rowspan="2">Вес товара, брутто</td>
							<td class="graphMain bordered" rowspan="2">Вес товара, нетто</td>
							<td class="graphMain bordered" rowspan="2">Количество товара</td>
							<td class="graphMain bordered" rowspan="2">Стоимость</td>
							<td class="graphMain bordered" colspan="15">Сведения о транспортном средстве</td>
						</tr>
						<tr class="title">
							<td class="graphMain bordered">Код вида ТС</td>
							<td class="graphMain bordered">Код товара по ТН ВЭД ЕАЭС</td>
							<td class="graphMain bordered">Признак прицепного ТС</td>
							<td class="graphMain bordered">Назначение ТС</td>
							<td class="graphMain bordered">Рег.номер ТС</td>
							<td class="graphMain bordered">VIN</td>
							<td class="graphMain bordered">ID шасси</td>
							<td class="graphMain bordered">ID кузова (кабины)</td>
							<td class="graphMain bordered">Код марки ТС</td>
							<td class="graphMain bordered">Марка ТС</td>
							<td class="graphMain bordered">Модель ТС</td>
							<td class="graphMain bordered">Момент выпуска)</td>
							<td class="graphMain bordered">Объем двигателя</td>
							<td class="graphMain bordered">Макс. масса или грузоподъемность, т</td>
							<td class="graphMain bordered">Стоимость</td>
						</tr>
						<xsl:apply-templates select="passtat:TPOGoods"/>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:UnifiedPhysicalMeasureType -->
	<xsl:template match="*" mode="quantity">
		<xsl:apply-templates select="catESAD_cu:MeasuredAmount" mode="translate_number"/>
		<xsl:if test="catESAD_cu:MeasureUnitQualifierName">
			<xsl:text> </xsl:text>
			<xsl:apply-templates select="catESAD_cu:MeasureUnitQualifierName"/>
		</xsl:if>
		<xsl:text> (</xsl:text>
		<xsl:apply-templates select="catESAD_cu:MeasureUnitQualifierCode"/>
		<xsl:text>)</xsl:text>
	</xsl:template>
	<!-- Шаблон для типа passtat:TPOGoodsType -->
	<xsl:template match="passtat:TPOGoods">
		<xsl:variable name="numbCol" select="count(passtat:TransportMeansDetails)"/>
		<tr>
			<td class="graphMain bordered" rowspan="$numbCol">
				<xsl:apply-templates select="passtat:GoodsNumeric"/>
			</td>
			<td class="graphMain bordered" rowspan="$numbCol">
				<xsl:apply-templates select="passtat:GoodsDescription"/>
			</td>
			<td class="graphMain bordered" rowspan="$numbCol">
				<xsl:apply-templates select="passtat:GoodsTNVEDCode"/>
			</td>
			<td class="graphMain bordered" rowspan="$numbCol">
				<xsl:apply-templates select="passtat:GrossWeightQuantity" mode="quantity"/>
			</td>
			<td class="graphMain bordered" rowspan="$numbCol">
				<xsl:apply-templates select="passtat:NetWeightQuantity" mode="quantity"/>
			</td>
			<td class="graphMain bordered" rowspan="$numbCol">
				<xsl:apply-templates select="passtat:GoodsQuantity" mode="quantity"/>
			</td>
			<td class="graphMain bordered" rowspan="$numbCol">
				<xsl:apply-templates select="passtat:GoodsCost"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="passtat:TransportMeansDetails/passtat:TransportModeCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="passtat:TransportMeansDetails/passtat:GoodsTNVEDCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:choose>
					<xsl:when test="passtat:TransportMeansDetails/passtat:TrailerIndicator='true' or passtat:TransportMeansDetails/passtat:TrailerIndicator='1'">
						<xsl:text>ДА</xsl:text>
					</xsl:when>
					<xsl:when test="passtat:TransportMeansDetails/passtat:TrailerIndicator='false' or passtat:TransportMeansDetails/passtat:TrailerIndicator='0'">
						<xsl:text>НЕТ</xsl:text>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="passtat:TransportMeansDetails/passtat:TrailerIndicator"/>
					</xsl:otherwise>
				</xsl:choose>
			</td>
			<td class="graphMain bordered">
				<xsl:choose>
					<xsl:when test="passtat:TransportMeansDetails/passtat:TypeIndicator='1'">
						<xsl:text>общего назначения</xsl:text>
					</xsl:when>
					<xsl:when test="passtat:TransportMeansDetails/passtat:TypeIndicator='2'">
						<xsl:text>медицинского назначения</xsl:text>
					</xsl:when>
					<xsl:when test="passtat:TransportMeansDetails/passtat:TypeIndicator='3'">
						<xsl:text>для проживания</xsl:text>
					</xsl:when>
					<xsl:when test="passtat:TransportMeansDetails/passtat:TypeIndicator='4'">
						<xsl:text>автобусы (более 120 мест)</xsl:text>
					</xsl:when>
					<xsl:when test="passtat:TransportMeansDetails/passtat:TypeIndicator='5'">
						<xsl:text>повышенной проходимости</xsl:text>
					</xsl:when>
					<xsl:when test="passtat:TransportMeansDetails/passtat:TypeIndicator='6'">
						<xsl:text>снегоходы/для гольфа/квадроциклы</xsl:text>
					</xsl:when>
					<xsl:when test="passtat:TransportMeansDetails/passtat:TypeIndicator='7'">
						<xsl:text>прочие</xsl:text>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="passtat:TransportMeansDetails/passtat:TypeIndicator"/>
					</xsl:otherwise>
				</xsl:choose>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="passtat:TransportMeansDetails/passtat:TransportMeansRegId"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="passtat:TransportMeansDetails/passtat:VINID"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="passtat:TransportMeansDetails/passtat:ChassisID"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="passtat:TransportMeansDetails/passtat:BodyID"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="passtat:TransportMeansDetails/passtat:MarkCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="passtat:TransportMeansDetails/passtat:Mark"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="passtat:TransportMeansDetails/passtat:Model"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="passtat:TransportMeansDetails/passtat:OfftakeYear" mode="russian_date"/>
			</td>
			<td class="graphMain bordered">
				<xsl:if test="passtat:TransportMeansDetails/passtat:EngineVolumeQuanity">
					<xsl:apply-templates select="passtat:TransportMeansDetails/passtat:EngineVolumeQuanity" mode="quantity"/>
				</xsl:if>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="passtat:TransportMeansDetails/passtat:TransportCarryingCapacityMeasure" mode="translate_number"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="passtat:TransportMeansDetails/passtat:CustCost"/>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа passtat:PassDeclGoodsType -->
	<xsl:template match="passtat:PassDeclGoods">
		<tr>
			<td class="graphMain bordered">
				<xsl:apply-templates select="passtat:GoodsNumeric"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="passtat:GoodsDescription"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="passtat:GrossWeightQuantity" mode="quantity"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="passtat:NetWeightQuantity" mode="quantity"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="passtat:GoodsQuantity" mode="quantity"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="passtat:GoodsCost"/>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа passtat:PassDeclGoodsInfoType -->
	<xsl:template match="passtat:PassDeclGoodsInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Цель ввоза, вывоза или нахождения товаров на таможенной территории ЕАЭС</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="passtat:TransferPurposeCode"/>
					</td>
				</tr>
			</table>
			<xsl:if test="passtat:GoodsCategoryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Категория товаров, подлежащих таможенному контролю
</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="passtat:GoodsCategoryCode">
								<xsl:if test="position() != 1">
									<br/>
								</xsl:if>
								<xsl:value-of select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="passtat:GoodsListDetails">
				<div class="title marg-top">Сведения о товарах</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер товара по порядку</td>
							<td class="graphMain bordered">Наименование</td>
							<td class="graphMain bordered">Вес товара, брутто</td>
							<td class="graphMain bordered">Вес товара, нетто</td>
							<td class="graphMain bordered">Количество товара</td>
							<td class="graphMain bordered">Стоимость</td>
						</tr>
						<xsl:apply-templates select="passtat:GoodsListDetails/passtat:PassDeclGoods"/>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<xsl:template match="passtat:GoodsCategoryCode">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:choose>
				<xsl:when test=". = '01'">наличные денежные средства и (или) дорожные чеки свыше 10 000 $ в эквиваленте (на 1 лицо), векселя, чеки (банковские чеки), ценные бумаги</xsl:when>
				<xsl:when test=". = '02'">товары, ввозимые с освобождением от уплаты таможенных пошлин, налогов (ввоз со льготой)</xsl:when>
				<xsl:when test=". = '03'">товары, стоимость, вес и (или) количество которых превышают нормы ввоза без уплаты таможенных пошлин, налогов</xsl:when>
				<xsl:when test=". = '04'">культурные ценности</xsl:when>
				<xsl:when test=". = '05'">гражданское и служебное оружие, его основные (составные) части, патроны к нему</xsl:when>
				<xsl:when test=". = '06'">наркотические средства, психотропные вещества, их прекурсоры в виде лекарственных средств</xsl:when>
				<xsl:when test=". = '07'">животные, растения</xsl:when>
				<xsl:when test=". = '08'">коллекционные материалы по минералогии, палеонтологии, кости ископаемых животных</xsl:when>
				<xsl:when test=". = '09'">образцы биологических материалов человека</xsl:when>
				<xsl:when test=". = '10'">другие товары, в отношении которых подлежат соблюдению запреты и ограничения и требуется представление подтверждающих документов и (или) сведений</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="."/>
				</xsl:otherwise>
			</xsl:choose>
		</element>
	</xsl:template>
	<xsl:template match="passtat:TransferPurposeCode">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:choose>
				<xsl:when test=". = 1">ввоз (свободное обращение)</xsl:when>
				<xsl:when test=". = 2">временный ввоз</xsl:when>
				<xsl:when test=". = 3">вывоз</xsl:when>
				<xsl:when test=". = 4">временный вывоз</xsl:when>
				<xsl:when test=". = 5">транзит</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="."/>
				</xsl:otherwise>
			</xsl:choose>
		</element>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:RUIdentityCardType -->
	<xsl:template match="passtat:PersonIdCard">
		<xsl:for-each select="*">
			<xsl:if test="position()!=1">, </xsl:if>
			<xsl:choose>
				<xsl:when test="contains(local-name(), 'Date')">
					<xsl:apply-templates select="." mode="russian_date"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:apply-templates select="."/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа passtat:TransportMeansType -->
	<xsl:template match="passtat:TransportMeans">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Цель ввоза, вывоза или нахождения товаров на таможенной территории ЕАЭС</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="passtat:TransferPurposeCode"/>
					</td>
				</tr>
			</table>
			<xsl:if test="passtat:TaxFreeIndicator">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак декларирования транспортных средств, ввозимых с освобождением от уплаты таможенных пошлин, налогов (ввоз со льготой)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="passtat:TaxFreeIndicator='true' or passtat:TaxFreeIndicator='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="passtat:TaxFreeIndicator='false' or passtat:TaxFreeIndicator='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="passtat:TaxFreeIndicator"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="passtat:TransportMeansDetails">
				<div class="title marg-top">Сведения о транспортных средствах</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Код вида ТС</td>
							<td class="graphMain bordered">Код товара по ТН ВЭД ЕАЭС</td>
							<td class="graphMain bordered">Признак прицепного ТС</td>
							<td class="graphMain bordered">Назначение ТС</td>
							<td class="graphMain bordered">Рег.номер ТС</td>
							<td class="graphMain bordered">VIN</td>
							<td class="graphMain bordered">ID шасси</td>
							<td class="graphMain bordered">ID кузова (кабины)</td>
							<td class="graphMain bordered">Код марки ТС</td>
							<td class="graphMain bordered">Марка ТС</td>
							<td class="graphMain bordered">Модель ТС</td>
							<td class="graphMain bordered">Момент выпуска)</td>
							<td class="graphMain bordered">Объем двигателя</td>
							<td class="graphMain bordered">Макс. масса или грузоподъемность, т</td>
							<td class="graphMain bordered">Стоимость</td>
						</tr>
						<xsl:for-each select="passtat:TransportMeansDetails">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа passtat:TransportMeansDetailsType -->
	<xsl:template match="passtat:TransportMeansDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr style="font-size: 10pt;">
				<td class="graphMain bordered">
					<xsl:apply-templates select="passtat:TransportModeCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="passtat:GoodsTNVEDCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="passtat:TrailerIndicator='true' or passtat:TrailerIndicator='1'">
							<xsl:text>ДА</xsl:text>
						</xsl:when>
						<xsl:when test="passtat:TrailerIndicator='false' or passtat:TrailerIndicator='0'">
							<xsl:text>НЕТ</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="passtat:TrailerIndicator"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="passtat:TypeIndicator='1'">
							<xsl:text>общего назначения</xsl:text>
						</xsl:when>
						<xsl:when test="passtat:TypeIndicator='2'">
							<xsl:text>медицинского назначения</xsl:text>
						</xsl:when>
						<xsl:when test="passtat:TypeIndicator='3'">
							<xsl:text>для проживания</xsl:text>
						</xsl:when>
						<xsl:when test="passtat:TypeIndicator='4'">
							<xsl:text>автобусы (более 120 мест)</xsl:text>
						</xsl:when>
						<xsl:when test="passtat:TypeIndicator='5'">
							<xsl:text>повышенной проходимости</xsl:text>
						</xsl:when>
						<xsl:when test="passtat:TypeIndicator='6'">
							<xsl:text>снегоходы/для гольфа/квадроциклы</xsl:text>
						</xsl:when>
						<xsl:when test="passtat:TypeIndicator='7'">
							<xsl:text>прочие</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="passtat:TypeIndicator"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="passtat:TransportMeansRegId"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="passtat:VINID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="passtat:ChassisID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="passtat:BodyID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="passtat:MarkCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="passtat:Mark"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="passtat:Model"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="passtat:OfftakeYear" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="passtat:EngineVolumeQuanity">
						<xsl:apply-templates select="passtat:EngineVolumeQuanity" mode="quantity"/>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="passtat:TransportCarryingCapacityMeasure" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="passtat:CustCost">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
			</tr>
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
	<xsl:template name="num_date">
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
	<xsl:template match="//*[local-name()='Passstatinfo']//*" priority="-1">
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
