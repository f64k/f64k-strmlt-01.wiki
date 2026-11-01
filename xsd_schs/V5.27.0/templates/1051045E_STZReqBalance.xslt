<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.27.0" xmlns:stzrb="urn:customs.ru:Information:CustomsDocuments:STZReqBalance:5.27.0">
	<!-- Шаблон для типа STZReqBalanceType -->
	<xsl:template match="stzrb:STZReqBalance">
		<xsl:param name="w" select="190" />
		<html>
			<head>
				<style>
					body
					{background: #cccccc;}

					div
					{white-space: normal;}

					div.page
					{margin: 10px auto;
					margin-top: 6pt;
					margin-bottom: 6pt;
					padding: 10mm 10mm 10mm 20mm;
					background: #ffffff;
					border: solid 1pt #000000;}

					.marg-top
					{margin-top:5mm;}

					table
					{width: 100%;
					border: 0;
					empty-cells: show;
					border-collapse: collapse;
					margin-top: 1px;}

					table.border tr td
					{border: 1px solid windowtext;}

					.value
					{border-bottom: solid 1px black;
					font-family: Arial;
					font-size: 11pt;
					font-style: italic;}

					.annot
					{font-family: Arial;
					font-size: 11pt;}

					.title
					{font-weight:bold;
					font-family: Arial;
					font-size: 11pt;}

					tr.title td
					{font-weight:bold;
					font-family: Arial;
					font-size: 9pt;}

					.bordered
					{border-collapse: collapse;}

					td.bordered
					{border: solid 1px windowtext;}

					td.graphMain
					{vertical-align:top;}

					td.value.graphMain
					{vertical-align:bottom;}
				</style>
			</head>
			<body>
				<div class="page" style="width: {$w}mm;">
					<table>
						<tbody>
							<tr>
								<td align="center" class="title">
									<font size="4">
										<b>Запрос на списание остатков товаров, помещенных под процедуру СТЗ по документам, отличным от декларации на товары</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br />
					<table>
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
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Тип запроса</td>
							<td class="value graphMain" style="width:50%">
								<xsl:choose>
									<xsl:when test="stzrb:DocType='1'">
										<xsl:text>запрос остатков</xsl:text>
									</xsl:when>
									<xsl:when test="stzrb:DocType='2'">
										<xsl:text>запроса на списание</xsl:text>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="stzrb:DocType" />
									</xsl:otherwise>
								</xsl:choose>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата запроса</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="stzrb:DocDate" mode="russian_date" />
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Код вида документа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="stzrb:DocKind" />
							</td>
						</tr>
					</table>
					<xsl:if test="stzrb:RegNum">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Регистрационный номер Заявления/Разрешения на использование товаров СТЗ</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="stzrb:RegNum" />
								</td>
							</tr>
						</table>
					</xsl:if>
					<div class="title marg-top">Разделы Заявления/Разрешения</div>
					<div>
						<xsl:for-each select="stzrb:Section">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w" />
							</xsl:apply-templates>
						</xsl:for-each>
					</div>
				</div>
			</body>
		</html>
	</xsl:template>

	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="stzrb:DeclRegNum">
		<xsl:value-of select="cat_ru:CustomsCode" />
        <xsl:text>/</xsl:text>
		<xsl:call-template name="gtd_date">
		  <xsl:with-param name="dateIn" select="cat_ru:RegistrationDate" />
		</xsl:call-template>
        <xsl:text>/</xsl:text>
        <xsl:value-of select="cat_ru:GTDNumber" />
	</xsl:template>
	<!-- Шаблон для типа stzrb:ManufacturedGoodsType -->
	<xsl:template match="stzrb:Goods">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Порядковый номер позиции</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="stzrb:Position" />
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование товара</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="stzrb:GoodsDescription" />
					</td>
				</tr>
			</table>
			<xsl:if test="stzrb:GoodsTNVEDCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код товара по ТН ВЭД ЕАЭС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="stzrb:GoodsTNVEDCode" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzrb:GoodsWeightQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вес товара</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="stzrb:GoodsWeightQuantity" mode="translate_number" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzrb:GoodsQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Количество товара</td>
						<td class="value graphMain" style="width:50%">
							<xsl:for-each select="stzrb:GoodsQuantity">
								<xsl:apply-templates select=".">
									<xsl:with-param name="wdth" select="$w" />
								</xsl:apply-templates>; 
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzrb:GoodsDecl">
				<div class="title marg-top">Сведения о товарах по ДТ</div>
				<div>
					<xsl:for-each select="stzrb:GoodsDecl">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w" />
						</xsl:apply-templates>
					</xsl:for-each>
				</div>
			</xsl:if>
			<xsl:if test="stzrb:UsedManufacturedGoods">
				<div class="title marg-top">Товары, вошедшие в состав изготовленных</div>
				<div>
					<xsl:for-each select="stzrb:UsedManufacturedGoods">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w" />
						</xsl:apply-templates>
					</xsl:for-each>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа stzrb:GoodsDeclType -->
	<xsl:template match="stzrb:GoodsDecl">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Регистрационный номер ДТ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="stzrb:DeclRegNum" />
					</td>
				</tr>
			</table>
			<div class="title marg-top">Товары ДТ</div>
			<div>
				<xsl:for-each select="stzrb:GoodsDeclnfo">
					<xsl:apply-templates select=".">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</xsl:for-each>
			</div>
		</div>
	</xsl:template>
	<!-- Шаблон для типа stzrb:GoodsDeclnfoType -->
	<xsl:template match="stzrb:GoodsDeclnfo">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер товара в ДТ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="stzrb:GoodsNumber" />
					</td>
				</tr>
			</table>
			<xsl:if test="stzrb:GoodsWeightQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вес товара</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="stzrb:GoodsWeightQuantity" mode="translate_number" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzrb:GoodsQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Количество товара из ДТ, вошедшее в позицию</td>
						<td class="value graphMain" style="width:50%">
							<xsl:for-each select="stzrb:GoodsQuantity">
								<xsl:apply-templates select=".">
									<xsl:with-param name="wdth" select="$w" />
								</xsl:apply-templates>; 
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:SupplementaryQuantityType -->
	<xsl:template match="stzrb:GoodsQuantity">
		<xsl:apply-templates select="catESAD_cu:GoodsQuantity" mode="translate_number" />
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="catESAD_cu:MeasureUnitQualifierName" />
		<xsl:if test="catESAD_cu:MeasureUnitQualifierCode">
			<xsl:text> (</xsl:text>
			<xsl:apply-templates select="catESAD_cu:MeasureUnitQualifierCode" />
			<xsl:text>)</xsl:text>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа stzrb:RegNumType -->
	<xsl:template match="stzrb:RegNum">
		<xsl:value-of select="stzrb:CustomsCode" />
        <xsl:text>/</xsl:text>
		<xsl:call-template name="gtd_date">
		  <xsl:with-param name="dateIn" select="stzrb:RegistrationDate" />
		</xsl:call-template>
        <xsl:text>/</xsl:text>
        <xsl:value-of select="stzrb:Number" />
        <xsl:text>/</xsl:text>
        <xsl:value-of select="stzrb:AddNumber" />
	</xsl:template>
	<!-- Шаблон для типа stzrb:SectionType -->
	<xsl:template match="stzrb:Section">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<b><xsl:value-of select="position()"/></b>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер раздела и подраздела Заявления/Разрешения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="stzrb:SectionNum" />
					</td>
				</tr>
			</table>
			<xsl:if test="stzrb:SubSectionNum">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер позиции подраздела Заявления/Разрешения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="stzrb:SubSectionNum" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzrb:SectionDescription">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание раздела Заявления/Разрешения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="stzrb:SectionDescription" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzrb:SubSectionDescription">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание подраздела Заявления/Разрешения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="stzrb:SubSectionDescription" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzrb:GoodsDescription">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание раздела/подраздела Заявления/Разрешения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="stzrb:GoodsDescription" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzrb:ObjectDescription">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание позиции подраздела</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="stzrb:ObjectDescription" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzrb:Goods">
				<div class="title marg-top">Товары раздела</div>
				<div>
					<xsl:for-each select="stzrb:Goods">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w" />
						</xsl:apply-templates>
					</xsl:for-each>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа stzrb:UsedManufacturedGoodsType -->
	<xsl:template match="stzrb:UsedManufacturedGoods">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Порядковый номер позиции</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="stzrb:Position" />
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование товара</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="stzrb:GoodsDescription" />
					</td>
				</tr>
			</table>
			<xsl:if test="stzrb:GoodsTNVEDCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код товара по ТН ВЭД ЕАЭС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="stzrb:GoodsTNVEDCode" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<div class="title marg-top">Сведения о товарах по ДТ</div>
			<div>
				<xsl:for-each select="stzrb:GoodsDecl">
					<xsl:apply-templates select=".">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</xsl:for-each>
			</div>
			<xsl:if test="stzrb:GoodsWeightQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вес товара, использованного при изготовлении (кг)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="stzrb:GoodsWeightQuantity" mode="translate_number" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzrb:GoodsQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Количество товара, использованного при озготовлении в дополнительной единице измерения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:for-each select="stzrb:GoodsQuantity">
								<xsl:apply-templates select=".">
									<xsl:with-param name="wdth" select="$w" />
								</xsl:apply-templates>; 
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<xsl:template name="russian_date">
		<xsl:param name="dateIn" />
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)" />
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,6,2)" />
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,1,4)" />
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn" />
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="//*[local-name()='STZReqBalance']//*" priority="-1">
		<xsl:variable name="xpath">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="current()" />
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath}">
			<xsl:apply-templates />
		</element>	
	</xsl:template>
	<xsl:template name="get_xpath">
		<xsl:param name="node" select="." />
		<xsl:variable name="xpath">
			<xsl:for-each select="$node/ancestor-or-self::*">
				<xsl:variable name="name">
					<xsl:value-of select="name()" />
				</xsl:variable>
				<xsl:variable name="pos">
					<xsl:value-of select="count(node()/parent::*/preceding-sibling::*[name()=$name])" />
				</xsl:variable>
				<xsl:choose>
					<xsl:when test="position()=last()">
						<xsl:value-of select="concat($name,'[',$pos,']')" />
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="concat($name,'[',$pos,']','/')" />
					</xsl:otherwise>
				</xsl:choose>
			</xsl:for-each>
		</xsl:variable>
		<xsl:value-of select="$xpath" />
	</xsl:template>
	<xsl:template match="*" mode="date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="." />
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="." />
			</xsl:call-template>
		</element>	
	</xsl:template>
	<xsl:template match="*" mode="russian_date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="." />
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="." />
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
	<xsl:template match="*" mode="translate_number">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="." />
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:value-of select="translate(.,'.', ',')" />
		</element>
	</xsl:template>
</xsl:stylesheet>