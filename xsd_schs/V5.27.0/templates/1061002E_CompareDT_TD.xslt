<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cmtd="urn:customs.ru:Information:CustomsDocuments:CompareDT_TD:5.24.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<!-- Шаблон для типа CompareDT_TDType -->
	<xsl:template match="cmtd:CompareDT_TD">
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
                  font-size: 9pt;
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
										<b>Результат сравнения ДТ и ТД</b>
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
					<xsl:if test="cmtd:Consignee">
						<div class="title marg-top">Получатель в ДТ и ТД</div>
						<table>
							<tbody>
								<tr class="title" align="center">
									<td class="graphMain bordered">№ п/п</td>
									<td class="graphMain bordered">Наименование</td>
									<td class="graphMain bordered">XPath к Наименование</td>
									<td class="graphMain bordered">ИНН</td>
									<td class="graphMain bordered">XPath к ИНН</td>
								</tr>
								<xsl:apply-templates select="cmtd:Consignee">
									<xsl:with-param name="TD_Inv" select="'ТД'"/>
								</xsl:apply-templates>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="cmtd:ConsigneeInv">
						<div class="title marg-top">Получатель в ДТ и инвойсах</div>
						<table>
							<tbody>
								<tr class="title" align="center">
									<td class="graphMain bordered">№ п/п</td>
									<td class="graphMain bordered">Наименование</td>
									<td class="graphMain bordered">XPath к Наименование</td>
									<td class="graphMain bordered">ИНН</td>
									<td class="graphMain bordered">XPath к ИНН</td>
								</tr>
								<xsl:apply-templates select="cmtd:ConsigneeInv">
									<xsl:with-param name="TD_Inv" select="'Инвойс'"/>
									<xsl:with-param name="NeedsFirst" select="'1'"/>
								</xsl:apply-templates>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="cmtd:ConsignorInv">
						<div class="title marg-top">Отправитель в ДТ и инвойсах</div>
						<table>
							<tbody>
								<tr class="title" align="center">
									<td class="graphMain bordered">№ п/п</td>
									<td class="graphMain bordered">Наименование</td>
									<td class="graphMain bordered">XPath к Наименование</td>
									<td class="graphMain bordered">ИНН</td>
									<td class="graphMain bordered">XPath к ИНН</td>
								</tr>
								<xsl:apply-templates select="cmtd:ConsignorInv">
									<xsl:with-param name="TD_Inv" select="'Инвойс'"/>
									<xsl:with-param name="NeedsFirst" select="'1'"/>
								</xsl:apply-templates>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="cmtd:Transport">
						<div class="title marg-top">Транспортные средства</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered" colspan="2">№</td>
									<td class="graphMain bordered">Номер</td>
									<td class="graphMain bordered">XPath к номерy</td>
									<td class="graphMain bordered">Результат сравнения </td>
								</tr>
								<xsl:apply-templates select="cmtd:Transport"/>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="cmtd:Cost">
						<div class="title marg-top">Общая сумма по инвойсу</div>
						<div>
							<xsl:apply-templates select="cmtd:Cost">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="cmtd:Doc44V">
						<div class="title marg-top">Документы гр 44 по видам</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered" rowspan="2">Код вида документа</td>
									<td class="graphMain bordered" colspan="4">Документы гр 44</td>
									<td class="graphMain bordered" rowspan="2">Результат сравнения</td>
								</tr>
								<tr class="title">
									<td class="graphMain bordered"></td>
									<td class="graphMain bordered">Номер документа</td>
									<td class="graphMain bordered">XPath к Номер документа</td>
									<td class="graphMain bordered">Результат сравнения</td>
								</tr>
								<xsl:apply-templates select="cmtd:Doc44V"/>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="cmtd:Country">
						<div class="title marg-top">Страны и условия поставки</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">№</td>
									<td class="graphMain bordered">Номер</td>
									<td class="graphMain bordered">Страна отправления</td>
									<td class="graphMain bordered">XPath к Страна отправления</td>
									<td class="graphMain bordered">Cтрана происхождения</td>
									<td class="graphMain bordered">XPath к Cтрана происхождения</td>
									<td class="graphMain bordered">Код условий поставки </td>
									<td class="graphMain bordered">XPath к Код условий поставки </td>
								</tr>
								<xsl:apply-templates select="cmtd:Country"/>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="cmtd:GoodsTD">
						<div class="title marg-top">Товары в ТД</div>
						<xsl:apply-templates select="cmtd:GoodsTD">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
					<xsl:if test="cmtd:GoodsInv">
						<div class="title marg-top">Товары в инвойсе</div>
							<xsl:apply-templates select="cmtd:GoodsInv">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа cmtd:ConsigneeType -->
	<xsl:template match="cmtd:Consignee|cmtd:ConsigneeInv|cmtd:ConsignorInv">
		<xsl:param name="TD_Inv"/>
		<xsl:param name="NeedsFirst" select="0"/>
		<xsl:if test="number($NeedsFirst) = 1">
			<tr>
				<tr>
					<td class="bordered graphMain" align="left" style="background-color:#aaa" colspan="5">
						<xsl:value-of select="position()"/>
					</td>
				</tr>
			</tr>
		</xsl:if>
		<tr>
			<td align="center" class="graphMain bordered">
				ДТ
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:ConsigneeDT/cmtd:ConsigneeName"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:ConsigneeDT/cmtd:XPathCN"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:ConsigneeDT/cmtd:INN"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:ConsigneeDT/cmtd:XPathINN"/>
			</td>
		</tr>
		<tr>
			<td align="center" class="graphMain bordered">
				<xsl:value-of select="$TD_Inv"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:ConsigneeTD/cmtd:ConsigneeName"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:ConsigneeTD/cmtd:XPathCN"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:ConsigneeTD/cmtd:INN"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:ConsigneeTD/cmtd:XPathINN"/>
			</td>
		</tr>
		<tr>
			<td class="graphMain bordered">
				Результат сравнения
				<xsl:if test="cmtd:InvoiceNum">
					<br/><xsl:text>для </xsl:text>
					<xsl:value-of select="cmtd:InvoiceNum"/>
				</xsl:if>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates mode="result" select="cmtd:NameRes"/>
			</td>
			<td class="graphMain bordered">
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates mode="result" select="cmtd:INNRes"/>
			</td>
			<td class="graphMain bordered">
			</td>
		</tr>
	</xsl:template>
	
	<xsl:template match="*" mode="result">
		<xsl:variable name="color">
			<xsl:choose>
				<xsl:when test=".='true' or .='1'">green</xsl:when>
				<xsl:when test=".='false' or .='0'">red</xsl:when>
				<xsl:otherwise>black</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<span style="color:{$color}">
			<xsl:choose>
				<xsl:when test=".='true' or .='1'">
					<xsl:text>Положительный</xsl:text>
				</xsl:when>
				<xsl:when test=".='false' or .='0'">
					<xsl:text>Отрицательный</xsl:text>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="."/>
				</xsl:otherwise>
			</xsl:choose>
		</span>
	</xsl:template>
	
	<xsl:template match="cmtd:Cost">
		<table>
			<tbody>
				<tr class="title">
					<td class="graphMain bordered"></td>
					<td class="graphMain bordered">Код валюты в гр.22</td>
					<td class="graphMain bordered">XPath к Код валюты в гр.22</td>
					<td class="graphMain bordered">Общая сумма по счету</td>
					<td class="graphMain bordered">XPath к Общая сумма по счету</td>
				</tr>
				<tr>
					<td class="graphMain bordered">
						ДТ
					</td>
					<td class="graphMain bordered">
						<xsl:value-of select="cmtd:CostDT/cmtd:ContractCurrencyCode"/>
					</td>
					<td class="graphMain bordered">
						<xsl:value-of select="cmtd:CostDT/cmtd:XPathCur"/>
					</td>
					<td class="graphMain bordered">
						<xsl:value-of select="cmtd:CostDT/cmtd:TotalAmount"/>
					</td>
					<td class="graphMain bordered">
						<xsl:value-of select="cmtd:CostDT/cmtd:XPathAmount"/>
					</td>
				</tr>
				<tr>
					<td class="graphMain bordered">
						ТД
					</td>
					<td class="graphMain bordered">
						<xsl:value-of select="cmtd:CostTD/cmtd:ContractCurrencyCode"/>
					</td>
					<td class="graphMain bordered">
						<xsl:value-of select="cmtd:CostTD/cmtd:XPathCur"/>
					</td>
					<td class="graphMain bordered">
						<xsl:value-of select="cmtd:CostTD/cmtd:TotalAmount"/>
					</td>
					<td class="graphMain bordered">
						<xsl:value-of select="cmtd:CostTD/cmtd:XPathAmount"/>
					</td>
				</tr>
				<tr>
					<td class="graphMain bordered">
						Результат сравнения
					</td>
					<td class="graphMain bordered">
						<xsl:apply-templates mode="result" select="cmtd:CurRes"/>
					</td>
					<td class="graphMain bordered"></td>
					<td class="graphMain bordered">
						<xsl:apply-templates mode="result" select="cmtd:AmountRes"/>
					</td>
					<td class="graphMain bordered"></td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	<!-- Шаблон для типа cmtd:CountryType -->
	<xsl:template match="cmtd:Country">
		<tr>
			<td class="graphMain bordered" style="background-color:#aaa" colspan="8">
				<xsl:value-of select="position()"/>
			</td>
		</tr>
		<tr>
			<td class="graphMain bordered">
				ДТ
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:UCountryDT/cmtd:InvoiceNum"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:UCountryDT/cmtd:DispatchCountryCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:UCountryDT/cmtd:XPathDisC"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:UCountryDT/cmtd:OriginCountryCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:UCountryDT/cmtd:XPathOrigin"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:UCountryDT/cmtd:DeliveryTermsStringCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:UCountryDT/cmtd:XPathTerms"/>
			</td>
		</tr>
		<tr>
			<td class="graphMain bordered">
				Инвойс
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:UCountryInv/cmtd:InvoiceNum"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:UCountryInv/cmtd:DispatchCountryCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:UCountryInv/cmtd:XPathDisC"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:UCountryInv/cmtd:OriginCountryCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:UCountryInv/cmtd:XPathOrigin"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:UCountryInv/cmtd:DeliveryTermsStringCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:UCountryInv/cmtd:XPathTerms"/>
			</td>
		</tr>
		<tr>
			<td class="graphMain bordered">
				Результат сравнения
			</td>
			<td class="graphMain bordered"></td>
			<td class="graphMain bordered">
				<xsl:apply-templates mode="result" select="cmtd:DispatchRes"/>
			</td>
			<td class="graphMain bordered"></td>
			<td class="graphMain bordered">
				<xsl:apply-templates mode="result" select="cmtd:OriginRes"/>
			</td>
			<td class="graphMain bordered"></td>
			<td class="graphMain bordered">
				<xsl:apply-templates mode="result" select="cmtd:TermsRes"/>
			</td>
			<td class="graphMain bordered"></td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа cmtd:Doc44Type -->
	<xsl:template match="cmtd:Doc44">
		<tr>
			<td class="graphMain bordered">ДТ</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:PrDocumentNumberDT"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:XPathNDT"/>
			</td>
			<td class="graphMain bordered" rowspan="2">
				<xsl:apply-templates mode="result" select="cmtd:NumRes"/>
			</td>
		</tr>
		<tr>
			<td class="graphMain bordered">ТД</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:PrDocumentNumberTD"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="cmtd:XPathNTD"/>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа cmtd:Doc44VType -->
	<xsl:template match="cmtd:Doc44V">
		<xsl:variable name="Doc44Count" select="count(cmtd:Doc44)"/>
		<xsl:variable name="rowspan">
			<xsl:choose>
				<xsl:when test="$Doc44Count &gt; 0"><xsl:value-of select="$Doc44Count * 2"/></xsl:when>
				<xsl:otherwise>1</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<tr>
			<td class="graphMain bordered" rowspan="{$rowspan}">
				<xsl:value-of select="cmtd:PresentedDocumentModeCode"/>
			</td>

			<xsl:choose>
				<xsl:when test="cmtd:Doc44">

						<td class="graphMain bordered">ДТ</td>
						<td class="graphMain bordered">
							<xsl:value-of select="cmtd:Doc44[1]/cmtd:PrDocumentNumberDT"/>
						</td>
						<td class="graphMain bordered">
							<xsl:value-of select="cmtd:Doc44[1]/cmtd:XPathNDT"/>
						</td>
						<td class="graphMain bordered" rowspan="2">
							<xsl:apply-templates mode="result" select="cmtd:Doc44[1]/cmtd:NumRes"/>
						</td>
					
				</xsl:when>
				<xsl:otherwise>

						<td class="graphMain bordered"></td>
						<td class="graphMain bordered"></td>
						<td class="graphMain bordered"></td>
						<td class="graphMain bordered"></td>

				</xsl:otherwise>
			</xsl:choose>

			<td class="graphMain bordered" rowspan="{$rowspan}">
				<xsl:apply-templates mode="result" select="cmtd:CodeRes"/>
			</td>
		</tr>
					
		<xsl:if test="cmtd:Doc44[1]">
			<tr>
				<td class="graphMain bordered">ТД</td>
				<td class="graphMain bordered">
					<xsl:value-of select="cmtd:Doc44[1]/cmtd:PrDocumentNumberTD"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="cmtd:Doc44[1]/cmtd:XPathNTD"/>
				</td>
			</tr>
		</xsl:if>
		
		<xsl:apply-templates select="cmtd:Doc44[position() &gt; 1]"/>
		
	</xsl:template>
	<!-- Шаблон для типа cmtd:GoodsTDType -->
	<xsl:template match="cmtd:GoodsTD|cmtd:GoodsInv">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			
			<div class="title marg-top" style="background-color:#ccc;width:100%;"># <xsl:value-of select="position()"/></div>
			
			<xsl:if test="cmtd:TNVDCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код ТНВЭД</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cmtd:TNVDCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<!-- ТД - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -->
			<xsl:if test="cmtd:Goods_TD">
				<div class="title marg-top">Сгруппированные товары в ТД</div>
				<table>
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Порядковый номер товара </td>
							<td class="graphMain bordered">Код ТНВЭД</td>
							<td class="graphMain bordered">XPath к Код ТНВЭД</td>
							<td class="graphMain bordered">Вес товара брутто</td>
							<td class="graphMain bordered">XPath к Вес товара брутто</td>
							<td class="graphMain bordered">Вес товара нетто</td>
							<td class="graphMain bordered">XPath к Вес товара нетто</td>
							<td class="graphMain bordered">Cтоимость товара</td>
							<td class="graphMain bordered">XPath к Cтоимость товара</td>
							<td class="graphMain bordered">Наименование товара</td>
							<td class="graphMain bordered">XPath к Наименование товара</td>
						</tr>
						<xsl:apply-templates select="cmtd:Goods_TD"/>
					</tbody>
				</table>
			</xsl:if>
			
			<xsl:if test="cmtd:AllWeightTD">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вес всего то товарам ТД</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cmtd:AllWeightTD"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="cmtd:AllAmountTD">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Стоимость всего по товарам ТД</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cmtd:AllAmountTD"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<!-- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -->
			
			<!-- Инвойсы - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -->
			<xsl:if test="cmtd:Invoice">
				<div class="title marg-top">Сгруппированные инвойсы</div>
				<xsl:apply-templates select="cmtd:Invoice">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</xsl:if>
			
			<br/>
			
			<xsl:if test="cmtd:AllGrossInv">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вес брутто всего по товарам инвойсов</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cmtd:AllGrossInv"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="cmtd:AllNetInv">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вес нетто всего по товарам инвойсов</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cmtd:AllNetInv"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="cmtd:AllAmountInv">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Стоимость всего по товарам инвойсов</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cmtd:AllAmountInv"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<!-- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -->
			
			<xsl:if test="cmtd:Goods_DT">
				<div class="title marg-top">Товары в ДТ</div>
				<table>
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Порядковый номер товара </td>
							<td class="graphMain bordered">Код ТНВЭД</td>
							<td class="graphMain bordered">XPath к Код ТНВЭД</td>
							<td class="graphMain bordered">Вес товара брутто</td>
							<td class="graphMain bordered">XPath к Вес товара брутто</td>
							<td class="graphMain bordered">Вес товара нетто</td>
							<td class="graphMain bordered">XPath к Вес товара нетто</td>
							<td class="graphMain bordered">Cтоимость товара</td>
							<td class="graphMain bordered">XPath к Cтоимость товара</td>
							<td class="graphMain bordered">Наименование товара</td>
							<td class="graphMain bordered">XPath к Наименование товара</td>
						</tr>
						<xsl:apply-templates select="cmtd:Goods_DT"/>
					</tbody>
				</table>
			</xsl:if>
			
			<xsl:if test="cmtd:AllGrossDT">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вес брутто всего по товарам ДТ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cmtd:AllGrossDT"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="cmtd:AllNetDT">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вес нетто всего по товарам ДТ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cmtd:AllNetDT"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="cmtd:AllWeightDT">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вес всего то товарам ДТ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cmtd:AllWeightDT"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="cmtd:AllAmountDT">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Стоимость всего по товарам ДТ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cmtd:AllAmountDT"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="cmtd:GrossRes">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результат сравнения веса брутто</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates mode="result" select="cmtd:GrossRes"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="cmtd:NetRes">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результат сравнения веса нетто</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates mode="result" select="cmtd:NetRes"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="cmtd:WeightRes">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результат сравнения веса</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates mode="result" select="cmtd:WeightRes"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="cmtd:InvoiceRes">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результат сравнения стоимости</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates mode="result" select="cmtd:InvoiceRes"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="cmtd:TNVDRes">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результат сравнения кода НТ ВЭД</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates mode="result" select="cmtd:TNVDRes"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
		</div>
	</xsl:template>
	<!-- Шаблон для типа cmtd:GoodsType -->
	<xsl:template match="cmtd:Goods_TD|cmtd:Goods_DT|cmtd:InvoiceG">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="cmtd:GoodsNumeric"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="cmtd:TNVDCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="cmtd:XPath"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="translate(cmtd:GrossWeight, '.', ',')"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="cmtd:XPathGross"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="translate(cmtd:NetWeight, '.', ',')"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="cmtd:XPathNet"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="translate(cmtd:InvoicedCost, '.', ',')"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="cmtd:XPathCost"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="cmtd:GoodsDescription">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="cmtd:XPathDes"/>
				</td>
			</tr>
	</xsl:template>
	<!-- Шаблон для типа cmtd:InvoiceType -->
	<xsl:template match="cmtd:Invoice">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
		
			<div class="title marg-top" style="background-color:#eee;width:100%;"># <xsl:value-of select="position()"/></div>
			
			<xsl:if test="cmtd:InvoiceNum">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер инвойса</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates mode="result" select="cmtd:InvoiceNum"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="cmtd:XPathINum">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">XPath к номеру инвойса</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates mode="result" select="cmtd:XPathINum"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="cmtd:InvoiceG">
				<div class="title marg-top">Товары инвойса в группе</div>
				<table>
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Порядковый номер товара </td>
							<td class="graphMain bordered">Код ТНВЭД</td>
							<td class="graphMain bordered">XPath к Код ТНВЭД</td>
							<td class="graphMain bordered">Вес товара брутто</td>
							<td class="graphMain bordered">XPath к Вес товара брутто</td>
							<td class="graphMain bordered">Вес товара нетто</td>
							<td class="graphMain bordered">XPath к Вес товара нетто</td>
							<td class="graphMain bordered">Cтоимость товара</td>
							<td class="graphMain bordered">XPath к Cтоимость товара</td>
							<td class="graphMain bordered">Наименование товара</td>
							<td class="graphMain bordered">XPath к Наименование товара</td>
						</tr>
						<xsl:apply-templates select="cmtd:InvoiceG"/>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cmtd:TransportType -->
	<xsl:template match="cmtd:Transport">
			<tr>
				<td class="graphMain bordered" rowspan="2">
					<xsl:value-of select="position()"/>
				</td>
				<td class="graphMain bordered">ДТ</td>
				<td class="graphMain bordered">
					<xsl:value-of select="cmtd:IdentifierDT"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="cmtd:XPathIdDT"/>
				</td>
				<td class="graphMain bordered" rowspan="2">
					<xsl:apply-templates mode="result" select="cmtd:IDRes"/>
				</td>
			</tr>
			<tr>
				<td class="graphMain bordered">ТД</td>
				<td class="graphMain bordered">
					<xsl:value-of select="cmtd:IdentifierTD"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="cmtd:XPathIdTD"/>
				</td>
			</tr>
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
