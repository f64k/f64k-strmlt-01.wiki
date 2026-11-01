<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:shfrmn="urn:customs.ru:Information:SQDocuments:FSBShifrMeans:5.24.0" xmlns:sq_cat="urn:customs.ru:Information:SQDocuments:SQCommonAgregateTypesCust:5.24.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0">
	<xsl:template match="//*[local-name()='FSBShifrMeans']//*" priority="-1">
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
	<xsl:template name="date_time">
		<xsl:param name="dateTimeIn"/>
		<xsl:call-template name="russian_date">
			<xsl:with-param name="dateIn" select="substring($dateTimeIn,1,10)"/>
		</xsl:call-template>
		<xsl:text> </xsl:text>
		<xsl:value-of select="substring($dateTimeIn,12,5)"/>
	</xsl:template>
	<xsl:template match="*" mode="date_time">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="date_time">
				<xsl:with-param name="dateTimeIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="shfrmn:FSBShifrMeans">
		<html>
			<head>
				<meta content="text/html; charset=UTF-8" http-equiv="Content-Type"/>
				<title>
					<xsl:choose>
						<xsl:when test="shfrmn:DocSign = '0'">
						Заключение (разрешительный документ) на
						<xsl:apply-templates select="shfrmn:Sign"/>
						специальных технических средств, предназначенных для негласного получения информации
					</xsl:when>
						<xsl:otherwise>
						Заключение (разрешительный документ) на 
						<xsl:apply-templates select="shfrmn:Sign"/>
						шифровальных (криптографических) средств
					</xsl:otherwise>
					</xsl:choose>
				</title>
				<style>
					body {
					background: #cccccc;
					}

					div.page {
					width: 210mm;
					max-width: 210mm;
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

					.inlinetable
					{
					border: 0;
					empty-cells: show;
					border-collapse: collapse;
					margin-top: 1px;
					display:-moz-inline-stack;/*Firefox 2*/
					display:inline-table; /*Хорошие браузеры*/
					_overflow:hidden;/*IE6, IE7*/
					*zoom:1;/*включаем hasLayout для IE6, IE7*/
					*display:inline;/*при hasLayout true display:inline в IE6, IE7 ведёт себя как display:inline-block*/	
					text-indent: 0;
					vertical-align: top;
					align: center;
					text-align: center;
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
			.delim_3 {
				height: 3pt;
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
					.descr{
						font-size: 8pt;
						text-align: center;
					}
					.indent{
						text-indent: 1.5em;
					}
			</style>
			</head>
			<body>
				<div class="page">
					<table class="w190">
						<tbody>
							<tr>
								<td align="right" class="graphMain">
									<u>
										<b>
											<xsl:choose>
												<xsl:when test="shfrmn:IsCanceled and (shfrmn:IsCanceled='1' or shfrmn:IsCanceled='t' or shfrmn:IsCanceled='true' or shfrmn:IsCanceled='TRUE')">
													
													<xsl:text> Статус документа: не действует</xsl:text>
												</xsl:when>
												<xsl:when test="shfrmn:IsCanceled and (shfrmn:IsCanceled='0' or shfrmn:IsCanceled='f' or shfrmn:IsCanceled='false' or shfrmn:IsCanceled='FALSE')">
													
													<xsl:text>Статус документа: действует</xsl:text>
												</xsl:when>
											</xsl:choose>
										</b>
									</u>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<br/>
					<table class="w190">
						<tbody>
							<tr>
								<td align="center" class="graphMain">
									<font size="4">
										<b>ЗАКЛЮЧЕНИЕ<br/>(разрешительный документ)</b>
									</font>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
									<br/>
								</td>
							</tr>
							<tr>
								<td align="right">
								№ <xsl:apply-templates select="shfrmn:ConclusionDescription/cat_ru:PrDocumentNumber"/>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
								</td>
							</tr>
							<tr>
								<td align="center" class="value">Центр по лицензированию, сертификации и защите государственной тайны ФСБ России</td>
							</tr>
							<tr>
								<td class="descr">(Наименование органа государственной власти государства - члена Таможенного союза, выдавшего заключение)</td>
							</tr>
							<tr>
								<td class="delim_3">
									<br/>
								</td>
							</tr>
							<tr>
								<td>Выдано </td>
							</tr>
							<tr>
								<td align="center" class="value">
									<xsl:apply-templates select="shfrmn:Name"/>
								</td>
							</tr>
							<tr>
								<td class="descr">(Название организации, юридичекий адрес, страна, /для физических лиц Ф.И.О.)</td>
							</tr>
							<tr>
								<td class="delim_3">
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<table width="100%">
										<tbody>
											<tr>
												<td width="25%">
													<xsl:text>Вид перемещения </xsl:text>
												</td>
												<td class="value" align="center" width="75%">
													<xsl:apply-templates select="shfrmn:Sign"/>
												</td>
											</tr>
											<tr>
												<td/>
												<td class="descr" align="center">(Вид перемещения)</td>
											</tr>
										</tbody>
									</table>
								</td>
							</tr>
							<tr>
								<td class="delim_3">
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<table width="100%">
										<tbody>
											<tr>
												<td width="25%" style="border-bottom: 1px solid black; border-right: 1px solid black;" align="center">
													<xsl:text>2.19</xsl:text>
												</td>
												<td/>
												<td width="25%" style="border-bottom: 1px solid black; border-left: 1px solid black;" align="center"/>
											</tr>
											<tr>
												<td class="descr">(Раздел единого перечня товаров)</td>
												<td/>
												<td class="descr">(Код ТН ВЭД ЕАЭС*)</td>
											</tr>
										</tbody>
									</table>
								</td>
							</tr>
							<tr>
								<td class="delim_3">
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<table width="100%">
										<tbody>
											<tr align="center" valign="top">
												<td style="width:70%" class="bordered">Наименование товара</td>
												<td style="width:15%" class="bordered">Количество</td>
												<td style="width:15%" class="bordered">Единица измерения</td>
											</tr>
											<xsl:variable name="cnt_row">
												<xsl:choose>
													<xsl:when test="shfrmn:AddQuantity">2</xsl:when>
													<xsl:otherwise>1</xsl:otherwise>
												</xsl:choose>
											</xsl:variable>
											<tr align="left" valign="top">
												<td rowspan="{$cnt_row}" style="width:70%" class="bordered">
													<xsl:apply-templates select="shfrmn:Info"/>
												</td>
												<td class="bordered" align="center">
													<xsl:apply-templates select="shfrmn:Quantity/cat_ru:GoodsQuantity"/>
												</td>
												<td class="bordered" align="center">
													<xsl:apply-templates select="shfrmn:Quantity/cat_ru:MeasureUnitQualifierName"/>
													<xsl:if test="shfrmn:Quantity/cat_ru:MeasureUnitQualifierCode">
														<xsl:text> (</xsl:text>
														<xsl:apply-templates select="shfrmn:Quantity/cat_ru:MeasureUnitQualifierCode"/>
														<xsl:text>)</xsl:text>
													</xsl:if>
												</td>
											</tr>
											<xsl:if test="shfrmn:AddQuantity">
												<tr align="left" valign="top">
													<td class="bordered" align="center">
														<xsl:apply-templates select="shfrmn:AddQuantity/cat_ru:GoodsQuantity"/>
													</td>
													<td class="bordered" align="center">
														<xsl:apply-templates select="shfrmn:AddQuantity/cat_ru:MeasureUnitQualifierName"/>
														<xsl:if test="shfrmn:AddQuantity/cat_ru:MeasureUnitQualifierCode">
															<xsl:text> (</xsl:text>
															<xsl:apply-templates select="shfrmn:AddQuantity/cat_ru:MeasureUnitQualifierCode"/>
															<xsl:text>)</xsl:text>
														</xsl:if>
													</td>
												</tr>
											</xsl:if>
										</tbody>
									</table>
								</td>
							</tr>
							<tr>
								<td class="delim_3">
									<br/>
								</td>
							</tr>
							<tr>
								<td class="delim_3">
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<xsl:text>Получатель/отправитель *: </xsl:text>
								</td>
							</tr>
							<tr>
								<td align="center" class="value"/>
							</tr>
							<tr>
								<td class="descr">(Название, юридический адрес, страна)</td>
							</tr>
							<tr>
								<td class="delim_3">
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<table>
										<tbody>
											<tr valign="top">
												<td width="40%">Страна назначения/отправления *: </td>
												<td width="60%" class="value" align="center">
													<xsl:apply-templates select="shfrmn:CountryDestination"/>
													<xsl:if test="shfrmn:CountryDestination and shfrmn:CountryOrigin">
														<xsl:text> / </xsl:text>
													</xsl:if>
													<xsl:apply-templates select="shfrmn:CountryOrigin"/>
												</td>
											</tr>
										</tbody>
									</table>
								</td>
							</tr>
							<tr>
								<td class="delim_3">
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<table width="100%">
										<tbody>
											<tr valign="top">
												<td width="25%">Цель ввоза (вывоза): </td>
												<td width="75%" class="value">
							</td>
											</tr>
										</tbody>
									</table>
								</td>
							</tr>
							<tr>
								<td class="delim_3">
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<table>
										<tbody>
											<tr valign="top">
												<td width="35%">Срок временного ввоза (вывоза): </td>
												<td width="65%" class="value" align="center">
							</td>
											</tr>
										</tbody>
									</table>
								</td>
							</tr>
							<tr>
								<td class="delim_3">
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<table>
										<tbody>
											<tr valign="top">
												<td width="15%">Основание: </td>
												<td width="85%" class="value">
													<!--xsl:for-each select="shfrmn:ContractDescription">
									<xsl:apply-templates mode="doc" select="."/>
									<xsl:if test="position()!=last()">; </xsl:if>
								</xsl:for-each-->
												</td>
											</tr>
										</tbody>
									</table>
								</td>
							</tr>
							<tr>
								<td class="delim_3">
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<table>
										<tbody>
											<tr valign="top">
												<td width="35%">Дополнительная информация: </td>
												<td width="65%" class="value">
							</td>
											</tr>
										</tbody>
									</table>
								</td>
							</tr>
							<tr>
								<td class="delim_3">
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<table>
										<tbody>
											<tr valign="top">
												<td width="25%">
													<xsl:text>Страна транзита *: </xsl:text>
												</td>
												<td width="75%" class="value"/>
											</tr>
											<tr>
												<td/>
												<td width="75%" class="descr">(Транзит по территории)</td>
											</tr>
										</tbody>
									</table>
								</td>
							</tr>
							<tr>
								<td class="delim_3">
									<br/>
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<table>
										<tbody>
											<tr>
												<td/>
												<td width="44%" align="right">
													<xsl:text>Подпись</xsl:text>
												</td>
												<td width="2%"/>
												<td width="19%" style="border-bottom:1px solid black;"/>
												<td width="15%" align="right">
													<xsl:text>Дата</xsl:text>
												</td>
												<td width="2%"/>
												<td width="18%" style="border-bottom:1px solid black;" align="center">
													<xsl:apply-templates mode="russian_date" select="shfrmn:ConclusionDescription/cat_ru:PrDocumentDate"/>
												</td>
											</tr>
										</tbody>
									</table>
								</td>
							</tr>
							<tr>
								<td class="delim_3">
									<br/>
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<table>
										<tbody>
											<tr>
												<td width="35%">Заключение действительно по </td>
												<td width="30%" style="border-bottom:1px solid black;" align="center">
													<xsl:apply-templates mode="russian_date" select="shfrmn:ConclusionDescription/sq_cat:DateTo"/>
												</td>
												<td/>
											</tr>
										</tbody>
									</table>
								</td>
							</tr>
							<tr>
								<td class="delim_3">
									<br/>
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<table>
										<tbody>
											<tr>
												<td width="70%"/>
												<td style="border-bottom: 1px solid black;">
													<xsl:for-each select="shfrmn:AuthorizedPerson">
														<xsl:value-of select="."/>
														<xsl:if test="position()!=last()">
															<xsl:text> </xsl:text>
														</xsl:if>
													</xsl:for-each>
												</td>
											</tr>
											<tr>
												<td/>
												<td class="descr">(Ф.И.О.)</td>
											</tr>
											<tr>
												<td align="center">МП</td>
												<td style="border-bottom: 1px solid black;"/>
											</tr>
											<tr>
												<td/>
												<td class="descr">(должность)</td>
											</tr>
										</tbody>
									</table>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<br/>
					<div class="descr" style="text-align:left;">* - строки заполняются с учетом требований к категориям товаров</div>
					<br/>
					<!--div class="descr" style="text-align:left;">
					<xsl:if test="shfrmn:DocSign=0">заключение на ввоз, вывоз и транзит специальных технических средств, предназначенных для негласного получения информации</xsl:if>
					<xsl:if test="shfrmn:DocSign=1">заключение на ввоз, вывоз и транзит шифровальных (криптографических) средств</xsl:if>
				</div-->
				</div>
			</body>
		</html>
	</xsl:template>
	<xsl:template match="shfrmn:ContractDescription">
		<span>
			<xsl:apply-templates select="cat_ru:PrDocumentName"/>
			<xsl:if test="cat_ru:PrDocumentDate">
				<xsl:text> от </xsl:text>
				<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentNumber">
				<xsl:text> № </xsl:text>
				<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
			</xsl:if>
			<br/>
		</span>
		<br/>
		<xsl:if test="sq_cat:DateTo">
			<span>Действителен до </span>
			<xsl:apply-templates mode="date_time" select="sq_cat:DateTo"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="shfrmn:ManufacturerName">
		<!--xsl:if test="RUScat_ru:OrganizationLanguage">
		Язык заполнения: 
		<xsl:value-of select="RUScat_ru:OrganizationLanguage"/>
         <br/>
      </xsl:if-->
		<xsl:apply-templates select="RUScat_ru:OrganizationName"/>
		<xsl:if test="RUScat_ru:ShortName">
			<xsl:if test="RUScat_ru:OrganizationName">
				<xsl:text> (</xsl:text>
			</xsl:if>
			<xsl:apply-templates select="RUScat_ru:ShortName"/>
			<xsl:if test="RUScat_ru:OrganizationName">
				<xsl:text>)</xsl:text>
			</xsl:if>
		</xsl:if>
		<xsl:if test="RUScat_ru:OrganizationName or RUScat_ru:ShortName">
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:RFOrganizationFeatures or RUScat_ru:RKOrganizationFeatures or RUScat_ru:RBOrganizationFeatures or RUScat_ru:RAOrganizationFeatures or RUScat_ru:KGOrganizationFeatures">
			<xsl:apply-templates select="RUScat_ru:RFOrganizationFeatures"/>
			<xsl:apply-templates select="RUScat_ru:RKOrganizationFeatures"/>
			<xsl:apply-templates select="RUScat_ru:RBOrganizationFeatures"/>
			<xsl:apply-templates select="RUScat_ru:RAOrganizationFeatures"/>
			<xsl:apply-templates select="RUScat_ru:KGOrganizationFeatures"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:OrganizationFullDatas">
			<xsl:for-each select="RUScat_ru:OrganizationFullDatas">
				<xsl:value-of select="."/>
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
	<xsl:template match="shfrmn:Name">
		<xsl:apply-templates select="shfrmn:OrganizationName"/>
		<xsl:if test="shfrmn:INN">
			<xsl:text>; ИНН - </xsl:text>
			<xsl:apply-templates select="shfrmn:INN"/>
		</xsl:if>
		<xsl:if test="shfrmn:AddressText">
			<xsl:text>; адрес: </xsl:text>
			<xsl:apply-templates select="shfrmn:AddressText"/>
		</xsl:if>
		<xsl:if test="shfrmn:OrganizationFullDatas">
			<xsl:text>; </xsl:text>
			<xsl:apply-templates select="shfrmn:OrganizationFullDatas"/>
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
			<xsl:value-of select="cat_ru:ITNReserv"/>
		</xsl:if-->
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:KGOrganizationFeaturesType -->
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
	<!-- Шаблон для типа RUScat_ru:RAOrganizationFeaturesType -->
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
	<!-- Шаблон для типа RUScat_ru:RBOrganizationFeaturesType -->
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
	<!-- Шаблон для типа RUScat_ru:RFOrganizationFeaturesType -->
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
	<!-- Шаблон для типа RUScat_ru:RKOrganizationFeaturesType -->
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
		<span class="header"> Адрес:</span>
		<xsl:text> </xsl:text>
		<xsl:if test="RUScat_ru:AddressKindCode">
			<xsl:text>Вид адреса - </xsl:text>
			<xsl:apply-templates select="RUScat_ru:AddressKindCode"/>
			<xsl:text>:  </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:CounryName">
			<xsl:apply-templates select="RUScat_ru:CounryName"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:CountryCode"> (<xsl:apply-templates select="RUScat_ru:CountryCode"/>)</xsl:if>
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
		<xsl:if test="RUScat_ru:AddressText">
			<xsl:if test="RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region or RUScat_ru:District or RUScat_ru:Town or RUScat_ru:City or RUScat_ru:StreetHouse or RUScat_ru:House or RUScat_ru:Room">, </xsl:if>
			<xsl:apply-templates select="RUScat_ru:AddressText"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:PostOfficeBoxId">
			<xsl:if test="RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region or RUScat_ru:District or RUScat_ru:Town or RUScat_ru:City or RUScat_ru:StreetHouse or RUScat_ru:House or RUScat_ru:Room or RUScat_ru:AddressText">, </xsl:if>
			<xsl:text> номер а/я: </xsl:text>
			<xsl:apply-templates select="RUScat_ru:PostOfficeBoxId"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:PostalCode">
			<xsl:text> Почтовый индекс: </xsl:text>
			<xsl:apply-templates select="RUScat_ru:PostalCode"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:OKTMO or RUScat_ru:OKATO or RUScat_ru:TerritoryCode">
			<xsl:if test="RUScat_ru:OKTMO">
				<xsl:text> ОКТМО: </xsl:text>
				<xsl:apply-templates select="RUScat_ru:OKTMO"/>
			</xsl:if>
			<xsl:if test="RUScat_ru:OKATO">
				<xsl:text> ОКАТО: </xsl:text>
				<xsl:apply-templates select="RUScat_ru:OKATO"/>
			</xsl:if>
			<xsl:if test="RUScat_ru:TerritoryCode">
				<xsl:text> Код единицы административно-территориального деления: </xsl:text>
				<xsl:apply-templates select="RUScat_ru:TerritoryCode"/>
			</xsl:if>
			<xsl:if test="RUScat_ru:KLADR">
				<xsl:text> Код КЛАДР: </xsl:text>
				<xsl:apply-templates select="RUScat_ru:KLADR"/>
			</xsl:if>
		</xsl:if>
		<br/>
	</xsl:template>
	<xsl:template match="RUScat_ru:IdentityCard">
		<span class="header"> Документ, удостоверяющий личность: </span>
		<xsl:if test="RUScat_ru:IdentityCardCode or RUScat_ru:IdentityCardName or RUScat_ru:FullIdentityCardName">
			<xsl:if test="RUScat_ru:IdentityCardCode or RUScat_ru:FullIdentityCardName">
				(<xsl:apply-templates select="RUScat_ru:IdentityCardCode"/>
				<xsl:if test="RUScat_ru:FullIdentityCardName">&#160;<xsl:apply-templates select="RUScat_ru:FullIdentityCardName"/>
				</xsl:if>)
			</xsl:if>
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
			<xsl:apply-templates mode="russian_date" select="RUScat_ru:IdentityCardDate"/>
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
	<xsl:template match="RUScat_ru:Contact">
		<span class="header"> Контактные данные:</span>
		<xsl:text> </xsl:text>
		<xsl:if test="cat_ru:Phone or cat_ru:Telex">
			<span>Телефон / телекс: 
			<xsl:for-each select="cat_ru:Phone">
					<xsl:apply-templates select="."/>
					<xsl:if test="position()!=last()">, </xsl:if>
				</xsl:for-each>
				<xsl:if test="cat_ru:Telex"> / <xsl:apply-templates select="cat_ru:Telex"/>
				</xsl:if>
			</span>
			<xsl:if test="cat_ru:Fax or cat_ru:E_mail">
				<xsl:text>, </xsl:text>
			</xsl:if>
		</xsl:if>
		<xsl:if test="cat_ru:Fax">
			<span>Факс: 
				<xsl:apply-templates select="cat_ru:Fax"/>
			</span>
			<xsl:if test="cat_ru:E_mail">
				<xsl:text>, </xsl:text>
			</xsl:if>
		</xsl:if>
		<xsl:if test="cat_ru:E_mail">
			<span>Эл.почта: 
				<xsl:for-each select="cat_ru:E_mail">
					<xsl:value-of select="."/>
					<xsl:if test="position()!=last()">, </xsl:if>
				</xsl:for-each>
			</span>
		</xsl:if>
	</xsl:template>
	<xsl:template mode="doc" match="*">
		<xsl:apply-templates select="cat_ru:PrDocumentName"/>
		<xsl:if test="cat_ru:PrDocumentDate">
			<xsl:text> от&#160;</xsl:text>
			<xsl:apply-templates mode="russian_date" select="cat_ru:PrDocumentDate"/>
			<xsl:text>&#160;г.</xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:PrDocumentNumber">
			<xsl:text> №&#160;</xsl:text>
			<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
		</xsl:if>
	</xsl:template>
	<!--xsl:template match="shfrmn:Quantity | shfrmn:AddQuantity | shfrmn:Lefttover">
      <xsl:value-of select="cat_ru:GoodsQuantity"/>&#160;
      <xsl:value-of select="cat_ru:MeasureUnitQualifierName"/>
      <xsl:if test="cat_ru:MeasureUnitQualifierCode"> (код <xsl:value-of select="cat_ru:MeasureUnitQualifierCode"/>)</xsl:if>
   </xsl:template-->
	<xsl:template match="*" mode="inlinetable">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="inlinetable">
				<xsl:with-param name="data" select="."/>
				<xsl:with-param name="description" select="."/>
				<xsl:with-param name="width" select="."/>
				<xsl:with-param name="data_align" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template name="inlinetable">
		<xsl:param name="data"/>
		<xsl:param name="description"/>
		<xsl:param name="width"/>
		<xsl:param name="data_align"/>
		<table class="inlinetable" style="width: {$width};">
			<tbody>
				<tr align="{$data_align}">
					<td class="value">
						<xsl:value-of select="$data"/>
						<br/>
					</td>
				</tr>
				<tr align="center">
					<td class="descr">
						<xsl:value-of select="$description"/>
					</td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
</xsl:stylesheet>
