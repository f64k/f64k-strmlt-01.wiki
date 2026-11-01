<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cltESAD_cu="urn:customs.ru:CUESADCommonLeafTypes:5.17.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:rep="urn:customs.ru:Information:CustomsDocuments:ReviseExportPassDT:5.26.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<!-- Шаблон для типа ReviseExportPassDTType -->
	<xsl:template match="rep:ReviseExportPassDT">
		<xsl:param name="w" select="190"/>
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

					.arial
					{font-family: Arial;}
				</style>
			</head>
			<body>
				<div class="page" style="width: {$w}mm;">
					<table>
						<tbody>
							<tr>
								<td align="center" class="title">
									<font size="4">
										<b>Документ отчетности ОЭЗ</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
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
					</xsl:if>
					<xsl:if test="rep:OEZ_ExportPassNum">
						<div class="title marg-top">Ранее оформляемые документы на выезд</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Номер раннее оформленного<br/>документа на выезд</td>
									<td class="graphMain bordered">Номер ДТ</td>
									<td class="graphMain bordered">ID бизнес процесса</td>
									<td class="graphMain bordered">Данные ОБЭД</td>
								</tr>
								<xsl:for-each select="rep:OEZ_ExportPassNum">
									<xsl:apply-templates select=".">
										<xsl:with-param name="wdth" select="$w"/>
									</xsl:apply-templates>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="rep:DTInfo">
						<div class="title marg-top">Номера ДТ</div>
						<xsl:for-each select="rep:DTInfo">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа rep:DTInfoType -->
	<xsl:template match="rep:DTInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="rep:GTDInfo">
				<div class="title marg-top" style="background-color:#ccc;">Рег.номер ДТ</div>
				<xsl:apply-templates select="rep:GTDInfo">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</xsl:if>
			<xsl:if test="rep:DTGoods">
				<div class="title marg-top">Товар ДТ</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Информация по товару из ДТ</td>
							<td class="graphMain bordered">Суммарная информация по разрешениям на вывоз по указанной ДТ (масса / количество)</td>
							<td class="graphMain bordered">Текущие значения по вывозу</td>
							<td class="graphMain bordered">Остаток (масса / количество)</td>
							<td class="graphMain bordered">Признак отсутствия товара в ДТ</td>
							<!--td class="graphMain bordered">Признак отсутствия товарной части у ДТ в исходном документе</td-->
						</tr>
						<xsl:apply-templates select="rep:DTGoods"/>
					</tbody>
				</table>
			</xsl:if>
			<div class="title marg-top">Признак отсутствия ДТ в витрине </div>
			<xsl:choose>
				<xsl:when test="rep:NotFound='true' or rep:NotFound='1'">
					<!--span class="arial" style="color: red;">Номер ДТ не найден в ОБЭД</span-->
					<span class="arial" style="color: red;">Номер ДТ не указан в уведомлении или ДТ не найдена в ОБЭД</span>
				</xsl:when>
				<xsl:otherwise>
					<xsl:text>-</xsl:text>
				</xsl:otherwise>
			</xsl:choose>
		</div>
	</xsl:template>
	<xsl:template match="rep:DTGoods">
		<tr valign="top">
			<td class="graphMain bordered">
				<xsl:apply-templates select="rep:DTGoodsInfo" mode="goodsInfo"/>
			</td>
			<td class="graphMain bordered">
				<xsl:choose>
					<xsl:when test="rep:SummValues/rep:WeightQuantity">
						<xsl:apply-templates select="rep:SummValues/rep:WeightQuantity"/>
					</xsl:when>
					<xsl:otherwise>-</xsl:otherwise>
				</xsl:choose>
				<xsl:text>/</xsl:text>
				<xsl:choose>
					<xsl:when test="rep:SummValues/rep:GoodsQuantity">
						<xsl:apply-templates select="rep:SummValues/rep:GoodsQuantity"/>
					</xsl:when>
					<xsl:otherwise>-</xsl:otherwise>
				</xsl:choose>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rep:NewValues" mode="goodsInfo"/>
				<xsl:choose>
					<xsl:when test="rep:NewValues/rep:SupplementaryQuantityNotMatch='1'">
						<br/>
						<span class="arial" style="color: red;">Доп. единицы измерения из товара в ДТ не совпадают с доп. единицами измерения из товара в предварительном уведомлении</span>
					</xsl:when>
					<xsl:when test="rep:NewValues/rep:SupplementaryQuantityNotMatch='2'">
						<br/>
						<span class="arial" style="color: red;">Доп. единицы измерения присутствуют в ДТ, но отсутствуют в предварительном уведомлении</span>
					</xsl:when>
					<xsl:when test="rep:NewValues/rep:SupplementaryQuantityNotMatch='3'">
						<br/>
						<span class="arial" style="color: red;">Доп. единицы измерения отсутствуют в ДТ, но присутствуют в предварительном уведомлении</span>
					</xsl:when>
				</xsl:choose>
				<xsl:if test="rep:NewValues/rep:DuplicationGoods='1'">
					<br/>
					<span class="arial" style="color: red;">Выявлены дубли товаров в рамках одной ДТ</span>
				</xsl:if>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rep:Balance"/>
			</td>
			<td class="graphMain bordered">
				<xsl:choose>
					<xsl:when test="rep:NotFoundDTGoods='1'">
						<span class="arial" style="color: red;">Номер товара не найден в ОБЭД</span>
					</xsl:when>
					<xsl:when test="rep:NotFoundDTGoods='2'">
						<span class="arial" style="color: red;">У товара отсутствуют количественные характеристики</span>
					</xsl:when>
					<xsl:otherwise>
						<xsl:text>-</xsl:text>
					</xsl:otherwise>
				</xsl:choose>
			</td>
			<!--td class="graphMain bordered">
				<xsl:choose>
					<xsl:when test="rep:NotFoundExportNotifGoods='1'">
						<span class="arial" style="color: red;">В предварительном уведомлении у ДТ отсутствует товарная часть</span>
					</xsl:when>
					<xsl:otherwise>
						<xsl:text>-</xsl:text>
					</xsl:otherwise>
				</xsl:choose>
			</td-->
		</tr>
	</xsl:template>
	
	<xsl:template match="rep:Balance">
		<xsl:variable name="full_mass" select="number(../rep:DTGoodsInfo/rep:NetWeightQuantity)"/>
		<xsl:variable name="prev_mass" select="number(../rep:SummValues/rep:WeightQuantity)"/>
		<xsl:variable name="curr_mass" select="number(../rep:NewValues/rep:WeightQuantity)"/>
		<xsl:variable name="total_mass" select="number($prev_mass) + number($curr_mass)"/>
		<xsl:variable name="full_quant" select="number(../rep:DTGoodsInfo/rep:SupplementaryQuantity/cat_ru:GoodsQuantity)"/>
		<xsl:variable name="prev_quant" select="number(../rep:SummValues/rep:GoodsQuantity)"/>
		<xsl:variable name="curr_quant" select="number(../rep:NewValues/rep:SupplementaryQuantity/cat_ru:GoodsQuantity)"/>
		<xsl:variable name="total_quant" select="number($prev_quant) + number($curr_quant)"/>
		<xsl:choose>
			<xsl:when test="number($total_mass)>number($full_mass) or rep:WeightQuantity='-*'">
				<span class="arial" style="color: red;">
					<xsl:apply-templates select="rep:WeightQuantity"/>
				</span>
			</xsl:when>
			<xsl:otherwise>
				<xsl:apply-templates select="rep:WeightQuantity"/>
			</xsl:otherwise>
		</xsl:choose>
		<xsl:text>/</xsl:text>
		<xsl:choose>
			<xsl:when test="number($total_quant)>number($full_quant) or ../rep:NewValues/rep:SupplementaryQuantityNotMatch or rep:GoodsQuantity='-*'">
				<span class="arial" style="color: red;">
					<xsl:apply-templates select="rep:GoodsQuantity"/>
				</span>
			</xsl:when>
			<xsl:when test="rep:GoodsQuantity!='-*' and not(../rep:NewValues/rep:SupplementaryQuantityNotMatch)">
				<xsl:apply-templates select="rep:GoodsQuantity"/>
			</xsl:when>
			<xsl:otherwise>-</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	
	<xsl:template match="*" mode="goodsInfo">
		<xsl:apply-templates select="rep:GoodsNumeric"/>
		<xsl:if test="rep:NetWeightQuantity or rep:WeightQuantity">
			<br/>
			<xsl:text>Вес (кг): </xsl:text>
			<xsl:apply-templates select="rep:NetWeightQuantity|rep:WeightQuantity"/>
		</xsl:if>
		<xsl:if test="rep:SupplementaryQuantity">
			<br/>
			<xsl:text>Кол-во: </xsl:text>
			<xsl:apply-templates select="rep:SupplementaryQuantity"/>
		</xsl:if>
	</xsl:template>
	
	<xsl:template match="rep:SupplementaryQuantity">
		<xsl:if test="position()!=1">; </xsl:if>
		<xsl:apply-templates select="cat_ru:GoodsQuantity"/>
		<xsl:if test="cat_ru:MeasureUnitQualifierName">
			<xsl:text> </xsl:text>
			<xsl:apply-templates select="cat_ru:MeasureUnitQualifierName"/>
		</xsl:if>
		<xsl:if test="cat_ru:MeasureUnitQualifierCode">
			<xsl:text> (</xsl:text>
			<xsl:apply-templates select="cat_ru:MeasureUnitQualifierCode"/>
			<xsl:text>)</xsl:text>
		</xsl:if>
	</xsl:template>
	
	<!-- Шаблон для типа rep:GTDInfoType -->
	<xsl:template match="rep:GTDInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:CustomsCode"/>
						<xsl:text>/</xsl:text>
						<xsl:apply-templates select="cat_ru:RegistrationDate" mode="num_date"/>
						<xsl:text>/</xsl:text>
						<xsl:apply-templates select="cat_ru:GTDNumber"/>
					</td>
				</tr>
			</table>
			<xsl:if test="rep:BusinessProcessId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ID бизнес процесса</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rep:BusinessProcessId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rep:CustomsModeCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код таможенной процедуры</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rep:CustomsModeCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rep:OBED">
				<div class="title marg-top">Данные ОБЭД</div>
				<div>
					<xsl:apply-templates select="rep:OBED">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rep:OBEDType -->
	<xsl:template match="rep:OBED">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:for-each select="*">
			<xsl:if test="position()!=1">
				<xsl:text>; </xsl:text>
			</xsl:if>
			<xsl:apply-templates select="."/>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа rep:OEZ_ExportPassNumType -->
	<xsl:template match="rep:OEZ_ExportPassNum">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
		<tr valign="top">
			<td class="graphMain bordered">
				<xsl:apply-templates select="rep:CustomsCode"/>
				<xsl:text>/</xsl:text>
				<xsl:apply-templates select="rep:RegistrationDate" mode="num_date"/>
				<xsl:text>/</xsl:text>
				<xsl:apply-templates select="rep:Number"/>
			</td>
			<td class="graphMain bordered">
				<xsl:for-each select="rep:DTNumber">
					<xsl:if test="position()!=1"><br/></xsl:if>
					<xsl:apply-templates select="cat_ru:CustomsCode"/>
					<xsl:text>/</xsl:text>
					<xsl:apply-templates select="cat_ru:RegistrationDate" mode="num_date"/>
					<xsl:text>/</xsl:text>
					<xsl:apply-templates select="cat_ru:GTDNumber"/>
				</xsl:for-each>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="rep:BusinessProcessId"/>
			</td>
			<td class="graphMain bordered">
				<xsl:if test="rep:OBED">
					<xsl:apply-templates select="rep:OBED">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</xsl:if>
			</td>
		</tr>
		<!--/div-->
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
	<xsl:template match="//*[local-name()='ReviseExportPassDT']//*" priority="-1">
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