<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:cltESAD_cu="urn:customs.ru:CUESADCommonLeafTypes:5.17.0" xmlns:idr="urn:customs.ru:Information:InvalidDocReport:5.24.0">
	<!-- Шаблон для типа InvalidDocReportType -->
	<xsl:template match="idr:InvalidDocReport">
		<xsl:param name="w" select="277"/>
		<html>
			<head>
				<style>
                  body {
                  background: #cccccc;
                  font-family: Arial;
                  font-size: 10pt;
                  }

                  div
                  {
                  /*white-space: normal;*/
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
					<table width="100%">
						<tbody>
							<tr>
								<th class="bordered" align="center">ФЕДЕРАЛЬНАЯ ТАМОЖЕННАЯ СЛУЖБА</th>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr>
								<td class="bordered" align="center" style="text-transform: uppercase;">
									Данные о выявленных случаях представления таможенным органам неполных, недостоверных сведений<br/>
									о документах и (или) документов, оформленных в нарушение порядка и правил,<br/>
									установленных правом ЕАЭС и законодательством Российской Федерации,<br/>
									подтверждающие соблюдение запретов и ограничений.<br/>
									за __________________ 20___г.
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table style="font-size: 9pt;">
						<tbody>
							<tr align="center">
								<td class="bordered" width="50%">Представляют</td>
								<td class="bordered" width="20%">Сроки представления</td>
								<td width="5%" rowspan="3"></td>
								<td class="bordered" width="25%"><b>ФОРМА №35-ТНР</b></td>
							</tr>
							<tr valign="top">
								<td class="bordered" rowspan="2">
									таможенные посты - <br/>
									таможням (таможням, непосредственно подчиненным ФТС России), региональным<br/>
									таможенным управлениям, Управлению торговых ограничений, валютного <br/>
									и экспортного контроля ФТС России;<br/>
									таможни - <br/>
									региональным таможенным управлениям, Управлению торговых ограничений,<br/>
									валютного и экспортного контроля ФТС России;<br/>
									региональные таможенные управления (таможни, непосредственно подчиненные<br/>
									ФТС России) -<br/>
									Управлению торговых ограничений, валютного и экспортного контроля ФТС России
								</td>
								<td class="bordered" rowspan="2">
									в режиме on-line по<br/>
									мере выявления<br/><br/><br/>
									до 3 числа месяца,<br/>
									следующего<br/>
									за отчетным<br/>
									до 5 числа месяца,<br/>
									следующего за<br/>
									отчетным
								</td>
								<td class="bordered" align="center">
									Утверждена<br/>
									приказом ФТС России<br/>
									от __________________ № _________
								</td>
							</tr>
							<tr valign="top">
								<td class="bordered" align="center">
									Ежедневная - для таможенных постов<br/>
									Ежемесячная - для таможен (таможен, непосредственно подчиненных ФТС России), региональных таможенных управлений
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr valign="top">
								<td class="bordered" width="70%">
									Наименование таможенного органа:
									<xsl:apply-templates select="idr:Customs/cat_ru:OfficeName"/>
								</td>
								<td class="bordered" width="30%">
									Код таможенного органа: 
									<xsl:apply-templates select="idr:Customs/cat_ru:Code"/>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr align="center" valign="top">
								<td class="bordered">№ п/п</td>
								<td class="bordered">Наименование таможенного органа</td>
								<td class="bordered">Номер ДТ</td>
								<td class="bordered">Номер товара по ДТ</td>
								<td class="bordered">Код товара по ТН ВЭД ЕАЭС</td>
								<td class="bordered">Описание товара</td>
								<td class="bordered">Вес товара</td>
								<td class="bordered">Сведения об изготовителе продукции</td>
								<td class="bordered">Сведения об отправителе</td>
								<td class="bordered">Страна отправления товара</td>
								<td class="bordered">Страна происхождения товара</td>
								<td class="bordered">ИНН декларанта</td>
								<td class="bordered">Сведения о декларанте</td>
								<td class="bordered">ИНН получателя продукции</td>
								<td class="bordered">Сведения о получателе продукции</td>
								<td class="bordered">Код таможенной процедуры</td>
								<td class="bordered">Код разрешительного документа</td>
								<td class="bordered">Номер разрешительного документа</td>
								<td class="bordered">Признак формирования записи</td>
							</tr>
							<tr align="center" valign="top">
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
								<td class="bordered">15</td>
								<td class="bordered">16</td>
								<td class="bordered">17</td>
								<td class="bordered">18</td>
								<td class="bordered">19</td>
							</tr>
							<xsl:variable name="rowspan">
								<xsl:choose>
									<xsl:when test="idr:GoodsInfo">
										<xsl:value-of select="count(idr:GoodsInfo)"/>
									</xsl:when>
									<xsl:otherwise>1</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<tr valign="top">
								<td class="bordered" rowspan="{$rowspan}">1</td>
								<td class="bordered" rowspan="{$rowspan}">
									<xsl:apply-templates select="idr:Customs/cat_ru:OfficeName"/>
								</td>
								<td class="bordered" rowspan="{$rowspan}">
									<xsl:apply-templates select="idr:DTNumber" mode="reg_num"/>
								</td>
								<td class="bordered">
									<xsl:apply-templates select="idr:GoodsInfo[1]/idr:GoodsNumeric"/>
								</td>
								<td class="bordered">
									<xsl:apply-templates select="idr:GoodsInfo[1]/idr:GoodsTNVEDCode"/>
								</td>
								<td class="bordered">
									<xsl:apply-templates select="idr:GoodsInfo[1]/idr:GoodsDescription"/>
								</td>
								<td class="bordered">
									<xsl:apply-templates select="idr:GoodsInfo[1]/idr:NetWeightQuantity"/>
								</td>
								<td class="bordered">
									<xsl:apply-templates select="idr:GoodsInfo[1]/idr:Manufacturer"/>
								</td>
								<td class="bordered" rowspan="{$rowspan}">
									<xsl:apply-templates select="idr:Consignor"/>
								</td>
								<td class="bordered" rowspan="{$rowspan}">
									<xsl:apply-templates select="idr:DispatchCountryCode"/>
									<xsl:text> </xsl:text>
									<xsl:apply-templates select="idr:DispatchCountryName"/>
								</td>
								<td class="bordered">
									<xsl:apply-templates select="idr:GoodsInfo[1]/idr:OriginCountryCode"/>
								</td>
								<td class="bordered" rowspan="{$rowspan}">
									<xsl:apply-templates select="idr:Declarant_INN"/>
								</td>
								<td class="bordered" rowspan="{$rowspan}">
									<xsl:apply-templates select="idr:DeclarantName"/>
								</td>
								<td class="bordered" rowspan="{$rowspan}">
									<xsl:apply-templates select="idr:Consignee_INN"/>
								</td>
								<td class="bordered" rowspan="{$rowspan}">
									<xsl:apply-templates select="idr:ConsigneeName"/>
								</td>
								<td class="bordered" rowspan="{$rowspan}">
									<xsl:apply-templates select="idr:CustomsModeCode"/>
								</td>
								<td class="bordered" rowspan="{$rowspan}">
									<xsl:apply-templates select="idr:InvalidDocument/idr:PresentedDocumentModeCode"/>
								</td>
								<td class="bordered" rowspan="{$rowspan}">
									<xsl:apply-templates select="idr:InvalidDocument/idr:PrDocumentNumber"/>
								</td>
								<td class="bordered" rowspan="{$rowspan}">
									<xsl:apply-templates select="idr:InvalidDocReportKind"/>
								</td>
							</tr>
							<xsl:apply-templates select="idr:GoodsInfo[position() &gt; 1]"/>
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:CustomsType -->
	<xsl:template match="idr:Customs">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код таможенного органа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:Code"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:OfficeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование таможенного органа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:OfficeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="*" mode="reg_num">
		<xsl:apply-templates select="cat_ru:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="cat_ru:RegistrationDate" mode="num_date"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="cat_ru:GTDNumber"/>
	</xsl:template>
	<!-- Шаблон для типа idr:GoodsInfoType -->
	<xsl:template match="idr:GoodsInfo">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="idr:GoodsNumeric"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="idr:GoodsTNVEDCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="idr:GoodsDescription"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="idr:NetWeightQuantity" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="idr:Manufacturer"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="idr:OriginCountryCode"/>
				</td>
			</tr>
	</xsl:template>
	<xsl:template name="num_date">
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
	<xsl:template match="//*[local-name()='InvalidDocReport']//*" priority="-1">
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
