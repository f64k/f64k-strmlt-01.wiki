<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.24.0" xmlns:stzb="urn:customs.ru:Information:CustomsDocuments:STZResponseBalance:5.25.0">
	<!-- Шаблон для типа STZResponseBalanceType -->
	<xsl:template match="stzb:STZResponseBalance">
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
										<b>Сведения об остатках товаров СТЗ</b>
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
							<td class="annot graphMain" style="width:50%">Тип документа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:choose>
									<xsl:when test="stzb:DocType='1'">
										<xsl:text>ответ на запрос об остатках</xsl:text>
									</xsl:when>
									<xsl:when test="stzb:DocType='2'">
										<xsl:text>результат списания остатков</xsl:text>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="stzb:DocType" />
									</xsl:otherwise>
								</xsl:choose>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Код вида документа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="stzb:DocKind" />
							</td>
						</tr>
					</table>
					<xsl:if test="stzb:RegNum">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Регистрационный номер Заявления/Разрешения на использование товаров СТЗ</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="stzb:RegNum" />
								</td>
							</tr>
						</table>
					</xsl:if>
					<div class="title marg-top">Разделы Заявления/Разрешения</div>
					<div>
						<xsl:for-each select="stzb:Section">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w" />
							</xsl:apply-templates>
						</xsl:for-each>
					</div>
					<xsl:if test="stzb:ReleaseIndicator">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">
									<xsl:variable name="docType" select="stzb:DocType"/>
									<xsl:choose>
										<xsl:when test="$docType = 1">
											<xsl:text>Признак достаточности остатков</xsl:text>
										</xsl:when>
										<xsl:when test="$docType = 2">
											<xsl:text>Признак успешного списания остатков</xsl:text>
										</xsl:when>
									</xsl:choose>
								</td>
								<td class="value graphMain" style="width:50%">
									<xsl:choose>
										<xsl:when test="stzb:ReleaseIndicator='true' or stzb:ReleaseIndicator='1'">
											<xsl:text>ДА</xsl:text>
										</xsl:when>
										<xsl:when test="stzb:ReleaseIndicator='false' or stzb:ReleaseIndicator='0'">
											<xsl:text>НЕТ</xsl:text>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="stzb:ReleaseIndicator" />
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

	<!-- Шаблон для типа stzb:BalanceQuantityType -->
	<xsl:template match="stzb:BalanceQuantity">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="stzb:NetWeightQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Списываемый вес нетто товара</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="stzb:NetWeightQuantity" mode="translate_number" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzb:NetWeightQuota">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Текущий остаток товара в кг</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="stzb:NetWeightQuota" mode="translate_number" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzb:SupplementaryGoodsQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Списываемое количество товара в дополнительной единице измерения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="stzb:SupplementaryGoodsQuantity" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzb:SupplementaryGoodsQuota">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Текущий остаток товара в дополнительной единице измерения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="stzb:SupplementaryGoodsQuota" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzb:MeasureIndicator">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак совпадения списываемых единиц измерения с единицами измерения остатка</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="stzb:MeasureIndicator='true' or stzb:MeasureIndicator='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="stzb:MeasureIndicator='false' or stzb:MeasureIndicator='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="stzb:MeasureIndicator" />
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzb:QuotaIndicator">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">
							<xsl:variable name="docType" select="//stzb:DocType"/>
							<xsl:choose>
								<xsl:when test="$docType = 1">
									<xsl:text>Признак достаточности остатков</xsl:text>
								</xsl:when>
								<xsl:when test="$docType = 2">
									<xsl:text>Признак успешного списания остатков</xsl:text>
								</xsl:when>
							</xsl:choose>
						
						</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="stzb:QuotaIndicator='true' or stzb:QuotaIndicator='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="stzb:QuotaIndicator='false' or stzb:QuotaIndicator='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="stzb:QuotaIndicator" />
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="stzb:DeclRegNum">
		<xsl:value-of select="cat_ru:CustomsCode" />
        <xsl:text>/</xsl:text>
		<xsl:call-template name="gtd_date">
		  <xsl:with-param name="dateIn" select="cat_ru:RegistrationDate" />
		</xsl:call-template>
        <xsl:text>/</xsl:text>
        <xsl:value-of select="cat_ru:GTDNumber" />
	</xsl:template>
	<!-- Шаблон для типа stzb:ManufacturedGoodsType -->
	<xsl:template match="stzb:Goods">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Порядковый номер позиции</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="stzb:Position" />
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование товара</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="stzb:GoodsDescription" />
					</td>
				</tr>
			</table>
			<xsl:if test="stzb:GoodsTNVEDCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код товара по ТН ВЭД ЕАЭС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="stzb:GoodsTNVEDCode" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzb:GoodsWeightQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вес товара</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="stzb:GoodsWeightQuantity" mode="translate_number" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzb:GoodsQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Количество товара</td>
						<td class="value graphMain" style="width:50%">
							<xsl:for-each select="stzb:GoodsQuantity">
								<xsl:apply-templates select=".">
									<xsl:with-param name="wdth" select="$w" />
								</xsl:apply-templates>; 
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzb:GoodsDecl">
				<div class="title marg-top">Сведения о товарах по ДТ</div>
				<div>
					<xsl:for-each select="stzb:GoodsDecl">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w" />
						</xsl:apply-templates>
					</xsl:for-each>
				</div>
			</xsl:if>
			<xsl:if test="stzb:UsedManufacturedGoods">
				<div class="title marg-top">Товары, вошедшие в состав изготовленных</div>
				<div>
					<xsl:for-each select="stzb:UsedManufacturedGoods">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w" />
						</xsl:apply-templates>
					</xsl:for-each>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа stzb:GoodsDeclType -->
	<xsl:template match="stzb:GoodsDecl">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Регистрационный номер ДТ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="stzb:DeclRegNum" />
					</td>
				</tr>
			</table>
			<div class="title marg-top">Товары ДТ</div>
			<div>
				<xsl:for-each select="stzb:GoodsDeclnfo">
					<xsl:apply-templates select=".">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</xsl:for-each>
			</div>
		</div>
	</xsl:template>
	<!-- Шаблон для типа stzb:GoodsDeclnfoType -->
	<xsl:template match="stzb:GoodsDeclnfo">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер товара в ДТ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="stzb:GoodsNumber" />
					</td>
				</tr>
			</table>
			<xsl:if test="stzb:GoodsWeightQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вес товара</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="stzb:GoodsWeightQuantity" mode="translate_number" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzb:GoodsQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Количество товара из ДТ, вошедшее в позицию</td>
						<td class="value graphMain" style="width:50%">
							<xsl:for-each select="stzb:GoodsQuantity">
								<xsl:apply-templates select=".">
									<xsl:with-param name="wdth" select="$w" />
								</xsl:apply-templates>; 
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzb:BalanceQuantity">
				<div class="title marg-top">Количество остатков товара ИМ78</div>
				<div>
					<xsl:apply-templates select="stzb:BalanceQuantity">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:SupplementaryQuantityType -->
	<xsl:template match="stzb:GoodsQuantity">
		<xsl:apply-templates select="catESAD_cu:GoodsQuantity" mode="translate_number" />
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="catESAD_cu:MeasureUnitQualifierName" />
		<xsl:if test="catESAD_cu:MeasureUnitQualifierCode">
			<xsl:text> (</xsl:text>
			<xsl:apply-templates select="catESAD_cu:MeasureUnitQualifierCode" />
			<xsl:text>)</xsl:text>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа stzb:RegNumType -->
	<xsl:template match="stzb:RegNum">
		<xsl:value-of select="stzb:CustomsCode" />
        <xsl:text>/</xsl:text>
		<xsl:call-template name="gtd_date">
		  <xsl:with-param name="dateIn" select="stzb:RegistrationDate" />
		</xsl:call-template>
        <xsl:text>/</xsl:text>
        <xsl:value-of select="stzb:Number" />
        <xsl:text>/</xsl:text>
        <xsl:value-of select="stzb:AddNumber" />
	</xsl:template>
	<!-- Шаблон для типа stzb:SectionType -->
	<xsl:template match="stzb:Section">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<b><xsl:value-of select="position()"/></b>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер раздела и подраздела Заявления/Разрешения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="stzb:SectionNum" />
					</td>
				</tr>
			</table>
			<xsl:if test="stzb:SubSectionNum">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер позиции подраздела Заявления/Разрешения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="stzb:SubSectionNum" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzb:SectionDescription">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание раздела Заявления/Разрешения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="stzb:SectionDescription" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzb:SubSectionDescription">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание подраздела Заявления/Разрешения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="stzb:SubSectionDescription" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzb:GoodsDescription">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание раздела/подраздела Заявления/Разрешения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="stzb:GoodsDescription" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzb:ObjectDescription">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание позиции подраздела</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="stzb:ObjectDescription" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzb:Goods">
				<div class="title marg-top">Товары раздела</div>
				<div>
					<xsl:for-each select="stzb:Goods">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w" />
						</xsl:apply-templates>
					</xsl:for-each>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:SupplementaryQuantityType -->
	<xsl:template match="stzb:SupplementaryGoodsQuantity | stzb:SupplementaryGoodsQuota">
		<xsl:apply-templates select="cat_ru:GoodsQuantity" mode="translate_number" />
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="cat_ru:MeasureUnitQualifierName" />
		<xsl:if test="cat_ru:MeasureUnitQualifierCode">
			<xsl:text> (</xsl:text>
			<xsl:apply-templates select="cat_ru:MeasureUnitQualifierCode" />
			<xsl:text>)</xsl:text>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа stzb:UsedManufacturedGoodsType -->
	<xsl:template match="stzb:UsedManufacturedGoods">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Порядковый номер позиции</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="stzb:Position" />
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование товара</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="stzb:GoodsDescription" />
					</td>
				</tr>
			</table>
			<xsl:if test="stzb:GoodsTNVEDCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код товара по ТН ВЭД ЕАЭС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="stzb:GoodsTNVEDCode" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<div class="title marg-top">Сведения о товарах по ДТ</div>
			<div>
				<xsl:for-each select="stzb:GoodsDecl">
					<xsl:apply-templates select=".">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
				</xsl:for-each>
			</div>
			<xsl:if test="stzb:GoodsWeightQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вес товара, использованного при изготовлении (кг)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="stzb:GoodsWeightQuantity" mode="translate_number" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="stzb:GoodsQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Количество товара, использованного при озготовлении в дополнительной единице измерения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:for-each select="stzb:GoodsQuantity">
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
	<xsl:template match="//*[local-name()='STZResponseBalance']//*" priority="-1">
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