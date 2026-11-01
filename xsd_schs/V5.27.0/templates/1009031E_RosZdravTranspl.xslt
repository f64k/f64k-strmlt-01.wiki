<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:sq_cat="urn:customs.ru:Information:SQDocuments:SQCommonAgregateTypesCust:5.24.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:zdrtrs="urn:customs.ru:Information:SQDocuments:RosZdravTranspl:5.24.0">
   <xsl:output doctype-public="-//W3C//DTD XHTML 1.0 Strict//EN" doctype-system="http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd" encoding="utf-8" indent="yes" media-type="text/html" method="html" omit-xml-declaration="yes" version="1.0"/>
   
   <xsl:template match="//*[local-name()='RosZdravTranspl']//*" priority="-1">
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
	
   <xsl:template name="russian_date">
      <xsl:param name="dateIn"/>
      <xsl:choose>
         <xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
            <xsl:value-of select="substring($dateIn,9,2)"/>.<xsl:value-of select="substring($dateIn,6,2)"/>.<xsl:value-of select="substring($dateIn,1,4)"/>
         </xsl:when>
         <xsl:otherwise>
            <xsl:value-of select="$dateIn"/>
         </xsl:otherwise>
      </xsl:choose>
   </xsl:template>
   
   <xsl:template name="date_time">
      <xsl:param name="dateTimeIn"/>
      <xsl:call-template name="russian_date">
         <xsl:with-param name="dateIn" select="substring($dateTimeIn,1,10)"/>
      </xsl:call-template>
      <xsl:text> </xsl:text>
      <xsl:value-of select="substring($dateTimeIn,12,5)"/>
   </xsl:template>
   <xsl:template match="zdrtrs:RosZdravTranspl">
      <html>
         <head>
            <meta content="text/html; charset=UTF-8" http-equiv="Content-Type"/>
            <title>Ответ на запрос разрешения (заключение) на ввоз костного мозга и гемопоэтических стволовых клеток с целью проведения неродственной трансплантации</title>
            <style type="text/css">
					body {
					background: #cccccc;
					}

					div.page {
					width: 210mm;
					max-width: 210mm;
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
					max-width: 100%;
					border: 0;
					empty-cells: show;
					border-collapse: collapse;
					margin-top: 1px;
					}

					.inlinetable
					{
					border: 0;
					empty-cells: show;
					border-collapse: collapse;
					margin-top: 1px;
					display:-moz-inline-stack;/*Firefox 2*/
					display:inline-table; /*Хорошие браузеры*/
					_overflow:hidden;/*IE6, IE7*/
					*zoom:1;/*включаем hasLayout для IE6, IE7*/
					*display:inline;/*при hasLayout true display:inline в IE6, IE7 ведёт себя как display:inline-block*/	
					text-indent: 0;
					vertical-align: top;
					align: center;
					text-align: center;
					}

					table.border tr td
					{
					border: 1px solid gray;
					}

					.graph {
					font-family: Arial;
					font-size: 10pt;
					}

					.value
					{
					border-bottom: solid 1px black;
					}

					div.title, tr.title td { font-weight:bold;  }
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
					.descr{
						font-size: 8pt;
						text-align: center;
					}
					.indent{
						text-indent: 1.5em;
					}
			</style>
         </head>
         <body>
			<xsl:for-each select="zdrtrs:Conclusion">
				<div class="page">
					<table class="w190">
						<tbody>
							<tr>
								<td align="right" class="graphMain">
									<u>
										<xsl:apply-templates select="zdrtrs:Status"/>
									</u>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<br/>
					<table class="w190">
						<tbody>
							<tr>
								<td align="center" class="graphMain">
									<font size="4">
										<b>ЗАКЛЮЧЕНИЕ<br/>(разрешительный документ)</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<table class="w190">
						<tbody>
							<tr>
								<td align="right">
									№ <xsl:apply-templates select="zdrtrs:ConclusionDescription/cat_ru:PrDocumentNumber"/>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<xsl:call-template name="inlinetable">
						<xsl:with-param name="data">
							<xsl:text>Федеральная служба по надзору в сфере здравоохранения</xsl:text>
						</xsl:with-param>
						<xsl:with-param name="description">(Наименование органа государственной власти государства - члена Таможенного союза, выдавшего заключение)</xsl:with-param>
						<xsl:with-param name="width">100%</xsl:with-param>
					</xsl:call-template>
					<br/>
					<br/>
					<xsl:text>Выдано </xsl:text>
					<xsl:call-template name="inlinetable">
						<xsl:with-param name="node" select="zdrtrs:Owner"/>
						<xsl:with-param name="description">(Название организации, юридичекий адрес, страна, /для физических лиц Ф.И.О.)</xsl:with-param>
						<xsl:with-param name="width">100%</xsl:with-param>
					</xsl:call-template>
					<br/>
					<br/>
					<xsl:text>Вид перемещения </xsl:text>
					<xsl:call-template name="inlinetable">
						<xsl:with-param name="data">
							<xsl:choose>
								<xsl:when test="zdrtrs:TransferType='0'">Ввоз</xsl:when>
								<xsl:when test="zdrtrs:TransferType='1'">Вывоз</xsl:when>
							</xsl:choose>
						</xsl:with-param>
						<xsl:with-param name="description">(Вид перемещения)</xsl:with-param>
						<xsl:with-param name="width">80%</xsl:with-param>
						<xsl:with-param name="node" select="zdrtrs:TransferType"/>
					</xsl:call-template>
					<br/>
					<br/>
					<table>
						<tbody>
							<tr>
								<td width="25%" style="border-bottom: 1px solid black; border-right: 1px solid black;" align="center"><xsl:text>2.21</xsl:text></td>
								<td></td>
								<td width="25%" style="border-bottom: 1px solid black; border-left: 1px solid black;" align="center">
									<xsl:apply-templates select="zdrtrs:DeliveryObject[1]/zdrtrs:TNVEDCode"/>
								</td>
							</tr>
							<tr>
								<td class="descr">(Раздел единого перечня товаров)</td>
								<td></td>
								<td class="descr">(Код ТН ВЭД ЕАЭС*)</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr align="center" valign="top">
								<td style="width:70%" class="bordered">Наименование товара</td>
								<td style="width:15%" class="bordered">Количество</td>
								<td style="width:15%" class="bordered">Единица измерения</td>
							</tr>
							<xsl:for-each select="zdrtrs:DeliveryObject">
								<tr align="left" valign="top">
									<td style="width:70%" class="bordered">
										<xsl:apply-templates select="zdrtrs:DescriptionGoods"/>
									</td>
									<td style="width:15%" class="bordered" align="center">
										<xsl:apply-templates select="zdrtrs:QuantityGoods/cat_ru:GoodsQuantity"/>
									</td>
									<td style="width:15%" class="bordered" align="center">
										<xsl:apply-templates select="zdrtrs:QuantityGoods/cat_ru:MeasureUnitQualifierName"/>
										<xsl:if test="zdrtrs:QuantityGoods/cat_ru:MeasureUnitQualifierCode">
											<xsl:text> (</xsl:text>
											<xsl:apply-templates select="zdrtrs:QuantityGoods/cat_ru:MeasureUnitQualifierCode"/>
											<xsl:text>)</xsl:text>
										</xsl:if>
									</td>
								</tr>
							</xsl:for-each>
						</tbody>
					</table>	
					<br/>
					<xsl:text>Получатель/отправитель *: </xsl:text>
					<xsl:call-template name="inlinetable">
						<xsl:with-param name="node" select="zdrtrs:Recipient"/>
						<xsl:with-param name="description">(Название, юридический адрес, страна)</xsl:with-param>
						<xsl:with-param name="width">100%</xsl:with-param>
					</xsl:call-template>
					<br/>
					<br/>
					<table>
						<tbody>
							<tr valign="top">
								<td width="40%">Страна назначения/отправления *: </td>
								<td width="60%" class="value" align="center">
									<xsl:apply-templates select="zdrtrs:DestinationCountry"/>
								</td>
							</tr>
						</tbody>
					</table>	
					<br/>
					<table>
						<tbody>
							<tr valign="top">
								<td width="25%">Цель ввоза (вывоза): </td>
								<td width="75%" class="value">
									<xsl:apply-templates select="zdrtrs:Purpose"/>
								</td>
							</tr>
						</tbody>
					</table>	
					<br/>
					<table>
						<tbody>
							<tr valign="top">
								<td width="35%">Срок временного ввоза (вывоза): </td>
								<td width="65%" class="value" align="center">
								</td>
							</tr>
						</tbody>
					</table>	
					<br/>
					<table>
						<tbody>
							<tr valign="top">
								<td width="15%">Основание: </td>
								<td width="85%" class="value">
								</td>
							</tr>
						</tbody>
					</table>	
					<br/>
					<table>
						<tbody>
							<tr valign="top">
								<td width="35%">Дополнительная информация: </td>
								<td width="65%" class="value">
								</td>
							</tr>
						</tbody>
					</table>	
					<br/>
					<table>
						<tbody>
							<tr valign="top">
								<td width="25%"><xsl:text>Страна транзита *: </xsl:text></td>
								<td width="75%">
									<xsl:call-template name="inlinetable">
										<xsl:with-param name="data">
											<xsl:apply-templates select="zdrtrs:TransitCountry"/>
										</xsl:with-param>
										<xsl:with-param name="description">(Транзит по территории)</xsl:with-param>
										<xsl:with-param name="width">100%</xsl:with-param>
										<xsl:with-param name="node" select="zdrtrs:TransitCountry"/>
									</xsl:call-template>
								</td>
							</tr>
						</tbody>
					</table>	
					<br/>
					<br/>
					<table>
						<tbody>
							<tr>
								<td></td>
								<td width="44%" align="right"><xsl:text>Подпись</xsl:text></td>
								<td width="2%"/>
								<td width="19%" style="border-bottom:1px solid black;"></td>
								<td width="15%" align="right"><xsl:text>Дата</xsl:text></td>
								<td width="2%"/>
								<td width="18%" style="border-bottom:1px solid black;" align="center">
									<xsl:apply-templates select="zdrtrs:ConclusionDescription/cat_ru:PrDocumentDate" mode="russian_date"/>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<br/>
					<table>
						<tbody>
							<tr>
								<td width="35%">Заключение действительно по </td>
								<td width="30%" style="border-bottom:1px solid black;" align="center">
									<xsl:apply-templates select="zdrtrs:ConclusionDescription/sq_cat:DateTo" mode="russian_date"/>
								</td>
								<td></td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr>
								<td width="70%"></td>
								<td style="border-bottom: 1px solid black;"><br/></td>
							</tr>
							<tr>
								<td></td>
								<td class="descr">(Ф.И.О.)</td>
							</tr>
							<tr>
								<td align="center">МП</td>
								<td style="border-bottom: 1px solid black;"><br/></td>
							</tr>
							<tr>
								<td></td>
								<td class="descr">(должность)</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<div class="descr" style="text-align:left;">* - строки заполняются с учетом требований к категориям товаров</div>
					<br/>
					<!--div class="descr" style="text-align:left;">
						заключение на ввоз костного мозга и гемопоэтических стволовых клеток с целью проведения неродственной трансплантации
					</div-->
				</div>
			</xsl:for-each>	
         </body>
      </html>
   </xsl:template>
   
	<xsl:template match="zdrtrs:Status">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:choose>
				<xsl:when test=".='0'">
					<xsl:text>Документ действителен</xsl:text>
				</xsl:when>
				<xsl:when test=".='1'">
					<b><xsl:text>Документ аннулирован</xsl:text></b>
				</xsl:when>
				<xsl:when test=".='2'">
					<b><xsl:text>Документ приостановлен</xsl:text></b>
				</xsl:when>
				<xsl:otherwise><xsl:text>Статус документа неизвестен</xsl:text></xsl:otherwise>
			</xsl:choose>
		</element>
	</xsl:template>
   
   <xsl:template match="zdrtrs:QuantityGoods">
      <xsl:apply-templates select="cat_ru:GoodsQuantity"/>
      <xsl:apply-templates select="cat_ru:MeasureUnitQualifierName"/>
      <xsl:if test="cat_ru:MeasureUnitQualifierCode">
		(код <xsl:apply-templates select="cat_ru:MeasureUnitQualifierCode"/>)
	</xsl:if>
   </xsl:template>
   <xsl:template match="zdrtrs:ContractDescription | zdrtrs:ConclusionDescription">
      <span>
         <xsl:apply-templates select="cat_ru:PrDocumentName"/>
         <xsl:if test="cat_ru:PrDocumentDate">
			 <xsl:if test="cat_ru:PrDocumentName">&#160;</xsl:if>
			<xsl:text>от </xsl:text>
			<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
			<xsl:text> г.</xsl:text>
         </xsl:if>
         <xsl:if test="cat_ru:PrDocumentNumber">
			 <xsl:if test="cat_ru:PrDocumentName or cat_ru:PrDocumentDate">&#160;</xsl:if>
			<xsl:text>№ </xsl:text>
			<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
         </xsl:if>
      </span>
      <xsl:if test="sq_cat:DateTo">
		 <xsl:if test="cat_ru:PrDocumentNumber or cat_ru:PrDocumentName or cat_ru:PrDocumentDate">,&#160;</xsl:if>
         <span>Документ действителен до </span>
		<xsl:variable name="xpath_date_DateTo">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="sq_cat:DateTo"/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date_DateTo}">
			 <xsl:call-template name="date_time">
				<xsl:with-param name="dateTimeIn" select="sq_cat:DateTo"/>
			 </xsl:call-template>
		</element>	 
      </xsl:if>
   </xsl:template>

	<!--Шаблон для RUScat_ru:OrganizationType-->
	<xsl:template match="zdrtrs:Owner | zdrtrs:Recipient">
		<!--xsl:if test="cat_ru:OrganizationLanguage">
			Язык заполнения: <xsl:apply-templates select="cat_ru:OrganizationLanguage"/>
		</xsl:if-->
		<xsl:if test="cat_ru:OrganizationName">
			<!--xsl:if test="cat_ru:OrganizationLanguage">,&#160;</xsl:if-->
			<xsl:apply-templates select="cat_ru:OrganizationName" />
		</xsl:if>
		<xsl:if test="cat_ru:ShortName">
			<xsl:choose>
				<xsl:when test="string-length(cat_ru:OrganizationName) &gt; 0">
					<span class="normal"> (</span>
				</xsl:when>
				<xsl:otherwise>
					<xsl:if test="cat_ru:OrganizationLanguage">,&#160;</xsl:if>
				</xsl:otherwise>
			</xsl:choose>
			<xsl:apply-templates select="cat_ru:ShortName" />
			<xsl:if test="string-length(cat_ru:OrganizationName) &gt; 0">
				<span class="normal">)</span>
			</xsl:if>
		</xsl:if>

		<xsl:apply-templates select="cat_ru:RFOrganizationFeatures" />
		<xsl:apply-templates select="cat_ru:RKOrganizationFeatures" />
		<xsl:apply-templates select="cat_ru:RBOrganizationFeatures" />
		<xsl:apply-templates select="cat_ru:RAOrganizationFeatures" />
		<xsl:apply-templates select="cat_ru:KGOrganizationFeatures" />
	
		<xsl:if test="RUScat_ru:BusinessEntityTypeCode">
			<xsl:apply-templates select="RUScat_ru:BusinessEntityTypeCode" />
		</xsl:if>
	
		<xsl:if test="RUScat_ru:BusinessEntityTypeName">
			,&#160;
			<span class="italic">ОПФ</span>
			<span class="normal">: </span>
			<xsl:apply-templates select="RUScat_ru:BusinessEntityTypeName" />
		</xsl:if>
		
		<xsl:if test="RUScat_ru:UITN">
			<xsl:apply-templates select="RUScat_ru:UITN" />
		</xsl:if>
	
		<xsl:if test="RUScat_ru:SubjectAddressDetails">
			<xsl:for-each select="RUScat_ru:SubjectAddressDetails">
				,&#160;
				<span class="italic">Адрес</span>
				<span class="normal">: </span>
				<xsl:apply-templates select="." />
			</xsl:for-each>
		</xsl:if>

		<xsl:if test="RUScat_ru:CountryA2Code">
			,&#160;
			<span class="italic">Код страны</span>
			<span class="normal">: </span>
			<xsl:apply-templates select="RUScat_ru:CountryA2Code" />
		</xsl:if>
	</xsl:template>
	
	<!-- Шаблон для типа cat_ru:RFOrganizationFeaturesType -->
	<xsl:template match="cat_ru:RFOrganizationFeatures">
		<xsl:if test="string-length(cat_ru:INN) &gt; 0 or string-length(cat_ru:KPP) &gt; 0">
			,&#160;
			<span class="italic">
				<xsl:if test="string-length(cat_ru:INN) &gt; 0">
					<span class="italic">ИНН</span>
				</xsl:if>
				<xsl:if test="string-length(cat_ru:INN) &gt; 0 and string-length(cat_ru:KPP) &gt; 0">
					<span class="normal">/</span>
				</xsl:if>
				<xsl:if test="string-length(cat_ru:KPP) &gt; 0">
					<span class="italic">КПП</span>
				</xsl:if>
				<span class="normal">: </span>
			</span>	
		</xsl:if>
		<xsl:if test="cat_ru:INN">
			<xsl:apply-templates select="cat_ru:INN" />
		</xsl:if>
		<xsl:if test="cat_ru:KPP">
			<xsl:if test="string-length(cat_ru:INN) &gt; 0">
				<span class="normal"> / </span>
			</xsl:if>
			<xsl:apply-templates select="cat_ru:KPP" />
		</xsl:if>
		<xsl:if test="cat_ru:OGRN">
			,&#160;
			<span class="italic">ОГРН</span>
			<span class="normal">: </span>
			<xsl:apply-templates select="cat_ru:OGRN" />
		</xsl:if>
	</xsl:template>
	
	<!-- Шаблон для типа cat_ru:RKOrganizationFeatures -->
	<xsl:template match="cat_ru:RKOrganizationFeatures">
		<xsl:if test="cat_ru:BIN">
			,&#160;
			<span class="italic">БИН</span>
			<span class="normal">: </span>
			<xsl:apply-templates select="cat_ru:BIN" />
		</xsl:if>
		<xsl:if test="cat_ru:IIN">
			<xsl:if test="string-length(cat_ru:BIN) &gt; 0">
				<span class="normal"> / </span>
			</xsl:if>
			<xsl:if test="string-length(cat_ru:BIN) = 0">
				,&#160;
			</xsl:if>
			<span class="italic">ИИН</span>
			<span class="normal">: </span>
			<xsl:apply-templates select="cat_ru:IIN" />
		</xsl:if>
		<xsl:if test="cat_ru:ITN">
			,&#160;
			<span class="italic">ИТН</span>
			<span class="normal">: </span>
			<xsl:apply-templates select="cat_ru:CategoryCode" />
			<span class="normal"> / </span>
			<xsl:apply-templates select="cat_ru:KATOCode" />
			<xsl:if test="cat_ru:RNN">
				<span class="normal"> / </span>
				<xsl:apply-templates select="cat_ru:RNN" />
			</xsl:if>
			<xsl:if test="cat_ru:ITNReserv">
				<span class="normal"> / </span>
				<xsl:apply-templates select="cat_ru:ITNReserv" />
			</xsl:if>
		</xsl:if>
	</xsl:template>
	
	<!-- Шаблон для типа cat_ru:RBOrganizationFeatures -->
	<xsl:template match="cat_ru:RBOrganizationFeatures">
		<xsl:if test="cat_ru:UNP">
			,&#160;
			<span class="italic">УНП</span>
			<span class="normal">: </span>
			<xsl:apply-templates select="cat_ru:UNP" />
		</xsl:if>
		<xsl:if test="cat_ru:RBIdentificationNumber">
			,&#160;
			<span class="italic">ИНФЛ</span>
			<span class="normal">: </span>
			<xsl:apply-templates select="cat_ru:RBIdentificationNumber" />
		</xsl:if>
	</xsl:template>
	
	<!-- Шаблон для типа cat_ru:RAOrganizationFeatures -->
	<xsl:template match="cat_ru:RAOrganizationFeatures">
		<xsl:if test="cat_ru:UNN">
			,&#160;
			<span class="italic">УНН</span>
			<span class="normal">: </span>
			<xsl:apply-templates select="cat_ru:UNN" />
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceNumber">
			,&#160;
			<span class="italic">НЗОУ</span>
			<span class="normal">: </span>
			<xsl:apply-templates select="cat_ru:SocialServiceNumber" />
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceCertificate">
			,&#160;
			<span class="italic">№ справки об отсутв. НЗОУ</span>
			<span class="normal">: </span>
			<xsl:apply-templates select="cat_ru:SocialServiceCertificate" />
		</xsl:if>
	</xsl:template>
	
	<!-- Шаблон для типа cat_ru:KGOrganizationFeatures -->
	<xsl:template match="cat_ru:KGOrganizationFeatures">
		<xsl:if test="cat_ru:KGINN">
			,&#160;
			<span class="italic">ИНН(ПИН)</span>
			<span class="normal">: </span>
			<xsl:apply-templates select="cat_ru:KGINN" />
		</xsl:if>
		<xsl:if test="cat_ru:KGOKPO">
			,&#160;
			<span class="italic">ОКПО</span>
			<span class="normal">: </span>
			<xsl:apply-templates select="cat_ru:KGOKPO" />
		</xsl:if>
	</xsl:template>

	<!-- Шаблон для типа RUScat_ru:UnifiedCode20Type -->
	<xsl:template match="RUScat_ru:BusinessEntityTypeCode">
		,&#160;
		<span class="italic">Код ОПФ: </span>
		<xsl:apply-templates select="RUScat_ru:UnifiedCode" />
		<xsl:if test="RUScat_ru:CodeListId">
			<span class="normal"> (</span>
			<span class="italic"> по справ. </span>
			<xsl:apply-templates select="RUScat_ru:CodeListId" />
			<span class="normal">)</span>
		</xsl:if>
	</xsl:template>

	<!-- Шаблон для типа RUScat_ru:UITN40Type -->
	<xsl:template match="RUScat_ru:UITN">
		,&#160;
		<span class="italic">УИТН</span>
		<span class="normal">: </span>
		<xsl:apply-templates select="RUScat_ru:UITNCode" />
		<xsl:if test="RUScat_ru:CountryCode">
			<span class="normal">( </span>
			<span class="italic">страна </span>
			<xsl:apply-templates select="RUScat_ru:CountryCode" />
			<span class="normal">)</span>
		</xsl:if>
	</xsl:template>
	
	<!-- Шаблон для типа RUScat_ru:RUAddressType -->
	<xsl:template match="RUScat_ru:SubjectAddressDetails">
		<xsl:for-each select="*">
			<xsl:choose>
				<xsl:when test="local-name()='AddressKindCode'">
					<span class="italic"> (код вида адреса</span>
					<span class="normal">: </span> 
					<span class="normal"><xsl:apply-templates select="." /></span> 
					<span class="normal">) </span>
					<span class="normal">: </span> 
				</xsl:when>
				<xsl:when test="local-name()='PostalCode' or local-name()='CountryCode' or local-name()='CounryName' or local-name()='Region' or local-name()='District' or local-name()='Town' or local-name()='City' or local-name()='StreetHouse' or local-name()='House' or local-name()='Room' or local-name()='AddressText' or local-name()=' ' or local-name()=' ' or local-name()=' ' or local-name()=' ' or local-name()=' '">
					<span class="normal"><xsl:apply-templates select="." /></span> 
				</xsl:when>
				<xsl:when test="local-name()='OKTMO'">
					<span class="normal">ОКТМО </span>
					<span class="normal"><xsl:apply-templates select="." /></span> 
					<span class="normal">, </span>
				</xsl:when>
				<xsl:when test="local-name()='OKATO'">
					<span class="normal">OKАTO </span>
					<span class="normal"><xsl:apply-templates select="." /></span> 
					<span class="normal">, </span>
				</xsl:when>
				<xsl:when test="local-name()='KLADR'">
					<span class="normal">КЛАДР </span>
					<span class="normal"><xsl:apply-templates select="." /></span> 
					<span class="normal">, </span>
				</xsl:when>
				<xsl:when test="local-name()='AOGUID'">
					<span class="normal">Глобальный идентификатор адресного объекта по ФИАС </span>
					<span class="normal"><xsl:apply-templates select="." /></span> 
					<span class="normal">, </span>
				</xsl:when>
				<xsl:when test="local-name()='TerritoryCode'">
					<span class="normal">Код единицы административно-территориального деления </span>
					<span class="normal"><xsl:apply-templates select="." /></span> 
					<span class="normal">, </span>
				</xsl:when>
				<xsl:when test="local-name()='PostOfficeBoxId'">
					<span class="normal">а/я </span>
					<span class="normal"><xsl:apply-templates select="." /></span> 
					<span class="normal">, </span>
				</xsl:when>
			</xsl:choose>
			<xsl:if test="position()!=last() and local-name()!='AddressKindCode'">
				<span class="normal">, </span>
			</xsl:if>
		</xsl:for-each>
	</xsl:template>

	<!-- Шаблон для типа cat_ru:ContactType строка -->
	<xsl:template match="RUScat_ru:CommunicationDetails">
		<xsl:for-each select="*">
			,&#160;
			<xsl:choose>
				<xsl:when test="local-name()='Phone'">
					<span class="normal">Тел: </span>
					<span class="normal">
						<xsl:for-each select=".">
							<xsl:apply-templates select="."/>
							<xsl:if test="position()!=last()">
								<span class="normal">, </span>
							</xsl:if>
						</xsl:for-each>
					</span>
				</xsl:when>
				<xsl:when test="local-name()='Fax'">
					<span class="normal">Факс: </span>
					<span class="normal">
						<xsl:apply-templates select="."/>
					</span>
				</xsl:when>
				<xsl:when test="local-name()='Telex'">
					<span class="normal">Телекс: </span>
					<span class="normal">
						<xsl:apply-templates select="."/>
					</span>
				</xsl:when>
				<xsl:when test="local-name()='E_mail'">
					<span class="normal">Email: </span>
					<span class="normal">
						<xsl:apply-templates select="."/>
					</span>
				</xsl:when>
			</xsl:choose>
			<xsl:if test="position()!=last()">
				<span class="normal">, </span>
			</xsl:if>
		</xsl:for-each>
	</xsl:template>

	<xsl:template name="inlinetable">
		<xsl:param name="data"/>
		<xsl:param name="description"/>
		<xsl:param name="width"/>
		<xsl:param name="data_align"/>
		<xsl:param name="node"/>

		<xsl:variable name="xpath_value">
			<xsl:choose>
				<xsl:when test="$node">
					<xsl:call-template name="get_xpath">
						<xsl:with-param name="node" select="$node"/>
					</xsl:call-template>
				</xsl:when>
				<xsl:otherwise><xsl:value-of select="''"/></xsl:otherwise>
			</xsl:choose>
		</xsl:variable>

		<table class="inlinetable" style="width: {$width};">
			<tbody>
				<tr align="{$data_align}">
					<td class="value">
						<xsl:choose>
							<xsl:when test="string-length($xpath_value) > 0">
								<xsl:choose>
									<xsl:when test="string-length($data) > 0">
										<element xml_node="{$xpath_value}">
											<xsl:value-of select="$data"/>
										</element>
									</xsl:when>
									<xsl:otherwise>
										<xsl:for-each select="$node">
											<xsl:apply-templates select="."/>
										</xsl:for-each>
										<br/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="$data"/>
							</xsl:otherwise>
						</xsl:choose>
						<br/>
					</td>
				</tr>
				<tr align="center">
					<td class="descr">
						<xsl:value-of select="$description"/>
					</td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	
	<xsl:template name="inlinetable_with_xpath">
		<xsl:param name="node"/>
		<xsl:param name="description"/>
		<xsl:param name="width"/>
		<xsl:param name="data_align"/>

		<table class="inlinetable" style="width: {$width};">
			<tbody>
				<tr align="{$data_align}">
					<td class="value">
						<xsl:for-each select="$node">
							<xsl:apply-templates select="."/>
						</xsl:for-each>
						<br/>
					</td>
				</tr>
				<tr align="center">
					<td class="descr">
						<xsl:value-of select="$description"/>
					</td>
				</tr>
			</tbody>
		</table>
	</xsl:template>

</xsl:stylesheet>
