<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:is_att="urn:customs.ru:Information:SQDocuments:FtsInformationFEASubjectsAttach:5.24.0">
	<!-- Шаблон для типа FtsInformationFEASubjectsAttachType -->
	<xsl:template match="is_att:FtsInformationFEASubjectsAttach">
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
										<b>Ответ на запрос на предоставление сведений по субъектам - участникам ВЭД (содержимое вложения)</b>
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
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Вид ответа на запрашиваемую информацию: 1 - Ответ на запрос на предоставление сведений по всем субъектам - участникам ВЭД за отчётный период, регламентный режим (содержимое вложения), 2 - Ответ на запрос на предоставление сведений по списку субъектов - участников ВЭД за отчётный период, регламентный режим (содержимое вложения); 3 - Ответ на запрос на предоставление сведений по всем субъектам - участникам ВЭД, режим по требованию (содержимое вложения); 4 - Ответ на запрос на предоставление по списку субъектов - участников ВЭД за период, режим по требованию (содержимое вложения)</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="is_att:InfoKind"/>
							</td>
						</tr>
					</table>
					<xsl:if test="is_att:FileContent">
						<div class="title marg-top">Содержимое вложения ответа на запрос на предоставление сведений по всем субъектам - участникам ВЭД за отчётный период, регламентный режим</div>
						<div>
							<xsl:apply-templates select="is_att:FileContent">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа is_att:AdministrativeActivitiesOfCustomsAuthoritiesType -->
	<xsl:template match="is_att:AdministrativeActivitiesOfCustomsAuthorities">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:BlockID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="is_att:Security">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="is_att:SecurityKinds">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="is_att:Offenses">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="is_att:CustomsControl">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:AdministrativeOffensesInformationType -->
	<xsl:template match="is_att:AdministrativeOffensesInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:BlockID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="is_att:File">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:AdministrativeOffensesInformationType -->
	<xsl:template match="is_att:AdministrativeViolations">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 21 - Сведения об административных правонарушениях субъекта)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<div class="title marg-top">Дело об административных правонарушениях, возбуждённых таможенными органами по фактам нарушений валютного законодательства РФ и актов органов валютного регулирования</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Вид административного правонарушения</td>
						<td class="graphMain bordered">Номер протокола об административном правонарушении</td>
						<td class="graphMain bordered">Дата протокола об административном правонарушении</td>
						<td class="graphMain bordered">Номер определения о возбуждении дела об административном правонарушении и проведении административного расследования</td>
						<td class="graphMain bordered">Дата определения о возбуждении дела об административном правонарушении и проведении административного расследования</td>
						<td class="graphMain bordered">Код таможенного органа</td>
						<td class="graphMain bordered">Основание составления протокола об административном правонарушении</td>
						<td class="graphMain bordered">Номер постановления о прекращении производства по делу об административном правонарушении</td>
						<td class="graphMain bordered">Дата постановления о прекращении производства по делу об административном правонарушении</td>
						<td class="graphMain bordered">Номер постановления о назначении административного наказания по делу об административном правонарушении</td>
						<td class="graphMain bordered">Дата постановления о назначении административного наказания по делу об административном правонарушении</td>
						<td class="graphMain bordered">Вид назначенного наказания</td>
						<td class="graphMain bordered">Дата вступления решения по делу об административном правонарушении в законную силу</td>
						<td class="graphMain bordered">Дата исполнения решения по делу об административном правонарушении</td>
						<td class="graphMain bordered">Основание прекращения производства по делу</td>
						<td class="graphMain bordered">Номер представления об устранении причин и условий, способствовавших совершению административного правонарушения</td>
						<td class="graphMain bordered">Дата представления об устранении причин и условий, способствовавших совершению административного правонарушения</td>
					</tr>
					<xsl:for-each select="is_att:File">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:VehiclesOfInternationalTransportationInformationType -->
	<xsl:template match="is_att:AirTransfer">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 16 - Сведения об автотранспортных средствах международной перевозки)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:InformationOnVehiclesOfInternationalTransportation">
				<div class="title marg-top">Сведения об автотранспортных средствах международной перевозки</div>
				<div>
					<xsl:apply-templates select="is_att:InformationOnVehiclesOfInternationalTransportation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="is_att:ListOfInformationAboutVehiclesOfInternationalTransport">
				<div class="title marg-top">Перечень сведений об автотранспортных средствах международной перевозки (несколько записей)</div>
				<div>
					<xsl:apply-templates select="is_att:ListOfInformationAboutVehiclesOfInternationalTransport">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="is_att:ListOfInformationAboutRailwayMeansOfInternationalTransportation">
				<div class="title marg-top">Перечень сведений о ж/д средствах международной перевозки (несколько записей)</div>
				<div>
					<xsl:apply-templates select="is_att:ListOfInformationAboutRailwayMeansOfInternationalTransportation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="is_att:ListOfInformationAboutAviationMeansOfInternationalTransportation">
				<div class="title marg-top">Перечень сведений об авиационных средствах международной перевозки (несколько записей)</div>
				<div>
					<xsl:apply-templates select="is_att:ListOfInformationAboutAviationMeansOfInternationalTransportation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="is_att:ListOfInformationAboutAviationShipMeansOfInternationalTransportation">
				<div class="title marg-top">Перечень сведений об авиационных средствах международной перевозки (несколько записей)</div>
				<div>
					<xsl:apply-templates select="is_att:ListOfInformationAboutAviationShipMeansOfInternationalTransportation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<div class="title marg-top">Свидетельства о допущении транспортных средств международной перевозки к перевозке товаров под таможенными пломбами и печатями, если они имеются (несколько записей)</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Номер блока (возможное значение: 25 - Разрешительный документ о допущении транспортных средств международной перевозки к перевозке товаров под таможенными пломбами и печатями)</td>
						<td class="graphMain bordered">Номер документа</td>
						<td class="graphMain bordered">Дата документа</td>
						<td class="graphMain bordered">Вида документа</td>
						<td class="graphMain bordered">Наименование документа</td>
						<td class="graphMain bordered">Орган, выдавший документ</td>
						<td class="graphMain bordered">Ссылка на документ</td>
					</tr>
					<xsl:for-each select="is_att:DocInformation">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:VehiclesOfInternationalTransportationInformationType -->
	<xsl:template match="is_att:AutoTransfer">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 16 - Сведения об автотранспортных средствах международной перевозки)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:InformationOnVehiclesOfInternationalTransportation">
				<div class="title marg-top">Сведения об автотранспортных средствах международной перевозки</div>
				<div>
					<xsl:apply-templates select="is_att:InformationOnVehiclesOfInternationalTransportation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="is_att:ListOfInformationAboutVehiclesOfInternationalTransport">
				<div class="title marg-top">Перечень сведений об автотранспортных средствах международной перевозки (несколько записей)</div>
				<div>
					<xsl:apply-templates select="is_att:ListOfInformationAboutVehiclesOfInternationalTransport">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="is_att:ListOfInformationAboutRailwayMeansOfInternationalTransportation">
				<div class="title marg-top">Перечень сведений о ж/д средствах международной перевозки (несколько записей)</div>
				<div>
					<xsl:apply-templates select="is_att:ListOfInformationAboutRailwayMeansOfInternationalTransportation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="is_att:ListOfInformationAboutAviationMeansOfInternationalTransportation">
				<div class="title marg-top">Перечень сведений об авиационных средствах международной перевозки (несколько записей)</div>
				<div>
					<xsl:apply-templates select="is_att:ListOfInformationAboutAviationMeansOfInternationalTransportation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="is_att:ListOfInformationAboutAviationShipMeansOfInternationalTransportation">
				<div class="title marg-top">Перечень сведений об авиационных средствах международной перевозки (несколько записей)</div>
				<div>
					<xsl:apply-templates select="is_att:ListOfInformationAboutAviationShipMeansOfInternationalTransportation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<div class="title marg-top">Свидетельства о допущении транспортных средств международной перевозки к перевозке товаров под таможенными пломбами и печатями, если они имеются (несколько записей)</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Номер блока (возможное значение: 25 - Разрешительный документ о допущении транспортных средств международной перевозки к перевозке товаров под таможенными пломбами и печатями)</td>
						<td class="graphMain bordered">Номер документа</td>
						<td class="graphMain bordered">Дата документа</td>
						<td class="graphMain bordered">Вида документа</td>
						<td class="graphMain bordered">Наименование документа</td>
						<td class="graphMain bordered">Орган, выдавший документ</td>
						<td class="graphMain bordered">Ссылка на документ</td>
					</tr>
					<xsl:for-each select="is_att:DocInformation">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:BaseExportInformationType -->
	<xsl:template match="is_att:BaseExportInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:BlockID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:MainExportGoodsList"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:MainExportContragetsIdList"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:MainExportCotragentsList"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:BaseImportInformationType -->
	<xsl:template match="is_att:BaseImportInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:BlockID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:MainImportGoodsList"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:MainImportContragetsList"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:MainImportCountry"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:ResponseBlocksType -->
	<xsl:template match="is_att:Blocks">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="is_att:SubjectInformation">
				<div class="title marg-top">Код 01: Краткие сведения о субъекте</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 01 - Краткие сведения о субъекте)</td>
							<td class="graphMain bordered">Идентификатор субъекта</td>
							<td class="graphMain bordered">Признак нахождения под юрисдикцией РФ</td>
							<td class="graphMain bordered">Признак юридического лица</td>
							<td class="graphMain bordered">ИНН - Индивидуальный номер налогоплательщика</td>
							<td class="graphMain bordered">КПП - Код причины постановки на учет</td>
							<td class="graphMain bordered">ОГРН/ОГРНИП. Основной государственный регистрационный номер</td>
							<td class="graphMain bordered">Категория уровня риска</td>
							<td class="graphMain bordered">Категория уровня риска</td>
							<td class="graphMain bordered">Уполномоченный экономический оператор</td>
							<td class="graphMain bordered">Таможенный представитель</td>
							<td class="graphMain bordered">Таможенный перевозчик</td>
							<td class="graphMain bordered">Упрощения</td>
						</tr>
						<xsl:for-each select="is_att:SubjectInformation">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:MostImportantInformation">
				<div class="title marg-top">Код 02: Наиболее важные сведения о субъекте</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 02 - Наиболее важные сведения о субъекте)</td>
							<td class="graphMain bordered">Виды операций. Список из следующих видов операций: 1. импорт; 2. экспорт; 3. международные перевозки; 4. представительство при совершении таможенных операций; 5. услуги склада временного хранения; 6. услуги таможенного склада; 7. реализация товаров через магазин беспошлинной торговли</td>
							<td class="graphMain bordered">Официальный статус. Список из следующих официальных статусов: - уполномоченный экономический оператор; - таможенный представитель; - таможенный перевозчик; - владелец склада временного хранения; - владелец таможенного склада; - владелец магазина беспошлинной торговли.</td>
							<td class="graphMain bordered">Основные ввозимые/ вывозимые товары (по ТН ВЭД). Список 4х-значных кодов ТН ВЭД ввозимых или вывозимых субъектом товаров, доля которых в общей таможенной стоимости ввозимых и вывозимых товаров в течение года составляет не менее 10%</td>
							<td class="graphMain bordered">Основные контрагенты. Список наименований контрагентов субъекта по внешнеторговым сделкам, доля которых в общей таможенной стоимости ввозимых и вывозимых субъектом товаров в течение года составляет не менее 10%</td>
							<td class="graphMain bordered">Применение упрощённых режимов выпуска. Список упрощённых режимов выпуска, на долю которых приходится не менее 10% общей таможенной стоимости ввозимых и вывозимых субъектом товаров в течение года</td>
							<td class="graphMain bordered">Государства, в которые осуществляются платежи. Список упрощённых режимов выпуска, на долю которых приходится не менее 10% общей таможенной стоимости ввозимых и вывозимых субъектом товаров в течение года</td>
							<td class="graphMain bordered">Доля товаров, ввезённых в течение 1го года, по сделкам с контрагентами, зарегистрированными в офшоре, превышает 20% по суммарной таможенной стоимости</td>
							<td class="graphMain bordered">Зафиксированы нарушения валютного законодательства (за последние 5 лет)</td>
							<td class="graphMain bordered">Нарушения валютного законодательства (за последние 5 лет)</td>
						</tr>
						<xsl:for-each select="is_att:MostImportantInformation">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:BaseImportInformation">
				<div class="title marg-top">Код 03: Сведения об импорте товаров участником ВЭД</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 03 - Сведения об импорте товаров участником ВЭД)</td>
							<td class="graphMain bordered">Код ТНВЭД. Перечень не более 5 кодов ТН ВЭД ЕАЭС с максимальным значением показателя «Таможенная стоимость импортированных за период товаров в разрезе кодов ТНВЭД»</td>
							<td class="graphMain bordered">Наименование контрагента. Перечень не более 5 субъектов с максимальным значением показателя «Таможенная стоимость импортированных за период товаров в разрезе контрагентов»</td>
							<td class="graphMain bordered">Название государства. Перечень не более 5 государств с максимальным значением показателя «Сумма платежей за период в разрезе государств»</td>
						</tr>
						<xsl:for-each select="is_att:BaseImportInformation">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:BaseExportInformation">
				<div class="title marg-top">Код 04: Сведения об экспорте товаров участником ВЭД</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 04 - Сведения об экспорте товаров участником ВЭД)</td>
							<td class="graphMain bordered">Код ТНВЭД. Перечень не более 5 кодов ТНВЭД с максимальным значением показателя «Таможенная стоимость экспортированных за период товаров в разрезе кодов ТНВЭД»</td>
							<td class="graphMain bordered">Идентификатор контрагента (субъекта). Перечень не более 5 субъектов с максимальным значением показателя «Таможенная стоимость экспортированных за период товаров в разрезе контрагентов»</td>
							<td class="graphMain bordered">Наименование контрагента. Перечень не более 5 субъектов с максимальным значением показателя «Таможенная стоимость экспортированных за период товаров в разрезе контрагентов»</td>
						</tr>
						<xsl:for-each select="is_att:BaseExportInformation">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:TransferInformation">
				<div class="title marg-top">Код 05: Сведения об осуществлении субъектом международных перевозок</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 05 - Сведения об осуществлении субъектом международных перевозок)</td>
							<td class="graphMain bordered">Признак перевозки автотранспортом</td>
							<td class="graphMain bordered">Перевозки автотранспортом</td>
							<td class="graphMain bordered">Признак перевозки авиатранспортом</td>
							<td class="graphMain bordered">Перевозки авиатранспортом</td>
							<td class="graphMain bordered">Признак перевозки водным транспортом</td>
							<td class="graphMain bordered">Перевозки водным транспортом</td>
							<td class="graphMain bordered">Признак перевозки ж/д транспортом</td>
							<td class="graphMain bordered">Перевозки ж/д транспортом</td>
						</tr>
						<xsl:for-each select="is_att:TransferInformation">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:AdministrativeActivitiesOfCustomsAuthorities">
				<div class="title marg-top">Код 06: Показатели административной деятельности таможенных органов в отношении субъекта</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 06 - Показатели административной деятельности таможенных органов в отношении субъекта)</td>
							<td class="graphMain bordered">Обеспечение</td>
							<td class="graphMain bordered">Виды обеспечения. Отбираются все виды обеспечения, использованные лицом за отчетный период</td>
							<td class="graphMain bordered">Правонарушения</td>
							<td class="graphMain bordered">Таможенный контроль</td>
						</tr>
						<xsl:for-each select="is_att:AdministrativeActivitiesOfCustomsAuthorities">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:RegistrationInformation">
				<div class="title marg-top">Код 07: Сведения о регистрации субъекта в официальных реестрах ФТС</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 07 - Сведения о регистрации субъекта в официальных реестрах ФТС)</td>
							<td class="graphMain bordered">Подтверждение фактического вывоза товара за пределы ЕАЭС (ложный экспорт)</td>
							<td class="graphMain bordered">Сведения о включении субъекта в реестр таможенных представителей</td>
							<td class="graphMain bordered">Сведения о включении субъекта в реестр таможенных перевозчиков</td>
						</tr>
						<xsl:for-each select="is_att:RegistrationInformation">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:ImporterRiskInformation">
				<div class="title marg-top">Код 08: Сведения об индикаторах риска, выявленных в отношении импортера</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 08 - Сведения об индикаторах риска, выявленных в отношении импортера</td>
							<td class="graphMain bordered">Нарушение срока таможенного транзита (за последние 5 лет)</td>
							<td class="graphMain bordered">Нарушение срока таможенного транзита (за последние 5 лет)</td>
							<td class="graphMain bordered">Использование наличных расчётов</td>
							<td class="graphMain bordered">Использование наличных расчётов</td>
							<td class="graphMain bordered">Завышение цены товаров, не облагаемых таможенными пошлинами (вывод капитала) (за последние 5 лет)</td>
							<td class="graphMain bordered">Занижение стоимости товаров, ввозимых по договорам лизинга, компенсируемое через вывод средств из РФ (за последние 5 лет)</td>
							<td class="graphMain bordered">Занижение стоимости товаров, ввозимых по договорам лизинга, компенсируемое через вывод средств из РФ (за последние 5 лет)</td>
							<td class="graphMain bordered">Ввоз товаров в РФ в качестве вклада в УК без уплаты таможенных платежей с последующим выходом инвестора из УК (за последние 5 лет)</td>
							<td class="graphMain bordered">Ввоз товаров в РФ в качестве вклада в УК без уплаты таможенных платежей с последующим выходом инвестора из УК (за последние 5 лет)</td>
							<td class="graphMain bordered">Срок временного ввоза превышает 2 года и обратного вывоза нет</td>
							<td class="graphMain bordered">Срок временного ввоза превышает 2 года и обратного вывоза нет</td>
							<td class="graphMain bordered">Доля товаров, относящихся к группе риска занижения стоимости, ввезённых в течении 1 года, составляет более 20% по суммарной таможенной стоимости</td>
							<td class="graphMain bordered">Доля товаров, относящихся к группе риска занижения стоимости, ввезённых в течении 1 года, составляет более 20% по суммарной таможенной стоимости</td>
							<td class="graphMain bordered">Доля товаров, относящихся к группе риска занижения стоимости, ввезённых в течении 1 года, составляет более 20% по суммарной таможенной стоимости</td>
							<td class="graphMain bordered">Зафиксированы попытки ввоза в РФ товаров, запрещённых к ввозу (за последние 5 лет)</td>
							<td class="graphMain bordered">Зафиксированы попытки ввоза в РФ товаров, запрещённых к ввозу (за последние 5 лет)</td>
							<td class="graphMain bordered">Зафиксированы попытки ввоза в РФ товаров, запрещённых к ввозу (за последние 5 лет)</td>
							<td class="graphMain bordered">Доля товаров, ввезённых в течение 1го года, по сделкам с контрагентами, зарегистрированными в офшоре, превышает 20% по суммарной таможенной стоимости</td>
							<td class="graphMain bordered">Доля товаров, ввезённых в течение 1го года, по сделкам с контрагентами, зарегистрированными в офшоре, превышает 20% по суммарной таможенной стоимости</td>
							<td class="graphMain bordered">Доля товаров, ввезённых в течение 1го года, по сделкам с контрагентами, зарегистрированными в офшоре, превышает 20% по суммарной таможенной стоимости</td>
							<td class="graphMain bordered">В течение года были зафиксированы случаи недостоверного декларирования страны происхождения товара</td>
							<td class="graphMain bordered">В течение года были зафиксированы случаи недостоверного декларирования страны происхождения товара</td>
							<td class="graphMain bordered">В течение года были зафиксированы случаи недостоверного декларирования страны происхождения товара</td>
							<td class="graphMain bordered">В течение года были зафиксированы случаи, когда страна происхождения (с преференциальным режимом) не совпадает со страной отправления и отсутствует сертификат происхождения</td>
							<td class="graphMain bordered">В течение года были зафиксированы случаи, когда страна происхождения (с преференциальным режимом) не совпадает со страной отправления и отсутствует сертификат происхождения</td>
							<td class="graphMain bordered">В течение года были зафиксированы случаи, когда страна происхождения (с преференциальным режимом) не совпадает со страной отправления и отсутствует сертификат происхождения</td>
							<td class="graphMain bordered">Доля ввезённых товаров, для которых страна нахождения нерезидента по ПС ≠ торгующей стране по ДТ, превышает 20% по суммарной таможенной стоимости</td>
							<td class="graphMain bordered">Доля ввезённых товаров, для которых страна нахождения нерезидента по ПС ≠ торгующей стране по ДТ, превышает 20% по суммарной таможенной стоимости</td>
							<td class="graphMain bordered">Доля ввезённых товаров, для которых страна нахождения нерезидента по ПС ≠ торгующей стране по ДТ, превышает 20% по суммарной таможенной стоимости</td>
							<td class="graphMain bordered">Доля ввезённых товаров, для которых страна получателя платежа по ПС ≠ торгующей стране по ДТ, превышает 20% по суммарной таможенной стоимости</td>
							<td class="graphMain bordered">Доля ввезённых товаров, для которых страна получателя платежа по ПС ≠ торгующей стране по ДТ, превышает 20% по суммарной таможенной стоимости</td>
							<td class="graphMain bordered">Доля ввезённых товаров, для которых страна получателя платежа по ПС ≠ торгующей стране по ДТ, превышает 20% по суммарной таможенной стоимости</td>
							<td class="graphMain bordered">Доля ввезённых товаров, для которых, суммарная таможенная стоимость товара в ДТ больше суммы денежных средств в ПС, превышает 20% по суммарной таможенной стоимости</td>
							<td class="graphMain bordered">Доля ввезённых товаров, для которых, суммарная таможенная стоимость товара в ДТ больше суммы денежных средств в ПС, превышает 20% по суммарной таможенной стоимости</td>
							<td class="graphMain bordered">Доля ввезённых товаров, для которых, суммарная таможенная стоимость товара в ДТ больше суммы денежных средств в ПС, превышает 20% по суммарной таможенной стоимости</td>
						</tr>
						<xsl:for-each select="is_att:ImporterRiskInformation">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:ExporterRiskInformation">
				<div class="title marg-top">Код 09: Сведения об индикаторах риска, установленных для экспортера</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 09 - Сведения об индикаторах риска, установленных для экспортера</td>
							<td class="graphMain bordered">Нет подтверждения фактического вывоза товара за пределы ЕАЭС (ложный экспорт)</td>
							<td class="graphMain bordered">Подтверждение фактического вывоза товара за пределы ЕАЭС (ложный экспорт)</td>
						</tr>
						<xsl:for-each select="is_att:ExporterRiskInformation">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:ImportGoodsInformation">
				<div class="title marg-top">Код 11: Сведения о товарах, ввозимых участником ВЭД</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 11 - Сведения о товарах, ввозимых участником ВЭД)</td>
							<td class="graphMain bordered">Фильтр отбора товаров: 0 - все; 1 - по договорам лизинга; 2 - временный ввоз; 3 - инвестиционный договор; 4 - беспошлинная торговля</td>
							<td class="graphMain bordered">Перечень замененных товарных позиций</td>
							<td class="graphMain bordered">Сведения о товарах, импортируемых субъектом</td>
							<td class="graphMain bordered">Список ДТ</td>
						</tr>
						<xsl:for-each select="is_att:ImportGoodsInformation">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:ContragentsInformation">
				<div class="title marg-top">Код 12: Сведения о контрагентах импортера</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 12 - Сведения о контрагентах импортера)</td>
							<td class="graphMain bordered">Сумма наличных расчётов по внешнеторговым договорам</td>
							<td class="graphMain bordered">Сведения о контрагентах импортера в базе данных ДТ</td>
							<td class="graphMain bordered">Сведения о контрагентах импортера в базе данных ПС</td>
						</tr>
						<xsl:for-each select="is_att:ContragentsInformation">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:CustomDutiesInformation">
				<div class="title marg-top">Код 13: Сведения об использовании обеспечении уплаты таможенных платежей</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 13 - Сведения об использовании упрощений таможенных процедур при ввозе товара)</td>
							<td class="graphMain bordered">Перечень сведений об обеспечении уплаты таможенных платежей</td>
							<td class="graphMain bordered">Сведения об импортированных товарах, выпущенных до подачи декларации на товары за период</td>
						</tr>
						<xsl:for-each select="is_att:CustomDutiesInformation">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:ExportGoodsInformation">
				<div class="title marg-top">Код 14: Сведения о товарах, вывозимых участником ВЭД</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 14 - Сведения о товарах, вывозимых участником ВЭД</td>
							<td class="graphMain bordered">Фильтр отбора товаров: 0-все</td>
							<td class="graphMain bordered">Список ДТ</td>
						</tr>
						<xsl:for-each select="is_att:ExportGoodsInformation">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:SimplifyingCustomsProcedureInformation">
				<div class="title marg-top">Код 15: Сведения об использовании упрощений таможенных процедур при ввозе товара</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 15 - Сведения об использовании упрощений таможенных процедур при ввозе товара)</td>
							<td class="graphMain bordered">Вид используемого упрощения</td>
							<td class="graphMain bordered">Таможенная процедура, в соответствии с которой был ввезён товар с применением упрощения</td>
							<td class="graphMain bordered">Перечень ДТ по товарам, ввезённым с упрощением по каждому сочетанию вида используемого упрощения и таможенной процедуры</td>
						</tr>
						<xsl:for-each select="is_att:SimplifyingCustomsProcedureInformation">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:VehiclesOfInternationalTransportationInformation">
				<div class="title marg-top">Код 16: Сведения об автотранспортных средствах международной перевозки</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 16 - Сведения об автотранспортных средствах международной перевозки)</td>
							<td class="graphMain bordered">Сведения об автотранспортных средствах международной перевозки</td>
							<td class="graphMain bordered">Перечень сведений об автотранспортных средствах международной перевозки (несколько записей)</td>
							<td class="graphMain bordered">Перечень сведений о ж/д средствах международной перевозки (несколько записей)</td>
							<td class="graphMain bordered">Перечень сведений об авиационных средствах международной перевозки (несколько записей)</td>
							<td class="graphMain bordered">Перечень сведений об авиационных средствах международной перевозки (несколько записей)</td>
							<td class="graphMain bordered">Свидетельства о допущении транспортных средств международной перевозки к перевозке товаров под таможенными пломбами и печатями, если они имеются (несколько записей)</td>
						</tr>
						<xsl:for-each select="is_att:VehiclesOfInternationalTransportationInformation">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:CustomsDutiesPaymentsInformation">
				<div class="title marg-top">Код 17: Сведения об уплате таможенных платежей по ДТ, по которым субъект выступал таможенным представителем</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 17 - Сведения об уплате таможенных платежей по ДТ, по которым субъект выступал таможенным представителем)</td>
							<td class="graphMain bordered">Исчисление платежей (несколько записей)</td>
							<td class="graphMain bordered">Уплата таможенных платежей (несколько записей)</td>
						</tr>
						<xsl:for-each select="is_att:CustomsDutiesPaymentsInformation">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:CustomPaymentsInformation">
				<div class="title marg-top">Код 18: Сведения об уплате таможенных платежей</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 18 - Сведения об использовании тарифных преференций)</td>
							<td class="graphMain bordered">Платежи (несколько записей)</td>
							<td class="graphMain bordered">Решения о возврате/зачете излишней уплаты (несколько записей)</td>
						</tr>
						<xsl:for-each select="is_att:CustomPaymentsInformation">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:PreferencesInformation">
				<div class="title marg-top">Код 19: Сведения об использовании тарифных преференций</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 19 - Сведения об использовании тарифных преференций)</td>
							<td class="graphMain bordered">Виды используемых тарифных преференций</td>
							<td class="graphMain bordered">Сумма неуплаченных таможенных платежей в результате использования тарифных преференций</td>
							<td class="graphMain bordered">Список документов, подтверждающих право использования тарифных преференций</td>
						</tr>
						<xsl:for-each select="is_att:PreferencesInformation">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:SubjectControlInformation">
				<div class="title marg-top">Код 20: Сведения о примененных в отношении субъекта мерах таможенного контроля</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 20 - Сведения о примененных в отношении субъекта мерах таможенного контроля)</td>
							<td class="graphMain bordered">Номер решения о проведении таможенной проверки</td>
							<td class="graphMain bordered">Дата решения о проведении таможенной проверки</td>
							<td class="graphMain bordered">Дата составления акта таможенной проверки</td>
							<td class="graphMain bordered">Дата начала контроля</td>
							<td class="graphMain bordered">Дата окончания контроля</td>
							<td class="graphMain bordered">Форма таможенного контроля</td>
							<td class="graphMain bordered">Результаты таможенной проверки</td>
							<td class="graphMain bordered">Идентификатор расхождения</td>
							<td class="graphMain bordered">Номер ДТ</td>
							<td class="graphMain bordered">Порядковый номер позиции товара в ДТ</td>
						</tr>
						<xsl:for-each select="is_att:SubjectControlInformation">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:AdministrativeOffensesInformation">
				<div class="title marg-top">Код 21: Сведения об административных правонарушениях субъекта</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 21 - Сведения об административных правонарушениях субъекта)</td>
							<td class="graphMain bordered">Дело об административных правонарушениях, возбуждённых таможенными органами по фактам нарушений валютного законодательства РФ и актов органов валютного регулирования</td>
						</tr>
						<xsl:for-each select="is_att:AdministrativeOffensesInformation">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:IntellectualPropertyInformation">
				<div class="title marg-top">Код 22: Сведения об объектах интеллектуальной собственности</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 22 - Сведения об объектах интеллектуальной собственности)</td>
							<td class="graphMain bordered">Фильтр отбора объектов интеллектуальной собственности</td>
							<td class="graphMain bordered">Регистрационный номер по реестру</td>
							<td class="graphMain bordered">Наименование (описание, изображение) ОИС</td>
							<td class="graphMain bordered">Наименование, номер, дата документа об охраноспособности ОИС</td>
							<td class="graphMain bordered">Класс товаров по МКТУ/ код товаров по ТНВЭД</td>
							<td class="graphMain bordered">Является правообладателем/доверенным лицом правообладателя</td>
							<td class="graphMain bordered">Сведения о правообладателе</td>
							<td class="graphMain bordered">Доверенные лица правообладателя</td>
							<td class="graphMain bordered">Срок внесения ОИС в Реестр</td>
							<td class="graphMain bordered">Номер и дата письма ФТС России в таможенные органы</td>
							<td class="graphMain bordered">Примечание</td>
						</tr>
						<xsl:for-each select="is_att:IntellectualPropertyInformation">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:RisksMinimizeInformation">
				<div class="title marg-top">Код 23: Сведения о примененных мерах по минимизации рисков и их результатах</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 23 - Сведения о примененных мерах по минимизации рисков и их результатах)</td>
							<td class="graphMain bordered">Примененные меры по минимизации выявленных рисков</td>
							<td class="graphMain bordered">Результаты примененных мер по минимизации рисков</td>
						</tr>
						<xsl:for-each select="is_att:RisksMinimizeInformation">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:RisksMinimizeInformationType -->
	<xsl:template match="is_att:CashPayments">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 23 - Сведения о примененных мерах по минимизации рисков и их результатах)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:RiskMinMeasures">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Примененные меры по минимизации выявленных рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasures">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:RiskMinMeasuresResults">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результаты примененных мер по минимизации рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasuresResults">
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
	<!-- Шаблон для типа is_att:ContragentsDTDetailType -->
	<xsl:template match="is_att:ContragentsDTDetail">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:ContragentName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:DTList">
						<xsl:apply-templates select="is_att:DTList">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:ContragentsInformationType -->
	<xsl:template match="is_att:ContragentsInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:BlockID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="translate(is_att:CashAmount, '.', ',')"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:ContragentsDTDetail">
						<xsl:apply-templates select="is_att:ContragentsDTDetail">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:ContragentsPSDetail">
						<xsl:apply-templates select="is_att:ContragentsPSDetail">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:ContragentsPSDetailType -->
	<xsl:template match="is_att:ContragentsPSDetail">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:ContragentIdentifier"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:ContragentName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsOffshoreRegistered='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:Country"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="translate(is_att:Amount, '.', ',')"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:CustomDutiesDetailType -->
	<xsl:template match="is_att:CustomDutiesDetail">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:WAY"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="translate(is_att:AMOUNT, '.', ',')"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:REQUISITES"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:CustomDutiesInformationType -->
	<xsl:template match="is_att:CustomDutiesInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:BlockID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:CustomDutiesDetail">
						<xsl:apply-templates select="is_att:CustomDutiesDetail">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:ImportGoodsDetail">
						<xsl:apply-templates select="is_att:ImportGoodsDetail">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:CustomPaymentsInformationType -->
	<xsl:template match="is_att:CustomPaymentsInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:BlockID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:Payments">
						<xsl:apply-templates select="is_att:Payments">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="is_att:Decisions">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:CustomsCarrierType -->
	<xsl:template match="is_att:CustomsCarrier">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="is_att:DateInclude">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата включения в реестр</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="is_att:DateInclude"/>
							</xsl:call-template>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон с дублирующимся match закомментирован -->
	<!--
<xsl:template match="is_att:CustomsCarrier">
<xsl:param name="wdth" select="0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><xsl:variable name="w" select="$wdth - 5" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"><table><tr><td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 07 - Сведения о регистрации субъекта в официальных реестрах ФТС)</td><td class="value graphMain" style="width:50%"><xsl:value-of select="is_att:BlockID" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><xsl:if test="is_att:UEO" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">Подтверждение фактического вывоза товара за пределы ЕАЭС (ложный экспорт)</div><div><xsl:apply-templates select="is_att:UEO"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if><xsl:if test="is_att:CustomsRepresentative" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">Сведения о включении субъекта в реестр таможенных представителей</div><div><xsl:apply-templates select="is_att:CustomsRepresentative"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if><xsl:if test="is_att:CustomsCarrier" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">Сведения о включении субъекта в реестр таможенных перевозчиков</div><div><xsl:apply-templates select="is_att:CustomsCarrier"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if></div></xsl:template>
-->
	<!-- Шаблон для типа is_att:CustomsControlType -->
	<xsl:template match="is_att:CustomsControl">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="is_att:CustomsControlKind">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вид таможенного контроля. Таможенный контроль после выпуска</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="is_att:CustomsControlKind"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:CustomsControlInfo">
				<div class="title marg-top">Сведения о примененных в отношении субъекта мерах таможенного контроля</div>
				<div>
					<xsl:apply-templates select="is_att:CustomsControlInfo">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:SubjectControlInformationType -->
	<xsl:template match="is_att:CustomsControlInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 20 - Сведения о примененных в отношении субъекта мерах таможенного контроля)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:DecisionNum">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер решения о проведении таможенной проверки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="is_att:DecisionNum"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:DecisionDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата решения о проведении таможенной проверки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="is_att:DecisionDate"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:ActDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата составления акта таможенной проверки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="is_att:ActDate"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:ControlBDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата начала контроля</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="is_att:ControlBDate"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:ControlEDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата окончания контроля</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="is_att:ControlEDate"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:ControlForm">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Форма таможенного контроля</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="is_att:ControlForm"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:CheckResults">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результаты таможенной проверки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="is_att:CheckResults"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор расхождения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:Identifier"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер ДТ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:DtNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Порядковый номер позиции товара в ДТ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:DtPosNumber"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:CustomsDutiesPaymentsType -->
	<xsl:template match="is_att:CustomsDutiesPayments">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата включения в реестр</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:PAYKIND"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Уплачено декларантом</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:PAYAMOUNT"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:CustomsDutiesPaymentsInformationType -->
	<xsl:template match="is_att:CustomsDutiesPaymentsInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:BlockID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:PaymentsCalculation">
						<xsl:apply-templates select="is_att:PaymentsCalculation">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:CustomsDutiesPayments">
						<xsl:apply-templates select="is_att:CustomsDutiesPayments">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:RegistrationInformationType -->
	<xsl:template match="is_att:CustomsRepresentative">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 07 - Сведения о регистрации субъекта в официальных реестрах ФТС)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:UEO">
				<div class="title marg-top">Подтверждение фактического вывоза товара за пределы ЕАЭС (ложный экспорт)</div>
				<div>
					<xsl:apply-templates select="is_att:UEO">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="is_att:CustomsRepresentative">
				<div class="title marg-top">Сведения о включении субъекта в реестр таможенных представителей</div>
				<div>
					<xsl:apply-templates select="is_att:CustomsRepresentative">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="is_att:CustomsCarrier">
				<div class="title marg-top">Сведения о включении субъекта в реестр таможенных перевозчиков</div>
				<div>
					<xsl:apply-templates select="is_att:CustomsCarrier">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон с дублирующимся match закомментирован -->
	<!--
<xsl:template match="is_att:CustomsRepresentative">
<xsl:param name="wdth" select="0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><xsl:variable name="w" select="$wdth - 5" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"><xsl:if test="is_att:DateInclude" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Дата включения в реестр</td><td class="value graphMain" style="width:50%"><xsl:call-template name="russian_date"><xsl:with-param name="dateIn" select="is_att:DateInclude" /></xsl:call-template></td></tr></table></xsl:if><xsl:if test="is_att:PersonAmount" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Количество специалистов по таможенным операциям</td><td class="value graphMain" style="width:50%"><xsl:value-of select="translate(is_att:PersonAmount, '.', ',')" /></td></tr></table></xsl:if></div></xsl:template>
-->
	<!-- Шаблон для типа is_att:DTInformationType -->
	<xsl:template match="is_att:DTList">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:BlockID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="is_att:DocSelectionOptions">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="is_att:DocumentInformation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон с дублирующимся match закомментирован -->
	<!--
<xsl:template match="is_att:DTList">
<xsl:param name="wdth" select="0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><xsl:variable name="w" select="$wdth - 5" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"><table><tr><td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 24 - Перечень деклараций на товары)</td><td class="value graphMain" style="width:50%"><xsl:value-of select="is_att:BlockID" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><xsl:if test="is_att:DocSelectionOptions" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">Параметры отбора документов</div><div><xsl:apply-templates select="is_att:DocSelectionOptions"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if><div class="title marg-top">Сведения о документе</div><table class="bordered"><tbody><tr class="title"><td class="graphMain bordered">Регистрационный номер ДТ</td><td class="graphMain bordered">Дата ДТ</td><td class="graphMain bordered">Дата выпуска товаров</td><td class="graphMain bordered">Ссылка на ДТ</td></tr><xsl:for-each select="is_att:DocumentInformation" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><xsl:apply-templates select="."><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></xsl:for-each></tbody></table></div></xsl:template>
-->
	<!-- Шаблон для типа is_att:DecisionsType -->
	<xsl:template match="is_att:Decisions">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Причина возврата</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:Reason"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Количество решений о возврате (зачёте) таможенных платежей по ДТ (в разрезе причин возврата)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:DecisionsNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Субъект, в отношении которого принято решение о возврате (зачёте)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:Person"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сумма возврата излишне уплаченных или излишне взысканных таможенных платежей по ДТ (в разрезе видов платежей и причин возврата)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="translate(is_att:Sum, '.', ',')"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Зачтено излишне уплаченных или излишне взысканных платежей (в разрезе видов платежей и причин возврата)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="translate(is_att:Credited, '.', ',')"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:PreferencesDocumentInformationType -->
	<xsl:template match="is_att:DocInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:BlockID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:DocNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:DocDate"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:DocKind"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:DocName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:OrganizationName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:DocRef"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон с дублирующимся match закомментирован -->
	<!--
<xsl:template match="is_att:DocInformation">
<xsl:param name="wdth" select="0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><xsl:variable name="w" select="$wdth - 5" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"><tr><td class="graphMain bordered"><xsl:value-of select="is_att:BlockID" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td><td class="graphMain bordered"><xsl:value-of select="is_att:DocNumber" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td><td class="graphMain bordered"><xsl:value-of select="is_att:DocDate" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td><td class="graphMain bordered"><xsl:value-of select="is_att:DocKind" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td><td class="graphMain bordered"><xsl:value-of select="is_att:DocName" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td><td class="graphMain bordered"><xsl:value-of select="is_att:OrganizationName" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td><td class="graphMain bordered"><xsl:value-of select="is_att:DocRef" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></div></xsl:template>
-->
	<!-- Шаблон для типа is_att:DTSelectionOptionsType -->
	<xsl:template match="is_att:DocSelectionOptions">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Тип перемещения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:TypeMove"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Участник ВЭД</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:Member"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Контрагент участника ВЭД</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:Contractor"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Таможенная процедура (Первый подраздел гр.1 ДТ/ТД)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:CustomProc"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Вид используемого упрощения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:SimplificationType"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код ТНВЭД</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:Tnved"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Вид обеспечения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:CollateralType"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:DTDocumentInformationType -->
	<xsl:template match="is_att:DocumentInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="is_att:ND">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="is_att:RegistrationDate"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="is_att:IssueDate"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:NdLink"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:ExportGoodsInformationType -->
	<xsl:template match="is_att:ExportGoodsInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:BlockID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:GoodKind"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:DTList">
						<xsl:apply-templates select="is_att:DTList">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:ExporterRiskInformationType -->
	<xsl:template match="is_att:ExporterRiskInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:BlockID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsFakeExport='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:FakeExport">
						<xsl:apply-templates select="is_att:FakeExport">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон с дублирующимся match закомментирован -->
	<!--
<xsl:template match="is_att:ExporterRiskInformation">
<xsl:param name="wdth" select="0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><xsl:variable name="w" select="$wdth - 5" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"><table><tr><td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 09 - Сведения об индикаторах риска, установленных для экспортера</td><td class="value graphMain" style="width:50%"><xsl:value-of select="is_att:BlockID" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><xsl:if test="is_att:IsFakeExport" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Нет подтверждения фактического вывоза товара за пределы ЕАЭС (ложный экспорт)</td><td class="value graphMain" style="width:50%"><xsl:choose><xsl:when test="is_att:IsFakeExport='true'"><xsl:text>есть</xsl:text></xsl:when><xsl:otherwise><xsl:text>нет</xsl:text></xsl:otherwise></xsl:choose></td></tr></table></xsl:if><xsl:if test="is_att:FakeExport" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">Подтверждение фактического вывоза товара за пределы ЕАЭС (ложный экспорт)</div><div><xsl:apply-templates select="is_att:FakeExport"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if></div></xsl:template>
-->
	<!-- Шаблон для типа is_att:RisksMinimizeInformationType -->
	<xsl:template match="is_att:FakeExport">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 23 - Сведения о примененных мерах по минимизации рисков и их результатах)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:RiskMinMeasures">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Примененные меры по минимизации выявленных рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasures">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:RiskMinMeasuresResults">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результаты примененных мер по минимизации рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasuresResults">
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
	<!-- Шаблон для типа is_att:AdministrativeOffensesFileType -->
	<xsl:template match="is_att:File">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:AdministrativeOffensesKind"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:ProtocolNum"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:ProtocolDate"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:DefinitionNum"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:DefinitionDate"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:CustomsCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:Reason"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:ResolutionNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:ResolutionDate"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:PunishmentNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:PunishmentDate"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:PunishmentKind"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:EntryDate"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:PerformanceDate"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:TerminationReason"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:DispositionNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:DispositionDate"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:FileContentType -->
	<xsl:template match="is_att:FileContent">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="is_att:Subject">
				<div class="title marg-top">Сведения о субъекте - участнике ВЭД</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">ИНН субъекта - участника ВЭД</td>
							<td class="graphMain bordered">Блок сведений о субъекте - участнике ВЭД</td>
						</tr>
						<xsl:for-each select="is_att:Subject">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:RisksMinimizeInformationType -->
	<xsl:template match="is_att:ImportGoodsCostViolation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 23 - Сведения о примененных мерах по минимизации рисков и их результатах)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:RiskMinMeasures">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Примененные меры по минимизации выявленных рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasures">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:RiskMinMeasuresResults">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результаты примененных мер по минимизации рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasuresResults">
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
	<!-- Шаблон для типа is_att:ImportGoodsInformationType -->
	<xsl:template match="is_att:ImportGoodsCostViolationGoods">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 11 - Сведения о товарах, ввозимых участником ВЭД)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:GoodKind">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Фильтр отбора товаров: 0 - все; 1 - по договорам лизинга; 2 - временный ввоз; 3 - инвестиционный договор; 4 - беспошлинная торговля</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="is_att:GoodKind=0">
									<xsl:text>все</xsl:text>
								</xsl:when>
								<xsl:when test="is_att:GoodKind=1">
									<xsl:text>по договорам лизинга</xsl:text>
								</xsl:when>
								<xsl:when test="is_att:GoodKind=2">
									<xsl:text>временный ввоз</xsl:text>
								</xsl:when>
								<xsl:when test="is_att:GoodKind=3">
									<xsl:text>инвестиционный договор</xsl:text>
								</xsl:when>
								<xsl:when test="is_att:GoodKind=4">
									<xsl:text>беспошлинная торговля</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="is_att:GoodKind"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:ReplacedGoods">
				<div class="title marg-top">Перечень замененных товарных позиций</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Возможные значения: "новая"; "замененная"; "отсутствующая в текущем периоде товарная позиция"</td>
							<td class="graphMain bordered">Код ТНВЭД</td>
							<td class="graphMain bordered">Страна происхождения товара</td>
							<td class="graphMain bordered">Страна отправления товара</td>
						</tr>
						<xsl:for-each select="is_att:ReplacedGoods">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:ImportedGoods">
				<div class="title marg-top">Сведения о товарах, импортируемых субъектом</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Код ТНВЭД</td>
							<td class="graphMain bordered">Страна происхождения товара</td>
							<td class="graphMain bordered">Страна, откуда был ввезён товар</td>
							<td class="graphMain bordered">Товар, относящийся к группе риска занижения стоимости</td>
							<td class="graphMain bordered">Товар, запрещенный к ввозу</td>
							<td class="graphMain bordered">Товар ввезен временно, но не вывезен</td>
							<td class="graphMain bordered">Количество отказов в выпуске товаров</td>
							<td class="graphMain bordered">Таможенный орган, который произвел выпуск товара</td>
							<td class="graphMain bordered">Адрес места разгрузки товара</td>
						</tr>
						<xsl:for-each select="is_att:ImportedGoods">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:DTList">
				<div class="title marg-top">Список ДТ</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 24 - Перечень деклараций на товары)</td>
							<td class="graphMain bordered">Параметры отбора документов</td>
							<td class="graphMain bordered">Сведения о документе</td>
						</tr>
						<xsl:for-each select="is_att:DTList">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:ImportGoodsDetailType -->
	<xsl:template match="is_att:ImportGoodsDetail">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:Tnved"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:DTList">
						<xsl:apply-templates select="is_att:DTList">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:ImportGoodsInformationType -->
	<xsl:template match="is_att:ImportGoodsInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:BlockID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:GoodKind=0">
							<xsl:text>все</xsl:text>
						</xsl:when>
						<xsl:when test="is_att:GoodKind=1">
							<xsl:text>по договорам лизинга</xsl:text>
						</xsl:when>
						<xsl:when test="is_att:GoodKind=2">
							<xsl:text>временный ввоз</xsl:text>
						</xsl:when>
						<xsl:when test="is_att:GoodKind=3">
							<xsl:text>инвестиционный договор</xsl:text>
						</xsl:when>
						<xsl:when test="is_att:GoodKind=4">
							<xsl:text>беспошлинная торговля</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="is_att:GoodKind"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:ReplacedGoods">
						<xsl:apply-templates select="is_att:ReplacedGoods">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:ImportedGoods">
						<xsl:apply-templates select="is_att:ImportedGoods">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:DTList">
						<xsl:apply-templates select="is_att:DTList">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:ImportedGoodsType -->
	<xsl:template match="is_att:ImportedGoods">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:Tnved"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:OriginCountry"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:DepartureCountry"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsUnderstatingCost='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsProhibited='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsTempImportViolation='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:RefuseIssueNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:CustomsCodeIssue"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:AddressUnloading"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:ImporterRiskInformationType -->
	<xsl:template match="is_att:ImporterRiskInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:BlockID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsViolationTransit='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:ViolationTransit">
						<xsl:apply-templates select="is_att:ViolationTransit">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsCashPayments='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:CashPayments">
						<xsl:apply-templates select="is_att:CashPayments">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsOverstatingPrice='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsOverstatingLeasingPrice='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:OverstatingLeasingPrice">
						<xsl:apply-templates select="is_att:OverstatingLeasingPrice">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsInvestorViolation='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:InvestorViolation">
						<xsl:apply-templates select="is_att:InvestorViolation">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsTempImportViolation='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:TempImportViolation">
						<xsl:apply-templates select="is_att:TempImportViolation">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsUnderstatingCost='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:UnderstatingCost">
						<xsl:apply-templates select="is_att:UnderstatingCost">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:UnderstatingCostGoods">
						<xsl:apply-templates select="is_att:UnderstatingCostGoods">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsProhibitedGoodsImport='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:ProhibitedGoodsImport">
						<xsl:apply-templates select="is_att:ProhibitedGoodsImport">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:ProhibitedGoodsImportGoods">
						<xsl:apply-templates select="is_att:ProhibitedGoodsImportGoods">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsOffshoreSurplus='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:OffshoreSurplus">
						<xsl:apply-templates select="is_att:OffshoreSurplus">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:OffshoreSurplusContragents">
						<xsl:apply-templates select="is_att:OffshoreSurplusContragents">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsUnreliableOriginCountry='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:UnreliableOriginCountry">
						<xsl:apply-templates select="is_att:UnreliableOriginCountry">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:UnreliableOriginCountryGoods">
						<xsl:apply-templates select="is_att:UnreliableOriginCountryGoods">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:OriginCountryNotDepartCntrPreferences">
						<xsl:apply-templates select="is_att:OriginCountryNotDepartCntrPreferences">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:OriginCountryNotDepartCntr">
						<xsl:apply-templates select="is_att:OriginCountryNotDepartCntr">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsOriginCountryNotDepartCntr='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsResidCountryNotTradeCntr='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:ResidCountryNotTradeCntr">
						<xsl:apply-templates select="is_att:ResidCountryNotTradeCntr">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:ResidCountryNotTradeCntrGoods">
						<xsl:apply-templates select="is_att:ResidCountryNotTradeCntrGoods">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsPayReceiverCntrNotTradeCntr='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:PayReceiverCntrNotTradeCntr">
						<xsl:apply-templates select="is_att:PayReceiverCntrNotTradeCntr">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:PayReceiverCntrNotTradeCntrGoods">
						<xsl:apply-templates select="is_att:PayReceiverCntrNotTradeCntrGoods">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsImportGoodsCostViolation='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:ImportGoodsCostViolation">
						<xsl:apply-templates select="is_att:ImportGoodsCostViolation">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:ImportGoodsCostViolationGoods">
						<xsl:apply-templates select="is_att:ImportGoodsCostViolationGoods">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон с дублирующимся match закомментирован -->
	<!--
<xsl:template match="is_att:ImporterRiskInformation">
<xsl:param name="wdth" select="0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><xsl:variable name="w" select="$wdth - 5" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"><table><tr><td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 08 - Сведения об индикаторах риска, выявленных в отношении импортера</td><td class="value graphMain" style="width:50%"><xsl:value-of select="is_att:BlockID" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></table><xsl:if test="is_att:IsViolationTransit" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Нарушение срока таможенного транзита (за последние 5 лет)</td><td class="value graphMain" style="width:50%"><xsl:choose><xsl:when test="is_att:IsViolationTransit='true'"><xsl:text>есть</xsl:text></xsl:when><xsl:otherwise><xsl:text>нет</xsl:text></xsl:otherwise></xsl:choose></td></tr></table></xsl:if><xsl:if test="is_att:ViolationTransit" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">Нарушение срока таможенного транзита (за последние 5 лет)</div><div><xsl:apply-templates select="is_att:ViolationTransit"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if><xsl:if test="is_att:IsCashPayments" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Использование наличных расчётов</td><td class="value graphMain" style="width:50%"><xsl:choose><xsl:when test="is_att:IsCashPayments='true'"><xsl:text>есть</xsl:text></xsl:when><xsl:otherwise><xsl:text>нет</xsl:text></xsl:otherwise></xsl:choose></td></tr></table></xsl:if><xsl:if test="is_att:CashPayments" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">Использование наличных расчётов</div><div><xsl:apply-templates select="is_att:CashPayments"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if><xsl:if test="is_att:IsOverstatingPrice" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Завышение цены товаров, не облагаемых таможенными пошлинами (вывод капитала) (за последние 5 лет)</td><td class="value graphMain" style="width:50%"><xsl:choose><xsl:when test="is_att:IsOverstatingPrice='true'"><xsl:text>есть</xsl:text></xsl:when><xsl:otherwise><xsl:text>нет</xsl:text></xsl:otherwise></xsl:choose></td></tr></table></xsl:if><xsl:if test="is_att:IsOverstatingLeasingPrice" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Занижение стоимости товаров, ввозимых по договорам лизинга, компенсируемое через вывод средств из РФ (за последние 5 лет)</td><td class="value graphMain" style="width:50%"><xsl:choose><xsl:when test="is_att:IsOverstatingLeasingPrice='true'"><xsl:text>есть</xsl:text></xsl:when><xsl:otherwise><xsl:text>нет</xsl:text></xsl:otherwise></xsl:choose></td></tr></table></xsl:if><xsl:if test="is_att:OverstatingLeasingPrice" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">Занижение стоимости товаров, ввозимых по договорам лизинга, компенсируемое через вывод средств из РФ (за последние 5 лет)</div><div><xsl:apply-templates select="is_att:OverstatingLeasingPrice"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if><xsl:if test="is_att:IsInvestorViolation" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Ввоз товаров в РФ в качестве вклада в УК без уплаты таможенных платежей с последующим выходом инвестора из УК (за последние 5 лет)</td><td class="value graphMain" style="width:50%"><xsl:choose><xsl:when test="is_att:IsInvestorViolation='true'"><xsl:text>есть</xsl:text></xsl:when><xsl:otherwise><xsl:text>нет</xsl:text></xsl:otherwise></xsl:choose></td></tr></table></xsl:if><xsl:if test="is_att:InvestorViolation" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">Ввоз товаров в РФ в качестве вклада в УК без уплаты таможенных платежей с последующим выходом инвестора из УК (за последние 5 лет)</div><div><xsl:apply-templates select="is_att:InvestorViolation"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if><xsl:if test="is_att:IsTempImportViolation" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Срок временного ввоза превышает 2 года и обратного вывоза нет</td><td class="value graphMain" style="width:50%"><xsl:choose><xsl:when test="is_att:IsTempImportViolation='true'"><xsl:text>есть</xsl:text></xsl:when><xsl:otherwise><xsl:text>нет</xsl:text></xsl:otherwise></xsl:choose></td></tr></table></xsl:if><xsl:if test="is_att:TempImportViolation" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">Срок временного ввоза превышает 2 года и обратного вывоза нет</div><div><xsl:apply-templates select="is_att:TempImportViolation"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if><xsl:if test="is_att:IsUnderstatingCost" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Доля товаров, относящихся к группе риска занижения стоимости, ввезённых в течении 1 года, составляет более 20% по суммарной таможенной стоимости</td><td class="value graphMain" style="width:50%"><xsl:choose><xsl:when test="is_att:IsUnderstatingCost='true'"><xsl:text>есть</xsl:text></xsl:when><xsl:otherwise><xsl:text>нет</xsl:text></xsl:otherwise></xsl:choose></td></tr></table></xsl:if><xsl:if test="is_att:UnderstatingCost" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">Доля товаров, относящихся к группе риска занижения стоимости, ввезённых в течении 1 года, составляет более 20% по суммарной таможенной стоимости</div><div><xsl:apply-templates select="is_att:UnderstatingCost"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if><xsl:if test="is_att:UnderstatingCostGoods" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">Доля товаров, относящихся к группе риска занижения стоимости, ввезённых в течении 1 года, составляет более 20% по суммарной таможенной стоимости</div><div><xsl:apply-templates select="is_att:UnderstatingCostGoods"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if><xsl:if test="is_att:IsProhibitedGoodsImport" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Зафиксированы попытки ввоза в РФ товаров, запрещённых к ввозу (за последние 5 лет)</td><td class="value graphMain" style="width:50%"><xsl:choose><xsl:when test="is_att:IsProhibitedGoodsImport='true'"><xsl:text>есть</xsl:text></xsl:when><xsl:otherwise><xsl:text>нет</xsl:text></xsl:otherwise></xsl:choose></td></tr></table></xsl:if><xsl:if test="is_att:ProhibitedGoodsImport" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">Зафиксированы попытки ввоза в РФ товаров, запрещённых к ввозу (за последние 5 лет)</div><div><xsl:apply-templates select="is_att:ProhibitedGoodsImport"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if><xsl:if test="is_att:ProhibitedGoodsImportGoods" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">Зафиксированы попытки ввоза в РФ товаров, запрещённых к ввозу (за последние 5 лет)</div><div><xsl:apply-templates select="is_att:ProhibitedGoodsImportGoods"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if><xsl:if test="is_att:IsOffshoreSurplus" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Доля товаров, ввезённых в течение 1го года, по сделкам с контрагентами, зарегистрированными в офшоре, превышает 20% по суммарной таможенной стоимости</td><td class="value graphMain" style="width:50%"><xsl:choose><xsl:when test="is_att:IsOffshoreSurplus='true'"><xsl:text>есть</xsl:text></xsl:when><xsl:otherwise><xsl:text>нет</xsl:text></xsl:otherwise></xsl:choose></td></tr></table></xsl:if><xsl:if test="is_att:OffshoreSurplus" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">Доля товаров, ввезённых в течение 1го года, по сделкам с контрагентами, зарегистрированными в офшоре, превышает 20% по суммарной таможенной стоимости</div><div><xsl:apply-templates select="is_att:OffshoreSurplus"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if><xsl:if test="is_att:OffshoreSurplusContragents" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">Доля товаров, ввезённых в течение 1го года, по сделкам с контрагентами, зарегистрированными в офшоре, превышает 20% по суммарной таможенной стоимости</div><div><xsl:apply-templates select="is_att:OffshoreSurplusContragents"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if><xsl:if test="is_att:IsUnreliableOriginCountry" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">В течение года были зафиксированы случаи недостоверного декларирования страны происхождения товара</td><td class="value graphMain" style="width:50%"><xsl:choose><xsl:when test="is_att:IsUnreliableOriginCountry='true'"><xsl:text>есть</xsl:text></xsl:when><xsl:otherwise><xsl:text>нет</xsl:text></xsl:otherwise></xsl:choose></td></tr></table></xsl:if><xsl:if test="is_att:UnreliableOriginCountry" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">В течение года были зафиксированы случаи недостоверного декларирования страны происхождения товара</div><div><xsl:apply-templates select="is_att:UnreliableOriginCountry"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if><xsl:if test="is_att:UnreliableOriginCountryGoods" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">В течение года были зафиксированы случаи недостоверного декларирования страны происхождения товара</div><div><xsl:apply-templates select="is_att:UnreliableOriginCountryGoods"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if><xsl:if test="is_att:OriginCountryNotDepartCntrPreferences" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">В течение года были зафиксированы случаи, когда страна происхождения (с преференциальным режимом) не совпадает со страной отправления и отсутствует сертификат происхождения</div><div><xsl:apply-templates select="is_att:OriginCountryNotDepartCntrPreferences"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if><xsl:if test="is_att:OriginCountryNotDepartCntr" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">В течение года были зафиксированы случаи, когда страна происхождения (с преференциальным режимом) не совпадает со страной отправления и отсутствует сертификат происхождения</div><div><xsl:apply-templates select="is_att:OriginCountryNotDepartCntr"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if><xsl:if test="is_att:IsOriginCountryNotDepartCntr" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">В течение года были зафиксированы случаи, когда страна происхождения (с преференциальным режимом) не совпадает со страной отправления и отсутствует сертификат происхождения</td><td class="value graphMain" style="width:50%"><xsl:choose><xsl:when test="is_att:IsOriginCountryNotDepartCntr='true'"><xsl:text>есть</xsl:text></xsl:when><xsl:otherwise><xsl:text>нет</xsl:text></xsl:otherwise></xsl:choose></td></tr></table></xsl:if><xsl:if test="is_att:IsResidCountryNotTradeCntr" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Доля ввезённых товаров, для которых страна нахождения нерезидента по ПС ≠ торгующей стране по ДТ, превышает 20% по суммарной таможенной стоимости</td><td class="value graphMain" style="width:50%"><xsl:choose><xsl:when test="is_att:IsResidCountryNotTradeCntr='true'"><xsl:text>есть</xsl:text></xsl:when><xsl:otherwise><xsl:text>нет</xsl:text></xsl:otherwise></xsl:choose></td></tr></table></xsl:if><xsl:if test="is_att:ResidCountryNotTradeCntr" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">Доля ввезённых товаров, для которых страна нахождения нерезидента по ПС ≠ торгующей стране по ДТ, превышает 20% по суммарной таможенной стоимости</div><div><xsl:apply-templates select="is_att:ResidCountryNotTradeCntr"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if><xsl:if test="is_att:ResidCountryNotTradeCntrGoods" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">Доля ввезённых товаров, для которых страна нахождения нерезидента по ПС ≠ торгующей стране по ДТ, превышает 20% по суммарной таможенной стоимости</div><div><xsl:apply-templates select="is_att:ResidCountryNotTradeCntrGoods"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if><xsl:if test="is_att:IsPayReceiverCntrNotTradeCntr" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Доля ввезённых товаров, для которых страна получателя платежа по ПС ≠ торгующей стране по ДТ, превышает 20% по суммарной таможенной стоимости</td><td class="value graphMain" style="width:50%"><xsl:choose><xsl:when test="is_att:IsPayReceiverCntrNotTradeCntr='true'"><xsl:text>есть</xsl:text></xsl:when><xsl:otherwise><xsl:text>нет</xsl:text></xsl:otherwise></xsl:choose></td></tr></table></xsl:if><xsl:if test="is_att:PayReceiverCntrNotTradeCntr" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">Доля ввезённых товаров, для которых страна получателя платежа по ПС ≠ торгующей стране по ДТ, превышает 20% по суммарной таможенной стоимости</div><div><xsl:apply-templates select="is_att:PayReceiverCntrNotTradeCntr"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if><xsl:if test="is_att:PayReceiverCntrNotTradeCntrGoods" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">Доля ввезённых товаров, для которых страна получателя платежа по ПС ≠ торгующей стране по ДТ, превышает 20% по суммарной таможенной стоимости</div><div><xsl:apply-templates select="is_att:PayReceiverCntrNotTradeCntrGoods"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if><xsl:if test="is_att:IsImportGoodsCostViolation" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Доля ввезённых товаров, для которых, суммарная таможенная стоимость товара в ДТ больше суммы денежных средств в ПС, превышает 20% по суммарной таможенной стоимости</td><td class="value graphMain" style="width:50%"><xsl:choose><xsl:when test="is_att:IsImportGoodsCostViolation='true'"><xsl:text>есть</xsl:text></xsl:when><xsl:otherwise><xsl:text>нет</xsl:text></xsl:otherwise></xsl:choose></td></tr></table></xsl:if><xsl:if test="is_att:ImportGoodsCostViolation" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">Доля ввезённых товаров, для которых, суммарная таможенная стоимость товара в ДТ больше суммы денежных средств в ПС, превышает 20% по суммарной таможенной стоимости</div><div><xsl:apply-templates select="is_att:ImportGoodsCostViolation"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if><xsl:if test="is_att:ImportGoodsCostViolationGoods" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><div class="title marg-top">Доля ввезённых товаров, для которых, суммарная таможенная стоимость товара в ДТ больше суммы денежных средств в ПС, превышает 20% по суммарной таможенной стоимости</div><div><xsl:apply-templates select="is_att:ImportGoodsCostViolationGoods"><xsl:with-param name="wdth" select="$w" /></xsl:apply-templates></div></xsl:if></div></xsl:template>
-->
	<!-- Шаблон для типа is_att:InformationOnVehiclesOfInternationalTransportationType -->
	<xsl:template match="is_att:InformationOnVehiclesOfInternationalTransportation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="is_att:TsKind">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код вида транспортного средства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="is_att:TsKind"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:TsType">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код типа транспортного средства международной перевозки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="is_att:TsType"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:TsCountry">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Страна принадлежности транспортного средства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="is_att:TsCountry"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:IntellectualPropertyInformationType -->
	<xsl:template match="is_att:IntellectualPropertyInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:BlockID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="translate(is_att:Filter, '.', ',')"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:RegNum"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:OISName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:OISDetails"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:ProductClass"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:IsRightholder"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:RightholderInfo"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:RightholderTrustedPersons"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:Term"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:Letter"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:Comment"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:RisksMinimizeInformationType -->
	<xsl:template match="is_att:InvestorViolation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 23 - Сведения о примененных мерах по минимизации рисков и их результатах)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:RiskMinMeasures">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Примененные меры по минимизации выявленных рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasures">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:RiskMinMeasuresResults">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результаты примененных мер по минимизации рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasuresResults">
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
	<!-- Шаблон для типа is_att:ListOfInformationAboutAviationMeansOfInternationalTransportationType -->
	<xsl:template match="is_att:ListOfInformationAboutAviationMeansOfInternationalTransportation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор транспортного средства (Номер авиарейса)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:Identifier"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:ListOfInformationAboutAviationShipMeansOfInternationalTransportationType -->
	<xsl:template match="is_att:ListOfInformationAboutAviationShipMeansOfInternationalTransportation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор транспортного средства (Наименование судна)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:Identifier"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:ListOfInformationAboutRailwayMeansOfInternationalTransportationType -->
	<xsl:template match="is_att:ListOfInformationAboutRailwayMeansOfInternationalTransportation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор транспортного средства</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:Identifier"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:ListOfInformationAboutVehiclesOfInternationalTransportType -->
	<xsl:template match="is_att:ListOfInformationAboutVehiclesOfInternationalTransport">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код вида транспортного средства</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:Category"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование марки транспортного средства в соответствии с классификатором марок дорожных транспортных средств</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:Mark"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Модель</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:Model"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Год выпуска</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:Year"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Год выпуска</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:RegistrationNumber"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:MostImportantInformationType -->
	<xsl:template match="is_att:MostImportantInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:BlockID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:OperationKindsList"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:OfficialStatusList"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:MainGoodsList"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:MainContragentsList"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:SimplifyingIssueModeList"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:CountryList"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsOffshoreSurplus='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsViolationCurrencyLegislation='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:ViolationCurrencyLegislation">
						<xsl:apply-templates select="is_att:ViolationCurrencyLegislation">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="is_att:ND">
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
	<!-- Шаблон для типа is_att:OffensesType -->
	<xsl:template match="is_att:Offenses">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Количество административных нарушений, связанных с неисполнением таможенного законодательства</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:CountOfAdministrativeViolations"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:AdministrativeViolations">
				<div class="title marg-top">Административные нарушения, связанные с неисполнением таможенного законодательства</div>
				<div>
					<xsl:apply-templates select="is_att:AdministrativeViolations">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Количество уголовных нарушений, связанных с неисполнением таможенного законодательства</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:CountOfCriminalViolations"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Количество нарушений валютного законодательства за период. Количество административных правонарушений, связанных с нарушением участником ВЭД валютного законодательства</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:CountOfViolationsOfCurrencyLegislation"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:ViolationsOfCurrencyLegislation">
				<div class="title marg-top">Нарушения валютного законодательства за период. Административные правонарушения, связанные с нарушением участником ВЭД валютного законодательства</div>
				<div>
					<xsl:apply-templates select="is_att:ViolationsOfCurrencyLegislation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:RisksMinimizeInformationType -->
	<xsl:template match="is_att:OffshoreSurplus">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 23 - Сведения о примененных мерах по минимизации рисков и их результатах)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:RiskMinMeasures">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Примененные меры по минимизации выявленных рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasures">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:RiskMinMeasuresResults">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результаты примененных мер по минимизации рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasuresResults">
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
	<!-- Шаблон для типа is_att:ContragentsInformationType -->
	<xsl:template match="is_att:OffshoreSurplusContragents">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 12 - Сведения о контрагентах импортера)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:CashAmount">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Сумма наличных расчётов по внешнеторговым договорам</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="translate(is_att:CashAmount, '.', ',')"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:ContragentsDTDetail">
				<div class="title marg-top">Сведения о контрагентах импортера в базе данных ДТ</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Наименование контрагента</td>
							<td class="graphMain bordered">Список ДТ</td>
						</tr>
						<xsl:for-each select="is_att:ContragentsDTDetail">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:ContragentsPSDetail">
				<div class="title marg-top">Сведения о контрагентах импортера в базе данных ПС</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Идентификатор контрагента (субъекта)</td>
							<td class="graphMain bordered">Наименование контрагента</td>
							<td class="graphMain bordered">Зарегистрирован в офшоре</td>
							<td class="graphMain bordered">Страна, в которую перечислены денежные средства</td>
							<td class="graphMain bordered">Сумма денежных средств, перечисленная по паспортам сделок</td>
						</tr>
						<xsl:for-each select="is_att:ContragentsPSDetail">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:RisksMinimizeInformationType -->
	<xsl:template match="is_att:OriginCountryNotDepartCntr">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 23 - Сведения о примененных мерах по минимизации рисков и их результатах)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:RiskMinMeasures">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Примененные меры по минимизации выявленных рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasures">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:RiskMinMeasuresResults">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результаты примененных мер по минимизации рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasuresResults">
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
	<!-- Шаблон для типа is_att:PreferencesInformationType -->
	<xsl:template match="is_att:OriginCountryNotDepartCntrPreferences">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 19 - Сведения об использовании тарифных преференций)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:PreferenceKinds">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Виды используемых тарифных преференций</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="is_att:PreferenceKinds"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:PreferenceAmount">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Сумма неуплаченных таможенных платежей в результате использования тарифных преференций</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="translate(is_att:PreferenceAmount, '.', ',')"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<div class="title marg-top">Список документов, подтверждающих право использования тарифных преференций</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Номер блока (возможное значение: 26 - Документ, подтверждающий право использования тарифных преференций)</td>
						<td class="graphMain bordered">Номер документа</td>
						<td class="graphMain bordered">Дата документа</td>
						<td class="graphMain bordered">Вид документа</td>
						<td class="graphMain bordered">Наименование документа</td>
						<td class="graphMain bordered">Орган, выдавший документ</td>
						<td class="graphMain bordered">Ссылка на документ</td>
					</tr>
					<xsl:for-each select="is_att:DocInformation">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:RisksMinimizeInformationType -->
	<xsl:template match="is_att:OverstatingLeasingPrice">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 23 - Сведения о примененных мерах по минимизации рисков и их результатах)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:RiskMinMeasures">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Примененные меры по минимизации выявленных рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasures">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:RiskMinMeasuresResults">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результаты примененных мер по минимизации рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasuresResults">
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
	<!-- Шаблон для типа is_att:RisksMinimizeInformationType -->
	<xsl:template match="is_att:PayReceiverCntrNotTradeCntr">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 23 - Сведения о примененных мерах по минимизации рисков и их результатах)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:RiskMinMeasures">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Примененные меры по минимизации выявленных рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasures">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:RiskMinMeasuresResults">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результаты примененных мер по минимизации рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasuresResults">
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
	<!-- Шаблон для типа is_att:ImportGoodsInformationType -->
	<xsl:template match="is_att:PayReceiverCntrNotTradeCntrGoods">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 11 - Сведения о товарах, ввозимых участником ВЭД)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:GoodKind">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Фильтр отбора товаров: 0 - все; 1 - по договорам лизинга; 2 - временный ввоз; 3 - инвестиционный договор; 4 - беспошлинная торговля</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="is_att:GoodKind=0">
									<xsl:text>все</xsl:text>
								</xsl:when>
								<xsl:when test="is_att:GoodKind=1">
									<xsl:text>по договорам лизинга</xsl:text>
								</xsl:when>
								<xsl:when test="is_att:GoodKind=2">
									<xsl:text>временный ввоз</xsl:text>
								</xsl:when>
								<xsl:when test="is_att:GoodKind=3">
									<xsl:text>инвестиционный договор</xsl:text>
								</xsl:when>
								<xsl:when test="is_att:GoodKind=4">
									<xsl:text>беспошлинная торговля</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="is_att:GoodKind"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:ReplacedGoods">
				<div class="title marg-top">Перечень замененных товарных позиций</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Возможные значения: "новая"; "замененная"; "отсутствующая в текущем периоде товарная позиция"</td>
							<td class="graphMain bordered">Код ТНВЭД</td>
							<td class="graphMain bordered">Страна происхождения товара</td>
							<td class="graphMain bordered">Страна отправления товара</td>
						</tr>
						<xsl:for-each select="is_att:ReplacedGoods">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:ImportedGoods">
				<div class="title marg-top">Сведения о товарах, импортируемых субъектом</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Код ТНВЭД</td>
							<td class="graphMain bordered">Страна происхождения товара</td>
							<td class="graphMain bordered">Страна, откуда был ввезён товар</td>
							<td class="graphMain bordered">Товар, относящийся к группе риска занижения стоимости</td>
							<td class="graphMain bordered">Товар, запрещенный к ввозу</td>
							<td class="graphMain bordered">Товар ввезен временно, но не вывезен</td>
							<td class="graphMain bordered">Количество отказов в выпуске товаров</td>
							<td class="graphMain bordered">Таможенный орган, который произвел выпуск товара</td>
							<td class="graphMain bordered">Адрес места разгрузки товара</td>
						</tr>
						<xsl:for-each select="is_att:ImportedGoods">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:DTList">
				<div class="title marg-top">Список ДТ</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 24 - Перечень деклараций на товары)</td>
							<td class="graphMain bordered">Параметры отбора документов</td>
							<td class="graphMain bordered">Сведения о документе</td>
						</tr>
						<xsl:for-each select="is_att:DTList">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:PaymentsType -->
	<xsl:template match="is_att:Payments">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Вид платежа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:PaymentKindList"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Уплачено декларантом</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:PAYAMOUNT"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:PaymentsCalculationType -->
	<xsl:template match="is_att:PaymentsCalculation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Вид платежа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:PaymentKindList"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сумма начисленных таможенных платежей по ДТ в разрезе декларантов</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="translate(is_att:ChargedPayments, '.', ',')"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:DTList">
				<div class="title marg-top">Перечень ДТ по товарам, ввезённым с упрощением по каждому сочетанию вида используемого упрощения и таможенной процедуры</div>
				<div>
					<xsl:apply-templates select="is_att:DTList">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:PreferencesInformationType -->
	<xsl:template match="is_att:PreferencesInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:BlockID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:PreferenceKinds"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="translate(is_att:PreferenceAmount, '.', ',')"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="is_att:DocInformation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:RisksMinimizeInformationType -->
	<xsl:template match="is_att:ProhibitedGoodsImport">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 23 - Сведения о примененных мерах по минимизации рисков и их результатах)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:RiskMinMeasures">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Примененные меры по минимизации выявленных рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasures">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:RiskMinMeasuresResults">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результаты примененных мер по минимизации рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasuresResults">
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
	<!-- Шаблон для типа is_att:ImportGoodsInformationType -->
	<xsl:template match="is_att:ProhibitedGoodsImportGoods">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 11 - Сведения о товарах, ввозимых участником ВЭД)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:GoodKind">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Фильтр отбора товаров: 0 - все; 1 - по договорам лизинга; 2 - временный ввоз; 3 - инвестиционный договор; 4 - беспошлинная торговля</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="is_att:GoodKind=0">
									<xsl:text>все</xsl:text>
								</xsl:when>
								<xsl:when test="is_att:GoodKind=1">
									<xsl:text>по договорам лизинга</xsl:text>
								</xsl:when>
								<xsl:when test="is_att:GoodKind=2">
									<xsl:text>временный ввоз</xsl:text>
								</xsl:when>
								<xsl:when test="is_att:GoodKind=3">
									<xsl:text>инвестиционный договор</xsl:text>
								</xsl:when>
								<xsl:when test="is_att:GoodKind=4">
									<xsl:text>беспошлинная торговля</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="is_att:GoodKind"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:ReplacedGoods">
				<div class="title marg-top">Перечень замененных товарных позиций</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Возможные значения: "новая"; "замененная"; "отсутствующая в текущем периоде товарная позиция"</td>
							<td class="graphMain bordered">Код ТНВЭД</td>
							<td class="graphMain bordered">Страна происхождения товара</td>
							<td class="graphMain bordered">Страна отправления товара</td>
						</tr>
						<xsl:for-each select="is_att:ReplacedGoods">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:ImportedGoods">
				<div class="title marg-top">Сведения о товарах, импортируемых субъектом</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Код ТНВЭД</td>
							<td class="graphMain bordered">Страна происхождения товара</td>
							<td class="graphMain bordered">Страна, откуда был ввезён товар</td>
							<td class="graphMain bordered">Товар, относящийся к группе риска занижения стоимости</td>
							<td class="graphMain bordered">Товар, запрещенный к ввозу</td>
							<td class="graphMain bordered">Товар ввезен временно, но не вывезен</td>
							<td class="graphMain bordered">Количество отказов в выпуске товаров</td>
							<td class="graphMain bordered">Таможенный орган, который произвел выпуск товара</td>
							<td class="graphMain bordered">Адрес места разгрузки товара</td>
						</tr>
						<xsl:for-each select="is_att:ImportedGoods">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:DTList">
				<div class="title marg-top">Список ДТ</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 24 - Перечень деклараций на товары)</td>
							<td class="graphMain bordered">Параметры отбора документов</td>
							<td class="graphMain bordered">Сведения о документе</td>
						</tr>
						<xsl:for-each select="is_att:DTList">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:VehiclesOfInternationalTransportationInformationType -->
	<xsl:template match="is_att:RailTransfer">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 16 - Сведения об автотранспортных средствах международной перевозки)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:InformationOnVehiclesOfInternationalTransportation">
				<div class="title marg-top">Сведения об автотранспортных средствах международной перевозки</div>
				<div>
					<xsl:apply-templates select="is_att:InformationOnVehiclesOfInternationalTransportation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="is_att:ListOfInformationAboutVehiclesOfInternationalTransport">
				<div class="title marg-top">Перечень сведений об автотранспортных средствах международной перевозки (несколько записей)</div>
				<div>
					<xsl:apply-templates select="is_att:ListOfInformationAboutVehiclesOfInternationalTransport">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="is_att:ListOfInformationAboutRailwayMeansOfInternationalTransportation">
				<div class="title marg-top">Перечень сведений о ж/д средствах международной перевозки (несколько записей)</div>
				<div>
					<xsl:apply-templates select="is_att:ListOfInformationAboutRailwayMeansOfInternationalTransportation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="is_att:ListOfInformationAboutAviationMeansOfInternationalTransportation">
				<div class="title marg-top">Перечень сведений об авиационных средствах международной перевозки (несколько записей)</div>
				<div>
					<xsl:apply-templates select="is_att:ListOfInformationAboutAviationMeansOfInternationalTransportation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="is_att:ListOfInformationAboutAviationShipMeansOfInternationalTransportation">
				<div class="title marg-top">Перечень сведений об авиационных средствах международной перевозки (несколько записей)</div>
				<div>
					<xsl:apply-templates select="is_att:ListOfInformationAboutAviationShipMeansOfInternationalTransportation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<div class="title marg-top">Свидетельства о допущении транспортных средств международной перевозки к перевозке товаров под таможенными пломбами и печатями, если они имеются (несколько записей)</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Номер блока (возможное значение: 25 - Разрешительный документ о допущении транспортных средств международной перевозки к перевозке товаров под таможенными пломбами и печатями)</td>
						<td class="graphMain bordered">Номер документа</td>
						<td class="graphMain bordered">Дата документа</td>
						<td class="graphMain bordered">Вида документа</td>
						<td class="graphMain bordered">Наименование документа</td>
						<td class="graphMain bordered">Орган, выдавший документ</td>
						<td class="graphMain bordered">Ссылка на документ</td>
					</tr>
					<xsl:for-each select="is_att:DocInformation">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:RegistrationInformationType -->
	<xsl:template match="is_att:RegistrationInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:BlockID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="is_att:UEO">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="is_att:CustomsRepresentative">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="is_att:CustomsCarrier">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:ReplacedGoodsType -->
	<xsl:template match="is_att:ReplacedGoods">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:ReplacedKind"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:Tnved"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:OriginCountry"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:DispatchCountry"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:RisksMinimizeInformationType -->
	<xsl:template match="is_att:ResidCountryNotTradeCntr">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 23 - Сведения о примененных мерах по минимизации рисков и их результатах)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:RiskMinMeasures">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Примененные меры по минимизации выявленных рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasures">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:RiskMinMeasuresResults">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результаты примененных мер по минимизации рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasuresResults">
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
	<!-- Шаблон для типа is_att:ImportGoodsInformationType -->
	<xsl:template match="is_att:ResidCountryNotTradeCntrGoods">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 11 - Сведения о товарах, ввозимых участником ВЭД)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:GoodKind">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Фильтр отбора товаров: 0 - все; 1 - по договорам лизинга; 2 - временный ввоз; 3 - инвестиционный договор; 4 - беспошлинная торговля</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="is_att:GoodKind=0">
									<xsl:text>все</xsl:text>
								</xsl:when>
								<xsl:when test="is_att:GoodKind=1">
									<xsl:text>по договорам лизинга</xsl:text>
								</xsl:when>
								<xsl:when test="is_att:GoodKind=2">
									<xsl:text>временный ввоз</xsl:text>
								</xsl:when>
								<xsl:when test="is_att:GoodKind=3">
									<xsl:text>инвестиционный договор</xsl:text>
								</xsl:when>
								<xsl:when test="is_att:GoodKind=4">
									<xsl:text>беспошлинная торговля</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="is_att:GoodKind"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:ReplacedGoods">
				<div class="title marg-top">Перечень замененных товарных позиций</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Возможные значения: "новая"; "замененная"; "отсутствующая в текущем периоде товарная позиция"</td>
							<td class="graphMain bordered">Код ТНВЭД</td>
							<td class="graphMain bordered">Страна происхождения товара</td>
							<td class="graphMain bordered">Страна отправления товара</td>
						</tr>
						<xsl:for-each select="is_att:ReplacedGoods">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:ImportedGoods">
				<div class="title marg-top">Сведения о товарах, импортируемых субъектом</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Код ТНВЭД</td>
							<td class="graphMain bordered">Страна происхождения товара</td>
							<td class="graphMain bordered">Страна, откуда был ввезён товар</td>
							<td class="graphMain bordered">Товар, относящийся к группе риска занижения стоимости</td>
							<td class="graphMain bordered">Товар, запрещенный к ввозу</td>
							<td class="graphMain bordered">Товар ввезен временно, но не вывезен</td>
							<td class="graphMain bordered">Количество отказов в выпуске товаров</td>
							<td class="graphMain bordered">Таможенный орган, который произвел выпуск товара</td>
							<td class="graphMain bordered">Адрес места разгрузки товара</td>
						</tr>
						<xsl:for-each select="is_att:ImportedGoods">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:DTList">
				<div class="title marg-top">Список ДТ</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 24 - Перечень деклараций на товары)</td>
							<td class="graphMain bordered">Параметры отбора документов</td>
							<td class="graphMain bordered">Сведения о документе</td>
						</tr>
						<xsl:for-each select="is_att:DTList">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:RisksMinimizeInformationType -->
	<xsl:template match="is_att:RisksMinimizeInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:BlockID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="is_att:RiskMinMeasures">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="is_att:RiskMinMeasuresResults">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:SecurityType -->
	<xsl:template match="is_att:Security">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="is_att:IsSecurityOfCustomPayments">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Использует обеспечение уплаты таможенных платежей</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="is_att:IsSecurityOfCustomPayments='true'">
									<xsl:text>есть</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:text>нет</xsl:text>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:SecurityOfCustomPayments">
				<div class="title marg-top">Обеспечение уплаты таможенных платежей</div>
				<div>
					<xsl:apply-templates select="is_att:SecurityOfCustomPayments">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:SecurityKindsType -->
	<xsl:template match="is_att:SecurityKinds">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="is_att:SecurityKind">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вид используемого обеспечения</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:SecurityKind">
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
	<!-- Шаблон для типа is_att:CustomDutiesInformationType -->
	<xsl:template match="is_att:SecurityOfCustomPayments">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 13 - Сведения об использовании упрощений таможенных процедур при ввозе товара)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:CustomDutiesDetail">
				<div class="title marg-top">Перечень сведений об обеспечении уплаты таможенных платежей</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Способ обеспечения уплаты таможенных пошлин, налогов</td>
							<td class="graphMain bordered">Размер обеспечения</td>
							<td class="graphMain bordered">Реквизиты обеспечения</td>
						</tr>
						<xsl:for-each select="is_att:CustomDutiesDetail">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:ImportGoodsDetail">
				<div class="title marg-top">Сведения об импортированных товарах, выпущенных до подачи декларации на товары за период</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Код ТНВЭД</td>
							<td class="graphMain bordered">Список ДТ</td>
						</tr>
						<xsl:for-each select="is_att:ImportGoodsDetail">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:SimplifyingCustomsProcedureInformationType -->
	<xsl:template match="is_att:Simplifying">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 15 - Сведения об использовании упрощений таможенных процедур при ввозе товара)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:SimplifyingKind">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вид используемого упрощения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="is_att:SimplifyingKind"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:CustomsProcedure">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Таможенная процедура, в соответствии с которой был ввезён товар с применением упрощения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="is_att:CustomsProcedure"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:DTList">
				<div class="title marg-top">Перечень ДТ по товарам, ввезённым с упрощением по каждому сочетанию вида используемого упрощения и таможенной процедуры</div>
				<div>
					<xsl:apply-templates select="is_att:DTList">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:SimplifyingCustomsProcedureInformationType -->
	<xsl:template match="is_att:SimplifyingCustomsProcedureInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:BlockID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:SimplifyingKind"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:CustomsProcedure"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:DTList">
						<xsl:apply-templates select="is_att:DTList">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:SubjectType -->
	<xsl:template match="is_att:Subject">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:SubjectINN"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="is_att:Blocks">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:SubjectControlInformationType -->
	<xsl:template match="is_att:SubjectControlInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:BlockID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:DecisionNum"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:DecisionDate"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:ActDate"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:ControlBDate"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:ControlEDate"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:ControlForm"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:CheckResults"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:Identifier"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:DtNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:DtPosNumber"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:SubjectInformationType -->
	<xsl:template match="is_att:SubjectInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:BlockID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:Identifier"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsRussianJurisdiction='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsJuridicalPerson='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:INN"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:KPP"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:OGRN"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:ImporterRiskInformation">
						<xsl:apply-templates select="is_att:ImporterRiskInformation">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:ExporterRiskInformation">
						<xsl:apply-templates select="is_att:ExporterRiskInformation">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:UEO">
						<xsl:apply-templates select="is_att:UEO">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:CustomsRepresentative">
						<xsl:apply-templates select="is_att:CustomsRepresentative">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:CustomsCarrier">
						<xsl:apply-templates select="is_att:CustomsCarrier">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:Simplifying">
						<xsl:apply-templates select="is_att:Simplifying">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:RisksMinimizeInformationType -->
	<xsl:template match="is_att:TempImportViolation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 23 - Сведения о примененных мерах по минимизации рисков и их результатах)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:RiskMinMeasures">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Примененные меры по минимизации выявленных рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasures">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:RiskMinMeasuresResults">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результаты примененных мер по минимизации рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasuresResults">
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
	<!-- Шаблон для типа is_att:TransferInformationType -->
	<xsl:template match="is_att:TransferInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:BlockID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsAutoTransfer='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:AutoTransfer">
						<xsl:apply-templates select="is_att:AutoTransfer">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsAirTransfer='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:AirTransfer">
						<xsl:apply-templates select="is_att:AirTransfer">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsWaterTransfer='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:WaterTransfer">
						<xsl:apply-templates select="is_att:WaterTransfer">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="is_att:IsRailTransfer='true'">
							<xsl:text>есть</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:text>нет</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="is_att:RailTransfer">
						<xsl:apply-templates select="is_att:RailTransfer">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:RegistrationInformationType -->
	<xsl:template match="is_att:UEO">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 07 - Сведения о регистрации субъекта в официальных реестрах ФТС)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:UEO">
				<div class="title marg-top">Подтверждение фактического вывоза товара за пределы ЕАЭС (ложный экспорт)</div>
				<div>
					<xsl:apply-templates select="is_att:UEO">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="is_att:CustomsRepresentative">
				<div class="title marg-top">Сведения о включении субъекта в реестр таможенных представителей</div>
				<div>
					<xsl:apply-templates select="is_att:CustomsRepresentative">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="is_att:CustomsCarrier">
				<div class="title marg-top">Сведения о включении субъекта в реестр таможенных перевозчиков</div>
				<div>
					<xsl:apply-templates select="is_att:CustomsCarrier">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон с дублирующимся match закомментирован -->
	<!--
<xsl:template match="is_att:UEO">
<xsl:param name="wdth" select="0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><xsl:variable name="w" select="$wdth - 5" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"><xsl:if test="is_att:DateInclude" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Дата включения в реестр</td><td class="value graphMain" style="width:50%"><xsl:call-template name="russian_date"><xsl:with-param name="dateIn" select="is_att:DateInclude" /></xsl:call-template></td></tr></table></xsl:if><xsl:if test="is_att:CustomsCodeVED" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Таможенный орган, в регионе которого осуществляется ВЭД</td><td class="value graphMain" style="width:50%"><xsl:value-of select="is_att:CustomsCodeVED" /></td></tr></table></xsl:if><xsl:if test="is_att:SpecialSimplifyingList" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Специальные упрощения</td><td class="value graphMain" style="width:50%"><xsl:value-of select="is_att:SpecialSimplifyingList" /></td></tr></table></xsl:if><xsl:if test="is_att:GoodsList" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Перечень товарных позиций, в отношении которых используются специальные упрощения. Перечень 10-значных кодов ТНВЭД</td><td class="value graphMain" style="width:50%"><xsl:value-of select="is_att:GoodsList" /></td></tr></table></xsl:if></div></xsl:template>
-->
	<!-- Шаблон для типа is_att:RisksMinimizeInformationType -->
	<xsl:template match="is_att:UnderstatingCost">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 23 - Сведения о примененных мерах по минимизации рисков и их результатах)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:RiskMinMeasures">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Примененные меры по минимизации выявленных рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasures">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:RiskMinMeasuresResults">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результаты примененных мер по минимизации рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasuresResults">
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
	<!-- Шаблон для типа is_att:ImportGoodsInformationType -->
	<xsl:template match="is_att:UnderstatingCostGoods">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 11 - Сведения о товарах, ввозимых участником ВЭД)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:GoodKind">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Фильтр отбора товаров: 0 - все; 1 - по договорам лизинга; 2 - временный ввоз; 3 - инвестиционный договор; 4 - беспошлинная торговля</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="is_att:GoodKind=0">
									<xsl:text>все</xsl:text>
								</xsl:when>
								<xsl:when test="is_att:GoodKind=1">
									<xsl:text>по договорам лизинга</xsl:text>
								</xsl:when>
								<xsl:when test="is_att:GoodKind=2">
									<xsl:text>временный ввоз</xsl:text>
								</xsl:when>
								<xsl:when test="is_att:GoodKind=3">
									<xsl:text>инвестиционный договор</xsl:text>
								</xsl:when>
								<xsl:when test="is_att:GoodKind=4">
									<xsl:text>беспошлинная торговля</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="is_att:GoodKind"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:ReplacedGoods">
				<div class="title marg-top">Перечень замененных товарных позиций</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Возможные значения: "новая"; "замененная"; "отсутствующая в текущем периоде товарная позиция"</td>
							<td class="graphMain bordered">Код ТНВЭД</td>
							<td class="graphMain bordered">Страна происхождения товара</td>
							<td class="graphMain bordered">Страна отправления товара</td>
						</tr>
						<xsl:for-each select="is_att:ReplacedGoods">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:ImportedGoods">
				<div class="title marg-top">Сведения о товарах, импортируемых субъектом</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Код ТНВЭД</td>
							<td class="graphMain bordered">Страна происхождения товара</td>
							<td class="graphMain bordered">Страна, откуда был ввезён товар</td>
							<td class="graphMain bordered">Товар, относящийся к группе риска занижения стоимости</td>
							<td class="graphMain bordered">Товар, запрещенный к ввозу</td>
							<td class="graphMain bordered">Товар ввезен временно, но не вывезен</td>
							<td class="graphMain bordered">Количество отказов в выпуске товаров</td>
							<td class="graphMain bordered">Таможенный орган, который произвел выпуск товара</td>
							<td class="graphMain bordered">Адрес места разгрузки товара</td>
						</tr>
						<xsl:for-each select="is_att:ImportedGoods">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:DTList">
				<div class="title marg-top">Список ДТ</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 24 - Перечень деклараций на товары)</td>
							<td class="graphMain bordered">Параметры отбора документов</td>
							<td class="graphMain bordered">Сведения о документе</td>
						</tr>
						<xsl:for-each select="is_att:DTList">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:RisksMinimizeInformationType -->
	<xsl:template match="is_att:UnreliableOriginCountry">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 23 - Сведения о примененных мерах по минимизации рисков и их результатах)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:RiskMinMeasures">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Примененные меры по минимизации выявленных рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasures">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:RiskMinMeasuresResults">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результаты примененных мер по минимизации рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasuresResults">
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
	<!-- Шаблон для типа is_att:ImportGoodsInformationType -->
	<xsl:template match="is_att:UnreliableOriginCountryGoods">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 11 - Сведения о товарах, ввозимых участником ВЭД)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:GoodKind">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Фильтр отбора товаров: 0 - все; 1 - по договорам лизинга; 2 - временный ввоз; 3 - инвестиционный договор; 4 - беспошлинная торговля</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="is_att:GoodKind=0">
									<xsl:text>все</xsl:text>
								</xsl:when>
								<xsl:when test="is_att:GoodKind=1">
									<xsl:text>по договорам лизинга</xsl:text>
								</xsl:when>
								<xsl:when test="is_att:GoodKind=2">
									<xsl:text>временный ввоз</xsl:text>
								</xsl:when>
								<xsl:when test="is_att:GoodKind=3">
									<xsl:text>инвестиционный договор</xsl:text>
								</xsl:when>
								<xsl:when test="is_att:GoodKind=4">
									<xsl:text>беспошлинная торговля</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="is_att:GoodKind"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:ReplacedGoods">
				<div class="title marg-top">Перечень замененных товарных позиций</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Возможные значения: "новая"; "замененная"; "отсутствующая в текущем периоде товарная позиция"</td>
							<td class="graphMain bordered">Код ТНВЭД</td>
							<td class="graphMain bordered">Страна происхождения товара</td>
							<td class="graphMain bordered">Страна отправления товара</td>
						</tr>
						<xsl:for-each select="is_att:ReplacedGoods">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:ImportedGoods">
				<div class="title marg-top">Сведения о товарах, импортируемых субъектом</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Код ТНВЭД</td>
							<td class="graphMain bordered">Страна происхождения товара</td>
							<td class="graphMain bordered">Страна, откуда был ввезён товар</td>
							<td class="graphMain bordered">Товар, относящийся к группе риска занижения стоимости</td>
							<td class="graphMain bordered">Товар, запрещенный к ввозу</td>
							<td class="graphMain bordered">Товар ввезен временно, но не вывезен</td>
							<td class="graphMain bordered">Количество отказов в выпуске товаров</td>
							<td class="graphMain bordered">Таможенный орган, который произвел выпуск товара</td>
							<td class="graphMain bordered">Адрес места разгрузки товара</td>
						</tr>
						<xsl:for-each select="is_att:ImportedGoods">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="is_att:DTList">
				<div class="title marg-top">Список ДТ</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер блока (возможное значение: 24 - Перечень деклараций на товары)</td>
							<td class="graphMain bordered">Параметры отбора документов</td>
							<td class="graphMain bordered">Сведения о документе</td>
						</tr>
						<xsl:for-each select="is_att:DTList">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:VehiclesOfInternationalTransportationInformationType -->
	<xsl:template match="is_att:VehiclesOfInternationalTransportationInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="is_att:BlockID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="is_att:InformationOnVehiclesOfInternationalTransportation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="is_att:ListOfInformationAboutVehiclesOfInternationalTransport">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="is_att:ListOfInformationAboutRailwayMeansOfInternationalTransportation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="is_att:ListOfInformationAboutAviationMeansOfInternationalTransportation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="is_att:ListOfInformationAboutAviationShipMeansOfInternationalTransportation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="is_att:DocInformation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:AdministrativeOffensesInformationType -->
	<xsl:template match="is_att:ViolationCurrencyLegislation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 21 - Сведения об административных правонарушениях субъекта)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<div class="title marg-top">Дело об административных правонарушениях, возбуждённых таможенными органами по фактам нарушений валютного законодательства РФ и актов органов валютного регулирования</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Вид административного правонарушения</td>
						<td class="graphMain bordered">Номер протокола об административном правонарушении</td>
						<td class="graphMain bordered">Дата протокола об административном правонарушении</td>
						<td class="graphMain bordered">Номер определения о возбуждении дела об административном правонарушении и проведении административного расследования</td>
						<td class="graphMain bordered">Дата определения о возбуждении дела об административном правонарушении и проведении административного расследования</td>
						<td class="graphMain bordered">Код таможенного органа</td>
						<td class="graphMain bordered">Основание составления протокола об административном правонарушении</td>
						<td class="graphMain bordered">Номер постановления о прекращении производства по делу об административном правонарушении</td>
						<td class="graphMain bordered">Дата постановления о прекращении производства по делу об административном правонарушении</td>
						<td class="graphMain bordered">Номер постановления о назначении административного наказания по делу об административном правонарушении</td>
						<td class="graphMain bordered">Дата постановления о назначении административного наказания по делу об административном правонарушении</td>
						<td class="graphMain bordered">Вид назначенного наказания</td>
						<td class="graphMain bordered">Дата вступления решения по делу об административном правонарушении в законную силу</td>
						<td class="graphMain bordered">Дата исполнения решения по делу об административном правонарушении</td>
						<td class="graphMain bordered">Основание прекращения производства по делу</td>
						<td class="graphMain bordered">Номер представления об устранении причин и условий, способствовавших совершению административного правонарушения</td>
						<td class="graphMain bordered">Дата представления об устранении причин и условий, способствовавших совершению административного правонарушения</td>
					</tr>
					<xsl:for-each select="is_att:File">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:RisksMinimizeInformationType -->
	<xsl:template match="is_att:ViolationTransit">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 23 - Сведения о примененных мерах по минимизации рисков и их результатах)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:RiskMinMeasures">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Примененные меры по минимизации выявленных рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasures">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="is_att:RiskMinMeasuresResults">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результаты примененных мер по минимизации рисков</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="is_att:RiskMinMeasuresResults">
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
	<!-- Шаблон для типа is_att:AdministrativeOffensesInformationType -->
	<xsl:template match="is_att:ViolationsOfCurrencyLegislation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 21 - Сведения об административных правонарушениях субъекта)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<div class="title marg-top">Дело об административных правонарушениях, возбуждённых таможенными органами по фактам нарушений валютного законодательства РФ и актов органов валютного регулирования</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Вид административного правонарушения</td>
						<td class="graphMain bordered">Номер протокола об административном правонарушении</td>
						<td class="graphMain bordered">Дата протокола об административном правонарушении</td>
						<td class="graphMain bordered">Номер определения о возбуждении дела об административном правонарушении и проведении административного расследования</td>
						<td class="graphMain bordered">Дата определения о возбуждении дела об административном правонарушении и проведении административного расследования</td>
						<td class="graphMain bordered">Код таможенного органа</td>
						<td class="graphMain bordered">Основание составления протокола об административном правонарушении</td>
						<td class="graphMain bordered">Номер постановления о прекращении производства по делу об административном правонарушении</td>
						<td class="graphMain bordered">Дата постановления о прекращении производства по делу об административном правонарушении</td>
						<td class="graphMain bordered">Номер постановления о назначении административного наказания по делу об административном правонарушении</td>
						<td class="graphMain bordered">Дата постановления о назначении административного наказания по делу об административном правонарушении</td>
						<td class="graphMain bordered">Вид назначенного наказания</td>
						<td class="graphMain bordered">Дата вступления решения по делу об административном правонарушении в законную силу</td>
						<td class="graphMain bordered">Дата исполнения решения по делу об административном правонарушении</td>
						<td class="graphMain bordered">Основание прекращения производства по делу</td>
						<td class="graphMain bordered">Номер представления об устранении причин и условий, способствовавших совершению административного правонарушения</td>
						<td class="graphMain bordered">Дата представления об устранении причин и условий, способствовавших совершению административного правонарушения</td>
					</tr>
					<xsl:for-each select="is_att:File">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа is_att:VehiclesOfInternationalTransportationInformationType -->
	<xsl:template match="is_att:WaterTransfer">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер блока (возможное значение: 16 - Сведения об автотранспортных средствах международной перевозки)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="is_att:BlockID"/>
					</td>
				</tr>
			</table>
			<xsl:if test="is_att:InformationOnVehiclesOfInternationalTransportation">
				<div class="title marg-top">Сведения об автотранспортных средствах международной перевозки</div>
				<div>
					<xsl:apply-templates select="is_att:InformationOnVehiclesOfInternationalTransportation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="is_att:ListOfInformationAboutVehiclesOfInternationalTransport">
				<div class="title marg-top">Перечень сведений об автотранспортных средствах международной перевозки (несколько записей)</div>
				<div>
					<xsl:apply-templates select="is_att:ListOfInformationAboutVehiclesOfInternationalTransport">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="is_att:ListOfInformationAboutRailwayMeansOfInternationalTransportation">
				<div class="title marg-top">Перечень сведений о ж/д средствах международной перевозки (несколько записей)</div>
				<div>
					<xsl:apply-templates select="is_att:ListOfInformationAboutRailwayMeansOfInternationalTransportation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="is_att:ListOfInformationAboutAviationMeansOfInternationalTransportation">
				<div class="title marg-top">Перечень сведений об авиационных средствах международной перевозки (несколько записей)</div>
				<div>
					<xsl:apply-templates select="is_att:ListOfInformationAboutAviationMeansOfInternationalTransportation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="is_att:ListOfInformationAboutAviationShipMeansOfInternationalTransportation">
				<div class="title marg-top">Перечень сведений об авиационных средствах международной перевозки (несколько записей)</div>
				<div>
					<xsl:apply-templates select="is_att:ListOfInformationAboutAviationShipMeansOfInternationalTransportation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<div class="title marg-top">Свидетельства о допущении транспортных средств международной перевозки к перевозке товаров под таможенными пломбами и печатями, если они имеются (несколько записей)</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Номер блока (возможное значение: 25 - Разрешительный документ о допущении транспортных средств международной перевозки к перевозке товаров под таможенными пломбами и печатями)</td>
						<td class="graphMain bordered">Номер документа</td>
						<td class="graphMain bordered">Дата документа</td>
						<td class="graphMain bordered">Вида документа</td>
						<td class="graphMain bordered">Наименование документа</td>
						<td class="graphMain bordered">Орган, выдавший документ</td>
						<td class="graphMain bordered">Ссылка на документ</td>
					</tr>
					<xsl:for-each select="is_att:DocInformation">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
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
