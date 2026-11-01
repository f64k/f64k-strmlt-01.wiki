<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:ecdci="urn:customs.ru:Information:CustomsDocuments:ExpressCargoDeclarationCustomMarkIn:5.25.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<!-- Шаблон для типа ExpressCargoDeclarationCustomMarkInType -->
	<xsl:template match="ecdci:ExpressCargoDeclarationCustomMarkIn">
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
										<b>Внутренние отметки таможенного органа декларации на товары для экспресс-грузов/ пассажирской таможенной декларации для экспресс-грузов</b>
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
								<xsl:value-of select="cat_ru:DocumentID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="cat_ru:RefDocumentID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="cat_ru:RefDocumentID"/>
								</td>
							</tr>
						</table>
					</xsl:if-->
					<xsl:if test="ecdci:ApplicationRegNumber">
						<table>
							<tbody>
								<tr>
									<td class="annot graphMain" width="50%">
										<xsl:text>Регистрационный номер ДТЭГ / ПТДЭГ</xsl:text>
									</td>
									<td class="value grahpMain" width="50%">
										<xsl:apply-templates select="ecdci:ApplicationRegNumber" mode="GTDID"/>
									</td>
								</tr>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="ecdci:Consignment">
						<div class="title marg-top">Принятые решения по индивидуальным накладным</div>
					</xsl:if>
					<xsl:for-each select="ecdci:Consignment">
						<table class="bordered">
							<tbody>
								<tr>
									<td style="width:50%"/>
									<td style="width:50%">
										<br/>
									</td>
								</tr>
								<tr>
									<td class="annot graphMain" colspan="2" bgcolor="#D3D3D3">
										<xsl:if test="ecdci:IndividualWayBill/ecdci:ObjectOrdinal">
											<xsl:text>№ </xsl:text>
											<xsl:apply-templates select="ecdci:IndividualWayBill/ecdci:ObjectOrdinal"/>
										</xsl:if>
										<xsl:text>. Индивидуальная накладная </xsl:text>
										<xsl:apply-templates mode="doc" select="ecdci:IndividualWayBill"/>
										<xsl:if test="ecdci:IndividualWayBill/ecdci:ConsigneeName">
											<br/>
											<xsl:text>Получатель: </xsl:text>
											<xsl:apply-templates select="ecdci:IndividualWayBill/ecdci:ConsigneeName"/>
										</xsl:if>
									</td>
									<tr>
										<td class="annot graphMain">Принятое решение</td>
										<td class="value graphMain">
											<xsl:choose>
												<xsl:when test="ecdci:CurDecision/ecdci:DecisionCode='10'">
													<xsl:text>выпуск товаров без уплаты таможенных платежей</xsl:text>
												</xsl:when>
												<xsl:when test="ecdci:CurDecision/ecdci:DecisionCode='30'">
													<xsl:text>выпуск возвращаемых товаров разрешен</xsl:text>
												</xsl:when>
												<xsl:when test="ecdci:CurDecision/ecdci:DecisionCode='31'">
													<xsl:text>требуется уплата таможенных платежей</xsl:text>
												</xsl:when>
												<xsl:when test="ecdci:CurDecision/ecdci:DecisionCode='32'">
													<xsl:text>выпуск товаров разрешен, таможенные платежи уплачены</xsl:text>
												</xsl:when>
												<xsl:when test="ecdci:CurDecision/ecdci:DecisionCode='40'">
													<xsl:text>разрешение на отзыв</xsl:text>
												</xsl:when>
												<xsl:when test="ecdci:CurDecision/ecdci:DecisionCode='50'">
													<xsl:text>предварительное решение, выпуск разрешен без уплаты таможенных платежей</xsl:text>
												</xsl:when>
												<xsl:when test="ecdci:CurDecision/ecdci:DecisionCode='51'">
													<xsl:text>предварительное решение, выпуск с уплатой таможенных платежей</xsl:text>
												</xsl:when>
												<xsl:when test="ecdci:CurDecision/ecdci:DecisionCode='60'">
													<xsl:text>срок выпуска товаров приостановлен</xsl:text>
												</xsl:when>
												<xsl:when test="ecdci:CurDecision/ecdci:DecisionCode='61'">
													<xsl:text>срок приостановления срока выпуска товаров продлен</xsl:text>
												</xsl:when>
												<xsl:when test="ecdci:CurDecision/ecdci:DecisionCode='62'">
													<xsl:text>приостановление срока выпуска товаров отменено</xsl:text>
												</xsl:when>
												<xsl:when test="ecdci:CurDecision/ecdci:DecisionCode='70'">
													<xsl:text>продление срока выпуска</xsl:text>
												</xsl:when>
												<xsl:when test="ecdci:CurDecision/ecdci:DecisionCode='90'">
													<xsl:text>отказ в выпуске товаров</xsl:text>
												</xsl:when>
												<xsl:when test="ecdci:CurDecision/ecdci:DecisionCode='92'">
													<xsl:text>требуется таможенный контроль</xsl:text>
												</xsl:when>
												<xsl:otherwise>
													<xsl:apply-templates select="ecdci:CurDecision/ecdci:DecisionCode"/>
												</xsl:otherwise>
											</xsl:choose>
										</td>
									</tr>
									<tr>
										<td class="annot graphMain">Дата и время принятия решения</td>
										<td class="value graphMain">
											<xsl:apply-templates mode="russian_date" select="ecdci:CurDecision/ecdci:DecisionDate"/>
											<xsl:text> </xsl:text>
											<xsl:value-of select="substring(ecdci:CurDecision/ecdci:DecisionDate,12,8)"/>
										</td>
									</tr>
									<xsl:if test="ecdci:CurDecision/ecdci:ReasonCode">
										<tr>
											<td class="annot graphMain">Код причины отказа в выпуске</td>
											<td class="value graphMain">
												<xsl:apply-templates select="ecdci:CurDecision/ecdci:ReasonCode"/>
											</td>
										</tr>
									</xsl:if>
									<xsl:if test="ecdci:CurDecision/ecdci:Reason">
										<tr>
											<td class="annot graphMain">Описание причины отказа в выпуске</td>
											<td class="value graphMain">
												<xsl:apply-templates select="ecdci:CurDecision/ecdci:Reason"/>
											</td>
										</tr>
									</xsl:if>
									<xsl:if test="ecdci:CurDecision/ecdci:CustomsPerson">
										<tr>
											<td class="annot graphMain">Должностное лицо таможенного органа</td>
											<td class="value graphMain">
												<xsl:apply-templates select="ecdci:CurDecision/ecdci:CustomsPerson">
												</xsl:apply-templates>
											</td>
										</tr>
									</xsl:if>
								</tr>
								<xsl:if test="ecdci:CustomsMark">
									<tr>
										<td colspan="2">
											<br/>
										</td>
									</tr>
									<xsl:for-each select="ecdci:CustomsMark">
										<tr>
											<td class="annot graphMain" colspan="2" style="background-color: #eee;">
												<b>
													<xsl:text>Служебные отметки</xsl:text>
												</b>
											</td>
										</tr>
										<tr>
											<td class="annot graphMain">Обозначение графы</td>
											<td class="value graphMain">
												<xsl:apply-templates select="ecdci:GRNumber"/>
											</td>
										</tr>
										<tr>
											<td class="annot graphMain">Номер этапа</td>
											<td class="value graphMain">
												<xsl:apply-templates select="ecdci:StageMarkIdentifier"/>
											</td>
										</tr>
										<tr>
											<td class="annot graphMain">Тип примечания</td>
											<td class="value graphMain">
												<xsl:apply-templates select="ecdci:NoteMarkIdentifier"/>
											</td>
										</tr>
										<xsl:if test="ecdci:StageDescription">
											<tr>
												<td class="annot graphMain">Описание отметки</td>
												<td class="value graphMain">
													<xsl:apply-templates select="ecdci:StageDescription"/>
												</td>
											</tr>
										</xsl:if>
										<xsl:if test="ecdci:MarkDescription">
											<tr>
												<td class="annot graphMain">Служебная запись</td>
												<td class="value graphMain">
													<xsl:apply-templates select="ecdci:MarkDescription"/>
												</td>
											</tr>
										</xsl:if>
										<xsl:if test="ecdci:DocumentInfo">
											<tr>
												<td class="annot graphMain">Информация о документе</td>
												<td class="value graphMain">
													<xsl:apply-templates select="ecdci:DocumentInfo" mode="doc"/>
												</td>
											</tr>
										</xsl:if>
										<xsl:if test="ecdci:DeadlineReason">
											<tr>
												<td class="annot graphMain">Код основания продления срока выпуска товаров</td>
												<td class="value graphMain">
													<xsl:apply-templates select="ecdci:DeadlineReason"/>
												</td>
											</tr>
										</xsl:if>
										<xsl:if test="ecdci:Deadline">
											<tr>
												<td class="annot graphMain">Код основания продления срока выпуска товаров</td>
												<td class="value graphMain">
													<xsl:apply-templates mode="russian_date" select="ecdci:Deadline"/>
												</td>
											</tr>
										</xsl:if>
										<tr>
											<td class="annot graphMain">ФИО инспектора, заверившего запись</td>
											<td class="value graphMain">
												<xsl:apply-templates select="ecdci:PersonName"/>
											</td>
										</tr>
										<tr>
											<td class="annot graphMain">ЛНП инспектора, заверившего запись</td>
											<td class="value graphMain">
												<xsl:apply-templates select="ecdci:LNP"/>
											</td>
										</tr>
										<xsl:if test="ecdci:LNPCustomsCode">
											<tr>
												<td class="annot graphMain">Код таможенного органа, указанный на оттиске ЛНП</td>
												<td class="value graphMain">
													<xsl:apply-templates select="ecdci:LNPCustomsCode"/>
												</td>
											</tr>
										</xsl:if>
										<xsl:if test="ecdci:DateTimeInf">
											<tr>
												<td class="annot graphMain">Дата и время проставления отметки</td>
												<td class="value graphMain">
													<xsl:apply-templates mode="russian_date" select="ecdci:DateTimeInf"/>
													<xsl:text> </xsl:text>
													<xsl:value-of select="substring(ecdci:DateTimeInf, 12, 8)"/>
												</td>
											</tr>
										</xsl:if>
									</xsl:for-each>
								</xsl:if>
								<xsl:if test="ecdci:HistoryDecision">
									<tr>
										<td colspan="2">
											<br/>
										</td>
									</tr>
									<tr>
										<td class="annot graphMain" colspan="2">
											<b>
												<xsl:text>История принятых решений</xsl:text>
											</b>
										</td>
									</tr>
									<tr>
										<td colspan="2">
											<table>
												<tbody>
													<tr>
														<td class="title bordered">
															<xsl:text>Принятое решение</xsl:text>
														</td>
														<td class="title bordered">
															<xsl:text>Дата и время</xsl:text>
														</td>
														<td class="title bordered">
															<xsl:text>Код причины отказа в выпуске</xsl:text>
														</td>
														<td class="title bordered">
															<xsl:text>Описание причины отказа</xsl:text>
														</td>
														<td class="title bordered">
															<xsl:text>Должностное лицо ТО</xsl:text>
														</td>
													</tr>
													<xsl:for-each select="ecdci:HistoryDecision">
														<tr>
															<td class="annot bordered">
																<xsl:choose>
																	<xsl:when test="ecdci:DecisionCode='10'">
																		<xsl:text>выпуск товаров без уплаты таможенных платежей</xsl:text>
																	</xsl:when>
																	<xsl:when test="ecdci:DecisionCode='30'">
																		<xsl:text>выпуск возвращаемых товаров разрешен</xsl:text>
																	</xsl:when>
																	<xsl:when test="ecdci:DecisionCode='31'">
																		<xsl:text>требуется уплата таможенных платежей</xsl:text>
																	</xsl:when>
																	<xsl:when test="ecdci:DecisionCode='32'">
																		<xsl:text>выпуск товаров разрешен, таможенные платежи уплачены</xsl:text>
																	</xsl:when>
																	<xsl:when test="ecdci:DecisionCode='40'">
																		<xsl:text>разрешение на отзыв</xsl:text>
																	</xsl:when>
																	<xsl:when test="ecdci:DecisionCode='50'">
																		<xsl:text>предварительное решение, выпуск разрешен без уплаты таможенных платежей</xsl:text>
																	</xsl:when>
																	<xsl:when test="ecdci:DecisionCode='51'">
																		<xsl:text>предварительное решение, выпуск с уплатой таможенных платежей</xsl:text>
																	</xsl:when>
																	<xsl:when test="ecdci:DecisionCode='60'">
																		<xsl:text>срок выпуска товаров приостановлен</xsl:text>
																	</xsl:when>
																	<xsl:when test="ecdci:DecisionCode='61'">
																		<xsl:text>срок приостановления срока выпуска товаров продлен</xsl:text>
																	</xsl:when>
																	<xsl:when test="ecdci:DecisionCode='62'">
																		<xsl:text>приостановление срока выпуска товаров отменено</xsl:text>
																	</xsl:when>
																	<xsl:when test="ecdci:DecisionCode='70'">
																		<xsl:text>продление срока выпуска</xsl:text>
																	</xsl:when>
																	<xsl:when test="ecdci:DecisionCode='90'">
																		<xsl:text>отказ в выпуске товаров</xsl:text>
																	</xsl:when>
																	<xsl:when test="ecdci:DecisionCode='92'">
																		<xsl:text>требуется таможенный контроль</xsl:text>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:apply-templates select="ecdci:DecisionCode"/>
																	</xsl:otherwise>
																</xsl:choose>
															</td>
															<td class="annot bordered">
																<xsl:apply-templates mode="russian_date" select="ecdci:DecisionDate"/>
																<xsl:text> </xsl:text>
																<xsl:value-of select="substring(ecdci:DecisionDate,12,8)"/>
															</td>
															<td class="annot bordered">
																<xsl:apply-templates select="ecdci:ReasonCode"/>
															</td>
															<td class="annot bordered">
																<xsl:apply-templates select="ecdci:Reason"/>
															</td>
															<td class="annot bordered">
																<xsl:apply-templates select="ecdci:CustomsPerson">
																	<xsl:with-param name="wdth" select="$w"/>
																</xsl:apply-templates>
															</td>
														</tr>
													</xsl:for-each>
												</tbody>
											</table>
										</td>
									</tr>
								</xsl:if>
							</tbody>
						</table>
					</xsl:for-each>
				</div>
			</body>
		</html>
	</xsl:template>
	<xsl:template match="//*[local-name()='ExpressCargoDeclarationCustomMarkIn']//*" priority="-1">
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
	<!-- Шаблон для типа cat_ru:CustomsPersonType -->
	<xsl:template match="ecdci:CustomsPerson">
		<xsl:apply-templates select="cat_ru:PersonName"/>
		<xsl:if test="cat_ru:LNP">
			<xsl:text> (ЛНП: </xsl:text>
			<xsl:apply-templates select="cat_ru:LNP"/>
			<xsl:text>)</xsl:text>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа ecdci:WayBillType -->
	<xsl:template match="*" mode="doc">
		<!--xsl:value-of select="cat_ru:PrDocumentName"/-->
		<xsl:if test="cat_ru:PrDocumentNumber">
			<xsl:text> № </xsl:text>
			<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
		</xsl:if>
		<xsl:if test="cat_ru:PrDocumentDate">
			<xsl:text> от </xsl:text>
			<xsl:apply-templates mode="russian_date" select="cat_ru:PrDocumentDate"/>
		</xsl:if>
		<xsl:if test="ecdci:WayBillID">
			<xsl:text> (ID: </xsl:text>
			<xsl:apply-templates select="ecdci:WayBillID"/>
			<xsl:text>) </xsl:text>
		</xsl:if>
	</xsl:template>
	<xsl:template mode="GTDID" match="*">
		<xsl:apply-templates select="cat_ru:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:if test="cat_ru:RegistrationDate">
			<xsl:apply-templates mode="gtd_date" select="cat_ru:RegistrationDate"/>
			<xsl:text>/</xsl:text>
		</xsl:if>
		<xsl:apply-templates select="cat_ru:GTDNumber"/>
	</xsl:template>
	<xsl:template name="gtd_date">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>
				<xsl:value-of select="substring($dateIn,6,2)"/>
				<xsl:value-of select="substring($dateIn,3,2)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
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
	<xsl:template match="*" mode="gtd_date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="gtd_date">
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
</xsl:stylesheet>
