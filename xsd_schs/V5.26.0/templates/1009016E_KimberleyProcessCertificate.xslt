<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
	xmlns:xs="http://www.w3.org/2001/XMLSchema" 
	xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" 
	xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" 
	xmlns:catSert_ru="urn:customs.ru:Information:SertifDocuments:SertifCommonAggregateTypesCust:5.24.0" 
	xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" 
	xmlns:kimpc="urn:customs.ru:Information:SertifDocuments:KimberleyProcessCertificate:5.24.0">
	<!-- Шаблон для типа KimberleyProcessCertificateType -->
	<xsl:template match="kimpc:KimberleyProcessCertificate">
		<xsl:param name="w" select="190"/>
		<html>
			<head>
				<style>
					*{
						font-size: 10pt;
					}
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
                  padding: 10mm 10mm 10mm 10mm;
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
					<table style="layout: fixed; width: 100%;">
						<col span="1" style="width: 75%;"/>
						<col span="1" style="width: 25%;"/>
						<tbody>
							<tr>
								<td class="bordered" align="center" style="padding-right: 5mm;"><!-- основная часть -->
									МИНИСТЕРСТВО ФИНАНСОВ РОССИЙСКОЙ ФЕДЕРАЦИИ
									<br/>
									Ministry of Finance of the Russian Federation
									<br/>
									<b>
									СЕРТИФИКАТ ВЫВОЗА
									<br/>
									НЕОБРАБОТАННЫХ ПРИРОДНЫХ АЛМАЗОВ
									</b>
									<br/>
									Certificate of Export of Rough Diamonds
									<div style="width: 100%" align="left">
										<xsl:apply-templates select="kimpc:CertificateNumber/*" mode="separated"/>
									</div>
									<b>KIMBERLEY PROCESS CERTIFICATE</b>
									<br/>
									<br/>
									<table>
										<tbody>
											<tr>
												<td width="50%" align="left">
													<table style="width:65mm;">
														<tbody>
															<tr>
																<td style="width: 20mm;">
																	<b>Дата<br/>выдачи:</b>
																	<br/>Date of issue	
																</td>
																<td style="width:7mm" class="bordered" align="center">
																	<xsl:apply-templates select="kimpc:IssueDate" mode="dateDay"/>
																</td>
																<td style="width:2mm;"></td>
																<td style="width:7mm" class="bordered" align="center">
																	<xsl:apply-templates select="kimpc:IssueDate" mode="dateMonth"/>
																</td>
																<td style="width:2mm;"></td>
																<td style="width:17mm" class="bordered" align="center">
																	<xsl:apply-templates select="kimpc:IssueDate" mode="dateYear"/>
																</td>
															</tr>
															<tr>
																<td></td>
																<td colspan="5" align="center">(день, месяц, год)<br/>day, month, year</td>
															</tr>
														</tbody>
													</table>
												</td>
												<td width="50%" align="right">
													<table style="width:65mm;">
														<tbody>
															<tr>
																<td style="width: 25mm;">
																	<b>Срок<br/>действия:</b>
																	<br/>Date of expiry	
																</td>
																<td style="width:7mm" class="bordered" align="center">
																	<xsl:apply-templates select="kimpc:ValidityDateEnd" mode="dateDay"/>
																</td>
																<td style="width:2mm;"></td>
																<td style="width:7mm" class="bordered" align="center">
																	<xsl:apply-templates select="kimpc:ValidityDateEnd" mode="dateMonth"/>
																</td>
																<td style="width:2mm;"></td>
																<td style="width:17mm" class="bordered" align="center">
																	<xsl:apply-templates select="kimpc:ValidityDateEnd" mode="dateYear"/>
																</td>
															</tr>
															<tr>
																<td></td>
																<td colspan="5" align="center">(день, месяц, год)<br/>day, month, year</td>
															</tr>
														</tbody>
													</table>
												</td>
											</tr>
										</tbody>
									</table>
									<br/>
									<table>
										<tbody>
											<tr>
												<td style="width:30mm;">
													<b>Экспортер:</b>
													<br/>
													Exporter
												</td>
												<td class="bordered">
													<xsl:apply-templates select="kimpc:Exporter" mode="country_name"/>
												</td>
											</tr>
											<tr>
												<td></td>
												<td align="center">(код страны, страна, наименование)<br/>country code, country, name</td>
											</tr>
										</tbody>
									</table>
									<br/>
									<table>
										<tbody>
											<tr>
												<td style="width:30mm;">
													<b>Получатель:</b>
													<br/>
													Consignee
												</td>
												<td class="bordered">
													<xsl:apply-templates select="kimpc:Recipient" mode="country_name"/>
												</td>
											</tr>
											<tr>
												<td></td>
												<td align="center">(код страны, страна, наименование)<br/>country code, country, name</td>
											</tr>
										</tbody>
									</table>
									<table>
										<tbody>
											<tr>
												<td style="width: 30mm;">
													<b>Контракт №</b>
													<br/>
													Contract
												</td>
												<td style="width: 70mm;" class="bordered">
													<xsl:apply-templates select="kimpc:ContractInfo/cat_ru:PrDocumentNumber"/>
												</td>
												<td>
													<table style="width:60mm;">
														<tbody>
															<tr>
																<td style="width: 20mm;" align="center">
																	<b>от</b>
																	<br/>of
																</td>
																<td style="width:7mm" class="bordered" align="center">
																	<xsl:apply-templates select="kimpc:ContractInfo/cat_ru:PrDocumentDate" mode="dateDay"/>
																</td>
																<td style="width:2mm;"></td>
																<td style="width:7mm" class="bordered" align="center">
																	<xsl:apply-templates select="kimpc:ContractInfo/cat_ru:PrDocumentDate" mode="dateMonth"/>
																</td>
																<td style="width:2mm;"></td>
																<td style="width:17mm" class="bordered" align="center">
																	<xsl:apply-templates select="kimpc:ContractInfo/cat_ru:PrDocumentDate" mode="dateYear"/>
																</td>
															</tr>
														</tbody>
													</table>
												</td>
											</tr>
											<tr>
												<td colspan="2"></td>
												<td>
													<table style="width:60mm;">
														<tbody>
															<tr>
																<td style="width: 20mm;"></td>
																<td align="center">(день, месяц, год)<br/>day, month, year</td>
															</tr>
														</tbody>
													</table>
												</td>
											</tr>
										</tbody>
									</table>
									<table>
										<tbody>
											<tr>
												<td style="width: 30mm;">
													<b>Код товара:</b><br/>Code system
												</td>
												<td class="bordered">
													<xsl:apply-templates select="kimpc:DiamondsInfo/kimpc:GoodsTNVEDCode[1]"/>
												</td>
												<td style="width: 50mm;">
													<b>Страна добычи:</b><br/>Country of Mining Origin
												</td>
												<td style="width: 25mm;" class="bordered">
													<xsl:apply-templates select="kimpc:ExtractingCountry"/>
												</td>
											</tr>
										</tbody>
									</table>
									<br/>
									<table>
										<tbody>
											<tr>
												<td valign="top">
													<b>Количество<br/>мест</b><br/>Number<br/>of places
												</td>
												<td style="width: 25mm;" class="bordered">
													<!-- нет данных -->
												</td>
												<td valign="top">
													<b>шт.</b><br/>pc.
												</td>
												<td valign="top">
													<b>Общая масса<br/>алмазов</b><br/>Total diamond<br/>weight
												</td>
												<td class="bordered" style="width: 25mm;">
													<xsl:apply-templates select="kimpc:TotalWeight"/>
												</td>
												<td valign="top">
													<b>карат</b><br/>carats
												</td>
											</tr>
										</tbody>
									</table>
									<br/>
									<table>
										<tbody>
											<tr>
												<td>
													<b>Общая стоимость<br/>алмазов</b><br/>Total diamond value
												</td>
												<td style="width:50mm;" class="bordered">
													<xsl:apply-templates select="kimpc:TotalPrice" mode="format_number_2"/>
												</td>
												<td>
													<b>долл. США</b><br/><br/>US $
												</td>
											</tr>
										</tbody>
									</table>
									<table>
										<tbody>
											<tr>
												<td>
													<b>Необработанные алмазы в настоящей партии (поставке) прошли оформление в соответствии с положениями международной схемы сертификации необработанных алмазов Кимберлийского процесса.</b>
													<br/>
													The rough diamonds in this shipment have been handled in accordance with the provisions of the Kimberley Process international certification scheme for rough diamonds.
												</td>
											</tr>
										</tbody>
									</table>
									<table>
										<tbody>
											<tr valign="top">
												<td style="width: 10mm;"></td>
												<td style="width: 50mm;" class="bordered">
													<xsl:for-each select="kimpc:Stopper">
														<xsl:if test="position() != 1">, </xsl:if>
														<xsl:apply-templates select="."/>
													</xsl:for-each>
												</td>
												<td style="width: 25mm;"></td>
												<td style="width: 50mm;" class="bordered">
													<xsl:apply-templates select="kimpc:ControlPerson"/>
												</td>
											</tr>
											<tr align="center" valign="top">
												<td></td>
												<td>
													<b>Номера пломб</b><br/>Numbers of seals
												</td>
												<td></td>
												<td>
													<b>Государственный контролер</b><br/>State Controller
												</td>
											</tr>
										</tbody>
									</table>
								</td>
								<td class="bordered" valign="top" style="padding:2mm;"><!-- талон -->
									<table>
										<tbody>
											<tr>
												<td align="center">
													<xsl:apply-templates select="kimpc:CertificateNumber/*" mode="separated"/>
												</td>
											</tr>
											<tr>
												<td align="center">
													<b>Талон подтверждения<br/>импорта алмазов</b><br/>
													Coupon of diamond import<br/>confirmation
												</td>
											</tr>
											<tr>
												<td class="bordered" align="center">
													<!-- нет данных --><br/>
												</td>
											</tr>
											<tr>
												<td align="center">
													(страна импорта)<br/>country of import
												</td>
											</tr>
											<tr>
												<td class="bordered" align="center">
													<xsl:apply-templates select="kimpc:Recipient/cat_ru:ShortName"/>
													<xsl:if test="not(kimpc:Recipient/cat_ru:ShortName) and kimpc:Recipient/cat_ru:OrganizationName">
														<xsl:apply-templates select="kimpc:Recipient/cat_ru:OrganizationName"/>
													</xsl:if>
													<br/>
												</td>
											</tr>
											<tr>
												<td align="center">
													(наименование получателя)<br/>name of receiver
												</td>
											</tr>
											<tr>
												<td align="center">
													<br/>
													<b>Контракт:</b><br/>Contract
												</td>
											</tr>
											<tr>
												<td>
													<table>
														<tbody>
															<tr align="center">
																<td style="width: 7mm;"><b>№</b></td>
																<td class="bordered">
																	<xsl:apply-templates select="kimpc:ContractInfo/cat_ru:PrDocumentNumber"/>
																</td>
															</tr>
														</tbody>
													</table>
												</td>
											</tr>
											<tr>
												<td>
													<table style="width:50mm;">
														<tbody>
															<tr>
																<td style="width: 7mm;" align="center">
																	<b>от</b>
																	<br/>of
																</td>
																<td style="width:7mm" class="bordered" align="center">
																	<xsl:apply-templates select="kimpc:ContractInfo/cat_ru:PrDocumentDate" mode="dateDay"/>
																</td>
																<td style="width:2mm;"></td>
																<td style="width:7mm" class="bordered" align="center">
																	<xsl:apply-templates select="kimpc:ContractInfo/cat_ru:PrDocumentDate" mode="dateMonth"/>
																</td>
																<td style="width:2mm;"></td>
																<td style="width:15mm" class="bordered" align="center">
																	<xsl:apply-templates select="kimpc:ContractInfo/cat_ru:PrDocumentDate" mode="dateYear"/>
																</td>
															</tr>
															<tr>
																<td></td>
																<td colspan="5" align="center">
																	(день, месяц, год)<br/>
																	day, month, year
																</td>
															</tr>
														</tbody>
													</table>
												</td>
											</tr>
											<tr>
												<td>
													<table>
														<tbody>
															<tr>
																<td>
																	<b>Масса:</b><br/>Weight
																</td>
																<td style="width:30mm;" class="bordered" align="center">
																	<xsl:apply-templates select="kimpc:TotalWeight"/>
																</td>
																<td>
																	<b>карат</b><br/>
																	carats
																</td>
															</tr>
														</tbody>
													</table>
												</td>
											</tr>
											<tr>
												<td>
													<table>
														<tbody>
															<tr>
																<td>
																	<b>Стоимость</b><br/><br/>Value
																</td>
																<td style="width:20mm;" class="bordered">
																	<xsl:apply-templates select="kimpc:Currency"/>
																</td>
																<td>
																	<b>долл. США</b><br/>US $
																</td>
															</tr>
														</tbody>
													</table>
												</td>
											</tr>
											<tr>
												<td>
													<table>
														<tbody>
															<tr>
																<td>
																	<b>Код товара:</b><br/>Code system
																</td>
																<td class="bordered">
																	<xsl:apply-templates select="kimpc:DiamondsInfo/kimpc:GoodsTNVEDCode[1]"/>
																</td>
															</tr>
														</tbody>
													</table>
												</td>
											</tr>
											<tr>
												<td class="bordered">
													<br/>
												</td>
											</tr>
											<tr>
												<td align="center">(отметка таможни)<br/>customs note</td>
											</tr>
											<tr>
												<td>
													<table>
														<tbody>
															<tr>
																<td width="50%">
																	<b>Дата получения</b><br/>Date of receiving
																</td>
																<td width="50%" align="center" class="bordered">
																	<!-- нет данных -->
																</td>
															</tr>
														</tbody>
													</table>
												</td>
											</tr>
											<tr>
												<td class="bordered">
													<xsl:apply-templates select="kimpc:ControlPerson" mode="separated"/>
												</td>
											</tr>
											<tr>
												<td align="center">
													<b>Государственный<br/>контролер</b><br/>State Controller
												</td>
											</tr>
											<tr>
												<td align="center">
													<br/>
													<b>Дата оформления талона</b><br/>Date of registration
												</td>
											</tr>
											<tr>
												<td>
													<table style="width:50mm;">
														<tbody>
															<tr>
																<td style="width:7mm" class="bordered" align="center">
																	<br/>
																</td>
																<td style="width:2mm;"></td>
																<td style="width:7mm" class="bordered" align="center">
																	<br/>
																</td>
																<td style="width:2mm;"></td>
																<td style="width:15mm" class="bordered" align="center">
																	<br/>
																</td>
															</tr>
															<tr>
																<td colspan="5" align="center">
																	(день, месяц, год)<br/>
																	day, month, year
																</td>
															</tr>
														</tbody>
													</table>
												</td>
											</tr>
										</tbody>
									</table>
								</td>
							</tr>
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	
	<xsl:template match="kimpc:ControlPerson">
		<xsl:for-each select="*">
			<xsl:if test="position() != 1"><xsl:text> </xsl:text></xsl:if>
			<xsl:apply-templates select="."/>
		</xsl:for-each>
	</xsl:template>
	
	<xsl:template match="*" mode="country_name">
	
			<xsl:apply-templates select="kimpc:CountryCodeN"/>
			<xsl:if test="kimpc:CountryCodeN and kimpc:CountryName">, </xsl:if>
			<xsl:apply-templates select="kimpc:CountryName"/>
			<xsl:if test="(kimpc:CountryCodeN or kimpc:CountryName) and (cat_ru:ShortName or cat_ru:OrganizationName)">, </xsl:if>
			<xsl:apply-templates select="cat_ru:ShortName"/>
			<xsl:if test="not(cat_ru:ShortName) and cat_ru:OrganizationName">
				<xsl:apply-templates select="cat_ru:OrganizationName"/>
			</xsl:if>
		
	</xsl:template>
	
	<xsl:template match="*" mode="separated">
		<xsl:param name="separator" select="' '"/>
		<xsl:if test="position()!=1"><xsl:value-of select="$separator"/></xsl:if>
		<xsl:apply-templates select="."/>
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
	<xsl:template match="//*[local-name()='KimberleyProcessCertificate']//*" priority="-1">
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
	<xsl:template match="*" mode="dateDay">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:choose>
				<xsl:when test="substring(.,5,1)='-' and substring(.,8,1)='-'">
					<xsl:value-of select="substring(.,9,2)"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="."/>
				</xsl:otherwise>
			</xsl:choose>
			</element>
	</xsl:template>
	<xsl:template match="*" mode="dateMonth">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:choose>
				<xsl:when test="substring(.,5,1)='-' and substring(.,8,1)='-'">
					<xsl:value-of select="substring(.,6,2)"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="."/>
				</xsl:otherwise>
			</xsl:choose>
			</element>
	</xsl:template>
	<xsl:template match="*" mode="dateYear">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:choose>
				<xsl:when test="substring(.,5,1)='-' and substring(.,8,1)='-'">
					<xsl:value-of select="substring(.,1,4)"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="."/>
				</xsl:otherwise>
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
	<xsl:template match="*" mode="format_number_2">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:value-of select="format-number(.,'0.00')"/>
		</element>
	</xsl:template>
</xsl:stylesheet>
