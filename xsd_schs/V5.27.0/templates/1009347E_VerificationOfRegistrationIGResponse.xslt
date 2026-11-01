<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:vrigres="urn:customs.ru:Information:SQDocuments:VerificationOfRegistrationIGResponse:5.24.0">
	<!-- Шаблон для типа VerificationOfRegistrationIGResponseType -->
	<xsl:template match="vrigres:VerificationOfRegistrationIGResponse">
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
										<b>Ответ на запрос на проверку регистрации ИГ по месту жительства / пребывания [I001 и I002]</b>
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
					<xsl:if test="vrigres:RequestPerson">
						<div class="title marg-top">Лицо, запрашивающее сведения</div>
						<div>
							<xsl:apply-templates select="vrigres:RequestPerson">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="vrigres:ForPerson">
						<div class="title marg-top">Данные по проверяемому лицу</div>
						<div>
							<xsl:apply-templates select="vrigres:ForPerson">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="vrigres:ForDocument">
						<div class="title marg-top">Данные по документу, удостоверяющему личность</div>
						<div>
							<xsl:apply-templates select="vrigres:ForDocument">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="vrigres:ForPersonLatin">
						<div class="title marg-top">Данные по проверяемому лицу в латинице</div>
						<div>
							<xsl:apply-templates select="vrigres:ForPersonLatin">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="vrigres:RegionCode">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Регион запроса</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="vrigres:RegionCode"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="vrigres:Result">
						<div class="title marg-top">Результат проверки</div>
						<div>
							<xsl:apply-templates select="vrigres:Result">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа vrigres:DocumentCountryType -->
	<xsl:template match="vrigres:DocumentCountry">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="vrigres:code">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%"> Государство, выдавшее документ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="vrigres:code"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="vrigres:shortName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Государство, выдавшее документ. Краткое наименование</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="vrigres:shortName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа vrigres:ForDocumentType -->
	<xsl:template match="vrigres:ForDocument">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="vrigres:Document">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вид документа ИГ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="vrigres:Document"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="vrigres:DocumentID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="vrigres:DocumentID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="vrigres:DocumentIssuedate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата выдачи документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="vrigres:DocumentIssuedate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="vrigres:DocumentCountry">
				<div class="title marg-top">Государство, выдавшее документ</div>
				<div>
					<xsl:apply-templates select="vrigres:DocumentCountry">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа vrigres:ForPersonType -->
	<xsl:template match="vrigres:ForPerson">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="vrigres:PersonSurname">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Фамилия</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="vrigres:PersonSurname"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="vrigres:PersonName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Имя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="vrigres:PersonName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="vrigres:PersonMiddleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="vrigres:PersonMiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа vrigres:ForPersonLatinType -->
	<xsl:template match="vrigres:ForPersonLatin">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="vrigres:PersonSurnameLatin">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Фамилия</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="vrigres:PersonSurnameLatin"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="vrigres:PersonNameLatin">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Имя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="vrigres:PersonNameLatin"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="vrigres:PersonMiddleNameLatin">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="vrigres:PersonMiddleNameLatin"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа vrigres:PersonType -->
	<xsl:template match="vrigres:RequestPerson">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="vrigres:PersonSurname">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Фамилия</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="vrigres:PersonSurname"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="vrigres:PersonName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Имя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="vrigres:PersonName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="vrigres:PersonMiddleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="vrigres:PersonMiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа vrigres:ResultType -->
	<xsl:template match="vrigres:Result">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="vrigres:Registration">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наличие регистрации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="vrigres:Registration='0'">
									<xsl:text>Регистрация по месту жительства отсутствует</xsl:text>
								</xsl:when>
								<xsl:when test="vrigres:Registration='1'">
									<xsl:text>Зарегистрирован по месту жительства</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="vrigres:Registration"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="vrigres:Date">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата регистрации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="vrigres:Date" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="vrigres:Address">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Адрес регистрации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="vrigres:Address"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="vrigres:Comment">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Комментарий</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="vrigres:Comment"/>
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
	<xsl:template match="//*[local-name()='VerificationOfRegistrationIGResponse']//*" priority="-1">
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
	<xsl:template match="vrigres:Document">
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
