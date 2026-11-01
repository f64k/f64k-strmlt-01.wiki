<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:coc="urn:customs.ru:Information:CustomsDocuments:CoordinationChange:5.24.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<!-- Шаблон для типа СoordinationChangeType -->
	<xsl:template match="coc:CoordinationChange">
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
                  td.undertext{
					  font-size:8pt;
                  }
                </style>
			</head>
			<body>
				<div class="page" style="width: {$w}mm;">
					<table>
						<tbody>
							<tr>
								<td align="center" class="title">
									<font size="3">
										<b>Лист согласования к решению о внесении изменений и (или) дополнений в сведения, указанные в декларации (декларациях) на товары</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tr>
							<td class="annot graphMain">
								<xsl:text>1. Решение о внесении изменений и (или) дополнений в сведения, указанные в декларации (декларациях) на товары от </xsl:text>
								<i>
									<xsl:apply-templates select="coc:DocDate" mode="russian_date"/>
								</i>
								<xsl:text> к ДТ № </xsl:text>
								<i>
									<xsl:apply-templates select="coc:DTNum"/>
								</i>
							</td>
						</tr>
						<tr>
							<td><br/></td>
						</tr>
						<tr>
							<td class="annot graphMain">
								<xsl:text>2. Основание для корректировки сведений, содержащихся в ДТ, после выпуска товаров</xsl:text>
								<br/>
								<i>
									<xsl:apply-templates select="coc:Reason"/>
								</i>
							</td>
						</tr>
						<tr>
							<td><br/></td>
						</tr>
						<tr>
							<td class="annot graphMain">
								<xsl:text>3. Наименование структурного подразделения таможенного органа, в котором сформировано решение, фамилия и инициалы, номер телефона, дата, подпись должностного лица таможенного органа, сформировавшего решение</xsl:text>
								<br/>
								<i>
									<xsl:if test="coc:CustomsPerson">
										<xsl:text>ФИО: </xsl:text>
										<xsl:apply-templates select="coc:CustomsPerson" mode="fio"/>
									</xsl:if>
								</i>
							</td>
						</tr>
						<tr>
							<td><br/></td>
						</tr>
						<tr>
							<td class="annot graphMain">
								<xsl:text>4. Должность, фамилия и инициалы, дата, подпись начальника структурного подразделения таможенного органа, в котором сформировано решение</xsl:text>
								<br/>
								<table>
									<tbody>
										<tr align="center" style="font-style: italic">
											<td width="0%"><br/></td>
											<td width="50%" style="border-bottom:1px solid black;">
												<xsl:apply-templates select="coc:CustomsPerson" mode="fio"/>
											</td>
											<td width="5%"></td>
											<td width="20%" style="border-bottom:1px solid black;"></td>
											<td width="5%"></td>
											<td width="20%" style="border-bottom:1px solid black;"></td>
										</tr>
										<tr align="center">
											<td width="0%"></td>
											<td width="50%" class="undertext">(Ф.И.О. уполномоченного должностного лица)</td>
											<td width="5%"></td>
											<td width="20%" class="undertext">(подпись)</td>
											<td width="5%"></td>
											<td width="20%" class="undertext">(дата)</td>
										</tr>
									</tbody>
								</table>
							</td>
						</tr>
						<tr>
							<td><br/></td>
						</tr>
						<tr>
							<td class="annot graphMain">
								<xsl:text>5. Отметка о согласовании решения.</xsl:text>
							</td>
						</tr>
						<tr>
							<td class="annot graphMain undertext">
								<xsl:text>(указывается наименование структурного подразделения, резолюция (согласовано/не согласовано), должность, фамилия и инициалы, дата, подпись начальника структурного подразделения)</xsl:text>
							</td>
						</tr>
						<tr>
							<td>
								<table>
									<tbody>
										<xsl:apply-templates select="coc:CoordinationList"/>
									</tbody>
								</table>
							</td>
						</tr>
						<tr>
							<td><br/></td>
						</tr>
						<tr>
							<td class="annot graphMain">
								<xsl:text>6. Решение начальника таможни</xsl:text>
								<br/>
								<i>
									<xsl:text>Проект решения </xsl:text>
									<xsl:apply-templates select="coc:TotalResolution" mode="yesno"/>
								</i>
								<br/>
								<table>
									<tbody>
										<tr align="center" style="font-style: italic">
											<td width="0%"><br/></td>
											<td width="50%" style="border-bottom:1px solid black;">
												<xsl:apply-templates select="coc:CheifPerson" mode="fio"/>
											</td>
											<td width="5%"></td>
											<td width="20%" style="border-bottom:1px solid black;"></td>
											<td width="5%"></td>
											<td width="20%" style="border-bottom:1px solid black;"></td>
										</tr>
										<tr align="center">
											<td width="0%"></td>
											<td width="50%" class="undertext">(Ф.И.О. начальника таможни)</td>
											<td width="5%"></td>
											<td width="20%" class="undertext">(подпись)</td>
											<td width="5%"></td>
											<td width="20%" class="undertext">(дата)</td>
										</tr>
									</tbody>
								</table>
							</td>
						</tr>
						<tr>
							<td><br/></td>
						</tr>
						<tr>
							<td class="annot graphMain">
								<xsl:text>7. Корректировка проведена: </xsl:text>
								<i>
									<xsl:apply-templates select="coc:ChangeDate" mode="russian_date"/>
								</i>
								<br/>
								<table>
									<tbody>
										<tr align="center" style="font-style: italic">
											<td width="0%"><br/></td>
											<td width="50%" style="border-bottom:1px solid black;">
												<!--xsl:apply-templates select="coc:CheifPerson" mode="fio"/-->
											</td>
											<td width="5%"></td>
											<td width="20%" style="border-bottom:1px solid black;"></td>
											<td width="5%"></td>
											<td width="20%" style="border-bottom:1px solid black;"></td>
										</tr>
										<!--tr align="center">
											<td width="0%"></td>
											<td width="50%" class="undertext">(Ф.И.О. начальника таможни)</td>
											<td width="5%"></td>
											<td width="20%" class="undertext">(подпись)</td>
											<td width="5%"></td>
											<td width="20%" class="undertext">(дата)</td>
										</tr-->
									</tbody>
								</table>
							</td>
						</tr>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	
	<xsl:template match="coc:CoordinationList">
		<tr style="font-style: italic;">
			<td width="65%" class="annot graphMain">
				<xsl:value-of select="position()"/>
				<xsl:text>) </xsl:text>
				<xsl:apply-templates select="coc:Department"/>
				<xsl:text> </xsl:text>
				<xsl:apply-templates select="coc:Person" mode="fio"/>
			</td>
			<td width="20%" class="annot graphMain">
				<xsl:apply-templates select="coc:ResolutionDep" mode="yesno">
					<xsl:with-param name="ending" select="'о'"/>
				</xsl:apply-templates>
			</td>
			<td width="15%" class="annot graphMain">
				<xsl:apply-templates select="coc:CoordDate" mode="russian_date"/>
			</td>
		</tr>
	</xsl:template>
	
	<xsl:template match="*" mode="fio">
		<xsl:apply-templates select="cat_ru:PersonSurname"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="cat_ru:PersonName" mode="initial"/>
		<xsl:apply-templates select="cat_ru:PersonMiddleName" mode="initial"/>
	</xsl:template>
	
	<xsl:template match="coc:DTNum">
		<xsl:apply-templates select="cat_ru:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates mode="russian_date_gtd" select="cat_ru:RegistrationDate"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="cat_ru:GTDNumber"/>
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
	<xsl:template name="russian_date_gtd">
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
	<xsl:template name="russian_time">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,3,1)=':' and substring($dateIn,6,1)=':'">
				<xsl:value-of select="substring($dateIn, 1, 8)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="//*[local-name()='CoordinationChange']//*" priority="-1">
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
	<xsl:template match="*" mode="russian_time">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_time">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="russian_date_gtd">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date_gtd">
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
	<xsl:template match="*" mode="initial">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:value-of select="concat(substring(., 1, 1), '.')"/>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="yesno">
		<xsl:param name="ending"/>
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:choose>
				<xsl:when test="number(.) &gt; 0">согласован</xsl:when>
				<xsl:otherwise>не согласован</xsl:otherwise>
			</xsl:choose>
			<xsl:value-of select="$ending"/>
		</element>
	</xsl:template>
	
</xsl:stylesheet>
