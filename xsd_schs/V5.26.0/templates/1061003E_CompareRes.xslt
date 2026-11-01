<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cmr="urn:customs.ru:Information:CustomsDocuments:CompareRes:5.26.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<!-- Шаблон для типа CompareResType -->
	<xsl:template match="cmr:CompareRes">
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
										<b>Результат сравнения электронных документов</b>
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
					</xsl:if-->
					<div class="title marg-top">Группы сравнения</div>
					<!--table class="bordered">
						<tbody>
							<tr class="title">
								<td class="graphMain bordered">Наименование группы</td>
								<td class="graphMain bordered">Сравниваемые элементы</td>
							</tr-->
							<xsl:for-each select="cmr:Group">
								<xsl:apply-templates select=".">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</xsl:for-each>
						<!--/tbody>
					</table-->
					<br/>
					<xsl:if test="cmr:DocCompare">
						<div class="title marg-top">Сравниваемые документы</div>
						<table>
							<tbody>
								<tr>
									<td class="bordered graphMain value">Наименование</td>
									<td class="bordered graphMain value">Номер</td>
									<td class="bordered graphMain value">ID</td>
									<td class="bordered graphMain value">Результат</td>
								</tr>
								<xsl:apply-templates select="cmr:DocCompare"/>
							</tbody>
						</table>
						<br/>
					</xsl:if>
					<xsl:if test="cmr:SavedGoodLinks">
						<div class="title marg-top">Результат привязки квот разрешительных документов</div>
						<xsl:apply-templates select="cmr:SavedGoodLinks">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
					<br/>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Общий результат сравнения:</td>
							<td class="value graphMain" style="width:50%">
								<xsl:choose>
									<xsl:when test="cmr:Decision='0'">
										<xsl:text>полное совпадние</xsl:text>
									</xsl:when>
									<xsl:when test="cmr:Decision='1'">
										<xsl:text>не совпадение</xsl:text>
									</xsl:when>
									<xsl:when test="cmr:Decision='2'">
										<xsl:text>частичное совпадение</xsl:text>
									</xsl:when>
									<xsl:when test="cmr:Decision='3'">
										<xsl:text>не совпадение допустимо</xsl:text>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="cmr:Decision"/>
									</xsl:otherwise>
								</xsl:choose>
							</td>
						</tr>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
		
	<xsl:template match="cmr:SavedGoodLinks">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:apply-templates select="cmr:GoodsLink">
				<xsl:with-param name="wdth" select="$w"/>
			</xsl:apply-templates>
			<xsl:if test="cmr:GoodComplete">
				<div class="title marg-top">Завершенность привязок квот по товарам ДТ</div>
				<table>
					<tbody>
						<tr>
							<td class="bordered" width="50%" align="center">Номер товара ДТ</td>
							<td class="bordered" width="50%" align="center">Признак нулевого остатка по товару ДТ по всем единицам</td>
						</tr>
						<xsl:for-each select="cmr:GoodComplete">
							<tr>
								<td class="bordered" width="50%" align="center">
									<xsl:value-of select="cmr:GoodNum"/>
								</td>
								<td class="bordered" width="50%" align="center">
									<xsl:choose>
										<xsl:when test="cmr:Complete = 'true' or cmr:Complete = '1'">есть</xsl:when>
										<xsl:otherwise>нет</xsl:otherwise>
									</xsl:choose>
								</td>
							</tr>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	
	<xsl:template match="cmr:GoodsLink">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top">
				<xsl:text>Результат привязки квот по товару #</xsl:text>
				<xsl:value-of select="position()"/>
			</div>
			<xsl:if test="cmr:ConfirmAuto">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак автоматической привязки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="cmr:ConfirmAuto = 'true' or cmr:ConfirmAuto = '1'">есть</xsl:when>
								<xsl:otherwise>нет</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cmr:ConfirmDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата и время привязки квоты</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates mode="russian_date_time" select="cmr:ConfirmDate"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<div class="title marg-top">Сведения о квотируемом товаре ДТ</div>
			<xsl:apply-templates mode="DocGood" select="cmr:DocGoodDT"/>
			<div class="title marg-top">Сведения о квотируемом товаре РД</div>
			<xsl:apply-templates mode="DocGood" select="cmr:DocGoodRD"/>
			<xsl:if test="cmr:ConfirmDT">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описаиние квоты по ДТ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:for-each select="cmr:ConfirmDT">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:value-of select="concat(position(), '. ')"/>
								<xsl:apply-templates mode="quantity" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cmr:ConfirmRD">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описаиние квоты по РД</td>
						<td class="value graphMain" style="width:50%">
							<xsl:for-each select="cmr:ConfirmRD">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:value-of select="concat(position(), '. ')"/>
								<xsl:apply-templates mode="quantity" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	
	<xsl:template match="*" mode="quantity">
		<xsl:value-of select="catESAD_cu:GoodsQuantity"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="catESAD_cu:MeasureUnitQualifierName"/>
		<xsl:if test="catESAD_cu:MeasureUnitQualifierCode">
			<xsl:text> (</xsl:text>
			<xsl:value-of select="catESAD_cu:MeasureUnitQualifierCode"/>
			<xsl:text>)</xsl:text>
		</xsl:if>
	</xsl:template>
	
	<xsl:template match="*" mode="DocGood">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cmr:DocID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ID документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cmr:DocID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cmr:GoodNum">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер товара</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cmr:GoodNum"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cmr:GroupNum">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер группы в товаре</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cmr:GroupNum"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cmr:Xpath">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Xpath к товару</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cmr:Xpath"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="cmr:Document">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->

			<xsl:apply-templates select="cat_ru:PrDocumentName"/>
			<xsl:if test="cat_ru:PrDocumentNumber">
				<xsl:text> № </xsl:text>
				<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentDate">
				<xsl:text> от </xsl:text>
				<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
			</xsl:if>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа cmr:GroupType -->
	<xsl:template match="cmr:Group">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<br/>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%;background-color:#aaa;">Наименование группы</td>
					<td class="value graphMain" style="width:50%;background-color:#aaa;">
						<xsl:apply-templates select="cmr:Name"/>
					</td>
				</tr>
			</table>

			<xsl:apply-templates select="cmr:Matching">
				<xsl:with-param name="wdth" select="$w"/>
			</xsl:apply-templates>

		</div>
	</xsl:template>
	<!-- Шаблон для типа cmr:TegXPathType -->
	<xsl:template match="cmr:Matching">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<br/>
			<xsl:if test="cmr:GoodsNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%;background-color:#bbb;">Номер товара в ДТ</td>
						<td class="value graphMain" style="width:50%;background-color:#bbb;">
							<xsl:apply-templates select="cmr:GoodsNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cmr:Id">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%;">Уникальный идентификатор</td>
						<td class="value graphMain" style="width:50%;">
							<xsl:apply-templates select="cmr:Id"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cmr:Name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%;">Наименование элемента</td>
						<td class="value graphMain" style="width:50%;">
							<xsl:apply-templates select="cmr:Name"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cmr:ErrLevel">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%;">Уровень ошибки</td>
						<td class="value graphMain" style="width:50%;">
							<xsl:apply-templates select="cmr:ErrLevel" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cmr:ErrCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%;">Код ошибки</td>
						<td class="value graphMain" style="width:50%;">
							<xsl:apply-templates select="cmr:ErrCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cmr:ErrorName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%;">Наименование ошибки</td>
						<td class="value graphMain" style="width:50%;">
							<xsl:apply-templates select="cmr:ErrorName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cmr:CriterionGroup">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%;">Группа критериев</td>
						<td class="value graphMain" style="width:50%;">
							<xsl:apply-templates select="cmr:CriterionGroup"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cmr:CriterionNum">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%;">Код критерия</td>
						<td class="value graphMain" style="width:50%;">
							<xsl:apply-templates select="cmr:CriterionNum"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cmr:Stage">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%;">Этапы контроля</td>
						<td class="value graphMain" style="width:50%;">
							<xsl:for-each select="cmr:Stage">
								<xsl:if test="position()!=1">
									<br/>
								</xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cmr:Result">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%;">Результат сравнения</td>
						<td class="value graphMain" style="width:50%;">
							<xsl:choose>
								<xsl:when test="cmr:Result='0'">
									<xsl:text>полное совпадние</xsl:text>
								</xsl:when>
								<xsl:when test="cmr:Result='1'">
									<xsl:text>не совпадение</xsl:text>
								</xsl:when>
								<xsl:when test="cmr:Result='2'">
									<xsl:text>частичное совпадение</xsl:text>
								</xsl:when>
								<xsl:when test="cmr:Result='3'">
									<xsl:text>не совпадение допустимо</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="cmr:Result"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cmr:CompareDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%;">Дата и время формирование результата</td>
						<td class="value graphMain" style="width:50%;">
							<xsl:apply-templates mode="russian_date_time" select="cmr:CompareDate"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cmr:Comment">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%;">Комментарии</td>
						<td class="value graphMain" style="width:50%;">
							<xsl:apply-templates select="cmr:Comment"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cmr:XPath">
				<div class="title marg-top">Cравниваемые элементы в документах</div>

				<table>
					<tbody>
						<tr>
							<td class="bordered graphMain value">Документ</td>
							<td class="bordered graphMain value">Код</td>
							<td class="bordered graphMain value">Код вида</td>
							<td class="bordered graphMain value">XPath</td>
							<td class="bordered graphMain value">Значение</td>
						</tr>
						<xsl:apply-templates select="cmr:XPath" mode="base">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</tbody>
				</table>
			</xsl:if>
					

		</div>
	</xsl:template>
	<xsl:template match="cmr:DocCompare">
		<tr>
			<td class="graphMain bordered">
				<xsl:apply-templates select="cmr:NameDoc"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="cmr:NumberDoc"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="cmr:DocID"/>
			</td>
			<td class="graphMain bordered">
				<xsl:choose>
					<xsl:when test="cmr:Decision=0">успешное сравнение</xsl:when>
					<xsl:when test="cmr:Decision=1">сравнение не завершено</xsl:when>
					<xsl:when test="cmr:Decision=2">критичное несовпадение</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="cmr:Decition"/>
					</xsl:otherwise>
				</xsl:choose>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа cmr:DocPathType -->
	<xsl:template match="cmr:XPath" mode="base">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<tr>
				<td class="graphMain bordered">
					<xsl:if test="cmr:Document">
						<xsl:apply-templates select="cmr:Document">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cmr:ModeID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cmr:DocCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cmr:XPath"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cmr:DocContent"/>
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
	<xsl:template name="russian_date_time">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,6,2)"/>
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,1,4)"/>
				<xsl:text> </xsl:text>
				<xsl:value-of select="substring($dateIn, 12, 8)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="//*[local-name()='CompareRes']//*" priority="-1">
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
	<xsl:template match="*" mode="russian_date_time">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date_time">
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
