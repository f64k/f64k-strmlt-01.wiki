<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:dge_res="urn:customs.ru:Information:SQDocuments:FtsDtGoodsEaesImportRes:5.24.0">
	<!-- Шаблон для типа FtsDtGoodsEaesImportResType -->
	<xsl:template match="dge_res:FtsDtGoodsEaesImportRes">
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
				<!--div class="page" style="width: {$w}mm;"-->
				<div class="page">
					<table>
						<tbody>
							<tr>
								<td align="center" class="title">
									<font size="4">
										<b>Ответ на запрос на предоставление уведомлений о передаче деклараций на импортные товары, подлежащие прослеживаемости, и выпущенные на территории другого государства ЕАЭС перед ввозом на территорию РФ, регламентный режим</b>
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
					<div class="title marg-top">Сведения из ДТ, о передаче деклараций на импортные товары, подлежащие прослеживаемости, и выпущенные на территории другого государства ЕАЭС перед ввозом на территорию РФ, регламентный режим</div>
					<table class="bordered">
						<tbody>
							<tr class="title">
								<td class="graphMain bordered" rowspan="2">Код страны отправителя</td>
								<td class="graphMain bordered" rowspan="2">Идентификационный код (номер) отправителя</td>
								<td class="graphMain bordered" rowspan="2">Наименование отправителя</td>
								<td class="graphMain bordered" rowspan="2">Юридический адрес или адрес регистрации отправителя</td>
								<td class="graphMain bordered" rowspan="2">Код страны назначения</td>
								<td class="graphMain bordered" rowspan="2">Идентификационный код (номер) получателя</td>
								<td class="graphMain bordered" rowspan="2">КПП получателя</td>
								<td class="graphMain bordered" rowspan="2">Наименование получателя</td>
								<td class="graphMain bordered" rowspan="2">Юридический адрес или адрес регистрации получателя</td>
								<td class="graphMain bordered" rowspan="2">Регистрационный номер транзитной декларации</td>
								<td class="graphMain bordered" rowspan="2">Порядковый номер товара в соответствии с транзитной декларацией</td>
								<td class="graphMain bordered" rowspan="2">Наименование товара в соответствии с транзитной  декларацией</td>
								<td class="graphMain bordered" rowspan="2">Количество товара в соответствии с транзитной декларацией</td>
								<td class="graphMain bordered" rowspan="2">Код дополнительной единицы измерения товара в соответствии с  транзитной декларацией</td>
								<td class="graphMain bordered" rowspan="2">Количество товара в дополнительной единице измерения (если в соответствии с Единым таможенным тарифом ЕАЭС в отношении декларируемого товара применяется дополнительная единица измерения)</td>
								<td class="graphMain bordered" rowspan="2">Регистрационный номер декларации на товары, в соответствии с которой товары помещены под таможенную процедуру выпуска для внутреннего потребления</td>
								<td class="graphMain bordered" colspan="3">Сведения о пунктах назначения (доставки, разгрузки) товара находящихся на территории государств-членов в соответствии с сопроводительными документами (при наличии)</td>
								<td class="graphMain bordered" rowspan="2">Стоимость товара</td>
								<td class="graphMain bordered" rowspan="2">Код товара по ТН ВЭД ЕАЭС</td>
								<td class="graphMain bordered" rowspan="2">Код единицы измерения товара (в соответствии с  перечнем)</td>
								<td class="graphMain bordered" rowspan="2">Порядковый номер товара в ДТ</td>
								<td class="graphMain bordered" rowspan="2">Дата и регистрационный номер акта инвентаризации (при наличии)</td>
								<td class="graphMain bordered" rowspan="2">Порядковый номер товара в соответствии с актом интвентаризации (при наличии)</td>
								<td class="graphMain bordered" rowspan="2">Код валюты договора</td>
								<td class="graphMain bordered" rowspan="2">Цена товара в валюте договора</td>
							</tr>
							<tr class="title">
								<td class="graphMain bordered">Сведения о месте и стране перегрузки</td>
								<td class="graphMain bordered">Сведения об органе назначения</td>
								<td class="graphMain bordered">Реквизиты сопроводительного документа</td>
							</tr>
							<xsl:for-each select="dge_res:Row">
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
	<!-- Шаблон для типа dge_res:RowType -->
	<xsl:template match="dge_res:Row">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
		<xsl:variable name="rowspan">
			<xsl:choose>
				<xsl:when test="count(dge_res:StateInfo) &gt; 1"><xsl:value-of select="count(dge_res:StateInfo)"/></xsl:when>
				<xsl:otherwise>1</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
			<tr>
				<td class="graphMain bordered" rowspan="{$rowspan}">
					<xsl:value-of select="dge_res:SendCoCode"/>
				</td>
				<td class="graphMain bordered" rowspan="{$rowspan}">
					<xsl:value-of select="dge_res:SendIdentKod"/>
				</td>
				<td class="graphMain bordered" rowspan="{$rowspan}">
					<xsl:value-of select="dge_res:SendName"/>
				</td>
				<td class="graphMain bordered" rowspan="{$rowspan}">
					<xsl:for-each select="dge_res:SendLegalAdr">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered" rowspan="{$rowspan}">
					<xsl:value-of select="dge_res:CodeCoDestin"/>
				</td>
				<td class="graphMain bordered" rowspan="{$rowspan}">
					<xsl:value-of select="dge_res:RecipiCode"/>
				</td>
				<td class="graphMain bordered" rowspan="{$rowspan}">
					<xsl:value-of select="dge_res:RecipKpp"/>
				</td>
				<td class="graphMain bordered" rowspan="{$rowspan}">
					<xsl:value-of select="dge_res:RecipName"/>
				</td>
				<td class="graphMain bordered" rowspan="{$rowspan}">
					<xsl:for-each select="dge_res:RecipLegalAdr">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered" rowspan="{$rowspan}">
					<xsl:value-of select="dge_res:RegnumTranzitDeclar"/>
				</td>
				<td class="graphMain bordered" rowspan="{$rowspan}">
					<xsl:value-of select="dge_res:SernumGoodsTranzitDeclar"/>
				</td>
				<td class="graphMain bordered" rowspan="{$rowspan}">
					<xsl:for-each select="dge_res:LegalNameGTD">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered" rowspan="{$rowspan}">
					<xsl:value-of select="translate(dge_res:QuantsGTD, '.', ',')"/>
				</td>
				<td class="graphMain bordered" rowspan="{$rowspan}">
					<xsl:value-of select="dge_res:CodeGoodsAddInfo"/>
				</td>
				<td class="graphMain bordered" rowspan="{$rowspan}">
					<xsl:value-of select="translate(dge_res:QuantGoodsAddInfo, '.', ',')"/>
				</td>
				<td class="graphMain bordered" rowspan="{$rowspan}">
					<xsl:value-of select="dge_res:RegnumDeclarGoods"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="dge_res:StateInfo[1]/dge_res:InfoNameCoTranzit">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="dge_res:StateInfo[1]/dge_res:InfoOrgDestin">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="dge_res:StateInfo[1]/dge_res:DetailsDoc"/>
				</td>
				<td class="graphMain bordered" rowspan="{$rowspan}">
					<xsl:value-of select="translate(dge_res:Price, '.', ',')"/>
				</td>
				<td class="graphMain bordered" rowspan="{$rowspan}">
					<xsl:value-of select="dge_res:CodeTnVedEaec"/>
				</td>
				<td class="graphMain bordered" rowspan="{$rowspan}">
					<xsl:value-of select="dge_res:UnitCode"/>
				</td>
				<td class="graphMain bordered" rowspan="{$rowspan}">
					<xsl:value-of select="dge_res:Numbering"/>
				</td>
				<td class="graphMain bordered" rowspan="{$rowspan}">
					<xsl:value-of select="dge_res:DetailsAktInvent"/>
				</td>
				<td class="graphMain bordered" rowspan="{$rowspan}">
					<xsl:value-of select="dge_res:NumbericAktInvent"/>
				</td>
				<td class="graphMain bordered" rowspan="{$rowspan}">
					<xsl:value-of select="dge_res:CodeCurDog"/>
				</td>
				<td class="graphMain bordered" rowspan="{$rowspan}">
					<xsl:value-of select="translate(dge_res:CurPrice, '.', ',')"/>
				</td>
			</tr>
			<xsl:apply-templates select="dge_res:StateInfo[position() &gt; 1]"/>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа dge_res:StateInfoType -->
	<xsl:template match="dge_res:StateInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<tr>
				<td class="graphMain bordered">
					<xsl:for-each select="dge_res:InfoNameCoTranzit">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="dge_res:InfoOrgDestin">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="dge_res:DetailsDoc"/>
				</td>
			</tr>
		<!--/div-->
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
