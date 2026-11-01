<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cltESAD_cu="urn:customs.ru:CUESADCommonLeafTypes:5.17.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:rcqu="urn:customs.ru:Information:CustomsDocuments:ReqComponentQuota:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
    <!-- Шаблон для типа ReqComponentQuotaType -->
	<xsl:template match="rcqu:ReqComponentQuota">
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
                </style>
			</head>
			<body>
				<div class="page" style="width: {$w}mm;">
					<table>
						<tbody>
							<tr>
								<td align="center" class="title">
									<font size="4">
										<b>Запрос на резервирование/списание поставки компонентов товаров в несобранном виде</b>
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
                <xsl:value-of select="cat_ru:DocumentID" />
              </td>
            </tr>
          </table>
          <xsl:if test="cat_ru:RefDocumentID">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:value-of select="cat_ru:RefDocumentID" />
                </td>
              </tr>
            </table>
          </xsl:if>-->
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Тип документа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:choose>
									<xsl:when test="rcqu:DocType='0'">
										<xsl:text>запрос на резервирование поставки компонентов товара</xsl:text>
									</xsl:when>
									<xsl:when test="rcqu:DocType='1'">
										<xsl:text>запрос на списание поставки компонентов товара</xsl:text>
									</xsl:when>
									<xsl:when test="rcqu:DocType='2'">
										<xsl:text>аннулирование списания поставки компонентов товара</xsl:text>
									</xsl:when>
									<xsl:when test="rcqu:DocType='3'">
										<xsl:text>ручное резервирование</xsl:text>
									</xsl:when>
									<xsl:when test="rcqu:DocType='4'">
										<xsl:text>отказ инспектора в списании компонентов</xsl:text>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="rcqu:DocType"/>
									</xsl:otherwise>
								</xsl:choose>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата и время запроса</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="rcqu:ReqDateTime" mode="russian_date_time"/>
							</td>
						</tr>
					</table>
					<xsl:if test="rcqu:GTDID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Номер ДТ</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates mode="GTDID" select="rcqu:GTDID"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rcqu:CustomsProcedure">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Направление перемещения</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="rcqu:CustomsProcedure"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rcqu:CustomsModeCode">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Таможенная процедура</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="rcqu:CustomsModeCode"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rcqu:DeclarationKind">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код особенности декларирования товаров</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="rcqu:DeclarationKind"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rcqu:Declarant">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">ИНН декларанта</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="rcqu:Declarant"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rcqu:Contract">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Реквизиты контракта</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="rcqu:Contract" mode="docBase"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rcqu:AnnulComment">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Причины аннулирования/отказа списания поставки компонентов товара</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="rcqu:AnnulComment"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<div class="title marg-top">Решения о классификации товара в несобранном или разобранном виде </div>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Номер товара в ДТ</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="rcqu:ClassificationDecision/rcqu:GoodsNumber"/>
							</td>
						</tr>
					</table>
					<xsl:if test="rcqu:ClassificationDecision/rcqu:GoodsTNVEDCode">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код товара по ТН ВЭД ЕАЭС</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="rcqu:ClassificationDecision/rcqu:GoodsTNVEDCode"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rcqu:ClassificationDecision/rcqu:GoodsDetails">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Сведения о товаре в ДТ</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="rcqu:ClassificationDecision/rcqu:GoodsDetails"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rcqu:ClassificationDecision/rcqu:ClassDecNum">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Номер решения</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates mode="docBase" select="rcqu:ClassificationDecision/rcqu:ClassDecNum"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rcqu:ClassificationDecision/rcqu:CompareRes">
						<div class="title marg-top">Результаты контроля товара</div>
						<table class="bordered">
							<tbody>
								<tr align="center" class="title">
									<td class="graphMain bordered">Результат контроля</td>
									<td class="graphMain bordered">Код критерия</td>
									<td class="graphMain bordered">Наименование критерия</td>
									<td class="graphMain bordered">Комментарии</td>
								</tr>
								<xsl:for-each select="rcqu:ClassificationDecision/rcqu:CompareRes">
									<tr align="center" class="annot">
										<td class="graphMain bordered">
											<xsl:choose>
												<xsl:when test="rcqu:InspResCode='1'">соответствует</xsl:when>
												<xsl:when test="rcqu:InspResCode='2'">не соответствует</xsl:when>
												<xsl:when test="rcqu:InspResCode='3'">требуется решение инспектора</xsl:when>
												<xsl:otherwise><xsl:apply-templates select="rcqu:InspResCode"/></xsl:otherwise>
											</xsl:choose>
										</td>
										<td class="graphMain bordered">
											<xsl:apply-templates select="rcqu:Item"/>
										</td>
										<td class="graphMain bordered">
											<xsl:apply-templates select="rcqu:ItemName"/>
										</td>
										<td class="graphMain bordered">
											<xsl:apply-templates select="rcqu:Comments"/>
										</td>
									</tr>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
					<table class="bordered">
						<div class="title marg-top">Сведения о компонентах</div>
						<tbody>
							<tr align="center" class="title">
								<td class="graphMain bordered">№ п/п</td>
								<!--td class="graphMain bordered">Идентификатор</td-->
								<td class="graphMain bordered">Наименование</td>
								<td class="graphMain bordered">Номер компонента</td>
								<td class="graphMain bordered">Вес в кг</td>
								<td class="graphMain bordered">Количество</td>
							</tr>
							<xsl:for-each select="rcqu:ClassificationDecision/rcqu:Components">
								<xsl:sort select="rcqu:Number" order="ascending" data-type="number"/>
								<tr align="center" class="annot">
									<td class="graphMain bordered">
										<xsl:apply-templates select="rcqu:Number"/>
									</td>
									<!--td class="graphMain bordered">
										<xsl:value-of select="rcqu:CompID"/>
									</td-->
									<td class="graphMain bordered" align="left" style="padding-left: 5px;">
										<xsl:apply-templates select="rcqu:ComponentName"/>
									</td>
									<td class="graphMain bordered" align="left" style="padding-left: 5px;">
										<xsl:apply-templates select="rcqu:IDNumber"/>
									</td>
									<td class="graphMain bordered">
										<xsl:apply-templates select="rcqu:KGWeight" mode="translate_number"/>
									</td>
									<td class="graphMain bordered" align="right">
										<xsl:if test="rcqu:SupplementaryQuantity">
											<xsl:apply-templates mode="SupplementaryQuantity" select="rcqu:SupplementaryQuantity"/>
										</xsl:if>
									</td>
								</tr>
							</xsl:for-each>
						</tbody>
					</table>
					<xsl:if test="rcqu:ClassificationDecision/rcqu:Components/rcqu:CompareRes">
						<div class="title marg-top">Результаты контроля компонента</div>
						<table class="bordered">
							<tbody>
								<tr align="center" class="title">
									<td class="graphMain bordered">№ п/п компонента</td>
									<td class="graphMain bordered">Результат контроля</td>
									<td class="graphMain bordered">Код критерия</td>
									<td class="graphMain bordered">Наименование критерия</td>
									<td class="graphMain bordered">Комментарии</td>
								</tr>
								<xsl:for-each select="rcqu:ClassificationDecision/rcqu:Components/rcqu:CompareRes">
									<xsl:sort select="../rcqu:Number" order="ascending" data-type="number"/>
									<tr align="center" class="annot">
										<td class="graphMain bordered">
											<xsl:apply-templates select="../rcqu:Number"/>
										</td>
										<td class="graphMain bordered">
											<xsl:choose>
												<xsl:when test="rcqu:InspResCode='1'">соответствует</xsl:when>
												<xsl:when test="rcqu:InspResCode='2'">не соответствует</xsl:when>
												<xsl:when test="rcqu:InspResCode='3'">требуется решение инспектора</xsl:when>
												<xsl:otherwise><xsl:apply-templates select="rcqu:InspResCode"/></xsl:otherwise>
											</xsl:choose>
										</td>
										<td class="graphMain bordered">
											<xsl:apply-templates select="rcqu:Item"/>
										</td>
										<td class="graphMain bordered">
											<xsl:apply-templates select="rcqu:ItemName"/>
										</td>
										<td class="graphMain bordered">
											<xsl:apply-templates select="rcqu:Comments"/>
										</td>
									</tr>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
					<!--table class="bordered">
						<tbody>
							<tr align="center" class="title">
								<td rowspan="2" class="graphMain bordered">№ товара в ДТ</td>
								<td rowspan="2" class="graphMain bordered">Код товара по ТН ВЭД ЕАЭС</td>
								<td rowspan="2" class="graphMain bordered">Наименование </td>
								<td rowspan="2" class="graphMain bordered">№ решения</td>
								<td rowspan="2" class="graphMain bordered">Результаты контроля товара</td>
								<td colspan="5" class="graphMain bordered">Сведения о компонентах</td>
							</tr>
							<tr align="center" class="title">
								<td class="graphMain bordered">№ п/п</td>
								--><!--td class="graphMain bordered">Идентификатор</td--><!--
								<td class="graphMain bordered">Наименование</td>
								<td class="graphMain bordered">Номер компонента</td>
								--><!--td class="graphMain bordered">Служебный номер</td--><!--
								<td class="graphMain bordered">Вес в кг</td>
								<td class="graphMain bordered">Количество</td>
							</tr>
							<xsl:for-each select="rcqu:ClassificationDecision">
								<xsl:variable name="CompNum" select="count(rcqu:Components)"/>
								<xsl:for-each select="rcqu:Components">
									<xsl:variable name="pos" select="position()"/>
									<tr align="center" class="annot">
										<xsl:choose>
											<xsl:when test="$pos=1">
												<td class="graphMain bordered">
													<xsl:attribute name="rowspan"><xsl:value-of select="$CompNum"/></xsl:attribute>
													<xsl:apply-templates select="../rcqu:GoodsNumber"/>
												</td>
												<td class="graphMain bordered">
													<xsl:attribute name="rowspan"><xsl:value-of select="$CompNum"/></xsl:attribute>
													<xsl:apply-templates select="../rcqu:GoodsTNVEDCode"/>
												</td>
												<td class="graphMain bordered">
													<xsl:attribute name="rowspan"><xsl:value-of select="$CompNum"/></xsl:attribute>
													<xsl:for-each select="../rcqu:GoodsDetails">
														<xsl:apply-templates select="."/>
													</xsl:for-each>
												</td>
												<td class="graphMain bordered">
													<xsl:attribute name="rowspan"><xsl:value-of select="$CompNum"/></xsl:attribute>
													<xsl:if test="../rcqu:ClassDecNum">
														<xsl:apply-templates mode="docBase" select="../rcqu:ClassDecNum"/>
													</xsl:if>
												</td>
												<td class="graphMain bordered">
													<xsl:attribute name="rowspan"><xsl:value-of select="$CompNum"/></xsl:attribute>
													<xsl:if test="../rcqu:CompareRes">
														<table>
															<tbody>
																<tr align="center" class="title">
																	<td class="graphMain bordered">Результат контроля</td>
																	<td class="graphMain bordered">Код критерия</td>
																	<td class="graphMain bordered">Наименование критерия</td>
																	<td class="graphMain bordered">Комментарии</td>
																</tr>
																<xsl:for-each select="../rcqu:CompareRes">
																	<tr align="center" class="annot">
																		<td class="graphMain bordered">
																			<xsl:choose>
																				<xsl:when test="rcqu:InspResCode='1'">соответствует</xsl:when>
																				<xsl:when test="rcqu:InspResCode='2'">не соответствует</xsl:when>
																				<xsl:when test="rcqu:InspResCode='3'">требуется решение инспектора</xsl:when>
																				<xsl:otherwise><xsl:apply-templates select="rcqu:InspResCode"/></xsl:otherwise>
																			</xsl:choose>
																		</td>
																		<td class="graphMain bordered">
																			<xsl:apply-templates select="rcqu:Item"/>
																		</td>
																		<td class="graphMain bordered">
																			<xsl:apply-templates select="rcqu:ItemName"/>
																		</td>
																		<td class="graphMain bordered">
																			<xsl:apply-templates select="rcqu:Comments"/>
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
											<xsl:apply-templates select="rcqu:Number"/>
										</td>
										--><!--td class="graphMain bordered">
											<xsl:value-of select="rcqu:CompID"/>
										</td--><!--
										<td class="graphMain bordered">
											<xsl:apply-templates select="rcqu:ComponentName"/>
										</td>
										<td class="graphMain bordered">
											<xsl:apply-templates select="rcqu:IDNumber"/>
										</td>
										--><!--td class="graphMain bordered">
											<xsl:value-of select="rcqu:ComponentId"/>
										</td--><!--
										<td class="graphMain bordered">
											<xsl:apply-templates select="rcqu:KGWeight" mode="translate_number"/>
										</td>
										<td class="graphMain bordered">
											<xsl:if test="rcqu:SupplementaryQuantity">
												<xsl:apply-templates mode="SupplementaryQuantity" select="rcqu:SupplementaryQuantity"/>
											</xsl:if>
										</td>
									</tr>
								</xsl:for-each>
							</xsl:for-each>
						</tbody>
					</table-->
					<xsl:if test="rcqu:CustomsPerson">
						<div class="title marg-top">Должностное лицо таможенного органа</div>
						<div>
							<xsl:apply-templates select="rcqu:CustomsPerson">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!--Шаблон для типа RUScat_ru:CustomsPersonDetails-->
	<xsl:template match="rcqu:CustomsPerson">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Фамилия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:PersonSurname"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Имя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:PersonName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:PersonMiddleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PersonMiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PersonPost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Должность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PersonPost"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:LNP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ЛНП должностного лица таможенного органа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:LNP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:CustomsCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код таможенного органа, указанный на оттиске ЛНП</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:CustomsCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="*" mode="GTDID">
		<xsl:apply-templates select="cat_ru:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="cat_ru:RegistrationDate" mode="russian_date_gtd"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="cat_ru:GTDNumber"/>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:SupplementaryQuantityType -->
	<xsl:template mode="SupplementaryQuantity" match="*">
		<xsl:for-each select="*">
			<xsl:if test="position()!=1">
				<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
			</xsl:if>
			<xsl:choose>
				<xsl:when test="local-name()='MeasureUnitQualifierCode'">
					<xsl:text>(</xsl:text>
					<xsl:apply-templates select="."/>
					<xsl:text>)</xsl:text>
				</xsl:when>
				<xsl:otherwise>
					<xsl:apply-templates select="."/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template mode="docBase" match="*">
		<xsl:for-each select="*">
			<xsl:choose>
				<xsl:when test="local-name(.)='PrDocumentName'">
					<xsl:apply-templates select="."/>
				</xsl:when>
				<xsl:when test="local-name(.)='PrDocumentNumber'">
					<xsl:text> № </xsl:text>
					<xsl:apply-templates select="."/>
				</xsl:when>
				<xsl:when test="local-name(.)='PrDocumentDate'">
					<xsl:text> от </xsl:text>
					<xsl:apply-templates select="." mode="russian_date"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:apply-templates select="."/>
				</xsl:otherwise>
			</xsl:choose>
			<xsl:if test="position()!=last()">
				<xsl:text> </xsl:text>
			</xsl:if>
		</xsl:for-each>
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
	<xsl:template match="//*[local-name()='ReqComponentQuota']//*" priority="-1">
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
</xsl:stylesheet>
