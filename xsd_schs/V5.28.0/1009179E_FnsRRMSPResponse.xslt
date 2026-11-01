<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="urn:schemas-microsoft-com:xslt" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:rrmsp="urn:customs.ru:Information:SQDocuments:FnsRRMSPResponse:5.24.0">
	<!-- Шаблон для типа FnsRRMSPResponseType -->
	<xsl:template match="rrmsp:FnsRRMSPResponse">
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
									width: 190mm;
									max-width: 190mm;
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
									
									.subtitle{
										column-span: 3;
										font-weight: bold;
										text-align: center;
									  }
								</style>
			</head>
			<body>
				<div class="page">
					<table>
						<tbody>
							<tr>
								<td align="center">
									<font size="4">
										<b>СВЕДЕНИЯ<br/>из Единого реестра субъектов малого и среднего предпринимательства</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr align="center" valign="top">
								<td width="20%" style="border-bottom: 1px solid black;">
									<!--xsl:apply-templates select="rrmsp:ReestrDate" mode="russian_date"/-->
								</td>
								<td width="60%"/>
								<td width="20%" style="border-bottom: 1px solid black;">
									<!--?-->
								</td>
							</tr>
							<tr align="center" valign="top">
								<td style="font-size: 8pt">дата формирования сведений</td>
								<td/>
								<td/>
							</tr>
						</tbody>
					</table>
					<br/>
					<br/>
					<div>Сведения в отношении:</div>
					<table>
						<tbody>
							<tr>
								<td align="center" valign="top" style="border-bottom: 1px solid black;">
									<xsl:apply-templates select="rrmsp:Organization/cat_ru:OrganizationName"/>
								</td>
							</tr>
							<tr>
								<td align="center" valign="top" style="font-size: 8pt;">полное наименование юридического лица</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<br/>
					<table>
						<tbody>
							<tr>
								<td align="center" valign="baseline">
									<b>
										<xsl:text>ИНН </xsl:text>
									</b>
									<xsl:apply-templates select="rrmsp:Organization/cat_ru:RFOrganizationFeatures/cat_ru:INN" mode="bordered"/>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<br/>
					<div>содержащиеся в Едином реестре субъектов малого и среднего предпринимательства по состоянию на</div>
					<xsl:call-template name="full_date">
						<xsl:with-param name="dateIn" select="rrmsp:ReestrDate"/>
					</xsl:call-template>
					<br/>
					<br/>
					<table>
						<tbody>
							<tr align="center">
								<td class="bordered" style="width: 8%">№ п/п</td>
								<td class="bordered" style="width: 46%">Наименование показателя</td>
								<td class="bordered" style="width: 46%">Значение показателя</td>
							</tr>
							<tr align="center">
								<td class="bordered">1</td>
								<td class="bordered">2</td>
								<td class="bordered">3</td>
							</tr>
							<xsl:variable name="flattenData">
							
								<xsl:apply-templates select="rrmsp:Organization"/>
								<data colspan="3">Сведения о видах экономической деятельности по Общероссийскому классификатору видов экономической деятельности</data>
								<xsl:if test="rrmsp:OKVEDMain">
									<data colspan="3" decoration="italic">Сведения об основном виде деятельности</data>
									<xsl:apply-templates select="rrmsp:OKVEDMain" mode="okved"/>
								</xsl:if>
								<xsl:if test="rrmsp:OKVEDAdditional">
									<data colspan="3" decoration="italic">Сведения о дополнительных видах деятельности</data>
									<xsl:apply-templates select="rrmsp:OKVEDAdditional" mode="okved"/>
								</xsl:if>
								
								

							</xsl:variable>
							<xsl:apply-templates select="exsl:node-set($flattenData)/data"/>
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	
	<xsl:template match="data">
		<tr valign="top">			
			<xsl:choose>
				<xsl:when test="@colspan = '3'">
					<td class="bordered subtitle" colspan="3">
						<xsl:if test="@decoration = 'italic'">
							<xsl:attribute name="style">
								<xsl:text>font-style: italic;</xsl:text>
							</xsl:attribute>
						</xsl:if>
						<xsl:call-template name="replace_str">
							<xsl:with-param name="input" select="."/>
						</xsl:call-template>
					</td>
				</xsl:when>
				<xsl:otherwise>
					<td class="bordered" align="center">
						<xsl:if test="*[local-name() = 'value']">
							<xsl:number level="single" count="*[value]"/>
						</xsl:if>
					</td>
					<td class="bordered" align="left">
						<xsl:call-template name="replace_str">
							<xsl:with-param name="input" select="indicator"/>
						</xsl:call-template>
					</td>
					<td class="bordered" align="left">
						<xsl:call-template name="replace_str">
							<xsl:with-param name="input" select="value"/>
						</xsl:call-template>
					</td>
				</xsl:otherwise>
			</xsl:choose>
		</tr>
	</xsl:template>
	
	<xsl:template name="replace_str">
		<xsl:param name="input"/>
		<xsl:param name="from" select="'/$/'"/>
		<xsl:choose>
			<xsl:when test="contains($input, $from)">
				<!--   вывод подстроки предшествующей образцу  + вывод строки замены -->
				<xsl:value-of select="substring-before($input, $from)"/>
				<br/>
				<!--   вход в итерацию -->
				<xsl:call-template name="replace_str">
					<!--  в качестве входного параметра задается подстрока после образца замены  -->
					<xsl:with-param name="input" select="substring-after($input, $from)"/>
					<xsl:with-param name="from" select="$from"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$input"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	
	<xsl:template match="*" mode="okved">
		<data>
			<indicator>Код и наименование вида деятельности</indicator>
			<value>
				<xsl:value-of select="rrmsp:Code"/>
				<xsl:text> - </xsl:text>
				<xsl:apply-templates select="rrmsp:Name"/>
			</value>
		</data>
	</xsl:template>

	<xsl:template match="*" mode="yesno">
		<xsl:choose>
			<xsl:when test=". = 0 or translate(substring(., 1, 1), 'f', 'F') = 'F'">Нет</xsl:when>
			<xsl:when test=". = 1 or translate(substring(., 1, 1), 't', 'T') = 'T'">Есть</xsl:when>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="rrmsp:PlaceInfo">
		<xsl:choose>
			<xsl:when test="RUScat_ru:AddressText">
				<xsl:value-of select="RUScat_ru:AddressText"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:for-each select="*[local-name() != 'AddressText']">
					<xsl:if test="position()!=1">, </xsl:if>
					<xsl:value-of select="."/>
				</xsl:for-each>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="rrmsp:Organization">
		<data>
			<indicator>Полное наименование юридического лица</indicator>
			<value>
				<xsl:value-of select="cat_ru:OrganizationName"/>
			</value>
		</data>
		<xsl:if test="cat_ru:RFOrganizationFeatures/cat_ru:INN">
			<data>
				<indicator>Идентификационный номер налогоплательщика (ИНН)</indicator>
				<value>
					<xsl:value-of select="cat_ru:RFOrganizationFeatures/cat_ru:INN"/>
				</value>
			</data>
		</xsl:if>
		<xsl:if test="cat_ru:RFOrganizationFeatures/cat_ru:OGRN">
			<data>
				<indicator>Основной государственный регистрационный номер (ОГРН)</indicator>
				<value>
					<xsl:value-of select="cat_ru:RFOrganizationFeatures/cat_ru:OGRN"/>
				</value>
			</data>
		</xsl:if>
		<data>
			<indicator>
				Место нахождения юридического лица
			</indicator>
			<value>
				<xsl:apply-templates select="../rrmsp:PlaceInfo"/>
			</value>
		</data>
		<data>
			<indicator>
				Дата внесения сведений о юридическом лице в реестр
			</indicator>
			<value>
				<xsl:apply-templates select="../rrmsp:ReestrInclusionDate" mode="russian_date"/>
			</value>
		</data>
		<data>
			<indicator>
				Категория субъекта малого и среднего предпринимательства
			</indicator>
			<value>
				<xsl:value-of select="../rrmsp:MSPSubjectCategory"/>
			</value>
		</data>
		<data>
			<indicator>
				Сведения о том, что юридическое лицо является вновь созданным юридическим лицом
			</indicator>
			<value>
				<xsl:apply-templates select="../rrmsp:NewCreated" mode="yesno"/>
			</value>
		</data>
	</xsl:template>
	
	<xsl:template name="borderedNumber">
		<xsl:param name="strIn"/>
		
		<td style="border: 1px solid black; width: 5mm;">
			<xsl:value-of select="substring($strIn, 1, 1)"/>
		</td>
		
		<xsl:variable name="restStr" select="substring($strIn, 2)"/>
		<xsl:if test="string-length($restStr) &gt; 0">
			<xsl:call-template name="borderedNumber">
				<xsl:with-param name="strIn" select="$restStr"/>
			</xsl:call-template>
		</xsl:if>
	</xsl:template>
	<xsl:template match="*" mode="bordered">
		<xsl:variable name="wdt" select="string-length(.) * 5"/>
		<table style="display: inline-block;table-layout: fixed; width:{$wdt}mm;">
			<tbody>
				<tr align="center" valign="middle">
					<xsl:call-template name="borderedNumber">
						<xsl:with-param name="strIn" select="."/>
					</xsl:call-template>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template name="full_date">
		<xsl:param name="dateIn"/>
		<table style="display: inline-block;table-layout:fixed;width: 15mm">
			<tbody>
				<tr align="center" valign="bottom">
					<td style="border-bottom: 1px solid black;">
						<xsl:text>"</xsl:text>
						<span style="display: inline-block; width: 8mm;">
							<xsl:value-of select="substring($dateIn, 9, 2)"/>
						</span>
						<xsl:text>"</xsl:text>
					</td>
				</tr>
				<tr>
					<td align="center" valign="top" style="font-size: 8pt;">число</td>
				</tr>
			</tbody>
		</table>
		<table style="display: inline-block;table-layout:fixed;width: 40mm">
			<tbody>
				<tr align="center" valign="bottom">
					<td style="border-bottom: 1px solid black;">
						<span style="display: inline-block; width: 35mm;">
							<xsl:variable name="month" select="substring($dateIn, 6, 2)"/>
							<xsl:choose>
								<xsl:when test="$month = '01'">января</xsl:when>
								<xsl:when test="$month = '02'">февраля</xsl:when>
								<xsl:when test="$month = '03'">марта</xsl:when>
								<xsl:when test="$month = '04'">апреля</xsl:when>
								<xsl:when test="$month = '05'">мая</xsl:when>
								<xsl:when test="$month = '06'">июня</xsl:when>
								<xsl:when test="$month = '07'">июля</xsl:when>
								<xsl:when test="$month = '08'">августа</xsl:when>
								<xsl:when test="$month = '09'">сентября</xsl:when>
								<xsl:when test="$month = '10'">октября</xsl:when>
								<xsl:when test="$month = '11'">ноября</xsl:when>
								<xsl:when test="$month = '12'">декабря</xsl:when>
							</xsl:choose>
						</span>
					</td>
				</tr>
				<tr>
					<td align="center" valign="top" style="font-size: 8pt;">месяц прописью</td>
				</tr>
			</tbody>
		</table>
		<table style="display: inline-block;table-layout:fixed;width: 20mm">
			<tbody>
				<tr align="center" valign="bottom">
					<td style="border-bottom: 1px solid black;">
						<xsl:text> 20</xsl:text>
						<span style="display: inline-block; width: 8mm;">
							<xsl:value-of select="substring($dateIn, 3, 2)"/>
						</span>
						<xsl:text> г.</xsl:text>
					</td>
				</tr>
				<tr>
					<td align="center" valign="top" style="font-size: 8pt;">год</td>
				</tr>
			</tbody>
		</table>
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
