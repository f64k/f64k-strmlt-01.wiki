<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:arr="urn:customs.ru:Information:CustomsDocuments:ATA_RevealedRisks:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0">
	<!-- Шаблон для типа ATA_RevealedRisksType -->
	<xsl:template match="arr:ATA_RevealedRisks">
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
										<b>Результат выявления рисков по карнету АТА</b>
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
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Идентификатор сообщения с информацией о товарах, перемещаемых с применением карнета АТА, по которым выявлялись риски</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="arr:TransportID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="arr:Profiles">
						<div class="title marg-top">Выявленные профили рисков</div>
						<xsl:for-each select="arr:Profiles">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</xsl:if>
					<xsl:if test="arr:Consigment">
						<div class="title marg-top">Партия товаров, на которой сработал ПР</div>
						<div>
							<xsl:apply-templates select="arr:Consigment">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа arr:ConsigmentType -->
	<xsl:template match="arr:Consigment">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="arr:ProfileRef">
				<div class="title marg-top">Ссылки на ПР, которые сработали на документ в целом</div>
				<table class="bordered">
					<tbody>
						<tr class="title"/>
						<xsl:for-each select="arr:ProfileRef">
							<xsl:apply-templates select="." mode="double">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="arr:Goods">
				<div class="title marg-top">Товары, на которых выявлены риски</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered" style="width: 25%">Порядковый номер товара в основном спике карнета АТА</td>
							<td class="graphMain bordered">Ссылка</td>
						</tr>
						<xsl:for-each select="arr:Goods">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа arr:GoodsType -->
	<xsl:template match="arr:Goods">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="arr:GoodsNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="arr:ProfileRef">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа arr:MeasureAttributeType -->
	<xsl:template match="arr:MeasureAttribute">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<br/>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код характеристики досмотра/осмотра</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="arr:MeasureAttributeCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Значение характеристики досмотра/осмотра</td>
					<td class="value graphMain" style="width:50%">
						<xsl:for-each select="arr:MeasureAttributeValue">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:apply-templates select="."/>
					</xsl:for-each>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак, определяющий возможность выбора значения характерисики таможенного досмотра</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="arr:MeasureAttributeNecessary=0">
								<xsl:text>возможно выбирать значения характеристик таможенного досмотра</xsl:text>
							</xsl:when>
							<xsl:when test="arr:MeasureAttributeNecessary=1">
								<xsl:text>возможность выбора отсутствует (досмотр применяется в соответствии со значениями характеристик</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="arr:MeasureAttributeNecessary"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа arr:MinimizeMeasureInfoType -->
	<xsl:template match="arr:MinimizeMeasuresInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<br/>
			<xsl:if test="arr:MinimizeMeasureCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код меры по минимизации рисков</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="arr:MinimizeMeasureCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="arr:MinimizeMeasureMainCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код главной меры по минимизации рисков</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="arr:MinimizeMeasureMainCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак обязательности применения меры по минимизации рисков</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
						<xsl:when test="arr:MinimizeMeasureNecessity=0">
							<xsl:text>применять меру не обязательно</xsl:text>
						</xsl:when>
						<xsl:when test="arr:MinimizeMeasureNecessity=1">
							<xsl:text>мера должна быть применена обязательно</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="arr:MinimizeMeasureNecessity"/>
						</xsl:otherwise>
					</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак применения мер по минимизации рисков</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="arr:MinimizeMeasureUse"/>
					</td>
				</tr>
			</table>
			<xsl:if test="arr:MeasureDescription">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Примечание к мере по минимизации рисков</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="arr:MeasureDescription"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="arr:MeasurePrescription">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Особенности применения меры по минимизации рисков</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="arr:MeasurePrescription"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="arr:QuestionText">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вопросы, поставленные эксперту</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="arr:QuestionText"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="arr:MeasureAttribute">
				<xsl:apply-templates select="arr:MeasureAttribute">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа arr:ProfileRefType -->
	<xsl:template match="arr:ProfileRef">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w - 10}mm; max-width:{$w - 10}mm; padding-left:5mm;">
			<tr/>
		</div>
	</xsl:template>
	<!-- Шаблон с дублирующимся match закомментирован -->
	<xsl:template match="arr:ProfileRef" mode="double">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"/>
	</xsl:template>
	<!-- Шаблон для типа arr:ProfilesType -->
	<xsl:template match="arr:Profiles">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<br/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код вида профиля риска</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="arr:DocumentSignCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код таможенного органа, разработавшего ПР/ЦПР</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="arr:DivisionCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата регистрации ПР/ЦПР</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="arr:RegistryDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Порядковый номер ПР/ЦПР</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="arr:SequenceNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Порядковый номер версии ПР/ЦПР</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="arr:VersionNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код типового критерия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="arr:CriterionCode"/>
					</td>
				</tr>
			</table>
			<xsl:if test="arr:ActivityCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код направления деятельности подразделения, по наравлению которого выявлен риск</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="arr:ActivityCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак формализации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
						<xsl:when test="arr:FormalizedType=0">
							<xsl:text>неформализован</xsl:text>
						</xsl:when>
						<xsl:when test="arr:FormalizedType=1">
							<xsl:text>формализован</xsl:text>
						</xsl:when>
						<xsl:when test="arr:FormalizedType=2">
							<xsl:text>формализован частично</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:apply-templates select="arr:FormalizedType"/>
						</xsl:otherwise>
					</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата начала действия ПР</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="arr:BeginDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<xsl:if test="arr:PRNote">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Примечание к области риска</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="arr:PRNote"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="arr:PRNote">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Примечание к мерам</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="arr:DescriptionMeasure"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="arr:MinimizeMeasuresInfo">
				<br/>
				<xsl:apply-templates select="arr:MinimizeMeasuresInfo">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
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
	<xsl:template name="gtd_date">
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
	<xsl:template match="//*[local-name()='ATA_RevealedRisks']//*" priority="-1">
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
	<xsl:template match="*" mode="gtd_date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="gtd_date">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="time">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:value-of select="substring(., 1, 8)"/>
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
