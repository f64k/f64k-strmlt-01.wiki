<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:resm="urn:customs.ru:Information:SQDocuments:ResponseMarking:5.27.0">
	<!-- Шаблон для типа ResponseMarkingType -->
	<xsl:template match="resm:ResponseMarking">
		<xsl:param name="w" select="267"/>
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
				width: 267mm;
				margin: 10px auto;
				margin-top: 6pt;
				margin-bottom: 6pt;
				padding: 10mm;
				background: #ffffff;
				border: solid 1pt #000000;
				page-break-after: always;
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
								<td>
									<table>
										<tbody>
											<tr>
												<td align="center" class="title">
													<font size="4">
														<b>Ответ на запрос о представлении сведений из ИС «Маркировка» о маркированном товаре</b>
													</font>
												</td>
											</tr>
										</tbody>
									</table>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
								</td>
							</tr>
							<tr>
								<td>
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
								</td>
							</tr>
							<tr>
								<td>
									<table>
										<tr>
											<td class="annot graphMain" style="width:50%">Время и дата ответа</td>
											<td class="value graphMain" style="width:50%">
												<xsl:apply-templates select="resm:ResDate" mode="russian_date_time"/>
											</td>
										</tr>
										<xsl:if test="resm:GTDNumber">
											<tr>
												<td class="annot graphMain" style="width:50%">Регистрационный номер ДТ</td>
												<td class="value graphMain" style="width:50%">
													<xsl:apply-templates select="resm:GTDNumber"/>
												</td>
											</tr>
										</xsl:if>
									</table>
								</td>
							</tr>
							<xsl:if test="resm:ResultCode">
								<tr>
									<td>
										<table>
											<tbody>
												<tr>
													<td class="annot graphMain" style="width:50%">Код результата обработки</td>
													<td class="value graphMain" style="width:50%">
														<xsl:apply-templates select="resm:ResultCode"/>
													</td>
												</tr>
											</tbody>
										</table>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="resm:Result">
								<tr>
									<td>
										<table>
											<tbody>
												<tr>
													<td class="annot graphMain" style="width:50%">Описание результата обработки</td>
													<td class="value graphMain" style="width:50%">
														<xsl:apply-templates select="resm:Result"/>
													</td>
												</tr>
											</tbody>
										</table>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="resm:DTGoods">
								<tr>
									<td>
										<div class="title marg-top">Товары ДТ</div>
										<xsl:for-each select="resm:DTGoods">
											<xsl:sort select="resm:GoodsNumeric" order="ascending" data-type="number"/>
											<xsl:apply-templates select=".">
												<xsl:with-param name="wdth" select="$w"/>
											</xsl:apply-templates>
										</xsl:for-each>
									</td>
								</tr>
							</xsl:if>
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа resm:ATKType -->
	<xsl:template match="resm:ATK">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tbody>
					<tr>
						<td class="graphMain" bgcolor="#D3D3D3" colspan="2">
							<b>
								<i>
									<xsl:text>Сведения по агрегированному таможенному коду (АТК)</xsl:text>
								</i>
							</b>
						</td>
					</tr>
					<xsl:if test="resm:IdentifacationMeansUnitCharacterValueId">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Агрегированный таможенный код: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:IdentifacationMeansUnitCharacterValueId"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:ATKStatus">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Код статуса АТК: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:ATKStatus"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:ATKStatusName">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Наименование статуса АТК: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:ATKStatusName"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:SGTINCount">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Количество единиц товара, заявленных под АТК: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:SGTINCount"/>
							</td>
						</tr>
					</xsl:if>
					<tr>
						<td colspan="2" class="graphMain ">
							<xsl:if test="resm:SSCCInfo">
								<xsl:apply-templates select="resm:SSCCInfo">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</xsl:if>
						</td>
					</tr>
					<tr>
						<td colspan="2" class="graphMain ">
							<xsl:if test="resm:GroupInfo">
								<xsl:apply-templates select="resm:GroupInfo">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</xsl:if>
						</td>
					</tr>
					<tr>
						<td colspan="2" class="graphMain ">
							<xsl:if test="resm:SetInfo">
								<xsl:apply-templates select="resm:SetInfo">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</xsl:if>
						</td>
					</tr>
					<tr>
						<td colspan="2" class="graphMain ">
							<xsl:if test="resm:SGTINInfo">
								<xsl:apply-templates select="resm:SGTINInfo">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</xsl:if>
						</td>
					</tr>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа resm:DTGoodsType -->
	<xsl:template match="resm:DTGoods">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table width="100%">
				<tbody>
					<tr>
						<td class="graphMain " bgcolor="#A9A9A9" colspan="2">
							<b>
								<i>
									<xsl:text>Товар № </xsl:text>
									<xsl:choose>
										<xsl:when test="not(resm:GoodsNumeric)">
											<xsl:text>-</xsl:text>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="resm:GoodsNumeric"/>
										</xsl:otherwise>
									</xsl:choose>
								</i>
							</b>
						</td>
					</tr>
					<xsl:if test="resm:KeeperOrg/resm:OrganizationName">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Наименование владельца товара: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:KeeperOrg/resm:OrganizationName"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:KeeperOrg/resm:INN">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>ИНН владельца товара: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:KeeperOrg/resm:INN"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:KeeperOrg/resm:KPP">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>КПП владельца товара: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:KeeperOrg/resm:KPP"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:for-each select="resm:ATK">
						<tr>
							<td class="graphMain" colspan="2">
								<xsl:apply-templates select=".">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</td>
						</tr>
					</xsl:for-each>
					<xsl:for-each select="resm:SSCCInfo">
						<tr>
							<td class="graphMain" colspan="2">
								<xsl:apply-templates select=".">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</td>
						</tr>
					</xsl:for-each>
					<xsl:for-each select="resm:GroupInfo">
						<tr>
							<td class="graphMain" colspan="2">
								<xsl:apply-templates select=".">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</td>
						</tr>
					</xsl:for-each>
					<xsl:for-each select="resm:SGTINInfo">
						<tr>
							<td class="graphMain" colspan="2">
								<xsl:apply-templates select=".">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</td>
						</tr>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа resm:DrugType -->
	<xsl:template match="resm:Drug">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td bgcolor="#DCDCDC" colspan="2">
					<b>
						<i>
							<xsl:text>Сведения о лекарственном препарате</xsl:text>
						</i>
					</b>
				</td>
			</tr>
			<xsl:if test="resm:GTIN">
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:text>GTIN: </xsl:text>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="resm:GTIN"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="resm:TradeName">
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:text>Торговое наименование: </xsl:text>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="resm:TradeName"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="resm:GoodsName">
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:text>Полное наименование: </xsl:text>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="resm:GoodsName"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="resm:OwnerReg">
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:text>Организация: </xsl:text>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="resm:OwnerReg"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="resm:IdOwnerReg">
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:text>Код налогоплательщика-держателя регистрационного удостоверения в стране регистрации или его аналог: </xsl:text>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="resm:IdOwnerReg"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="resm:RegDrug">
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:text>Номер регистрационного удостоверения лекарственного средства: </xsl:text>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="resm:RegDrug"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="resm:RegDrugDate">
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:text>Дата регистрационного удостоверения: </xsl:text>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="resm:RegDrugDate" mode="russian_date"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="resm:PermitDocNum">
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:text>Номер разрешительного документа: </xsl:text>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="resm:PermitDocNum"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="resm:PermitDocDate">
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:text>Дата разрешительного документа: </xsl:text>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="resm:PermitDocDate" mode="russian_date"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="resm:PackOrg">
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:text>Организация - упаковщик в потребительскую упаковку: </xsl:text>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="resm:PackOrg"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="resm:IdPackOrg">
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:text>Код налогоплательщика- упаковщика в потребительскую упаковку в стране регистрации или его аналог: </xsl:text>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="resm:IdPackOrg"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="resm:ReleaseOrg">
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:text>Организация осуществляющая выпускающий контроль: </xsl:text>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="resm:ReleaseOrg"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="resm:IdReleaseOrg">
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:text>Код налогоплательщика осуществляющего выпускающий контроль в стране регистрации или его аналог: </xsl:text>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="resm:IdReleaseOrg"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="resm:SСLF">
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:text>Лекарственная форма (код): </xsl:text>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="resm:SСLF"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="resm:SСLFName">
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:text>Лекарственная форма: </xsl:text>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="resm:SСLFName"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="resm:SDLSLP">
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:text>Код единиц измерения дозировки ЛП: </xsl:text>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="resm:SDLSLP"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="resm:SDLSLPQuant">
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:text>Количество единиц измерения дозировки ЛП: </xsl:text>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="resm:SDLSLPQuant"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="resm:LiveType">
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:text>Признак принадлежности препарата к перечню  жизненно необходимых и важнейших лекарственных препаратов: </xsl:text>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="resm:LiveType='true' or resm:LiveType='1'">
								ДА
							</xsl:when>
							<xsl:when test="resm:LiveType='false' or resm:LiveType='0'">
								НЕТ
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="resm:LiveType"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="resm:NameInclude">
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:text>Описание вложенной немаркированной упаковки: </xsl:text>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="resm:NameInclude"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="resm:SVPCode">
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:text>Код вторичной (потребительской) упаковки: </xsl:text>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="resm:SVPCode"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="resm:SVP">
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:text>Вторичная (потребительская) упаковка: </xsl:text>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="resm:SVP"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="resm:QuantityPack">
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:text>Количество первичной упаковки в потребительской упаковке: </xsl:text>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="resm:QuantityPack"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="resm:DrugSeries">
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:text>Номер серии(партии) лекарственного препарата: </xsl:text>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="resm:DrugSeries"/>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="resm:ReleaseDate">
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:text>Дата производства: </xsl:text>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="resm:ReleaseDate" mode="russian_date"/>
					</td>
				</tr>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="resm:GTDNumber">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код таможенного органа, зарегистрировавшего документ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:CustomsCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата регистрации документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:RegistrationDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Порядковый номер документа по журналу регистрации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:GTDNumber"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа resm:GoodsType -->
	<xsl:template match="resm:SGTINInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:95%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tbody>
					<tr>
						<td bgcolor="#DCDCDC" colspan="2">
							<b>
								<i>
									<xsl:text>Информация о потребительской упаковке</xsl:text>
								</i>
							</b>
						</td>
					</tr>
					<xsl:if test="resm:IdentifacationMeansUnitCharacterValueId">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Идентификатор маркированного товара: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:IdentifacationMeansUnitCharacterValueId"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:StatusCode">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Код статуса товара: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:StatusCode"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:Status">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Статус товара: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:Status"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:StatusDate">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Дата изменения статуса товара: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:StatusDate" mode="russian_date"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:ReleaseDate">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Дата производства: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:ReleaseDate" mode="russian_date"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:ReceiveDate">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Дата приёма на склад: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:ReceiveDate" mode="russian_date"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:ReleaseType">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Тип ввода товара в оборот: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:ReleaseType"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:GoodsTNVEDCode">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Код товара по ТН ВЭД ЕАЭС: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:GoodsTNVEDCode"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:ProductName">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Наименование продукции: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:ProductName"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:TradeMark">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Торговый знак: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:TradeMark"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:TradeMark2">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Обозначение, используемое в качестве товарного знака, но не имеющее правовой охраны на территории РФ: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:TradeMark2"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:GEOindication">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Географическое указание: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:GEOindication"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:Place">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Номер серии(партии) лекарственного препарата: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:Place"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:IPONum">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Номер государственной регистрации товарного знака: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:IPONum"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:IPONumInter">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Номер международной регистрации товарного знака: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:IPONumInter"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:IPONumCert">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Номер свидетельства об исключительном праве на географическое указание или на наименование места происхождения товара: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:IPONumCert"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:KPP">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>КПП участника оборота по месту осуществления деятельности: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:KPP"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:RegDrug">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Номер регистрационного удостоверения медикамента: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:RegDrug"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:RegDrugDate">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Дата регистрационного удостоверения медикамента: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:RegDrugDate" mode="russian_date"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:Drug">
						<tr>
							<td colspan="2" class="graphMain ">
								<xsl:apply-templates select="resm:Drug">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:PermitDoc">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Разрешительные документы: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:for-each select="resm:PermitDoc">
									<xsl:if test="position() != 1"><br/></xsl:if>
									<xsl:apply-templates select="." mode="doc"/>
								</xsl:for-each>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:CategCode">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Код категории товара: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:CategCode"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:CategName">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Наименование категории товара: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:CategName"/>
							</td>
						</tr>
					</xsl:if>
					<br/><br/>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="resm:GTDNumber">
		<xsl:apply-templates select="cat_ru:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="cat_ru:RegistrationDate" mode="russian_date"/>
		<xsl:text>/</xsl:text>
		<xsl:value-of select="cat_ru:GTDNumber"/>
	</xsl:template>
	<!-- Шаблон для типа resm:SSCCInfoType -->
	<xsl:template match="resm:SSCCInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:95%; min-width:{$w}mm; max-width:{$w}mm-5mm; padding-left:5mm;">
			<table>
				<tbody>
					<tr>
						<td colspan="2" bgcolor="#DCDCDC">
							<b>
								<i>
									<xsl:text>Сведения по транспортной упаковке SSCC</xsl:text>
								</i>
							</b>
						</td>
					</tr>
					<xsl:if test="resm:IdentifacationMeansUnitCharacterValueId">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Идентификатор транспортной упаковки: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:IdentifacationMeansUnitCharacterValueId"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:SSCCStatus">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Статус SSCC: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:SSCCStatus"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:SSCCStatusName">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Наименование статуса транспортной упаковки: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:SSCCStatusName"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:SGTINCount">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Количество единиц товара, вложенных в упаковку: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:SGTINCount"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:ProductName">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Наименование продукции: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:ProductName"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:TradeMark">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Торговый знак: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:TradeMark"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:GTIN">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Идентификационный номер товара (GTIN): </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:GTIN"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:PermitDoc">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Разрешительные документы: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:PermitDoc" mode="doc"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:for-each select="resm:GroupInfo">
						<tr>
							<td class="graphMain" colspan="2">
								<xsl:apply-templates select=".">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</td>
						</tr>
					</xsl:for-each>
					<xsl:for-each select="resm:SGTINInfo">
						<tr>
							<td class="graphMain" colspan="2">
								<xsl:apply-templates select=".">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</td>
						</tr>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<xsl:template match="resm:GroupInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:95%; min-width:{$w}mm; max-width:{$w}mm-5mm; padding-left:5mm;">
			<table>
				<tbody>
					<tr>
						<td colspan="2" bgcolor="#DCDCDC">
							<b>
								<i>
									<xsl:text>Сведения о групповой упаковке</xsl:text>
								</i>
							</b>
						</td>
					</tr>
					<xsl:if test="resm:IdentifacationMeansUnitCharacterValueId">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Идентификатор групповой упаковки: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:IdentifacationMeansUnitCharacterValueId"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:GroupStatus">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Статус упаковки: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:GroupStatus"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:SGTINCount">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Количество единиц товара, вложенных в упаковку: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:SGTINCount"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:SGTINCount">
						<tr>
							<td class="graphMain " colspan="2">
								<xsl:apply-templates select="resm:SetInfo">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</td>
						</tr>
					</xsl:if>
					<xsl:for-each select="resm:SGTINInfo">
						<tr>
							<td class="graphMain" colspan="2">
								<xsl:apply-templates select=".">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</td>
						</tr>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<xsl:template match="resm:SetInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:95%; min-width:{$w}mm; max-width:{$w}mm-5mm; padding-left:5mm;">
			<table>
				<tbody>
					<tr>
						<td colspan="2" bgcolor="#DCDCDC">
							<b>
								<i>
									<xsl:text>Сведения о наборе для розничной продажи</xsl:text>
								</i>
							</b>
						</td>
					</tr>
					<xsl:if test="resm:IdentifacationMeansUnitCharacterValueId">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Идентификатор набора: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:IdentifacationMeansUnitCharacterValueId"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:SetType">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Тип потребительской упаковки: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:choose>
									<xsl:when test="resm:SetType='3'">
										<xsl:text>Потребительская упаковка товара, представляющего собой набор для розничной продажи и классифицируемого одним кодом в соответствии с ТН ВЭД ЕАЭС</xsl:text>
									</xsl:when>
									<xsl:when test="resm:SetType='4'">
										<xsl:text>Потребительская упаковка, объединяющая несколько товаров, классифицируемых различными кодами в соответствии с ТН ВЭД ЕАЭС</xsl:text>
									</xsl:when>
									<xsl:otherwise>
										<xsl:apply-templates select="resm:SetType"/>
									</xsl:otherwise>
								</xsl:choose>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:GroupStatus">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Статус упаковки: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:GroupStatus"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:if test="resm:SGTINCount">
						<tr>
							<td class="annot graphMain" style="width:50%">
								<xsl:text>Количество единиц товара, вложенных в упаковку: </xsl:text>
							</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="resm:SGTINCount"/>
							</td>
						</tr>
					</xsl:if>
					<xsl:for-each select="resm:SGTINInfo">
						<tr>
							<td class="graphMain" colspan="2">
								<xsl:apply-templates select=".">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</td>
						</tr>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<xsl:template match="*" mode="doc">
		<xsl:apply-templates select="cat_ru:PrDocumentName"/>
		<xsl:if test="cat_ru:PrDocumentNumber">
			<xsl:text> № </xsl:text>
			<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
		</xsl:if>
		<xsl:if test="cat_ru:PrDocumentDate">
			<xsl:text> от </xsl:text>
			<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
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
	<xsl:template match="//*[local-name()='ResponseMarking']//*" priority="-1">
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
