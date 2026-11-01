<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cmtd="urn:customs.ru:Information:CustomsDocuments:CompareDT:5.26.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	
	<xsl:key name="distinctDoc" match="cmtd:Doc44VDT" use="cmtd:PresentedDocumentModeCode"/>

	<!-- Шаблон для типа CompareDTType -->
	<xsl:template match="cmtd:CompareDT">
		<xsl:param name="w" select="190"/>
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
										<b>Результат сравнения ДТ c иными документами</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<xsl:variable name="TDHeadName" select="'Информация из транзитной декларации'"/>
					<xsl:if test="cmtd:TDHead or cmtd:GoodsTD">
						<div class="title marg-top" style="font-size: 14pt;">Сверка ДТ - <xsl:value-of select="$TDHeadName"/></div>
					</xsl:if>
					<xsl:if test="cmtd:TDHead">
						<div class="title marg-top" style="background-color: #ccc;">Общие сведения</div>
						<div>
							<xsl:apply-templates select="cmtd:TDHead">
								<xsl:with-param name="name" select="$TDHeadName"/>
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="cmtd:GoodsTD">
						<div class="title marg-top" style="background-color: #eee;">Товары</div>
						<xsl:for-each select="cmtd:GoodsTD">
							<xsl:apply-templates select="." mode="goodsCommon">
								<xsl:with-param name="name" select="$TDHeadName"/>
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</xsl:if>
					
					<xsl:variable name="PPHeadName" select="'Уведомление о прибытии на таможенную территорию ЕАЭС '"/>
					<xsl:if test="cmtd:PPHead or cmtd:GoodsPP">
						<div class="title marg-top" style="font-size: 14pt;">Сверка ДТ - <xsl:value-of select="$PPHeadName"/></div>
					</xsl:if>
					<xsl:if test="cmtd:PPHead">
						<div class="title marg-top" style="background-color: #ccc;">Общие сведения</div>
						<div>
							<xsl:apply-templates select="cmtd:PPHead">
								<xsl:with-param name="name" select="$PPHeadName"/>
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="cmtd:GoodsPP">
						<div class="title marg-top" style="background-color: #eee;">Товары</div>
						<xsl:for-each select="cmtd:GoodsPP">
							<xsl:apply-templates select="." mode="goodsCommon">
								<xsl:with-param name="name" select="$TDHeadName"/>
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</xsl:if>
					
					<xsl:variable name="WHHeadName" select="'Информация о прибытии в ЗТК'"/>
					<xsl:if test="cmtd:WHHead">
						<div class="title marg-top" style="font-size: 14pt;">Сверка ДТ - <xsl:value-of select="$WHHeadName"/></div>
					</xsl:if>
					<xsl:if test="cmtd:WHHead">
						<div class="title marg-top" style="background-color: #ccc;">Общие сведения</div>
						<div>
							<xsl:apply-templates select="cmtd:WHHead">
								<xsl:with-param name="name" select="$WHHeadName"/>
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					
					<xsl:variable name="DO1HeadName" select="'Отчет ДО-1'"/>
					<xsl:if test="cmtd:DO1Head">
						<div class="title marg-top" style="font-size: 14pt;">Сверка ДТ - <xsl:value-of select="$DO1HeadName"/></div>
					</xsl:if>
					<xsl:if test="cmtd:DO1Head">
						<div class="title marg-top" style="background-color: #ccc;">Общие сведения</div>
						<div>
							<xsl:apply-templates select="cmtd:DO1Head">
								<xsl:with-param name="name" select="$DO1HeadName"/>
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="cmtd:GoodsDO1">
						<div class="title marg-top" style="background-color: #eee;">Товары</div>
						<xsl:for-each select="cmtd:GoodsDO1">
							<xsl:apply-templates select="." mode="goodsCommon">
								<xsl:with-param name="name" select="$DO1HeadName"/>
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</xsl:if>
					
					<!--
					<xsl:if test="cmtd:InvoiceHead">
						<div class="title marg-top" style="background-color: #ccc;">Общие сведения из инвойсов</div>
						<div>
							<xsl:apply-templates select="cmtd:InvoiceHead">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="cmtd:BOLHead">
						<div class="title marg-top" style="background-color: #ccc;">Общие сведения из коносамента</div>
						<div>
							<xsl:apply-templates select="cmtd:BOLHead">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					
					<xsl:if test="cmtd:GoodsInvoice">
						<div class="title marg-top" style="background-color: #ccc;">Товары в инвойсах</div>

								<xsl:for-each select="cmtd:GoodsInvoice">
									<xsl:apply-templates select="." mode="goodsCommon">
										<xsl:with-param name="wdth" select="$w"/>
									</xsl:apply-templates>
								</xsl:for-each>
					</xsl:if>
					<xsl:if test="cmtd:GoodsBOL">
						<div class="title marg-top" style="background-color: #ccc;">Товары в коносаментах</div>

								<xsl:for-each select="cmtd:GoodsBOL">
									<xsl:apply-templates select="." mode="goodsCommon">
										<xsl:with-param name="wdth" select="$w"/>
									</xsl:apply-templates>
								</xsl:for-each>

					</xsl:if>
					-->
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа cmtd:BOLHeadType -->
	<xsl:template match="cmtd:BOLHead">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			
			<xsl:apply-templates select="." mode="headCommon">
				<xsl:with-param name="w" select="$w"/>
			</xsl:apply-templates>
			
		</div>
	</xsl:template>
	<xsl:template match="cmtd:DO1Head">
		<xsl:param name="wdth" select="0"/>
		<xsl:param name="name"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
		<xsl:variable name="DT" select="../cmtd:DTHead"/>
		
		<xsl:if test="cmtd:Consignee">
			<div class="title marg-top">Получатель </div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Критерий</td>
						<td class="graphMain bordered">Значение в ДТ</td>
						<td class="graphMain bordered">Значение в <xsl:value-of select="$name"/></td>
						<td class="graphMain bordered">Результат сверки</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Наименование получателя</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="$DT/cmtd:Consignee/cmtd:ConsigneeName"/>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:Consignee/cmtd:ConsigneeName"/>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:ConsigneeNameRes" mode="coincidence"/>
						</td>
					</tr>
					<tr>
						<td class="graphMain bordered">ИНН получателя</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="$DT/cmtd:Consignee/cmtd:INN"/>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:Consignee/cmtd:INN"/>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:ConsigneeINNRes" mode="coincidence"/>
						</td>
					</tr>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="cmtd:Consignor">
			<div class="title marg-top">Отправитель </div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Критерий</td>
						<td class="graphMain bordered">Значение в ДТ</td>
						<td class="graphMain bordered">Значение в <xsl:value-of select="$name"/></td>
						<td class="graphMain bordered">Результат сверки</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Наименование получателя</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="$DT/cmtd:Consignor/cmtd:ConsigneeName"/>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:Consignor/cmtd:ConsigneeName"/>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:ConsignorNameRes" mode="coincidence"/>
						</td>
					</tr>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="cmtd:UCountry">
			<div class="title marg-top">Страна отправления</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Критерий</td>
						<td class="graphMain bordered">Значение в ДТ</td>
						<td class="graphMain bordered">Значение в <xsl:value-of select="$name"/></td>
						<td class="graphMain bordered">Результат сверки</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Наименование получателя</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="$DT/cmtd:UCountry/cmtd:DispatchCountryCode"/>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:UCountry/cmtd:DispatchCountryCode"/>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:DispatchCountryRes" mode="coincidence"/>
						</td>
					</tr>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="cmtd:Transport">
			<div class="title marg-top">Транспорт и ТО</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Критерий</td>
						<td class="graphMain bordered">Значение в ДТ</td>
						<td class="graphMain bordered">Значение в <xsl:value-of select="$name"/></td>
						<td class="graphMain bordered">Результат сверки</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Вид транспорта на границе</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Transport/cmtd:TransportModeCode">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Transport/cmtd:TransportModeCode">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:TransportModeRes" mode="coincidence"/>
						</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Номера транспортных средств на границе</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Transport/cmtd:TransportMeans/cmtd:IdentifierDT">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Transport/cmtd:TransportMeans/cmtd:IdentifierDT">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:TransportMeansRes" mode="coincidence"/>
						</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Код ТО местонахождения</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Transport/cmtd:LocationCustomsCode">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Transport/cmtd:LocationCustomsCode">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:LocationRes" mode="coincidence"/>
						</td>
					</tr>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="cmtd:Package">
			<div class="title marg-top">Товары и грузовые места</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Критерий</td>
						<td class="graphMain bordered">Значение в ДТ</td>
						<td class="graphMain bordered">Значение в <xsl:value-of select="$name"/></td>
						<td class="graphMain bordered">Результат сверки</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Всего товаров</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Package/cmtd:TotalGoodsNumber">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Package/cmtd:TotalGoodsNumber">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:TotalGoodsRes" mode="coincidence"/>
						</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Всего мест</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Package/cmtd:TotalPackageNumber">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Package/cmtd:TotalPackageNumber">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:TotalPackageRes" mode="coincidence"/>
						</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Код валюты</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Package/cmtd:CostDT/cmtd:ContractCurrencyCode">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Package/cmtd:CostDT/cmtd:ContractCurrencyCode">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:CostCodeRes" mode="coincidence"/>
						</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Общая сумма по счету</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Package/cmtd:CostDT/cmtd:TotalAmount">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Package/cmtd:CostDT/cmtd:TotalAmount">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:CostAmountRes" mode="coincidence"/>
						</td>
					</tr>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="cmtd:Doc44VDT">
			<div class="title marg-top">Представленные документы (гр 44 и аналоги) </div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Критерий</td>
						<td class="graphMain bordered">Значение в ДТ</td>
						<td class="graphMain bordered">Значение в <xsl:value-of select="$name"/></td>
						<td class="graphMain bordered">Результат сверки</td>
					</tr>
					<xsl:variable name="ln" select="local-name(.)"/>
					<xsl:variable name="codeList" select="../*[local-name() = $ln or local-name() = 'DTHead']/cmtd:Doc44VDT[generate-id() = generate-id(key('distinctDoc', cmtd:PresentedDocumentModeCode)[1])]"/>
					<xsl:variable name="codeCount">
						<xsl:choose>
							<xsl:when test="count($codeList) &gt; 0">
								<xsl:value-of select="count($codeList)"/>
							</xsl:when>
							<xsl:otherwise>1</xsl:otherwise>
						</xsl:choose>
					</xsl:variable>
					<xsl:variable name="thisHead" select="."/>
					<xsl:for-each select="$codeList">
						<xsl:sort order="ascending"/>
						<xsl:variable name="modeCode" select="cmtd:PresentedDocumentModeCode"/>
						<tr>
							<td class="graphMain bordered">
								<xsl:apply-templates select="$modeCode"/>
							</td>
							<td class="graphMain bordered">
								<xsl:for-each select="$DT/cmtd:Doc44VDT[cmtd:PresentedDocumentModeCode = $modeCode]/cmtd:Doc44/cmtd:PrDocumentNumberDT">
									<xsl:if test="position() != 1"><br/></xsl:if>
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</td>
							<td class="graphMain bordered">
								<xsl:for-each select="$thisHead/cmtd:Doc44VDT[cmtd:PresentedDocumentModeCode = $modeCode]/cmtd:Doc44/cmtd:PrDocumentNumberDT">
									<xsl:if test="position() != 1"><br/></xsl:if>
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</td>
							<xsl:if test="position() = 1">
								<td class="graphMain bordered" rowspan="{$codeCount}">
									<xsl:apply-templates select="$thisHead/cmtd:Doc44Res" mode="coincidence"/>
								</td>
							</xsl:if>
						</tr>
					</xsl:for-each>
				</tbody>
			</table>
		</xsl:if>
			
		</div>
	</xsl:template>
	
	<xsl:template match="*" mode="headCommon">
		<xsl:param name="w"/>
		<xsl:if test="cmtd:Consignee">
			<div class="title marg-top">Получатель </div>
			<div>
				<xsl:apply-templates select="cmtd:Consignee">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</div>
		</xsl:if>
		<xsl:if test="cmtd:Consignor">
			<div class="title marg-top">Отправитель </div>
			<div>
				<xsl:apply-templates select="cmtd:Consignor">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</div>
		</xsl:if>
		<xsl:if test="cmtd:UCountry">
			<div class="title marg-top">Страна отправления</div>
			<div>
				<xsl:apply-templates select="cmtd:UCountry">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</div>
		</xsl:if>
		<xsl:if test="cmtd:Transport">
			<div class="title marg-top">Транспорт и ТО</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Вид транспорта на границе</td>
						<!--td class="graphMain bordered">xPath к транспорту на границе</td-->
						<td class="graphMain bordered">Транспортные средства</td>
						<td class="graphMain bordered">Код ТО на границе</td>
						<!--td class="graphMain bordered">xPath к код ТО на границе</td-->
						<td class="graphMain bordered">Код ТО местонахождения</td>
						<!--td class="graphMain bordered">xPath к код ТО местонахождения</td-->
					</tr>
					<xsl:for-each select="cmtd:Transport">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="cmtd:Package">
			<div class="title marg-top">Товары и грузовые места</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Всего товаров</td>
						<!--td class="graphMain bordered">XPath к всего товаров</td-->
						<td class="graphMain bordered">Всего грузовых мест</td>
						<!--td class="graphMain bordered">xPath к всего грузовых мест</td-->
						<td class="graphMain bordered">Сумма по счету </td>
					</tr>
					<xsl:for-each select="cmtd:Package">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="cmtd:Container">
			<div class="title marg-top">Контейнеры</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Всего контейнеров</td>
						<!--td class="graphMain bordered">XPath к всего контейнеров</td-->
						<td class="graphMain bordered">Номера контейнеров</td>
					</tr>
					<xsl:for-each select="cmtd:Container">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="cmtd:Doc44VDT">
			<div class="title marg-top">Представленные документы (гр 44 и аналоги) </div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Код вида документа</td>
						<td class="graphMain bordered">Документы </td>
					</tr>
					<xsl:for-each select="cmtd:Doc44VDT">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</xsl:if>
	</xsl:template>
	
	<xsl:template match="*" mode="coincidence">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:choose>
				<xsl:when test=". = 0">совпадение</xsl:when>
				<xsl:when test=". = 1">несовпадение</xsl:when>
			</xsl:choose>
		</element>
	</xsl:template> 
	
	<xsl:template match="*" mode="goodsCommon">
		<xsl:param name="name"/>
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<br/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">

				<div class="title marg-top">
					<xsl:text>Товар </xsl:text>
					<xsl:apply-templates select="cmtd:TNVDCode"/>
					<xsl:if test="cmtd:Docscompare/cmtd:DocNum">
						<xsl:text>, документ </xsl:text>
						<xsl:for-each select="cmtd:Docscompare/cmtd:DocNum">
							<xsl:if test="position() != 1">, </xsl:if>
							<xsl:apply-templates select="."/>
						</xsl:for-each>
					</xsl:if>
				</div>
				<table>
					<tbody>
						<tr class="title" valign="top">
							<td class="graphMain bordered">Критерий</td>
							<td class="graphMain bordered">Значение в ДТ</td>
							<td class="graphMain bordered">Всего по ДТ</td>
							<td class="graphMain bordered">Значение в <xsl:value-of select="$name"/></td>
							<td class="graphMain bordered">Всего по <xsl:value-of select="$name"/></td>
							<td class="graphMain bordered">Результат сверки</td>
						</tr>
						<tr>
							<td class="graphMain bordered">Порядковый номер товара</td>
							<td class="graphMain bordered">
								<xsl:for-each select="cmtd:Goods_DT/cmtd:GoodsNumeric">
									<xsl:if test="position() != 1"><br/></xsl:if>
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</td>
							<td class="graphMain bordered"></td>
							<td class="graphMain bordered">
								<xsl:for-each select="cmtd:Docscompare/cmtd:DocGoods/cmtd:GoodsNumeric">
									<xsl:if test="position() != 1"><br/></xsl:if>
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</td>
							<td class="graphMain bordered"></td>
							<td class="graphMain bordered"></td>
						</tr>
						<tr>
							<td class="graphMain bordered">Код ТН ВЭД</td>
							<td class="graphMain bordered">
								<xsl:for-each select="cmtd:Goods_DT/cmtd:TNVDCode">
									<xsl:if test="position() != 1"><br/></xsl:if>
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</td>
							<td class="graphMain bordered"></td>
							<td class="graphMain bordered">
								<xsl:for-each select="cmtd:Docscompare/cmtd:DocGoods/cmtd:TNVDCode">
									<xsl:if test="position() != 1"><br/></xsl:if>
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</td>
							<td class="graphMain bordered"></td>
							<td class="graphMain bordered">
								<xsl:apply-templates select="cmtd:TNVDRes" mode="coincidence"/>
							</td>
						</tr>
						<tr>
							<td class="graphMain bordered">Вес брутто</td>
							<td class="graphMain bordered">
								<xsl:for-each select="cmtd:Goods_DT/cmtd:GrossWeight">
									<xsl:if test="position() != 1"><br/></xsl:if>
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</td>
							<td class="graphMain bordered">
								<xsl:apply-templates select="cmtd:AllGrossDT"/>
							</td>
							<td class="graphMain bordered">
								<xsl:for-each select="cmtd:Docscompare/cmtd:DocGoods/cmtd:GrossWeight">
									<xsl:if test="position() != 1"><br/></xsl:if>
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</td>
							<td class="graphMain bordered">
								<xsl:apply-templates select="cmtd:AllGross"/>
							</td>
							<td class="graphMain bordered">
								<xsl:apply-templates select="cmtd:GrossRes" mode="coincidence"/>
							</td>
						</tr>
						<tr>
							<td class="graphMain bordered">Вес нетто</td>
							<td class="graphMain bordered">
								<xsl:for-each select="cmtd:Goods_DT/cmtd:NetWeight">
									<xsl:if test="position() != 1"><br/></xsl:if>
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</td>
							<td class="graphMain bordered">
								<xsl:apply-templates select="cmtd:AllNetDT"/>
							</td>
							<td class="graphMain bordered">
								<xsl:for-each select="cmtd:Docscompare/cmtd:DocGoods/cmtd:NetWeight">
									<xsl:if test="position() != 1"><br/></xsl:if>
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</td>
							<td class="graphMain bordered">
								<xsl:apply-templates select="cmtd:AllNet"/>
							</td>
							<td class="graphMain bordered">
								<xsl:apply-templates select="cmtd:NetRes" mode="coincidence"/>
							</td>
						</tr>
						<tr>
							<td class="graphMain bordered">Стоимость</td>
							<td class="graphMain bordered">
								<xsl:for-each select="cmtd:Goods_DT/cmtd:InvoicedCost">
									<xsl:if test="position() != 1"><br/></xsl:if>
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</td>
							<td class="graphMain bordered">
								<xsl:apply-templates select="cmtd:AllAmountDT"/>
							</td>
							<td class="graphMain bordered">
								<xsl:for-each select="cmtd:Docscompare/cmtd:DocGoods/cmtd:InvoicedCost">
									<xsl:if test="position() != 1"><br/></xsl:if>
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</td>
							<td class="graphMain bordered">
								<xsl:apply-templates select="cmtd:AllAmount"/>
							</td>
							<td class="graphMain bordered">
								<xsl:apply-templates select="cmtd:AmountRes" mode="coincidence"/>
							</td>
						</tr>
					</tbody>
				</table>

		</div>
	</xsl:template>
	<!-- Шаблон для типа cmtd:InvoiceHeadType -->
	<xsl:template match="cmtd:InvoiceHead">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			
			<xsl:apply-templates select="." mode="headCommon">
				<xsl:with-param name="w" select="$w"/>
			</xsl:apply-templates>
			
			<xsl:if test="cmtd:OriginCountryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Cтрана происхождения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cmtd:OriginCountryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<!--xsl:if test="cmtd:XPathOrigin">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">XPath к Cтрана происхождения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cmtd:XPathOrigin"/>
						</td>
					</tr>
				</table>
			</xsl:if-->
			<xsl:if test="cmtd:OriginRes">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результат сравнения страны происхождения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cmtd:OriginRes" mode="coincidence"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cmtd:DeliveryTermsStringCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код условий поставки </td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cmtd:DeliveryTermsStringCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<!--xsl:if test="cmtd:XPathTerms">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">XPath к Код условий поставки </td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cmtd:XPathTerms"/>
						</td>
					</tr>
				</table>
			</xsl:if-->
			<xsl:if test="cmtd:TermsRes">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результат сравнения условий поставки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cmtd:TermsRes" mode="coincidence"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cmtd:ConsigneeNameRes">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результат сравнения наименования получателя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cmtd:ConsigneeNameRes" mode="coincidence"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cmtd:ConsigneeINNRes">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результат сравнения ИНН получателя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cmtd:ConsigneeINNRes" mode="coincidence"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cmtd:ConsignorNameRes">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результат сравнения отправителя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cmtd:ConsignorNameRes" mode="coincidence"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cmtd:DispatchCountryRes">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результат сравнения страны отправления</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cmtd:DispatchCountryRes" mode="coincidence"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cmtd:PPHeadType -->
	<xsl:template match="cmtd:PPHead">
		<xsl:param name="wdth" select="0"/>
		<xsl:param name="name"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
		<xsl:variable name="DT" select="../cmtd:DTHead"/>
		
		<xsl:if test="cmtd:Consignee">
			<div class="title marg-top">Получатель </div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Критерий</td>
						<td class="graphMain bordered">Значение в ДТ</td>
						<td class="graphMain bordered">Значение в <xsl:value-of select="$name"/></td>
						<td class="graphMain bordered">Результат сверки</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Наименование получателя</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="$DT/cmtd:Consignee/cmtd:ConsigneeName"/>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:Consignee/cmtd:ConsigneeName"/>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:ConsigneeNameRes" mode="coincidence"/>
						</td>
					</tr>
					<tr>
						<td class="graphMain bordered">ИНН получателя</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="$DT/cmtd:Consignee/cmtd:INN"/>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:Consignee/cmtd:INN"/>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:ConsigneeINNRes" mode="coincidence"/>
						</td>
					</tr>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="cmtd:Consignor">
			<div class="title marg-top">Отправитель </div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Критерий</td>
						<td class="graphMain bordered">Значение в ДТ</td>
						<td class="graphMain bordered">Значение в <xsl:value-of select="$name"/></td>
						<td class="graphMain bordered">Результат сверки</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Наименование получателя</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="$DT/cmtd:Consignor/cmtd:ConsigneeName"/>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:Consignor/cmtd:ConsigneeName"/>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:ConsignorNameRes" mode="coincidence"/>
						</td>
					</tr>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="cmtd:UCountry">
			<div class="title marg-top">Страна отправления</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Критерий</td>
						<td class="graphMain bordered">Значение в ДТ</td>
						<td class="graphMain bordered">Значение в <xsl:value-of select="$name"/></td>
						<td class="graphMain bordered">Результат сверки</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Наименование получателя</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="$DT/cmtd:UCountry/cmtd:DispatchCountryCode"/>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:UCountry/cmtd:DispatchCountryCode"/>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:DispatchCountryRes" mode="coincidence"/>
						</td>
					</tr>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="cmtd:Transport">
			<div class="title marg-top">Транспорт и ТО</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Критерий</td>
						<td class="graphMain bordered">Значение в ДТ</td>
						<td class="graphMain bordered">Значение в <xsl:value-of select="$name"/></td>
						<td class="graphMain bordered">Результат сверки</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Вид транспорта на границе</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Transport/cmtd:TransportModeCode">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Transport/cmtd:TransportModeCode">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:TransportModeRes" mode="coincidence"/>
						</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Номера транспортных средств на границе</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Transport/cmtd:TransportMeans/cmtd:IdentifierDT">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Transport/cmtd:TransportMeans/cmtd:IdentifierDT">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:TransportMeansRes" mode="coincidence"/>
						</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Код ТО на границе</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Transport/cmtd:BorderCustomsCode">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Transport/cmtd:BorderCustomsCode">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:BorderRes" mode="coincidence"/>
						</td>
					</tr>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="cmtd:Package">
			<div class="title marg-top">Товары и грузовые места</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Критерий</td>
						<td class="graphMain bordered">Значение в ДТ</td>
						<td class="graphMain bordered">Значение в <xsl:value-of select="$name"/></td>
						<td class="graphMain bordered">Результат сверки</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Всего товаров</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Package/cmtd:TotalGoodsNumber">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Package/cmtd:TotalGoodsNumber">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:TotalGoodsRes" mode="coincidence"/>
						</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Код валюты</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Package/cmtd:CostDT/cmtd:ContractCurrencyCode">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Package/cmtd:CostDT/cmtd:ContractCurrencyCode">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:CostCodeRes" mode="coincidence"/>
						</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Общая сумма по счету</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Package/cmtd:CostDT/cmtd:TotalAmount">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Package/cmtd:CostDT/cmtd:TotalAmount">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:CostAmountRes" mode="coincidence"/>
						</td>
					</tr>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="cmtd:Container">
			<div class="title marg-top">Контейнеры</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Критерий</td>
						<td class="graphMain bordered">Значение в ДТ</td>
						<td class="graphMain bordered">Значение в <xsl:value-of select="$name"/></td>
						<td class="graphMain bordered">Результат сверки</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Количество контейнеров</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Container/cmtd:ContainerCount">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Container/cmtd:ContainerCount">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:ContainerCountRes" mode="coincidence"/>
						</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Номера контейнеров</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Container/cmtd:ContainerIdentificator/cmtd:ContainerId">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Container/cmtd:ContainerIdentificator/cmtd:ContainerId">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:ContainerRes" mode="coincidence"/>
						</td>
					</tr>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="cmtd:Doc44VDT">
			<div class="title marg-top">Представленные документы (гр 44 и аналоги) </div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Критерий</td>
						<td class="graphMain bordered">Значение в ДТ</td>
						<td class="graphMain bordered">Значение в <xsl:value-of select="$name"/></td>
						<td class="graphMain bordered">Результат сверки</td>
					</tr>
					<xsl:variable name="ln" select="local-name(.)"/>
					<xsl:variable name="codeList" select="../*[local-name() = $ln or local-name() = 'DTHead']/cmtd:Doc44VDT[generate-id() = generate-id(key('distinctDoc', cmtd:PresentedDocumentModeCode)[1])]"/>
					<xsl:variable name="codeCount">
						<xsl:choose>
							<xsl:when test="count($codeList) &gt; 0">
								<xsl:value-of select="count($codeList)"/>
							</xsl:when>
							<xsl:otherwise>1</xsl:otherwise>
						</xsl:choose>
					</xsl:variable>
					<xsl:variable name="thisHead" select="."/>
					<xsl:for-each select="$codeList">
						<xsl:sort order="ascending"/>
						<xsl:variable name="modeCode" select="cmtd:PresentedDocumentModeCode"/>
						<tr>
							<td class="graphMain bordered">
								<xsl:apply-templates select="$modeCode"/>
							</td>
							<td class="graphMain bordered">
								<xsl:for-each select="$DT/cmtd:Doc44VDT[cmtd:PresentedDocumentModeCode = $modeCode]/cmtd:Doc44/cmtd:PrDocumentNumberDT">
									<xsl:if test="position() != 1"><br/></xsl:if>
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</td>
							<td class="graphMain bordered">
								<xsl:for-each select="$thisHead/cmtd:Doc44VDT[cmtd:PresentedDocumentModeCode = $modeCode]/cmtd:Doc44/cmtd:PrDocumentNumberDT">
									<xsl:if test="position() != 1"><br/></xsl:if>
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</td>
							<xsl:if test="position() = 1">
								<td class="graphMain bordered" rowspan="{$codeCount}">
									<xsl:apply-templates select="$thisHead/cmtd:Doc44Res" mode="coincidence"/>
								</td>
							</xsl:if>
						</tr>
					</xsl:for-each>
				</tbody>
			</table>
		</xsl:if>
			
		</div>
	</xsl:template>
	<!-- Шаблон для типа cmtd:PackageType -->
	<xsl:template match="cmtd:Package">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cmtd:TotalGoodsNumber"/>
				</td>
				<!--td class="graphMain bordered">
					<xsl:apply-templates select="cmtd:xPathTotalGoodsNumber"/>
				</td-->
				<td class="graphMain bordered">
					<xsl:apply-templates select="cmtd:TotalPackageNumber"/>
				</td>
				<!--td class="graphMain bordered">
					<xsl:apply-templates select="cmtd:xPathTotalPackageNumber"/>
				</td-->
				<td class="graphMain bordered">
					<xsl:if test="cmtd:CostDT">
						<xsl:apply-templates select="cmtd:CostDT">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
			</tr>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа cmtd:TDHeadType -->
	<xsl:template match="cmtd:TDHead">
		<xsl:param name="wdth" select="0"/>
		<xsl:param name="name"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
		<xsl:variable name="DT" select="../cmtd:DTHead"/>
		
		<xsl:if test="cmtd:Consignee">
			<div class="title marg-top">Получатель </div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Критерий</td>
						<td class="graphMain bordered">Значение в ДТ</td>
						<td class="graphMain bordered">Значение в <xsl:value-of select="$name"/></td>
						<td class="graphMain bordered">Результат сверки</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Наименование получателя</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="$DT/cmtd:Consignee/cmtd:ConsigneeName"/>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:Consignee/cmtd:ConsigneeName"/>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:ConsigneeNameRes" mode="coincidence"/>
						</td>
					</tr>
					<tr>
						<td class="graphMain bordered">ИНН получателя</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="$DT/cmtd:Consignee/cmtd:INN"/>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:Consignee/cmtd:INN"/>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:ConsigneeINNRes" mode="coincidence"/>
						</td>
					</tr>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="cmtd:Consignor">
			<div class="title marg-top">Отправитель </div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Критерий</td>
						<td class="graphMain bordered">Значение в ДТ</td>
						<td class="graphMain bordered">Значение в <xsl:value-of select="$name"/></td>
						<td class="graphMain bordered">Результат сверки</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Наименование получателя</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="$DT/cmtd:Consignor/cmtd:ConsigneeName"/>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:Consignor/cmtd:ConsigneeName"/>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:ConsignorNameRes" mode="coincidence"/>
						</td>
					</tr>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="cmtd:UCountry">
			<div class="title marg-top">Страна отправления</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Критерий</td>
						<td class="graphMain bordered">Значение в ДТ</td>
						<td class="graphMain bordered">Значение в <xsl:value-of select="$name"/></td>
						<td class="graphMain bordered">Результат сверки</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Наименование получателя</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="$DT/cmtd:UCountry/cmtd:DispatchCountryCode"/>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:UCountry/cmtd:DispatchCountryCode"/>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:DispatchCountryRes" mode="coincidence"/>
						</td>
					</tr>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="cmtd:Transport">
			<div class="title marg-top">Транспорт и ТО</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Критерий</td>
						<td class="graphMain bordered">Значение в ДТ</td>
						<td class="graphMain bordered">Значение в <xsl:value-of select="$name"/></td>
						<td class="graphMain bordered">Результат сверки</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Вид транспорта на границе</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Transport/cmtd:TransportModeCode">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Transport/cmtd:TransportModeCode">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:TransportModeRes" mode="coincidence"/>
						</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Номера транспортных средств на границе</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Transport/cmtd:TransportMeans/cmtd:IdentifierDT">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Transport/cmtd:TransportMeans/cmtd:IdentifierDT">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:TransportMeansRes" mode="coincidence"/>
						</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Код ТО на границе</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Transport/cmtd:BorderCustomsCode">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Transport/cmtd:BorderCustomsCode">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:BorderRes" mode="coincidence"/>
						</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Код ТО местонахождения</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Transport/cmtd:LocationCustomsCode">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Transport/cmtd:LocationCustomsCode">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:LocationRes" mode="coincidence"/>
						</td>
					</tr>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="cmtd:Package">
			<div class="title marg-top">Товары и грузовые места</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Критерий</td>
						<td class="graphMain bordered">Значение в ДТ</td>
						<td class="graphMain bordered">Значение в <xsl:value-of select="$name"/></td>
						<td class="graphMain bordered">Результат сверки</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Всего товаров</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Package/cmtd:TotalGoodsNumber">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Package/cmtd:TotalGoodsNumber">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:TotalGoodsRes" mode="coincidence"/>
						</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Всего мест</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Package/cmtd:TotalPackageNumber">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Package/cmtd:TotalPackageNumber">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:TotalPackageRes" mode="coincidence"/>
						</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Код валюты</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Package/cmtd:CostDT/cmtd:ContractCurrencyCode">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Package/cmtd:CostDT/cmtd:ContractCurrencyCode">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:CostCodeRes" mode="coincidence"/>
						</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Общая сумма по счету</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Package/cmtd:CostDT/cmtd:TotalAmount">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Package/cmtd:CostDT/cmtd:TotalAmount">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:CostAmountRes" mode="coincidence"/>
						</td>
					</tr>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="cmtd:Container">
			<div class="title marg-top">Контейнеры</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Критерий</td>
						<td class="graphMain bordered">Значение в ДТ</td>
						<td class="graphMain bordered">Значение в <xsl:value-of select="$name"/></td>
						<td class="graphMain bordered">Результат сверки</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Количество контейнеров</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Container/cmtd:ContainerCount">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Container/cmtd:ContainerCount">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:ContainerCountRes" mode="coincidence"/>
						</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Номера контейнеров</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Container/cmtd:ContainerIdentificator/cmtd:ContainerId">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Container/cmtd:ContainerIdentificator/cmtd:ContainerId">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:ContainerRes" mode="coincidence"/>
						</td>
					</tr>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="cmtd:Doc44VDT">
			<div class="title marg-top">Представленные документы (гр 44 и аналоги) </div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Критерий</td>
						<td class="graphMain bordered">Значение в ДТ</td>
						<td class="graphMain bordered">Значение в <xsl:value-of select="$name"/></td>
						<td class="graphMain bordered">Результат сверки</td>
					</tr>
					<xsl:variable name="ln" select="local-name(.)"/>
					<xsl:variable name="codeList" select="../*[local-name() = $ln or local-name() = 'DTHead']/cmtd:Doc44VDT[generate-id() = generate-id(key('distinctDoc', cmtd:PresentedDocumentModeCode)[1])]"/>
					<xsl:variable name="codeCount">
						<xsl:choose>
							<xsl:when test="count($codeList) &gt; 0">
								<xsl:value-of select="count($codeList)"/>
							</xsl:when>
							<xsl:otherwise>1</xsl:otherwise>
						</xsl:choose>
					</xsl:variable>
					<xsl:variable name="thisHead" select="."/>
					<xsl:for-each select="$codeList">
						<xsl:sort order="ascending"/>
						<xsl:variable name="modeCode" select="cmtd:PresentedDocumentModeCode"/>
						<tr>
							<td class="graphMain bordered">
								<xsl:apply-templates select="$modeCode"/>
							</td>
							<td class="graphMain bordered">
								<xsl:for-each select="$DT/cmtd:Doc44VDT[cmtd:PresentedDocumentModeCode = $modeCode]/cmtd:Doc44/cmtd:PrDocumentNumberDT">
									<xsl:if test="position() != 1"><br/></xsl:if>
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</td>
							<td class="graphMain bordered">
								<xsl:for-each select="$thisHead/cmtd:Doc44VDT[cmtd:PresentedDocumentModeCode = $modeCode]/cmtd:Doc44/cmtd:PrDocumentNumberDT">
									<xsl:if test="position() != 1"><br/></xsl:if>
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</td>
							<xsl:if test="position() = 1">
								<td class="graphMain bordered" rowspan="{$codeCount}">
									<xsl:apply-templates select="$thisHead/cmtd:Doc44Res" mode="coincidence"/>
								</td>
							</xsl:if>
						</tr>
					</xsl:for-each>
				</tbody>
			</table>
		</xsl:if>
			
		</div>
	</xsl:template>
	<!-- Шаблон для типа cmtd:TransportType -->
	<xsl:template match="cmtd:Transport">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cmtd:TransportModeCode"/>
				</td>
				<!--td class="graphMain bordered">
					<xsl:apply-templates select="cmtd:XpathTransportModeCode"/>
				</td-->
				<td class="graphMain bordered">
					<xsl:if test="cmtd:TransportMeans">
						<xsl:apply-templates select="cmtd:TransportMeans">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cmtd:BorderCustomsCode"/>
				</td>
				<!--td class="graphMain bordered">
					<xsl:apply-templates select="cmtd:xPathBorderCustomsCode"/>
				</td-->
				<td class="graphMain bordered">
					<xsl:apply-templates select="cmtd:LocationCustomsCode"/>
				</td>
				<!--td class="graphMain bordered">
					<xsl:apply-templates select="cmtd:xPathLocationCustomsCode"/>
				</td-->
			</tr>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа cmtd:TransportMeansType -->
	<xsl:template match="cmtd:TransportMeans">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:if test="position() != 1"><br/></xsl:if>
		<xsl:for-each select="cmtd:IdentifierDT">
			<xsl:if test="position() != 1"><xsl:text>, </xsl:text></xsl:if>
			<xsl:apply-templates select="."/>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа cmtd:UCountryType -->
	<xsl:template match="cmtd:UCountry">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cmtd:DispatchCountryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Страна отправления</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cmtd:DispatchCountryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<!--xsl:if test="cmtd:XPathDisC">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">XPath к Страна отправления</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cmtd:XPathDisC"/>
						</td>
					</tr>
				</table>
			</xsl:if-->
		</div>
	</xsl:template>
	<!-- Шаблон для типа cmtd:WHHeadType -->
	<xsl:template match="cmtd:WHHead">
		<xsl:param name="wdth" select="0"/>
		<xsl:param name="name"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
		<xsl:variable name="DT" select="../cmtd:DTHead"/>
		
		<xsl:if test="cmtd:Transport">
			<div class="title marg-top">Транспорт и ТО</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Критерий</td>
						<td class="graphMain bordered">Значение в ДТ</td>
						<td class="graphMain bordered">Значение в <xsl:value-of select="$name"/></td>
						<td class="graphMain bordered">Результат сверки</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Номера транспортных средств на границе</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Transport/cmtd:TransportMeans/cmtd:IdentifierDT">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Transport/cmtd:TransportMeans/cmtd:IdentifierDT">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:TransportMeansRes" mode="coincidence"/>
						</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Код ТО местонахождения</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Transport/cmtd:LocationCustomsCode">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Transport/cmtd:LocationCustomsCode">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:LocationRes" mode="coincidence"/>
						</td>
					</tr>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="cmtd:Package">
			<div class="title marg-top">Товары и грузовые места</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Критерий</td>
						<td class="graphMain bordered">Значение в ДТ</td>
						<td class="graphMain bordered">Значение в <xsl:value-of select="$name"/></td>
						<td class="graphMain bordered">Результат сверки</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Всего товаров</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Package/cmtd:TotalGoodsNumber">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Package/cmtd:TotalGoodsNumber">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:TotalGoodsRes" mode="coincidence"/>
						</td>
					</tr>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="cmtd:Container">
			<div class="title marg-top">Контейнеры</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Критерий</td>
						<td class="graphMain bordered">Значение в ДТ</td>
						<td class="graphMain bordered">Значение в <xsl:value-of select="$name"/></td>
						<td class="graphMain bordered">Результат сверки</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Количество контейнеров</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Container/cmtd:ContainerCount">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Container/cmtd:ContainerCount">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:ContainerCountRes" mode="coincidence"/>
						</td>
					</tr>
					<tr>
						<td class="graphMain bordered">Номера контейнеров</td>
						<td class="graphMain bordered">
							<xsl:for-each select="$DT/cmtd:Container/cmtd:ContainerIdentificator/cmtd:ContainerId">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:for-each select="cmtd:Container/cmtd:ContainerIdentificator/cmtd:ContainerId">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
						<td class="graphMain bordered">
							<xsl:apply-templates select="cmtd:ContainerRes" mode="coincidence"/>
						</td>
					</tr>
				</tbody>
			</table>
		</xsl:if>
		<xsl:if test="cmtd:Doc44VDT">
			<div class="title marg-top">Представленные документы (гр 44 и аналоги) </div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Критерий</td>
						<td class="graphMain bordered">Значение в ДТ</td>
						<td class="graphMain bordered">Значение в <xsl:value-of select="$name"/></td>
						<td class="graphMain bordered">Результат сверки</td>
					</tr>
					<xsl:variable name="ln" select="local-name(.)"/>
					<xsl:variable name="codeList" select="../*[local-name() = $ln or local-name() = 'DTHead']/cmtd:Doc44VDT[generate-id() = generate-id(key('distinctDoc', cmtd:PresentedDocumentModeCode)[1])]"/>
					<xsl:variable name="codeCount">
						<xsl:choose>
							<xsl:when test="count($codeList) &gt; 0">
								<xsl:value-of select="count($codeList)"/>
							</xsl:when>
							<xsl:otherwise>1</xsl:otherwise>
						</xsl:choose>
					</xsl:variable>
					<xsl:variable name="thisHead" select="."/>
					<xsl:for-each select="$codeList">
						<xsl:sort order="ascending"/>
						<xsl:variable name="modeCode" select="cmtd:PresentedDocumentModeCode"/>
						<tr>
							<td class="graphMain bordered">
								<xsl:apply-templates select="$modeCode"/>
							</td>
							<td class="graphMain bordered">
								<xsl:for-each select="$DT/cmtd:Doc44VDT[cmtd:PresentedDocumentModeCode = $modeCode]/cmtd:Doc44/cmtd:PrDocumentNumberDT">
									<xsl:if test="position() != 1"><br/></xsl:if>
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</td>
							<td class="graphMain bordered">
								<xsl:for-each select="$thisHead/cmtd:Doc44VDT[cmtd:PresentedDocumentModeCode = $modeCode]/cmtd:Doc44/cmtd:PrDocumentNumberDT">
									<xsl:if test="position() != 1"><br/></xsl:if>
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</td>
							<xsl:if test="position() = 1">
								<td class="graphMain bordered" rowspan="{$codeCount}">
									<xsl:apply-templates select="$thisHead/cmtd:Doc44Res" mode="coincidence"/>
								</td>
							</xsl:if>
						</tr>
					</xsl:for-each>
				</tbody>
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
	<xsl:template match="//*[local-name()='CompareDT']//*" priority="-1">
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
