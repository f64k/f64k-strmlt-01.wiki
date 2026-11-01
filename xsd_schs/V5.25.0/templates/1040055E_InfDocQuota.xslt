<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_crd="urn:customs.ru:CardCommonAggregateTypes:5.21.0" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:infdq="urn:customs.ru:Information:ELSDocuments:InfDocQuota:5.25.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0">
	<!-- Шаблон для типа InfDocQuotaType -->
	<xsl:template match="infdq:InfDocQuota">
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
										<b>Сведения о документах, устанавливающих количественные или стоимостные ограничения на свободное перемещение товаров через таможенную границу, и их исполнении</b>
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
          </xsl:if-->
					<xsl:if test="infdq:DocNumber">
						<div class="title marg-top">Номер и дата документа</div>
						<div>
							<xsl:apply-templates select="infdq:DocNumber">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата начала действия</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="infdq:ActionBegin" mode="russian_date"/>
							</td>
						</tr>
					</table>
					<xsl:if test="infdq:ActionEnd">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дата окончания действия</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="infdq:ActionEnd" mode="russian_date"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Направление перемещения</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="infdq:Direction"/>
							</td>
						</tr>
					</table>
					<xsl:if test="infdq:DocRegistration">
						<div class="title marg-top">Регистрационный номер и дата документа</div>
						<div>
							<xsl:apply-templates select="infdq:DocRegistration">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="infdq:Agreement">
						<div class="title marg-top">Сведения о соглашении</div>
						<div>
							<xsl:apply-templates select="infdq:Agreement">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="infdq:Sender">
						<div class="title marg-top">Отправитель</div>
						<div>
							<xsl:apply-templates select="infdq:Sender">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="infdq:Recipient">
						<div class="title marg-top">Получатель</div>
						<div>
							<xsl:apply-templates select="infdq:Recipient">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="infdq:AccreditCust">
						<div class="title marg-top">Уполномоченное лицо в ФТС</div>
						<div>
							<xsl:apply-templates select="infdq:AccreditCust">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="infdq:AccreditDep">
						<div class="title marg-top">Уполномоченное лицо в ведомстве</div>
						<div>
							<xsl:apply-templates select="infdq:AccreditDep">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<div class="title marg-top">Квотируемое количество/сумма</div>
					<table class="bordered">
						<tbody>
							<tr class="title">
								<td class="graphMain bordered">Номер<br/>позиции<br/>товара<br/>в перечне<br/>(списке)</td>
								<td class="graphMain bordered">Код товара<br/>по ТН ВЭД ЕАЭС</td>
								<td class="graphMain bordered">Краткое<br/>наименование<br/>товара</td>
								<td class="graphMain bordered">Размер<br/>квоты</td>
								<td class="graphMain bordered">Исполнение<br/>квоты<br/>по документу</td>
							</tr>
							<xsl:for-each select="infdq:QuotaInfo">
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
	<!-- Шаблон для типа infdq:AccreditFaceType -->
	<xsl:template match="infdq:AccreditCust">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ФИО уполномоченного лица</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="infdq:AccreditFIO"/>
					</td>
				</tr>
			</table>
			<xsl:if test="infdq:AccreditPost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Должность уполномоченного лица</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="infdq:AccreditPost"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа infdq:AccreditFaceType -->
	<xsl:template match="infdq:AccreditDep">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ФИО уполномоченного лица</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="infdq:AccreditFIO"/>
					</td>
				</tr>
			</table>
			<xsl:if test="infdq:AccreditPost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Должность уполномоченного лица</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="infdq:AccreditPost"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа infdq:AgreementType -->
	<xsl:template match="infdq:Agreement">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="infdq:AgreementNumber">
				<div class="title marg-top">Номер и дата соглашения</div>
				<div>
					<xsl:apply-templates select="infdq:AgreementNumber">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="infdq:AgreementCountryAlpha2">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="infdq:AgreementCountryAlpha2"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="infdq:AgreementCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код соглашения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="infdq:AgreementCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование соглашения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="infdq:AgreementName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="infdq:Custom">
				<div class="title marg-top">ТО соглашения</div>
				<div>
					<xsl:apply-templates select="infdq:Custom">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="infdq:AgreementNumber">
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
	<xsl:template match="infdq:Custom">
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
	<!-- Шаблон для типа infdq:DeclNumberType -->
	<xsl:template match="infdq:DeclExecution">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:text>Документ: </xsl:text>
		<xsl:apply-templates select="*[local-name() = 'CustomsCode']"/><xsl:text>/</xsl:text><xsl:apply-templates select="*[local-name() = 'RegistrationDate']" mode="gtd_number_date"/><xsl:text>/</xsl:text><xsl:apply-templates select="*[local-name() = 'GTDNumber']"/>
		<br/>
		<xsl:text>Товар:</xsl:text>
		<xsl:text> № </xsl:text>
		<xsl:apply-templates select="infdq:GoodsNumber"/>
		<xsl:text>. </xsl:text>
		<xsl:apply-templates select="infdq:GoodsName"/>
		<xsl:if test="infdq:Preference">
			<br/>
			<xsl:text>Преференция: </xsl:text>
			<xsl:apply-templates select="infdq:Preference"/>
		</xsl:if>
		<br/>
		<xsl:text>Дата исполнения: </xsl:text>
		<xsl:apply-templates select="infdq:Perfdate" mode="russian_date"/>
		
	</xsl:template>
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="infdq:DocNumber">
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
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="infdq:DocRegistration">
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
	<!-- Шаблон для типа infdq:QuotaExecutionType -->
	<xsl:template match="infdq:QuotaExecution">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:if test="position() != 1"><br/><br/></xsl:if>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered"-->
					<xsl:apply-templates select="infdq:CurrentQuotaExecution">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				<!--/td>
				<td class="graphMain bordered"-->
					<xsl:if test="infdq:DeclExecution">
						<br/>
						<xsl:apply-templates select="infdq:DeclExecution">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				<!--/td>
			</tr>
		</div-->
	</xsl:template>
	<!-- Шаблон для типа infdq:QuotaGoodsType -->
	<xsl:template match="infdq:QuotaInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
		<tr>
			<td class="graphMain bordered">
				<xsl:apply-templates select="infdq:Position"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="infdq:QuotaGoodsCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="infdq:QuotaGoodsName"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="infdq:QuotaSize">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</td>
			<td class="graphMain bordered">
				<xsl:if test="infdq:QuotaExecution">
					<xsl:apply-templates select="infdq:QuotaExecution">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</xsl:if>
			</td>
		</tr>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа infdq:QuotaSizeType -->
	<xsl:template match="infdq:QuotaSize|infdq:CurrentQuotaExecution">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;" /-->
		<xsl:apply-templates select="infdq:QuotaQuantity"/>
		<xsl:apply-templates select="infdq:QuotaQuantityDEI"/>
		<xsl:apply-templates select="infdq:QuotaSumma"/>
	</xsl:template>
	<xsl:template match="infdq:QuotaQuantityDEI">
		<br/>
		<xsl:text>ДЕИ: </xsl:text>
		<xsl:apply-templates select="*[local-name() = 'GoodsQuantity']"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="*[local-name() = 'MeasureUnitQualifierName']"/>
		<xsl:if test="*[local-name() = 'MeasureUnitQualifierCode']">
			<xsl:text> (</xsl:text>
			<xsl:apply-templates select="*[local-name() = 'MeasureUnitQualifierCode']"/>
			<xsl:text>)</xsl:text>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа infdq:SenderRecipientType -->
	<xsl:template match="infdq:Recipient">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование отправителя/получателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="infdq:Name"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Адрес отправителя/получателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="infdq:Address"/>
					</td>
				</tr>
			</table>
			<xsl:if test="infdq:AdditionalInfo">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дополнительная информация об отправителе/получателе</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="infdq:AdditionalInfo"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа infdq:SenderRecipientType -->
	<xsl:template match="infdq:Sender">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование отправителя/получателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="infdq:Name"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Адрес отправителя/получателя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="infdq:Address"/>
					</td>
				</tr>
			</table>
			<xsl:if test="infdq:AdditionalInfo">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дополнительная информация об отправителе/получателе</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="infdq:AdditionalInfo"/>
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
	<xsl:template name="gtd_number_date">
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
	<xsl:template match="//*[local-name()='InfDocQuota']//*" priority="-1">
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
	<xsl:template match="*" mode="gtd_number_date">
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
