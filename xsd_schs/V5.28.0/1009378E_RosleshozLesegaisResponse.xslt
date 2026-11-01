<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:rllrs="urn:customs.ru:Information:SQDocuments:RosleshozLesegaisResponse:5.24.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0">
	<!-- Шаблон для типа RosleshozLesegaisResponseType -->
	<xsl:template match="rllrs:RosleshozLesegaisResponse">
		<xsl:param name="w" select="277"/>
		<html>
			<head>
				<style>
                  body {
                  font-family: Arial;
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
										<b>Рослесхоз. Ответ на запрос сведений из Единой государственной автоматизированной информационной системы учета древесины и сделок с ней.
 Выписка по документу.</b>
									<xsl:if test="rllrs:DocVidimusResponse/rllrs:ContractHardwoodDealVidimus/rllrs:ReleaseInformation">
										<xsl:variable name="isOn" select="rllrs:DocVidimusResponse/rllrs:ContractHardwoodDealVidimus/rllrs:ReleaseInformation"/>
										<br/>
										<br/>
										<xsl:variable name="xpath_data_1">
											<xsl:call-template name="get_xpath">
												<xsl:with-param name="node" select="$isOn"/>
											</xsl:call-template>
										</xsl:variable>
										<element xml_node="{$xpath_data_1}">
											<xsl:choose>
												<xsl:when test="$isOn = 1 or translate(substring($isOn, 1, 1), 't', 'T') = 'T'">Действителен</xsl:when>
												<xsl:otherwise>Не действителен</xsl:otherwise>
											</xsl:choose>
										</element>
									</xsl:if>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Уникальный идентификатор документа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="cat_ru:DocumentID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="cat_ru:RefDocumentID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="cat_ru:RefDocumentID"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Уникальный идентификатор запроса</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="rllrs:RequestGUID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="rllrs:DocVidimusResponse">
						<div class="title marg-top">Ответ на Запрос выписки по документу</div>
						<div>
							<xsl:apply-templates select="rllrs:DocVidimusResponse">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа rllrs:CompositionHardwoodType -->
	<xsl:template match="rllrs:CompositionHardwood">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Объем отчуждаемой древесины</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rllrs:SumVolume" mode="translate_number"/>
					</td>
				</tr>
			</table>
			<xsl:if test="rllrs:WoodAlienation">
				<div class="title marg-top">Отчуждаемая древесина</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер</td>
							<td class="graphMain bordered">Видовой состав </td>
							<td class="graphMain bordered">Сортиментный состав</td>
							<td class="graphMain bordered">Код ОКПД2</td>
							<td class="graphMain bordered">Код ТНВЭД ЕАЭС</td>
							<td class="graphMain bordered">Объем древесины по договору, м3</td>
							<td class="graphMain bordered">Объем имеющийся на остатках, м3</td>
						</tr>
						<xsl:for-each select="rllrs:WoodAlienation">
							<tr class="title">
								<td class="graphMain bordered">
									<xsl:apply-templates select="rllrs:Num"/>
								</td>
								<td class="graphMain bordered">
									<xsl:apply-templates select="rllrs:Sort"/>
								</td>
								<td class="graphMain bordered">
									<xsl:apply-templates select="rllrs:Assortment"/>
								</td>
								<td class="graphMain bordered">
									<xsl:apply-templates select="rllrs:OKPD"/>
								</td>
								<td class="graphMain bordered">
									<xsl:apply-templates select="rllrs:GoodsNomenclatureCode"/>
								</td>
								<td class="graphMain bordered">
									<xsl:apply-templates select="rllrs:Volume"/>
								</td>
								<td class="graphMain bordered">
									<xsl:apply-templates select="rllrs:ResidialVolume"/>
								</td>
							</tr>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rllrs:ContractType -->
	<xsl:template match="rllrs:Contract">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rllrs:DocNum"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата подписания ОИВ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rllrs:SignDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<xsl:if test="rllrs:EndDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата окончания</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rllrs:EndDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rllrs:ContractHardwoodDealVidimusType -->
	<xsl:template match="rllrs:ContractHardwoodDealVidimus">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Вид продавца (собственник / комиссионер)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rllrs:SellerType"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Автор декларации (продавец/ покупатель)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rllrs:DeclaredBy"/>
					</td>
				</tr>
			</table>
			<xsl:if test="rllrs:InputSellerDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата ввода Продавцом</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rllrs:InputSellerDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rllrs:SignSellerDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата подписания Продавцом</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rllrs:SignSellerDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rllrs:InputBuyerDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата ввода Покупателем</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rllrs:InputBuyerDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rllrs:SignBuyerDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата подписания Покупателем</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rllrs:SignBuyerDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rllrs:SellerParty">
				<div class="title marg-top">Продавец</div>
				<div>
					<xsl:apply-templates select="rllrs:SellerParty">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rllrs:BuyerParty">
				<div class="title marg-top">Покупатель</div>
				<div>
					<xsl:apply-templates select="rllrs:BuyerParty">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rllrs:Contract">
				<div class="title marg-top">Контракт</div>
				<div>
					<xsl:apply-templates select="rllrs:Contract">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rllrs:PreviousContractInformation">
				<div class="title marg-top">Сведения о предыдущих договорах купли-продажи древесины</div>
				<xsl:apply-templates select="rllrs:PreviousContractInformation">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</xsl:if>
			<div class="title marg-top">Документ - основание</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Тип документа</td>
						<td class="graphMain bordered">Номер документа</td>
						<td class="graphMain bordered">Дата подписания </td>
						<td class="graphMain bordered">Объем, м3</td>
						<td class="graphMain bordered">Сторона сделки / ОИВ</td>
						<td class="graphMain bordered">Сторона сделки</td>
					</tr>
					<xsl:for-each select="rllrs:IdentityDoc">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
			<xsl:if test="rllrs:WarehousingSite">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Место складирования </td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="rllrs:WarehousingSite">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rllrs:CompositionHardwood">
				<div class="title marg-top">Состав отчуждаемой древесины</div>
				<div>
					<xsl:apply-templates select="rllrs:CompositionHardwood">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rllrs:HardwoodReport">
				<div class="title marg-top">Отчеты по отчуждаемой древесине </div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер</td>
							<td class="graphMain bordered">Отчуждаемая древесина</td>
							<td class="graphMain bordered">Объем итого, м3</td>
							<td class="graphMain bordered">Сторона подачи отчета продавец / покупатель</td>
							<td class="graphMain bordered">Дата входящая</td>
						</tr>
						<xsl:for-each select="rllrs:HardwoodReport">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="rllrs:HardwoodMarking">
				<div class="title marg-top">Маркировка</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер бирки</td>
							<td class="graphMain bordered">Дата маркировки</td>
							<td class="graphMain bordered">Объем, м3</td>
							<td class="graphMain bordered">Класс древесины</td>
						</tr>
						<xsl:for-each select="rllrs:HardwoodMarking">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<xsl:template match="rllrs:PreviousContractInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:if test="position() != 1"><br/></xsl:if>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rllrs:ContractNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rllrs:ContractDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата окончания</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rllrs:ContractEndDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Признак того, что договор является дополнительным соглашением к основному договору</td>
					<td class="value graphMain" style="width:50%">
						<xsl:variable name="xpath_data">
							<xsl:call-template name="get_xpath">
								<xsl:with-param name="node" select="rllrs:Additional"/>
							</xsl:call-template>
						</xsl:variable>
						<element xml_node="{$xpath_data}">
							<xsl:choose>
								<xsl:when test="rllrs:Additional = 1 or translate(substring(rllrs:Additional, 1, 1), 't', 'T') = 'T'">Да</xsl:when>
								<xsl:otherwise>Нет</xsl:otherwise>
							</xsl:choose>
						</element>
					</td>
				</tr>
			</table>
			<xsl:if test="rllrs:MarkingInformation">
				<div class="title marg-top">Сведения о маркировке</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Номер бирки</td>
							<td class="graphMain bordered">Дата маркировки</td>
							<td class="graphMain bordered">Объем, м3</td>
							<td class="graphMain bordered">Класс древесины</td>
						</tr>
						<xsl:for-each select="rllrs:MarkingInformation">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rllrs:DistrictType -->
	<xsl:template match="rllrs:District">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Короткое название</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rllrs:Name"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код на английском</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rllrs:CodeInEng"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rllrs:DocVidimusResponseType -->
	<xsl:template match="rllrs:DocVidimusResponse">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="rllrs:DeclarationNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер декларации о сделке с древесиной</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rllrs:DeclarationNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата ввода в ЕГАИС</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rllrs:InputDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<xsl:if test="rllrs:ExecutiveAgency">
				<div class="title marg-top">ОИВ</div>
				<div>
					<xsl:apply-templates select="rllrs:ExecutiveAgency">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rllrs:ContractHardwoodDealVidimus">
				<div class="title marg-top">Декларация о сделке с древесиной</div>
				<div>
					<xsl:apply-templates select="rllrs:ContractHardwoodDealVidimus">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rllrs:ExecutiveAgencyType -->
	<xsl:template match="rllrs:ExecutiveAgency">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="rllrs:Region">
				<div class="title marg-top">Субъекты РФ</div>
				<div>
					<xsl:apply-templates select="rllrs:Region">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Адрес</td>
					<td class="graphMain value" style="width:50%">
						<xsl:for-each select="rllrs:StringAddress">
							<xsl:value-of select="."/>
							<xsl:if test="position()!=last()">
								<xsl:text>, </xsl:text>
							</xsl:if>
						</xsl:for-each>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование</td>
					<td class="graphMain value" style="width:50%">
						<xsl:for-each select="rllrs:Name">
							<xsl:value-of select="."/>
							<xsl:if test="position()!=last()">
								<xsl:text>, </xsl:text>
							</xsl:if>
						</xsl:for-each>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Тип земли</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rllrs:LandType"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rllrs:ExecutiveAgencyType -->
	<xsl:template match="rllrs:ExecutiveAgencyMember">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
			<xsl:text>Субъекты РФ: </xsl:text>
			<xsl:for-each select="rllrs:Region//*">
				<xsl:if test="position()!=1">, </xsl:if>
				<xsl:apply-templates select="."/>
			</xsl:for-each>
			<br/>
			<xsl:text>Адрес: </xsl:text>
			<xsl:apply-templates select="rllrs:StringAddress"/>
			<br/>
			<xsl:text>Наименование: </xsl:text>
			<xsl:apply-templates select="rllrs:Name"/>
			<br/>
			<xsl:text>Тип земли: </xsl:text>
			<xsl:apply-templates select="rllrs:LandType"/>

	</xsl:template>
	<!-- Шаблон для типа rllrs:HardwoodMarkingType -->
	<xsl:template match="rllrs:HardwoodMarking|rllrs:MarkingInformation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rllrs:TagNum"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rllrs:TagDate" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rllrs:CurrentVolume" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rllrs:WoodClass">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
			</tr>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа rllrs:HardwoodReportType -->
	<xsl:template match="rllrs:HardwoodReport">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rllrs:Num"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rllrs:WoodAlienation">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rllrs:ResultVolume" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rllrs:PartiesType"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rllrs:InputDate" mode="russian_date"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rllrs:DocDataType -->
	<xsl:template match="rllrs:IdentityDoc">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rllrs:Type"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rllrs:DocNum"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rllrs:SignDate" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rllrs:Volume" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="rllrs:RegistryMember">
						<xsl:text>Сторона сделки:</xsl:text><br/>
						<xsl:apply-templates select="rllrs:RegistryMember">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
					<xsl:if test="rllrs:ExecutiveAgencyMember">
						<xsl:text>ОИВ</xsl:text><br/>
						<xsl:apply-templates select="rllrs:ExecutiveAgencyMember">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="rllrs:Member">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rllrs:RegionType -->
	<xsl:template match="rllrs:Region">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="rllrs:District">
				<div class="title marg-top">Федеральный округ</div>
				<div>
					<xsl:apply-templates select="rllrs:District">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rllrs:CodeISO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код ISO</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="rllrs:CodeISO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="rllrs:Name"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rllrs:ContractPartyType -->
	<xsl:template match="rllrs:RegistryMember|rllrs:Member|rllrs:SellerParty|rllrs:BuyerParty">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:if test="rllrs:Company">
			<xsl:text>Юридическое лицо: </xsl:text>
			<xsl:apply-templates select="rllrs:Company"/>
		</xsl:if>
		<xsl:if test="rllrs:IP">
			<xsl:text>Индивидуальный предприниматель: </xsl:text>
			<xsl:apply-templates select="rllrs:IP"/>
		</xsl:if>
		<xsl:if test="rllrs:Person">
			<xsl:text>Физическое лицо: </xsl:text>
			<xsl:apply-templates select="rllrs:Person"/>
		</xsl:if>
		<xsl:if test="rllrs:ForeignCompany">
			<xsl:text>Иностранная компания: </xsl:text>
			<xsl:apply-templates select="rllrs:ForeignCompany"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="rllrs:ForeignCompany">
		<xsl:apply-templates select="rllrs:Name"/>
		<xsl:text>, </xsl:text>
		<xsl:apply-templates select="rllrs:Code"/>
		<xsl:text>, Адрес: </xsl:text>
		<xsl:apply-templates select="rllrs:StringAddress"/>
		<xsl:text>, </xsl:text>
		<xsl:apply-templates select="rllrs:Country"/>
	</xsl:template>
	<xsl:template match="rllrs:IP">
		<xsl:text>ОГРНИП</xsl:text>
		<xsl:apply-templates select="rllrs:OGRNIP"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="rllrs:Person"/>
	</xsl:template>
	<xsl:template match="rllrs:Person">
		<xsl:if test="rllrs:PersonINN">
			<xsl:text> ИНН </xsl:text>
			<xsl:apply-templates select="rllrs:PersonINN"/>
		</xsl:if>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="rllrs:LastName"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="rllrs:FirstName"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="rllrs:MiddleName"/>
		<xsl:if test="rllrs:StringAddress">
			<xsl:text>, Адрес: </xsl:text>
			<xsl:apply-templates select="rllrs:StringAddress"/>
		</xsl:if>
		
	</xsl:template>
	<xsl:template match="rllrs:Company">
		<xsl:apply-templates select="rllrs:CompanyName"/>
		<xsl:text>, ИНН: </xsl:text>
		<xsl:apply-templates select="rllrs:CompanyINN"/>
		<xsl:if test="rllrs:OGRN">
			<xsl:text>, ОГРН: </xsl:text>
			<xsl:apply-templates select="rllrs:OGRN"/>
		</xsl:if>
		<xsl:if test="rllrs:StringAddress">
			<xsl:text>, Адрес: </xsl:text>
			<xsl:apply-templates select="rllrs:StringAddress"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа rllrs:WoodClassType -->
	<xsl:template match="rllrs:Sort|rllrs:Assortment|rllrs:WoodClass">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:for-each select="*">
			<xsl:if test="position()!=1">, </xsl:if>
			<xsl:apply-templates select="."/>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа rllrs:WoodAlienationType -->
	<xsl:template match="rllrs:WoodAlienation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		
		<xsl:text>Номер </xsl:text>
		<xsl:apply-templates select="rllrs:Num"/>
		<br/>
		<xsl:text>Видовой состав: </xsl:text>
		<xsl:apply-templates select="rllrs:Sort">
			<xsl:with-param name="wdth" select="$w"/>
		</xsl:apply-templates>
		<br/>
		<xsl:text>Сортиментный состав: </xsl:text>
		<xsl:apply-templates select="rllrs:Assortment">
			<xsl:with-param name="wdth" select="$w"/>
		</xsl:apply-templates>
		<br/>
		<xsl:if test="rllrs:OKPD">
			<xsl:text>Код ОКПД 2:</xsl:text>
			<xsl:apply-templates select="rllrs:OKPD"/>
			<br/>
		</xsl:if>
		<xsl:if test="rllrs:GoodsNomenclatureCode">
			<xsl:text>Код ТНВЭД ЕАЭС:</xsl:text>
			<xsl:apply-templates select="rllrs:GoodsNomenclatureCode"/>
			<br/>
		</xsl:if>
		<xsl:text>Объем древесины, м3:</xsl:text>
		<xsl:apply-templates select="rllrs:Volume" mode="translate_number"/>
		<xsl:if test="rllrs:ResidialVolume">
			<br/>
			<xsl:text>Объем на остатках, м3:</xsl:text>
			<xsl:apply-templates select="rllrs:ResidialVolume"/>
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
	<xsl:template match="//*[local-name()='RosleshozLesegaisResponse']//*" priority="-1">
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
