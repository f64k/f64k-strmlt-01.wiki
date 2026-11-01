<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:og_req="urn:customs.ru:Information:SQDocuments:FnsOperGoodsReq:5.24.0">
	<!-- Шаблон для типа FnsOperGoodsReqType -->
	<xsl:template match="og_req:FnsOperGoodsReq">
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
										<b>Запрос сведений об операциях с товарами и анализе цепочек движения товарных партий</b>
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
					</xsl:if>
					<xsl:if test="cat_ru:INNSign">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">ИНН владельца МЧД</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="cat_ru:INNSign"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="cat_ru:MCD_ID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Единый регистрационный номер доверенности в формате МЧД</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="cat_ru:MCD_ID"/>
								</td>
							</tr>
						</table>
					</xsl:if-->
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Идентификатор запроса</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="og_req:RequestId"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата формирования запроса</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="og_req:RequestDate" mode="russian_date"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Код информационного блока</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="og_req:CodeInfoBlock"/>
							</td>
						</tr>
					</table>
					<xsl:if test="og_req:PersonInfo">
						<div class="title marg-top">Реквизиты налогоплательщика</div>
						<table class="bordered">
							<tbody>
								<xsl:for-each select="og_req:PersonInfo">
									<xsl:apply-templates select=".">
										<xsl:with-param name="wdth" select="$w"/>
									</xsl:apply-templates>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="og_req:ReportingPeriod">
						<div class="title marg-top">Отчетный период</div>
						<div>
							<xsl:apply-templates select="og_req:ReportingPeriod">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="og_req:ListProdRegNum">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Список регистрационных номеров партий товара</td>
								<td class="graphMain value" style="width:50%">
									<xsl:for-each select="og_req:ListProdRegNum">
										<xsl:value-of select="."/>
										<xsl:if test="position()!=last()">
											<xsl:text>, </xsl:text>
										</xsl:if>
									</xsl:for-each>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="og_req:AdditionalParrametrs">
						<div class="title marg-top">Список регистрационных номеров партий товара</div>
						<div>
							<xsl:apply-templates select="og_req:AdditionalParrametrs">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа og_req:AdditionalParrametrsType -->
	<xsl:template match="og_req:AdditionalParrametrs">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="og_req:CodeInfoBlockType12">
				<div class="title marg-top">Дополнительные параметры для запроса сведений по информационному блоку 12</div>
				<div>
					<xsl:apply-templates select="og_req:CodeInfoBlockType12">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа og_req:CodeInfoBlockType12Type -->
	<xsl:template match="og_req:CodeInfoBlockType12">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер сопроводительного документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="og_req:DocNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата сопроводительного документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="og_req:DocDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<xsl:if test="og_req:ProductNumberDoc">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Порядковый номер товара в сопроводительном документе</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="og_req:ProductNumberDoc"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа og_req:IndividualPersonType -->
	<xsl:template match="og_req:IndividualPerson">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<tr>
			<td class="annot graphMain" style="width:50%">Индивидуальный предприниматель</td>
			<td class="value graphMain" style="width:50%">
						ИНН <xsl:value-of select="og_req:INNIP"/>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа og_req:JuridicalPersonType -->
	<xsl:template match="og_req:JuridicalPerson">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<tr>
			<td class="annot graphMain" style="width:50%">Юридическое лицо</td>
			<td class="value graphMain" style="width:50%">
						ИНН <xsl:value-of select="og_req:INN"/>
				<xsl:text> </xsl:text>
						КПП <xsl:value-of select="og_req:KPP"/>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа og_req:PersonInfoType -->
	<xsl:template match="og_req:PersonInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:apply-templates select="og_req:JuridicalPerson"/>
		<xsl:apply-templates select="og_req:IndividualPerson"/>
	</xsl:template>
	<!-- Шаблон для типа og_req:ReportingPeriodType -->
	<xsl:template match="og_req:ReportingPeriod">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="og_req:Year">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчетный год</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="og_req:Year"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="og_req:Quarter">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчетный квартал</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="og_req:Quarter"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="og_req:StartDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Начало периода</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="og_req:StartDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="og_req:EndDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Окончание периода</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="og_req:EndDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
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
	<xsl:template match="//*[local-name()='FnsOperGoodsReq']//*" priority="-1">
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
