<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:els_agr="urn:customs.ru:Information:ELSDocuments:ELSAggregateTypes:5.26.0" xmlns:dsdo="urn:customs.ru:Information:ELSDocuments:DeclStampsDeductionInfo:5.26.0" xmlns:cltESAD_cu="urn:customs.ru:CUESADCommonLeafTypes:5.17.0">
	<!-- Шаблон для типа DeclStampsDeductionInfoType -->
	<xsl:template match="dsdo:DeclStampsDeductionInfo">
		<xsl:param name="w" select="190"/>
		<html>
			<head>
				<style>
                  body {
                  font-family: Arial;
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
										<b>Сведения о списании акцизных марок по ДТ</b>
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
					<xsl:if test="dsdo:RegistrationNumber">
						<!--div class="title marg-top">Регистрационный номер ДТ</div-->
						<div>
							<xsl:apply-templates select="dsdo:RegistrationNumber">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Результат списания</td>
							<td class="value graphMain" style="width:50%">
								<xsl:choose>
									<xsl:when test="dsdo:ResultCode='0'">
										<xsl:text>Не списано</xsl:text>
									</xsl:when>
									<xsl:when test="dsdo:ResultCode='1'">
										<xsl:text>Списано все</xsl:text>
									</xsl:when>
									<xsl:when test="dsdo:ResultCode='2'">
										<xsl:text>Отмена списания по всем товарам</xsl:text>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="dsdo:ResultCode"/>
									</xsl:otherwise>
								</xsl:choose>
							</td>
						</tr>
					</table>
					<xsl:if test="dsdo:ResultText">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Общий результат</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="dsdo:ResultText"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<div class="title marg-top">Товары к списанию</div>
					<xsl:apply-templates select="dsdo:DeductionStamps">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="dsdo:ApplicationDocument">
		
		<xsl:if test="position()!=1"><br/></xsl:if>
		<xsl:apply-templates select="cat_ru:PrDocumentName"/>
		<xsl:if test="cat_ru:PrDocumentNumber">
			<xsl:text> № </xsl:text>
			<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
		</xsl:if>
		<xsl:if test="cat_ru:PrDocumentDate">
			<xsl:text> от </xsl:text>
			<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
		</xsl:if>
		
	</xsl:template>
	<!-- Шаблон для типа dsdo:DeductionStampsType -->
	<xsl:template match="dsdo:DeductionStamps">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top" style="background-color:#aaa;">#<xsl:value-of select="position()"/></div>
			<xsl:if test="dsdo:NomenNumb">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Порядковый номер товара в ДТ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="dsdo:NomenNumb"/>
						</td>
					</tr>
				</table>
			</xsl:if>

			<xsl:if test="dsdo:ApplicationDocument">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Заявление (G441 = 01261)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="dsdo:ApplicationDocument">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</td>
					</tr>
				</table>
				
			</xsl:if>
			<xsl:if test="dsdo:ExciseStamps">
				<td class="annot graphMain" style="width:50%">Акцизные марки к списанию</td>
				<table>
					<tbody>
						<tr align="center" valign="top">
							<td class="graphMain bordered">Серия</td>
							<td class="graphMain bordered">Количество</td>
							<td class="graphMain bordered">Начальный номер диапазона</td>
							<td class="graphMain bordered">Конечный номер диапазона</td>
							<td class="graphMain bordered">Код результата для диапазона</td>
							<td class="graphMain bordered">Подробности результата</td>
						</tr>
						<xsl:apply-templates select="dsdo:ExciseStamps"/>
					</tbody>
				</table>
				
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа dsdo:ExciseStampsType -->
	<xsl:template match="dsdo:ExciseStamps">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="dsdo:Series"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="dsdo:Count"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="dsdo:StartNumber" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="dsdo:EndNumber" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="dsdo:ResultRange='00'">
							<xsl:text>условия для учета соблюдены</xsl:text>
						</xsl:when>
						<xsl:when test="dsdo:ResultRange='01'">
							<xsl:text>условия для учета не соблюдены</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="dsdo:ResultRange"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="dsdo:ResultMessage"/>
				</td>
			</tr>
	</xsl:template>
	<!-- Шаблон для типа els_agr:RegistrationNumberType -->
	<xsl:template match="dsdo:RegistrationNumber">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Регистрационный номер ДТ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="els_agr:CustomsCode"/>
						<xsl:text>/</xsl:text>
						<xsl:apply-templates select="els_agr:RegistrationDate" mode="num_date"/>
						<xsl:text>/</xsl:text>
						<xsl:apply-templates select="els_agr:DocNumber"/>
						<xsl:if test="els_agr:NumPP">
							<xsl:text>/</xsl:text>
							<xsl:apply-templates select="els_agr:NumPP"/>
						</xsl:if>
					</td>
				</tr>
			</table>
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
	<xsl:template match="//*[local-name()='DeclStampsDeductionInfo']//*" priority="-1">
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
