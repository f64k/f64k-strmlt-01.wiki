<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cltESAD_cu="urn:customs.ru:CUESADCommonLeafTypes:5.17.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:fgr="urn:customs.ru:Information:SQDocuments:FtsGoodsReleaseMarkResorh:5.27.0">
	<!-- Шаблон для типа FtsGoodsReleaseMarkResorhType -->
	<xsl:template match="fgr:FtsGoodsReleaseMarkResorh">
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
										<b>Сведения из ЕАИС ТО о выпущенных маркированных товарах</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Время и дата запроса / ответа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="fgr:ReqDate" mode="russian_date"/>
								<xsl:text> </xsl:text>
								<xsl:value-of select="substring(fgr:ReqDate, 12, 8)"/>
							</td>
						</tr>
					</table>
					<xsl:if test="fgr:GoodsRelease">
						<div class="title marg-top">Выпущенные ДТ</div>
						<div>
							<xsl:apply-templates select="fgr:GoodsRelease">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="fgr:CodeResult">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код обработки запроса</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="fgr:CodeResult"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="fgr:Result">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Описание результатов обработки</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="fgr:Result"/>
								</td>
							</tr>
						</table>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="fgr:GTDNumber">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код таможенного органа, зарегистрировавшего документ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:CustomsCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата регистрации документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:RegistrationDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Порядковый номер документа по журналу регистрации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:GTDNumber"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа fgr:GoodsType -->
	<xsl:template match="fgr:Goods">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<tr>
			<td class="graphMain bordered">
				<xsl:apply-templates select="fgr:GoodsNumeric"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="fgr:CIMQuantity"/>
			</td>
			<td class="graphMain bordered">
				<xsl:if test="fgr:IdentificationMeansDetails">
					<xsl:apply-templates select="fgr:IdentificationMeansDetails">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</xsl:if>
			</td>
			<td class="graphMain bordered">
				<xsl:if test="fgr:PermitDoc">
					<xsl:apply-templates select="fgr:PermitDoc">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</xsl:if>
			</td>
			<td class="graphMain bordered">
				<xsl:for-each select="fgr:DrugStartingMaterialDetails">
					<xsl:if test="position() != 1"><br/></xsl:if>
					<xsl:apply-templates select="."/>
				</xsl:for-each>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="fgr:DecisionCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="fgr:DateInf" mode="russian_date"/>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа fgr:GoodsReleaseType -->
	<xsl:template match="fgr:GoodsRelease">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="fgr:GTDNumber">
				<div class="title marg-top">Регистрационный номер ДТ</div>
				<div>
					<xsl:apply-templates select="fgr:GTDNumber">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<div class="title marg-top">Товары ДТ</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Номер товара по ДТ</td>
						<td class="graphMain bordered">Общее количество кодов идентификации, содержащихся в средствах идентификации, нанесенных на каждую единицу товара, или на товарный ярлык или потребительскую упаковку (а в случае ее отсутствия – на первичную упаковку)</td>
						<td class="graphMain bordered">Перечень идентификационных номеров (идентификаторов) контрольных (идентификационных) знаков</td>
						<td class="graphMain bordered">Сведения о разрешительных документах</td>
						<td class="graphMain bordered">Сведения об идентификации исходного материала для производства лекарственных препаратов</td>
						<td class="graphMain bordered">Код решения таможенного органа</td>
						<td class="graphMain bordered">Дата решения</td>
					</tr>
					<xsl:for-each select="fgr:Goods">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код решения таможенного органа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="fgr:DecisionCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата решения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="fgr:DateInf" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<xsl:if test="fgr:DataSved">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата внесения сведений</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="fgr:DataSved" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	
	<xsl:template match="*[local-name() = 'DrugStartingMaterialDetails']">
		<xsl:apply-templates select="*[local-name() = 'StartingMaterialId']"/>
		<xsl:if test="*[local-name() = 'StartingMaterialName']">
			<br/>
			<xsl:apply-templates select="*[local-name() = 'StartingMaterialName']"/>
		</xsl:if>
		<xsl:if test="*[local-name() = 'StartingMaterialName']">
			<br/>
			<xsl:apply-templates select="*[local-name() = 'StartingMaterialName']"/>
		</xsl:if>
		<xsl:for-each select="*[local-name() = 'ProductSeriesId']">
			<br/>
			<xsl:apply-templates select="."/>
		</xsl:for-each>
		<xsl:for-each select="*[local-name() = 'ProductSeriesRangeDetails']">
			<br/>
			<xsl:apply-templates select="*[local-name() = 'FirstProductSeriesId']"/>
			<xsl:text>-</xsl:text>
			<xsl:apply-templates select="*[local-name() = 'LastProductSeriesId']"/>
		</xsl:for-each>
		<xsl:if test="*[local-name() = 'GoodsMeasure']">
			<br/>
			<xsl:apply-templates select="*[local-name() = 'GoodsMeasure']" mode="quantity"/>
		</xsl:if>
		<xsl:if test="*[local-name() = 'FactGoodsMeasure']">
			<br/>
			<xsl:apply-templates select="*[local-name() = 'FactGoodsMeasure']" mode="quantity"/>
		</xsl:if>
		<br/>
	</xsl:template>
	
	<xsl:template match="*" mode="quantity">
		<xsl:apply-templates select="*[local-name() = 'GoodsQuantity']"/>
		<xsl:if test="*[local-name() = 'MeasureUnitQualifierName']">
			<xsl:text>/</xsl:text>
			<xsl:apply-templates select="*[local-name() = 'MeasureUnitQualifierName']"/>
		</xsl:if>
	</xsl:template>

	<!-- Шаблон для типа fgr:IdentificationMeansDetailsType -->
	<xsl:template match="fgr:IdentificationMeansDetails">
		<xsl:if test="fgr:AggregationKindCode">
			<xsl:if test="position() != 1"><br/></xsl:if>
			<xsl:text> код уровня маркировки: </xsl:text>
			<xsl:value-of select="fgr:AggregationKindCode"/>
			<xsl:for-each select="fgr:IdentificationMeansItemDetails">
				<xsl:if test="fgr:IdentificationMeansKindCode">
					<xsl:if test="../../fgr:AggregationKindCode">
						<xsl:text>,</xsl:text>
					</xsl:if>
					<xsl:text> код вида средства идентификации: </xsl:text>
					<xsl:apply-templates select="fgr:IdentificationMeansKindCode"/>
				</xsl:if>
				<xsl:for-each select="fgr:IdentificationMeansDataUnitDetails">
					<xsl:if test="fgr:AIId">
						<xsl:if test="../fgr:IdentificationMeansKindCode">
							<xsl:text>,</xsl:text>
						</xsl:if>
						<xsl:text> цифровой ID: </xsl:text>
						<xsl:apply-templates select="fgr:AIId"/>
					</xsl:if>
					<xsl:if test="fgr:IdentifacationMeansUnitCharacterValueId">
						<xsl:if test="fgr:AIId">
							<xsl:text>,</xsl:text>
						</xsl:if>
						<xsl:text> значение: </xsl:text>
						<xsl:apply-templates select="fgr:IdentifacationMeansUnitCharacterValueId"/>
					</xsl:if>
				</xsl:for-each>
			</xsl:for-each>
		</xsl:if>
	</xsl:template>

	<!-- Шаблон для типа RUScat_ru:DocBaseV4Type -->
	<xsl:template match="fgr:PermitDoc">
		<xsl:if test="position() != 1"><br/></xsl:if>
		<xsl:for-each select="*">
			<xsl:choose>
				<xsl:when test="contains(local-name(), 'Number')"> № </xsl:when>
				<xsl:when test="contains(local-name(), 'Date')"> от </xsl:when>
				<xsl:otherwise> </xsl:otherwise>
			</xsl:choose>
			<xsl:choose>
				<xsl:when test="contains(local-name(), 'Date')">
					<xsl:apply-templates select="." mode="russian_date"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:apply-templates select="."/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:for-each>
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
	<xsl:template match="//*[local-name()='FtsGoodsReleaseMarkResorh']//*" priority="-1">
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
