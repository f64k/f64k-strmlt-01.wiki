<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:pro="urn:customs.ru:Information:CustomsDocuments:PrevOperations:5.28.0" xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.27.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:RUDECLcat="urn:customs.ru:RUDeclCommonAggregateTypesCust:5.27.0" xmlns:catpi_ru="urn:customs.ru:Information:PriorInformation:PriorCommonAggregateTypes:5.28.0" xmlns:rrsk="urn:customs.ru:Information:CustomsDocuments:RevealedRisks:5.27.0">
	
	<xsl:param name="Links"/>
	<!-- Шаблон для типа PrevOperationsType -->
	<xsl:template match="pro:PrevOperations">
		<xsl:param name="w" select="190"/>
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
                  span {
						 cursor:pointer;
						 color:blue;
						 text-decoration:underline;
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
										<b>Результат поиска информации о предшествующих таможенных операциях и применении ММР</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата и время формирования ответа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="pro:AnsDateTime" mode="russian_date_time"/>
							</td>
						</tr>
					</table>
					
					<xsl:if test="$Links">
						<div class="title marg-top">Краткие сведения о применении и результатах применения ММР</div>
						<table>
							<tbody>
								<tr align="center" valign="top">
									<td class="bordered" width="10%">Технологическая операция</td>
									<td class="bordered" width="10%">Код ММР</td>
									<td class="bordered" width="10%">Код результата применения ММР</td>
									<td class="bordered" width="35%">Номер АТД(О)</td>
									<td class="bordered" width="35%">Номер контейнера</td>
								</tr>
								<xsl:for-each select="pro:PPInfo/pro:AttachedDocument">
									<!--tr align="center" valign="top"-->
										<xsl:variable name="link" select="pro:Link"/>
										<xsl:variable name="linksData" select="$Links/link[@value = $link][1]"/>
										<xsl:choose>
											<xsl:when test="count($linksData) = 0">
												<tr align="center" valign="top">
													<td class="bordered">Прибытие</td>
													<td class="bordered"></td>
													<td class="bordered"></td>
													<td class="bordered"></td>
													<td class="bordered">
														<xsl:for-each select="../pro:ContainerIdentificator">
															<xsl:if test="position() != 1"><br/></xsl:if>
															<xsl:apply-templates select="."/>
														</xsl:for-each>
													</td>
												</tr>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="risks" select="$linksData/*[local-name() = 'RevealedRisks']"/>
												<xsl:variable name="prevOperationsConsigment">
													<xsl:for-each select="../pro:Consigment">
														<xsl:if test="position() !=1"><xsl:text> </xsl:text></xsl:if>
														<xsl:value-of select="."/>
													</xsl:for-each>
												</xsl:variable>
												<xsl:variable name="riskAction" select="$risks/rrsk:RevealledRisks[contains($prevOperationsConsigment, rrsk:Consigment)]/rrsk:RiskAction[(rrsk:PersonActionIndicator = 1 or rrsk:PersonActionIndicator = 2) and contains('104 105 106 109 633', rrsk:ActionCode)]"/>
												<xsl:comment><xsl:value-of select="count($riskAction)"/></xsl:comment>
												<xsl:variable name="rowCount">
													<xsl:choose>
														<xsl:when test="count($riskAction) = 0">1</xsl:when>
														<xsl:otherwise><xsl:value-of select="count($riskAction)"/></xsl:otherwise>
													</xsl:choose>
												</xsl:variable>
												<xsl:if test="count($riskAction) &gt; 0">
													<tr align="center" valign="top">
														<td class="bordered" rowspan="{$rowCount}">Прибытие</td>
														<xsl:apply-templates select="$riskAction[1]"/>
													</tr>
													<xsl:for-each select="$riskAction[position() &gt; 1]">
														<xsl:comment>after the first</xsl:comment>
														<tr align="center" valign="top">
															<xsl:apply-templates select="."/>
														</tr>
													</xsl:for-each>
												</xsl:if>
											</xsl:otherwise>
										</xsl:choose>
									<!--/tr-->
								</xsl:for-each>
								<xsl:for-each select="pro:TransitInfo/pro:AttachedDocument">
									<xsl:variable name="link" select="pro:Link"/>
									<xsl:variable name="linksData" select="$Links/link[@value = $link][1]"/>
									<xsl:variable name="risks" select="$linksData/*[local-name() = 'RevealedRisks']"/>
									<xsl:variable name="riskAction" select="$risks/*[local-name() = 'RevealledRisks']/*[local-name() = 'RiskAction'][(*[local-name() = 'PersonActionIndicator'] = 1 or *[local-name() = 'PersonActionIndicator'] = 2) and contains('104 105 106 109 633', *[local-name() = 'ActionCode'])]"/>
									<xsl:comment><xsl:value-of select="count($riskAction)"/></xsl:comment>
									<xsl:variable name="rowCount">
										<xsl:choose>
											<xsl:when test="count($riskAction) = 0">1</xsl:when>
											<xsl:otherwise><xsl:value-of select="count($riskAction)"/></xsl:otherwise>
										</xsl:choose>
									</xsl:variable>
									<xsl:if test="count($riskAction) &gt; 0">
										<tr align="center" valign="top">
											<td class="bordered" rowspan="{$rowCount}">Транзит</td>
											<xsl:apply-templates select="$riskAction[1]"/>
										</tr>
										<xsl:for-each select="$riskAction[position() &gt; 1]">
											<xsl:comment>after the first</xsl:comment>
											<tr align="center" valign="top">
												<xsl:apply-templates select="."/>
											</tr>
										</xsl:for-each>
									</xsl:if>
								</xsl:for-each>
							</tbody>
						</table>
						<br/>
					</xsl:if>
					<xsl:if test="pro:PIInfo">
						<div class="title marg-top" style="background-color:#aaa;">Сведения о предварительном информировании</div>
						<xsl:apply-templates select="pro:PIInfo">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
					<xsl:if test="pro:PPInfo">
						<div class="title marg-top" style="background-color:#aaa;">Сведения о прибытии</div>
						<xsl:apply-templates select="pro:PPInfo">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
					<xsl:if test="pro:TransitInfo">
						<div class="title marg-top" style="background-color:#aaa;">Сведения о транзите</div>
						<xsl:apply-templates select="pro:TransitInfo">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
					<xsl:if test="pro:WHInfo">
						<div class="title marg-top" style="background-color:#aaa;">Сведения о размещении на СВХ</div>
						<xsl:apply-templates select="pro:WHInfo">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<xsl:template match="*[local-name() = 'RiskAction']">
		<td class="bordered">
			<xsl:value-of select="*[local-name() = 'ActionCode']"/>
		</td>
		<td class="bordered">
			<xsl:value-of select="*[local-name() = 'ActionResult'][*[local-name() = 'ActionResultCode']][1]/*[local-name() = 'ActionResultCode'][1]"/>
		</td>
		<td class="bordered">
			<xsl:apply-templates select="./*[local-name() = 'ATDNumber']" mode="ATDNumber"/>
		</td>
		<td class="bordered">
			<xsl:for-each select="*[local-name() = 'Containers']/*[local-name() = 'ContainerIdentificator']">
				<xsl:if test="position() != 1"><br/></xsl:if>
				<xsl:value-of select="."/>
			</xsl:for-each>
		</td>
	</xsl:template>
	<xsl:template match="*" mode="ATDNumber">
		<xsl:if test="position() != 1"><br/></xsl:if>
		<xsl:value-of select="*[local-name() = 'ATDNumber']/*[local-name() = 'CustomsCode']"/>
		<xsl:text>/</xsl:text>
		<xsl:call-template name="num_date">
			<xsl:with-param name="dateIn" select="*[local-name() = 'ATDNumber']/*[local-name() = 'RegistrationDate']"/>
		</xsl:call-template>
		<xsl:text>/</xsl:text>
		<xsl:value-of select="*[local-name() = 'ATDNumber']/*[local-name() = 'GTDNumber']"/>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:RUAddressType -->
	<xsl:template match="pro:Address">
		<xsl:choose>
			<xsl:when test="*[local-name() = 'AddressText']">
				<xsl:apply-templates select="*[local-name() = 'AddressText']"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:for-each select="*[local-name() != 'AddressText']">
					<xsl:if test="position() != 1">, </xsl:if>
					<xsl:apply-templates select="."/>
				</xsl:for-each>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<!-- Шаблон для типа pro:AttachedDocumentType -->
	<xsl:template match="pro:AttachedDocument">
		<xsl:if test="position() != 1"><br/></xsl:if>
		
		<xsl:choose>
			<xsl:when test="parent::*[local-name() = 'PIInfo']">
				<span class="href" onclick="window.external.OpenAttachedDocument('{pro:Link}')">
					<xsl:apply-templates select="cat_ru:PrDocumentName"/>
				</span>
			</xsl:when>
			<xsl:otherwise>
				<xsl:apply-templates select="cat_ru:PrDocumentName"/>
			</xsl:otherwise>
		</xsl:choose>
		<xsl:if test="cat_ru:PrDocumentNumber">
			<xsl:text> № </xsl:text>
			<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
		</xsl:if>
		<xsl:if test="cat_ru:PrDocumentDate">
			<xsl:text> от </xsl:text>
			<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
		</xsl:if>
		<!--span style="display: none"><xsl:apply-templates select="pro:Link"/></span-->
	</xsl:template>
	<!-- Шаблон для типа cat_ru:CustomsType -->
	<xsl:template match="pro:Customs">
		<xsl:apply-templates select="cat_ru:Code"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="cat_ru:OfficeName"/>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="pro:DO1Number">
		<xsl:apply-templates select="cat_ru:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="cat_ru:RegistrationDate" mode="num_date"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="cat_ru:GTDNumber"/>
	</xsl:template>
	<!-- Шаблон для типа pro:GoodsLocationType -->
	<xsl:template match="pro:GoodsLocation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="pro:LocationName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование СВХ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="pro:LocationName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="pro:RegisterDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата включения в реестр владельщев СВХ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="pro:RegisterDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="pro:RegisterDocumentIdDetails">
				<div class="title marg-top">Свидетельство о включении в реестр владельцев складов временного хранения</div>
				<div>
					<xsl:apply-templates select="pro:RegisterDocumentIdDetails">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="pro:GoodsLocationWarehouse">
				<div class="title marg-top">Номер разрешения о хранении товаров в ином месте временного хранения</div>
				<div>
					<xsl:apply-templates select="pro:GoodsLocationWarehouse">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="pro:Address">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Адрес нахождения зоны таможенного контроля (места доставки при завершении транзита, СВХ, иного места временного хранения)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="pro:Address"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа pro:WarehousePlaceType -->
	<xsl:template match="pro:GoodsLocationWarehouse">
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
			<xsl:if test="pro:PresentedDocumentModeCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код вида представляемого документа в соответствии с классификатором видов документов и сведений, используемых при таможенном декларировании</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="pro:PresentedDocumentModeCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="pro:DocStartDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата начала срока, в течение которого документ имеет силу</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="pro:DocStartDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="pro:DocValidityDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата окончания срока, в течение которого документ имеет силу</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="pro:DocValidityDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа pro:PPInfoType -->
	<xsl:template match="pro:PIInfo|pro:PPInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top" style="background-color:#ccc;">#<xsl:value-of select="position()"/></div>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак успеха поиска сведений</td>
					<td class="value graphMain" style="width:50%">
						<xsl:variable name="xpath_date">
							<xsl:call-template name="get_xpath">
								<xsl:with-param name="node" select="pro:ValuePresence"/>
							</xsl:call-template>
						</xsl:variable>
						<element xml_node="{$xpath_date}">
							<xsl:choose>
								<xsl:when test="pro:ValuePresence='true' or pro:ValuePresence='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="pro:ValuePresence='false' or pro:ValuePresence='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="pro:ValuePresence"/>
								</xsl:otherwise>
							</xsl:choose>
						</element>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак положительного решения ТО о ввозе</td>
					<td class="value graphMain" style="width:50%">
						<xsl:variable name="xpath_date">
							<xsl:call-template name="get_xpath">
								<xsl:with-param name="node" select="pro:Decision"/>
							</xsl:call-template>
						</xsl:variable>
						<element xml_node="{$xpath_date}">
							<xsl:choose>
								<xsl:when test="pro:Decision='true' or pro:Decision='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="pro:Decision='false' or pro:Decision='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="pro:Decision"/>
								</xsl:otherwise>
							</xsl:choose>
						</element>
					</td>
				</tr>
			</table>
			<xsl:if test="pro:TransportDoc">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Транспортный (перевозочный) документ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="pro:TransportDoc"/>
						</td>
					</tr>
				</table>
			</xsl:if>				
			<xsl:if test="pro:Customs">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код и наименование таможенного органа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="pro:Customs"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="pro:Date">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата оформления прибытия</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="pro:Date" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="pro:PPNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Уведомление о прибытии</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="pro:PPNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="pro:PIRegNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Регистарционный номер предварительной информации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="pro:PIRegNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="pro:TransportMeanArrive">
				<div class="title marg-top">Описание транспортного средства</div>
				<table>
					<tbody>
						<tr>
							<td class="bordered">Код вида</td>
							<td class="bordered">Код типа</td>
							<td class="bordered">Идентификатор</td>
							<td class="bordered">Страна принадлежности</td>
							<td class="bordered">Дата</td>
						</tr>
						<xsl:apply-templates select="pro:TransportMeanArrive"/>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="pro:ContainerIdentificator">
				<div class="title marg-top">Номер контейнера</div>
				<table>
					<tbody>
						<xsl:for-each select="pro:ContainerIdentificator">
							<tr>
								<td class="bordered"><xsl:apply-templates select="."/></td>
							</tr>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак применения ММР</td>
					<td class="value graphMain" style="width:50%">
						<xsl:variable name="xpath_date">
							<xsl:call-template name="get_xpath">
								<xsl:with-param name="node" select="pro:RiskIndicator"/>
							</xsl:call-template>
						</xsl:variable>
						<element xml_node="{$xpath_date}">
							<xsl:choose>
								<xsl:when test="pro:RiskIndicator='true' or pro:RiskIndicator='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="pro:RiskIndicator='false' or pro:RiskIndicator='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="pro:RiskIndicator"/>
								</xsl:otherwise>
							</xsl:choose>
						</element>
					</td>
				</tr>
			</table>
			<xsl:if test="pro:AttachedDocument">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Связанные документы</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="pro:AttachedDocument"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа catpi_ru:PIRegNumberType -->
	<xsl:template match="pro:PIRegNumber">
		<xsl:apply-templates select="catpi_ru:CountryCode"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="catpi_ru:Date" mode="num_date"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="catpi_ru:PINumber"/>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="pro:PPNumber">
		<xsl:apply-templates select="cat_ru:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="cat_ru:RegistrationDate" mode="num_date"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="cat_ru:GTDNumber"/>
	</xsl:template>
	<!-- Шаблон для типа catESAD_cu:AEORegistryIdDetailsType -->
	<xsl:template match="pro:RegisterDocumentIdDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="catESAD_cu:RegistryOwnerCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код типа реестра уполномоченных экономических операторов</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_cu:RegistryOwnerCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_cu:CountryA2Code">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_cu:CountryA2Code"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер свидетельства, присвоенный уполномоченным органом государства-члена</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="catESAD_cu:DocId"/>
					</td>
				</tr>
			</table>
			<xsl:if test="catESAD_cu:AEORegistryKindCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код типа свидетельства уполномоченного экономического оператора</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_cu:AEORegistryKindCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="catESAD_cu:ReregistrationCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение признака перерегистрации документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="catESAD_cu:ReregistrationCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="pro:TDNumber">
		<xsl:apply-templates select="cat_ru:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="cat_ru:RegistrationDate" mode="num_date"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="cat_ru:GTDNumber"/>
	</xsl:template>
	<!-- Шаблон для типа pro:TIRIDType -->
	<xsl:template match="pro:TIRID">
		<xsl:text> Номер </xsl:text>
		<xsl:apply-templates select="pro:TIRID" mode="noTemplate"/>
		<xsl:text> Серия </xsl:text>
		<xsl:apply-templates select="pro:TIRSeries"/>
		<xsl:if test="pro:TIRPageNumber">
			<xsl:text> Лист </xsl:text>
			<xsl:apply-templates select="pro:TIRPageNumber"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа pro:TransitInfoType -->
	<xsl:template match="pro:TransitInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top" style="background-color:#ccc;">#<xsl:value-of select="position()"/></div>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак успеха поиска сведений</td>
					<td class="value graphMain" style="width:50%">
						<xsl:variable name="xpath_date">
							<xsl:call-template name="get_xpath">
								<xsl:with-param name="node" select="pro:ValuePresence"/>
							</xsl:call-template>
						</xsl:variable>
						<element xml_node="{$xpath_date}">
							<xsl:choose>
								<xsl:when test="pro:ValuePresence='true' or pro:ValuePresence='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="pro:ValuePresence='false' or pro:ValuePresence='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="pro:ValuePresence"/>
								</xsl:otherwise>
							</xsl:choose>
						</element>
					</td>
				</tr>
			</table>
			<xsl:if test="pro:TransitStatus">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Статус таможенного транзита</td>
						<td class="value graphMain" style="width:50%">
							<xsl:variable name="xpath_date">
								<xsl:call-template name="get_xpath">
									<xsl:with-param name="node" select="pro:TransitStatus"/>
								</xsl:call-template>
							</xsl:variable>
							<element xml_node="{$xpath_date}">
								<xsl:choose>
									<xsl:when test="pro:TransitStatus='1'">
										<xsl:text>транзит открыт и товары не поступили</xsl:text>
									</xsl:when>
									<xsl:when test="pro:TransitStatus='2'">
										<xsl:text>транзит закрыт</xsl:text>
									</xsl:when>
									<xsl:when test="pro:TransitStatus='3'">
										<xsl:text>транзит открыт и товары поступили</xsl:text>
									</xsl:when>
									<xsl:when test="pro:TransitStatus='4'">
										<xsl:text>Транзит закрыт с оговорками</xsl:text>
									</xsl:when>
									<xsl:when test="pro:TransitStatus='5'">
										<xsl:text>Недоставка</xsl:text>
									</xsl:when>
									<xsl:when test="pro:TransitStatus='6'">
										<xsl:text>Транзит зарегистрирован</xsl:text>
									</xsl:when>
									<xsl:when test="pro:TransitStatus='7'">
										<xsl:text>Отказ в выпуске</xsl:text>
									</xsl:when>
									<xsl:when test="pro:TransitStatus='8'">
										<xsl:text>Транзит прекращён</xsl:text>
									</xsl:when>
									<xsl:when test="pro:TransitStatus='9'">
										<xsl:text>Транзит отозван</xsl:text>
									</xsl:when>
									<xsl:when test="pro:TransitStatus='10'">
										<xsl:text>Отказ в регистрации</xsl:text>
									</xsl:when>
									<xsl:when test="pro:TransitStatus='11'">
										<xsl:text>Транзит отменён</xsl:text>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="pro:TransitStatus"/>
									</xsl:otherwise>
								</xsl:choose>
							</element>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="pro:TDNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер транзитной декларации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:variable name="xpath_date">
								<xsl:call-template name="get_xpath">
									<xsl:with-param name="node" select="."/>
								</xsl:call-template>
							</xsl:variable>
							<element xml_node="{$xpath_date}">
								<xsl:apply-templates select="pro:TDNumber"/>
							</element>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="pro:TIRID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер книжки МДП</td>
						<td class="value graphMain" style="width:50%">
							<xsl:variable name="xpath_date">
								<xsl:call-template name="get_xpath">
									<xsl:with-param name="node" select="."/>
								</xsl:call-template>
							</xsl:variable>
							<element xml_node="{$xpath_date}">
								<xsl:apply-templates select="pro:TIRID"/>
							</element>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="pro:DateTransitClosed">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата и время завершения процедуры таможенного транзита</td>
						<td class="value graphMain" style="width:50%">
							<xsl:variable name="xpath_date">
								<xsl:call-template name="get_xpath">
									<xsl:with-param name="node" select="."/>
								</xsl:call-template>
							</xsl:variable>
							<element xml_node="{$xpath_date}">
								<xsl:apply-templates select="pro:DateTransitClosed" mode="russian_date"/>
							</element>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="pro:Customs">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код и наименование таможенного органа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="pro:Customs"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак применения ММР</td>
					<td class="value graphMain" style="width:50%">
						<xsl:variable name="xpath_date">
							<xsl:call-template name="get_xpath">
								<xsl:with-param name="node" select="pro:RiskIndicator"/>
							</xsl:call-template>
						</xsl:variable>
						<element xml_node="{$xpath_date}">
							<xsl:choose>
								<xsl:when test="pro:RiskIndicator='true' or pro:RiskIndicator='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="pro:RiskIndicator='false' or pro:RiskIndicator='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="pro:RiskIndicator"/>
								</xsl:otherwise>
							</xsl:choose>
						</element>
					</td>
				</tr>
			</table>
			<xsl:if test="pro:AttachedDocument">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Связанные документы</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="pro:AttachedDocument"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:DocBaseV4Type -->
	<xsl:template match="pro:TransportDoc">
		<xsl:apply-templates select="cat_ru:PrDocumentName"/>
		<xsl:if test="cat_ru:PrDocumentNumber">
			<xsl:text> № </xsl:text>
			<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
		</xsl:if>
		<xsl:if test="cat_ru:PrDocumentDate">
			<xsl:text> от </xsl:text>
			<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:DocKindCode">
			<xsl:text> код вида </xsl:text>
			<xsl:apply-templates select="RUScat_ru:DocKindCode"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа pro:TransportMeanArriveType -->
	<xsl:template match="pro:TransportMeanArrive">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pro:TransportModeCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pro:TransportKindCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pro:TransportIdentifier"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pro:TransportMeansNationalityCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pro:Date" mode="russian_date"/>
				</td>
			</tr>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа pro:WHInfoType -->
	<xsl:template match="pro:WHInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top" style="background-color:#ccc;">#<xsl:value-of select="position()"/></div>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак успеха поиска сведений</td>
					<td class="value graphMain" style="width:50%">
						<xsl:variable name="xpath_date">
							<xsl:call-template name="get_xpath">
								<xsl:with-param name="node" select="pro:ValuePresence"/>
							</xsl:call-template>
						</xsl:variable>
						<element xml_node="{$xpath_date}">
							<xsl:choose>
								<xsl:when test="pro:ValuePresence='true' or pro:ValuePresence='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="pro:ValuePresence='false' or pro:ValuePresence='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="pro:ValuePresence"/>
								</xsl:otherwise>
							</xsl:choose>
						</element>
					</td>
				</tr>
			</table>
			<xsl:if test="pro:TransportDoc">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Транспортный (перевозочный) документ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="pro:TransportDoc"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="DO1Sign">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак принятия решения о размещении на ВХ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:variable name="xpath_date">
								<xsl:call-template name="get_xpath">
									<xsl:with-param name="node" select="pro:DO1Sign"/>
								</xsl:call-template>
							</xsl:variable>
							<element xml_node="{$xpath_date}">
								<xsl:choose>
									<xsl:when test="pro:DO1Sign='true' or pro:DO1Sign='1'">
										<xsl:text>ДА</xsl:text>
									</xsl:when>
									<xsl:when test="pro:DO1Sign='false' or pro:DO1Sign='0'">
										<xsl:text>НЕТ</xsl:text>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="pro:DO1Sign"/>
									</xsl:otherwise>
								</xsl:choose>
							</element>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="pro:DO1Number">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Регистрационный номер отчета о принятии по форме ДО-1</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="pro:DO1Number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="pro:Customs">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код и наименование таможенного органа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="pro:Customs"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="pro:GoodsLocation">
				<div class="title marg-top">Местонахождение товаров</div>
				<xsl:apply-templates select="pro:GoodsLocation">	
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</xsl:if>
			
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак применения ММР</td>
					<td class="value graphMain" style="width:50%">
						<xsl:variable name="xpath_date">
							<xsl:call-template name="get_xpath">
								<xsl:with-param name="node" select="pro:RiskIndicator"/>
							</xsl:call-template>
						</xsl:variable>
						<element xml_node="{$xpath_date}">
							<xsl:choose>
								<xsl:when test="pro:RiskIndicator='true' or pro:RiskIndicator='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="pro:RiskIndicator='false' or pro:RiskIndicator='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="pro:RiskIndicator"/>
								</xsl:otherwise>
							</xsl:choose>
						</element>
					</td>
				</tr>
			</table>
			<xsl:if test="pro:AttachedDocument">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Связанные документы</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="pro:AttachedDocument"/>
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
	<xsl:template name="num_date">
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
	<xsl:template match="//*[local-name()='PrevOperations']//*" priority="-1">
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