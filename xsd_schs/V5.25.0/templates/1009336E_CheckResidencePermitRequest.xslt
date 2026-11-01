<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:chk_permrq="urn:customs.ru:Information:SQDocuments:CheckResidencePermitRequest:5.24.0">
	<!-- Шаблон для типа CheckResidencePermitRequestType -->
	<xsl:template match="chk_permrq:CheckResidencePermitRequest">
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
										<b>Проверка разрешения на временное проживание или вида на жительство</b>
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
							<td class="annot graphMain" style="width:50%">Фамилия</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="chk_permrq:FOR_LASTNAME"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Имя</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="chk_permrq:FOR_FIRSTNAME"/>
							</td>
						</tr>
					</table>
					<xsl:if test="chk_permrq:FOR_GIVENNAME">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Отчество</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="chk_permrq:FOR_GIVENNAME"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Фамилия на латинице</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="chk_permrq:LATIN_FOR_LASTNAME"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Имя на латинице </td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="chk_permrq:LATIN_FOR_FIRSTNAME"/>
							</td>
						</tr>
					</table>
					<xsl:if test="chk_permrq:LATIN_FOR_GIVENNAME">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Отчество на латинице</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="chk_permrq:LATIN_FOR_GIVENNAME"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="chk_permrq:FOR_BIRTHDAY">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дата рождения</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="chk_permrq:FOR_BIRTHDAY" mode="russian_date"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Вид документа, удостоверяющего личность ИГ</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="chk_permrq:DOC_TYPE"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Серия, номер</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="chk_permrq:DOC_ID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="chk_permrq:DOC_ISSUE_DATE">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дата выдачи</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="chk_permrq:DOC_ISSUE_DATE" mode="russian_date"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">
                                Государство, выдавшее документ
                            </td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="chk_permrq:CITIZENSHIP"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">
                                Государство, выдавшее документ. Краткое наименование
                            </td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="chk_permrq:SHORTNAME_CITIZENSHIP"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">
                                Тип запроса для проверки разрешений
                            </td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="chk_permrq:QUERY_TYPE"/>
							</td>
						</tr>
					</table>
					<xsl:if test="chk_permrq:CheckedDocument">
						<div class="title marg-top">Сведения о проверяемом документе</div>
						<div>
							<xsl:apply-templates select="chk_permrq:CheckedDocument">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">
                                Код региона. В случае запроса - в качестве кода указывать
                                пять первых цифр кода субъекта федерации по ОКАТО
                            </td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="chk_permrq:REGION_CODE"/>
							</td>
						</tr>
					</table>
					<xsl:if test="chk_permrq:RequestPerson">
						<div class="title marg-top">Лицо, запрашивающее сведения</div>
						<div>
							<xsl:apply-templates select="chk_permrq:RequestPerson">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа chk_permrq:CheckedDocumentType -->
	<xsl:template match="chk_permrq:CheckedDocument">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="chk_permrq:QT_DOC_SERIE">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Серия проверяемого  документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="chk_permrq:QT_DOC_SERIE"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер проверяемого  документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="chk_permrq:QT_DOC_NUMBER"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата выдачи</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="chk_permrq:QT_DOC_DATE" mode="russian_date"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:PersonBaseType -->
	<xsl:template match="chk_permrq:RequestPerson">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:PersonSurname">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Фамилия</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PersonSurname"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PersonName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Имя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PersonName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PersonMiddleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PersonMiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PersonPost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Должность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PersonPost"/>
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
	<xsl:template match="//*[local-name()='CheckResidencePermitRequest']//*" priority="-1">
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
	<xsl:template match="chk_permrq:QUERY_TYPE">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:choose>
				<xsl:when test=". = 1">Вид на жительство</xsl:when>
				<xsl:when test=". = 2">Разрешение на временное проживание</xsl:when>
				<xsl:otherwise><xsl:value-of select="."/></xsl:otherwise>
			</xsl:choose>
		</element>
	</xsl:template>
	<xsl:template match="chk_permrq:DOC_TYPE">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:choose>
				<xsl:when test=". = 10">Иностранный паспорт</xsl:when>
				<xsl:when test=". = 11">Свидетельство о регистрации ходатайства о признании иммигранта беженцем</xsl:when>
				<xsl:when test=". = 12">Вид на жительство</xsl:when>
				<xsl:when test=". = 13">Удостоверение беженца в Российской Федерации</xsl:when>
				<xsl:when test=". = 19">Вид на жительство ИГ</xsl:when>
				<xsl:when test=". = 20">Вид на жительство ЛБГ</xsl:when>
				<xsl:when test=". = 61">Национальный заграничный паспорт</xsl:when>
				<xsl:when test=". = 62">Дипломатический паспорт</xsl:when>
				<xsl:when test=". = 63">Служебный паспорт</xsl:when>
				<xsl:when test=". = 73">Паспорт негражданина</xsl:when>
				<xsl:when test=". = 76">Удостоверение лица без гражданства</xsl:when>
				<xsl:otherwise><xsl:value-of select="."/></xsl:otherwise>
			</xsl:choose>
		</element>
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
