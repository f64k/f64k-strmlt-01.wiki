<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:cap="urn:customs.ru:Information:CustomsDocuments:ConfirmArrivePP:5.27.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:RUDECLcat="urn:customs.ru:RUDeclCommonAggregateTypesCust:5.27.0" xmlns:catpi_ru="urn:customs.ru:Information:PriorInformation:PriorCommonAggregateTypes:5.27.0">
	<!-- Шаблон для типа ConfirmArrivePPType -->
	<xsl:template match="cap:ConfirmArrivePP">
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
										<b>Информация о прибытии товаров в пункт пропуска</b>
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
								<xsl:call-template name="russian_date"><xsl:with-param name="dateIn" select="cap:AnsDateTime"/></xsl:call-template>
								<xsl:text> </xsl:text>
								<xsl:value-of select="substring(cap:AnsDateTime, 12, 8)"/>
							</td>
						</tr>
					</table>
					<div class="title marg-top">Результаты поиска сведений</div>
					<table class="bordered">
						<tbody>
							<tr class="title">
								<td class="graphMain bordered">Признак успеха поиска сведений</td>
								<td class="graphMain bordered">Признак положительного решения ТО о ввозе</td>
								<td class="graphMain bordered">Сведения</td>
								<td class="graphMain bordered">Дата оформления прибытия</td>
								<td class="graphMain bordered">ID товарной партии</td>
								
								<td class="graphMain bordered">Код ТО прибытия</td>
								<td class="graphMain bordered">Признак принятия решения о размещении на ВХ</td>
								<td class="graphMain bordered">Уведомление о прибытии для ЭГ</td>
								<td class="graphMain bordered">Рег.номер ДТ для ЭГ</td>
								<td class="graphMain bordered">Статус процедуры ТТ</td>
								
								<td class="graphMain bordered">Примечание</td>
							</tr>
							<xsl:for-each select="cap:ResSearch">
								<xsl:apply-templates select=".">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</xsl:for-each>
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа catpi_ru:PIRegNumberType -->
	<xsl:template match="cap:PIRegNumber">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<xsl:text>Рег.номер ПИ:</xsl:text><br/>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Страна</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="catpi_ru:CountryCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="catpi_ru:Date"/>
						</xsl:call-template>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="catpi_ru:PINumber"/>
					</td>
				</tr>
			</table>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="cap:PPNumber|cap:PPNum">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
		<xsl:if test="local-name() = 'PPNumber'">
			<xsl:text>Уведомление о прибытии</xsl:text><br/>
		</xsl:if>
		<xsl:value-of select="cat_ru:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:call-template name="num_date">
			<xsl:with-param name="dateIn" select="cat_ru:RegistrationDate"/>
		</xsl:call-template>
		<xsl:text>/</xsl:text>
		<xsl:value-of select="cat_ru:GTDNumber"/>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа cap:ResSearchType -->
	<xsl:template match="cap:ResSearch">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<tr class="value">
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="cap:ValuePresence='true' or cap:ValuePresence='1'">
							<xsl:text>Успех</xsl:text>
						</xsl:when>
						<xsl:when test="cap:ValuePresence='false' or cap:ValuePresence='0'">
							<xsl:text>Не успех</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="cap:ValuePresence"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="cap:Decision='true' or cap:Decision='1'">
							<xsl:text>Успех</xsl:text>
						</xsl:when>
						<xsl:when test="cap:Decision='false' or cap:Decision='0'">
							<xsl:text>Не успех</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="cap:Decision"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cap:TransportDoc">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>

					<xsl:apply-templates select="cap:TDNumber">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>

					<xsl:apply-templates select="cap:TIRID">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>

					<xsl:apply-templates select="cap:PPNumber">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>

					<xsl:apply-templates select="cap:TransportMeanArrive">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>

					<xsl:apply-templates select="cap:PIRegNumber">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
					
					<xsl:apply-templates select="cap:ExpressTransportDoc"/>
					
				</td>
				<td class="graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="cap:Date"/>
					</xsl:call-template>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="cap:ConsignmentDocumentID"/>
				</td>
				
				<td class="graphMain bordered">
					<xsl:value-of select="cap:CustomsCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="cap:DO1Sign='true' or cap:DO1Sign='1'">
							<xsl:text>Успех</xsl:text>
						</xsl:when>
						<xsl:when test="cap:DO1Sign='false' or cap:DO1Sign='0'">
							<xsl:text>Не успех</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="cap:DO1Sign"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cap:PPNum"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cap:TD"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="cap:TransitStatus = 0">
							<xsl:text>окрыта</xsl:text>
						</xsl:when>
						<xsl:when test="cap:TransitStatus = 1">
							<xsl:text>выпущена</xsl:text>
						</xsl:when>
						<xsl:when test="cap:TransitStatus = 2">
							<xsl:text>завершена</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="cap:TransitStatus"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				
				<td class="graphMain bordered">
					<xsl:value-of select="cap:Note"/>
				</td>
			</tr>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="cap:TDNumber|cap:TD">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
		<xsl:if test="local-name() = 'TDNumber'">
			<xsl:text>Номер ТД:</xsl:text><br/>
		</xsl:if>
		<xsl:value-of select="cat_ru:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:call-template name="num_date">
			<xsl:with-param name="dateIn" select="cat_ru:RegistrationDate"/>
		</xsl:call-template>
		<xsl:text>/</xsl:text>
		<xsl:value-of select="cat_ru:GTDNumber"/>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа RUDECLcat:TIRIdDetailsType -->
	<xsl:template match="cap:TIRID">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
		<xsl:text>Номер книжки МДП:</xsl:text><br/>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Серия книжки МДП</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="RUDECLcat:TIRSeries"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер книжки МДП</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="RUDECLcat:TIRID"/>
					</td>
				</tr>
			</table>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:DocBaseV4Type -->
	<xsl:template match="cap:TransportDoc|cap:ExpressTransportDoc">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<xsl:choose>
				<xsl:when test="local-name() = 'TransportDoc'">
					<xsl:text>Транспортный документ:</xsl:text><br/>
				</xsl:when>
				<xsl:when test="local-name() = 'ExpressTransportDoc'">
					<xsl:text>Накладная ЭГ:</xsl:text><br/>
				</xsl:when>
			</xsl:choose>
			<xsl:value-of select="*[local-name() = 'PrDocumentName']"/>
			<xsl:if test="*[local-name() = 'PrDocumentNumber']">
				<xsl:text> № </xsl:text>
				<xsl:value-of select="*[local-name() = 'PrDocumentNumber']"/>
			</xsl:if>
			<xsl:if test="*[local-name() = 'PrDocumentDate']">
				<xsl:text> от </xsl:text>
				<xsl:call-template name="russian_date">
					<xsl:with-param name="dateIn" select="*[local-name() = 'PrDocumentDate']"/>
				</xsl:call-template>
			</xsl:if>
			<xsl:if test="*[local-name() = 'DocKindCode']">
				<xsl:text> код </xsl:text>
				<xsl:value-of select="*[local-name() = 'DocKindCode']"/>
			</xsl:if>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа cap:TransportMeanArriveType -->
	<xsl:template match="cap:TransportMeanArrive">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<xsl:text>Описание ТС:</xsl:text><br/>
			<xsl:if test="cap:TransportModeCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вид</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cap:TransportModeCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cap:TransportKindCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Тип</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cap:TransportKindCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cap:TransportIdentifier">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ID</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cap:TransportIdentifier"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cap:TransportMeansNationalityCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Страна</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cap:TransportMeansNationalityCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cap:Date">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="cap:Date"/>
							</xsl:call-template>
						</td>
					</tr>
				</table>
			</xsl:if>
		<!--/div-->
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
