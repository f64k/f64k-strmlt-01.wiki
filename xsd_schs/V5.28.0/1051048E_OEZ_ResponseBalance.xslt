<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.27.0" xmlns:oezb="urn:customs.ru:Information:CustomsDocuments:OEZ_ResponseBalance:5.27.0">
	<!-- Шаблон для типа OEZ_ResponseBalanceType -->
	<xsl:template match="oezb:OEZ_ResponseBalance">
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
										<b>Сведения об остатках товаров ОЭЗ</b>
										<br/>
										<xsl:choose>
											<xsl:when test="oezb:DocType='1'">
												<xsl:text>ответ на запрос об остатках</xsl:text>
											</xsl:when>
											<xsl:when test="oezb:DocType='2'">
												<xsl:text>результат списания остатков</xsl:text>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="oezb:DocType"/>
											</xsl:otherwise>
										</xsl:choose>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Код вида документа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:choose>
									<xsl:when test="oezb:DocKind='1'">
										<xsl:text>Опись документов о товарах ЕАЭС, вывозимых с территории ОЭЗ (по ПК 55н)</xsl:text>
									</xsl:when>
									<xsl:when test="oezb:DocKind='2'">
										<xsl:text>Опись документов о товарах ЕАЭС, вывозимых с территории ОЭЗ (по ПК 59н)</xsl:text>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="oezb:DocKind"/>
									</xsl:otherwise>
								</xsl:choose>
							</td>
						</tr>
					</table>
					<xsl:if test="oezb:RegNum">
						<div class="title marg-top">Опись документов о товарах ЕАЭС, вывозимых с территории ОЭЗ</div>
						<div>
							<xsl:apply-templates select="oezb:RegNum">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<div class="title marg-top">Товары описи</div>
					<xsl:for-each select="oezb:Goods">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
					<xsl:if test="oezb:ReleaseIndicator">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Признак успешного списания остатков /  Признак достаточности остатков</td>
								<td class="value graphMain" style="width:50%">
									<xsl:choose>
										<xsl:when test="oezb:ReleaseIndicator='true' or oezb:ReleaseIndicator='1'">
											<xsl:text>ДА</xsl:text>
										</xsl:when>
										<xsl:when test="oezb:ReleaseIndicator='false' or oezb:ReleaseIndicator='0'">
											<xsl:text>НЕТ</xsl:text>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="oezb:ReleaseIndicator"/>
										</xsl:otherwise>
									</xsl:choose>
								</td>
							</tr>
						</table>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа oezb:BalanceQuantityType -->
	<xsl:template match="oezb:BalanceQuantity">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:if test="oezb:NetWeightQuantity">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Списываемый вес нетто товара</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="oezb:NetWeightQuantity" mode="translate_number"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="oezb:NetWeightQuota">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Текущий остаток товара в кг</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="oezb:NetWeightQuota" mode="translate_number"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="oezb:SupplementaryGoodsQuantity">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Списываемое количество товара в ДЕИ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="oezb:SupplementaryGoodsQuantity" mode="quantity"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="oezb:SupplementaryGoodsQuota">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Списываемое количество товара в ДЕИ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="oezb:SupplementaryGoodsQuota" mode="quantity"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="oezb:MeasureIndicator">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак совпадения списываемых единиц измерения с единицами измерения остатка</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="oezb:MeasureIndicator='true' or oezb:MeasureIndicator='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="oezb:MeasureIndicator='false' or oezb:MeasureIndicator='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="oezb:MeasureIndicator"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="oezb:QuotaIndicator">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак достаточности остатков товара</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="oezb:QuotaIndicator='true' or oezb:QuotaIndicator='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="oezb:QuotaIndicator='false' or oezb:QuotaIndicator='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="oezb:QuotaIndicator"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа oezb:ManufacturedGoodsType -->
	<xsl:template match="oezb:Goods">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="annot graphMain" style="background-color: #aaa;">
				<b>Товар № <xsl:apply-templates select="oezb:Position"/>
				</b>
			</div>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Описание</td>
					<td class="value graphMain" style="width:50%">
						<xsl:for-each select="oezb:GoodsDescription">
							<xsl:if test="position()!=1">
								<br/>
							</xsl:if>
							<xsl:apply-templates select="."/>
						</xsl:for-each>
					</td>
				</tr>
			</table>
			<xsl:if test="oezb:GoodsTNVEDCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код ТН ВЭД</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="oezb:GoodsTNVEDCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="oezb:GoodsWeightQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вес</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="oezb:GoodsWeightQuantity" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="oezb:GoodsQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Количество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="oezb:GoodsQuantity" mode="quantity"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="oezb:GoodsDecl">
				<div class="annot graphMain">
					<b>Товары описи</b>
				</div>
				<table>
					<tbody>
						<tr>
							<td class="bordered graphMain">Рег.номер ДТ</td>
							<td class="bordered graphMain">Номер товара в ДТ</td>
							<td class="bordered graphMain">Вес товара</td>
							<td class="bordered graphMain">Кол-во товара из ДТ</td>
							<td class="bordered graphMain">Кол-во остатков</td>
							<td class="bordered graphMain">Признак успешного списания остатков /  Признак достаточности остатков</td>
						</tr>
						<xsl:apply-templates select="oezb:GoodsDecl"/>
					</tbody>
				</table>
				
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа oezb:GoodsDeclType -->
	<xsl:template match="oezb:GoodsDecl">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:variable name="rowspan">
			<xsl:choose>
				<xsl:when test="count(oezb:GoodsDeclnfo) &gt; 0">
					<xsl:value-of select="count(oezb:GoodsDeclnfo)"/>
				</xsl:when>
				<xsl:otherwise>1</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<tr>
			<td class="graphMain bordered" rowspan="{$rowspan}">
				<xsl:apply-templates select="oezb:DeclRegNum" mode="reg_num"/>
			</td>
			<xsl:apply-templates select="oezb:GoodsDeclnfo[1]"/>
		</tr>
		<xsl:if test="count(oezb:GoodsDeclnfo) &gt; 1">
			<tr>
				<xsl:apply-templates select="oezb:GoodsDeclnfo[position() &gt; 1]"/>
			</tr>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа oezb:GoodsDeclnfoType -->
	<xsl:template match="oezb:GoodsDeclnfo">
		<td class="graphMain bordered">
			<xsl:apply-templates select="oezb:GoodsNumber"/>
		</td>
		<td class="graphMain bordered">
			<xsl:apply-templates select="oezb:GoodsWeightQuantity" mode="translate_number"/>
		</td>
		<td class="graphMain bordered">
			<xsl:if test="oezb:GoodsQuantity">
				<xsl:apply-templates select="oezb:GoodsQuantity" mode="quantity"/>
			</xsl:if>
		</td>
		<td class="graphMain bordered">
			<xsl:if test="oezb:BalanceQuantity">
				<xsl:apply-templates select="oezb:BalanceQuantity"/>
			</xsl:if>
		</td>
		<td class="graphMain bordered">
			<xsl:choose>
				<xsl:when test="oezb:ReleaseIndicator='true' or oezb:ReleaseIndicator='1'">
					<xsl:text>ДА</xsl:text>
				</xsl:when>
				<xsl:when test="oezb:ReleaseIndicator='false' or oezb:ReleaseIndicator='0'">
					<xsl:text>НЕТ</xsl:text>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="oezb:ReleaseIndicator"/>
				</xsl:otherwise>
			</xsl:choose>
		</td>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:SupplementaryQuantityType -->
	<xsl:template match="*" mode="quantity">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:if test="position()!=1">
			<br/>
		</xsl:if>
		<xsl:apply-templates select="*[local-name() = 'GoodsQuantity']" mode="translate_number"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="*[local-name() = 'MeasureUnitQualifierName']"/>
		<xsl:text> (</xsl:text>
		<xsl:apply-templates select="*[local-name() = 'MeasureUnitQualifierCode']"/>
		<xsl:text>)</xsl:text>
	</xsl:template>
	<!-- Шаблон для типа oezb:RegNumType -->
	<xsl:template match="oezb:RegNum">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Регистрационный номер</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="." mode="reg_num"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<xsl:template match="*" mode="reg_num">
		<xsl:apply-templates select="*[1]"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="*[2]" mode="num_date"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="*[3]"/>
		<xsl:if test="*[4]">
			<xsl:text>/</xsl:text>
			<xsl:apply-templates select="*[4]"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:SupplementaryQuantityType -->
	<xsl:template match="oezb:SupplementaryGoodsQuantity">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Количество товара в единице измерения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:GoodsQuantity" mode="translate_number"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:MeasureUnitQualifierName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Условное обозначение единицы измерения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:MeasureUnitQualifierName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:MeasureUnitQualifierCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код единицы измерения в соответствии с единицами измерения, применяемыми в ТН ВЭД ЕАЭС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:MeasureUnitQualifierCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:SupplementaryQuantityType -->
	<xsl:template match="oezb:SupplementaryGoodsQuota">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Количество товара в единице измерения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:GoodsQuantity" mode="translate_number"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:MeasureUnitQualifierName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Условное обозначение единицы измерения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:MeasureUnitQualifierName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:MeasureUnitQualifierCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код единицы измерения в соответствии с единицами измерения, применяемыми в ТН ВЭД ЕАЭС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:MeasureUnitQualifierCode"/>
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
	<xsl:template match="//*[local-name()='OEZ_ResponseBalance']//*" priority="-1">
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
