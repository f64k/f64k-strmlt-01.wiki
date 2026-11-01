<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:sq_clt="urn:customs.ru:Information:SQDocuments:SQCommonLeafTypesCust:5.0.10" xmlns:aupr="urn:customs.ru:Information:SQDocuments:AddUtiltityPaymentResponse:5.24.0">
	<!-- Шаблон для типа AddUtiltityPaymentResponseType -->
	<xsl:template match="aupr:AddUtiltityPaymentResponse">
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
										<b>Ответ на запрос о внесении сведений об утилизационном сборе</b>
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
					<xsl:if test="aupr:UtilityPaymentInfoByItem">
						<div class="title marg-top">Результат обработки заявления</div>
						<!--table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Уникальный номер, присваиваемый электронному паспорту транспортного средства (шасси транспортного средства, самоходной
                        машины и других видов техники) в системах электронных паспортов</td>
									<td class="graphMain bordered">Информация об идентификационных номерах транспортного средства (шасси транспортного средства, самоходной машины и других видов техники) или его компонента, присвоенных организацией-изготовителем
                    </td>
									<td class="graphMain bordered">Кодовое обозначение статуса электронного паспорта транспортного средства (шасси транспортного средства, самоходной
                        машины и других видов техники)
                    </td>
									<td class="graphMain bordered">Дата присвоения статуса электронного паспорта транспортного средства (шасси транспортного средства, самоходной
                        машины и других видов техники)
                    </td>
									<td class="graphMain bordered">Дата оформления электронного паспорта (присвоения в системах электронных паспортов статуса «Действующий»)
                    </td>
									<td class="graphMain bordered">Регистрационный номер заявления в СЭП</td>
									<td class="graphMain bordered">Статус рассмотрения заявления (4 - Исполнено; 9 - Отказано)</td>
									<td class="graphMain bordered">Ошибки возникшие при обработке заявления</td>
								</tr>
								<xsl:for-each select="aupr:UtilityPaymentInfoByItem"-->
									<xsl:apply-templates select="aupr:UtilityPaymentInfoByItem">
										<xsl:with-param name="wdth" select="$w"/>
									</xsl:apply-templates>
								<!--/xsl:for-each>
							</tbody>
						</table-->
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа aupr:ErrorDataType -->
	<xsl:template match="aupr:ErrorData">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="aupr:ErrorCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="aupr:ErrorText"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="aupr:ErrorDetails"/>
				</td>
			</tr>
	</xsl:template>
	<!-- Шаблон для типа aupr:UtilityPaymentInfoByItemType -->
	<xsl:template match="aupr:UtilityPaymentInfoByItem">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
		
			<xsl:if test="aupr:VehicleEPassportId">
				<table>
					<tr style="font-weight:bold;">
						<td class="annot graphMain" style="width:50%; background-color:#ccc;">UID</td>
						<td class="value graphMain" style="width:50%; background-color:#ccc;">
							<xsl:value-of select="aupr:VehicleEPassportId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			
			<xsl:apply-templates select="aupr:VehicleIdInfoDetails">
				<xsl:with-param name="wdth" select="$w"/>
			</xsl:apply-templates>
			<br/>
			
			<xsl:if test="aupr:VehicleEPassportStatusCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код статуса электронного паспорта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="aupr:VehicleEPassportStatusCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="aupr:EventDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата присвоения статуса электронного паспорта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="aupr:EventDate"/>
							</xsl:call-template>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="aupr:DocCreationDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата оформления электронного паспорта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="aupr:DocCreationDate"/>
							</xsl:call-template>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="aupr:StatementNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Рег.номер заявления в СЭП</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="aupr:StatementNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="aupr:StatementStatus">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Статус рассмотрения заявления</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="aupr:StatementStatus='4'">
									<xsl:text>Исполнено</xsl:text>
								</xsl:when>
								<xsl:when test="aupr:StatementStatus='9'">
									<xsl:text>Отказано</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="aupr:StatementStatus"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			
			<xsl:if test="aupr:ErrorData">
				<div class="title marg-top">Ошибки</div>
				<table>
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Код</td>
							<td class="graphMain bordered">Результат</td>
							<td class="graphMain bordered">Описание</td>
						</tr>
						<xsl:apply-templates select="aupr:ErrorData"/>
					</tbody>
				</table>
			</xsl:if>
	
		</div>
		<br/>
	</xsl:template>
	<!-- Шаблон для типа aupr:VehicleIdInfoDetailsType -->
	<xsl:template match="aupr:VehicleIdInfoDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
		
			<div class="title marg-top">Информация об идентификационных номерах ТС</div>
			
			<xsl:if test="aupr:VehicleIdDetails">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ID</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="aupr:VehicleIdDetails"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="aupr:VehicleEngineIdDetails">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="aupr:VehicleEngineIdDetails">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="aupr:VehicleFrameIdDetails">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер шасси</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="aupr:VehicleFrameIdDetails"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="aupr:VehicleBodyIdDetails">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер кузова</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="aupr:VehicleBodyIdDetails"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="aupr:MachineBodyIdDetails">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер кузова самоходной машины</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="aupr:MachineBodyIdDetails"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="aupr:GearboxIdDetails">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер коробки передач</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="aupr:GearboxIdDetails"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="aupr:MainPoweredAxleIdDetails">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер ведущего моста</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="aupr:MainPoweredAxleIdDetails">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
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
</xsl:stylesheet>
