<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.24.0" xmlns:TMCin="urn:customs.ru:Information:CustomsDocuments:TransportMeanCardIn:5.24.0" xmlns:catESAD_ru="urn:customs.ru:RUCommonAggregateTypes:5.24.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0"  xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<!-- Шаблон для типа TransportMeanCardInType -->
	<xsl:template match="TMCin:TransportMeanCardIn">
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
										<b>Карточка транспортного средства</b>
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
					</xsl:if-->
					<xsl:if test="TMCin:GTDDocumentID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Уникальный идентификатор ДТ</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="TMCin:GTDDocumentID"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="TMCin:TransportOwner">
						<div class="title marg-top">Владелец ТС</div>
						<div>
							<xsl:apply-templates select="TMCin:TransportOwner">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="TMCin:TransportManufacturer">
						<div class="title marg-top">Изготовитель транспортного средства.</div>
						<div>
							<xsl:apply-templates select="TMCin:TransportManufacturer">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="TMCin:TransportCardOfficialMark">
						<div class="title marg-top">Отметки таможенного органа.</div>
						<div>
							<xsl:apply-templates select="TMCin:TransportCardOfficialMark">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="TMCin:TransportCardTechMark">
						<div class="title marg-top">Технологические отметки.</div>
						<div>
							<xsl:apply-templates select="TMCin:TransportCardTechMark">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="TMCin:ESADTransportMeanCard">
						<div class="title marg-top">Сведения о транспортном средстве</div>
						<div>
							<xsl:apply-templates select="TMCin:ESADTransportMeanCard">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="TMCin:Document">
						<div class="title marg-top">Наименование,номер и дата документа</div>
						<div>
							<xsl:apply-templates select="TMCin:Document">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="TMCin:CardNumber">
						<div class="title marg-top">Учетный номер карточки</div>
						<div>
							<xsl:apply-templates select="TMCin:CardNumber">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="TMCin:VehicleEPassportId">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Номер электронного паспорта транспортного средства</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="TMCin:VehicleEPassportId"/>
								</td>
							</tr>
						</table>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:RUAddressType -->
	<xsl:template match="TMCin:Address">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Адрес</td>
					<td class="value graphMain" style="width:50%">
						<xsl:for-each select="*">
							<xsl:if test="position()!=1">, </xsl:if>
							<xsl:apply-templates select="."/>
						</xsl:for-each>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="TMCin:CardNumber">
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
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="TMCin:Document">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:PrDocumentName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа catESAD_ru:ESADTransportMeanCardType -->
	<xsl:template match="TMCin:ESADTransportMeanCard">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Марка, модель</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="catESAD_cu:Model"/>
					</td>
				</tr>
			</table>
			<xsl:if test="catESAD_cu:Mark">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование марки транспортного средства в соответствии с классификатором марок дорожных транспортных средств</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_cu:Mark"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_cu:MarkCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код марки транспортного средства в соответствии с классификатором марок дорожных транспортных средств</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_cu:MarkCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_cu:OfftakeYear">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Год изготовления транспортного средства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_cu:OfftakeYear"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_cu:EngineVolumeQuanity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Рабочий объем двигателя, куб. см</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_cu:EngineVolumeQuanity" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_cu:VINID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификационный номер (VIN)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_cu:VINID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_cu:BodyID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификационный номер кузова (прицепа), присвоенный и нанесенный на него организацией-изготовителем</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_cu:BodyID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_cu:EngineID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Присвоенный организацией - изготовителем идентификационный номер двигателя, нанесенный на блоке двигателя. Идентификационный номер может состоять из групп раздельных цифр, из которых последняя группа, состоящая из двух цифр, указывает год выпуска двигателя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_cu:EngineID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_cu:ChassisID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификационный номер шасси (рамы), присвоенные и нанесенные на них организацией-изготовителем</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_cu:ChassisID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_cu:CabID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификационный номер кабины</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_cu:CabID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_cu:EmergencyDeviceID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификационный номер устройства или системы вызова экстренных оперативных служб, которыми оборудовано транспортное средство. Для РФ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_cu:EmergencyDeviceID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:GoodsNumeric">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер товара по ДТ / списку</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:GoodsNumeric"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:GoodsTNVEDCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код товара по ТН ВЭД ЕАЭС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:GoodsTNVEDCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="catESAD_ru:TMSign"/>
					</td>
				</tr>
			</table>
			<xsl:if test="catESAD_ru:ExportA2CountryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Буквенный код страны вывоза</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:ExportA2CountryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:ExportN3CountryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Цифровой код страны вывоза</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:ExportN3CountryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:TransportMeansTypeCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код типа ТС (2 знака)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:TransportMeansTypeCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:TransportMeansTypeCode3">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код типа ТС (3 знака)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:TransportMeansTypeCode3"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:TransportMeansType">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание типа ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:TransportMeansType"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:TransportCategoryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код категории ТС.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:TransportCategoryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:SeatsQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Количество мест, включая место водителя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:SeatsQuantity"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:GearboxID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер коробки передач</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:GearboxID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:AxleID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер(а) моста(ов)</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="catESAD_ru:AxleID">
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
					<td class="annot graphMain" style="width:50%">Код цвета транспортного средства</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="catESAD_ru:ColorCode"/>
					</td>
				</tr>
			</table>
			<xsl:if test="catESAD_ru:Engine">
				<div class="title marg-top">Сведения о двигателе</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Код типа двигателя</td>
							<td class="graphMain bordered">Наименование типа двигателя</td>
							<td class="graphMain bordered">Модель двигателя</td>
							<td class="graphMain bordered">Тип топлива</td>
							<td class="graphMain bordered">Мощность двигателя в лошадиных силах</td>
							<td class="graphMain bordered">Мощность двигателя в киловаттах</td>
						</tr>
						<xsl:for-each select="catESAD_ru:Engine">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:MoverModeCodeType">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код вида движителя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:MoverModeCodeType"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:Ekoclass">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Экологический класс</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="catESAD_ru:Ekoclass='0'">
									<xsl:text>нулевой</xsl:text>
								</xsl:when>
								<xsl:when test="catESAD_ru:Ekoclass='1'">
									<xsl:text>первый</xsl:text>
								</xsl:when>
								<xsl:when test="catESAD_ru:Ekoclass='2'">
									<xsl:text>второй</xsl:text>
								</xsl:when>
								<xsl:when test="catESAD_ru:Ekoclass='3'">
									<xsl:text>третий</xsl:text>
								</xsl:when>
								<xsl:when test="catESAD_ru:Ekoclass='4'">
									<xsl:text>четвертый</xsl:text>
								</xsl:when>
								<xsl:when test="catESAD_ru:Ekoclass='5'">
									<xsl:text>пятый</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="catESAD_ru:Ekoclass"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:MaxWeightQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Разрешенная максимальная масса ТС в кг</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:MaxWeightQuantity" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:MinWeightQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Масса без нагрузки в кг</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:MinWeightQuantity" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:MaximumConstructiveVelocity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Максимальная конструктивная скорость</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:MaximumConstructiveVelocity"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:Widthmm">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Ширина, мм</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:Widthmm" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:Heightmm">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Высота, мм</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:Heightmm" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:Lengthmm">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Длина, мм</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:Lengthmm" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:PassedKilometerQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">К моменту выдачи паспорта отработано/пройдено моточасов/километров</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:PassedKilometerQuantity"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:ApprovalNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%"> Номер Одобрения типа ТС/ Заключения о соответствии / Сертификата соответствия.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:ApprovalNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:ApprovalDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%"> Дата Одобрения / Заключения / Сертификата</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:ApprovalDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:ApprovalOrganization">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Организация, выдавшая Одобрение / Заключение / Сертификат</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:ApprovalOrganization"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:ColorListElement">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Элемент из  списка кодов</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="catESAD_ru:ColorListElement">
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
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="TMCin:GTDNumber">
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
	<!-- Шаблон для типа cat_ru:CustomsPersonType -->
	<xsl:template match="TMCin:LNP">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ФИО должностного лица таможенного органа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:PersonName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:LNP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ЛНП должностного лица таможенного органа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:LNP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:CustomsPersonType -->
	<xsl:template match="TMCin:LNPImportCertificate">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ФИО должностного лица таможенного органа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:PersonName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:LNP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ЛНП должностного лица таможенного органа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:LNP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа TMCin:TPORegNumberType -->
	<xsl:template match="TMCin:TPO">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код таможенного органа, зарегистрировавшего документ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="TMCin:CustomsCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата регистрации документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="TMCin:RegistrationDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер документа по журналу регистрации/типографский номер</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="TMCin:DocNumber"/>
					</td>
				</tr>
			</table>
			<xsl:if test="TMCin:NumPP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Порядковый номер вносимых изменений</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="TMCin:NumPP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа TMCin:TransportCardOfficialMarkType -->
	<xsl:template match="TMCin:TransportCardOfficialMark">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="TMCin:ImportCertificate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Удостоверение ввоза ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="TMCin:ImportCertificate"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="TMCin:ImportCertificateDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата выдачи удостоверения ввоза ТС.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="TMCin:ImportCertificateDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="TMCin:LNPImportCertificate">
				<div class="title marg-top">Инспектор, выдавший удостоверение ввоза.</div>
				<div>
					<xsl:apply-templates select="TMCin:LNPImportCertificate">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="TMCin:CustomsConditionsCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код таможенных ограничений</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="TMCin:CustomsConditionsCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="TMCin:CustomsConditions">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Таможенные ограничения.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="TMCin:CustomsConditions"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="TMCin:CustomsConditionsDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата таможенных ограничений</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="TMCin:CustomsConditionsDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="TMCin:PTSNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер паспорта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="TMCin:PTSNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="TMCin:PTSDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата выдачи паспорта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="TMCin:PTSDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="TMCin:TransportManufacturer">
				<div class="title marg-top">Организация, выдавшая ПТС</div>
				<div>
					<xsl:apply-templates select="TMCin:TransportManufacturer" mode="mode1">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="TMCin:LNP">
				<div class="title marg-top">Инспектор, выдавший паспорт</div>
				<div>
					<xsl:apply-templates select="TMCin:LNP">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="TMCin:CustomsMark">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Особые отметки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="TMCin:CustomsMark"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="TMCin:CustomsMarkDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата особых отметок</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="TMCin:CustomsMarkDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="TMCin:GTDNumber">
				<div class="title marg-top">Регистрационный номер ДТ</div>
				<div>
					<xsl:apply-templates select="TMCin:GTDNumber">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="TMCin:Annulled">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак аннулирования бумажного ПТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="TMCin:Annulled='true' or TMCin:Annulled='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="TMCin:Annulled='false' or TMCin:Annulled='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="TMCin:Annulled"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="TMCin:PTSNumberOld">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер бумажного ПТС, вместо которого выдан текущий</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="TMCin:PTSNumberOld"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="TMCin:YC_STATUS">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак уплаты утилизационных сборов</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="TMCin:YC_STATUS" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="TMCin:YC_MATTER">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код основания для неуплаты УС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="TMCin:YC_MATTER"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="TMCin:TPO">
				<div class="title marg-top">Оформленный ТПО на ТС</div>
				<div>
					<xsl:apply-templates select="TMCin:TPO">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="TMCin:YC_TPO">
				<div class="title marg-top">Оформленный ТПО на утилизационный сбор</div>
				<div>
					<xsl:apply-templates select="TMCin:YC_TPO">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа TMCin:TransportCardTechMarkType -->
	<xsl:template match="TMCin:TransportCardTechMark">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="TMCin:DateOut">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата выгрузки записи.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="TMCin:DateOut" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="TMCin:TimeOut">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Время выгрузки записи.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="substring(TMCin:TimeOut, 1,8)"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="TMCin:ModificationDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата последнего внесения изменений в документ.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="TMCin:ModificationDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="TMCin:ModificationTime">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Время последнего внесения изменений в ДТС.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="substring(TMCin:ModificationTime, 1,8)"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="TMCin:ModificationIndicator">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак модификации записи.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="TMCin:ModificationIndicator"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="TMCin:PacketControlIndicator">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Индикатор пакетного контроля.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="TMCin:PacketControlIndicator"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="TMCin:PTSUseDateTime">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата /время использования бланка ПТС/ПШТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="TMCin:PTSUseDateTime" mode="russian_date_time"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="TMCin:PTSOutDateTime">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата /время выгрузки для передачи в подсистему учета бланков ПТС/ПШТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="TMCin:PTSOutDateTime" mode="russian_date_time"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа catESAD_ru:TransportManufacturerType -->
	<xsl:template match="TMCin:TransportManufacturer">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="catESAD_ru:TransportManufacturerName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование изготовителя.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:TransportManufacturerName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:TransportManufacturerCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код изготовителя.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:TransportManufacturerCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:ManufacturerCountryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код альфа-2 страны изготовления</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:ManufacturerCountryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:Address">
				<div class="title marg-top">Адрес организации.</div>
				<div>
					<xsl:apply-templates select="catESAD_ru:Address">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон с дублирующимся match закомментирован -->
	<xsl:template match="TMCin:TransportManufacturer" mode="mode1">
		<xsl:param name="wdth" select="0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"/>
		<xsl:variable name="w" select="$wdth - 5" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="TMCin:CustomsCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код таможенного органа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="TMCin:CustomsCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="TMCin:TransportManufacturerName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="TMCin:TransportManufacturerName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="TMCin:ManufacturerCountryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код альфа-2 страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="TMCin:ManufacturerCountryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="TMCin:Address">
				<div class="title marg-top">Адрес организации</div>
				<div>
					<xsl:apply-templates select="TMCin:Address">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа catESAD_ru:TransportOwnerType -->
	<xsl:template match="TMCin:TransportOwner">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="catESAD_ru:OwnerModeCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код типа владельца</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:OwnerModeCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:TransportOwnerPerson">
				<div class="title marg-top">Владелец транспортного средства</div>
				<div>
					<xsl:apply-templates select="catESAD_ru:TransportOwnerPerson">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="catESAD_ru:TransportOwnerOrganization">
				<div class="title marg-top">Владелец ТС</div>
				<div>
					<xsl:apply-templates select="catESAD_ru:TransportOwnerOrganization">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа TMCin:TPORegNumberType -->
	<xsl:template match="TMCin:YC_TPO">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код таможенного органа, зарегистрировавшего документ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="TMCin:CustomsCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата регистрации документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="TMCin:RegistrationDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер документа по журналу регистрации/типографский номер</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="TMCin:DocNumber"/>
					</td>
				</tr>
			</table>
			<xsl:if test="TMCin:NumPP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Порядковый номер вносимых изменений</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="TMCin:NumPP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:AddressType -->
	<xsl:template match="catESAD_ru:Address">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Адрес</td>
					<td class="value graphMain" style="width:50%">
						<xsl:for-each select="*">
							<xsl:if test="position()!=1">, </xsl:if>
							<xsl:apply-templates select="."/>
						</xsl:for-each>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа catESAD_ru:EngineType -->
	<xsl:template match="catESAD_ru:Engine">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:EngineModeCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:EngineModeName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:EngineModel"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:FuelName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:EnginePowerHpQuanity" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_ru:EnginePowerKvtQuanity" mode="translate_number"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:RUIdentityCardType -->
	<xsl:template match="catESAD_ru:IdentityCard">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="RUScat_ru:IdentityCardCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Документ</td>
						<td class="value graphMain" style="width:50%">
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
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа catESAD_ru:TransportOwnerOrganizationType -->
	<xsl:template match="catESAD_ru:TransportOwnerOrganization">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:OrganizationName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование организации / ФИО физического лица</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:OrganizationName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:ShortName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Краткое наименование организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:ShortName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:OrganizationLanguage">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код языка для заполнения наименования </td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:OrganizationLanguage"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:RFOrganizationFeatures">
				<div class="title marg-top">Сведения об организации. Особенности Российской Федерации</div>
				<div>
					<xsl:apply-templates select="cat_ru:RFOrganizationFeatures">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="cat_ru:RKOrganizationFeatures">
				<div class="title marg-top">Сведения об организации. Особенности Республики Казахстан</div>
				<div>
					<xsl:apply-templates select="cat_ru:RKOrganizationFeatures">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="cat_ru:RBOrganizationFeatures">
				<div class="title marg-top">Сведения об организации. Особенности Республики Беларусь</div>
				<div>
					<xsl:apply-templates select="cat_ru:RBOrganizationFeatures">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="cat_ru:RAOrganizationFeatures">
				<div class="title marg-top">Сведения об организации. Особенности Республики Армения</div>
				<div>
					<xsl:apply-templates select="cat_ru:RAOrganizationFeatures">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="cat_ru:KGOrganizationFeatures">
				<div class="title marg-top">Сведения об организации. Особенности Кыргызской Республики</div>
				<div>
					<xsl:apply-templates select="cat_ru:KGOrganizationFeatures">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="catESAD_ru:OKPO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код ОКПО владельца.</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:OKPO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:Address">
				<div class="title marg-top">Адрес организации.</div>
				<div>
					<xsl:apply-templates select="catESAD_ru:Address">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа catESAD_ru:TransportOwnerPersonType -->
	<xsl:template match="catESAD_ru:TransportOwnerPerson">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="catESAD_ru:Lastname">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Фамилия</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:Lastname"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:FirstName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Имя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:FirstName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:Patronymicname">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_ru:Patronymicname"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_ru:IdentityCard">
				<div class="title marg-top">Документ, удостоверяющий личность.</div>
				<div>
					<xsl:apply-templates select="catESAD_ru:IdentityCard">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="catESAD_ru:Address">
				<div class="title marg-top">Адрес.</div>
				<div>
					<xsl:apply-templates select="catESAD_ru:Address">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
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
	<xsl:template name="russian_date_time">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,6,2)"/>
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,1,4)"/>
				<xsl:text> </xsl:text>
				<xsl:value-of select="substring($dateIn, 12, 8)"/>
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
	<xsl:template match="//*[local-name()='TransportMeanCardIn']//*" priority="-1">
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
	<xsl:template match="*" mode="russian_date_time">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date_time">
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
