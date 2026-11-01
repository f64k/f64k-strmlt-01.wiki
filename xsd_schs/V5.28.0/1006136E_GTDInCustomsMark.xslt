<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.27.0" xmlns:catESAD_ru="urn:customs.ru:RUCommonAggregateTypes:5.27.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:gicm="urn:customs.ru:Information:CustomsDocuments:GTDInCustomsMark:5.27.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<!-- Шаблон для типа GTDInCustomsMarkType -->
	<xsl:template match="gicm:GTDInCustomsMark">
		<xsl:param name="w" select="270"/>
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
										<b>Служебные отметки ДТ (внутренний формат)</b>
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
					<xsl:if test="gicm:Comments">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Комментарий</td>
								<td class="graphMain value" style="width:50%">
									<xsl:for-each select="gicm:Comments">
										<xsl:value-of select="."/>
										<xsl:if test="position()!=last()">
											<xsl:text>, </xsl:text>
										</xsl:if>
									</xsl:for-each>
								</td>
							</tr>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Уникальный идентификатор ДТ к которой относятся служебные отметки (GUID).</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="gicm:GTDDocumentID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="gicm:GTDInCommonMark">
						<div class="title marg-top">Служебные отметки ДТ </div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Идентификатор отметки</td>
									<td class="graphMain bordered">Идентификатор связанной  отметки</td>
									<td class="graphMain bordered">Статус отметки : 1 - действующая, 0 - удаленная</td>
									<td class="graphMain bordered">Обозначение графы (подраздела графы) (A,C,D,E1,E2,28)  Графе D/J соответствует 'D'. Графам E, E/J соответствуют:'E1' - верхний (первый) подраздел графы E(E/J); 'E2' - нижний (второй) подраздел графы E(E/J).</td>
									<td class="graphMain bordered">Идентификатор проставленной технологической отметки - 1 (номер этапа)</td>
									<td class="graphMain bordered">Идентификатор проставленной технологической отметки  -  2 (тип примечания)</td>
									<td class="graphMain bordered">Код типа информации (SKRECC)</td>
									<td class="graphMain bordered">Служебная запись / номер документа </td>
									<td class="graphMain bordered">Дата проставления отметки/ Дата принятия решения о продлении срока проверки / Дата удаление отметки</td>
									<td class="graphMain bordered">Время</td>
									<td class="graphMain bordered">Сумма денежных средств / Фактурная стоимость</td>
									<td class="graphMain bordered">Код вида платежа (пени, штрафы, в случае полной уплаты таможенных пошлин, налогов при помещении товаров под таможенный режим временного ввоза)</td>
									<td class="graphMain bordered">Процент за предоставление отсрочки / рассрочки </td>
									<td class="graphMain bordered">Количество товара в единице измерения</td>
									<td class="graphMain bordered">Цифровой код валюты денежных средств / Код единицы измерения / Буквенный код валюты </td>
									<td class="graphMain bordered">ФИО инспектора, заверившего запись</td>
									<td class="graphMain bordered">Номер ЛНП инспектора, заверившего запись</td>
									<td class="graphMain bordered">Код таможенного органа, указанный на оттиске ЛНП</td>
									<td class="graphMain bordered">Дата завершения контроля</td>
									<td class="graphMain bordered">Срок</td>
									<td class="graphMain bordered">Код таможенного органа</td>
									<td class="graphMain bordered">Дата совершения отдельных таможенных операций</td>
									<td class="graphMain bordered">Признак документа. Заполняется при указании номера акта: - досмотра/осмотра/осмотр с ИДК/наблюдения (‘Д’,‘О’,’И’,’Н’; - если ДТ является последней полной таможенной декларацией ('Z')</td>
									<td class="graphMain bordered">Срок продления / общий в месяцах</td>
									<td class="graphMain bordered">Код основания продления срока выпуска товаров</td>
									<td class="graphMain bordered">Код способа обеспечения уплаты в соответствии с классификатором способов обеспечения уплаты таможенных пошлин, налогов</td>
									<td class="graphMain bordered">Основание предоставления обеспечения уплаты таможенных  пошлин, налогов, специальных, антидемпинговых, компенсационных пошлин</td>
									<td class="graphMain bordered">Информация о документе (номер, дата)</td>
									<td class="graphMain bordered">Сведения об организации (лице) </td>
									<td class="graphMain bordered">Описание этапа.</td>
									<td class="graphMain bordered">Описание типа примечания</td>
									<td class="graphMain bordered">Идентификационный номер предварительной информации о товарах, направленной таможенными органами Турецкой Республики в ЕАИС таможенных органов Российской Федерации (глобальный идентификатор)</td>
									<td class="graphMain bordered">Дата предъявления товаров / Дата начала работы таможенного органа / Дата завершающего состояния ДТ / Дата подтверждения получения сообщения</td>
									<td class="graphMain bordered">Время предъявления  товаров/ Время начала работы таможенного органа / Время завершающего состояния ДТ / Время подтверждения получения сообщения</td>
									<td class="graphMain bordered">Критерии алгоритма авторегистрации и автовыпуска </td>
									<td class="graphMain bordered">Решение по этапу проверки: 0 - этап не пройден, 1 - этап пройден</td>
									<td class="graphMain bordered">Код обоснования принятого решения</td>
									<td class="graphMain bordered">Код описания принятого решения</td>
									<td class="graphMain bordered">Расширенный код отметки</td>
									<td class="graphMain bordered">Тип отметки: 1 - внешняя, 0 - внутренняя</td>
									<!--td class="graphMain bordered">История ранее проставленных отметок</td-->
								</tr>
								<xsl:for-each select="gicm:GTDInCommonMark">
									<xsl:apply-templates select=".">
										<xsl:with-param name="wdth" select="$w"/>
									</xsl:apply-templates>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="gicm:GTDInGoodsResolution">
						<div class="title marg-top">Служебные отметки по товарам ДТ </div>
						
						<xsl:for-each select="gicm:GTDInGoodsResolution">
							<xsl:sort select="gicm:GoodsNumeric" order="ascending" data-type="number"/>
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</xsl:if>
					<xsl:if test="gicm:GTDID">
						<div class="title marg-top">Регистрационный номер основного документа</div>
						<div>
							<xsl:apply-templates select="gicm:GTDID">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="gicm:AddID">
						<div class="title marg-top">Регистрационный номер связанного документа (Номер ДТ для указания в Заявлении о выпуске до подачи)</div>
						<div>
							<xsl:apply-templates select="gicm:AddID">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="gicm:TechMarks">
						<div class="title marg-top">Технологические отметки.</div>
						<div>
							<xsl:apply-templates select="gicm:TechMarks">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="gicm:ProcessID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Идентификатор процедуры декларирования</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="gicm:ProcessID"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="gicm:KDTInfo">
						<div class="title marg-top">Сведения о КДТ</div>
						<xsl:for-each select="gicm:KDTInfo">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</xsl:if>
					<xsl:if test="gicm:TechID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Системный идентификатор</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="gicm:TechID"/>
								</td>
							</tr>
						</table>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:AmountType -->
	<xsl:template match="catESAD_ru:Amount">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>

		<xsl:apply-templates select="RUScat_ru:Amount" mode="translate_number"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="RUScat_ru:CurrencyCode"/>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:OrganizationBaseType -->
	<xsl:template match="catESAD_ru:CommonMarkOrganization">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>

			<xsl:apply-templates select="cat_ru:OrganizationName"/>
			<xsl:if test="cat_ru:ShortName">
				<xsl:text>, </xsl:text>
				<xsl:apply-templates select="cat_ru:ShortName"/>
			</xsl:if>
			<xsl:if test="cat_ru:RFOrganizationFeatures">
				<xsl:text>, </xsl:text>
					<xsl:for-each select="cat_ru:RFOrganizationFeatures/*">
						<xsl:if test="position() != 1">, </xsl:if>
						<xsl:apply-templates select="."/>
					</xsl:for-each>
			</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="catESAD_ru:DocumentInfo">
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

	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:SupplementaryQuantityType -->
	<xsl:template match="catESAD_ru:GoodsQuantity">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		
		<xsl:apply-templates select="catESAD_cu:GoodsQuantity"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="catESAD_cu:MeasureUnitQualifierName"/>
		<xsl:if test="catESAD_cu:MeasureUnitQualifierCode">
			<xsl:text> (</xsl:text>
			<xsl:apply-templates select="catESAD_cu:MeasureUnitQualifierCode"/>
			<xsl:text>)</xsl:text>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:ITNKZType -->
	<xsl:template match="cat_ru:ITN">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Категория лица. Двухзначный цифровой код категории лица согласно учредительным документам или свидетельству о регистрации в качестве индивидуального предпринимателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:CategoryCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код КАТО. Двухзначный код КАТО в соответствии с классификатором кодов административно-территориальных объектов</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:KATOCode"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:RNN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">РНН. Регистрационный налоговый номер, присваиваемый налоговыми органами Республики Казахстан</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:RNN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:ITNReserv">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Резерв для ИТН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:ITNReserv"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:KGOrganizationFeaturesType -->
	<xsl:template match="cat_ru:KGOrganizationFeatures">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:KGINN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН - идентификационный налоговый номер налогоплательщика, ПИН - персональный идентификационный номер</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="cat_ru:KGINN='ИНН'">
									<xsl:text>идентификационный налоговый номер налогоплательщика</xsl:text>
								</xsl:when>
								<xsl:when test="cat_ru:KGINN='ПИН'">
									<xsl:text>персональный идентификационный номер</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="cat_ru:KGINN"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:KGOKPO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код Общереспубликанского классификатора предприятий и организаций (ОКПО) для юридических лиц и индивидуальных предпринимателей</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:KGOKPO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RAOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RAOrganizationFeatures">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:UNN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Учетный номер налогоплательщика (УНН)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:UNN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:SocialServiceNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номерной знак общественных услуг (НЗОУ)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:SocialServiceNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:SocialServiceCertificate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер справки об отсутствии номерного знака общественных услуг (НЗОУ)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:SocialServiceCertificate"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RBOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RBOrganizationFeatures">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:UNP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Учетный номер плательщика (УНП)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:UNP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:RBIdentificationNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификационный номер физического лица</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:RBIdentificationNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RFOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RFOrganizationFeatures">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:OGRN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ОГРН/ОГРНИП. Основной государственный регистрационный номер</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:OGRN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН - Индивидуальный номер налогоплательщика</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:KPP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">КПП - Код причины постановки на учет</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:KPP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RKOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RKOrganizationFeatures">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:BIN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Бизнес-идентификационный номер (БИН)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:BIN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:IIN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Индивидуальный идентификационный номер (ИИН)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:IIN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:ITN">
				<div class="title marg-top">Идентификационный таможенный номер (ИТН)</div>
				<div>
					<xsl:apply-templates select="cat_ru:ITN">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:CustomsPersonDetails -->
	<xsl:template match="gicm:CustomsPersonDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:if test="cat_ru:PersonSurname">
		
			<xsl:apply-templates select="cat_ru:PersonSurname"/>
		
		</xsl:if>
		<xsl:if test="cat_ru:PersonName">
			<xsl:text> </xsl:text>
			<xsl:apply-templates select="cat_ru:PersonName"/>
		
		</xsl:if>
		<xsl:if test="cat_ru:PersonMiddleName">
			<xsl:text> </xsl:text>
			<xsl:apply-templates select="cat_ru:PersonMiddleName"/>
		
		</xsl:if>
		<xsl:if test="cat_ru:PersonPost">
			<xsl:text>, </xsl:text>
			<xsl:apply-templates select="cat_ru:PersonPost"/>
		
		</xsl:if>
		<xsl:if test="RUScat_ru:LNP">
			<xsl:text>, ЛНП </xsl:text>
			<xsl:apply-templates select="RUScat_ru:LNP"/>
		
		</xsl:if>
		<xsl:if test="RUScat_ru:CustomsCode">
			<xsl:text> </xsl:text>
			<xsl:apply-templates select="RUScat_ru:CustomsCode"/>
		
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа gicm:DocNumberType -->
	<xsl:template match="gicm:GTDID | gicm:AddID">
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
						<xsl:apply-templates select="gicm:AddNumber"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа gicm:GTDInCommonMarkType -->
	<xsl:template match="gicm:GTDInCommonMark | gicm:GTDInGoodsCustomsMark | gicm:HistoryMark">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
			<tr>
				<td class="bordered" colspan="40">
					<br/>
				</td>
			</tr>
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:MarkIdentif"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:RefMarkIdentif"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="catESAD_ru:MarkStatus='true' or catESAD_ru:MarkStatus='1'">
							<xsl:text>ДА</xsl:text>
						</xsl:when>
						<xsl:when test="catESAD_ru:MarkStatus='false' or catESAD_ru:MarkStatus='0'">
							<xsl:text>НЕТ</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="catESAD_ru:MarkStatus"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:GRNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:StageMarkIdentifier"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:NoteMarkIdentifier"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:InformationTypeCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:MarkDescription"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:DateInf" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="substring(catESAD_ru:TimeInf, 1,8)"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="catESAD_ru:Amount">
						<xsl:apply-templates select="catESAD_ru:Amount">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:PaymentTypeCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:PostponementProcent" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="catESAD_ru:GoodsQuantity">
						<xsl:apply-templates select="catESAD_ru:GoodsQuantity">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:Code"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:PersonName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:LNP"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:LNPCustomsCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:ReqCompletionDate"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:Deadline" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:CustomsCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:CustomsActionDate" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:DocumentIndicator"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:DeadlineMonth"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:DeadlineReason"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:PaymentWayCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:GuaranteeFoundation"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="catESAD_ru:DocumentInfo">
						<xsl:apply-templates select="catESAD_ru:DocumentInfo">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="catESAD_ru:CommonMarkOrganization">
						<xsl:apply-templates select="catESAD_ru:CommonMarkOrganization">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:StageDescription"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:IdentifierDescription"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="gicm:INPI_GUID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="gicm:GoodsPresentDate" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="substring(gicm:GoodsPresentTime, 1,8)"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="gicm:aAutoCode">
						<xsl:apply-templates select="gicm:aAutoCode">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="gicm:StageDecision='0'">
							<xsl:text>этап не пройден</xsl:text>
						</xsl:when>
						<xsl:when test="gicm:StageDecision='1'">
							<xsl:text>этап пройден</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="gicm:StageDecision"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="gicm:FoundationCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="gicm:ResolutionCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="gicm:ExtendedMark"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="gicm:OutType='true' or gicm:OutType='1'">
							<xsl:text>ДА</xsl:text>
						</xsl:when>
						<xsl:when test="gicm:OutType='false' or gicm:OutType='0'">
							<xsl:text>НЕТ</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="gicm:OutType"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<!--td class="graphMain bordered">
					<xsl:if test="gicm:HistoryMark">
						<xsl:apply-templates select="gicm:HistoryMark">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td-->
			</tr>
			<xsl:if test="gicm:HistoryMark">
				<tr class="title">
					<td class="graphMain bordered" colspan="40">История ранее проставленных отметок</td>
				</tr>
				<xsl:apply-templates select="gicm:HistoryMark"/>
			</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа gicm:GTDInGoodsResolutionType -->
	<xsl:template match="gicm:GTDInGoodsResolution">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<table>
			<tr>
				<td class="annot graphMain" style="width:50%">Номер товара по ДТ</td>
				<td class="graphMain value" style="width:50%">
					<xsl:apply-templates select="gicm:GoodsNumeric"/>
				</td>
			</tr>
		</table>
		<div class="title marg-top">Служебные отметки</div>
		<table class="bordered">
			<tbody>
				<tr class="title">
				<td class="graphMain bordered">Идентификатор отметки</td>
				<td class="graphMain bordered">Идентификатор связанной  отметки</td>
				<td class="graphMain bordered">Статус отметки : 1 - действующая, 0 - удаленная</td>
				<td class="graphMain bordered">Обозначение графы (подраздела графы) (A,C,D,E1,E2,28)  Графе D/J соответствует 'D'. Графам E, E/J соответствуют:'E1' - верхний (первый) подраздел графы E(E/J); 'E2' - нижний (второй) подраздел графы E(E/J).</td>
				<td class="graphMain bordered">Идентификатор проставленной технологической отметки - 1 (номер этапа)</td>
				<td class="graphMain bordered">Идентификатор проставленной технологической отметки  -  2 (тип примечания)</td>
				<td class="graphMain bordered">Код типа информации (SKRECC)</td>
				<td class="graphMain bordered">Служебная запись / номер документа </td>
				<td class="graphMain bordered">Дата проставления отметки/ Дата принятия решения о продлении срока проверки / Дата удаление отметки</td>
				<td class="graphMain bordered">Время</td>
				<td class="graphMain bordered">Сумма денежных средств / Фактурная стоимость</td>
				<td class="graphMain bordered">Код вида платежа (пени, штрафы, в случае полной уплаты таможенных пошлин, налогов при помещении товаров под таможенный режим временного ввоза)</td>
				<td class="graphMain bordered">Процент за предоставление отсрочки / рассрочки </td>
				<td class="graphMain bordered">Количество товара в единице измерения</td>
				<td class="graphMain bordered">Цифровой код валюты денежных средств / Код единицы измерения / Буквенный код валюты </td>
				<td class="graphMain bordered">ФИО инспектора, заверившего запись</td>
				<td class="graphMain bordered">Номер ЛНП инспектора, заверившего запись</td>
				<td class="graphMain bordered">Код таможенного органа, указанный на оттиске ЛНП</td>
				<td class="graphMain bordered">Дата завершения контроля</td>
				<td class="graphMain bordered">Срок</td>
				<td class="graphMain bordered">Код таможенного органа</td>
				<td class="graphMain bordered">Дата совершения отдельных таможенных операций</td>
				<td class="graphMain bordered">Признак документа. Заполняется при указании номера акта: - досмотра/осмотра/осмотр с ИДК/наблюдения (‘Д’,‘О’,’И’,’Н’; - если ДТ является последней полной таможенной декларацией ('Z')</td>
				<td class="graphMain bordered">Срок продления / общий в месяцах</td>
				<td class="graphMain bordered">Код основания продления срока выпуска товаров</td>
				<td class="graphMain bordered">Код способа обеспечения уплаты в соответствии с классификатором способов обеспечения уплаты таможенных пошлин, налогов</td>
				<td class="graphMain bordered">Основание предоставления обеспечения уплаты таможенных  пошлин, налогов, специальных, антидемпинговых, компенсационных пошлин</td>
				<td class="graphMain bordered">Информация о документе (номер, дата)</td>
				<td class="graphMain bordered">Сведения об организации (лице) </td>
				<td class="graphMain bordered">Описание этапа.</td>
				<td class="graphMain bordered">Описание типа примечания</td>
				<td class="graphMain bordered">Идентификационный номер предварительной информации о товарах, направленной таможенными органами Турецкой Республики в ЕАИС таможенных органов Российской Федерации (глобальный идентификатор)</td>
				<td class="graphMain bordered">Дата предъявления товаров / Дата начала работы таможенного органа / Дата завершающего состояния ДТ / Дата подтверждения получения сообщения</td>
				<td class="graphMain bordered">Время предъявления  товаров/ Время начала работы таможенного органа / Время завершающего состояния ДТ / Время подтверждения получения сообщения</td>
				<td class="graphMain bordered">Критерии алгоритма авторегистрации и автовыпуска </td>
				<td class="graphMain bordered">Решение по этапу проверки: 0 - этап не пройден, 1 - этап пройден</td>
				<td class="graphMain bordered">Код обоснования принятого решения</td>
				<td class="graphMain bordered">Код описания принятого решения</td>
				<td class="graphMain bordered">Расширенный код отметки</td>
				<td class="graphMain bordered">Тип отметки: 1 - внешняя, 0 - внутренняя</td>
				<!--td class="graphMain bordered">История ранее проставленных отметок</td-->
				</tr>
				<xsl:for-each select="gicm:GTDInGoodsCustomsMark">
					<xsl:apply-templates select=".">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</xsl:for-each>
			</tbody>
		</table>
	</xsl:template>
	<!-- Шаблон для типа gicm:HistoryMarkType -->
	<xsl:template match="gicm:HistoryMark">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:MarkIdentif"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:RefMarkIdentif"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="catESAD_ru:MarkStatus='true' or catESAD_ru:MarkStatus='1'">
							<xsl:text>ДА</xsl:text>
						</xsl:when>
						<xsl:when test="catESAD_ru:MarkStatus='false' or catESAD_ru:MarkStatus='0'">
							<xsl:text>НЕТ</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="catESAD_ru:MarkStatus"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:GRNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:StageMarkIdentifier"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:NoteMarkIdentifier"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:InformationTypeCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:MarkDescription"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:DateInf" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="substring(catESAD_ru:TimeInf, 1,8)"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="catESAD_ru:Amount">
						<xsl:apply-templates select="catESAD_ru:Amount">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:PaymentTypeCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:PostponementProcent" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="catESAD_ru:GoodsQuantity">
						<xsl:apply-templates select="catESAD_ru:GoodsQuantity">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:Code"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:PersonName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:LNP"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:LNPCustomsCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:ReqCompletionDate"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:Deadline" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:CustomsCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:CustomsActionDate" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:DocumentIndicator"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:DeadlineMonth"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:DeadlineReason"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:PaymentWayCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:GuaranteeFoundation"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="catESAD_ru:DocumentInfo">
						<xsl:apply-templates select="catESAD_ru:DocumentInfo">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="catESAD_ru:CommonMarkOrganization">
						<xsl:apply-templates select="catESAD_ru:CommonMarkOrganization">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:StageDescription"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:IdentifierDescription"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="gicm:DeleteDataTime" mode="russian_date"/>
					<xsl:text> </xsl:text>
					<xsl:value-of select="substring(gicm:DeleteDataTime, 12, 8)"/>
				</td>
				<td class="graphMain bordered" colspan="8">
					<xsl:if test="gicm:CustomsPersonDetails">
						<xsl:apply-templates select="gicm:CustomsPersonDetails">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа gicm:KDTGoodsInfoType -->
	<xsl:template match="gicm:KDTGoodsInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="gicm:GoodsNumeric"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="gicm:DTGoodsNumeric"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="gicm:KDTPay">
						<xsl:apply-templates select="gicm:KDTPay">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="gicm:K470Amount" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="gicm:K470UAmount" mode="translate_number"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа gicm:KDTInfoType -->
	<xsl:template match="gicm:KDTInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Порядковый номер КДТ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="gicm:KTDNumber"/>
					</td>
				</tr>
			</table>
			<xsl:if test="gicm:KTDNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор КДТ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="gicm:KDTId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="gicm:Reason">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Подразделение и причины корректировки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="gicm:Reason"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="gicm:DecisionDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата решения таможенного органа о внесении изменений (дополнений) в сведения, заявленные в ДТ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="gicm:DecisionDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="gicm:KDTGoodsInfo">
				<div class="title marg-top">Товары КДТ</div>
				<table>
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер товара по КДТ</td>
							<td class="graphMain bordered">Номер товара по ДТ</td>
							<td class="graphMain bordered">Начисления по видам платежей</td>
							<td class="graphMain bordered">Общая сумма, подлежащая взысканию (возврату) по товару</td>
							<td class="graphMain bordered">Общая сумма доначисленных условно таможенных платежей, не подлежащая взысканию  по товару</td>
						</tr>
						<xsl:apply-templates select="gicm:KDTGoodsInfo">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа gicm:KDTPayType -->
	<xsl:template match="gicm:KDTPay">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:if test="position()!=1"><br/></xsl:if>
		<xsl:for-each select="*">
			<xsl:if test="position() != 1"> - </xsl:if>
			<xsl:apply-templates select="."/>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа gicm:ReasonType -->
	<xsl:template match="gicm:Reason">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
			<xsl:apply-templates select="gicm:CustomsCode"/>
			<xsl:text>, </xsl:text>
			<xsl:apply-templates select="gicm:Strukture_P"/>
			<xsl:text>, </xsl:text>
			<xsl:apply-templates select="gicm:ReasonChange"/>
			<xsl:text>, </xsl:text>
			<xsl:if test="gicm:ReasonDT">
				<xsl:apply-templates select="gicm:ReasonDT"/>
				<xsl:text>, </xsl:text>
			</xsl:if>
			<xsl:if test="gicm:ReasonDTReturn">
				<xsl:apply-templates select="gicm:ReasonDTReturn"/>
				<xsl:text>, </xsl:text>
			</xsl:if>
			<xsl:if test="gicm:ReasonChangeReturn">
				<xsl:apply-templates select="gicm:ReasonChangeReturn"/>
				<xsl:text>, </xsl:text>
			</xsl:if>
			<xsl:if test="gicm:PersonName">
				<xsl:apply-templates select="gicm:PersonName"/>
				<xsl:text>, </xsl:text>
			</xsl:if>
			<xsl:choose>
				<xsl:when test="gicm:PersonType='1'">
					<xsl:text>ТО</xsl:text>
				</xsl:when>
				<xsl:when test="gicm:PersonType='2'">
					<xsl:text>декларант</xsl:text>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="gicm:PersonType"/>
				</xsl:otherwise>
			</xsl:choose>
	</xsl:template>
	<!-- Шаблон для типа gicm:TechMarksType -->
	<xsl:template match="gicm:TechMarks">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="gicm:EXTRNL">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Служебное поле.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="gicm:EXTRNL"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="gicm:SCHET">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Служебное поле. Подписи этапов.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="gicm:SCHET"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="gicm:STEPCTRL">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Служебное поле. Этапы контроля.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="gicm:STEPCTRL"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="gicm:PresenceDTS">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наличие ДТС ("1"-есть)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="gicm:PresenceDTS"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="gicm:STAT">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак учета в таможенной статистике внешней торговли (0 - все товары ДТ не учитываются  в статистике внешней торговли, 1 - хотя бы один товар ДТ учитывается в статистике внешней торговли)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="gicm:STAT='0'">
									<xsl:text>все товары ДТ не учитываются  в статистике внешней торговли</xsl:text>
								</xsl:when>
								<xsl:when test="gicm:STAT='1'">
									<xsl:text>хотя бы один товар ДТ учитывается в статистике внешней торговли</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="gicm:STAT"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="gicm:ElDeclIndicator">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак применения электронной формы декларирования: </td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="gicm:ElDeclIndicator"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="gicm:GDDF">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата фактического перемещения товаров.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="gicm:GDDF" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="gicm:ModificationDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата последнего внесения изменений в документ.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="gicm:ModificationDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="gicm:ModificationTime">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Время последнего внесения изменений</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="substring(gicm:ModificationTime, 1,8)"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="gicm:P_STATUS1">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Прикладной статус ДТ (1- зарегистрированная 2 - оформленная ДТ)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="gicm:P_STATUS1"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="gicm:PS_CONTR">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результат сверки сведений из ДТ и сведений от уполномоченного банка при постановке контракта на учет</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="gicm:PS_CONTR"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа gicm:AutoCodeType -->
	<xsl:template match="gicm:aAutoCode">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:if test="position()!=1"><br/></xsl:if>
		<xsl:for-each select="*">
			<xsl:if test="position()!=1"> - </xsl:if>
			<xsl:apply-templates select="."/>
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
	<xsl:template match="//*[local-name()='GTDInCustomsMark']//*" priority="-1">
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
