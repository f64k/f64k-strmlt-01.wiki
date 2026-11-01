<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:eti="urn:customs.ru:Information:CustomsDocuments:ExemptionTaxInfo:5.24.0">
	<!-- Шаблон для типа ExemptionTaxInfoType -->
	<xsl:template match="eti:ExemptionTaxInfo">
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
										<b>Сведения о документах, установливающих количественные или стоимостные ограничения на свободное перемещение товаров через таможенную границу и их исполнении</b>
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
                <xsl:apply-templates select="cat_ru:DocumentID" />
              </td>
            </tr>
          </table>
          <xsl:if test="cat_ru:RefDocumentID">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="cat_ru:RefDocumentID" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="cat_ru:INNSign">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">ИНН владельца МЧД</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="cat_ru:INNSign" />
                </td>
              </tr>
            </table>
          </xsl:if>
          <xsl:if test="cat_ru:MCD_ID">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Единый регистрационный номер доверенности в формате МЧД</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:apply-templates select="cat_ru:MCD_ID" />
                </td>
              </tr>
            </table>
          </xsl:if-->
					<xsl:if test="eti:DocNumber">
						<div class="title marg-top">Номер и дата документа</div>
						<div>
							<xsl:apply-templates select="eti:DocNumber">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата начала действия</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="eti:ActionBegin" mode="russian_date"/>
							</td>
						</tr>
					</table>
					<xsl:if test="eti:ActionEnd">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дата окончания действия</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="eti:ActionEnd" mode="russian_date"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Направление перемещения</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="eti:Direction"/>
							</td>
						</tr>
					</table>
					<xsl:if test="eti:DocumentType">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Тип документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="eti:DocumentType"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="eti:DocRegistration">
						<div class="title marg-top">Регистрационный номер и дата документа</div>
						<div>
							<xsl:apply-templates select="eti:DocRegistration">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="eti:DocumentDescription">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Описание документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="eti:DocumentDescription"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="eti:Agreement">
						<div class="title marg-top">Сведения о соглашении</div>
						<div>
							<xsl:apply-templates select="eti:Agreement">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="eti:CustomsCode">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Ограничения по кодам ТО</td>
								<td class="graphMain value" style="width:50%">
									<xsl:for-each select="eti:CustomsCode">
										<xsl:value-of select="."/>
										<xsl:if test="position()!=last()">
											<xsl:text>, </xsl:text>
										</xsl:if>
									</xsl:for-each>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="eti:Sender">
						<div class="title marg-top">Отправитель</div>
						<div>
							<xsl:apply-templates select="eti:Sender">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="eti:Recipient">
						<div class="title marg-top">Получатель</div>
						<div>
							<xsl:apply-templates select="eti:Recipient">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="eti:AccreditCust">
						<div class="title marg-top">Уполномоченное лицо в ФТС</div>
						<div>
							<xsl:apply-templates select="eti:AccreditCust">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="eti:AccreditDep">
						<div class="title marg-top">Уполномоченное лицо в ведомстве</div>
						<div>
							<xsl:apply-templates select="eti:AccreditDep">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<div class="title marg-top">Квотируемое количество/сумма</div>
					<table class="bordered">
						<tbody>
							<tr class="title">
								<td class="graphMain bordered">Номер позиции товара в перечне (списке)</td>
								<td class="graphMain bordered">Категория льготы</td>
								<td class="graphMain bordered">Код льготы</td>
								<td class="graphMain bordered">Код товара по ТН ВЭД ЕАЭС</td>
								<td class="graphMain bordered">Наименование товара по ТН ВЭД ЕАЭС</td>
								<td class="graphMain bordered">Наименование товара</td>
								<td class="graphMain bordered">Остаток квоты</td>
								<td class="graphMain bordered">Размер квоты</td>
							</tr>
							<xsl:for-each select="eti:QuotaInfo">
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
	<!-- Шаблон для типа eti:AccreditFaceType -->
	<xsl:template match="eti:AccreditCust">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ФИО уполномоченного лица</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="eti:AccreditFIO"/>
					</td>
				</tr>
			</table>
			<xsl:if test="eti:AccreditPost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Должность уполномоченного лица</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="eti:AccreditPost"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа eti:AccreditFaceType -->
	<xsl:template match="eti:AccreditDep">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ФИО уполномоченного лица</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="eti:AccreditFIO"/>
					</td>
				</tr>
			</table>
			<xsl:if test="eti:AccreditPost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Должность уполномоченного лица</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="eti:AccreditPost"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа eti:AgreementType -->
	<xsl:template match="eti:Agreement">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="eti:AgreementNumber">
				<div class="title marg-top">Номер и дата соглашения</div>
				<div>
					<xsl:apply-templates select="eti:AgreementNumber">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="eti:AgreementCountryAlpha2">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код страны alpha-2 (две буквы латинского алфавита) страны соглашения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="eti:AgreementCountryAlpha2"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="eti:AgreementCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код соглашения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="eti:AgreementCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование соглашения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="eti:AgreementName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="eti:Custom">
				<div class="title marg-top">ТО соглашения</div>
				<div>
					<xsl:apply-templates select="eti:Custom">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="eti:AgreementNumber">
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
	<!-- Шаблон для типа cat_ru:CustomsType -->
	<xsl:template match="eti:Custom">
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
	<!-- Шаблон для типа RUScat_ru:DocBaseV4Type -->
	<xsl:template match="eti:DocNumber">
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
			<xsl:if test="RUScat_ru:DocKindCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код вида документа в соответствии с классификатором видов документов и сведений, используемых при таможенном декларировании</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:DocKindCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="eti:DocRegistration">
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
	<!-- Шаблон для типа eti:QuotaGoodsType -->
	<xsl:template match="eti:QuotaInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="eti:Position"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="eti:BenefitCategory"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="eti:BenefitCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="eti:QuotaGoodsCode">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="eti:QuotaGoodsTNVEDName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="eti:QuotaGoodsName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="eti:QuotaRemaining">
						<xsl:apply-templates select="eti:QuotaRemaining">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="eti:QuotaSize">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
			</tr>
		<!--/div-->
	</xsl:template>
	<xsl:template match="eti:QuotaSize|eti:QuotaRemaining">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:if test="eti:QuotaQuantity">
			<xsl:apply-templates select="eti:QuotaQuantity"/>
			<xsl:text> КГ</xsl:text>
		</xsl:if>
		<xsl:if test="eti:QuotaQuantityDEI">
			<br/>
			<xsl:text>ДЕИ: </xsl:text>
			<xsl:apply-templates select="eti:QuotaQuantityDEI" mode="quantity"/>
		</xsl:if>
		<xsl:if test="eti:QuotaSumma">
			<xsl:text>Сумма: </xsl:text>
			<xsl:apply-templates select="eti:QuotaSumma"/>
			<xsl:text> РУБ</xsl:text>
		</xsl:if>
	</xsl:template>
	<xsl:template match="*" mode="quantity">
		<xsl:apply-templates select="cat_ru:GoodsQuantity"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="cat_ru:MeasureUnitQualifierName"/>
		<xsl:if test="cat_ru:MeasureUnitQualifierCode">
			<xsl:text> (</xsl:text>
			<xsl:apply-templates select="cat_ru:MeasureUnitQualifierCode"/>
			<xsl:text>)</xsl:text>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа eti:SenderRecipientType -->
	<xsl:template match="eti:Recipient">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="eti:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="eti:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="eti:KPP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">КПП</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="eti:KPP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование отправителя/получателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="eti:Name"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Адрес отправителя/получателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="eti:Address"/>
					</td>
				</tr>
			</table>
			<xsl:if test="eti:AdditionalInfo">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дополнительная информация об отправителе/получателе</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="eti:AdditionalInfo"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа eti:SenderRecipientType -->
	<xsl:template match="eti:Sender">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="eti:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="eti:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="eti:KPP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">КПП</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="eti:KPP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование отправителя/получателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="eti:Name"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Адрес отправителя/получателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="eti:Address"/>
					</td>
				</tr>
			</table>
			<xsl:if test="eti:AdditionalInfo">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дополнительная информация об отправителе/получателе</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="eti:AdditionalInfo"/>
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
	<xsl:template match="//*[local-name()='ExemptionTaxInfo']//*" priority="-1">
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
