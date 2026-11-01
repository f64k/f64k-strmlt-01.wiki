<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:pkd="urn:customs.ru:Information:CustomsDocuments:ProtoKDT:5.27.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.27.0" xmlns:cltESAD_cu="urn:customs.ru:CUESADCommonLeafTypes:5.17.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0">
	<!-- Шаблон для типа ProtoKDTType -->
	<xsl:template match="pkd:ProtoKDT">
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
                  vertical-align:top;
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
										<b>Прототип корректировки декларации на товары</b>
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
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата и время создания электронного документа </td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="pkd:EDocDateTime" mode="russian_date_time"/>
							</td>
						</tr>
					</table>
					<xsl:if test="pkd:CustomsPerson">
						<div class="title marg-top">Должностное лицо ТО</div>
						<div>
							<xsl:apply-templates select="pkd:CustomsPerson">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">ИМ, ЭК</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="pkd:CustomsProcedure"/>
							</td>
						</tr>
					</table>
					<xsl:if test="pkd:CustomsModeCode">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код таможенной процедуры в соответствии с классификатором видов таможенных процедур </td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="pkd:CustomsModeCode"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="pkd:DeclarationKind">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код особенности декларирования товаров по классификатору особенностей таможенного декларирования товаров</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="pkd:DeclarationKind"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="pkd:Reason">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код ТО, сформировавшего КДТ/проект</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="pkd:Reason/pkd:CustomsCode"/>
								</td>
							</tr>
						</table>
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код структурного подразделения, сформировавшего КДТ/проект</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="pkd:Reason/pkd:Strukture_P"/>
								</td>
							</tr>
						</table>
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код причины корректировки</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="pkd:Reason/pkd:ReasonChange"/>
								</td>
							</tr>
						</table>
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код основания внесения изменений в ДТ</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="pkd:Reason/pkd:ReasonDT"/>
								</td>
							</tr>
						</table>
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Инициатор КДТ</td>
								<td class="value graphMain" style="width:50%">
									<xsl:choose>
										<xsl:when test="pkd:Reason/pkd:PersonType='1'">ТО</xsl:when>
										<xsl:when test="pkd:Reason/pkd:PersonType='2'">декларант</xsl:when>
										<xsl:otherwise>
											<xsl:apply-templates select="pkd:Reason/pkd:PersonType"/>
										</xsl:otherwise>
									</xsl:choose>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="pkd:Shipment">
						<div class="title marg-top">Корректируемые поставки</div>
						<div>
							<xsl:apply-templates select="pkd:Shipment">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа pkd:ChangeCodeType -->
	<xsl:template match="pkd:ChangeCode">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:for-each select="*">
			<xsl:if test="position()!=1"><xsl:text>/</xsl:text></xsl:if>
			<xsl:apply-templates select="."/>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа pkd:IdenticalGoodsType -->
	<xsl:template match="pkd:IdenticalGoods">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr valign="top">
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:IdenticalDealNationalAmount" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="pkd:ListNumeric">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:IdenticalGoodsQuantity/cat_ru:GoodsQuantity"/>
					<xsl:text> </xsl:text>
					<xsl:apply-templates select="pkd:IdenticalGoodsQuantity/cat_ru:MeasureUnitQualifierName"/>
					<xsl:text> </xsl:text>
					<xsl:if test="pkd:IdenticalGoodsQuantity/cat_ru:MeasureUnitQualifierCode">
						<xsl:text> (</xsl:text>
						<xsl:apply-templates select="pkd:IdenticalGoodsQuantity/cat_ru:MeasureUnitQualifierCode"/>
						<xsl:text>)</xsl:text>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:DeclaratedGoodsQuantity/cat_ru:MeasureUnitQualifierName"/>
					<xsl:text> </xsl:text>
					<xsl:apply-templates select="pkd:DeclaratedGoodsQuantity/cat_ru:MeasureUnitQualifierName"/>
					<xsl:text> </xsl:text>
					<xsl:if test="pkd:DeclaratedGoodsQuantity/cat_ru:MeasureUnitQualifierCode">
						<xsl:text> (</xsl:text>
						<xsl:apply-templates select="pkd:DeclaratedGoodsQuantity/cat_ru:MeasureUnitQualifierCode"/>
						<xsl:text>)</xsl:text>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:ReasonApplyMethod"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:CustomsDocIdDetails/cat_ru:CustomsCode"/>
					<xsl:text>/</xsl:text>
					<xsl:apply-templates select="pkd:CustomsDocIdDetails/cat_ru:RegistrationDate" mode="russian_date_gtd"/>
					<xsl:text>/</xsl:text>
					<xsl:apply-templates select="pkd:CustomsDocIdDetails/cat_ru:GTDNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:DTConsignmentItemOrdina"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<xsl:template match="pkd:Cost">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<xsl:apply-templates select="pkd:UnitPrice" mode="translate_number"/>
			<xsl:text> </xsl:text>
			<xsl:apply-templates select="pkd:CurrencyCode"/>
			<xsl:text> </xsl:text>
			<xsl:apply-templates select="pkd:MeasureUnitQualifierName"/>
			<xsl:text> </xsl:text>
			<xsl:apply-templates select="pkd:MeasureUnitQualifierCode"/>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:CustomsPersonDetails -->
	<xsl:template match="pkd:CustomsPerson">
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
			<xsl:if test="RUScat_ru:LNP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ЛНП должностного лица таможенного органа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:LNP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:CustomsCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код таможенного органа, указанный на оттиске ЛНП</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:CustomsCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа pkd:DTListType -->
	<xsl:template match="pkd:DTList">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:if test="position()!=1"><br/></xsl:if>
		<xsl:if test="pkd:DTRegNum">
			<xsl:text>№ ДТ: </xsl:text>
			<xsl:apply-templates select="pkd:DTRegNum">
				<xsl:with-param name="wdth" select="$w"/>
			</xsl:apply-templates>
		</xsl:if>
		<xsl:if test="pkd:ProccessId">
			<xsl:text> ИД процедуры: </xsl:text>
			<xsl:apply-templates select="pkd:ProccessId"/>
		</xsl:if>
		<xsl:if test="pkd:GoodsNumeric">
			<br/>
			<xsl:text>№№ товаров: </xsl:text>
			<xsl:for-each select="pkd:GoodsNumeric">
				<xsl:if test="position()!=1">
					<xsl:text>, </xsl:text>
				</xsl:if>
				<xsl:apply-templates select="."/>
			</xsl:for-each>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа pkd:DTListUType -->
	<xsl:template match="pkd:DTListU">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер ДТ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="pkd:DTRegNum"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ИД процедуры декларирования</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="pkd:ProccessId"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код изменений гр 45а общая</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="pkd:ChangeCode">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</td>
				</tr>
			</table>
			<xsl:if test="pkd:NotTypicalDT">
				<div class="title marg-top">Не типичные корректировки ДТ в целом</div>
				<table>
					<tbody>
						<tr>
							<td class="graphMain bordered">Номер графы ДТ</td>
							<td class="graphMain bordered">Порядковые номера строк (для граф ДТ со списком)</td>
							<td class="graphMain bordered">Код вида платежа</td>
							<td class="graphMain bordered">Имя ошибочного узла/элемента/атрибута </td>
							<td class="graphMain bordered">Ранее указанное значение</td>
							<td class="graphMain bordered">Верное значение</td>
							<td class="graphMain bordered">Описание причин корректировки</td>
							<!--td class="graphMain bordered">Код изменений гр 45а (общая или товарная)</td-->
							<td class="graphMain bordered">Xpath к ошибочному узлу/элементу/атрибуту</td>
							<td class="graphMain bordered">Признак требования удаления элемента</td>
						</tr>
						<xsl:apply-templates select="pkd:NotTypicalDT">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="pkd:GoodsNumeric">
				<xsl:apply-templates select="pkd:GoodsNumeric" mode="mode1">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа pkd:DTSListUType -->
	<xsl:template match="pkd:DTSListUType">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер ДТ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="pkd:DTRegNum"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ИД процедуры декларирования</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="pkd:ProccessId"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер метода</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="pkd:MethodNumberCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер базового метода</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="pkd:BaseMethodNumberCode"/>
					</td>
				</tr>
			</table>
			<xsl:if test="pkd:NotTypicalDT">
				<div class="title marg-top">Не типичные корректировки ДТ в целом</div>
				<table>
					<tbody>
						<tr>
							<td class="graphMain bordered">Номер графы ДТ</td>
							<td class="graphMain bordered">Порядковые номера строк (для граф ДТ со списком)</td>
							<td class="graphMain bordered">Код вида платежа</td>
							<td class="graphMain bordered">Имя ошибочного узла/элемента/атрибута </td>
							<td class="graphMain bordered">Ранее указанное значение</td>
							<td class="graphMain bordered">Верное значение</td>
							<td class="graphMain bordered">Описание причин корректировки</td>
							<!--td class="graphMain bordered">Код изменений гр 45а (общая или товарная)</td-->
							<td class="graphMain bordered">Xpath к ошибочному узлу/элементу/атрибуту</td>
							<td class="graphMain bordered">Признак требования удаления элемента</td>
						</tr>
						<xsl:apply-templates select="pkd:NotTypicalDT">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="pkd:GoodsNumeric">
				<xsl:apply-templates select="pkd:GoodsNumeric" mode="mode1">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="pkd:DTRegNum">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:apply-templates select="cat_ru:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="cat_ru:RegistrationDate" mode="russian_date_gtd"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="cat_ru:GTDNumber"/>
	</xsl:template>
	<!-- Шаблон для типа pkd:GoodsType -->
	<xsl:template match="pkd:Goods">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:NumPP"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:TNVEDCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:OriginCountry"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:OriginCountrySign" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="pkd:Preferencii">
						<xsl:apply-templates select="pkd:Preferencii">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:GrossWeightQuantity" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:NetWeightQuantity" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="pkd:SupplementaryGoodsQuantity">
						<xsl:apply-templates select="pkd:SupplementaryGoodsQuantity">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="pkd:FullPartialPayFree='0'">
							<xsl:text>полное освобождение</xsl:text>
						</xsl:when>
						<xsl:when test="pkd:FullPartialPayFree='1'">
							<xsl:text>частичное освобождение</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="pkd:FullPartialPayFree"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:TemporaryStorageImportMounth"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:CustomsCost" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="pkd:Cost">
						<xsl:apply-templates select="pkd:Cost">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<xsl:if test="pkd:IdenticalGoods">
					<table>
						<tbody>
							<tr>
								<td class="graphMain bordered">Стоимость сделки с идентичными/однородными товарами в рублях</td>
								<td class="graphMain bordered">Количество идентичных/однородных товаров</td>
								<td class="graphMain bordered">Количество декларируемых товаров</td>
								<td class="graphMain bordered">Причина, по которой предшествующие методы определения стоимости не применимы</td>
								<td class="graphMain bordered">Номер ДТ на идентичные/однородные товары</td>
								<td class="graphMain bordered">Порядковый номер идентичного/однородного товара в ДТ</td>
							</tr>
							<xsl:apply-templates select="pkd:IdenticalGoods">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</tbody>
					</table>
				</xsl:if>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:MethodNumberCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:BaseMethodNumberCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:RatioCustomsCost" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:TobaccoMax" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:QuantityPack"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:Concentration" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<!--xsl:if test="pkd:RateChoice">
						<xsl:apply-templates select="pkd:RateChoice">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if-->
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:ChangeCode">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="pkd:GRNumeric">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:DTList">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
			</tr>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа pkd:GoodsListType -->
	<xsl:template match="pkd:GoodsNumeric" mode="mode1">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top">Порядковые номера корректируемых товаров</div>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Порядковый номер товара ДТ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="pkd:GoodNum"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер метода</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="pkd:MethodNumberCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер базового метода</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="pkd:BaseMethodNumberCode"/>
					</td>
				</tr>
			</table>
			<xsl:if test="pkd:NotTypicalGood">
				<table>
					<tbody>
						<tr>
							<td class="graphMain bordered">Номер графы ДТ</td>
							<td class="graphMain bordered">Порядковые номера строк (для граф ДТ со списком)</td>
							<td class="graphMain bordered">Код вида платежа</td>
							<td class="graphMain bordered">Имя ошибочного узла/элемента/атрибута </td>
							<td class="graphMain bordered">Ранее указанное значение</td>
							<td class="graphMain bordered">Верное значение</td>
							<td class="graphMain bordered">Описание причин корректировки</td>
							<!--td class="graphMain bordered">Код изменений гр 45а (общая или товарная)</td-->
							<td class="graphMain bordered">Xpath к ошибочному узлу/элементу/атрибуту</td>
							<td class="graphMain bordered">Признак требования удаления элемента</td>
						</tr>
						<xsl:apply-templates select="pkd:NotTypicalGood">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа pkd:UnTypicalType -->
	<xsl:template match="pkd:NotTypicalDT">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<tr valign="top">
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:GRNum"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="pkd:ListNumeric">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:PaymentModeCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:ErrElement"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:ErrorValue"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:CorrectValue"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:Description"/>
				</td>
				<!--td class="graphMain bordered">
					<xsl:apply-templates select="pkd:ChangeCode">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td-->
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:XpathElement"/>
				</td>
				<td class="graphMain bordered" style="word-break: break-all;">
					<xsl:choose>
						<xsl:when test="pkd:Remove='1' or pkd:Remove='t' or pkd:Remove='true'">Удаление</xsl:when>
						<xsl:otherwise>
							<xsl:apply-templates select="pkd:Remove"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
			</tr>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа pkd:UnTypicalType -->
	<xsl:template match="pkd:NotTypicalGood">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr valign="top">
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:GRNum"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="pkd:ListNumeric">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:PaymentModeCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:ErrElement"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:ErrorValue"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:CorrectValue"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:Description"/>
				</td>
				<!--td class="graphMain bordered">
					<xsl:apply-templates select="pkd:ChangeCode">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td-->
				<td class="graphMain bordered">
					<xsl:apply-templates select="pkd:XpathElement"/>
				</td>
				<td class="graphMain bordered" style="word-break: break-all;">
					<xsl:choose>
						<xsl:when test="pkd:Remove='1' or pkd:Remove='t' or pkd:Remove='true'">Удаление</xsl:when>
						<xsl:otherwise>
							<xsl:apply-templates select="pkd:Remove"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:CUPreferenciiType -->
	<xsl:template match="pkd:Preferencii">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<xsl:for-each select="*">
				<xsl:if test="position()!=1">/</xsl:if>
				<xsl:apply-templates select="."/>
			</xsl:for-each>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа pkd:CustomsPaymentCalculationType -->
	<xsl:template match="pkd:RateChoice">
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
					<xsl:apply-templates select="catESAD_cu:TaxBase" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:TaxBaseCurrencyCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:TaxBaseTNVEDQualifierCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:Rate" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="catESAD_cu:RateTypeCode='адвалорная'">
							<xsl:text>«%»</xsl:text>
						</xsl:when>
						<xsl:when test="catESAD_cu:RateTypeCode='РК'">
							<xsl:text>«S»</xsl:text>
						</xsl:when>
						<xsl:when test="catESAD_cu:RateTypeCode='специфическая'">
							<xsl:text>«*»</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="catESAD_cu:RateTypeCode"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:RateCurrencyCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:RateTNVEDQualifierCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:WeightingFactor" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="catESAD_cu:ComparisonOperationsSign='1'">
							<xsl:text>меньше</xsl:text>
						</xsl:when>
						<xsl:when test="catESAD_cu:ComparisonOperationsSign='2'">
							<xsl:text>больше</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="catESAD_cu:ComparisonOperationsSign"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:Rate2" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="catESAD_cu:RateTypeCode2='адвалорная'">
							<xsl:text>«%»</xsl:text>
						</xsl:when>
						<xsl:when test="catESAD_cu:RateTypeCode2='РК'">
							<xsl:text>«S»</xsl:text>
						</xsl:when>
						<xsl:when test="catESAD_cu:RateTypeCode2='специфическая'">
							<xsl:text>«*»</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="catESAD_cu:RateTypeCode2"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:RateCurrencyCode2"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:RateTNVEDQualifierCode2"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:WeightingFactor2" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:OperationsSign"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:Rate3" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="catESAD_cu:RateTypeCode3='адвалорная'">
							<xsl:text>«%»</xsl:text>
						</xsl:when>
						<xsl:when test="catESAD_cu:RateTypeCode3='специфическая'">
							<xsl:text>«*»</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="catESAD_cu:RateTypeCode3"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:RateCurrencyCode3"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:RateTNVEDQualifierCode3"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:WeightingFactor3" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="catESAD_cu:ComparisonResult='true' or catESAD_cu:ComparisonResult='1'">
							<xsl:text>ДА</xsl:text>
						</xsl:when>
						<xsl:when test="catESAD_cu:ComparisonResult='false' or catESAD_cu:ComparisonResult='0'">
							<xsl:text>НЕТ</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="catESAD_cu:ComparisonResult"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:RateUseDate" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:PaymentCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:NumberDays"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:NumberStages"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:NumberMonths"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:TariffRate" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:LineNumber" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:NumberGroup"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="catESAD_cu:PrecedingDocumentGoodsNumeric"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="pkd:GoodsDescription">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="pkd:WeightType='1'">
							<xsl:text>вес НЕТТО</xsl:text>
						</xsl:when>
						<xsl:when test="pkd:WeightType='2'">
							<xsl:text>чистый вес НЕТТО</xsl:text>
						</xsl:when>
						<xsl:when test="pkd:WeightType='3'">
							<xsl:text>вес БРУТТО</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="pkd:WeightType"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа pkd:ShipmentType -->
	<xsl:template match="pkd:Shipment">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="pkd:Typical">
				<div class="title marg-top">Типовые корректировки сведений</div>
				<div>
					<xsl:apply-templates select="pkd:Typical">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="pkd:DTListU">
				<div class="title marg-top">Не типичные корректировки ДТ</div>
				<xsl:for-each select="pkd:DTListU">
					<xsl:apply-templates select=".">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</xsl:for-each>
			</xsl:if>
			<xsl:if test="pkd:DTSListUType">
				<div class="title marg-top">Не типичные корректировки ДТС</div>
				<xsl:for-each select="pkd:DTSListUType">
					<xsl:apply-templates select=".">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</xsl:for-each>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:SupplementaryQuantityType -->
	<xsl:template match="pkd:SupplementaryGoodsQuantity">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:apply-templates select="cat_ru:GoodsQuantity" mode="translate_number"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="cat_ru:MeasureUnitQualifierName"/>
		<xsl:text> </xsl:text>
		<xsl:if test="cat_ru:MeasureUnitQualifierCode">
			<xsl:text> (</xsl:text>
			<xsl:apply-templates select="cat_ru:MeasureUnitQualifierCode"/>
			<xsl:text>)</xsl:text>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа pkd:TypicalType -->
	<xsl:template match="pkd:Typical">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top">Скорректированные сведения о товаре</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Порядковый номер позиции корректировки</td>
						<td class="graphMain bordered">Код товара по ТН ВЭД ЕАЭС</td>
						<td class="graphMain bordered">Код страны происхождения товара</td>
						<td class="graphMain bordered">Признак страны происхождения - коэффициент, применяющийся к базовой ставке ввозной таможенной пошлины (0; 1; 0.75; 2)</td>
						<td class="graphMain bordered">Преференции (виды льгот)</td>
						<td class="graphMain bordered">Вес товара, брутто (кг). Гр. 35</td>
						<td class="graphMain bordered">Вес товара, нетто (кг). Гр.38</td>
						<td class="graphMain bordered">Количество товара в дополнительной единице измерения. Гр.41</td>
						<td class="graphMain bordered">Отметка о полном/частичном условном освобождении от уплаты таможенных пошлин, налогов при временном ввозе (допуске)</td>
						<td class="graphMain bordered">Количество полных и неполных месяцев временного ввоза</td>
						<td class="graphMain bordered">Таможенная стоимость товара. Гр.45</td>
						<td class="graphMain bordered">Скорректированная цена товара</td>
						<td class="graphMain bordered">Стоимость однородных товаров</td>
						<td class="graphMain bordered">Номер метода</td>
						<td class="graphMain bordered">Номер базового метода </td>
						<td class="graphMain bordered">Процент корректировки таможенной стоимости,  включая отрицательные значения</td>
						<td class="graphMain bordered">Максимальная розничная цена упаковки табачных изделий</td>
						<td class="graphMain bordered">Количество сигарет в упаковке</td>
						<td class="graphMain bordered">Процент содержания этилового спирта</td>
						<td class="graphMain bordered">Выбранные для товара ставки</td>
						<td class="graphMain bordered">Код изменений гр 45а в товаре КДТ</td>
						<td class="graphMain bordered">Перечень граф ДТ, подлежащих корректировке</td>
						<td class="graphMain bordered">Перечень типично корректируемых ДТ</td>
					</tr>
					<xsl:for-each select="pkd:Goods">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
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
	<xsl:template name="gtd_date">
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
	<xsl:template name="russian_date_gtd">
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
	<xsl:template name="russian_time">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,3,1)=':' and substring($dateIn,6,1)=':'">
				<xsl:value-of select="substring($dateIn, 1, 8)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="//*[local-name()='ProtoKDT']//*" priority="-1">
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
			<xsl:call-template name="russian_date_time">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="russian_time">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_time">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="russian_date_gtd">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date_gtd">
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
