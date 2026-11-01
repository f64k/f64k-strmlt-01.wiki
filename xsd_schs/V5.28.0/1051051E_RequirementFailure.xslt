<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:R_F="urn:customs.ru:Information:CustomsDocuments:RequirementFailure:5.28.0">
	<!-- Шаблон для типа RequirementFailureType -->
	<xsl:template match="R_F:RequirementFailure">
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
										<b>Информационное сообщение о невыполнении требования операций с товарами</b>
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
					</xsl:if>
					<xsl:if test="R_F:CustDocNumber">
						<div class="title marg-top">Номер таможенного документа, по которому необходимо произвести осмотр/досмотр товаров</div>
						<div>
							<xsl:apply-templates select="R_F:CustDocNumber">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="R_F:Requirement">
						<div class="title marg-top">Требование</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Тип требования</td>
									<td class="graphMain bordered">Наименование типа требования </td>
									<td class="graphMain bordered">Дата и время требования</td>
									<td class="graphMain bordered">Назначенный срок</td>
									<td class="graphMain bordered">Дата и время внесения записи о невыполнении требования</td>
								</tr>
								<xsl:apply-templates select="R_F:Requirement"/>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="R_F:Comment">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Комментарии</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="R_F:Comment"/>
								</td>
							</tr>
						</table>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа R_F:CustDocNumberType -->
	<xsl:template match="R_F:CustDocNumber">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="R_F:DTRegNum">
				<div class="title marg-top">Регистрационный номер ДТ/Заявления/ТД/Уведомления о прибытии/ ДО-1/ описи / ПТД</div>
				<div>
					<xsl:apply-templates select="R_F:DTRegNum">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="R_F:ReestrNum">
				<div class="title marg-top">Номер реестра ЭГ/МПО</div>
				<div>
					<xsl:apply-templates select="R_F:ReestrNum">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="R_F:OtherDoc">
				<div class="title marg-top">Сведения об ином документе</div>
				<div>
					<xsl:apply-templates select="R_F:OtherDoc">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="R_F:RegDateTime">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата и время регистрации таможенного документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="R_F:RegDateTime"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="R_F:TypeDoc">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Тип документа основания</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="R_F:TypeDoc"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<xsl:template match="R_F:TypeDoc">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<!-- DT - ДТ, ZVT - ЗВТ, ARR - уведомление о прибытииб TD - транзитная декларация, DO - ДО1, OP - опись документов ВХ, PTDEG - ПТДЭГ, DTEG - ДТЭГ, PTD - пассажирская декларация -->
			<xsl:choose>
				<xsl:when test=". = 'DT'">ДТ</xsl:when>
				<xsl:when test=". = 'ZVT'">ЗВТ</xsl:when>
				<xsl:when test=". = 'ARR'">Уведомление о прибытии</xsl:when>
				<xsl:when test=". = 'TD'">ТД</xsl:when>
				<xsl:when test=". = 'DO1'">ДО1</xsl:when>
				<xsl:when test=". = 'OP'">Опись документов ВХ</xsl:when>
				<xsl:when test=". = 'PTDEG'">ПТДЭГ</xsl:when>
				<xsl:when test=". = 'DTEG'">ДТЭГ</xsl:when>
				<xsl:when test=". = 'PTD'">ПТД</xsl:when>
				<xsl:otherwise><xsl:value-of select="."/></xsl:otherwise>
			</xsl:choose>
		</element>
	</xsl:template>
	<!-- Шаблон для типа R_F:DocNumberType -->
	<xsl:template match="R_F:DTRegNum">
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
			<xsl:if test="R_F:AddNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дополнительная составляющая номера </td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="R_F:AddNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="R_F:OtherDoc">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:PrDocumentName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа R_F:ReestrNumType -->
	<xsl:template match="R_F:ReestrNum">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="R_F:CustomsCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код таможенного органа, зарегистрировавшего реестр</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="R_F:CustomsCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="R_F:RegistrationDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата регистрации реестра </td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="R_F:RegistrationDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Порядковый номер реестра </td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="R_F:ReestrNumber"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа R_F:RequirementType -->
	<xsl:template match="R_F:Requirement">
		<tr>
			<td class="graphMain bordered">
				<xsl:apply-templates select="R_F:DocKind"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="R_F:DocName"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="R_F:OperationDirect" mode="russian_date"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="R_F:Limit" mode="russian_date"/>
			</td>
			<td class="graphMain bordered">
				<xsl:apply-templates select="R_F:IgnoreDate" mode="russian_date"/>
			</td>
		</tr>
	</xsl:template>
	<xsl:template match="R_F:DocKind">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:choose>
				<xsl:when test=".='1'">
					<xsl:text>Требование о предъявлении товаров</xsl:text>
				</xsl:when>
				<xsl:when test=".='2'">
					<xsl:text>Требование о проведении грузовых и иных операций</xsl:text>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="R_F:DocKind"/>
				</xsl:otherwise>
			</xsl:choose>
		</element>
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
				<xsl:text> </xsl:text>
				<xsl:value-of select="substring($dateIn, 12, 8)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="//*[local-name()='RequirementFailure']//*" priority="-1">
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
