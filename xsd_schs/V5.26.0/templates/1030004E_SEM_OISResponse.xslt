<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:sem_cat="urn:customs.ru:Information:SEMDocuments:SEMCommonAggregateTypes:5.24.0" xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.24.0" xmlns:cltESAD_cu="urn:customs.ru:CUESADCommonLeafTypes:5.17.0" xmlns:ois_resp="urn:customs.ru:Information:CustomsDocuments:SEM_OISResponse:5.26.0">
	<!-- Шаблон для типа SEM_OISResponseType -->
	<xsl:template match="ois_resp:SEM_OISResponse">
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
										<b>Объекты интеллектуальной собственности</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<xsl:if test="ois_resp:Status">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Общий результат проверки</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="ois_resp:Status"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ois_resp:Goods">
						<div class="title marg-top">Информация о товарах ДТ</div>
						<xsl:apply-templates select="ois_resp:Goods" mode="top_level">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
					<xsl:if test="ois_resp:ActInspection">
						<div class="title marg-top">Сведения об актах таможенного досмотра</div>
						<xsl:for-each select="ois_resp:ActInspection">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</xsl:if>
					<xsl:if test="ois_resp:Sertif">
						<div class="title marg-top">Сведения из Декларации о соответствии/ Сертификата соответствия</div>
						<xsl:for-each select="ois_resp:Sertif">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</xsl:if>
					<xsl:if test="ois_resp:Marking">
						<div class="title marg-top">Cведения о маркировке</div>
						<xsl:for-each select="ois_resp:Marking">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</xsl:if>
					<xsl:if test="ois_resp:Drug">
						<div class="title marg-top">Cведения о лекарственных средствах</div>
						<xsl:for-each select="ois_resp:Drug">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	
	<xsl:template match="*" mode="regnum">
		<xsl:apply-templates select="*[local-name() = 'CustomsCode']"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="*[local-name() = 'RegistrationDate']" mode="gtd_date"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="*[local-name() = 'SerialNumber']"/>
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
	
	<xsl:template match="ois_resp:ActInspection">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr bgcolor="#aaaaaa">
					<td class="annot graphMain" style="width:50%">Номер акта таможенного досмотра (осмотра)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="ois_resp:ActInspection" mode="regnum"/>
					</td>
				</tr>
			</table>
			<xsl:if test="ois_resp:Goods">
				<div class="title marg-top">Товары</div>
				<xsl:apply-templates select="ois_resp:Goods" mode="goodsCommon">
					<xsl:with-param name="wdth" select="$w" />
				</xsl:apply-templates>
			</xsl:if>
		</div>
	</xsl:template>
	
	<xsl:template match="ois_resp:Sertif">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr bgcolor="#aaaaaa">
					<td class="annot graphMain" style="width:50%">Регистрационный номер</td>
					<td class="value graphMain" style="width:50%">
						<xsl:for-each select="ois_resp:RegistrationNumber/*">
							<xsl:if test="position() != 1"><xsl:text> </xsl:text></xsl:if>
							<xsl:apply-templates select="."/>
						</xsl:for-each>
					</td>
				</tr>
			</table>
			<xsl:if test="ois_resp:Goods">
				<div class="title marg-top">Товары</div>
				<xsl:apply-templates select="ois_resp:Goods" mode="goodsCommon">
					<xsl:with-param name="wdth" select="$w" />
				</xsl:apply-templates>
			</xsl:if>
		</div>
	</xsl:template>
	
	<xsl:template match="ois_resp:Marking">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="ois_resp:GoodsNumeric">
				<table>
					<tr bgcolor="#aaaaaa">
						<td class="annot graphMain" style="width:50%">Номер товара ДТ по порядку</td>
						<td class="value graphMain" style="width:50%">
							<xsl:for-each select="ois_resp:GoodsNumeric">
								<xsl:if test="position() != 1"><xsl:text>, </xsl:text></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ois_resp:GoodsMarking">
				<div class="title marg-top">Сведения о коде маркировки</div>
				<xsl:apply-templates select="ois_resp:GoodsMarking" mode="goodsCommon">
					<xsl:with-param name="wdth" select="$w" />
				</xsl:apply-templates>
			</xsl:if>
		</div>
	</xsl:template>
	
	<xsl:template match="ois_resp:Drug">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr bgcolor="#aaaaaa">
					<td class="annot graphMain" style="width:50%">Регистрационный номер</td>
					<td class="value graphMain" style="width:50%">
						<xsl:for-each select="ois_resp:RegistrationNumber/*">
							<xsl:if test="position() != 1"><xsl:text> </xsl:text></xsl:if>
							<xsl:apply-templates select="."/>
						</xsl:for-each>
					</td>
				</tr>
			</table>
			<xsl:if test="ois_resp:DrugGoods">
				<div class="title marg-top">Товары</div>
				<xsl:apply-templates select="ois_resp:DrugGoods" mode="goodsCommon">
					<xsl:with-param name="wdth" select="$w" />
				</xsl:apply-templates>
			</xsl:if>
		</div>
	</xsl:template>
	
	<xsl:template match="*" mode="goodsCommon">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="ois_resp:GoodsNumeric">
				<table>
					<tr bgcolor="#cccccc">
						<td class="annot graphMain" style="width:50%">Номер товара</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="sem_cat:GoodsNumeric"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ois_resp:IdentifacationMeansUnitCharacterValueId">
				<table>
					<tr bgcolor="#cccccc">
						<td class="annot graphMain" style="width:50%">Идентификатор маркированного товара</td>
						<td class="value graphMain" style="width:50%">
							<xsl:for-each select="ois_resp:IdentifacationMeansUnitCharacterValueId">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ois_resp:GoodsDescription">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание товара</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="ois_resp:GoodsDescription" mode="color"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ois_resp:ProductName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование продукции</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="ois_resp:ProductName" mode="color"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ois_resp:ChemistryName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование лекарственного препарата</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="ois_resp:ChemistryName" mode="color"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ois_resp:TradeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Торговое наименование</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="ois_resp:TradeName" mode="color"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ois_resp:IPObjectRegistryNum">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Рег.номер ОИС по реестру</td>
						<td class="value graphMain" style="width:50%">
							<xsl:for-each select="ois_resp:IPObjectRegistryNum">
								<xsl:if test="position() != 1"><br/></xsl:if>
								<xsl:for-each select="*">
									<xsl:if test="position() != 1"><xsl:text> </xsl:text></xsl:if>
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ois_resp:Manufacturer">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Производитель</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="ois_resp:Manufacturer" mode="color"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ois_resp:TradeMark">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Товарный знак</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="ois_resp:TradeMark" mode="color"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ois_resp:DocOISs">
				<div class="title marg-top">Набор ОИС</div>
				<table border="1" style="table-layout:fixed;word-wrap:break-word; width:100%; ">
					<tbody>
						<tr class="title" valign="top">
							<td class="bordered" style="width:14%" align="center">Системный идентификатор ОИС</td>
							<td class="bordered" style="width:7%" align="center">Релевантность (%)</td>
							<td class="bordered" style="width:11%" align="center">Торговая марка</td>
							<td class="bordered" style="width:39%" align="center">Описание ОИС</td>
							<td class="bordered" style="width:9%" align="center">Код товара</td>
							<td class="bordered" style="width:14%" align="center">Правообладатель<br/>(собственник)</td>
							<td class="bordered" style="width:6%" align="center">Сообщение о совпадении</td>
						</tr>
						<xsl:for-each select="ois_resp:DocOISs">
							<xsl:sort select="substring-before(substring-after(sem_cat:Relevance,'('),')')" data-type="number" order="descending"/>
							<tr valign="top">
								<td class="bordered">
									<xsl:apply-templates select="sem_cat:OISID"/>
								</td>
								<td class="bordered">
									<xsl:apply-templates select="sem_cat:Relevance"/>
								</td>
								<td class="bordered">
									<xsl:apply-templates select="sem_cat:TradeMarkMarked" mode="color"/>
								</td>
								<td class="bordered">
									<xsl:apply-templates select="sem_cat:OISDescriptionMarked" mode="color"/>
								</td>
								<td class="bordered">
									<xsl:apply-templates select="sem_cat:TNVEDCodeMarked" mode="color"/>
								</td>
								<td class="bordered">
									<xsl:apply-templates select="sem_cat:BrandOwner" mode="color"/>
								</td>
								<td class="bordered">
									<xsl:apply-templates select="sem_cat:MessageR"/>
								</td>
							</tr>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	
	<xsl:template match="ois_resp:Goods" mode="top_level">
		<table>
			<tr bgcolor="#aaaaaa">
				<td class="annot graphMain" style="width:50%">Номер товара</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="sem_cat:GoodsNumeric"/>
				</td>
			</tr>
		</table>
		<xsl:if test="sem_cat:GoodsTNVEDCode">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код товара</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="sem_cat:GoodsTNVEDCode"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="sem_cat:GoodsDescriptionMarkup">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Описание товара</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="sem_cat:GoodsDescriptionMarkup" mode="color"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="ois_resp:MessageIP">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак ОИС в ДТ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="ois_resp:MessageIP"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="ois_resp:MessageDoc">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Информация о разрешительных документах</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="ois_resp:MessageDoc"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="ois_resp:MessageTov">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сведения о наименовании товара</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="ois_resp:MessageTov"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="ois_resp:OISs">
			<div class="title marg-top">Набор ОИС</div>
			<table border="1" style="table-layout:fixed;word-wrap:break-word; width:100%; ">
				<tbody>
					<tr class="title" valign="top">
						<td class="bordered" style="width:14%" align="center">Системный идентификатор ОИС</td>
						<td class="bordered" style="width:7%" align="center">Релевантность (%)</td>
						<td class="bordered" style="width:11%" align="center">Торговая марка</td>
						<td class="bordered" style="width:39%" align="center">Описание ОИС</td>
						<td class="bordered" style="width:9%" align="center">Код товара</td>
						<td class="bordered" style="width:14%" align="center">Правообладатель<br/>(собственник)</td>
						<td class="bordered" style="width:6%" align="center">Сообщение о совпадении</td>
					</tr>
					<xsl:for-each select="ois_resp:OISs">
						<xsl:sort select="substring-before(substring-after(sem_cat:Relevance,'('),')')" data-type="number" order="descending"/>
						<tr valign="top">
							<td class="bordered">
								<xsl:apply-templates select="sem_cat:OISID"/>
							</td>
							<td class="bordered">
								<xsl:apply-templates select="sem_cat:Relevance"/>
							</td>
							<td class="bordered">
								<xsl:apply-templates select="sem_cat:TradeMarkMarked" mode="color"/>
							</td>
							<td class="bordered">
								<xsl:apply-templates select="sem_cat:OISDescriptionMarked" mode="color"/>
							</td>
							<td class="bordered">
								<xsl:apply-templates select="sem_cat:TNVEDCodeMarked" mode="color"/>
							</td>
							<td class="bordered">
								<xsl:apply-templates select="sem_cat:BrandOwner" mode="color"/>
							</td>
							<td class="bordered">
								<xsl:apply-templates select="sem_cat:MessageR"/>
							</td>
						</tr>
					</xsl:for-each>
				</tbody>
			</table>
		</xsl:if>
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
	<xsl:template match="//*[local-name()='SEM_OISResponse']//*" priority="-1">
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
	<xsl:template match="*" mode="color">
		<xsl:variable name="word" select="*[local-name() = 'Word']"/>
		<xsl:variable name="weight" select="*[local-name() = 'Weight']"/>
		<xsl:variable name="delimiter" select="*[local-name() = 'Delimiter']"/>
		<xsl:choose>
			<xsl:when test="$weight=0">
				<span>
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=1">
				<!--<span style="BACKGROUND-COLOR:#FDD2D2;">-->
				<!--<span style="BACKGROUND-COLOR:#ffc0cb;"> -->
				<!-- pink-->
				<span style="BACKGROUND-COLOR:#ffcccc;">
					<!-- websafe-->
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=2">
				<!--<span style="BACKGROUND-COLOR:#FAC8C8;">-->
				<!--<span style="BACKGROUND-COLOR:#9AFF9A;">-->
				<!--PaleGreen -->
				<span style="BACKGROUND-COLOR:#CCFFCC;">
					<!-- websafe-->
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=3">
				<!--<span style="BACKGROUND-COLOR:#F6B1B1;">-->
				<!--<span style="BACKGROUND-COLOR:#87CEFF;">-->
				<!--SkyBlue -->
				<span style="BACKGROUND-COLOR:#99ccff;">
					<!-- websafe-->
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=4">
				<!--<span style="BACKGROUND-COLOR:#F19898;">-->
				<span style="BACKGROUND-COLOR:#FFFF00;">
					<!--Yellow1-->
					<!-- websafe-->
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=5">
				<!--<span style="BACKGROUND-COLOR:#EB8080;">-->
				<!--<span style="BACKGROUND-COLOR:#DB7093;">-->
				<!--PaleVioletRed -->
				<span style="BACKGROUND-COLOR:#cc6699;">
					<!-- websafe-->
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=6">
				<!--<span style="BACKGROUND-COLOR:#E66E6E;">-->
				<!--<span style="BACKGROUND-COLOR:#7CCD7C;"> -->
				<!--PaleGreen3-->
				<span style="BACKGROUND-COLOR:#33FF99;">
					<!-- websafe-->
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=7">
				<!--<span style="BACKGROUND-COLOR:#D85050;">-->
				<!--<span style="BACKGROUND-COLOR:#00BFFF;"> -->
				<!--DeepSkyBlue-->
				<span style="BACKGROUND-COLOR:#00ccff;">
					<!-- websafe-->
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=8">
				<!--<span style="BACKGROUND-COLOR:#D44242;">-->
				<!--<span style="BACKGROUND-COLOR:#FFC125;">-->
				<!--Goldenrod1-->
				<span style="BACKGROUND-COLOR:#ffcc33;">
					<!-- websafe-->
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=9">
				<!--<span style="BACKGROUND-COLOR:#CC3636;">-->
				<!--<span style="BACKGROUND-COLOR:#FF4500;">-->
				<!--OrangeRed1-->
				<span style="BACKGROUND-COLOR:#ff6666;">
					<!-- websafe-->
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=10">
				<!--<span style="BACKGROUND-COLOR:#C32B2B;">-->
				<!--<span style="BACKGROUND-COLOR:#00FF7F;">-->
				<!--SpringGreen-->
				<span style="BACKGROUND-COLOR:#66cc66;">
					<!-- websafe-->
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=11">
				<!--<span style="BACKGROUND-COLOR:#BA2222;">-->
				<span style="BACKGROUND-COLOR:#3366FF;">
					<!--Blue1-->
					<!-- websafe-->
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=12">
				<!--<span style="BACKGROUND-COLOR:#B21A1A;">-->
				<!--<span style="BACKGROUND-COLOR:#FFA500;">-->
				<!--Orange1-->
				<span style="BACKGROUND-COLOR:#ff9933;">
					<!-- websafe-->
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=13">
				<!--<span style="BACKGROUND-COLOR:#A41616;">-->
				<span style="BACKGROUND-COLOR:#00FF00;">
					<!--Green-->
					<!-- websafe-->
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=14">
				<!--<span style="BACKGROUND-COLOR:#9B1111;">-->
				<!--<span style="BACKGROUND-COLOR:#009ACD;">-->
				<!--DeepSkyBlue3-->
				<span style="BACKGROUND-COLOR:#0099cc;">
					<!-- websafe-->
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=15">
				<!--<span style="BACKGROUND-COLOR:#8D0A0A;">-->
				<!--<span style="BACKGROUND-COLOR:#FF8247;">-->
				<!--Sienna1-->
				<span style="BACKGROUND-COLOR:#FF6600;">
					<!-- websafe-->
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=16">
				<!--<span style="BACKGROUND-COLOR:#7C0606;">-->
				<span style="BACKGROUND-COLOR:#FF0000;">
					<!--Red1-->
					<!-- websafe-->
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<!--<xsl:when test="$weight=0">
				<span style="color:#FDD2D2;">
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=1">
				<span style="color:#FAC8C8;">
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=2">
				<span style="color:#F6B1B1;">
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=3">
				<span style="color:#F19898;">
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=4">
				<span style="color:#EB8080;">
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=5">
				<span style="color:#E66E6E;">
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=6">
				<span style="color:#D85050;">
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=7">
				<span style="color:#D44242;">
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=8">
				<span style="color:#CC3636;">
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=9">
				<span style="color:#C32B2B;">
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=10">
				<span style="color:#BA2222;">
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=11">
				<span style="color:#B21A1A;">
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=12">
				<span style="color:#A41616;">
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=13">
				<span style="color:#9B1111;">
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=14">
				<span style="color:#8D0A0A;">
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=15">
				<span style="color:#7C0606;">
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>
			<xsl:when test="$weight=16">
				<span style="color:#680202;">
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:when>-->
			<xsl:otherwise>
				<span>
					<xsl:value-of select="$word"/>
					<xsl:value-of select="$delimiter"/>
					<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
				</span>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
</xsl:stylesheet>
