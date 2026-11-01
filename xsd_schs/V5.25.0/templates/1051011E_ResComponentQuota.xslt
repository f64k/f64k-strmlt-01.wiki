<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:recqu="urn:customs.ru:Information:CustomsDocuments:ResComponentQuota:5.24.0">
	<!-- Шаблон для типа ResComponentQuotaType -->
	<xsl:template match="recqu:ResComponentQuota">
		<xsl:param name="w" select="267"/>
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
				  width: 267mm;
				  width: 100%;        
                  margin: 10px auto;
                  margin-top: 6pt;
                  margin-bottom: 6pt;
                  padding: 5mm;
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
                  /*td.value.graphMain
                  {
                  vertical-align:bottom;
                  }*/
                  
                </style>
			</head>
			<body>
				<div class="page">
					<table>
						<tbody width="100%">
							<tr>
								<td align="center" class="title">
									<font size="4">
										<b>Результат резервирования/списания/аннулирования квоты или остаток по компонентам товаров в несобранном виде</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<!--<table>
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
					</xsl:if>-->
					<table>
						<tbody width="100%">
							<tr>
								<td class="annot graphMain" style="width:50%">Тип документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:choose>
										<xsl:when test="recqu:DocType='0'">
											<xsl:text>результат резервирования поставки компонентов товара</xsl:text>
										</xsl:when>
										<xsl:when test="recqu:DocType='1'">
											<xsl:text>результат списания поставки компонентов товара</xsl:text>
										</xsl:when>
										<xsl:when test="recqu:DocType='2'">
											<xsl:text>результат аннулирования списания поставки компонентов товара</xsl:text>
										</xsl:when>
										<xsl:when test="recqu:DocType='3'">
											<xsl:text>остаток по всем компонентам товара</xsl:text>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="recqu:DocType"/>
										</xsl:otherwise>
									</xsl:choose>
								</td>
							</tr>
						</tbody>
					</table>
					<table>
						<tbody width="100%">
							<tr>
								<td class="annot graphMain" style="width:50%">Дата и время результата</td>
								<td class="value graphMain" style="width:50%">
									<xsl:call-template name="russian_date">
										<xsl:with-param select="recqu:ResDateTime" name="dateIn"/>
									</xsl:call-template>
									<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
									<xsl:value-of select="substring(recqu:ResDateTime,12,8)"/>
								</td>
							</tr>
						</tbody>
					</table>
					<xsl:if test="recqu:GTDID">
						<table>
							<tbody width="100%">
								<tr>
									<td class="annot graphMain" style="width:50%">Номер ДТ</td>
									<td class="value graphMain" style="width:50%">
										<xsl:apply-templates mode="GTDID" select="recqu:GTDID"/>
									</td>
								</tr>
							</tbody>
						</table>
					</xsl:if>
					<table>
						<tbody width="100%">
							<tr>
								<td class="annot graphMain" style="width:50%">Результат действия</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="recqu:ResultCode"/>
									<!-- нужно отображение только самого кода -->
									<!--xsl:choose>
										<xsl:when test="recqu:ResultCode='0'">успешно</xsl:when>
										<xsl:when test="recqu:ResultCode='1'">ошибка выполнения</xsl:when>
										<xsl:when test="recqu:ResultCode='2'">решение не найдено</xsl:when>
										<xsl:when test="recqu:ResultCode='3'">решение не действует</xsl:when>
										<xsl:when test="recqu:ResultCode='4'">несоответствие товара решению</xsl:when>
										<xsl:when test="recqu:ResultCode='5'">критичные несоответствия в компонентах</xsl:when>
										<xsl:when test="recqu:ResultCode='6'">квота отсутствует</xsl:when>
										<xsl:when test="recqu:ResultCode='7'">требуется решение инспектора (товар или компонент)</xsl:when>
										<xsl:when test="recqu:ResultCode='8'">при подаче ДТ с ЗПК, ППК есть остатки</xsl:when>
										<xsl:otherwise><xsl:value-of select="recqu:ResultCode"/></xsl:otherwise>
									</xsl:choose-->
								</td>
							</tr>
						</tbody>
					</table>
					<xsl:if test="recqu:ResultDescription">
						<table>
							<tbody width="100%">
								<tr>
									<td class="annot graphMain" style="width:50%">Текстовое описание ошибки</td>
									<td class="value graphMain" style="width:50%">
										<xsl:value-of select="recqu:ResultDescription"/>
									</td>
								</tr>
							</tbody>
						</table>
					</xsl:if>
					<div class="title marg-top">Решения о классификации товара в несобранном или разобранном виде </div>
					<xsl:for-each select="recqu:ClassificationDecision">
						<!--div class="title marg-top" align="center">№ <xsl:value-of select="position()"/></div-->
						<xsl:if test="recqu:GoodsNumber">
							<table>
								<tbody width="100%">
									<tr>
										<td class="annot graphMain" style="width:50%">Номер товара в ДТ</td>
										<td class="value graphMain" style="width:50%">
											<xsl:apply-templates select="recqu:GoodsNumber"/>
										</td>
									</tr>
								</tbody>
							</table>
						</xsl:if>
						<xsl:if test="recqu:ClassDecNum">
							<table>
								<tbody width="100%">
									<tr>
										<td class="annot graphMain" style="width:50%">Номер решения</td>
										<td class="value graphMain" style="width:50%">
											<xsl:apply-templates mode="docBase" select="recqu:ClassDecNum"/>
										</td>
									</tr>
								</tbody>
							</table>
						</xsl:if>
						<table>
							<tbody width="100%">
								<tr>
									<td class="annot graphMain" style="width:50%">Признак нахождения решения в БД</td>
									<td class="value graphMain" style="width:50%">
										<xsl:choose>
											<xsl:when test="recqu:FoundDecNum='true' or recqu:FoundDecNum='1'">
												<xsl:text>ДА</xsl:text>
											</xsl:when>
											<xsl:when test="recqu:FoundDecNum='false' or recqu:FoundDecNum='0'">
												<xsl:text>НЕТ</xsl:text>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="recqu:FoundDecNum"/>
											</xsl:otherwise>
										</xsl:choose>
									</td>
								</tr>
							</tbody>
						</table>
						<xsl:if test="recqu:CompareRes">
							<div class="title marg-top">Результаты контроля товара</div>
							<table>
								<tbody>
									<tr align="center" class="title">
										<td class="graphMain bordered">Результат контроля</td>
										<td class="graphMain bordered">Код критерия</td>
										<td class="graphMain bordered">Наименование критерия</td>
										<td class="graphMain bordered">Комментарии</td>
									</tr>
									<xsl:for-each select="recqu:CompareRes">
										<tr align="center" class="annot">
											<td class="graphMain bordered">
												<xsl:choose>
													<xsl:when test="recqu:InspResCode='1'">соответствует</xsl:when>
													<xsl:when test="recqu:InspResCode='2'">не соответствует</xsl:when>
													<xsl:when test="recqu:InspResCode='3'">требуется решение инспектора</xsl:when>
													<xsl:otherwise><xsl:apply-templates select="recqu:InspResCode"/></xsl:otherwise>
												</xsl:choose>
											</td>
											<td class="graphMain bordered">
												<xsl:apply-templates select="recqu:Item"/>
											</td>
											<td class="graphMain bordered">
												<xsl:apply-templates select="recqu:ItemName"/>
											</td>
											<td class="graphMain bordered">
												<xsl:apply-templates select="recqu:Comments"/>
											</td>
										</tr>
									</xsl:for-each>
								</tbody>
							</table>
						</xsl:if>
						<xsl:if test="recqu:Components">
							<div class="title marg-top">Сведения о компонентах</div>
							<table style="table-layout:fixed;">
								<tbody width="100%">
									<tr style="height: 0;">
										<td width="3%"></td>
										<td width="5%" ></td>
										<td width="10%"></td>
										<td width="30%"></td>
										<td></td>
										<td></td>
										<td></td>
										<td></td>
										<td></td>
										<td></td>
										<td width="12%"></td>
										
									</tr>
									<tr align="center" class="title" valign="top">
										<td class="graphMain bordered" rowspan="2">№ п/п</td>
										<td class="graphMain bordered" rowspan="2">Признак нахождения компонента в БД</td>
										<td class="graphMain bordered" colspan="2">Результат сверки наименования компонента</td>
										<td class="graphMain bordered" rowspan="2">Номер компонента</td>
										<td class="graphMain bordered" rowspan="2">Вес в кг</td>
										<td class="graphMain bordered" rowspan="2">Количество</td>
										<td class="graphMain bordered" rowspan="2">Остаток в кг</td>
										<td class="graphMain bordered" rowspan="2">Остаток в ЕИ</td>
										<td class="graphMain bordered" rowspan="2">Признак несовпадения ЕИ</td>
										<td class="graphMain bordered" rowspan="2">ДТ, по которым производились списания</td>
									</tr>
									<tr align="center" class="title" valign="top">
										<td class="graphMain bordered" style="width: 5%; max-width: 5%;">Результат контроля</td>
										<td class="graphMain bordered">Наименование</td>
									</tr>
									<xsl:for-each select="recqu:Components">
										<xsl:sort select="recqu:Number" order="ascending" data-type="number"/>
										<tr align="center" class="annot" valign="top" style="font-size: 11pt;">
											<td class="graphMain bordered" style=" font-size: 10pt;">
												<xsl:value-of select="recqu:Number"/>
											</td>
											<td class="graphMain bordered" style=" font-size: 10pt;">
												<xsl:choose>
													<xsl:when test="recqu:FoundComp='true' or recqu:FoundComp='1'">
														<xsl:text>ДА</xsl:text>
													</xsl:when>
													<xsl:when test="recqu:FoundComp='false' or recqu:FoundComp='0'">
														<xsl:text>НЕТ</xsl:text>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="recqu:FoundComp"/>
													</xsl:otherwise>
												</xsl:choose>
											</td>
											<xsl:variable name="color">
												<xsl:choose>
													<xsl:when test="recqu:CompareCompName/recqu:InspResCode != 0">red</xsl:when>
													<xsl:otherwise>black</xsl:otherwise>
												</xsl:choose>
											</xsl:variable>
											<td class="graphMain bordered" align="left" style="color:{$color}; padding-left: 5px; font-size: 10pt;">
												<xsl:if test="recqu:CompareCompName">
													<xsl:apply-templates select="recqu:CompareCompName/recqu:InspResCode"/>&#160;<xsl:text>-</xsl:text>&#160;<xsl:choose>
														<xsl:when test="recqu:CompareCompName/recqu:InspResCode = 0">соответствует</xsl:when>
														<xsl:when test="recqu:CompareCompName/recqu:InspResCode = 1">не соответствует</xsl:when>
														<xsl:when test="recqu:CompareCompName/recqu:InspResCode = 2">требуется решение инспектора</xsl:when>
													</xsl:choose>
												</xsl:if>
											</td>
											<td class="graphMain bordered" align="left" style="padding-left: 5px;word-wrap: break-word;word-break: break-all;white-space: normal; font-size: 10pt;">
												<xsl:apply-templates select="recqu:CompareCompName/recqu:CompName"/>
											</td>
											<td class="graphMain bordered" align="right" style="padding-right: 5px; font-size: 10pt;">
												<xsl:value-of select="recqu:IDNumber"/>
											</td>
											<td class="graphMain bordered" align="right" style="padding-right: 5px; font-size: 10pt;">
												<xsl:value-of select="translate(recqu:KGWeight, '.', ',')"/>
											</td>
											<td class="graphMain bordered" align="right" style="padding-right: 5px; font-size: 10pt;">
												<xsl:if test="recqu:SupplementaryQuantity">
													<xsl:apply-templates mode="SupplementaryQuantity" select="recqu:SupplementaryQuantity"/>
												</xsl:if>
											</td>
											<td class="graphMain bordered" align="right" style="padding-right: 5px; font-size: 10pt;">
												<xsl:value-of select="translate(recqu:BalanceWeight, '.', ',')"/>
											</td>
											<td class="graphMain bordered" align="right" style="padding-right: 5px; font-size: 10pt;">
												<xsl:if test="recqu:BalanceQuantity">
													<xsl:apply-templates mode="SupplementaryQuantity" select="recqu:BalanceQuantity"/>
												</xsl:if>
											</td>
											<td class="graphMain bordered" style=" font-size: 10pt;">
												<xsl:choose>
													<xsl:when test="recqu:IndQuantity='true' or recqu:IndQuantity='1'">
														<xsl:text>ДА</xsl:text>
													</xsl:when>
													<xsl:when test="recqu:IndQuantity='false' or recqu:IndQuantity='0'">
														<xsl:text>НЕТ</xsl:text>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="recqu:IndQuantity"/>
													</xsl:otherwise>
												</xsl:choose>
											</td>
											<td class="graphMain bordered" align="left" style="padding-left: 1px; font-size: 7.5pt;">
												<xsl:for-each select="recqu:GTDID">
													<xsl:apply-templates mode="GTDID" select="."/>
													<xsl:if test="position()!=last()">
														<xsl:text>,</xsl:text>
													</xsl:if>
													<br/>
												</xsl:for-each>
											</td>
										</tr>
									</xsl:for-each>
								</tbody>
							</table>
						</xsl:if>
						<xsl:if test="recqu:Components/recqu:CompareRes">
							<div class="title marg-top">Результаты контроля компонента</div>
							<table>
								<tbody>
									<tr align="center" class="title">
										<td class="graphMain bordered">№ п/п компонента</td>
										<td class="graphMain bordered">Результат контроля</td>
										<td class="graphMain bordered">Код критерия</td>
										<td class="graphMain bordered">Наименование критерия</td>
										<td class="graphMain bordered">Комментарии</td>
									</tr>
									<xsl:for-each select="recqu:Components/recqu:CompareRes">
										<xsl:sort select="../recqu:Number" order="ascending" data-type="number"/>
										<tr align="center" class="annot">
											<td class="graphMain bordered">
												<xsl:apply-templates select="../recqu:Number"/>
											</td>
											<td class="graphMain bordered">
												<xsl:choose>
													<xsl:when test="recqu:InspResCode='1'">соответствует</xsl:when>
													<xsl:when test="recqu:InspResCode='2'">не соответствует</xsl:when>
													<xsl:when test="recqu:InspResCode='3'">требуется решение инспектора</xsl:when>
													<xsl:otherwise><xsl:apply-templates select="recqu:InspResCode"/></xsl:otherwise>
												</xsl:choose>
											</td>
											<td class="graphMain bordered">
												<xsl:apply-templates select="recqu:Item"/>
											</td>
											<td class="graphMain bordered">
												<xsl:apply-templates select="recqu:ItemName"/>
											</td>
											<td class="graphMain bordered">
												<xsl:apply-templates select="recqu:Comments"/>
											</td>
										</tr>
									</xsl:for-each>
								</tbody>
							</table>
						</xsl:if>
					</xsl:for-each>
					<!--table>
						<tbody width="100%">
							<tr align="center" class="title">
								<td rowspan="2" class="graphMain bordered">№ товара в ДТ</td>
								<td rowspan="2" class="graphMain bordered">№ решения</td>
								<td rowspan="2" class="graphMain bordered">Признак нахождения решения в БД</td>
								<td rowspan="2" class="graphMain bordered">Результаты контроля товара</td>
								<td colspan="11" class="graphMain bordered">Сведения о компонентах</td>
							</tr>
							<tr align="center" class="title">
								<td class="graphMain bordered">№ п/п</td>
								<td class="graphMain bordered">Признак нахождения компонента в БД</td>
								<td class="graphMain bordered">Наименование</td>
								<td class="graphMain bordered">Номер компонента</td>
								<td class="graphMain bordered">Вес в кг</td>
								<td class="graphMain bordered">Количество</td>
								<td class="graphMain bordered">Остаток в кг</td>
								<td class="graphMain bordered">Остаток в ЕИ</td>
								<td class="graphMain bordered">Признак несовпадения ЕИ</td>
								<td class="graphMain bordered">Результаты контроля компонента</td>
								<td class="graphMain bordered">ДТ, по которым производились списания</td>
							</tr>
							<xsl:for-each select="recqu:ClassificationDecision">
								<xsl:variable name="CompNum" select="count(recqu:Components)"/>
								<xsl:for-each select="recqu:Components">
									<xsl:sort select="recqu:Number" order="ascending" data-type="number"/>
									<xsl:variable name="pos" select="position()"/>
									<tr align="center" class="annot">
										<xsl:choose>
											<xsl:when test="$pos=1">
												<td class="graphMain bordered">
													<xsl:attribute name="rowspan"><xsl:value-of select="$CompNum"/></xsl:attribute>
													<xsl:value-of select="../recqu:GoodsNumber"/>
												</td>
												<td class="graphMain bordered">
													<xsl:attribute name="rowspan"><xsl:value-of select="$CompNum"/></xsl:attribute>
													<xsl:if test="../recqu:ClassDecNum">
														<xsl:apply-templates mode="docBase" select="../recqu:ClassDecNum"/>
													</xsl:if>
												</td>
												<td class="graphMain bordered">
													<xsl:attribute name="rowspan"><xsl:value-of select="$CompNum"/></xsl:attribute>
													<xsl:choose>
														<xsl:when test="../recqu:FoundDecNum='true' or ../recqu:FoundDecNum='1'">
															<xsl:text>ДА</xsl:text>
														</xsl:when>
														<xsl:when test="../recqu:FoundDecNum='false' or ../recqu:FoundDecNum='0'">
															<xsl:text>НЕТ</xsl:text>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="../recqu:FoundDecNum"/>
														</xsl:otherwise>
													</xsl:choose>
												</td>
												<td class="graphMain bordered">
													<xsl:attribute name="rowspan"><xsl:value-of select="$CompNum"/></xsl:attribute>
													<xsl:if test="../recqu:CompareRes">
														<table>
															<tbody>
																<tr align="center" class="title">
																	<td class="graphMain bordered">Результат контроля</td>
																	<td class="graphMain bordered">Код критерия</td>
																	<td class="graphMain bordered">Наименование критерия</td>
																	<td class="graphMain bordered">Комментарии</td>
																</tr>
																<xsl:for-each select="../recqu:CompareRes">
																	<tr align="center" class="annot">
																		<td class="graphMain bordered">
																			<xsl:choose>
																				<xsl:when test="recqu:InspResCode='1'">соответствует</xsl:when>
																				<xsl:when test="recqu:InspResCode='2'">не соответствует</xsl:when>
																				<xsl:when test="recqu:InspResCode='3'">требуется решение инспектора</xsl:when>
																				<xsl:otherwise><xsl:apply-templates select="recqu:InspResCode"/></xsl:otherwise>
																			</xsl:choose>
																		</td>
																		<td class="graphMain bordered">
																			<xsl:apply-templates select="recqu:Item"/>
																		</td>
																		<td class="graphMain bordered">
																			<xsl:apply-templates select="recqu:ItemName"/>
																		</td>
																		<td class="graphMain bordered">
																			<xsl:apply-templates select="recqu:Comments"/>
																		</td>
																	</tr>
																</xsl:for-each>
															</tbody>
														</table>
													</xsl:if>
												</td>
											</xsl:when>
										</xsl:choose>
										<td class="graphMain bordered">
											<xsl:value-of select="recqu:Number"/>
										</td>
										<td class="graphMain bordered">
											<xsl:choose>
												<xsl:when test="recqu:FoundComp='true' or recqu:FoundComp='1'">
													<xsl:text>ДА</xsl:text>
												</xsl:when>
												<xsl:when test="recqu:FoundComp='false' or recqu:FoundComp='0'">
													<xsl:text>НЕТ</xsl:text>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="recqu:FoundComp"/>
												</xsl:otherwise>
											</xsl:choose>
										</td>
										<td class="graphMain bordered">
											<xsl:value-of select="recqu:ComponentName"/>
										</td>
										<td class="graphMain bordered">
											<xsl:value-of select="recqu:IDNumber"/>
										</td>
										<td class="graphMain bordered">
											<xsl:value-of select="translate(recqu:KGWeight, '.', ',')"/>
										</td>
										<td class="graphMain bordered">
											<xsl:if test="recqu:SupplementaryQuantity">
												<xsl:apply-templates mode="SupplementaryQuantity" select="recqu:SupplementaryQuantity"/>
											</xsl:if>
										</td>
										<td class="graphMain bordered">
											<xsl:value-of select="translate(recqu:BalanceWeight, '.', ',')"/>
										</td>
										<td class="graphMain bordered">
											<xsl:if test="recqu:BalanceQuantity">
												<xsl:apply-templates mode="SupplementaryQuantity" select="recqu:BalanceQuantity"/>
											</xsl:if>
										</td>
										<td class="graphMain bordered">
											<xsl:choose>
												<xsl:when test="recqu:IndQuantity='true' or recqu:IndQuantity='1'">
													<xsl:text>ДА</xsl:text>
												</xsl:when>
												<xsl:when test="recqu:IndQuantity='false' or recqu:IndQuantity='0'">
													<xsl:text>НЕТ</xsl:text>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="recqu:IndQuantity"/>
												</xsl:otherwise>
											</xsl:choose>
										</td>
										<td class="graphMain bordered">
											<xsl:if test="recqu:CompareRes">
												<table>
													<tbody>
														<tr align="center" class="title">
															<td class="graphMain bordered">Результат контроля</td>
															<td class="graphMain bordered">Код критерия</td>
															<td class="graphMain bordered">Наименование критерия</td>
															<td class="graphMain bordered">Комментарии</td>
														</tr>
														<xsl:for-each select="../recqu:CompareRes">
															<tr align="center" class="annot">
																<td class="graphMain bordered">
																	<xsl:choose>
																		<xsl:when test="recqu:InspResCode='1'">соответствует</xsl:when>
																		<xsl:when test="recqu:InspResCode='2'">не соответствует</xsl:when>
																		<xsl:when test="recqu:InspResCode='3'">требуется решение инспектора</xsl:when>
																		<xsl:otherwise><xsl:apply-templates select="recqu:InspResCode"/></xsl:otherwise>
																	</xsl:choose>
																</td>
																<td class="graphMain bordered">
																	<xsl:apply-templates select="recqu:Item"/>
																</td>
																<td class="graphMain bordered">
																	<xsl:apply-templates select="recqu:ItemName"/>
																</td>
																<td class="graphMain bordered">
																	<xsl:apply-templates select="recqu:Comments"/>
																</td>
															</tr>
														</xsl:for-each>
													</tbody>
												</table>
											</xsl:if>
										</td>
										<td class="graphMain bordered">
											<xsl:for-each select="recqu:GTDID">
												<xsl:apply-templates mode="GTDID" select="."/>
												<xsl:if test="position()!=last()">
													<xsl:text>,</xsl:text>
												</xsl:if>
												<br/>
											</xsl:for-each>
										</td>
									</tr>
								</xsl:for-each>
							</xsl:for-each>
						</tbody>
					</table-->
				</div>
			</body>
		</html>
	</xsl:template>
	<xsl:template match="recqu:CompareCompName">
		<xsl:text></xsl:text>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:SupplementaryQuantityType -->
	<xsl:template mode="SupplementaryQuantity" match="*">
		<xsl:for-each select="*">
			<xsl:if test="position()!=1">
				<!--xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text-->
				<xsl:text> </xsl:text>
			</xsl:if>
			<xsl:choose>
				<xsl:when test="local-name()='MeasureUnitQualifierCode'">
					<xsl:text>(</xsl:text>
					<xsl:value-of select="."/>
					<xsl:text>)</xsl:text>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="."/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template mode="docBase" match="*">
		<xsl:for-each select="*">
			<xsl:choose>
				<xsl:when test="local-name(.)='PrDocumentName'">
					<xsl:value-of select="."/>
				</xsl:when>
				<xsl:when test="local-name(.)='PrDocumentNumber'">
					<xsl:text> № </xsl:text>
					<xsl:value-of select="."/>
				</xsl:when>
				<xsl:when test="local-name(.)='PrDocumentDate'">
					<xsl:text> от </xsl:text>
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="."/>
					</xsl:call-template>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="."/>
				</xsl:otherwise>
			</xsl:choose>
			<xsl:if test="position()!=last()">
				<xsl:text> </xsl:text>
			</xsl:if>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="*" mode="GTDID">
		<xsl:apply-templates select="cat_ru:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:call-template name="gtd_date">
			<xsl:with-param name="dateIn" select="cat_ru:RegistrationDate"/>
		</xsl:call-template>
		<xsl:text>/</xsl:text>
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
</xsl:stylesheet>
