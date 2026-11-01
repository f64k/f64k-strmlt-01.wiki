<?xml version="1.0" encoding="UTF-8"?>
<!--DocType=1 Приказ ФТС России от 7 декабря 2020 г. N 1067 (Приложение N 1)- Поручение на таможенный досмотр-->
<xsl:stylesheet version="1.0" 
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
	xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.27.0" 
	xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" 
	xmlns:ii="urn:customs.ru:Information:CustomsDocuments:InstrInspection:5.28.0" 
	xmlns:catESAD_ru="urn:customs.ru:RUCommonAggregateTypes:5.27.0" 
	xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0"
	exclude-result-prefixes="ii cat_ru catESAD_ru">
	
	<xsl:output encoding="UTF-8" indent="yes" method="html"/>
	
	<xsl:param name="Title"/>
	<xsl:param name="NsiValues"/>
	<xsl:template match="/">
		<xsl:apply-templates/>
	</xsl:template>
	<xsl:template match="ii:InstrInspection">
		<html>
			<head>
				<META CONTENT="text/html; charset=UTF-8" HTTP-EQUIV="Content-Type"/>
				<title>Информация  о необходимости проведения таможенного контроля</title>
				<meta http-equiv="X-UA-Compatible" content="IE=edge"/>
				<style type="text/css">
				body {
						/*text-align: center;*/
						background: #cccccc;
						font-family: Arial;
						}
				h2 {
					text-align: center;
					font-family: Arial
				}		
					div.page {
						width: 210mm;
						/*height: 297mm;*/
						margin-top: 6pt;
						margin-bottom: 6pt;
						padding:	10mm;
						padding-left:	20mm;
						background: #ffffff;
						border: solid 1pt #000000;
						font-family: Arial;
						}
						
					.bordered {
						border: solid 1pt #000000;
						padding-top:4pt;
						padding-bottom:4pt;
						font-family: Arial;
						font-size: 9pt;
						font-weight: bold;
						}
						
					.underlined {
						border-bottom: solid 0.8pt #000000;
						}
	
					.framed {
						border: solid 0.8pt #000000;
						}	
						
					p.NumberDate {
						font-weight: bold;
						}
						
					.graph {
						font-family: Arial;
						font-size: 8pt;
						}
					td {
						font-family:Arial;
						}
	
					.graphMain {
						font-family: Arial;
						font-size: 10pt;
						font-weight: bold;
						}
						
						.graphLittle {
						font-family: Arial;
						font-size: 7pt;
						text-align: center;
						}
						
						.graphNo {
							font-family: Arial;
							font-size: 9pt;
							font-weight: bold;
							}

				.delim_3 {
				height: 3pt;
				}

                  td.graphMain
                  {
                  vertical-align:top;
                  }
                  td.value.graphMain
                  {
                  vertical-align:bottom;
                  font-family: Arial
                  }
     
                       .value
                  {
                  border-bottom: solid 1px black;
                  font-family: Arial;
                  font-size: 11pt;
                  font-style: italic;
                  vertical-align:bottom;
                  }             							
                  table
                  {
                  width: 100%;
                  border: 0;
                  empty-cells: show;
                  border-collapse: collapse;
                  margin-top: 1px;
                  }		
                  
                       .title
                  {
                  font-weight:bold;
                  font-family: Arial;
                  font-size: 11pt;
                  }  
                             					
							
				</style>
			</head>
			<body>
				<div class="page">
					<xsl:variable name="FormSign">
						<xsl:choose>
							<xsl:when test="ii:FormSign='0'">0</xsl:when>
							<xsl:when test="ii:FormSign='1'">1</xsl:when>
							<xsl:when test="ii:FormSign='2'">2</xsl:when>
							<xsl:otherwise>1</xsl:otherwise>
						</xsl:choose>
					</xsl:variable>
					<br/>
					<xsl:choose>
						<xsl:when test="ii:DocType='1'">
							<table width="100%">
								<tbody>
									<tr>
										<td align="center" class="value">
											<xsl:apply-templates select="ii:InspectionObject/ii:InspGoodsLocation" mode="CustomsOffice"/>
										</td>
									</tr>
									<tr>
										<td class="graphLittle">(наименование таможенного органа (структурного подразделения) </td>
									</tr>
									<tr>
										<td class="delim_3">
											<br/>
											<br/>
										</td>
									</tr>
									<tr>
										<td align="center" class="title">
											<font size="4">
												<b>
													<xsl:text>ПОРУЧЕНИЕ НА ТАМОЖЕННЫЙ ДОСМОТР № </xsl:text>
													<xsl:apply-templates select="ii:InstrNumber/cat_ru:CustomsCode"/>
													<xsl:text> / </xsl:text>
													<xsl:apply-templates mode="russian_date_gtd" select="ii:InstrNumber/cat_ru:RegistrationDate"/>
													<xsl:text> / </xsl:text>
													<xsl:apply-templates select="ii:InstrNumber/cat_ru:GTDNumber"/>
												</b>
											</font>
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
											<table width="100%">
												<tbody>
													<tr>
														<td width="20%">Должностным лицам</td>
														<td class="value" width="45%">
															<xsl:for-each select="ii:CustomsPersons">
																<xsl:apply-templates select="cat_ru:PersonName"/>
																<!--xsl:if test="cat_ru:LNP"> (<xsl:apply-templates select="cat_ru:LNP"/>)</xsl:if-->
																<xsl:if test="position()!=last()">, </xsl:if>
															</xsl:for-each>
														</td>
														<td width="15%" align="center">в срок до </td>
														<td class="value" width="25%">
															<xsl:apply-templates mode="russian_date_time" select="ii:InspectionDate"/>
														</td>
													</tr>
													<tr>
														<td/>
														<td class="graphLittle">(инициалы, фамилия) </td>
														<td/>
														<td class="graphLittle">(время, дата) </td>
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
									<xsl:variable name="objType">
										<xsl:choose>
											<xsl:when test="ii:InspectionObject/ii:ObjectType = 1">товаров</xsl:when>
											<xsl:when test="ii:InspectionObject/ii:ObjectType = 2">транспортных средств</xsl:when>
										</xsl:choose>
									</xsl:variable>
									<tr>
										<td>провести таможенный досмотр <xsl:value-of select="$objType"/></td>
									</tr>
									<!--товары - в доп.лист -->
									<!--xsl:if test="ii:InspectionObject/ii:ObjectType = 1">
										<tr>
											<td class="value">
												<xsl:for-each select="ii:InspectionObject/ii:InspGoods">
													<xsl:if test="position()!=1">; </xsl:if>
													<xsl:apply-templates select="ii:GoodsDescription"/>
												</xsl:for-each>
											</td>
										</tr>
										<tr>
											<td class="delim_3">
												<br/>
											</td>
										</tr>
									</xsl:if-->
									<tr>
										<td class="value">
											<!--xsl:if test="ii:InspectionObject/ii:InspTransportMeans/ii:TransportMeans and ii:InspectionObject/ii:ObjectType = 2"--><!--транспортные средства: -->
												<xsl:for-each select="ii:InspectionObject/ii:InspTransportMeans/ii:TransportMeans">
													<!--xsl:apply-templates select="cat_ru:TransportModeCode"/-->
													<!--xsl:apply-templates select="cat_ru:TransportNationalityCode"/-->
													<!--xsl:if test="ii:TransportMean">
														<xsl:if test="cat_ru:TransportModeCode|cat_ru:TransportNationalityCode"> (</xsl:if-->
														<xsl:for-each select="ii:TransportMean">
															<xsl:sort select="cat_ru:TransportKindCode" order="ascending" data-type="number"/>
															<xsl:if test="position() != 1"><xsl:text>, </xsl:text></xsl:if>
															<xsl:variable name="tkc" select="cat_ru:TransportKindCode"/>
															<xsl:variable name="tkcPrev" select="preceding-sibling::*[1]/cat_ru:TransportKindCode"/>
															<xsl:comment>Код: <xsl:value-of select="$tkc"/> Пред.код: <xsl:value-of select="$tkcPrev"/></xsl:comment>
															<xsl:if test="string($tkcPrev) != string($tkc)">
																<xsl:apply-templates select="cat_ru:TransportKindCode" mode="typeTS"/>
															</xsl:if>
															<xsl:text> </xsl:text>
															<xsl:apply-templates select="."/>
														</xsl:for-each>
														<!--xsl:if test="cat_ru:TransportModeCode|cat_ru:TransportNationalityCode">)</xsl:if-->
													<!--/xsl:if-->
												</xsl:for-each>
											<!--/xsl:if-->
											<xsl:if test="ii:InspectionObject/ii:InspTransportMeans/ii:InspContainer">
												<br>контейнеры: </br>
												<xsl:for-each select="ii:InspectionObject/ii:InspTransportMeans/ii:InspContainer">
													<xsl:apply-templates select="catESAD_cu:ContainerIdentificaror"/>
													<xsl:if test="ii:ContainerKind"> (<xsl:apply-templates select="catESAD_cu:ContainerIdentificaror"/>) </xsl:if>
													<xsl:choose>
														<xsl:when test="catESAD_cu:FullIndicator='1'">товар занимает весь контейнер</xsl:when>
														<xsl:when test="catESAD_cu:FullIndicator='2'">товар занимает часть контейнера</xsl:when>
													</xsl:choose>
													<xsl:if test="position()!=last()">
														<xsl:text>, </xsl:text>
													</xsl:if>
												</xsl:for-each>
											</xsl:if>
										</td>
									</tr>
									<tr>
										<td class="graphLittle">(тип, наименование, регистрационный номер транспортного средства) </td>
									</tr>
									<tr>
										<td class="delim_3">
											<br/>
										</td>
									</tr>
									<tr>
										<td class="value">
											<xsl:choose>
												<xsl:when test="not(ii:ParticipantType) or ii:ParticipantType = 0 or ii:ParticipantType = 3">
													<xsl:apply-templates select="ii:Declarant" mode="organization"/>
												</xsl:when>
												<xsl:when test="ii:ParticipantType = 1">
													<xsl:apply-templates select="ii:Consignor" mode="organization"/>
												</xsl:when>
												<xsl:when test="ii:ParticipantType = 2">
													<xsl:apply-templates select="ii:Consignee" mode="organization"/>
												</xsl:when>
												<xsl:when test="ii:ParticipantType = 5">
													<xsl:apply-templates select="ii:ExpertOrg" mode="organization"/>
												</xsl:when>
												<xsl:when test="ii:ParticipantType = 6 or ii:ParticipantType = 7 or ii:ParticipantType = 8 or ii:ParticipantType = 9">
													<xsl:apply-templates select="ii:Transporter" mode="organization"/>
												</xsl:when>
											</xsl:choose>
											
										</td>
									</tr>
									<tr>
										<td class="graphLittle">(наименование юридического лица, фамилия, имя, отчество (при наличии) индивидуального предпринимателя или физического лица, являющегося декларантом или иным лицом, обладающим полномочиями в отношении товаров) </td>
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
													<tr>
														<td width="20%">по документам </td>
														<td width="80%" class="value">
															<xsl:apply-templates select="ii:DTNumber"/>
														</td>
													</tr>
													<tr>
														<td/>
														<td class="graphLittle">(таможенная декларация, транспортные (перевозочные) документы, коммерческие документы, книжка МДП, таможенные документы) </td>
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
													<tr>
														<td width="15%">в количестве</td>
														<td class="value" width="14%">
															<xsl:apply-templates select="ii:InspectionObject/ii:TotalPakageQuantity"/>
														</td>
														<td width="15%">мест, весом</td>
														<td class="value" width="14%">
															<xsl:apply-templates select="ii:InspectionObject/ii:NetWeightQuantity"/>
														</td>
														<td width="14%">нетто</td>
														<td class="value" width="14%">
															<xsl:apply-templates select="ii:InspectionObject/ii:GrossWeightQuantity"/>
														</td>
														<td width="14%">брутто</td>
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
														<td width="30%">Место таможенного досмотра</td>
														<td class="value" width="70%">
															<xsl:apply-templates select="ii:InspectionObject/ii:InspGoodsLocation"/>
														</td>
													</tr>
													<tr>
														<td colspan="2" class="graphLittle" style="text-align: justify;">(место нахождения товаров в соответствии с классификатором мест нахождения товаров, почтовый адрес места нахождения без почтового индекса, наименование железнодорожной станции (если место нахождения товаров расположено на территории железнодорожной станции (подъездных путях), наименование морского (речного) порта (если место нахождения товаров расположено на территории морского (речного) порта), номер свидетельства о включении в реестр владельцев складов временного хранения (таможенных складов, свободных складов, магазинов беспошлинной торговли, уполномоченных экономических операторов) либо номер разрешения на временное хранение товаров в месте временного хранения, указанном в части 1 статьи 90 Федерального закона от 3 августа 2018 г. N 289-ФЗ, либо номер приказа таможенного органа о создании зоны таможенного контроля)</td>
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
											<table class="framed">
												<tbody>
													<tr>
														<td class="framed" valign="top" width="50%">
															<table>
																<tbody>
																	<tr>
																		<td class="framed">Цель таможенного досмотра: </td>
																	</tr>
																</tbody>
															</table>
															<table class="framed">
																<tbody>
																	<tr>
																		<td>
																			<table>
																				<tbody>
																					<tr>
																						<td>[ <xsl:choose>
																								<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:InspGoal/ii:GoodsIdent='1' or ii:InspectionObject/ii:InspDetails/ii:InspGoal/ii:GoodsIdent='t' or ii:InspectionObject/ii:InspDetails/ii:InspGoal/ii:GoodsIdent='true'">
																									<span class="graphBold">х</span>
																								</xsl:when>
																								<xsl:otherwise>
																									<span class="graphBold">–</span>
																								</xsl:otherwise>
																							</xsl:choose> ] – 1 идентификация товаров</td>
																					</tr>
																					<tr>
																						<td>[ <xsl:choose>
																								<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:InspGoal/ii:SpotCheck='1' or ii:InspectionObject/ii:InspDetails/ii:InspGoal/ii:SpotCheck='t' or ii:InspectionObject/ii:InspDetails/ii:InspGoal/ii:SpotCheck='true'">
																									<span class="graphBold">х</span>
																								</xsl:when>
																								<xsl:otherwise>
																									<span class="graphBold">–</span>
																								</xsl:otherwise>
																							</xsl:choose> ] – 2 выборочная проверка</td>
																					</tr>
																					<tr>
																						<td>[ <xsl:choose>
																								<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:InspGoal/ii:OtherGoals='1' or ii:InspectionObject/ii:InspDetails/ii:InspGoal/ii:OtherGoals='t' or ii:InspectionObject/ii:InspDetails/ii:InspGoal/ii:OtherGoals='true'">
																									<span class="graphBold">х</span>
																								</xsl:when>
																								<xsl:otherwise>
																									<span class="graphBold">–</span>
																								</xsl:otherwise>
																							</xsl:choose> ] – 3 прочее </td>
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
																		<td class="framed">Объем таможенного досмотра: </td>
																	</tr>
																	<tr>
																		<td>
																			<table>
																				<tbody>
																					<tr>
																						<td class="framed">[ <xsl:choose>
																								<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:InspEffort/ii:EffortPercent='1'">
																									<span class="graphBold">х</span>
																								</xsl:when>
																								<xsl:otherwise>
																									<span class="graphBold">–</span>
																								</xsl:otherwise>
																							</xsl:choose> ] – 10% </td>
																						<td class="framed">[ <xsl:choose>
																								<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:InspEffort/ii:EffortPercent='2'">
																									<span class="graphBold">х</span>
																								</xsl:when>
																								<xsl:otherwise>
																									<span class="graphBold">–</span>
																								</xsl:otherwise>
																							</xsl:choose> ] – 50%</td>
																						<td class="framed">[ <xsl:choose>
																								<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:InspEffort/ii:EffortPercent='3'">
																									<span class="graphBold">х</span>
																								</xsl:when>
																								<xsl:otherwise>
																									<span class="graphBold">–</span>
																								</xsl:otherwise>
																							</xsl:choose> ] – 100%</td>
																					</tr>
																				</tbody>
																			</table>
																		</td>
																	</tr>
																	<tr>
																		<td class="framed">Объект таможенного досмотра: </td>
																	</tr>
																	<tr>
																		<td>
																			<table>
																				<tbody>
																					<tr>
																						<td>[ <xsl:choose>
																								<xsl:when test="ii:ActKind='1'">
																									<span class="graphBold">х</span>
																								</xsl:when>
																								<xsl:otherwise>
																									<span class="graphBold">–</span>
																								</xsl:otherwise>
																							</xsl:choose> ] – вся партия</td>
																					</tr>
																					<tr>
																						<td>№ <xsl:choose>
																								<xsl:when test="ii:InspectionObject/ii:InspGoods/ii:DTGoods and ii:ActKind!='1'">
																									<span class="value">
																										<xsl:for-each select="ii:InspectionObject/ii:InspGoods/ii:DTGoods">
																											<xsl:if test="position()!=1">, </xsl:if>
																											<xsl:apply-templates select="."/>
																										</xsl:for-each>
																									</span>
																								</xsl:when>
																								<xsl:otherwise>
																									<span class="graphBold">___</span>
																								</xsl:otherwise>
																							</xsl:choose> товара(ов) из партии, в отношении которого(ых) требуется проведение досмотра </td>
																					</tr>
																				</tbody>
																			</table>
																		</td>
																	</tr>
																	<tr>
																		<td class="framed">Допускается сокращенное содержание акта: </td>
																	</tr>
																	<tr>
																		<td>
																			<table>
																				<tbody>
																					<tr>
																						<td class="framed">[ <xsl:choose>
																								<xsl:when test="ii:ShortFormSign='1' or ii:ShortFormSign='true' ">
																									<span class="graphBold">х</span>
																								</xsl:when>
																								<xsl:otherwise>
																									<span class="graphBold">–</span>
																								</xsl:otherwise>
																							</xsl:choose> ] – да</td>
																						<td class="framed">[ <xsl:choose>
																								<xsl:when test="ii:ShortFormSign='0' or ii:ShortFormSign='false' ">
																									<span class="graphBold">х</span>
																								</xsl:when>
																								<xsl:otherwise>
																									<span class="graphBold">–</span>
																								</xsl:otherwise>
																							</xsl:choose> ] – нет</td>
																					</tr>
																				</tbody>
																			</table>
																		</td>
																	</tr>
																</tbody>
															</table>
														</td>
														<td class="framed" valign="top" width="50%">
															<table>
																<tbody>
																	<tr>
																		<td class="framed">Степень таможенного досмотра: </td>
																	</tr>
																</tbody>
															</table>
															<table>
																<tbody>
																	<tr>
																		<td>[ <xsl:choose>
																				<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:InspLavel[ii:WithdrWeight='1' or ii:WithdrWeight='2' or ii:WithdrWeight='4']">
																					<span class="graphBold">х</span>
																				</xsl:when>
																				<xsl:otherwise>
																					<span class="graphBold">–</span>
																				</xsl:otherwise>
																			</xsl:choose> ] – 1 взвешивание 
																				<xsl:choose>
																					<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:WithdrWeight='1'"> (полное)</xsl:when>
																					<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:WithdrWeight='2'"> (выборочное)</xsl:when>
																					<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:WithdrWeight='4'"> (любое)</xsl:when>
																				</xsl:choose>
																			</td>
																	</tr>
																	<tr>
																		<td>[ <xsl:choose>
																				<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:ReCountPack/ii:ReCount='1' or ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:ReCountPack/ii:ReCount='true'">
																					<span class="graphBold">х</span>
																				</xsl:when>
																				<xsl:otherwise>
																					<span class="graphBold">–</span>
																				</xsl:otherwise>
																			</xsl:choose> ] – 2 пересчет грузовых мест</td>
																	</tr>
																	<tr>
																		<td>[ <xsl:choose>
																				<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:ReCountPack/ii:WSelectOpenFlag='1' or ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:ReCountPack/ii:WSelectOpenFlag='true'">
																					<span class="graphBold">х</span>
																				</xsl:when>
																				<xsl:otherwise>
																					<span class="graphBold">–</span>
																				</xsl:otherwise>
																			</xsl:choose> ] – 2.1 с выборочным вскрытием</td>
																	</tr>
																	<tr>
																		<td>[ <xsl:choose>
																				<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:ReCountPack/ii:WFullOpenFlag='1' or ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:ReCountPack/ii:WFullOpenFlag='true'">
																					<span class="graphBold">х</span>
																				</xsl:when>
																				<xsl:otherwise>
																					<span class="graphBold">–</span>
																				</xsl:otherwise>
																			</xsl:choose> ] – 2.2 со вскрытием всех грузовых мест</td>
																	</tr>
																	<tr>
																		<td>[ <xsl:choose>
																				<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:ReCountItem/ii:ReCountGoods='1' or ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:ReCountItem/ii:ReCountGoods='true'">
																					<span class="graphBold">х</span>
																				</xsl:when>
																				<xsl:otherwise>
																					<span class="graphBold">–</span>
																				</xsl:otherwise>
																			</xsl:choose> ] – 3 пересчет количества предметов в грузовых местах:</td>
																	</tr>
																	<tr>
																		<td>[ <xsl:choose>
																				<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:ReCountItem/ii:SelectPackFlag='1' or ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:ReCountItem/ii:SelectPackFlag='true'">
																					<span class="graphBold">х</span>
																				</xsl:when>
																				<xsl:otherwise>
																					<span class="graphBold">–</span>
																				</xsl:otherwise>
																			</xsl:choose> ] – 3.1 выборочно</td>
																	</tr>
																	<tr>
																		<td>[ <xsl:choose>
																				<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:ReCountItem/ii:FullCountFlag='1' or ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:ReCountItem/ii:FullCountFlag='true'">
																					<span class="graphBold">х</span>
																				</xsl:when>
																				<xsl:otherwise>
																					<span class="graphBold">–</span>
																				</xsl:otherwise>
																			</xsl:choose> ] – 3.2 во всех</td>
																	</tr>
																	<tr>
																		<td>[ <xsl:choose>
																				<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:FeatureFinding">
																					<span class="graphBold">х</span>
																				</xsl:when>
																				<xsl:otherwise>
																					<span class="graphBold">–</span>
																				</xsl:otherwise>
																			</xsl:choose> ] – 4 измерение и определение характеристик товаров 
																			<xsl:choose>
																				<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:FeatureFinding[ii:FeatureFindingGoods='1' or ii:FeatureFindingGoods='true']">
																					(с частичной разборкой / <u>c полной разборкой</u>)
																				</xsl:when>
																				<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:FeatureFinding[ii:FeatureFindingGoodsPart='1' or ii:FeatureFindingGoodsPart='true']">
																					(<u>с частичной разборкой</u> / c полной разборкой)
																				</xsl:when>
																				<xsl:otherwise>(с частичной разборкой / c полной разборкой)</xsl:otherwise>
																			</xsl:choose>
																			</td>
																	</tr>
																	<tr>
																		<td>[ <xsl:choose>
																				<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:FeatureFinding[ii:NoTakeSampleFlag='1' or ii:NoTakeSampleFlag='true']">
																					<span class="graphBold">х</span>
																				</xsl:when>
																				<xsl:otherwise>
																					<span class="graphBold">–</span>
																				</xsl:otherwise>
																			</xsl:choose> ] – 4.1 без взятия проб и образцов</td>
																	</tr>
																	<tr>
																		<td>[ <xsl:choose>
																				<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:FeatureFinding[ii:WTakeSampleFlag='1' or ii:WTakeSampleFlag='true']">
																					<span class="graphBold">х</span>
																				</xsl:when>
																				<xsl:otherwise>
																					<span class="graphBold">–</span>
																				</xsl:otherwise>
																			</xsl:choose> ] – 4.2 с взятием проб и образцов</td>
																	</tr>
																	<tr>
																		<td>[ <xsl:choose>
																				<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:OtherLevel or ii:InspectionObject/ii:RiskProfile/ii:MeasurePrescription">
																					<span class="graphBold">х</span>
																				</xsl:when>
																				<xsl:otherwise>
																					<span class="graphBold">–</span>
																				</xsl:otherwise>
																			</xsl:choose> ] – 5 прочее <xsl:if test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:OtherLevel"> (<xsl:apply-templates select="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:OtherLevel"/>)</xsl:if>
																		</td>
																	</tr>
																	<tr>
																		<td style="padding-left: 1em;">
																			<xsl:for-each select="ii:InspectionObject/ii:RiskProfile/ii:MeasurePrescription">
																				<xsl:if test="position() != 1"><br/></xsl:if>
																				<xsl:apply-templates select="."/>
																			</xsl:for-each>
																		</td>
																	</tr>
																</tbody>
															</table>
														</td>
													</tr>
													<tr>
														<td colspan="2" class="delim_3">
															<br/>
														</td>
													</tr>
													<xsl:variable name="TSTKnonZeroCount" select="count(ii:InspectionObject/ii:InspDetails/ii:UseTSTK[ii:TSTKCode != '00'])"/>
													<tr>
														<td colspan="2">[ <xsl:choose>
																<xsl:when test="$TSTKnonZeroCount &gt; 0">
																	<span class="graphBold">х</span>
																</xsl:when>
																<xsl:otherwise>
																	<span class="graphBold">–</span>
																</xsl:otherwise>
															</xsl:choose> ] – с применением технических средств таможенного контроля: </td>
													</tr>
													<xsl:if test="$TSTKnonZeroCount &gt; 0">
														<xsl:for-each select="ii:InspectionObject/ii:InspDetails/ii:UseTSTK[ii:TSTKCode != '00']">
															<tr>
																<td colspan="2">
																	<xsl:value-of select="concat('1.', position(), ' ')"/>
																	<xsl:text> </xsl:text>
																	<xsl:apply-templates select="ii:TSTK"/>
																	<xsl:if test="ii:Comments">
																		<xsl:text> - </xsl:text>
																		<xsl:apply-templates select="ii:Comments"/>
																	</xsl:if>
																	<xsl:text> (</xsl:text><xsl:apply-templates select="ii:TSTKCode"/><xsl:text>)</xsl:text>
																</td>
															</tr>
															
															<!--tr>
																<td colspan="2">
																	<xsl:apply-templates select="ii:TSTKCode"/>
																	<xsl:if test="ii:Comments"> - <xsl:apply-templates select="ii:Comments"/>
																	</xsl:if>
																	<xsl:if test="position()!=last()">, </xsl:if>
																</td>
															</tr-->
														</xsl:for-each>
													</xsl:if>
													<tr>
														<td colspan="2" class="delim_3">
															<br/>
														</td>
													</tr>
													<tr>
														<td class="framed" colspan="2">[ <xsl:choose>
																<xsl:when test="$TSTKnonZeroCount = 0">
																	<span class="graphBold">х</span>
																</xsl:when>
																<xsl:otherwise>
																	<span class="graphBold">–</span>
																</xsl:otherwise>
															</xsl:choose> ] – без применения технических средств таможенного контроля </td>
													</tr>
													<tr>
														<td colspan="2" class="delim_3">
															<br/>
														</td>
													</tr>
													<tr>
														<td colspan="2">
															<table>
																<tbody>
																	<tr>
																		<td valign="top" width="37%">Применение средств идентификации: </td>
																		<td width="63%">
																			<table width="63%">
																				<tbody>
																					<xsl:choose>
																						<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:UseIdent">
																							<xsl:for-each select="ii:InspectionObject/ii:InspDetails/ii:UseIdent/ii:IdentUnit">
																								<tr>
																									<td class="value" width="37%">
																										<xsl:apply-templates select="ii:IdentDescription"/>
																									</td>
																									<td width="14%">в количестве</td>
																									<td class="value" width="9%">
																										<xsl:apply-templates select="ii:IdentQuantity"/>
																									</td>
																									<td width="3%">шт. </td>
																								</tr>
																								<tr>
																									<td class="delim_3" colspan="4">
																										<br/>
																									</td>
																								</tr>
																							</xsl:for-each>
																						</xsl:when>
																						<xsl:otherwise>__________ в количестве _________ шт. </xsl:otherwise>
																					</xsl:choose>
																				</tbody>
																			</table>
																		</td>
																	</tr>
																</tbody>
															</table>
														</td>
													</tr>
													<tr>
														<td colspan="2" class="delim_3">
															<br/>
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
											<br/>
										</td>
									</tr>
									<tr>
										<table>
											<tbody>
												<tr>
													<td align="center" width="30%">
														<xsl:apply-templates mode="date_text" select="ii:InstrIssue/ii:InstrDate"/>
														<xsl:text> </xsl:text>
													</td>
													<td width="15%"/>
													<td align="center" width="55%" class="value">
														<xsl:for-each select="ii:InstrIssue/ii:CustomsOfficer">
															<xsl:apply-templates select="cat_ru:PersonName"/>
															<!--xsl:if test="cat_ru:LNP"> (<xsl:apply-templates select="cat_ru:LNP"/>)</xsl:if-->
														</xsl:for-each>
													</td>
												</tr>
												<tr>
													<td align="center"/>
													<td/>
													<td align="center" class="graphLittle">(инициалы, фамилия должностного лица, принявшего решение о проведении таможенного досмотра) <br/>
													</td>
												</tr>
											</tbody>
										</table>
									</tr>
									<tr>
										<td class="delim_3">
											<br/>
											<br/>
											<br/>
										</td>
									</tr>
									<tr>
										<td>Время выдачи поручения <span class="value">
												<xsl:value-of select="substring(ii:InstrIssue/ii:InstrDate, 12, 2)"/>
											</span>  ч  <span class="value">
												<xsl:value-of select="substring(ii:InstrIssue/ii:InstrDate, 15, 2)"/>
											</span>  мин </td>
									</tr>
								</tbody>
							</table>
						</xsl:when>
						<xsl:otherwise>
							<h2>
								<!--xsl:choose>
							<xsl:when test="$Title">
								<xsl:value-of select="$Title"/>
							</xsl:when>
							<xsl:otherwise-->
								<xsl:choose>
									<xsl:when test="ii:FormSign='0'">Сообщение о необходимости проведения таможенного осмотра</xsl:when>
									<xsl:when test="ii:FormSign='1'">Сообщение о необходимости проведения таможенного досмотра</xsl:when>
									<xsl:when test="ii:FormSign='2'">Направление на наложение пломб и печатей</xsl:when>
									<xsl:otherwise>Поручение на проведение досмотра</xsl:otherwise>
								</xsl:choose>
								<!--/xsl:otherwise>
						</xsl:choose-->
							</h2>
							<table border="0" cellpadding="3" cellspacing="0" width="100%">
								<tbody>
									<tr>
										<td class="graphNo" colspan="2" style="width:180mm;">
											<xsl:choose>
												<xsl:when test="ii:FormSign='0'">Дата проведения осмотра </xsl:when>
												<xsl:when test="ii:FormSign='1'">Дата проведения досмотра </xsl:when>
												<xsl:when test="ii:FormSign='2'">Дата проведения наложения пломб и печатей </xsl:when>
												<xsl:otherwise>Дата проведения досмотра </xsl:otherwise>
											</xsl:choose>
											<xsl:apply-templates mode="russian_date" select="ii:InspectionDate"/>
											<br/>
											<xsl:if test="ii:InspectionTime">
												<xsl:choose>
													<xsl:when test="ii:FormSign='0'">Время, до которого должен быть проведен осмотр </xsl:when>
													<xsl:when test="ii:FormSign='1'">Время, до которого должен быть проведен досмотр </xsl:when>
													<xsl:when test="ii:FormSign='2'">Время, до которого должно быть проведено наложение пломб и печатей </xsl:when>
													<xsl:otherwise>Время, до которого должен быть проведен досмотр </xsl:otherwise>
												</xsl:choose>
												<xsl:apply-templates select="ii:InspectionDate" mode="russian_time"/>
											</xsl:if>
											<xsl:if test="ii:InspDecisionDate">
												<xsl:choose>
													<xsl:when test="ii:FormSign='0'">Дата и время принятия решения о проведении осмотра </xsl:when>
													<xsl:when test="ii:FormSign='1'">Дата и время принятия решения о проведении досмотра </xsl:when>
													<xsl:when test="ii:FormSign='2'">Дата и время принятия решения о наложении пломб и печатей </xsl:when>
													<xsl:otherwise>Дата и время принятия решения о проведении досмотра </xsl:otherwise>
												</xsl:choose>
												<xsl:apply-templates select="ii:InspDecisionDate" mode="russian_date"/>
												<xsl:text> </xsl:text>
												<xsl:apply-templates select="ii:InspDecisionDate" mode="russian_time"/>
											</xsl:if>
										</td>
									</tr>
									<tr>
										<td class="graph" colspan="2" style="width:180mm;">
											<span class="graphNo">
												<xsl:choose>
													<xsl:when test="ii:FormSign='0'">Должностные лица, назначенные на проведение таможенного осмотра: </xsl:when>
													<xsl:when test="ii:FormSign='1'">Должностные лица, назначенные на проведение таможенного досмотра: </xsl:when>
													<xsl:when test="ii:FormSign='2'">Должностные лица, назначенные на проведение наложения пломб и печатей: </xsl:when>
													<xsl:otherwise>Должностные лица, назначенные на проведение таможенного досмотра: </xsl:otherwise>
												</xsl:choose>
											</span> 
									<xsl:for-each select="ii:CustomsPersons">
												<xsl:apply-templates select="cat_ru:PersonName"/>
												<xsl:if test="cat_ru:LNP"> (<xsl:apply-templates select="cat_ru:LNP"/><xsl:text> </xsl:text><xsl:apply-templates select="cat_ru:CustomsCode"/>)</xsl:if>
												<xsl:if test="position()!=last()">, </xsl:if>
											</xsl:for-each>
										</td>
									</tr>
									<xsl:if test="ii:InstrNumber and ($FormSign=1 or ($FormSign=0 and ii:InstrNumber/cat_ru:GTDNumber!='000000'))">
										<tr>
											<td class="graphNo" style="width:120mm;">
										Регистрационный номер документа:
									</td>
											<td class="graph" style="width:60mm;">
												<xsl:apply-templates select="ii:InstrNumber/cat_ru:CustomsCode"/>
												<xsl:text> / </xsl:text>
												<xsl:apply-templates mode="russian_date_gtd" select="ii:InstrNumber/cat_ru:RegistrationDate"/>
												<xsl:text> / </xsl:text>
												<xsl:apply-templates select="ii:InstrNumber/cat_ru:GTDNumber"/>
											</td>
										</tr>
									</xsl:if>
									<tr>
										<td class="graphNo" style="width:120mm;">
											<xsl:choose>
												<xsl:when test="ii:FormSign='0'">Номер таможенного документа, по которому необходимо произвести осмотр товаров </xsl:when>
												<xsl:when test="ii:FormSign='1'">Номер таможенного документа, по которому необходимо произвести досмотр товаров </xsl:when>
												<xsl:when test="ii:FormSign='2'">Номер таможенного документа, по которому необходимо произвести наложение пломб и печатей </xsl:when>
												<xsl:otherwise>Номер таможенного документа, по которому необходимо произвести досмотр товаров </xsl:otherwise>
											</xsl:choose>
										</td>
										<td class="graph" style="width:60mm;">
											<xsl:apply-templates select="ii:DTNumber"/>
											<!--xsl:value-of select="ii:DTNumber/cat_ru:CustomsCode"/>
                           <xsl:text> / </xsl:text>
                           <xsl:call-template name="russian_date_gtd">
                              <xsl:with-param name="dateIn" select="ii:DTNumber/cat_ru:RegistrationDate"/>
                           </xsl:call-template>
                           <xsl:text> / </xsl:text>
                           <xsl:if test="ii:DTNumber/ii:AddNumber">
							   <xsl:choose>
									<xsl:when test="ii:DTNumber/ii:AddNumber = 'ЗВ'">В</xsl:when>
									<xsl:otherwise><xsl:value-of select="ii:DTNumber/ii:AddNumber"/></xsl:otherwise>
								</xsl:choose>
                           </xsl:if>
                           <xsl:value-of select="ii:DTNumber/cat_ru:GTDNumber"/-->
										</td>
									</tr>
									<tr>
										<td class="graph" colspan="2" style="width:180mm;">
									Дата создания документа:<xsl:apply-templates mode="russian_date" select="ii:InstrIssue/ii:InstrDate"/>
									Время создания документа <xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
											<xsl:apply-templates select="ii:InstrIssue/ii:InstrDate" mode="russian_time"/>
											<xsl:if test="ii:InstrIssue/ii:DecisionDate">
												<br/>
												<xsl:text>Дата и время утверждения документа </xsl:text>
												<xsl:apply-templates select="ii:InstrIssue/ii:DecisionDate" mode="russian_date"/>
												<xsl:text> </xsl:text>
												<xsl:apply-templates select="ii:InstrIssue/ii:DecisionDate" mode="russian_time"/>
											</xsl:if>
											<xsl:if test="ii:FormSign">
												<br/>
                           Форма контроля:<xsl:text> </xsl:text>
												<xsl:choose>
													<xsl:when test="ii:FormSign='0'">осмотр</xsl:when>
													<xsl:otherwise>досмотр</xsl:otherwise>
												</xsl:choose>
											</xsl:if>
										</td>
									</tr>
									<xsl:if test="ii:Declarant">
										<tr>
											<td class="graph" colspan="2" style="width:180mm;">
												<span class="graphNo">Декларант товаров</span>
												<xsl:apply-templates select="ii:Declarant"/>
											</td>
										</tr>
									</xsl:if>
									<tr>
										<td class="graph" colspan="2" style="width:180mm;">
											<span class="graphNo">
												<xsl:choose>
													<xsl:when test="ii:FormSign='0'">Объект осмотра: </xsl:when>
													<xsl:when test="ii:FormSign='1'">Объект досмотра: </xsl:when>
													<xsl:when test="ii:FormSign='2'">Объект наложения пломб и печатей: </xsl:when>
													<xsl:otherwise>Объект досмотра: </xsl:otherwise>
												</xsl:choose>
											</span>
											<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
											<xsl:if test="ii:InspectionObject/ii:ObjectType=1">
									 товар
									</xsl:if>
											<xsl:if test="ii:InspectionObject/ii:ObjectType=2">
									 транспортное средство
									</xsl:if>
											<br/>
											<span class="graphNo">Страна отправителя:</span>
											<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
											<xsl:if test="ii:InspectionObject/ii:ConsigCountryName">
												<xsl:apply-templates select="ii:InspectionObject/ii:ConsigCountryName"/>
											</xsl:if>
											<xsl:if test="ii:InspectionObject/ii:ConsigCountryCode">
												<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
										(<xsl:apply-templates select="ii:InspectionObject/ii:ConsigCountryCode"/>)
									</xsl:if>
											<xsl:if test="ii:InspectionObject/ii:DeliveryPlace">
												<br/>
												<span class="graphNo"> Место доставки: </span>
												<xsl:apply-templates select="ii:InspectionObject/ii:DeliveryPlace"/>
											</xsl:if>
											<br/>
											<span class="graphNo">Страна назначения:</span>
											<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
											<xsl:if test="ii:InspectionObject/ii:DelivCountryName">
												<xsl:apply-templates select="ii:InspectionObject/ii:DelivCountryName"/>
											</xsl:if>
											<xsl:if test="ii:InspectionObject/ii:DelivCountryCode">
												<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
										(<xsl:apply-templates select="ii:InspectionObject/ii:DelivCountryCode"/>)
									</xsl:if>
											<br/>
											<span class="graphNo">
												<xsl:choose>
													<xsl:when test="ii:FormSign='0'">Код таможенного органа осмотра: </xsl:when>
													<xsl:when test="ii:FormSign='1'">Код таможенного органа досмотра: </xsl:when>
													<xsl:when test="ii:FormSign='2'">Код таможенного органа наложения пломб и печатей: </xsl:when>
													<xsl:otherwise>Код таможенного органа досмотра: </xsl:otherwise>
												</xsl:choose>
											</span>
											<xsl:apply-templates select="ii:InspectionObject/ii:InspCustCode"/>
											<br/>
											<xsl:if test="ii:InspectionObject/ii:InspDescription">
												<span class="graphNo">Дополнительные сведения: </span>
												<xsl:for-each select="ii:InspectionObject/ii:InspDescription">
													<xsl:apply-templates select="."/>
													<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
												</xsl:for-each>
												<br/>
											</xsl:if>
										</td>
									</tr>
									<tr>
										<td class="graph" colspan="2" style="width:180mm;">
											<span class="graphNo">Сведения о лице, обладающем полномочиями в отношении товаров и (или) транспортных средств:</span>
											<xsl:if test="not(ii:InspectionObject/ii:PersonInspection)">
												<xsl:text> - </xsl:text>
											</xsl:if>
											<xsl:apply-templates select="ii:InspectionObject/ii:PersonInspection"/>
										</td>
									</tr>
									<xsl:if test="ii:InspectionObject/ii:InspTransportMeans">
										<tr>
											<td class="graph" colspan="2" style="width:180mm;">
												<br/>
												<span class="graphNo">Транспортные средства/контейнеры </span>
											</td>
										</tr>
										<xsl:if test="ii:InspectionObject/ii:InspTransportMeans/ii:TransportMeans">
											<tr>
												<td class="graph" colspan="2" style="width:180mm;">
													<span class="graphNo">Сведения о транспортном средстве: </span>
												</td>
											</tr>
											<xsl:if test="(ii:InspectionObject/ii:InspTransportMeans/ii:TransportMeans/cat_ru:TransportModeCode) or (ii:InspectionObject/ii:InspTransportMeans/ii:TransportMeans/cat_ru:TransportNationalityCode)">
												<tr>
													<td class="graph" colspan="2" style="width:180mm;">
														<table border="1" cellpadding="3" cellspacing="0" width="100%">
															<tbody>
																<tr>
																	<td align="center" class="graph" style="width:90mm;">Код вида транспортного средства по классификатору видов транспорта и транспортировки товаров</td>
																	<td align="center" class="graph" style="width:90mm;">Буквенный код страны принадлежности транспортных средств по классификатору стран мира</td>
																</tr>
																<tr>
																	<td align="center" class="graph">
																		<xsl:apply-templates select="ii:InspectionObject/ii:InspTransportMeans/ii:TransportMeans/cat_ru:TransportModeCode"/>
																	</td>
																	<td align="center" class="graph">
																		<xsl:apply-templates select="ii:InspectionObject/ii:InspTransportMeans/ii:TransportMeans/cat_ru:TransportNationalityCode"/>
																	</td>
																</tr>
															</tbody>
														</table>
													</td>
												</tr>
												<tr>
													<td colspan="2" height="15px"/>
												</tr>
											</xsl:if>
											<tr>
												<td class="graph" colspan="2" style="width:180mm;">
													<table border="1" cellpadding="3" cellspacing="0" width="100%">
														<tbody>
															<tr>
																<td align="center" class="graph" style="width:30mm;">Идентификатор (номер) транспортного средства</td>
																<td align="center" class="graph" style="width:30mm;">Код марки транспортного средства</td>
																<td align="center" class="graph" style="width:30mm;">Код транспортного средства</td>
																<td align="center" class="graph" style="width:30mm;">Код страны принадлежности транспортного средства</td>
																<!--td style="width:30mm;" class="graph" align="center">Признак транспортного средства (основное/прицепное)</td-->
															</tr>
															<xsl:for-each select="ii:InspectionObject/ii:InspTransportMeans/ii:TransportMeans/ii:TransportMean">
																<tr>
																	<td align="center" class="graph" style="width:30mm;">
																		<xsl:apply-templates select="cat_ru:TransportIdentifier"/>
																		<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
																	</td>
																	<td align="center" class="graph" style="width:30mm;">
																		<xsl:apply-templates select="cat_ru:TransportMarkCode"/>
																		<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
																	</td>
																	<td align="center" class="graph" style="width:30mm;">
																		<xsl:apply-templates select="cat_ru:TransportKindCode"/>
																		<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
																	</td>
																	<td align="center" class="graph" style="width:30mm;">
																		<xsl:apply-templates select="cat_ru:TransportMeansNationalityCode"/>
																		<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
																	</td>
																	<!--td style="width:30mm;" class="graph" align="center">
																<xsl:if test="cat_ru:TransportSign='true'">
															основное
															</xsl:if>
																<xsl:if test="cat_ru:TransportSign='false'"> прицепное</xsl:if>
															</td-->
																</tr>
															</xsl:for-each>
														</tbody>
													</table>
												</td>
											</tr>
										</xsl:if>
										<xsl:if test="ii:InspectionObject/ii:InspTransportMeans/ii:InspContainer">
											<tr>
												<td class="graph" colspan="2" style="width:180mm;">
													<span class="graphNo">Сведения о контейнерах: </span>
												</td>
											</tr>
											<tr>
												<td class="graph" colspan="2" style="width:180mm;">
													<table border="1" cellpadding="3" cellspacing="0" width="100%">
														<tbody>
															<tr>
																<td align="center" class="graph" style="width:90mm;">Номер (идентификатор) контейнера</td>
																<td align="center" class="graph" style="width:90mm;">Признак заполнения контейнера</td>
															</tr>
															<xsl:for-each select="ii:InspectionObject/ii:InspTransportMeans/ii:InspContainer">
																<tr>
																	<td align="center" class="graph" style="width:90mm;">
																		<xsl:apply-templates select="catESAD_cu:ContainerIdentificaror"/>
																	</td>
																	<td align="center" class="graph" style="width:90mm;">
																		<xsl:if test="catESAD_cu:FullIndicator=1">
																	Товар занимает весь контейнер.
																</xsl:if>
																		<xsl:if test="catESAD_cu:FullIndicator=2">
																	Товар занимает часть контейнера.
																</xsl:if>
																		<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
																	</td>
																</tr>
															</xsl:for-each>
														</tbody>
													</table>
												</td>
											</tr>
										</xsl:if>
									</xsl:if>
									<xsl:if test="ii:InspectionObject/ii:InspDocuments">
										<tr>
											<td class="graph" colspan="2" style="width:180mm;">
												<br/>
												<span class="graphNo">Сведения о документах: </span>
											</td>
										</tr>
										<tr>
											<td class="graph" colspan="2" style="width:180mm;">
												<table border="1" cellpadding="3" cellspacing="0" width="100%">
													<tbody>
														<tr>
															<td align="center" class="graph" style="width:80mm;">Наименование документа</td>
															<td align="center" class="graph" style="width:40mm;">Номер документа</td>
															<td align="center" class="graph" style="width:30mm;">Дата документа</td>
															<td align="center" class="graph" style="width:30mm;">Код вида документа</td>
														</tr>
														<xsl:for-each select="ii:InspectionObject/ii:InspDocuments">
															<tr>
																<td align="center" class="graph" style="width:80mm;">
																	<xsl:apply-templates select="cat_ru:PrDocumentName"/>
																	<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
																</td>
																<td align="center" class="graph" style="width:40mm;">
																	<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
																	<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
																</td>
																<td align="center" class="graph" style="width:30mm;">
																	<xsl:apply-templates mode="russian_date" select="cat_ru:PrDocumentDate"/>
																	<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
																</td>
																<td align="center" class="graph" style="width:30mm;">
																	<xsl:apply-templates select="RUScat_ru:DocKindCode"/>
																	<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
																</td>
															</tr>
														</xsl:for-each>
													</tbody>
												</table>
											</td>
										</tr>
									</xsl:if>
									<xsl:if test="ii:InspectionObject/ii:RiskProfile">
										<tr>
											<td class="graph" colspan="2">
												<span class="graphNo">Номер профиля риска: </span>
												<xsl:for-each select="ii:InspectionObject/ii:RiskProfile">
													<xsl:apply-templates select="ii:RiskProfileKind"/>/<xsl:apply-templates select="ii:CustomsCode"/>/<xsl:apply-templates mode="russian_date_gtd" select="ii:RegistryDate"/>/<xsl:apply-templates select="ii:SequenceNumber"/>
													<xsl:if test="ii:DescriptionMeasure">
									 /примечание к мере профиля риска: <xsl:apply-templates select="ii:DescriptionMeasure"/>
													</xsl:if>
													<xsl:if test="ii:MeasurePrescription"> Особенности применения меры по минимизации рисков: <xsl:apply-templates select="ii:MeasurePrescription"/>
													</xsl:if>
													<xsl:if test="position()!=last()">; </xsl:if>
												</xsl:for-each>
												<xsl:choose>
													<xsl:when test="(ii:ShortFormSign='1') or (ii:ShortFormSign='t') or (ii:ShortFormSign='true')"> - возможно составление описательной части АТДО в сокращенной форме.</xsl:when>
													<xsl:otherwise/>
												</xsl:choose>
											</td>
										</tr>
									</xsl:if>
									<xsl:if test="ii:InspectionObject/ii:PresenceNecessityList">
										<tr>
											<td class="graph" colspan="2">
												<span class="graphNo">
													<xsl:choose>
														<xsl:when test="ii:FormSign='0'">Перечень лиц, присутствие (участие) которых необходимо при (в) проведении таможенного осмотра: </xsl:when>
														<xsl:otherwise>Перечень лиц, присутствие (участие) которых необходимо при (в) проведении таможенного досмотра: </xsl:otherwise>
													</xsl:choose>
												</span>
												<xsl:for-each select="ii:InspectionObject/ii:PresenceNecessityList">
													<br/>Наименование таможенного органа (иного контролирующего органа/организации): <xsl:apply-templates select="ii:ControlOrganization"/>
													<br/>
													<xsl:for-each select="ii:ControlPerson">
														<xsl:apply-templates select="."/>
														<xsl:if test="ii:Contact">
		                        (контактные сведения:
		                        <xsl:for-each select="ii:Contact">
																<xsl:if test="cat_ru:Phone">тел.: <xsl:for-each select="cat_ru:Phone">
																		<xsl:apply-templates select="."/>
																		<xsl:if test="position()!=last()">,&#160;</xsl:if>
																	</xsl:for-each>
																</xsl:if>
																<xsl:if test="cat_ru:Fax">факс: <xsl:apply-templates select="cat_ru:Fax"/>&#160;</xsl:if>
																<xsl:if test="cat_ru:Telex">телекс: <xsl:apply-templates select="cat_ru:Telex"/>&#160;</xsl:if>
																<xsl:if test="cat_ru:E_mail">эл. почта: <xsl:for-each select="cat_ru:E_mail">
																		<xsl:apply-templates select="."/>
																		<xsl:if test="position()!=last()">,&#160;</xsl:if>
																	</xsl:for-each>
																</xsl:if>
															</xsl:for-each>)
		                        </xsl:if>
														<xsl:if test="position()!=last()">; </xsl:if>
													</xsl:for-each>
													<xsl:if test="position()!=last()">
														<br/>
													</xsl:if>
												</xsl:for-each>
											</td>
										</tr>
									</xsl:if>
									<tr>
										<td class="graph" colspan="2" style="width:180mm;">
											<br/>
											<span class="graphNo">Сведения о товарах: </span>
											<table border="1" cellpadding="3" cellspacing="0" width="100%">
												<tbody>
													<tr>
														<td align="center" class="graph" style="width:30mm;">Номер товара</td>
														<td align="center" class="graph" style="width:30mm;">Номер товара ДТ</td>
														<td align="center" class="graph" style="width:30mm;">Описание</td>
														<td align="center" class="graph" style="width:30mm;">Сопроводительный документ</td>
														<td align="center" class="graph" style="width:30mm;">Кол-во грузовых мест</td>
														<td align="center" class="graph" style="width:30mm;">Вес брутто (кг)</td>
														<td align="center" class="graph" style="width:30mm;">Вес нетто (кг)</td>
													</tr>
													<xsl:for-each select="ii:InspectionObject/ii:InspGoods">
														<tr>
															<td align="center" class="graph" style="width:30mm;">
																<xsl:apply-templates select="ii:GoodsNumeric"/>
															</td>
															<td align="center" class="graph" style="width:30mm;">
																<xsl:apply-templates select="ii:DTGoods"/>
															</td>
															<td align="center" class="graph" style="width:30mm;">
																<xsl:apply-templates select="ii:GoodsDescription"/>
															</td>
															<td align="center" class="graph" style="width:30mm;">
																<xsl:for-each select="ii:BillDoc/*">
																	<xsl:choose>
																		<xsl:when test="contains(local-name(.),'Date')">
																			<xsl:apply-templates mode="russian_date" select="."/>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:apply-templates select="."/>
																		</xsl:otherwise>
																	</xsl:choose>
																	<xsl:if test="position()!=last()">
																		<xsl:text> </xsl:text>
																	</xsl:if>
																</xsl:for-each>
															</td>
															<td align="center" class="graph" style="width:30mm;">
																<xsl:apply-templates select="ii:PakageQuantity"/>
															</td>
															<td align="center" class="graph" style="width:30mm;">
																<xsl:apply-templates select="ii:GrossWeightQuantity"/>
															</td>
															<td align="center" class="graph" style="width:30mm;">
																<xsl:apply-templates select="ii:NetWeightQuantity"/>
															</td>
														</tr>
													</xsl:for-each>
													<tr>
														<td class="graph" colspan="4">Всего:</td>
														<td align="center" class="graph" style="width:30mm;">
															<xsl:apply-templates select="ii:InspectionObject/ii:PakageQuantity"/>
														</td>
														<td align="center" class="graph" style="width:30mm;">
															<xsl:apply-templates select="ii:InspectionObject/ii:GrossWeightQuantity"/>
														</td>
														<td align="center" class="graph" style="width:30mm;">
															<xsl:apply-templates select="ii:InspectionObject/ii:NetWeightQuantity"/>
														</td>
													</tr>
												</tbody>
											</table>
										</td>
									</tr>
									<xsl:if test="ii:InspectionObject/ii:InspGoodsLocation">
										<tr>
											<td class="graph" colspan="2" style="width:180mm;">
												<br/>
												<span class="graphNo">Местонахождение товаров: </span>
											</td>
										</tr>
										<tr>
											<td class="graph" colspan="2" style="width:180mm;">
												<xsl:apply-templates select="ii:InspectionObject/ii:InspGoodsLocation"/>
											</td>
										</tr>
									</xsl:if>
									<tr>
										<td class="graph" colspan="2" style="width:180mm;">
											<br/>
											<xsl:if test="$FormSign=1">
												<span class="graphNo">
													<xsl:choose>
														<xsl:when test="ii:FormSign='0'">Сведения об особенностях осмотра </xsl:when>
														<xsl:when test="ii:FormSign='1'">Сведения об особенностях досмотра </xsl:when>
														<xsl:when test="ii:FormSign='2'">Сведения об особенностях наложения пломб и печатей </xsl:when>
														<xsl:otherwise>Сведения об особенностях досмотра </xsl:otherwise>
													</xsl:choose>
												</span>
											</xsl:if>
										</td>
									</tr>
									<xsl:if test="ii:FormSign != 2">
										<tr>
											<td class="graph" colspan="2" style="width:180mm;">
												<span class="graphNo">
													<xsl:choose>
														<xsl:when test="$FormSign='0'">Цель таможенного осмотра: </xsl:when>
														<xsl:otherwise>Цель досмотра: </xsl:otherwise>
													</xsl:choose>
												</span>
												<xsl:if test="(ii:InspectionObject/ii:InspDetails/ii:InspGoal/ii:GoodsIdent=1) or (ii:InspectionObject/ii:InspDetails/ii:InspGoal/ii:GoodsIdent='t') or (ii:InspectionObject/ii:InspDetails/ii:InspGoal/ii:GoodsIdent='true')">
												Идентификация товаров.
											</xsl:if>
												<xsl:if test="(ii:InspectionObject/ii:InspDetails/ii:InspGoal/ii:SpotCheck=1) or (ii:InspectionObject/ii:InspDetails/ii:InspGoal/ii:SpotCheck='t') or (ii:InspectionObject/ii:InspDetails/ii:InspGoal/ii:SpotCheck='true')">
												Выборочная проверка.
											</xsl:if>
												<xsl:if test="(ii:InspectionObject/ii:InspDetails/ii:InspGoal/ii:OtherGoals=1) or (ii:InspectionObject/ii:InspDetails/ii:InspGoal/ii:OtherGoals='t') or (ii:InspectionObject/ii:InspDetails/ii:InspGoal/ii:OtherGoals='true')">
												Прочее.
											</xsl:if>
												<xsl:for-each select="ii:InspectionObject/ii:InspDetails/ii:InspGoal/ii:GoalsDesc">
													<xsl:apply-templates select="."/>
													<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
												</xsl:for-each>
											</td>
										</tr>
									</xsl:if>
									<xsl:if test="$FormSign=0 and ii:InspectionObject/ii:InspGoods/ii:GoodsNumeric">
										<tr>
											<td class="graph" colspan="2" style="width:180mm;">
												<span class="graphNo">Номер(а) товара(ов): </span>
												<xsl:for-each select="ii:InspectionObject/ii:InspGoods">
													<xsl:if test="ii:GoodsNumeric">
														<xsl:if test="position()!=1">
															<xsl:text>, </xsl:text>
														</xsl:if>
														<xsl:apply-templates select="ii:GoodsNumeric"/>
													</xsl:if>
												</xsl:for-each>
											</td>
										</tr>
									</xsl:if>
									<xsl:if test="$FormSign=0 or $FormSign=1">
										<tr>
											<td class="graph" colspan="2" style="width:180mm;">
												<span class="graphNo">
													<xsl:choose>
														<xsl:when test="$FormSign=0">Объем осмотра: </xsl:when>
														<xsl:otherwise>Объем досмотра: </xsl:otherwise>
													</xsl:choose>
												</span>
												<xsl:if test="ii:InspectionObject/ii:InspDetails/ii:InspEffort/ii:EffortPercent=1">
												10%.
											</xsl:if>
												<xsl:if test="ii:InspectionObject/ii:InspDetails/ii:InspEffort/ii:EffortPercent=2">
												50%.
											</xsl:if>
												<xsl:if test="ii:InspectionObject/ii:InspDetails/ii:InspEffort/ii:EffortPercent=3">
												100%.
											</xsl:if>
											</td>
										</tr>
										<tr>
											<td class="graph" colspan="2" style="width:180mm;">
												<span class="graphNo">
													<xsl:choose>
														<xsl:when test="ii:FormSign='0'">Степень осмотра: </xsl:when>
														<xsl:when test="ii:FormSign='1'">Степень досмотра: </xsl:when>
														<xsl:when test="ii:FormSign='2'">Степень наложения пломб и печатей: </xsl:when>
														<xsl:otherwise>Степень досмотра: </xsl:otherwise>
													</xsl:choose>
												</span>
												<xsl:if test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:WithdrWeight=2">
												Выборочное взвешивание.
											</xsl:if>
												<xsl:if test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:WithdrWeight=1">
												Полное взвешивание.
											</xsl:if>
												<xsl:if test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:WithdrWeight=3">
												Без взвешивания.
											</xsl:if>
												<xsl:if test="(ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:OtherLevel=1) or (ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:OtherLevel='t') or (ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:OtherLevel='true')">
												Прочее.
											</xsl:if>
												<xsl:for-each select="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:LevelDescription">
													<xsl:apply-templates select="."/>
													<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
												</xsl:for-each>
											</td>
										</tr>
										<tr>
											<td class="graph" colspan="2" style="width:180mm;">
												<span class="graphNo">Пересчет грузовых мест: </span>
												<xsl:if test="(ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:ReCountPack/ii:ReCount=1) or (ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:ReCountPack/ii:ReCount='t') or (ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:ReCountPack/ii:ReCount='true')">
													<xsl:if test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:ReCountPack/ii:WSelectOpenFlag">
													с частичным вскрытием.
												</xsl:if>
													<xsl:if test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:ReCountPack/ii:WFullOpenFlag">
													со вскрытием всех грузовых мест.
												</xsl:if>
												</xsl:if>
											</td>
										</tr>
										<tr>
											<td class="graph" colspan="2" style="width:180mm;">
												<span class="graphNo">Пересчет количества предметов в грузовых местах: </span>
												<xsl:if test="(ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:ReCountItem/ii:ReCountGoods=1) or (ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:ReCountItem/ii:ReCountGoods='t') or (ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:ReCountItem/ii:ReCountGoods='true')">
													<xsl:if test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:ReCountItem/ii:SelectPackFlag">
													пересчет выборочно.
												</xsl:if>
													<xsl:if test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:ReCountItem/ii:FullCountFlag">
													пересчет во всех грузовых местах.
												</xsl:if>
												</xsl:if>
											</td>
										</tr>
										<tr>
											<td class="graph" style="width:180mm;" colspan="2">
							   [<xsl:choose>
													<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:FeatureFinding[ii:FeatureFindingGoods = '1' or ii:FeatureFindingGoods = 'true']">X</xsl:when>
													<xsl:otherwise> - </xsl:otherwise>
												</xsl:choose>]&#160;
												<span class="graphNo">
													<xsl:text>Измерение и определение характеристик товаров </xsl:text>
													<xsl:choose>
														<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:FeatureFinding[ii:FeatureFindingGoods='1' or ii:FeatureFindingGoods='true']">
															(с частичной разборкой / <u>c полной разборкой</u>): 
														</xsl:when>
														<xsl:when test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:FeatureFinding[ii:FeatureFindingGoodsPart='1' or ii:FeatureFindingGoodsPart='true']">
															(<u>с частичной разборкой</u> / c полной разборкой): 
														</xsl:when>
														<xsl:otherwise>(с частичной разборкой / c полной разборкой): </xsl:otherwise>
													</xsl:choose>
												</span>
												<xsl:if test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:FeatureFinding/ii:WTakeSampleFlag">
													Измерение и определение характеристик товаров со взятием проб и образцов.
												</xsl:if>
												<xsl:if test="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:FeatureFinding/ii:NoTakeSampleFlag">
													Измерение и определение характеристик товаров без взятия проб и образцов.
												</xsl:if>
											</td>
										</tr>
										<tr>
											<td class="graph" style="width:180mm;" colspan="2">
												<table border="0" style="width:190mm">
													<tbody>
														<tr>
															<td style="width:2mm">
																<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
															</td>
															<td class="graph10Bold" style="width:188mm">
											Применение ТСТК:
										</td>
														</tr>
														<xsl:for-each select="ii:InspectionObject/ii:InspDetails/ii:UseTSTK">
															<tr>
																<td colspan="2" class="graph">
																	<xsl:apply-templates select="ii:TSTKCode"/>
																	<xsl:if test="ii:TSTK"> - <xsl:apply-templates select="ii:TSTK"/>
																	</xsl:if>
																	<xsl:if test="ii:Comments"> - <xsl:apply-templates select="ii:Comments"/>
																	</xsl:if>
																	<xsl:if test="position()!=last()">, </xsl:if>
																</td>
															</tr>
														</xsl:for-each>
														<!--
														<xsl:for-each select="ii:InspectionObject/ii:InspDetails">
															<tr>
																<td align="left" class="normal2" style="width:8mm">[<xsl:if test="ii:UseTSTK/ii:TSTKCode= '01'">X</xsl:if>
																	<xsl:if test="not(ii:UseTSTK/ii:TSTKCode= '01')">–</xsl:if>]</td>
																<td class="graphMain" style="width:188mm">- 1 досмотровая рентгенотелевизионная техника:
													<xsl:if test="ii:UseTSTK[ii:TSTKCode= '01']/ii:Comments">
																		<u>
																			<xsl:for-each select="ii:UseTSTK[ii:TSTKCode= '01']/ii:Comments">
																				<xsl:apply-templates select="."/>
																			</xsl:for-each>
																		</u>
																	</xsl:if>
																</td>
															</tr>
															<tr>
																<td align="left" class="normal2" style="width:8mm">[<xsl:if test="ii:UseTSTK/ii:TSTKCode= '02'">X</xsl:if>
																	<xsl:if test="not(ii:UseTSTK/ii:TSTKCode= '02')">–</xsl:if>]</td>
																<td class="graphMain" style="width:188mm">- 2 флюороскопическая досмотровая техника:
														<xsl:if test="ii:UseTSTK[ii:TSTKCode= '02']/ii:Comments">
																		<u>
																			<xsl:for-each select="ii:UseTSTK[ii:TSTKCode= '02']/ii:Comments">
																				<xsl:apply-templates select="."/>
																			</xsl:for-each>
																		</u>
																	</xsl:if>
																</td>
															</tr>
															<tr>
																<td align="left" class="normal2" style="width:8mm">[<xsl:if test="ii:UseTSTK/ii:TSTKCode= '03'">X</xsl:if>
																	<xsl:if test="not(ii:UseTSTK/ii:TSTKCode= '03')">–</xsl:if>]</td>
																<td class="graphMain" style="width:188mm">- 3 инспекционно-досмотровые комплексы:
														<xsl:if test="ii:UseTSTK[ii:TSTKCode= '03']/ii:Comments">
																		<u>
																			<xsl:for-each select="ii:UseTSTK[ii:TSTKCode= '03']/ii:Comments">
																				<xsl:apply-templates select="."/>
																			</xsl:for-each>
																		</u>
																	</xsl:if>
																</td>
															</tr>
															<tr>
																<td align="left" class="normal2" style="width:8mm">[<xsl:if test="ii:UseTSTK/ii:TSTKCode= '04'">X</xsl:if>
																	<xsl:if test="not(ii:UseTSTK/ii:TSTKCode= '04')">–</xsl:if>]</td>
																<td class="graphMain" style="width:188mm">- 4 средства поиска:
														<xsl:if test="ii:UseTSTK[ii:TSTKCode= '04']/ii:Comments">
																		<u>
																			<xsl:for-each select="ii:UseTSTK[ii:TSTKCode= '04']/ii:Comments">
																				<xsl:apply-templates select="."/>
																			</xsl:for-each>
																		</u>
																	</xsl:if>
																</td>
															</tr>
															<tr>
																<td align="left" class="normal2" style="width:8mm">[<xsl:if test="ii:UseTSTK/ii:TSTKCode= '05'">X</xsl:if>
																	<xsl:if test="not(ii:UseTSTK/ii:TSTKCode= '05')">–</xsl:if>]</td>
																<td class="graphMain" style="width:188mm">- 5 средства нанесения и считывания специальных меток:
														<xsl:if test="ii:UseTSTK[ii:TSTKCode= '05']/ii:Comments">
																		<u>
																			<xsl:for-each select="ii:UseTSTK[ii:TSTKCode= '05']/ii:Comments">
																				<xsl:apply-templates select="."/>
																			</xsl:for-each>
																		</u>
																	</xsl:if>
																</td>
															</tr>
															<tr>
																<td align="left" class="normal2" style="width:8mm">[<xsl:if test="ii:UseTSTK/ii:TSTKCode= '06'">X</xsl:if>
																	<xsl:if test="not(ii:UseTSTK/ii:TSTKCode= '06')">–</xsl:if>]</td>
																<td class="graphMain" style="width:188mm">- 6 досмотровый инструмент:
														<xsl:if test="ii:UseTSTK[ii:TSTKCode= '06']/ii:Comments">
																		<u>
																			<xsl:for-each select="ii:UseTSTK[ii:TSTKCode= '06']/ii:Comments">
																				<xsl:apply-templates select="."/>
																			</xsl:for-each>
																		</u>
																	</xsl:if>
																</td>
															</tr>
															<tr>
																<td align="left" class="normal2" style="width:8mm">[<xsl:if test="ii:UseTSTK/ii:TSTKCode= '08'">X</xsl:if>
																	<xsl:if test="not(ii:UseTSTK/ii:TSTKCode= '08')">–</xsl:if>]</td>
																<td class="graphMain" style="width:188mm">- 8 технические средства подповерхностного зондирования:
														<xsl:if test="ii:UseTSTK[ii:TSTKCode= '08']/ii:Comments">
																		<u>
																			<xsl:for-each select="ii:UseTSTK[ii:TSTKCode= '08']/ii:Comments">
																				<xsl:apply-templates select="."/>
																			</xsl:for-each>
																		</u>
																	</xsl:if>
																</td>
															</tr>
															<tr>
																<td align="left" class="normal2" style="width:8mm">[<xsl:if test="ii:UseTSTK/ii:TSTKCode= '09'">X</xsl:if>
																	<xsl:if test="not(ii:UseTSTK/ii:TSTKCode= '09')">–</xsl:if>]</td>
																<td class="graphMain" style="width:188mm">- 9 технические средства идентификации:
														<xsl:if test="ii:UseTSTK[ii:TSTKCode= '09']/ii:Comments">
																		<u>
																			<xsl:for-each select="ii:UseTSTK[ii:TSTKCode= '09']/ii:Comments">
																				<xsl:apply-templates select="."/>
																			</xsl:for-each>
																		</u>
																	</xsl:if>
																</td>
															</tr>
															<tr>
																<td align="left" class="normal2" style="width:8mm">[<xsl:if test="ii:UseTSTK/ii:TSTKCode= '10'">X</xsl:if>
																	<xsl:if test="not(ii:UseTSTK/ii:TSTKCode= '10')">–</xsl:if>]</td>
																<td class="graphMain" style="width:188mm">- 10 химические средства идентификации:
														<xsl:if test="ii:UseTSTK[ii:TSTKCode= '10']/ii:Comments">
																		<u>
																			<xsl:for-each select="ii:UseTSTK[ii:TSTKCode= '10']/ii:Comments">
																				<xsl:apply-templates select="."/>
																			</xsl:for-each>
																		</u>
																	</xsl:if>
																</td>
															</tr>
															<tr>
																<td align="left" class="normal2" style="width:8mm">[<xsl:if test="ii:UseTSTK/ii:TSTKCode= '11'">X</xsl:if>
																	<xsl:if test="not(ii:UseTSTK/ii:TSTKCode= '11')">–</xsl:if>]</td>
																<td class="graphMain" style="width:188mm">- 11 технические средства документирования:
														<xsl:if test="ii:UseTSTK[ii:TSTKCode= '11']/ii:Comments">
																		<u>
																			<xsl:for-each select="ii:UseTSTK[ii:TSTKCode= '11']/ii:Comments">
																				<xsl:apply-templates select="."/>
																			</xsl:for-each>
																		</u>
																	</xsl:if>
																</td>
															</tr>
															<tr>
																<td align="left" class="normal2" style="width:8mm">[<xsl:if test="ii:UseTSTK/ii:TSTKCode= '12'">X</xsl:if>
																	<xsl:if test="not(ii:UseTSTK/ii:TSTKCode= '12')">–</xsl:if>]</td>
																<td class="graphMain" style="width:188mm">- 12 технические средства контроля носителей аудио- и видеоинформации:
														<xsl:if test="ii:UseTSTK[ii:TSTKCode= '12']/ii:Comments">
																		<u>
																			<xsl:for-each select="ii:UseTSTK[ii:TSTKCode= '12']/ii:Comments">
																				<xsl:apply-templates select="."/>
																			</xsl:for-each>
																		</u>
																	</xsl:if>
																</td>
															</tr>
															<tr>
																<td align="left" class="normal2" style="width:8mm">[<xsl:if test="ii:UseTSTK/ii:TSTKCode= '13'">X</xsl:if>
																	<xsl:if test="not(ii:UseTSTK/ii:TSTKCode= '13')">–</xsl:if>]</td>
																<td class="graphMain" style="width:188mm">- 13 технические средства таможенного контроля количественных и качественных показателей лесо- и пиломатериалов:
														<xsl:if test="ii:UseTSTK[ii:TSTKCode= '13']/ii:Comments">
																		<u>
																			<xsl:for-each select="ii:UseTSTK[ii:TSTKCode= '13']/ii:Comments">
																				<xsl:apply-templates select="."/>
																			</xsl:for-each>
																		</u>
																	</xsl:if>
																</td>
															</tr>
															<tr>
																<td align="left" class="normal2" style="width:8mm">[<xsl:if test="ii:UseTSTK/ii:TSTKCode= '14'">X</xsl:if>
																	<xsl:if test="not(ii:UseTSTK/ii:TSTKCode= '14')">–</xsl:if>]</td>
																<td class="graphMain" style="width:188mm">- 14 приборы взвешивания:
														<xsl:if test="ii:UseTSTK[ii:TSTKCode= '14']/ii:Comments">
																		<u>
																			<xsl:for-each select="ii:UseTSTK[ii:TSTKCode= '14']/ii:Comments">
																				<xsl:apply-templates select="."/>
																			</xsl:for-each>
																		</u>
																	</xsl:if>
																</td>
															</tr>
															<tr>
																<td align="left" class="normal2" style="width:8mm">[<xsl:if test="ii:UseTSTK/ii:TSTKCode= '15'">X</xsl:if>
																	<xsl:if test="not(ii:UseTSTK/ii:TSTKCode= '15')">–</xsl:if>]</td>
																<td class="graphMain" style="width:188mm">- 15 технические средства таможенного контроля делящихся и радиоактивных материалов и обеспечения радиационной безопасности:
														<xsl:if test="ii:UseTSTK[ii:TSTKCode= '15']/ii:Comments">
																		<u>
																			<xsl:for-each select="ii:UseTSTK[ii:TSTKCode= '15']/ii:Comments">
																				<xsl:apply-templates select="."/>
																			</xsl:for-each>
																		</u>
																	</xsl:if>
																</td>
															</tr>
															<tr>
																<td align="left" class="normal2" style="width:8mm; vertical-align: top;">[<xsl:if test="ii:UseTSTK/ii:TSTKCode= '16'">X</xsl:if>
																	<xsl:if test="not(ii:UseTSTK/ii:TSTKCode= '16')">–</xsl:if>]</td>
																<td class="graphMain" style="width:188mm">
															- 16 без применения технических средств таможенного контроля
															<xsl:if test="ii:UseTSTK[ii:TSTKCode= '16']/ii:Comments">
																<xsl:text>: </xsl:text>
																<u>
																	<xsl:for-each select="ii:UseTSTK[ii:TSTKCode= '16']/ii:Comments">
																		<xsl:apply-templates select="."/>
																	</xsl:for-each>
																</u>
															</xsl:if>
																</td>
															</tr>
														</xsl:for-each>
													-->
													</tbody>
												</table>
											</td>
										</tr>
										<xsl:if test="ii:VOIActNumber">
											<tr>
												<td class="graph" colspan="2" style="width:180mm;">
													<br/>
													<table border="0" style="width:190mm">
														<tr>
															<td class="graphNo" style="width:120mm;">Регистрационный номер акта осмотра с ИДК:</td>
															<td class="graph" style="width:60mm;">
																<xsl:for-each select="ii:VOIActNumber">
																	<xsl:apply-templates select="cat_ru:CustomsCode"/>
																	<xsl:text> / </xsl:text>
																	<xsl:apply-templates mode="russian_date_gtd" select="cat_ru:RegistrationDate"/>
																	<xsl:text> / </xsl:text>
																	<xsl:apply-templates select="cat_ru:GTDNumber"/>
																</xsl:for-each>
															</td>
														</tr>
													</table>
												</td>
											</tr>
										</xsl:if>
										<xsl:if test="ii:InspectionObject/ii:InspDetails/ii:UseIdent">
											<tr>
												<td class="graph" colspan="2" style="width:180mm;">
													<br/>
													<span class="graphNo">Применение средств идентификации: </span>
												</td>
											</tr>
											<tr>
												<td class="graph" colspan="2" style="width:180mm;">
													<table border="1" cellpadding="3" cellspacing="0" width="100%">
														<tbody>
															<tr>
																<td align="center" class="graph" style="width:90mm;">Описание средства идентификации</td>
																<td align="center" class="graph" style="width:90mm;">Количество средств идентификации</td>
															</tr>
															<xsl:for-each select="ii:InspectionObject/ii:InspDetails/ii:UseIdent/ii:IdentUnit">
																<tr>
																	<td align="center" class="graph" style="width:90mm;">
																		<xsl:apply-templates select="ii:IdentDescription"/>
																	</td>
																	<td align="center" class="graph" style="width:90mm;">
																		<xsl:apply-templates select="ii:IdentQuantity"/>
																		<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
																	</td>
																</tr>
															</xsl:for-each>
														</tbody>
													</table>
												</td>
											</tr>
										</xsl:if>
									</xsl:if>
									<tr>
										<td class="graph" colspan="2" style="width:180mm;">
											<br/>
											<span class="graphNo">Дата и время создания: </span>
											<xsl:apply-templates select="ii:InstrInfo/ii:InstrDate" mode="russian_date"/>
											<xsl:text> </xsl:text>
											<xsl:apply-templates select="ii:InstrInfo/ii:InstrDate" mode="russian_time"/>
										</td>
									</tr>
									<tr>
										<td class="graph" colspan="2" style="width:180mm;">
											<br/>
											<span class="graphNo">Должностное лицо: </span>
											<xsl:apply-templates select="ii:InstrInfo/ii:CustomsOfficer/cat_ru:PersonName"/>
											<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
											<xsl:apply-templates select="ii:InstrInfo/ii:CustomsOfficer/ii:PersonPost"/>
											<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
											<xsl:if test="ii:InstrInfo/ii:CustomsOfficer/cat_ru:LNP">
												ЛНП<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
												<xsl:apply-templates select="ii:InstrInfo/ii:CustomsOfficer/cat_ru:LNP"/>
											</xsl:if>
											<xsl:if test="ii:InstrInfo/ii:CustomsOfficer/cat_ru:CustomsCode">
												(код ТО<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
												<xsl:apply-templates select="ii:InstrInfo/ii:CustomsOfficer/cat_ru:CustomsCode"/>)
											</xsl:if>
										</td>
									</tr>
									<tr>
										<td class="graph" colspan="2" style="width:180mm;">
											<span class="graphNo">Таможенный орган: </span>
											<xsl:apply-templates select="ii:InstrInfo/ii:Customs/cat_ru:Code"/>
											<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
											<xsl:if test="ii:InstrInfo/ii:Customs/cat_ru:OfficeName">
												<xsl:apply-templates select="ii:InstrInfo/ii:Customs/cat_ru:OfficeName"/>
											</xsl:if>
										</td>
									</tr>
								</tbody>
							</table>
						</xsl:otherwise>
					</xsl:choose>
				</div>
				<xsl:if test="ii:DocType='1'">
					<div class="page">
						<div style="width: 100%" align="center">Дополнительный лист</div>
						<div style="width: 100%" align="center">
							<xsl:text>ПОРУЧЕНИЕ НА ДОСМОТР № </xsl:text>
							<xsl:apply-templates select="ii:InstrNumber/cat_ru:CustomsCode"/>
							<xsl:text> / </xsl:text>
							<xsl:apply-templates mode="russian_date_gtd" select="ii:InstrNumber/cat_ru:RegistrationDate"/>
							<xsl:text> / </xsl:text>
							<xsl:apply-templates select="ii:InstrNumber/cat_ru:GTDNumber"/>
						</div>
						<br/>
						<div>Документы (продолжение)</div>
						<xsl:for-each select="ii:InspectionObject/ii:InspDocuments">
							<div>
								<xsl:apply-templates select="cat_ru:PrDocumentName"/>
								<xsl:if test="cat_ru:PrDocumentDate">
									<xsl:text> от </xsl:text>
									<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
								</xsl:if>
								<xsl:if test="cat_ru:PrDocumentNumber">
									<xsl:text> № </xsl:text>
									<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
								</xsl:if>
							</div>
						</xsl:for-each>
						<br/>
						<div>Дополнительная информация о целях досмотра</div>
						<div><xsl:apply-templates select="ii:InspectionObject/ii:InspDetails/ii:InspGoal/ii:GoalsDesc"/></div>
						<br/>
						<div>Прочая информация</div>
						<div><xsl:apply-templates select="ii:InspectionObject/ii:InspDetails/ii:InspLavel/ii:OtherLevel"/></div>
						<br/>
						<div>Дополнительные сведения</div>
						<div><xsl:apply-templates select="ii:InspectionObject/ii:InspDescription"/></div>
						<xsl:if test="ii:InspectionObject/ii:InspGoods">
							<br/>
							<div>Товары:</div>
							<xsl:for-each select="ii:InspectionObject/ii:InspGoods">
								<xsl:apply-templates select="ii:GoodsDescription"/>
								<xsl:text>;</xsl:text>
								<br/>
							</xsl:for-each>
						</xsl:if>
					</div>
				</xsl:if>
				<!--div class="page" style="text-align:left;">
				<span class="graphNo">Примечание к мере профиля риска: </span><br/>
				<xsl:value-of select="ii:InspectionObject/ii:DescriptionMeasure"/>
            </div-->
			</body>
		</html>
	</xsl:template>
	<xsl:template match="*" mode="organization">
		<xsl:apply-templates select="cat_ru:OrganizationName"/>
		<br/>
		<xsl:apply-templates select="cat_ru:RFOrganizationFeatures"/>
	</xsl:template>
	<xsl:template match="*" mode="CustomsOffice">
		<xsl:value-of select="cat_ru:OfficeName"/>
		<xsl:if test="cat_ru:Code">
			<xsl:if test="cat_ru:OfficeName">
				<xsl:text> (</xsl:text>
				<xsl:value-of select="cat_ru:Code"/>
				<xsl:text>)</xsl:text>
			</xsl:if>
		</xsl:if>
	</xsl:template>
	<xsl:template match="ii:DTNumber">
		<xsl:apply-templates select="ii:DTRegNum"/>
		<xsl:apply-templates select="ii:ReestrNum"/>
		<xsl:apply-templates select="ii:OtherDoc"/>
	</xsl:template>
	<xsl:template match="ii:DTRegNum">
		<xsl:apply-templates select="cat_ru:CustomsCode"/>
		<xsl:text> / </xsl:text>
		<xsl:apply-templates mode="russian_date_gtd" select="cat_ru:RegistrationDate"/>
		<xsl:text> / </xsl:text>
		<xsl:if test="*[local-name() = 'AddNumber']">
			<xsl:choose>
				<xsl:when test="*[local-name() = 'AddNumber'] = 'ЗВ'">В</xsl:when>
				<xsl:otherwise>
					<xsl:apply-templates select="*[local-name() = 'AddNumber']"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:if>
		<xsl:apply-templates select="cat_ru:GTDNumber"/>
	</xsl:template>
	<xsl:template match="ii:ReestrNum">
		<xsl:apply-templates select="ii:CustomsCode"/>
		<xsl:text> / </xsl:text>
		<xsl:apply-templates mode="russian_date_gtd" select="ii:RegistrationDate"/>
		<xsl:text> / </xsl:text>
		<xsl:apply-templates select="ii:ReestrNumber"/>
		<xsl:if test="ii:MPO_Number">
			<xsl:text> номер МПО </xsl:text>
			<xsl:apply-templates select="ii:MPO_Number"/>
		</xsl:if>
		<xsl:if test="ii:HouseWaybill">
			<xsl:text>, номер индивидуальной накладной </xsl:text>
			<xsl:apply-templates select="ii:HouseWaybill"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="ii:OtherDoc">
		<xsl:apply-templates select="cat_ru:PrDocumentName"/>
		<xsl:if test="cat_ru:PrDocumentNumber">
			<xsl:text> № </xsl:text>
			<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
		</xsl:if>
		<xsl:if test="cat_ru:PrDocumentDate">
			<xsl:text> от </xsl:text>
			<xsl:apply-templates mode="russian_date" select="cat_ru:PrDocumentDate"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="ii:PersonInspection|ii:Declarant">
		<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
		<xsl:apply-templates select="./cat_ru:OrganizationName"/>
		<xsl:if test="./cat_ru:ShortName">
			<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
										(<xsl:value-of select="./cat_ru:ShortName"/>)
			<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:Address">
			<xsl:apply-templates select="cat_ru:Address"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:SubjectAddressDetails">
			<xsl:for-each select="RUScat_ru:SubjectAddressDetails">
				<xsl:apply-templates select="."/>
				<xsl:if test="position()!=last()">; </xsl:if>
			</xsl:for-each>
		</xsl:if>
		<br/>
		<xsl:if test="./cat_ru:RFOrganizationFeatures/cat_ru:OGRN">
										ОГРН 
										<xsl:apply-templates select="./cat_ru:RFOrganizationFeatures/cat_ru:OGRN"/>
		</xsl:if>
		<xsl:if test="./cat_ru:RFOrganizationFeatures/cat_ru:INN">
										ИНН 
										<xsl:apply-templates select="./cat_ru:RFOrganizationFeatures/cat_ru:INN"/>
		</xsl:if>
		<xsl:if test="./cat_ru:RFOrganizationFeatures/cat_ru:KPP">
										КПП 
										<xsl:apply-templates select="./cat_ru:RFOrganizationFeatures/cat_ru:KPP"/>
		</xsl:if>
		<br/>
		<xsl:if test="RUScat_ru:IdentityCard">
			<xsl:apply-templates select="RUScat_ru:IdentityCard"/>
			<br/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:RUAddressType -->
	<xsl:template match="RUScat_ru:SubjectAddressDetails">
		<xsl:choose>
			<xsl:when test="RUScat_ru:AddressText">
				<xsl:if test="RUScat_ru:AddressKindCode">
					<xsl:choose>
						<xsl:when test="RUScat_ru:AddressKindCode='1'">Адрес регистрации: </xsl:when>
						<xsl:when test="RUScat_ru:AddressKindCode='2'">Фактический адрес: </xsl:when>
						<xsl:when test="RUScat_ru:AddressKindCode='3'">Почтовый адрес: </xsl:when>
						<xsl:otherwise>(код вида адреса: <xsl:value-of select="RUScat_ru:AddressKindCode"/>) </xsl:otherwise>
					</xsl:choose>
				</xsl:if>
				<xsl:apply-templates select="RUScat_ru:AddressText"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:variable name="last">
					<!-- надо через переменную, т.к. смещение на невыводимые KLADR, AOGUID, AOID -->
					<xsl:choose>
						<xsl:when test="local-name(*[last()])='KLADR' or local-name(*[last()])='AOGUID' or local-name(*[last()])='AOID'">
							<xsl:choose>
								<xsl:when test="RUScat_ru:KLADR and RUScat_ru:AOGUID and RUScat_ru:AOID">
									<xsl:value-of select="count(*) - 3"/>
								</xsl:when>
								<xsl:when test="(not(RUScat_ru:KLADR) and RUScat_ru:AOGUID and RUScat_ru:AOID) or (RUScat_ru:KLADR and not(RUScat_ru:AOGUID) and RUScat_ru:AOID) or (RUScat_ru:KLADR and RUScat_ru:AOGUID and not(RUScat_ru:AOID)) ">
									<xsl:value-of select="count(*) - 2"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="count(*) - 1"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="count(*)"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:variable>
				<xsl:for-each select="*">
					<xsl:if test="local-name()='OKTMO'">ОКТМО: </xsl:if>
					<xsl:if test="local-name()='OKATO'"> ОКАТО: </xsl:if>
					<!--xsl:if test="local-name()='KLADR'">Код КЛАДР: </xsl:if>
					<xsl:if test="local-name()='AOGUID'">Глобальный ИД по ФИАС: </xsl:if>
					<xsl:if test="local-name()='AOID'">Уникальный ИД по ФИАС: </xsl:if-->
					<xsl:if test="local-name()='TerritoryCode'">Код единицы административно - территориального деления: </xsl:if>
					<xsl:if test="local-name()='PostOfficeBoxId'">Номер а/я: </xsl:if>
					<xsl:choose>
						<xsl:when test="local-name()='AddressKindCode'">
							<xsl:choose>
								<xsl:when test=".='1'">Адрес регистрации: </xsl:when>
								<xsl:when test=".='2'">Фактический адрес: </xsl:when>
								<xsl:when test=".='3'">Почтовый адрес: </xsl:when>
								<xsl:otherwise>(код вида адреса: <xsl:value-of select="."/>) </xsl:otherwise>
							</xsl:choose>
						</xsl:when>
						<xsl:when test="local-name()='CountryCode'">
							<xsl:if test="not(../RUScat_ru:CounryName)">
								<xsl:apply-templates select="."/>
								<xsl:if test="position()!=$last">, </xsl:if>
							</xsl:if>
						</xsl:when>
						<xsl:when test="local-name()='KLADR' or local-name()='AOGUID' or local-name()='AOID'">
							<!--в этом случае ничего не выводим-->
						</xsl:when>
						<xsl:otherwise>
							<xsl:apply-templates select="."/>
							<xsl:if test="position()!=$last">, </xsl:if>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:for-each>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="cat_ru:Address">
		<xsl:apply-templates/>
	</xsl:template>
	<xsl:template match="cat_ru:Address/*">
		<xsl:if test="preceding-sibling::*[1]">, </xsl:if>
		<xsl:value-of select="."/>
	</xsl:template>
	<xsl:template match="RUScat_ru:IdentityCard">
		<xsl:apply-templates select="RUScat_ru:IdentityCardCode"/>
		<xsl:apply-templates select="RUScat_ru:IdentityCardName"/>
		<xsl:apply-templates select="RUScat_ru:IdentityCardSeries"/>
		<xsl:apply-templates select="RUScat_ru:IdentityCardNumber"/>
		<xsl:if test="RUScat_ru:IdentityCardCode or RUScat_ru:IdentityCardName or RUScat_ru:IdentityCardSeries or RUScat_ru:IdentityCardNumber">
			<xsl:text>, </xsl:text>
		</xsl:if>
		<xsl:apply-templates mode="russian_date" select="RUScat_ru:IdentityCardDate"/>
		<xsl:apply-templates select="RUScat_ru:OrganizationName"/>
	</xsl:template>
	<xsl:template match="RUScat_ru:IdentityCard/*">
		<xsl:if test="preceding-sibling::*[1]">, </xsl:if>
		<xsl:value-of select="."/>
	</xsl:template>
	<xsl:template match="ii:InspGoodsLocation">
		<xsl:text>код ТО </xsl:text><xsl:apply-templates select="cat_ru:Code"/><xsl:text> </xsl:text><xsl:apply-templates select="cat_ru:OfficeName"/>
		<xsl:if test="catESAD_ru:InspAddress">
			<br/>
			<xsl:apply-templates select="catESAD_ru:InspAddress"/>
		</xsl:if>
		<xsl:if test="catESAD_ru:InspPlaceName">
			<br/>
			<xsl:apply-templates select="catESAD_ru:InspPlaceName"/>
		</xsl:if>
		<xsl:if test="catESAD_ru:InformationTypeCode">
			<br/>
			<xsl:choose>
				<xsl:when test="catESAD_ru:InformationTypeCode=11">Склад временного хранения</xsl:when>
				<xsl:when test="catESAD_ru:InformationTypeCode=21">ТС</xsl:when>
				<xsl:when test="catESAD_ru:InformationTypeCode=25">Свободный склад</xsl:when>
				<xsl:when test="catESAD_ru:InformationTypeCode=31">Склад получателя</xsl:when>
				<xsl:when test="catESAD_ru:InformationTypeCode=41">Склад хранения собственных товаров</xsl:when>
				<xsl:when test="catESAD_ru:InformationTypeCode=52">ТС</xsl:when>
				<xsl:when test="catESAD_ru:InformationTypeCode=60">Помещение(площадки) УЭО</xsl:when>
				<xsl:when test="catESAD_ru:InformationTypeCode=72">ЗТК</xsl:when>
				<xsl:when test="catESAD_ru:InformationTypeCode=80">ОЭЗ</xsl:when>
				<xsl:when test="catESAD_ru:InformationTypeCode=91">Адрес места хранения</xsl:when>
				<xsl:when test="catESAD_ru:InformationTypeCode=93">Отдельные помещения в местах международного почтового обмена</xsl:when>
				<xsl:when test="catESAD_ru:InformationTypeCode=99">Иное место ВХ</xsl:when>
				<xsl:otherwise>
					<xsl:apply-templates select="catESAD_ru:InformationTypeCode"/>
				</xsl:otherwise>
			</xsl:choose>
			<xsl:text> </xsl:text>
		</xsl:if>
		
		<xsl:if test="catESAD_ru:WarehousePlace">
			<br/>
			<xsl:text>свидетельство № </xsl:text> 
			<xsl:apply-templates select="catESAD_ru:WarehousePlace/catESAD_ru:CertificateNumber"/>
			<xsl:if test="catESAD_ru:WarehousePlace/catESAD_ru:CertificateDate">
				<xsl:text> от </xsl:text>
				<xsl:apply-templates mode="russian_date" select="catESAD_ru:WarehousePlace/catESAD_ru:CertificateDate"/>
			</xsl:if>
			<xsl:if test="catESAD_ru:WarehousePlace/catESAD_ru:CustomsOfficeID">
				<xsl:text> (ТО </xsl:text>
				<xsl:apply-templates select="catESAD_ru:WarehousePlace/catESAD_ru:CustomsOfficeID"/>
				<xsl:text>)</xsl:text>
			</xsl:if>
		</xsl:if>
		<!--xsl:if test="catESAD_ru:InspPlaceDesc">
			<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
			<xsl:for-each select="catESAD_ru:InspPlaceDesc">
				<xsl:apply-templates select="."/>
			</xsl:for-each>
		</xsl:if-->
	</xsl:template>
	<xsl:template match="catESAD_ru:InspAddress">
		<xsl:for-each select="*[local-name() != 'PostalCode']">
			<xsl:apply-templates select="."/>
			<xsl:if test="position()!=last()">
				<xsl:text>, </xsl:text>
			</xsl:if>
		</xsl:for-each>
	</xsl:template>
	<xsl:template match="ii:ControlOrganization">
		<!--<xsl:if test="cat_ru:OrganizationLanguage">
		Язык заполнения: 
		<xsl:value-of select="cat_ru:OrganizationLanguage"/><br/>
	</xsl:if>-->
		<xsl:apply-templates select="cat_ru:OrganizationName"/>
		<xsl:if test="cat_ru:ShortName">
			<xsl:if test="cat_ru:OrganizationName">(</xsl:if>
			<xsl:apply-templates select="cat_ru:ShortName"/>
			<xsl:if test="cat_ru:OrganizationName">)</xsl:if>
		</xsl:if>
		<br/>
		<xsl:choose>
			<xsl:when test="cat_ru:RFOrganizationFeatures">
				<xsl:apply-templates select="cat_ru:RFOrganizationFeatures"/>
			</xsl:when>
			<xsl:when test="cat_ru:RKOrganizationFeatures">
				<xsl:apply-templates select="cat_ru:RKOrganizationFeatures"/>
			</xsl:when>
			<xsl:when test="cat_ru:RBOrganizationFeatures">
				<xsl:apply-templates select="cat_ru:RBOrganizationFeatures"/>
			</xsl:when>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="cat_ru:RFOrganizationFeatures">
		<xsl:if test="cat_ru:OGRN">
			<span>ОГРН: <xsl:apply-templates select="cat_ru:OGRN"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:if test="cat_ru:INN">
			<span>ИНН: <xsl:apply-templates select="cat_ru:INN"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:if test="cat_ru:KPP">
			<span>	КПП: <xsl:apply-templates select="cat_ru:KPP"/>
			</span>
			<br/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="cat_ru:RBOrganizationFeatures">
		<xsl:if test="cat_ru:UNP">
			<span>УНП: <xsl:apply-templates select="cat_ru:UNP"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:if test="cat_ru:RBIdentificationNumber">
			<span>Идентификационный номер: <xsl:apply-templates select="cat_ru:RBIdentificationNumber"/>
			</span>
			<br/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="cat_ru:RKOrganizationFeatures">
		<xsl:if test="cat_ru:BIN">
			<span>БИН: <xsl:apply-templates select="cat_ru:BIN"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:if test="cat_ru:IIN">
			<span>ИИН: <xsl:apply-templates select="cat_ru:IIN"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:for-each select="cat_ru:ITN">
			<span>	
			ИТН: 
			<xsl:apply-templates select="cat_ru:CategoryCode"/>/<xsl:apply-templates select="cat_ru:KATOCode"/>/<xsl:apply-templates select="cat_ru:RNN"/>
				<xsl:if test="cat_ru:ITNReserv">/<xsl:apply-templates select="cat_ru:ITNReserv"/>
				</xsl:if>
			</span>
			<br/>
		</xsl:for-each>
	</xsl:template>
	<xsl:template match="ii:TransportMean">
		<xsl:apply-templates select="cat_ru:TransportIdentifier"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="cat_ru:TransportMeansNationalityCode"/>
	</xsl:template>
	<xsl:template match="*" mode="typeTS">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:variable name="val" select="."/>
			<xsl:choose>
				<xsl:when test="$NsiValues">
					<xsl:variable name="codeDesc" select="$NsiValues/TIPTS_S[@KOD = $val]/@NAME"/>
					<xsl:value-of select="substring-before($codeDesc, '&lt;')"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="$val"/>
				</xsl:otherwise>
			</xsl:choose>
		</element>
	</xsl:template>
	<xsl:template match="ii:ControlPerson">
		<!--ФИО, должность-->
		<xsl:apply-templates select="cat_ru:PersonSurname"/>
		<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
		<xsl:apply-templates select="cat_ru:PersonName"/>
		<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
		<xsl:apply-templates select="cat_ru:PersonMiddleName"/>
		<xsl:if test="cat_ru:PersonPost">, должность - <xsl:apply-templates select="cat_ru:PersonPost"/>
		</xsl:if>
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
				<xsl:text/>
				<xsl:value-of select="substring($dateIn,6,2)"/>
				<xsl:text/>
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
			<xsl:when test="substring($dateIn,14,1)=':' and substring($dateIn,17,1)=':'">
				<xsl:value-of select="substring($dateIn, 12, 5)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="*" mode="spaceSeparated">
		<xsl:if test="position() > 1">
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:apply-templates select="."/>
		<xsl:if test="position()!=last()">, </xsl:if>
	</xsl:template>
	<xsl:template match="//*[local-name()='InstrInspection']//*" priority="-1">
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
	<xsl:template match="*" mode="date_text">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="date_text">
				<xsl:with-param name="date" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template name="date_text">
		<xsl:param name="date"/>
		<table>
			<tbody align="center">
				<tr>
					<td width="2%" align="right">" </td>
					<td width="13%" class="value">
						<xsl:value-of select="substring($date,9,2)"/>
					</td>
					<td width="2%" align="left"> "</td>
					<td width="3%"> </td>
					<td width="58%" class="value">
						<xsl:variable name="month" select="substring($date, 6, 2)"/>
						<xsl:choose>
							<xsl:when test="$month=1">января</xsl:when>
							<xsl:when test="$month=2">февраля</xsl:when>
							<xsl:when test="$month=3">марта</xsl:when>
							<xsl:when test="$month=4">апреля</xsl:when>
							<xsl:when test="$month=5">мая</xsl:when>
							<xsl:when test="$month=6">июня</xsl:when>
							<xsl:when test="$month=7">июля</xsl:when>
							<xsl:when test="$month=8">августа</xsl:when>
							<xsl:when test="$month=9">сентября</xsl:when>
							<xsl:when test="$month=10">октября</xsl:when>
							<xsl:when test="$month=11">ноября</xsl:when>
							<xsl:when test="$month=12">декабря</xsl:when>
						</xsl:choose> 					
					</td>
					<td width="5%"> </td>
					<td width="2%" align="right">
						<xsl:choose>
							<xsl:when test="substring($date,1,2)">
								<xsl:value-of select="substring($date,1,2)"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:text>20</xsl:text>
							</xsl:otherwise>
						</xsl:choose>
					</td>
					<td width="9%" class="value" align="left">
						<xsl:value-of select="substring($date,3,2)"/>
					</td>
					<td width="4%"> </td>
					<td width="2%"> г. </td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
</xsl:stylesheet>
