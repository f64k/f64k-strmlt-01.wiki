<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:ata_ct="urn:customs.ru:Information:TransportDocuments:ATA:ATA_CommonTypes:5.24.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.24.0" xmlns:rskvi="urn:customs.ru:Information:CustomsDocuments:RiskViolation:5.24.0">
	<!-- Шаблон для типа RiskViolationType -->
	<xsl:template match="rskvi:RiskViolation">
		<xsl:param name="w" select="277"/>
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



                  .bordered { border-collapse: collapse; font-family: Arial;}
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
										<b>Отчет о выявлении признаков состава АП или УД</b>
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
					<xsl:if test="rskvi:TPRC">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код технологической операции при выявлении ПР по справочнику RSK_TPRC</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="rskvi:TPRC"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rskvi:CustomsProcedure">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Направление перемещения: ИМ/ЭК</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="rskvi:CustomsProcedure"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rskvi:LocationCustoms">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код таможенного органа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="rskvi:LocationCustoms"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rskvi:DispatchCountry">
						<div class="title marg-top">Страна отправления</div>
						<div>
							<xsl:apply-templates select="rskvi:DispatchCountry">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="rskvi:DestinationCountry">
						<div class="title marg-top">Страна назначения</div>
						<div>
							<xsl:apply-templates select="rskvi:DestinationCountry">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="rskvi:TransportModeCode">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код вида транспортного средства</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="rskvi:TransportModeCode"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rskvi:TransportIdentifier">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Номер транспортного средства</td>
								<td class="graphMain value" style="width:50%">
									<xsl:for-each select="rskvi:TransportIdentifier">
										<xsl:value-of select="."/>
										<xsl:if test="position()!=last()">
											<xsl:text>, </xsl:text>
										</xsl:if>
									</xsl:for-each>
								</td>
							</tr>
						</table>
					</xsl:if>
					<div class="title marg-top">Выявленные риски</div>
					<table class="bordered">
						<tbody>
							<tr class="title">
								<td class="graphMain bordered">Номер партии товаров</td>
								<td class="graphMain bordered">Номер товара</td>
								<td class="graphMain bordered">Тип выявленного ПР</td>
								<td class="graphMain bordered">Код вида профиля риска</td>
								<td class="graphMain bordered">Первые пять цифр кода таможенного органа, утвердившего ПР</td>
								<td class="graphMain bordered">Дата регистрации ПР</td>
								<td class="graphMain bordered">Порядковый номер ПР</td>
								<td class="graphMain bordered">Порядковый номер версии ПР</td>
								<td class="graphMain bordered">Принятые меры по выявленным рискам</td>
								<td class="graphMain bordered">Уникальный идентификатор записи</td>
							</tr>
							<xsl:for-each select="rskvi:RevealledRisks">
								<xsl:apply-templates select=".">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</xsl:for-each>
						</tbody>
					</table>
					<xsl:if test="rskvi:DocID">
						<div class="title marg-top">Регистрационный номер документа</div>
						<div>
							<xsl:apply-templates select="rskvi:DocID">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа rskvi:ActionResultType -->
	<xsl:template match="rskvi:ActionResult">
		<!--xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered"-->
					<xsl:value-of select="rskvi:ActionResultCode"/>
				<!--/td>
			</tr>
		</div-->
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:CountryDetailsType -->
	<xsl:template match="rskvi:DestinationCountry">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код страны</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="RUScat_ru:CountryCode"/>
					</td>
				</tr>
			</table>
			<xsl:if test="RUScat_ru:CountryName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="RUScat_ru:CountryName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:CountryDetailsType -->
	<xsl:template match="rskvi:DispatchCountry">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код страны</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="RUScat_ru:CountryCode"/>
					</td>
				</tr>
			</table>
			<xsl:if test="RUScat_ru:CountryName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="RUScat_ru:CountryName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rskvi:DocIDType -->
	<xsl:template match="rskvi:DocID">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">
						<xsl:if test="*[local-name() = 'DTRegNum']">Номер ДТ</xsl:if>
						<xsl:if test="*[local-name() = 'TDRegNum']">Номер ТД</xsl:if>
						<xsl:if test="*[local-name() = 'AppRelNum']">Номер заявления о выпуске до подачи</xsl:if>
						<xsl:if test="*[local-name() = 'MPORegNum']">Номер МПО</xsl:if>
						<xsl:if test="*[local-name() = 'TIRIdDetails']">Номер книжки МДП</xsl:if>
						<xsl:if test="*[local-name() = 'DTMDocDetails']">Номер ДТС</xsl:if>
						<xsl:if test="*[local-name() = 'PassengerRegNum']">Номер ПДТ</xsl:if>
						<xsl:if test="*[local-name() = 'TransportPP']">Номер уведомления о прибытии / убытии</xsl:if>
						<xsl:if test="*[local-name() = 'ExpressNumber']">Номер экспресс-груза</xsl:if>
						<xsl:if test="*[local-name() = 'WHDocInventoryNumber']">Номер документа, представленного для помещения товаров на ВХ</xsl:if>
						<xsl:if test="*[local-name() = 'CarnetNumber']">Номер карнета АТА</xsl:if>
						<xsl:if test="*[local-name() = 'OtherDoc']">Номер документа оформления</xsl:if>
					</td>
					<td class="value graphMain" style="width:50%">
						<xsl:if test="rskvi:DTRegNum | rskvi:TDRegNum | rskvi:AppRelNum | rskvi:MPORegNum | rskvi:TIRIdDetails | rskvi:DTMDocDetails | rskvi:PassengerRegNum | rskvi:TransportPP | rskvi:ExpressNumber | rskvi:WHDocInventoryNumber | rskvi:OtherDoc">
							<xsl:apply-templates select="*"/>
						</xsl:if>
						<xsl:if test="rskvi:CarnetNumber">
							<xsl:value-of select="rskvi:CarnetNumber"/>
						</xsl:if>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	
	<xsl:template match="rskvi:DTRegNum | rskvi:TDRegNum | rskvi:AppRelNum | rskvi:MPORegNum | rskvi:DTMDocDetails | rskvi:PassengerRegNum | rskvi:TransportPP | rskvi:ExpressNumber | rskvi:WHDocInventoryNumber">
		<xsl:value-of select="*[local-name() = 'CustomsCode']"/>
		<xsl:text>/</xsl:text>
		<xsl:call-template name="num_date"><xsl:with-param name="dateIn" select="*[local-name() = 'RegistrationDate']"/></xsl:call-template>
		<xsl:text>/</xsl:text>
		<xsl:if test="rskvi:AddNumber">
			<xsl:value-of select="*[local-name() = 'AddNumber']"/>
			<xsl:text>-</xsl:text>
		</xsl:if>
		<xsl:value-of select="cat_ru:GTDNumber | rskvi:MPO_Number"/>
		<xsl:if test="catESAD_cu:TransportModeCode">
			<xsl:text> (код вида ТО - </xsl:text>
			<xsl:value-of select="catESAD_cu:TransportModeCode"/>
			<xsl:text>)</xsl:text>
		</xsl:if>
	</xsl:template>

	<xsl:template match="rskvi:TIRIdDetails">
		<xsl:text>серия - </xsl:text>
		<xsl:value-of select="*[local-name() = 'TIRSeries']"/>
		<xsl:text>, номер - </xsl:text>
		<xsl:value-of select="*[local-name() = 'TIRID']"/>
	</xsl:template>

	<xsl:template match="rskvi:OtherDoc">
		<xsl:if test="cat_ru:PrDocumentName">
			<xsl:value-of select="cat_ru:PrDocumentName"/>
			<xsl:if test="cat_ru:PrDocumentNumber or cat_ru:PrDocumentDate">
				<xsl:text> </xsl:text>
			</xsl:if>
		</xsl:if>
		<xsl:if test="cat_ru:PrDocumentNumber">
			<xsl:text>№</xsl:text>
			<xsl:value-of select="cat_ru:PrDocumentNumber"/>
			<xsl:if test="cat_ru:PrDocumentDate">
				<xsl:text> </xsl:text>
			</xsl:if>
		</xsl:if>
		<xsl:if test="cat_ru:PrDocumentDate">
			<xsl:text>от </xsl:text>
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
			</xsl:call-template>
		</xsl:if>
	</xsl:template>
	
	<!-- Шаблон для типа rskvi:RevealledRisksType -->
	<xsl:template match="rskvi:RevealledRisks">
		<!--xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="rskvi:Consigment"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="rskvi:GoodsNumeric"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="rskvi:RiskProfileType=0">
							<xsl:text>автоматически выявленный риск</xsl:text>
						</xsl:when>
						<xsl:when test="rskvi:RiskProfileType=1">
							<xsl:text>самостоятельно выявленный риск</xsl:text>
						</xsl:when>
						<xsl:when test="rskvi:RiskProfileType=решение">
							<xsl:text>"Риск выявлен"</xsl:text>
						</xsl:when>
						<xsl:when test="rskvi:RiskProfileType=4">
							<xsl:text>риск</xsl:text>
						</xsl:when>
						<xsl:when test="rskvi:RiskProfileType=решение">
							<xsl:text>"Риск не выявлен"</xsl:text>
						</xsl:when>
						<xsl:when test="rskvi:RiskProfileType=5">
							<xsl:text>резерв</xsl:text>
						</xsl:when>
						<xsl:when test="rskvi:RiskProfileType=6">
							<xsl:text>профиль риска не применяется по причине упрощенного контроля таможенной стоимости идентичных товаров</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="rskvi:RiskProfileType"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="rskvi:TerrActionCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="rskvi:CustomsActionCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="rskvi:RiskProfileRegDate"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="rskvi:RiskProfileNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="rskvi:RiskProfileNumberVersion"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="rskvi:RiskAction">
						<xsl:apply-templates select="rskvi:RiskAction">
							<!--xsl:with-param name="wdth" select="$w"/-->
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="rskvi:LineID"/>
				</td>
			</tr>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа rskvi:RiskActionType -->
	<xsl:template match="rskvi:RiskAction">
		
		<xsl:if test="rskvi:LNPID">
		<xsl:text>ЛНП: </xsl:text>
		<xsl:value-of select="rskvi:LNPID"/>
		<br/>
		</xsl:if>
		<!--xsl:text> </xsl:text>
		<xsl:value-of select="rskvi:CustomsPersonName"/>
		<xsl:text> </xsl:text-->
		<xsl:text>мера: </xsl:text>
		<xsl:value-of select="rskvi:ActionCode"/>
		<xsl:if test="rskvi:ActionResult">
			<br/>
			<xsl:text>результат: </xsl:text>
			<xsl:for-each select="rskvi:ActionResult">
				<xsl:apply-templates select="."/>
				<xsl:if test="position()!=last()">, </xsl:if>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="position()!=last()"><br/></xsl:if>	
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
