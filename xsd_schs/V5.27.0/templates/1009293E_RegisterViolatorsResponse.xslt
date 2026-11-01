<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:cltComFin_ru="urn:customs.ru:Information:CommercialFinanceDocuments:CommercialFinanceCommonLeafTypesCust:5.8.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:rvr="urn:customs.ru:Information:SQDocuments:RegisterViolatorsResponse:5.24.0">
	<!-- Шаблон для типа RegisterViolatorsResponseType -->
	<xsl:template match="rvr:RegisterViolatorsResponse">
		<xsl:param name="w" select="290"/>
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
										<b>Сведения из реестра нарушителей</b>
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
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Идентификатор пакета данных</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="rvr:RequestID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="rvr:ViolatorsList">
						<div class="title marg-top">Сведения из реестра нарушителей</div>
						<div>
							<xsl:apply-templates select="rvr:ViolatorsList">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа rvr:ViolatorType -->
	<xsl:template match="rvr:Violator">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rvr:ViolatorID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rvr:AutoNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rvr:AutoTypeName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rvr:RegionName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rvr:ResolutionOrgName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rvr:CompanyName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates mode="russian_date_time" select="rvr:InspectionDate"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rvr:ResolutionNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates mode="russian_date_time" select="rvr:ResolutionDate"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rvr:ResolutionEmployeeName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rvr:PenaltySum" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="rvr:IsPaid='true' or rvr:IsPaid='1'">
							<xsl:text>ДА</xsl:text>
						</xsl:when>
						<xsl:when test="rvr:IsPaid='false' or rvr:IsPaid='0'">
							<xsl:text>НЕТ</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="rvr:IsPaid"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rvr:ViolatorForm"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rvr:ViolatorName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates mode="russian_date_time" select="rvr:ViolatorBirthDate"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rvr:ViolatorBirthPlace"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rvr:ViolatorAddress"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rvr:AutoLawName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rvr:RecipientName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rvr:INN"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rvr:KPP"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rvr:OKTMO"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rvr:AccountNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rvr:BIK"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rvr:BankName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rvr:KBK"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rvr:UIN"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="rvr:IsVerbalWarning='true' or rvr:IsVerbalWarning='1'">
							<xsl:text>ДА</xsl:text>
						</xsl:when>
						<xsl:when test="rvr:IsVerbalWarning='false' or rvr:IsVerbalWarning='0'">
							<xsl:text>НЕТ</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="rvr:IsVerbalWarning"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rvr:PenaltyStatus"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="rvr:IsMap='true' or rvr:IsMap='1'">
							<xsl:text>ДА</xsl:text>
						</xsl:when>
						<xsl:when test="rvr:IsMap='false' or rvr:IsMap='0'">
							<xsl:text>НЕТ</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="rvr:IsMap"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rvr:PenaltyOrganization"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rvr:ViolatorsListType -->
	<xsl:template match="rvr:ViolatorsList">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top">Данные по нарушителю (штрафу)</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Идентификатор записи в реестре нарушителей</td>
						<td class="graphMain bordered">Регистрационный номер ТС</td>
						<td class="graphMain bordered">Наименование марки ТС</td>
						<td class="graphMain bordered">Наименование страны регистрации ТС</td>
						<td class="graphMain bordered">Наименование КП, на котором составлено постановление</td>
						<td class="graphMain bordered">Перевозчик (наименование)</td>
						<td class="graphMain bordered">Дата контроля (проверки)</td>
						<td class="graphMain bordered">Номер постановления</td>
						<td class="graphMain bordered">Дата постановления</td>
						<td class="graphMain bordered">ФИО инспектора, составившего (утвердившего) постановление</td>
						<td class="graphMain bordered">Сумма штрафа</td>
						<td class="graphMain bordered">Отметка об оплате</td>
						<td class="graphMain bordered">Вид нарушителя</td>
						<td class="graphMain bordered">Нарушитель (ФИО или наименование)</td>
						<td class="graphMain bordered">Дата рождения нарушителя</td>
						<td class="graphMain bordered">Место рождения нарушителя</td>
						<td class="graphMain bordered">Адрес нарушителя</td>
						<td class="graphMain bordered">Статья нарушения</td>
						<td class="graphMain bordered">Наименование получателя платежа</td>
						<td class="graphMain bordered">ИНН</td>
						<td class="graphMain bordered">КПП</td>
						<td class="graphMain bordered">Код ОКТМО</td>
						<td class="graphMain bordered">Номер счета получателя платежа</td>
						<td class="graphMain bordered">БИК</td>
						<td class="graphMain bordered">Наименование банка</td>
						<td class="graphMain bordered">КБК</td>
						<td class="graphMain bordered">УИН</td>
						<td class="graphMain bordered">Признак замены штрафа на устное замечание или предупреждение</td>
						<td class="graphMain bordered">Статус штрафа</td>
						<td class="graphMain bordered">Штраф наложен при перевозке МАП или при перевозке на территории РФ</td>
						<td class="graphMain bordered">Организация, которой наложен штраф</td>
					</tr>
					<xsl:for-each select="rvr:Violator">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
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
	<xsl:template match="//*[local-name()='RegisterViolatorsResponse']//*" priority="-1">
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
</xsl:stylesheet>
