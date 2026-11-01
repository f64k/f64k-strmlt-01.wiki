<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:rprirs="urn:customs.ru:Information:SQDocuments:RosPrirodSites:5.24.0" xmlns:sq_cat="urn:customs.ru:Information:SQDocuments:SQCommonAgregateTypesCust:5.24.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0">
	<xsl:output doctype-public="-//W3C//DTD XHTML 1.0 Strict//EN" doctype-system="http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd" encoding="utf-8" indent="yes" media-type="text/html" method="html" omit-xml-declaration="yes" version="1.0"/>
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
	<xsl:template match="//*[local-name()='RosPrirodSites']//*" priority="-1">
		<xsl:variable name="xpath">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="current()"/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath}">
			<xsl:apply-templates/>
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
	<xsl:template match="rprirs:RosPrirodSites">
		<html>
			<head>
				<meta content="text/html; charset=UTF-8" http-equiv="Content-Type"/>
				<title>Ответ на запрос разрешения на вывоз из Российской Федерации и ввоз в Российскую Федерацию видов дикой фауны и флоры, находящихся под угрозой исчезновения, их частей или дериватов, попадающих под действие Конвенции о международной торговле видами дикой фауны и флоры, находящимися под угрозой исчезновения, кроме осетровых видов рыб (Разрешение СИТЕС)</title>
				<style type="text/css">
			body {
			background: #cccccc;
			}



			div.page {
			width: 195mm;
			max-width: 195mm;
			margin: 10px auto;
			margin-top: 6pt;
			margin-bottom: 6pt;
			padding: 10mm;
			padding-left: 5mm;
			padding-right: 5mm;
			background: #ffffff;
			border: solid 1pt #000000;
			page-break-after: always;
			}

			.marg-top
			{
			margin-top:5mm;
			}


			table {
			width: 100%;
			border: solid 1pt #000000;
			empty-cells: show;
			border-collapse: collapse;
			margin-top: 1px;
			table-layout: fixed;
			word-wrap:break-word;
			break-word;
			}

			table.border tr td
			{
			border: 1px solid windowtext;
			}

			.graph {
			font-family: Calibri;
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

			.border_bottom
			{
			border-bottom: 1px solid black;
			}
			
			.border_vertical
			{
			border-right: 1px solid black;
			border-left: 1px solid black;
			}
			
			.graphMain
			{
			font-family: Calibri;
			font-size: 9pt;
			}

			.graphLittle 
			{
			font-family: Calibri;
			font-size: 7pt;
			text-align: center;
			}
	
			.graphDelim 
			{
			font-family: Calibri;
			font-size: 4pt;
			}

			td.graphMain
			{
			vertical-align:top;
			}
			td.value.graphMain
			{
			vertical-align:top;
			}

			.graphHeader
			{
			font-family: Calibri;
			font-size: 11pt;
			font-weight:bold;
			}

			td.graphHeader
			{
			vertical-align:top;
			}
			td.value.graphHeader
			{
			vertical-align:bottom;
			}

			.normal
			{
			font-size: 11pt;
			font-family:Calibri;
			}			

			.bold
			{
			font-weight: bold;
			font-family:Calibri;
			font-size: 9pt;
			}			

			.italic
			{
			font-style: italic;
			font-family:Calibri;
			font-size: 11pt;
			}		
			
			.delim {
				height: 7pt;
			}

			.delim_3 {
				height: 3pt;
			}
			</style>
			</head>
			<body>
				<div class="page">
					<table width="100%">
						<tbody class="graphMain">
							<tr>
								<td style="border-style: hidden" align="right">
									<xsl:variable name="xpath_IsCanceled">
										<xsl:call-template name="get_xpath">
											<xsl:with-param name="node" select="rprirs:IsCanceled"/>
										</xsl:call-template>
									</xsl:variable>
									<element xml_node="{$xpath_IsCanceled}">
										<xsl:choose>
											<xsl:when test="rprirs:IsCanceled='f' or rprirs:IsCanceled='false' or rprirs:IsCanceled='0' ">
												<span style="color: green">
													<b>Статус документа: действует</b>
												</span>
											</xsl:when>
											<xsl:when test="rprirs:IsCanceled='t' or rprirs:IsCanceled='true' or rprirs:IsCanceled='1' ">
												<span style="color: red">
													<b>Статус документа: не действует </b>
												</span>
											</xsl:when>
										</xsl:choose>
									</element>
								</td>
							</tr>
						</tbody>
					</table>
					<table width="100%">
						<tbody align="left" class="graphMain">
							<tr>
								<td width="26%"/>
								<td style="border-right: 1px solid black;" width="5%"/>
								<td width="2%"/>
								<td width="3%"/>
								<td width="8%"/>
								<td style="border-right: 1px solid black;" width="3%"/>
								<td width="10%"/>
								<td style="border-right: 1px solid black;" width="10%"/>
								<td width="10%"/>
								<td align="right" width="25%"/>
							</tr>
							<tr>
								<td colspan="2" class="border_vertical" rowspan="11" valign="top" align="center">КОНВЕНЦИЯ О МЕЖДУНАРОДНОЙ <br/>ТОРГОВЛЕ ВИДАМИ ДИКОЙ ФАУНЫ И <br/>ФЛОРЫ, НАХОДЯЩИМИСЯ ПОД <br/>УГРОЗОЙ ИСЧЕЗНОВЕНИЯ (СИТЕС) 
										<br/>
									<br/>
									<xsl:variable name="img_sites">
										<xsl:value-of select="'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'"/>
									</xsl:variable>
									<img align="middle" width="55%">
										<xsl:attribute name="src"><xsl:value-of select="concat('data:image/jpeg;base64,',$img_sites)"/></xsl:attribute>
									</img>
								</td>
								<td/>
								<td align="center" class="bordered">
									<xsl:variable name="xpath_Operation">
										<xsl:call-template name="get_xpath">
											<xsl:with-param name="node" select="rprirs:Operation"/>
										</xsl:call-template>
									</xsl:variable>
									<element xml_node="{$xpath_Operation}">
										<xsl:choose>
											<xsl:when test="rprirs:Operation='ЭК' or rprirs:Operation='EXPORT'">
												<b>X</b>
											</xsl:when>
										</xsl:choose>
									</element>
								</td>
								<td colspan="2" align="center">ЭКСПОРТ</td>
								<td colspan="2" class="border_vertical">РАЗРЕШЕНИЕ №</td>
								<td valign="top" align="center" rowspan="2" colspan="2">ФЕДЕРАЛЬНАЯ СЛУЖБА ПО НАДЗОРУ <br/>В СФЕРЕ ПРИРОДОПОЛЬЗОВАНИЯ<br/>
								</td>
							</tr>
							<tr>
								<td/>
								<td/>
								<td colspan="2"/>
								<td colspan="2" class="border_vertical" valign="top">
									<b>
										<xsl:apply-templates select="rprirs:RegNumber"/>
									</b>
								</td>
							</tr>
							<tr>
								<td class="delim_3">
									<br/>
								</td>
								<td align="center"/>
								<td colspan="2" align="center"/>
								<td colspan="2" class="border_vertical"/>
								<td colspan="2" align="center" class="border_vertical">
									<xsl:variable name="img_rosprirod">
										<xsl:value-of select="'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'"/>
									</xsl:variable>
									<img width="30%">
										<xsl:attribute name="src"><xsl:value-of select="concat('data:image/jpeg;base64,',$img_rosprirod)"/></xsl:attribute>
									</img>
								</td>
							</tr>
							<tr>
								<td/>
								<td align="center" class="bordered">
									<xsl:variable name="xpath_Operation_I">
										<xsl:call-template name="get_xpath">
											<xsl:with-param name="node" select="rprirs:Operation"/>
										</xsl:call-template>
									</xsl:variable>
									<element xml_node="{$xpath_Operation_I}">
										<xsl:choose>
											<xsl:when test="rprirs:Operation='ИМ' or rprirs:Operation='IMPORT'">
												<b>X</b>
											</xsl:when>
										</xsl:choose>
									</element>
								</td>
								<td colspan="2" align="center">ИМПОРТ</td>
								<td colspan="2" class="border_vertical">ЗАЩИТНАЯ МАРКА №</td>
								<td colspan="2" class="border_vertical"/>
							</tr>
							<tr>
								<td colspan="4" class="delim_3">
									<br/>
								</td>
								<td colspan="2" class="border_vertical"/>
								<td align="center" class="border_vertical" colspan="2"/>
							</tr>
							<tr>
								<td colspan="4" class="border_vertical"/>
								<td colspan="2"/>
								<td align="center" colspan="2" class="border_vertical">ул. Б. Грузинская, 4/6 <br/>РОССИЯ, 123995, ГСП-5, Москва, Д-242</td>
							</tr>
							<tr>
								<td/>
								<td align="center" class="bordered">
									<xsl:variable name="xpath_Operation_R">
										<xsl:call-template name="get_xpath">
											<xsl:with-param name="node" select="rprirs:Operation"/>
										</xsl:call-template>
									</xsl:variable>
									<element xml_node="{$xpath_Operation_R}">
										<xsl:choose>
											<xsl:when test="rprirs:Operation='Реэкспорт' or rprirs:Operation='REEXPORT'">
												<b>X</b>
											</xsl:when>
										</xsl:choose>
									</element>
								</td>
								<td colspan="2" align="center">РЕЭКСПОРТ</td>
								<td colspan="2" class="border_vertical">ДЕЙСТВИТЕЛЬНО ДО:</td>
								<td colspan="2" class="border_vertical"/>
							</tr>
							<tr>
								<td/>
								<td/>
								<td colspan="2"/>
								<td colspan="2" class="border_vertical">
									<xsl:apply-templates select="rprirs:EndDate" mode="russian_date"/>
								</td>
								<td colspan="2" class="border_vertical"/>
							</tr>
							<tr>
								<td class="delim_3">
									<br/>
								</td>
								<td/>
								<td colspan="2"/>
								<td class="border_vertical" colspan="2"/>
								<td colspan="2" class="border_vertical"/>
							</tr>
							<tr>
								<td/>
								<td align="center" class="bordered">
									<xsl:variable name="xpath_Operation_In">
										<xsl:call-template name="get_xpath">
											<xsl:with-param name="node" select="rprirs:Operation"/>
										</xsl:call-template>
									</xsl:variable>
									<element xml_node="{$xpath_Operation_In}">
										<xsl:choose>
											<xsl:when test="rprirs:Operation='Интродукция' or rprirs:Operation='INTRODUCTION' or rprirs:Operation='TRAVELEXHIBIT' or rprirs:Operation='CERTIFORIGIN' or rprirs:Operation='PRECONVCERTIF'">
												<b>X</b>
											</xsl:when>
										</xsl:choose>
									</element>
								</td>
								<td colspan="2" align="center">ПРОЧЕЕ</td>
								<td colspan="2" class="border_vertical"/>
								<td colspan="2" class="border_vertical"/>
							</tr>
							<tr>
								<td class="delim_3">
									<br/>
								</td>
								<td/>
								<td colspan="2"/>
								<td colspan="2" class="border_vertical"/>
								<td colspan="2" class="border_vertical"/>
							</tr>
							<tr>
								<td colspan="8" style="border-top: 1px solid black;">Импортер <br/>
									<br/>
								</td>
								<td valign="top" rowspan="5" colspan="2" class="bordered">Особые условия<br/>
									<br/>
									<xsl:for-each select="rprirs:SpecialConditions">
										<xsl:apply-templates select="."/>
									</xsl:for-each>
									
									<xsl:if test="rprirs:PermitDestination">
										<br/>
										<br/>
										<xsl:apply-templates select="rprirs:PermitDestination"/>
									</xsl:if>
									
									<xsl:if test="rprirs:InfOrg">
										<br/>
										<br/>
										<xsl:text>ЮЛ/ФЛ</xsl:text>
										<br/>
										<xsl:apply-templates select="rprirs:InfOrg"/>
									</xsl:if>
								</td>
							</tr>
							<tr>
								<td colspan="8" class="border_vertical"/>
							</tr>
							<tr>
								<td colspan="8">
									<xsl:apply-templates select="rprirs:Importer"/>
								</td>
							</tr>
							<tr>
								<td colspan="8" style="border-top: 1px solid black;">Экспортер/Реэкспортер<br/>
									<br/>
								</td>
							</tr>
							<tr>
								<td colspan="8">
									<xsl:apply-templates select="rprirs:Exporter"/>
								</td>
							</tr>
							<tr>
								<td align="center" class="bordered">Русское и латинское названия<br/> животного или растения</td>
								<td align="center" colspan="4" class="bordered">Описание образцов,<br/>включая метки</td>
								<td valign="top" align="center" class="bordered" colspan="2">Приложение N</td>
								<td valign="top" align="center" class="bordered">Цель</td>
								<td valign="top" align="center" class="bordered">Источник</td>
								<td valign="top" align="center" class="bordered">Количество экземпляров или<br/>вес</td>
							</tr>
							<xsl:for-each select="rprirs:Object">
								<tr>
									<td rowspan="5" class="bordered" valign="top">
										<xsl:call-template name="position_letter">
											<xsl:with-param select="rprirs:Numeric" name="num"/>
										</xsl:call-template>
										<br/>
										<xsl:for-each select="rprirs:Name">
											<xsl:apply-templates select="."/>
										</xsl:for-each>
									</td>
									<td colspan="4" rowspan="5" valign="top" class="bordered">
										<xsl:for-each select="rprirs:SampleInfo">
											<xsl:apply-templates select="."/>
										</xsl:for-each>
										<xsl:if test="rprirs:PermitBirth">
											<br/>
											<xsl:text>Дата приобретения: </xsl:text>
											<xsl:apply-templates select="rprirs:PermitBirth" mode="russian_date"/>
										</xsl:if>
									</td>
									<td colspan="2" class="bordered">
										<xsl:apply-templates select="rprirs:AppNumber"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="rprirs:PermitTarget"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="rprirs:PermitSource"/>
									</td>
									<td class="bordered">
										<xsl:apply-templates select="rprirs:Quantity"/>
										<xsl:if test="rprirs:SupplementaryQuantity">
											<xsl:text>/</xsl:text>
											<xsl:apply-templates select="rprirs:SupplementaryQuantity"/>
										</xsl:if>
									</td>
								</tr>
								<tr>
									<td valign="top" colspan="4" class="border_vertical">Страна<br/>происхождения<br/>
									</td>
									<td class="border_vertical">Страна предыдущего<br/>реэкспорта<br/>
									</td>
								</tr>
								<tr>
									<td colspan="4" class="border_vertical">
										<xsl:apply-templates select="rprirs:CountryOrigin"/>
									</td>
									<td class="border_vertical">
										<xsl:apply-templates select="rprirs:PermitReexport"/>
									</td>
								</tr>
								<tr>
									<td colspan="4" class="border_vertical">
										<br/>N разрешения и дата</td>
									<td class="border_vertical">
										<br/>N разрешения и дата</td>
								</tr>
								<tr>
									<td valign="top" colspan="4" style="border-right: 1px solid black;border-bottom: 1px solid black;">
										<!--xsl:apply-templates select="rprirs:OrderNum"/> от <xsl:apply-templates select="rprirs:IssueDate" mode="russian_date"/>-->
									</td>
									<td style="border-right: 1px solid black;border-bottom: 1px solid black;" class="border_vertical"/>
								</tr>
							</xsl:for-each>
							<tr>
								<td colspan="10" style="border-top: 1px solid black;">Настоящее разрешение выдано:<br/>
									<br/>
								</td>
							</tr>
							<tr>
								<td colspan="8">
									<xsl:for-each select="rprirs:AuthorizedPerson">
										<xsl:apply-templates select="."/>
									</xsl:for-each>
								</td>
								<td colspan="2">Подпись и печать</td>
							</tr>
							<tr>
								<td>__________________</td>
								<td colspan="9"/>
							</tr>
							<tr>
								<td class="delim_3">
									<br/>
								</td>
								<td/>
								<td colspan="8"/>
							</tr>
							<tr>
								<td/>
								<td/>
								<td colspan="8">Дата <xsl:apply-templates select="rprirs:DateBegin" mode="russian_date"/>
								</td>
							</tr>
							<tr>
								<td colspan="10" class="bordered">Для живых животных данное разрешение действительно только, если условия транспортировки соответствуют<br/>рекомендациям СИТЕС, а в случае авиаперевозки - правилам ИАТА.</td>
							</tr>
						</tbody>
					</table>
				</div>
			</body>
		</html>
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
	<xsl:template match="rprirs:Importer | rprirs:Exporter|rprirs:InfOrg">
		<xsl:if test="RUScat_ru:OrganizationLanguage">
		Язык заполнения: 
		<xsl:apply-templates select="RUScat_ru:OrganizationLanguage"/>
			<br/>
		</xsl:if>
		<xsl:apply-templates select="RUScat_ru:OrganizationName"/>
		<xsl:if test="RUScat_ru:ShortName">
			<xsl:if test="RUScat_ru:OrganizationName"> (</xsl:if>
			<xsl:apply-templates select="RUScat_ru:ShortName"/>
			<xsl:if test="RUScat_ru:OrganizationName">)</xsl:if>
		</xsl:if>
		<br/>
		<xsl:if test="RUScat_ru:RFOrganizationFeatures or RUScat_ru:RKOrganizationFeatures or RUScat_ru:RBOrganizationFeatures or RUScat_ru:RAOrganizationFeatures or RUScat_ru:KGOrganizationFeatures">
			<xsl:apply-templates select="RUScat_ru:RFOrganizationFeatures"/>
			<xsl:apply-templates select="RUScat_ru:RKOrganizationFeatures"/>
			<xsl:apply-templates select="RUScat_ru:RBOrganizationFeatures"/>
			<xsl:apply-templates select="RUScat_ru:RAOrganizationFeatures"/>
			<xsl:apply-templates select="RUScat_ru:KGOrganizationFeatures"/>
			<br/>
		</xsl:if>
		<xsl:if test="RUScat_ru:OrganizationFullDatas">
			<xsl:for-each select="RUScat_ru:OrganizationFullDatas">
				<xsl:apply-templates select="."/>
			</xsl:for-each>
			<br/>
		</xsl:if>
		<xsl:if test="RUScat_ru:Address">
			<xsl:apply-templates select="RUScat_ru:Address"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCard">
			<xsl:apply-templates select="RUScat_ru:IdentityCard"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:Contact">
			<xsl:apply-templates select="RUScat_ru:Contact"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:ITNKZType -->
	<xsl:template match="cat_ru:ITN">
		<xsl:apply-templates select="cat_ru:CategoryCode"/>
		<xsl:text>-</xsl:text>
		<xsl:apply-templates select="cat_ru:KATOCode"/>
		<xsl:if test="cat_ru:RNN">
			<xsl:text>/</xsl:text>
			<xsl:apply-templates select="cat_ru:RNN"/>
		</xsl:if>
		<!--xsl:if test="cat_ru:ITNReserv">
			<xsl:if test="cat_ru:RNN"><xsl:text>/00000000</xsl:text></xsl:if>
			<xsl:text>/</xsl:text>
			<xsl:apply-templates select="cat_ru:ITNReserv"/>
		</xsl:if-->
	</xsl:template>
	<!-- Шаблон для типа cat_ru:KGOrganizationFeaturesType -->
	<xsl:template match="RUScat_ru:KGOrganizationFeatures">
		<xsl:if test="cat_ru:KGINN">
			<xsl:text>ИНН / ПИН: </xsl:text>
			<xsl:apply-templates select="cat_ru:KGINN"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:KGOKPO">
			<xsl:text>ОКПО: </xsl:text>
			<xsl:apply-templates select="cat_ru:KGOKPO"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RAOrganizationFeaturesType -->
	<xsl:template match="RUScat_ru:RAOrganizationFeatures">
		<xsl:if test="cat_ru:UNN">
			<xsl:text>УНН: </xsl:text>
			<xsl:apply-templates select="cat_ru:UNN"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceNumber">
			<xsl:text>НЗОУ: </xsl:text>
			<xsl:apply-templates select="cat_ru:SocialServiceNumber"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceCertificate">
			<xsl:text>Номер справки об отсутствии НЗОУ: </xsl:text>
			<xsl:apply-templates select="cat_ru:SocialServiceCertificate"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RBOrganizationFeaturesType -->
	<xsl:template match="RUScat_ru:RBOrganizationFeatures">
		<xsl:if test="cat_ru:UNP">
			<xsl:text>УНП: </xsl:text>
			<xsl:apply-templates select="cat_ru:UNP"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:RBIdentificationNumber">
			<xsl:text>Идентификационный номер физ.лица: </xsl:text>
			<xsl:apply-templates select="cat_ru:RBIdentificationNumber"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RFOrganizationFeaturesType -->
	<xsl:template match="RUScat_ru:RFOrganizationFeatures">
		<xsl:if test="cat_ru:OGRN">
			<xsl:text>ОГРН/ОГРНИП: </xsl:text>
			<xsl:apply-templates select="cat_ru:OGRN"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:INN">
			<xsl:text>ИНН: </xsl:text>
			<xsl:apply-templates select="cat_ru:INN"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:KPP">
			<xsl:text>КПП: </xsl:text>
			<xsl:apply-templates select="cat_ru:KPP"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RKOrganizationFeaturesType -->
	<xsl:template match="RUScat_ru:RKOrganizationFeatures">
		<xsl:if test="cat_ru:BIN">
			<xsl:text>БИН: </xsl:text>
			<xsl:apply-templates select="cat_ru:BIN"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:IIN">
			<xsl:text>ИИН: </xsl:text>
			<xsl:apply-templates select="cat_ru:IIN"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:ITN">
			<xsl:text>ИТН: </xsl:text>
			<xsl:apply-templates select="cat_ru:ITN"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="RUScat_ru:Address">
		<span class="header">Адрес:</span>
		<br/>
		<xsl:if test="RUScat_ru:AddressKindCode">
			<xsl:text>Вид адреса - </xsl:text>
			<xsl:apply-templates select="RUScat_ru:AddressKindCode"/>
			<xsl:text>:  </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:PostalCode">
			<xsl:apply-templates select="RUScat_ru:PostalCode"/>, </xsl:if>
		<xsl:if test="RUScat_ru:CountryCode">(<xsl:apply-templates select="RUScat_ru:CountryCode"/>) </xsl:if>
		<xsl:if test="RUScat_ru:CounryName">
			<xsl:apply-templates select="RUScat_ru:CounryName"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:Region">
			<xsl:if test="RUScat_ru:CountryCode or RUScat_ru:CounryName">, </xsl:if>
			<xsl:apply-templates select="RUScat_ru:Region"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:District">
			<xsl:if test="RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region">, </xsl:if>
			<xsl:apply-templates select="RUScat_ru:District"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:Town">
			<xsl:if test="RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region or RUScat_ru:District">, </xsl:if>
			<xsl:apply-templates select="RUScat_ru:Town"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:City">
			<xsl:if test="RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region or RUScat_ru:District or RUScat_ru:Town">, </xsl:if>
			<xsl:apply-templates select="RUScat_ru:City"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:StreetHouse">
			<xsl:if test="RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region or RUScat_ru:District or RUScat_ru:Town or RUScat_ru:City">, </xsl:if>
			<xsl:apply-templates select="RUScat_ru:StreetHouse"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:House">
			<xsl:if test="RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region or RUScat_ru:District or RUScat_ru:Town or RUScat_ru:City or RUScat_ru:StreetHouse">, </xsl:if>
			<xsl:apply-templates select="RUScat_ru:House"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:Room">
			<xsl:if test="RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region or RUScat_ru:District or RUScat_ru:Town or RUScat_ru:City or RUScat_ru:StreetHouse or RUScat_ru:House">, </xsl:if>
			<xsl:apply-templates select="RUScat_ru:Room"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:PostOfficeBoxId">
			<xsl:if test="RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region or RUScat_ru:District or RUScat_ru:Town or RUScat_ru:City or RUScat_ru:StreetHouse or RUScat_ru:House or RUScat_ru:Room or RUScat_ru:AddressText">, </xsl:if>
			<xsl:text>номер а/я: </xsl:text>
			<xsl:apply-templates select="RUScat_ru:PostOfficeBoxId"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:AddressText">
			<xsl:if test="RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region or RUScat_ru:District or RUScat_ru:Town or RUScat_ru:City or RUScat_ru:StreetHouse or RUScat_ru:House or RUScat_ru:Room">, </xsl:if>
			<xsl:apply-templates select="RUScat_ru:AddressText"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:OKTMO or RUScat_ru:OKATO or RUScat_ru:TerritoryCode">
			<xsl:text> (</xsl:text>
			<xsl:if test="RUScat_ru:OKTMO">ОКТМО: <xsl:apply-templates select="RUScat_ru:OKTMO"/>
			</xsl:if>
			<xsl:if test="RUScat_ru:OKATO"> ОКАТО: <xsl:apply-templates select="RUScat_ru:OKATO"/>
			</xsl:if>
			<xsl:if test="RUScat_ru:TerritoryCode"> Код единицы административно-территориального деления: <xsl:apply-templates select="RUScat_ru:TerritoryCode"/>
			</xsl:if>
			<xsl:if test="RUScat_ru:KLADR"> Код КЛАДР: <xsl:apply-templates select="RUScat_ru:KLADR"/>
			</xsl:if>
			<xsl:text>)</xsl:text>
		</xsl:if>
		<br/>
	</xsl:template>
	<xsl:template match="RUScat_ru:IdentityCard">
		<span class="header">Документ, удостоверяющий личность:</span>
		<br/>
		<xsl:if test="RUScat_ru:IdentityCardCode or RUScat_ru:FullIdentityCardName">
			(<xsl:apply-templates select="RUScat_ru:IdentityCardCode"/>
			<xsl:if test="RUScat_ru:FullIdentityCardName">&#160;<xsl:apply-templates select="RUScat_ru:FullIdentityCardName"/>
			</xsl:if>)
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardName">
			<xsl:text> </xsl:text>
			<xsl:apply-templates select="RUScat_ru:IdentityCardName"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardSeries">
			<xsl:text>серия </xsl:text>
			<xsl:apply-templates select="RUScat_ru:IdentityCardSeries"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardNumber">
			<xsl:text>№ </xsl:text>
			<xsl:apply-templates select="RUScat_ru:IdentityCardNumber"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardDate or RUScat_ru:OrganizationName or RUScat_ru:IssuerCode">выдан </xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardDate">
			<xsl:apply-templates select="RUScat_ru:IdentityCardDate" mode="russian_date"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:OrganizationName or RUScat_ru:IssuerCode">
			&#160;<xsl:apply-templates select="RUScat_ru:OrganizationName"/>
			<xsl:if test="RUScat_ru:IssuerCode"> код подразделения: <xsl:apply-templates select="RUScat_ru:IssuerCode"/>
			</xsl:if>
		</xsl:if>
		<xsl:if test="RUScat_ru:AuthorityId">&#160;ID органа гос.власти: <xsl:apply-templates select="RUScat_ru:AuthorityId"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:CountryCode">&#160;код страны: <xsl:apply-templates select="RUScat_ru:CountryCode"/>
		</xsl:if>
		<br/>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:ContactType -->
	<xsl:template match="RUScat_ru:Contact">
		<span class="header">Контактные данные:</span>
		<br/>
		<xsl:if test="cat_ru:Phone or cat_ru:Telex">
			<span>тел. / телекс: 
			<xsl:for-each select="cat_ru:Phone">
					<xsl:apply-templates select="."/>
					<xsl:if test="position()!=last()">, </xsl:if>
				</xsl:for-each>
				<xsl:if test="cat_ru:Telex"> / <xsl:apply-templates select="cat_ru:Telex"/>
				</xsl:if>
			</span>
		</xsl:if>
		<xsl:if test="cat_ru:Fax">
			<span> факс: <xsl:apply-templates select="cat_ru:Fax"/>
			</span>
		</xsl:if>
		<xsl:if test="cat_ru:E_mail">
			<span> эл.почта: 
				<xsl:for-each select="cat_ru:E_mail">
					<xsl:apply-templates select="."/>
					<xsl:if test="position()!=last()">, </xsl:if>
				</xsl:for-each>
			</span>
		</xsl:if>
	</xsl:template>
	<xsl:template match="rprirs:Object">
		<tr>
			<xsl:if test="../rprirs:Object/rprirs:Numeric">
				<td>
					<xsl:apply-templates select="rprirs:Numeric"/>
				</td>
			</xsl:if>
			<xsl:if test="../rprirs:Object/rprirs:OrderNum">
				<td>
					<xsl:apply-templates select="rprirs:OrderNum"/>
				</td>
			</xsl:if>
			<xsl:if test="../rprirs:Object/rprirs:Name">
				<td>
					<xsl:apply-templates select="rprirs:Name"/>
				</td>
			</xsl:if>
			<xsl:if test="../rprirs:Object/rprirs:SampleInfo">
				<td>
					<xsl:apply-templates select="rprirs:SampleInfo"/>
				</td>
			</xsl:if>
			<xsl:if test="../rprirs:Object/rprirs:AppNumber">
				<td>
					<xsl:apply-templates select="rprirs:AppNumber"/>
				</td>
			</xsl:if>
			<xsl:if test="../rprirs:Object/rprirs:CountryOrigin">
				<td>
					<xsl:apply-templates select="rprirs:CountryOrigin"/>
				</td>
			</xsl:if>
			<xsl:if test="../rprirs:Object/rprirs:IssueDate">
				<td>
					<xsl:apply-templates select="rprirs:IssueDate" mode="russian_date"/>
				</td>
			</xsl:if>
			<xsl:if test="../rprirs:Object/rprirs:Quantity">
				<td>
					<xsl:apply-templates select="rprirs:Quantity"/>
				</td>
			</xsl:if>
		</tr>
	</xsl:template>
	<xsl:template match="rprirs:Quantity|rprirs:SupplementaryQuantity">
		<xsl:apply-templates select="cat_ru:GoodsQuantity"/>&#160;
      <xsl:apply-templates select="cat_ru:MeasureUnitQualifierName"/>
		<xsl:if test="cat_ru:MeasureUnitQualifierCode">
		(код <xsl:apply-templates select="cat_ru:MeasureUnitQualifierCode"/>)
	</xsl:if>
	</xsl:template>
	<xsl:template name="position_letter">
		<xsl:param name="num"/>

		<xsl:variable name="xpath_pos">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="rprirs:Numeric"/>
			</xsl:call-template>
		</xsl:variable>
		<xsl:variable name="pos" select="rprirs:Numeric"/>
		<xsl:variable name="pos_letter">
			<xsl:choose>
				<xsl:when test="$pos=1">A</xsl:when>
				<xsl:when test="$pos=2">B</xsl:when>
				<xsl:when test="$pos=3">C</xsl:when>
				<xsl:when test="$pos=4">D</xsl:when>
				<xsl:when test="$pos=5">E</xsl:when>
				<xsl:when test="$pos=6">F</xsl:when>
				<xsl:when test="$pos=7">G</xsl:when>
				<xsl:when test="$pos=8">H</xsl:when>
				<xsl:when test="$pos=9">I</xsl:when>
				<xsl:when test="$pos=10">J</xsl:when>
				<xsl:when test="$pos=11">K</xsl:when>
				<xsl:when test="$pos=12">L</xsl:when>
				<xsl:when test="$pos=13">M</xsl:when>
				<xsl:when test="$pos=14">N</xsl:when>
				<xsl:when test="$pos=15">O</xsl:when>
				<xsl:when test="$pos=16">P</xsl:when>
				<xsl:when test="$pos=17">Q</xsl:when>
				<xsl:when test="$pos=18">R</xsl:when>
				<xsl:when test="$pos=19">S</xsl:when>
				<xsl:when test="$pos=20">T</xsl:when>
				<xsl:when test="$pos=21">U</xsl:when>
				<xsl:when test="$pos=22">V</xsl:when>
				<xsl:when test="$pos=23">W</xsl:when>
				<xsl:when test="$pos=24">X</xsl:when>
				<xsl:when test="$pos=25">Y</xsl:when>
				<xsl:when test="$pos=26">Z</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="rprirs:Numeric"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<element xml_node="{$xpath_pos}">
			<xsl:value-of select="$pos_letter"/>
		</element>
	</xsl:template>
</xsl:stylesheet>
