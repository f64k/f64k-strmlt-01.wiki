<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:irb="urn:customs.ru:Information:CustomsDocuments:IBLResponseBalance:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<!-- Шаблон для типа IBLResponseBalanceType -->
	<xsl:template match="irb:IBLResponseBalance">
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
                  min-width:100%;
                  max-width:100%;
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



                  .bordered { border-collapse: collapse; font-family: Arial; font-size: 9pt;}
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
										<b>
											<xsl:text>Индикативные балансы</xsl:text>
											<xsl:text> </xsl:text>
											<xsl:value-of select="irb:DateYear"/>
											<xsl:text>. </xsl:text>
											<xsl:value-of select="irb:DestinationCountryName"/>
										</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr class="title">
								<td class="bordered graphMain">Наименование товара</td>
								<td class="bordered graphMain">Коды товаров</td>
								<td class="bordered graphMain">Общий объем по индика- тивному балансу (протоколу) (кг или м<sup>3</sup>)</td>
								<td class="bordered graphMain">Остаток объема по индика- тивному балансу</td>
								<td class="bordered graphMain">№ ДТ, ВТД или НТД</td>
								<td class="bordered graphMain">ИНН декларанта</td>
								<td class="bordered graphMain">Наименование декларанта</td>
								<td class="bordered graphMain">Номер товара в ДТ / Код решения по товару</td>
								<td class="bordered graphMain">Заявленный в ДТ, ВТД или НТД объём</td>
								<td class="bordered graphMain">Переучтённый по ПВД или учтённый по ДТ и НТД объём</td>
								<td class="bordered graphMain">№ ПВД</td>
								<td class="bordered graphMain">Номер товара в ПВД / Код решения по товару</td>
								<td class="bordered graphMain">Заявленный в ПВД объём</td>
								<td class="bordered graphMain">Высвобож- дение объёма по индика- тивному балансу</td>
							</tr>
							<tr align="center">
								<td class="bordered">1</td>
								<td class="bordered">2</td>
								<td class="bordered">3</td>
								<td class="bordered">4</td>
								<td class="bordered">5</td>
								<td class="bordered">6</td>
								<td class="bordered">7</td>
								<td class="bordered">8</td>
								<td class="bordered">9</td>
								<td class="bordered">10</td>
								<td class="bordered">11</td>
								<td class="bordered">12</td>
								<td class="bordered">13</td>
								<td class="bordered">14</td>
							</tr>
							<xsl:apply-templates select="irb:BalanceList"/>
							</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	
	<xsl:template match="irb:BalanceList">
		<xsl:variable name="rowspan">
			<xsl:value-of select="count(.//irb:PVD) + count(.//irb:Goods[not(irb:PVD)]) + count(irb:BalanceExpense[not(irb:Goods)])"/>
		</xsl:variable>
		<tr valign="top">
			<td class="bordered" rowspan="{$rowspan}">
				<xsl:value-of select="irb:GoodsDesc"/>
			</td>
			<td class="bordered" rowspan="{$rowspan}">
				<xsl:for-each select="irb:GoodsTNVEDCode">
					<xsl:if test="position()!=1">
						<br/>
					</xsl:if>
					<xsl:value-of select="."/>
				</xsl:for-each>
			</td>
			<td class="bordered" rowspan="{$rowspan}">
				<xsl:apply-templates mode="quantity" select="irb:AllQuantity"/>
			</td>
			<td class="bordered" rowspan="{$rowspan}">
				<xsl:apply-templates mode="quantity" select="irb:ResQuantity"/>
			</td>
			<xsl:choose>
				<xsl:when test="not(irb:BalanceExpense)">
					<td class="bordered"/>
					<td class="bordered"/>
					<td class="bordered"/>
					<td class="bordered"/>
					<td class="bordered"/>
					<td class="bordered"/>
					<td class="bordered"/>
					<td class="bordered"/>
					<td class="bordered"/>
					<td class="bordered"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:apply-templates select="irb:BalanceExpense[1]">
						<xsl:with-param name="isFirst" select="1"/>
					</xsl:apply-templates>
				</xsl:otherwise>
			</xsl:choose>
		</tr>
		<xsl:apply-templates select="irb:BalanceExpense[position() != 1]"/>
	</xsl:template>

	<xsl:template match="irb:BalanceExpense">
		<xsl:param name="isFirst" select="0"/>
	
		<xsl:variable name="rowspan">
			<xsl:value-of select="count(.//irb:PVD) + count(.//irb:Goods[not(irb:PVD)])"/>
		</xsl:variable>
		
		<xsl:variable name="content">
			<td class="bordered" rowspan="{$rowspan}">
				<xsl:apply-templates mode="GTD_num" select="irb:VTD"/>
			</td>
			<td class="bordered" rowspan="{$rowspan}">
				<xsl:value-of select="irb:Declarant/cat_ru:RFOrganizationFeatures/cat_ru:INN"/>
			</td>
			<td class="bordered" rowspan="{$rowspan}">
				<xsl:value-of select="irb:Declarant/cat_ru:OrganizationName"/>
				<xsl:if test="not(irb:Declarant/cat_ru:OrganizationName)">
					<xsl:value-of select="irb:Declarant/cat_ru:ShortName"/>
				</xsl:if>
			</td>
			<xsl:choose>
				<xsl:when test="not(irb:Goods)">
					<td class="bordered"/>
					<td class="bordered"/>
					<td class="bordered"/>
					<td class="bordered"/>
					<td class="bordered"/>
					<td class="bordered"/>
					<td class="bordered"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:apply-templates select="irb:Goods[1]">
						<xsl:with-param name="isFirst" select="1"/>
					</xsl:apply-templates>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		
		<xsl:choose>
			<xsl:when test="$isFirst = 0">
				<tr valign="top">
					<xsl:copy-of select="$content"/>
				</tr>
			</xsl:when>
			<xsl:otherwise>
				<xsl:copy-of select="$content"/>
			</xsl:otherwise>
		</xsl:choose>
		
		<xsl:apply-templates select="irb:Goods[position() &gt; 1]">
			<xsl:sort select="position(  )" order="ascending" data-type="number"/>
		</xsl:apply-templates>
		
	</xsl:template>

	<xsl:template match="irb:Goods">
		<xsl:param name="isFirst" select="0"/>
		
		<xsl:variable name="rowspan">
			<xsl:variable name="pvdCount" select="count(irb:PVD)"/>
			<xsl:choose>
				<xsl:when test="$pvdCount = 0">1</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="$pvdCount"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<xsl:variable name="content">
			<td class="bordered" rowspan="{$rowspan}">
				<xsl:value-of select="irb:GoodsNumber"/>
				<xsl:if test="irb:DecisionCode">
					<xsl:text> / </xsl:text>
					<xsl:value-of select="irb:DecisionCode"/>
				</xsl:if>
			</td>
			<td class="bordered" rowspan="{$rowspan}">
				<xsl:apply-templates mode="quantity" select="irb:DeclQuantity"/>
			</td>
			<td class="bordered" rowspan="{$rowspan}">
				<xsl:apply-templates mode="quantity" select="irb:InventQuantity"/>
			</td>
			<xsl:choose>
				<xsl:when test="not(irb:PVD)">
					<td class="bordered"/>
					<td class="bordered"/>
					<td class="bordered"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:apply-templates select="irb:PVD[1]">
						<xsl:with-param name="isFirst" select="1"/>
					</xsl:apply-templates>
				</xsl:otherwise>
			</xsl:choose>
			<td class="bordered" rowspan="{$rowspan}">
				<xsl:apply-templates mode="quantity" select="irb:RezQuantity"/>
			</td>
		</xsl:variable>
		<xsl:choose>
			<xsl:when test="$isFirst = 0">
				<tr valign="top">
					<xsl:copy-of select="$content"/>
				</tr>
			</xsl:when>
			<xsl:otherwise>
				<xsl:copy-of select="$content"/>
			</xsl:otherwise>
		</xsl:choose>
		<xsl:apply-templates select="irb:PVD[position() &gt; 1]">
			<xsl:sort select="position(  )" order="ascending" data-type="number"/>
		</xsl:apply-templates>
	</xsl:template>
	
	<xsl:template match="irb:PVD">
		<xsl:param name="isFirst" select="0"/>
		
		<xsl:variable name="content">
			<td class="bordered">
				<xsl:apply-templates mode="GTD_num" select="irb:PVDNumber"/>
			</td>
			<td class="bordered">
				<xsl:value-of select="irb:GoodsNumber"/>
				<xsl:if test="irb:DecisionCode">
					<xsl:text> / </xsl:text>
					<xsl:value-of select="irb:DecisionCode"/>
				</xsl:if>
			</td>
			<td class="bordered">
				<xsl:apply-templates mode="quantity" select="irb:DeclQuantity"/>
			</td>
		</xsl:variable>
		<xsl:choose>
			<xsl:when test="$isFirst = 0">
				<tr>
					<xsl:copy-of select="$content"/>
				</tr>
			</xsl:when>
			<xsl:otherwise>
				<xsl:copy-of select="$content"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<xsl:template mode="quantity" match="*">
		<xsl:if test="irb:NetWeightQuantity">
			<xsl:value-of select="irb:NetWeightQuantity"/>
			<!--xsl:text> кг</xsl:text-->
		</xsl:if>
		<xsl:if test="irb:GoodsQuantity">
			<xsl:value-of select="irb:GoodsQuantity"/>
			<!--xsl:text> м</xsl:text><sup>3</sup-->
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template mode="GTD_num" match="*">
		<xsl:value-of select="cat_ru:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:call-template name="num_date">
			<xsl:with-param name="dateIn" select="cat_ru:RegistrationDate"/>
		</xsl:call-template>
		<xsl:text>/</xsl:text>
		<xsl:value-of select="cat_ru:GTDNumber"/>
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
</xsl:stylesheet>
