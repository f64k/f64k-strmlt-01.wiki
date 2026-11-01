<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:ifepifres="urn:customs.ru:Information:SQDocuments:InfFromElectronicPassportInFullResponse:5.24.0">
	<!-- Шаблон для типа InfFromElectronicPassportInFullResponseType -->
	<xsl:template match="ifepifres:InfFromElectronicPassportInFullResponse">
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
                  width: 267mm;
			      /*max-width:267mm;*/
			      width: 100%;
			      max-width: 100%;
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

				.hide_line
				{		
				border-top: hide;
				border-bottom: hide;
				border-right: solid 1px black;
				border-left: solid 1px black;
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
				<div class="page">
					<table>
						<tbody>
							<tr>
								<td align="center" class="title">
									<font size="4">
										<b>Результат запроса сведений из электронного паспорта транспортного средства (шасси транспортного средства) и электронного паспорта самоходной машины</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<!-- <table>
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
					<xsl:if test="ifepifres:EDocCode">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Кодовое обозначение электронного документа  в соответствии с реестром структур электронных документов и сведений</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="ifepifres:EDocCode"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ifepifres:EDocId">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Строка символов, однозначно идентифицирующая электронный документ </td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="ifepifres:EDocId"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ifepifres:EDocRefId">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Идентификатор электронного документа , в ответ на который был сформирован данный электронный документ </td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="ifepifres:EDocRefId"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ifepifres:EDocDateTime">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дата и время создания электронного документа </td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="ifepifres:EDocDateTime"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ifepifres:VehicleEPassportKindCode">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Кодовое обозначение вида электронного паспорта транспортного средства </td>
								<td class="value graphMain" style="width:50%">
									<xsl:choose>
										<xsl:when test="ifepifres:VehicleEPassportKindCode='1'">1 - транспортное средство</xsl:when>
										<xsl:when test="ifepifres:VehicleEPassportKindCode='2'">2 - шасси ТС</xsl:when>
										<xsl:when test="ifepifres:VehicleEPassportKindCode='3'">3 - самоходная машина</xsl:when>
										<xsl:otherwise><xsl:value-of select="ifepifres:VehicleEPassportKindCode"/></xsl:otherwise>
									</xsl:choose>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ifepifres:VehicleEPassportId">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Уникальный номер, присваиваемый электронному паспорту транспортного средства  в системах электронных паспортов</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="ifepifres:VehicleEPassportId"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ifepifres:VehicleEPassportStatusCode">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Кодовое обозначение статуса электронного паспорта транспортного средства </td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="ifepifres:VehicleEPassportStatusCode"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ifepifres:EventDate">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дата присвоения статуса электронного паспорта транспортного средства </td>
								<td class="value graphMain" style="width:50%">
									<xsl:call-template name="russian_date">
										<xsl:with-param name="dateIn" select="ifepifres:EventDate"/>
									</xsl:call-template>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ifepifres:VehicleEPassportBaseCode">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Кодовое обозначение основания оформления электронного паспорта транспортного средства </td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="ifepifres:VehicleEPassportBaseCode"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ifepifres:VehicleEPassportBaseText">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Описание основания оформления электронного паспорта транспортного средства </td>
								<td class="graphMain value" style="width:50%">
									<xsl:for-each select="ifepifres:VehicleEPassportBaseText">
										<xsl:value-of select="."/>
										<xsl:if test="position()!=last()">
											<xsl:text>, </xsl:text>
										</xsl:if>
									</xsl:for-each>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ifepifres:VehicleDetails">
						<div class="title marg-top">Информация о транспортном средстве (шасси транспортного средства, самоходной машине и другом виде техники)</div>
						<div>
							<xsl:apply-templates select="ifepifres:VehicleDetails"/>
						</div>
					</xsl:if>
					<xsl:if test="ifepifres:DocumentDetails">
						<div class="title marg-top">Информация о документе</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Кодовое обозначение страны</td>
									<td class="graphMain bordered">Кодовое обозначение вида документа</td>
									<td class="graphMain bordered">Наименование вида документа</td>
									<td class="graphMain bordered">Наименование документа</td>
									<td class="graphMain bordered">Цифровое или буквенно-цифровое обозначение серии документа</td>
									<td class="graphMain bordered">Цифровое или буквенно-цифровое обозначение, присваиваемое документу при его регистрации</td>
									<td class="graphMain bordered">Дата выдачи, подписания, утверждения или регистрации документа</td>
									<td class="graphMain bordered">Дата начала срока, в течение которого документ имеет силу</td>
									<td class="graphMain bordered">Дата окончания срока, в течение которого документ имеет силу</td>
									<td class="graphMain bordered">Продолжительность срока, в течение которого документ имеет силу</td>
									<td class="graphMain bordered">Строка, идентифицирующая орган государственной власти государства-члена либо уполномоченную им организацию, выдавшую или утвердившую документ</td>
									<td class="graphMain bordered">Полное наименование органа государственной власти государства-члена либо уполномоченной им организации, выдавшей документ</td>
									<td class="graphMain bordered">Описание документа</td>
									<td class="graphMain bordered">Общее количество листов в документе</td>
								</tr>
								<xsl:for-each select="ifepifres:DocumentDetails">
									<xsl:apply-templates select="."/>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td>
								<br/>
							</td>
						</tr>
					</table>
					<xsl:if test="ifepifres:VehicleEPassportRegistrationReasonCode">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Кодовое обозначение причины оформления электронного паспорта транспортного средства  в отсутствии документа, подтверждающего соответствие</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="ifepifres:VehicleEPassportRegistrationReasonCode"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ifepifres:OwnerDocDetails">
						<div class="title marg-top">Совокупность реквизитов ссылки на документ, подтверждающий принадлежность собственника к льготной категории</div>
						<div>
							<xsl:apply-templates select="ifepifres:OwnerDocDetails">
								
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="ifepifres:RegistrationTerritory/ifepifres:RegistrationTerritoryIndicator">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Территория, на которой допускается регистрация транспортного средства</td>
								<td class="value graphMain" style="width:50%">
									<xsl:choose>
										<xsl:when test="ifepifres:RegistrationTerritory/ifepifres:RegistrationTerritoryIndicator='true' or ifepifres:RegistrationTerritoryIndicator='1'">
											<xsl:text>ЕАЭС</xsl:text>
										</xsl:when>
										<xsl:when test="ifepifres:RegistrationTerritory/ifepifres:RegistrationTerritoryIndicator='false' or ifepifres:RegistrationTerritoryIndicator='0'">
											<xsl:text>Ограниченная территория</xsl:text>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="ifepifres:RegistrationTerritory/ifepifres:RegistrationTerritoryIndicator"/>
										</xsl:otherwise>
									</xsl:choose>
									<xsl:if test="ifepifres:RegistrationTerritory/ifepifres:PreferentialManufacturingCountryCode">
										<xsl:text> </xsl:text>
										<xsl:for-each select="ifepifres:RegistrationTerritory/ifepifres:PreferentialManufacturingCountryCode">
											<xsl:if test="position()!=1">; </xsl:if>
											<xsl:for-each select="*">
												<xsl:if test="position()!=1"><xsl:text> </xsl:text></xsl:if>
												<xsl:value-of select="."/>
											</xsl:for-each>
										</xsl:for-each>
									</xsl:if>
									<xsl:if test="ifepifres:RegistrationTerritory/ifepifres:PreferentialManufacturingRegionCode">
										<xsl:text> регион: </xsl:text>
										<xsl:for-each select="ifepifres:RegistrationTerritory/ifepifres:PreferentialManufacturingRegionCode">
											<xsl:if test="position()!=1">, </xsl:if>
											<xsl:value-of select="."/>
										</xsl:for-each>
									</xsl:if>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ifepifres:VehicleTypeDetails">
						<div class="title marg-top">Информация о типе транспортного средства </div>
						<div>
							<xsl:apply-templates select="ifepifres:VehicleTypeDetails">
								
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="ifepifres:VehicleVariantDetails">
						<div class="title marg-top">Информация о модификации </div>
						<div>
							<xsl:apply-templates select="ifepifres:VehicleVariantDetails">
								
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="ifepifres:VehicleManufacturerDetails">
						<div class="title marg-top">Информация об изготовителе транспортного средства, шасси транспортного средства или самоходной машины</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Кодовое обозначение страны регистрации хозяйствующего субъекта</td>
									<td class="graphMain bordered">Полное наименование хозяйствующего субъекта или фамилия, имя и отчество физического лица, ведущего хозяйственную деятельность</td>
									<td class="graphMain bordered">Сокращенное наименование хозяйствующего субъекта или фамилия, имя и отчество физического лица, ведущего хозяйственную деятельность</td>
									<td class="graphMain bordered">Наименование организационно-правовой формы, в которой зарегистрирован хозяйствующий субъект</td>
									<td class="graphMain bordered">Номер (код) записи по реестру (регистру), присвоенный при государственной регистрации</td>
									<td class="graphMain bordered">Адрес хозяйствующего субъекта</td>
									<td class="graphMain bordered">Контактный реквизит хозяйствующего субъекта</td>
									<td class="graphMain bordered">Кодовое обозначение вида изготовителя транспортного средства</td>
								</tr>
								<xsl:for-each select="ifepifres:VehicleManufacturerDetails">
									<xsl:apply-templates select=".">
										
									</xsl:apply-templates>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td>
								<br/>
							</td>
						</tr>
					</table>
					<xsl:if test="ifepifres:WarrantyWorkText">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Описание гарантийного ремонта транспортного средства , выполненного представителем изготовителя с указанием сведений о замененных номерных агрегатах</td>
								<td class="graphMain value" style="width:50%">
									<xsl:for-each select="ifepifres:WarrantyWorkText">
										<xsl:value-of select="."/>
										<xsl:if test="position()!=last()">
											<xsl:text>, </xsl:text>
										</xsl:if>
									</xsl:for-each>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ifepifres:NoteText">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дополнительная информация организации-изготовителя транспортного средства</td>
								<td class="graphMain value" style="width:50%">
									<xsl:for-each select="ifepifres:NoteText">
										<xsl:value-of select="."/>
										<xsl:if test="position()!=last()">
											<xsl:text>, </xsl:text>
										</xsl:if>
									</xsl:for-each>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ifepifres:UnifiedCountryCode">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Кодовое обозначение страны происхождения </td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="ifepifres:UnifiedCountryCode" mode="codeList"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ifepifres:BusinessEntityName">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Полное наименование хозяйствующего субъекта, оформившего электронный паспорт</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="ifepifres:BusinessEntityName"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ifepifres:BusinessEntityId">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Уникальный идентификатор хозяйствующего субъекта, оформившего электронный паспорт</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="ifepifres:BusinessEntityId"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ifepifres:DocCreationDate">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дата оформления электронного паспорта (присвоения в системах электронных паспортов статуса «Действующий»)</td>
								<td class="value graphMain" style="width:50%">
									<xsl:call-template name="russian_date">
										<xsl:with-param name="dateIn" select="ifepifres:DocCreationDate"/>
									</xsl:call-template>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ifepifres:VehicleRegistrationDetails">
						<div class="title marg-top">Информация о государственной регистрации транспортного средства или самоходной машины</div>
						<div>
							<xsl:apply-templates select="ifepifres:VehicleRegistrationDetails">
								
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="ifepifres:VehicleModificationDetails">
						<div class="title marg-top">Информация об изменении, внесенном в конструкцию транспортного средства (самоходной машины и других видов техники)</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered" rowspan="2">Кодовое обозначение страны</td>
									<td class="graphMain bordered" rowspan="2">Описание нового типа и нового назначения транспортного средства</td>
									<td class="graphMain bordered" rowspan="2">Описание и новое значение характеристики транспортного средства, претерпевшей изменения</td>
									<td class="graphMain bordered" colspan="14">Информация о свидетельстве о соответствии транспортного средства с внесенными в его конструкцию изменениями требованиям безопасности</td>
								</tr>
								<tr class="title">
									<td class="graphMain bordered">Кодовое обозначение страны</td>
									<td class="graphMain bordered">Кодовое обозначение вида документа</td>
									<td class="graphMain bordered">Наименование вида документа</td>
									<td class="graphMain bordered">Наименование документа</td>
									<td class="graphMain bordered">Цифровое или буквенно-цифровое обозначение серии документа</td>
									<td class="graphMain bordered">Цифровое или буквенно-цифровое обозначение, присваиваемое документу при его регистрации</td>
									<td class="graphMain bordered">Дата выдачи, подписания, утверждения или регистрации документа</td>
									<td class="graphMain bordered">Дата начала срока, в течение которого документ имеет силу</td>
									<td class="graphMain bordered">Дата окончания срока, в течение которого документ имеет силу</td>
									<td class="graphMain bordered">Продолжительность срока, в течение которого документ имеет силу</td>
									<td class="graphMain bordered">Строка, идентифицирующая орган государственной власти государства-члена либо уполномоченную им организацию, выдавшую или утвердившую документ</td>
									<td class="graphMain bordered">Полное наименование органа государственной власти государства-члена либо уполномоченной им организации, выдавшей документ</td>
									<td class="graphMain bordered">Описание документа</td>
									<td class="graphMain bordered">Общее количество листов в документе</td>
								</tr>
								<xsl:for-each select="ifepifres:VehicleModificationDetails">
									<xsl:apply-templates select=".">
										
									</xsl:apply-templates>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="ifepifres:MachineModificationDetails">
						<div class="title marg-top">Информация об изменении, внесенном в конструкцию самоходной машины и других видов техники</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td rowspan="2" class="graphMain bordered">Кодовое обозначение страны в которой внесено изменение в конструкцию самоходной машины и других видов техники</td>
									<td rowspan="2" class="graphMain bordered">Описание изменения в конструкции самоходной машины и других видов техники с указанием типа и марки установленных компонентов, способа монтажа, нового типа и нового назначения (специализации)</td>
									<td rowspan="2" class="graphMain bordered">Описание новых характеристик и их новое значение самоходной машины и других видов техники, претерпевших изменения</td>
									<td rowspan="2" class="graphMain bordered">Полное наименование хозяйствующего субъекта или фамилия, имя и отчество физического лица, ведущего хозяйственную деятельность, выдавшего заключение о возможности и порядке внесения изменений в конструкцию самоходной машины и других видов техники</td>
									<td rowspan="2" class="graphMain bordered">Наименование юридического лица, вносившего изменение в конструкцию самоходной машины и других видов техники</td>
									<td class="graphMain bordered" colspan="14">Информация о заключении о возможности и порядке внесения изменений в конструкцию самоходной машины и других видов техники</td>
								</tr>
								<tr class="title">
									<td class="graphMain bordered">Кодовое обозначение страны</td>
									<td class="graphMain bordered">Кодовое обозначение вида документа</td>
									<td class="graphMain bordered">Наименование вида документа</td>
									<td class="graphMain bordered">Наименование документа</td>
									<td class="graphMain bordered">Цифровое или буквенно-цифровое обозначение серии документа</td>
									<td class="graphMain bordered">Цифровое или буквенно-цифровое обозначение, присваиваемое документу при его регистрации</td>
									<td class="graphMain bordered">Дата выдачи, подписания, утверждения или регистрации документа</td>
									<td class="graphMain bordered">Дата начала срока, в течение которого документ имеет силу</td>
									<td class="graphMain bordered">Дата окончания срока, в течение которого документ имеет силу</td>
									<td class="graphMain bordered">Продолжительность срока, в течение которого документ имеет силу</td>
									<td class="graphMain bordered">Строка, идентифицирующая орган государственной власти государства-члена либо уполномоченную им организацию, выдавшую или утвердившую документ</td>
									<td class="graphMain bordered">Полное наименование органа государственной власти государства-члена либо уполномоченной им организации, выдавшей документ</td>
									<td class="graphMain bordered">Описание документа</td>
									<td class="graphMain bordered">Общее количество листов в документе</td>
								</tr>
								<xsl:for-each select="ifepifres:MachineModificationDetails">
									<xsl:apply-templates select=".">
										
									</xsl:apply-templates>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="ifepifres:StatementNumber">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Номер заявления, созданного в СЭП</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="ifepifres:StatementNumber"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ifepifres:StatementStatus">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Статус заявления, созданного в СЭП</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="translate(ifepifres:StatementStatus, '.', ',')"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ifepifres:ErrorData">
						<div class="title marg-top">Ошибки возникшие при обработке заявления</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Код результата обработки заявления</td>
									<td class="graphMain bordered">Текст результата обработки заявления</td>
									<td class="graphMain bordered">Детальное описание результата обработки заявления</td>
								</tr>
								<xsl:for-each select="ifepifres:ErrorData">
									<xsl:apply-templates select=".">
										
									</xsl:apply-templates>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:BaseVehicleDetailsType -->
	<xsl:template match="ifepifres:BaseVehicleDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="ifepifres:VehicleMakeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование марки транспортного средства </td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:VehicleMakeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleMakeCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код марки транспортного средства </td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:VehicleMakeCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Обозначение типа транспортного средства , присвоенное организацией-изготовителем</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ifepifres:VehicleTypeId"/>
					</td>
				</tr>
			</table>
			<xsl:if test="ifepifres:VehicleTypeVariantId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование модели(модификации) базового транспортного средства , присвоенное организацией-изготовителем</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:VehicleTypeVariantId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:DocId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер паспорта (электронного паспорта) транспортного средства </td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:DocId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleEPassportId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер электронного паспорта транспортного средства </td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:VehicleEPassportId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:DocCreationDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата оформления паспорта (электронного паспорта) транспортного средства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="ifepifres:DocCreationDate"/>
							</xsl:call-template>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:BusinessEntityIdType -->
	<xsl:template match="ifepifres:BusinessEntityId">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="ifepifres:Value"/>
		<xsl:if test="ifepifres:KindId">
			<xsl:text> (по справ. </xsl:text>
			<xsl:value-of select="ifepifres:KindId"/>
			<xsl:text>)</xsl:text>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:DocumentDetailsType -->
	<xsl:template match="ifepifres:DocumentDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="bordered">
					<xsl:apply-templates select="ifepifres:UnifiedCountryCode" mode="codeList"/>
				</td>
				<td class="bordered">
					<xsl:apply-templates select="ifepifres:DocKindCode" mode="codeList"/>
				</td>
				<td class="bordered">
					<xsl:value-of select="ifepifres:DocKindName"/>
				</td>
				<td class="bordered">
					<xsl:value-of select="ifepifres:DocName"/>
				</td>
				<td class="bordered">
					<xsl:value-of select="ifepifres:DocSeriesId"/>
				</td>
				<td class="bordered">
					<xsl:value-of select="ifepifres:DocId"/>
				</td>
				<td class="bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="ifepifres:DocCreationDate"/>
					</xsl:call-template>
				</td>
				<td class="bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="ifepifres:StartDate"/>
					</xsl:call-template>
				</td>
				<td class="bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="ifepifres:DocValidityDate"/>
					</xsl:call-template>
				</td>
				<td class="bordered">
					<xsl:value-of select="ifepifres:DocValidityDuration"/>
				</td>
				<td class="bordered">
					<xsl:value-of select="ifepifres:AuthorityId"/>
				</td>
				<td class="bordered">
					<xsl:value-of select="ifepifres:AuthorityName"/>
				</td>
				<td class="bordered">
					<xsl:for-each select="ifepifres:DescriptionText">
						<xsl:value-of select="."/>
						<xsl:if test="position()!=last()">
							<xsl:text>, </xsl:text>
						</xsl:if>
					</xsl:for-each>
				</td>
				<td class="bordered">
					<xsl:for-each select="ifepifres:PageQuantity">
						<xsl:value-of select="."/>
						<xsl:if test="position()!=last()">
							<xsl:text>, </xsl:text>
						</xsl:if>
					</xsl:for-each>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон с дублирующимся match закомментирован -->
	<xsl:template match="ifepifres:ElectricMotorPowerMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:NumbersType -->
	<xsl:template match="ifepifres:ElectricalMachineVoltageMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:NumbersType -->
	<xsl:template match="ifepifres:EngineCapacityMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:EngineDetailsType -->
	<xsl:template match="ifepifres:EngineDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:VehicleComponentMakeName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="ifepifres:VehicleComponentText">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:VehicleComponentModelCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:EngineCylinderQuantity"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="ifepifres:EngineCylinderArrangementText">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="ifepifres:EngineCapacityMeasure">
						
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:EngineCompressionRate"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="ifepifres:EngineMaxPowerDetails">
						<xsl:apply-templates select="ifepifres:EngineMaxPowerDetails">
							
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="ifepifres:EngineMaxTorqueDetails">
						<xsl:apply-templates select="ifepifres:EngineMaxTorqueDetails">
							
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="ifepifres:VehicleComponentLocationText">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:VehicleIdCharacterDetailsType -->
	<xsl:template match="ifepifres:EngineIdCharacterDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:IdCharacterStartingOrdinal"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:IdCharacterQuantity"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="ifepifres:IdCharacterText">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="ifepifres:IdCharacterValueDetails">
						<xsl:apply-templates select="ifepifres:IdCharacterValueDetails">
							
						</xsl:apply-templates>
					</xsl:if>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:EngineMaxPowerDetailsType -->
	<xsl:template match="ifepifres:EngineMaxPowerDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:if test="ifepifres:EngineMaxPowerMeasure">Максимальная мощность двигателя: <xsl:apply-templates select="ifepifres:EngineMaxPowerMeasure"/>
		</xsl:if>
		<xsl:if test="ifepifres:VehicleShaftRotationFrequency">
			<xsl:apply-templates select="ifepifres:VehicleShaftRotationFrequency"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:EngineMaxPowerType -->
	<xsl:template match="ifepifres:EngineMaxPowerMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
		<xsl:if test="ifepifres:MeasurementUnitCodeListId">
			<xsl:text> (по справ. </xsl:text>
			<xsl:value-of select="ifepifres:MeasurementUnitCodeListId"/>
			<xsl:text>)</xsl:text>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:EngineMaxTorqueDetailsType -->
	<xsl:template match="ifepifres:EngineMaxTorqueDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:if test="ifepifres:EngineMaxTorqueMeasure">Максимальный крутящий момент, развиваемый двигателем внутреннего сгорания: <xsl:apply-templates select="ifepifres:EngineMaxTorqueMeasure"/>
		</xsl:if>
		<xsl:if test="ifepifres:VehicleShaftRotationFrequency">
			<br/>
			<xsl:apply-templates select="ifepifres:VehicleShaftRotationFrequency"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:NumbersType -->
	<xsl:template match="ifepifres:EngineMaxTorqueMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:ErrorDataType -->
	<xsl:template match="ifepifres:ErrorData">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:ErrorCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="ifepifres:ErrorText">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="ifepifres:ErrorDetails">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:FuelFeedDetailsType -->
	<xsl:template match="ifepifres:ExhaustDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="ifepifres:VehicleComponentMakeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование марки компонента</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:VehicleComponentMakeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleComponentText">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание типа компонента</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:VehicleComponentText">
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
	<!-- Шаблон для типа ifepifres:FuelFeedDetailsType -->
	<xsl:template match="ifepifres:FuelFeedDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="ifepifres:VehicleComponentMakeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование марки компонента</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:VehicleComponentMakeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleComponentText">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание типа компонента</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:VehicleComponentText">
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
	<!-- Шаблон для типа ifepifres:NumbersType -->
	<xsl:template match="ifepifres:HeightMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:IdCharacterValueDetailsType -->
	<xsl:template match="ifepifres:IdCharacterValueDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:value-of select="ifepifres:IdCharacterValueCode"/>
			<xsl:if test="ifepifres:IdCharacterValueText">
				<xsl:if test="ifepifres:IdCharacterValueCode">
					<xsl:text> (</xsl:text>
				</xsl:if>
			</xsl:if>
			<xsl:for-each select="ifepifres:IdCharacterValueText">
				<xsl:if test="position()!=1">
					<xsl:text>, </xsl:text>
				</xsl:if>
				<xsl:value-of select="."/>
			</xsl:for-each>
			<xsl:if test="ifepifres:IdCharacterValueText">
				<xsl:if test="ifepifres:IdCharacterValueCode">
					<xsl:text>)</xsl:text>
				</xsl:if>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:NumbersType -->
	<xsl:template match="ifepifres:LengthMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:NumbersType -->
	<xsl:template match="ifepifres:LoadingHeightMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:MachineModificationDetailsType -->
	<xsl:template match="ifepifres:MachineModificationDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="ifepifres:UnifiedCountryCode" mode="codeList">
						
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="ifepifres:VehicleModificationText">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="ifepifres:VehicleFeatureText">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:BusinessEntityName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:MachineModificationOrganizationName"/>
				</td>
				<td class="bordered">
					<xsl:apply-templates select="ifepifres:DocumentDetails/ifepifres:UnifiedCountryCode" mode="codeList"/>
				</td>
				<td class="bordered">
					<xsl:apply-templates select="ifepifres:DocumentDetails/ifepifres:DocKindCode" mode="codeList"/>
				</td>
				<td class="bordered">
					<xsl:value-of select="ifepifres:DocumentDetails/ifepifres:DocKindName"/>
				</td>
				<td class="bordered">
					<xsl:value-of select="ifepifres:DocumentDetails/ifepifres:DocName"/>
				</td>
				<td class="bordered">
					<xsl:value-of select="ifepifres:DocumentDetails/ifepifres:DocSeriesId"/>
				</td>
				<td class="bordered">
					<xsl:value-of select="ifepifres:DocumentDetails/ifepifres:DocId"/>
				</td>
				<td class="bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="ifepifres:DocumentDetails/ifepifres:DocCreationDate"/>
					</xsl:call-template>
				</td>
				<td class="bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="ifepifres:DocumentDetails/ifepifres:StartDate"/>
					</xsl:call-template>
				</td>
				<td class="bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="ifepifres:DocumentDetails/ifepifres:DocValidityDate"/>
					</xsl:call-template>
				</td>
				<td class="bordered">
					<xsl:value-of select="ifepifres:DocumentDetails/ifepifres:DocValidityDuration"/>
				</td>
				<td class="bordered">
					<xsl:value-of select="ifepifres:DocumentDetails/ifepifres:AuthorityId"/>
				</td>
				<td class="bordered">
					<xsl:value-of select="ifepifres:DocumentDetails/ifepifres:AuthorityName"/>
				</td>
				<td class="bordered">
					<xsl:for-each select="ifepifres:DocumentDetails/ifepifres:DescriptionText">
						<xsl:value-of select="."/>
						<xsl:if test="position()!=last()">
							<xsl:text>, </xsl:text>
						</xsl:if>
					</xsl:for-each>
				</td>
				<td class="bordered">
					<xsl:for-each select="ifepifres:DocumentDetails/ifepifres:PageQuantity">
						<xsl:value-of select="."/>
						<xsl:if test="position()!=last()">
							<xsl:text>, </xsl:text>
						</xsl:if>
					</xsl:for-each>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:NumbersType -->
	<xsl:template match="ifepifres:MaxHeightMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:DocumentDetailsType -->
	<xsl:template match="ifepifres:OwnerDocDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="ifepifres:UnifiedCountryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="ifepifres:UnifiedCountryCode" mode="codeList"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:DocKindCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение вида документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="ifepifres:DocKindCode" mode="codeList"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:DocKindName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование вида документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:DocKindName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:DocName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:DocName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:DocSeriesId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Цифровое или буквенно-цифровое обозначение серии документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:DocSeriesId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:DocId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Цифровое или буквенно-цифровое обозначение, присваиваемое документу при его регистрации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:DocId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:DocCreationDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата выдачи, подписания, утверждения или регистрации документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="ifepifres:DocCreationDate"/>
							</xsl:call-template>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:StartDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата начала срока, в течение которого документ имеет силу</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="ifepifres:StartDate"/>
							</xsl:call-template>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:DocValidityDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата окончания срока, в течение которого документ имеет силу</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="ifepifres:DocValidityDate"/>
							</xsl:call-template>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:DocValidityDuration">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Продолжительность срока, в течение которого документ имеет силу</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:DocValidityDuration"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:AuthorityId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Строка, идентифицирующая орган государственной власти государства-члена либо уполномоченную им организацию, выдавшую или утвердившую документ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:AuthorityId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:AuthorityName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Полное наименование органа государственной власти государства-члена либо уполномоченной им организации, выдавшей документ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:AuthorityName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:DescriptionText">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание документа</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:DescriptionText">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:PageQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Общее количество листов в документе</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:PageQuantity">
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
	<!-- Шаблон для типа ifepifres:NumbersType -->
	<xsl:template match="ifepifres:PermissibleTowableWeightMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:PowerStorageDeviceDetailsType -->
	<xsl:template match="ifepifres:PowerStorageDeviceDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:for-each select="ifepifres:VehicleComponentText">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="ifepifres:VehicleComponentLocationText">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="ifepifres:VehicleRangeMeasure">
						<xsl:apply-templates select="ifepifres:VehicleRangeMeasure">
							
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="ifepifres:PowerStorageDeviceVoltageMeasure">
						<xsl:apply-templates select="ifepifres:PowerStorageDeviceVoltageMeasure">
							
						</xsl:apply-templates>
					</xsl:if>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:NumbersType -->
	<xsl:template match="ifepifres:PowerStorageDeviceVoltageMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:RecyclingDutyPaidDetailsType -->
	<xsl:template match="ifepifres:RecyclingDutyPaidDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:if test="ifepifres:UnifiedCountryCode">
						<xsl:apply-templates select="ifepifres:UnifiedCountryCode" mode="codeList">
							
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="ifepifres:RecyclingDutyNotPayIndicator='true' or ifepifres:RecyclingDutyNotPayIndicator='1'">
							<xsl:text>ДА</xsl:text>
						</xsl:when>
						<xsl:when test="ifepifres:RecyclingDutyNotPayIndicator='false' or ifepifres:RecyclingDutyNotPayIndicator='0'">
							<xsl:text>НЕТ</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="ifepifres:RecyclingDutyNotPayIndicator"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="ifepifres:RecyclingDutyPaydIndicator='true' or ifepifres:RecyclingDutyPaydIndicator='1'">
							<xsl:text>ДА</xsl:text>
						</xsl:when>
						<xsl:when test="ifepifres:RecyclingDutyPaydIndicator='false' or ifepifres:RecyclingDutyPaydIndicator='0'">
							<xsl:text>НЕТ</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="ifepifres:RecyclingDutyPaydIndicator"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="ifepifres:RecyclingDutyNotPaidReason='1'">
							<xsl:text>абзац 2 пункта 6 статьи 24.1. Федерального закона от 24.06.1998 № 89-ФЗ</xsl:text>
						</xsl:when>
						<xsl:when test="ifepifres:RecyclingDutyNotPaidReason='2'">
							<xsl:text>абзац 3 пункта 6 статьи 24.1. Федерального закона от 24.06.1998 № 89-ФЗ</xsl:text>
						</xsl:when>
						<xsl:when test="ifepifres:RecyclingDutyNotPaidReason='3'">
							<xsl:text>абзац 4 пункта 6 статьи 24.1. Федерального закона от 24.06.1998 № 89-ФЗ</xsl:text>
						</xsl:when>
						<xsl:when test="ifepifres:RecyclingDutyNotPaidReason='4'">
							<xsl:text>решение Коллегии Евразийской экономической комиссии от 22.09.2015 г. № 122</xsl:text>
						</xsl:when>
						<xsl:when test="ifepifres:RecyclingDutyNotPaidReason='5'">
							<xsl:text>утилизационный сбор не уплачивается в отношении транспортных средств, указанных в п.6 ст.24.1  Федерального закона от 24.06.1998 N89-ФЗ (ред. От 28.12.2016) «Об отходах производства и потребления»</xsl:text>
						</xsl:when>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="ifepifres:TPONumber" mode="reg_num"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:SubjectAddressDetailsType -->
	<xsl:template match="ifepifres:SubjectAddressDetails">
		<xsl:for-each select="*">
			<xsl:value-of select="."/>
			<xsl:if test="position()!=last()">
				<xsl:text> , </xsl:text>
			</xsl:if>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:TransmissionUnitDetailsType -->
	<xsl:template match="ifepifres:TransmissionUnitDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:variable name="Transmission" select="count(ifepifres:TransmissionUnitGearDetails)"/>
		<xsl:variable name="VehiclePower" select="count(ifepifres:VehiclePowerTakeOffDetails)"/>
		<xsl:choose>
			<xsl:when test="$Transmission>$VehiclePower">
				<xsl:for-each select="ifepifres:TransmissionUnitGearDetails">
					<xsl:variable name="pos" select="position()"/>
					<tr>
						<xsl:choose>
							<xsl:when test="$pos=1">
								<td class="bordered">
									<xsl:attribute name="rowspan"><xsl:value-of select="$Transmission"/></xsl:attribute>
									<xsl:value-of select="../ifepifres:VehicleUnitKindCode"/>
								</td>
								<td class="graphMain bordered">
									<xsl:attribute name="rowspan"><xsl:value-of select="$Transmission"/></xsl:attribute>
									<xsl:value-of select="../ifepifres:AxisDistribution"/>
								</td>
								<td class="graphMain bordered">
									<xsl:attribute name="rowspan"><xsl:value-of select="$Transmission"/></xsl:attribute>
									<xsl:value-of select="../ifepifres:VehicleComponentMakeName"/>
								</td>
								<td class="graphMain bordered">
									<xsl:attribute name="rowspan"><xsl:value-of select="$Transmission"/></xsl:attribute>
									<xsl:value-of select="../ifepifres:VehicleComponentModelCode"/>
								</td>
								<td class="graphMain bordered">
									<xsl:attribute name="rowspan"><xsl:value-of select="$Transmission"/></xsl:attribute>
									<xsl:for-each select="../ifepifres:VehicleComponentText">
										<xsl:if test="position()!=1">
											<br/>
										</xsl:if>
										<xsl:value-of select="."/>
									</xsl:for-each>
								</td>
								<td class="graphMain bordered">
									<xsl:attribute name="rowspan"><xsl:value-of select="$Transmission"/></xsl:attribute>
									<xsl:value-of select="../ifepifres:TransmissionUnitGearQuantity"/>
								</td>
							</xsl:when>
						</xsl:choose>
						<td class="graphMain bordered">
							<xsl:value-of select="ifepifres:TransmissionUnitGearName"/>
						</td>
						<td class="graphMain bordered">
							<xsl:value-of select="ifepifres:TransmissionUnitGearType"/>
						</td>
						<td class="graphMain bordered">
							<xsl:value-of select="ifepifres:TransmissionUnitGearRate"/>
						</td>
						<td class="graphMain bordered">
							<xsl:value-of select="ifepifres:TransmissionUnitGearRateMax"/>
						</td>
						<td class="graphMain bordered">
							<xsl:choose>
								<xsl:when test="ifepifres:TransmissionUnitReverseGearIndicator='0' or ifepifres:TransmissionUnitReverseGearIndicator='false' or ifepifres:TransmissionUnitReverseGearIndicator='f' ">
									<xsl:text>передача переднего хода</xsl:text>
								</xsl:when>
								<xsl:when test="ifepifres:TransmissionUnitReverseGearIndicator='1' or ifepifres:TransmissionUnitReverseGearIndicator='true' or ifepifres:TransmissionUnitReverseGearIndicator='t' ">
									<xsl:text>передача заднего хода</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="ifepifres:TransmissionUnitReverseGearIndicator"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
						<td class="bordered">
							<xsl:for-each select="../ifepifres:VehiclePowerTakeOffDetails[position() = $pos]/ifepifres:VehicleComponentText">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text> </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
						<td class="bordered">
							<xsl:for-each select="../ifepifres:VehiclePowerTakeOffDetails[position() = $pos]/ifepifres:VehicleComponentLocationText">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text> </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
						<td class="bordered">
							<xsl:value-of select="../ifepifres:VehiclePowerTakeOffDetails[position() = $pos]/ifepifres:VehicleShaftRotationFrequencyMeasure"/>
						</td>
						<td class="bordered">
							<xsl:value-of select="../ifepifres:VehiclePowerTakeOffDetails[position() = $pos]/ifepifres:TransmissionUnitGearRate"/>
						</td>
					</tr>
				</xsl:for-each>
			</xsl:when>
		</xsl:choose>
		<xsl:choose>
			<xsl:when test="($VehiclePower>$Transmission) or ($VehiclePower=$Transmission)">
				<xsl:for-each select="ifepifres:VehiclePowerTakeOffDetails">
					<xsl:variable name="pos" select="position()"/>
					<tr>
						<xsl:choose>
							<xsl:when test="$pos=1">
								<td class="bordered">
									<xsl:attribute name="rowspan"><xsl:value-of select="$VehiclePower"/></xsl:attribute>
									<xsl:value-of select="../ifepifres:VehicleUnitKindCode"/>
								</td>
								<td class="graphMain bordered">
									<xsl:attribute name="rowspan"><xsl:value-of select="$VehiclePower"/></xsl:attribute>
									<xsl:value-of select="../ifepifres:AxisDistribution"/>
								</td>
								<td class="graphMain bordered">
									<xsl:attribute name="rowspan"><xsl:value-of select="$VehiclePower"/></xsl:attribute>
									<xsl:value-of select="../ifepifres:VehicleComponentMakeName"/>
								</td>
								<td class="graphMain bordered">
									<xsl:attribute name="rowspan"><xsl:value-of select="$VehiclePower"/></xsl:attribute>
									<xsl:value-of select="../ifepifres:VehicleComponentModelCode"/>
								</td>
								<td class="graphMain bordered">
									<xsl:attribute name="rowspan"><xsl:value-of select="$VehiclePower"/></xsl:attribute>
									<xsl:for-each select="../ifepifres:VehicleComponentText">
										<xsl:if test="position()!=1">
											<br/>
										</xsl:if>
										<xsl:value-of select="."/>
									</xsl:for-each>
								</td>
								<td class="graphMain bordered">
									<xsl:attribute name="rowspan"><xsl:value-of select="$VehiclePower"/></xsl:attribute>
									<xsl:value-of select="../ifepifres:TransmissionUnitGearQuantity"/>
								</td>
							</xsl:when>
						</xsl:choose>
						<td class="graphMain bordered">
							<xsl:value-of select="../ifepifres:TransmissionUnitGearDetails[position() = $pos]/ifepifres:TransmissionUnitGearName"/>
						</td>
						<td class="graphMain bordered">
							<xsl:value-of select="../ifepifres:TransmissionUnitGearDetails[position() = $pos]/ifepifres:TransmissionUnitGearType"/>
						</td>
						<td class="graphMain bordered">
							<xsl:value-of select="../ifepifres:TransmissionUnitGearDetails[position() = $pos]/ifepifres:TransmissionUnitGearRate"/>
						</td>
						<td class="graphMain bordered">
							<xsl:value-of select="../ifepifres:TransmissionUnitGearDetails[position() = $pos]/ifepifres:TransmissionUnitGearRateMax"/>
						</td>
						<td class="graphMain bordered">
							<xsl:choose>
								<xsl:when test="(../ifepifres:TransmissionUnitGearDetails[position() = $pos]/ifepifres:TransmissionUnitReverseGearIndicator='0') or (../ifepifres:TransmissionUnitGearDetails[position() = $pos]/ ifepifres:TransmissionUnitReverseGearIndicator='false') or (../ifepifres:TransmissionUnitGearDetails[position() = $pos]/ifepifres:TransmissionUnitReverseGearIndicator='f') ">
									<xsl:text>передача переднего хода</xsl:text>
								</xsl:when>
								<xsl:when test="../ifepifres:TransmissionUnitGearDetails[position() = $pos]/ifepifres:TransmissionUnitReverseGearIndicator='1' or ../ifepifres:TransmissionUnitGearDetails[position() = $pos]/ifepifres:TransmissionUnitReverseGearIndicator='true' or ../ifepifres:TransmissionUnitGearDetails[position() = $pos]/ifepifres:TransmissionUnitReverseGearIndicator='t' ">
									<xsl:text>передача заднего хода</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="../ifepifres:TransmissionUnitGearDetails[position() = $pos]/ifepifres:TransmissionUnitReverseGearIndicator"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
						<td class="bordered">
							<xsl:for-each select="ifepifres:VehicleComponentText">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text> </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
						<td class="bordered">
							<xsl:for-each select="ifepifres:VehicleComponentLocationText">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text> </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
						<td class="bordered">
							<xsl:value-of select="ifepifres:VehicleShaftRotationFrequencyMeasure"/>
						</td>
						<td class="bordered">
							<xsl:value-of select="ifepifres:TransmissionUnitGearRate"/>
						</td>
					</tr>
				</xsl:for-each>
			</xsl:when>
		</xsl:choose>
		<xsl:choose>
			<xsl:when test="$VehiclePower='0' and $Transmission='0'">
				<tr>
					<td class="bordered">
						<xsl:value-of select="ifepifres:VehicleUnitKindCode"/>
					</td>
					<td class="bordered">
						<xsl:value-of select="ifepifres:AxisDistribution"/>
					</td>
					<td class="bordered">
						<xsl:value-of select="ifepifres:VehicleComponentMakeName"/>
					</td>
					<td class="bordered">
						<xsl:value-of select="ifepifres:VehicleComponentModelCode"/>
					</td>
					<td class="bordered">
						<xsl:for-each select="ifepifres:VehicleComponentText">
							<xsl:if test="position()!=1">
								<br/>
							</xsl:if>
							<xsl:value-of select="."/>
						</xsl:for-each>
					</td>
					<td class="bordered">
						<xsl:value-of select="ifepifres:TransmissionUnitGearQuantity"/>
					</td>
					<td class="bordered"/>
					<td class="bordered"/>
					<td class="bordered"/>
					<td class="bordered"/>
					<td class="bordered"/>
					<td class="bordered"/>
					<td class="bordered"/>
					<td class="bordered"/>
					<td class="bordered"/>
				</tr>
			</xsl:when>
		</xsl:choose>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:TransmissionUnitGearDetailsType -->
	<xsl:template match="ifepifres:TransmissionUnitGearDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:TransmissionUnitGearName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:TransmissionUnitGearType"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="translate(ifepifres:TransmissionUnitGearRate, '.', ',')"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="translate(ifepifres:TransmissionUnitGearRateMax, '.', ',')"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="ifepifres:TransmissionUnitReverseGearIndicator='true' or ifepifres:TransmissionUnitReverseGearIndicator='1'">
							<xsl:text>ДА</xsl:text>
						</xsl:when>
						<xsl:when test="ifepifres:TransmissionUnitReverseGearIndicator='false' or ifepifres:TransmissionUnitReverseGearIndicator='0'">
							<xsl:text>НЕТ</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="ifepifres:TransmissionUnitReverseGearIndicator"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:CommunicationChannelCodeType -->
	<xsl:template match="ifepifres:UnifiedCommunicationChannelCode">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Обозначение справочника</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ifepifres:CodeListId"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Обозначение вида средства</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ifepifres:Value"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:UnifiedCommunicationDetailsType -->
	<xsl:template match="ifepifres:UnifiedCommunicationDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:if test="ifepifres:UnifiedCommunicationChannelCode">
			<xsl:apply-templates mode="codeList" select="ifepifres:UnifiedCommunicationChannelCode"/>
		</xsl:if>
		<xsl:value-of select="ifepifres:CommunicationChannelName"/>
		<xsl:text> </xsl:text>
		<xsl:for-each select="ifepifres:CommunicationChannelId">
			<xsl:value-of select="."/>
			<xsl:if test="position()!=last()">
				<xsl:text>, </xsl:text>
			</xsl:if>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:VehicleAxleDetailsType -->
	<xsl:template match="ifepifres:VehicleAxleDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:VehicleAxleOrdinal"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="ifepifres:VehicleTechnicallyPermissibleMaxWeightOnAxleMeasure">
						<xsl:apply-templates select="ifepifres:VehicleTechnicallyPermissibleMaxWeightOnAxleMeasure">
							
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="ifepifres:DualTireAxleIndicator='true' or ifepifres:DualTireAxleIndicator='1'">
							<xsl:text>ДА</xsl:text>
						</xsl:when>
						<xsl:when test="ifepifres:DualTireAxleIndicator='false' or ifepifres:DualTireAxleIndicator='0'">
							<xsl:text>НЕТ</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="ifepifres:DualTireAxleIndicator"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="ifepifres:SteeringAxleIndicator='true' or ifepifres:SteeringAxleIndicator='1'">
							<xsl:text>ДА</xsl:text>
						</xsl:when>
						<xsl:when test="ifepifres:SteeringAxleIndicator='false' or ifepifres:SteeringAxleIndicator='0'">
							<xsl:text>НЕТ</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="ifepifres:SteeringAxleIndicator"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="ifepifres:DrivingAxleIndicator='true' or ifepifres:DrivingAxleIndicator='1'">
							<xsl:text>ДА</xsl:text>
						</xsl:when>
						<xsl:when test="ifepifres:DrivingAxleIndicator='false' or ifepifres:DrivingAxleIndicator='0'">
							<xsl:text>НЕТ</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="ifepifres:DrivingAxleIndicator"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="ifepifres:BrakingAxleIndicator='true' or ifepifres:BrakingAxleIndicator='1'">
							<xsl:text>ДА</xsl:text>
						</xsl:when>
						<xsl:when test="ifepifres:BrakingAxleIndicator='false' or ifepifres:BrakingAxleIndicator='0'">
							<xsl:text>НЕТ</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="ifepifres:BrakingAxleIndicator"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="ifepifres:VehicleAxleSweptPathMeasure">
						<xsl:apply-templates select="ifepifres:VehicleAxleSweptPathMeasure">
							
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:VehicleTyreKindCode"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:NumbersType -->
	<xsl:template match="ifepifres:VehicleAxleSweptPathMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:VehicleBodyworkDetailsType -->
	<xsl:template match="ifepifres:VehicleBodyworkDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="ifepifres:VehicleDoorQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Количество дверей </td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:VehicleDoorQuantity"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleCarriageSpaceImplementationText">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание исполнения загрузочного пространства транспортного средства (самоходной машины и других видов техники)</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:VehicleCarriageSpaceImplementationText">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleComponentText">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание конструктивных особенностей (типа) кузова (кабины) транспортного средства </td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:VehicleComponentText">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehiclePassengerQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Пассажировместимость транспортного средства (самоходной машины и других видов техники) при максимальной разрешенной массе</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:VehiclePassengerQuantity"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleTrunkVolumeMeasure">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Общий объем багажных отделений транспортного средства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="ifepifres:VehicleTrunkVolumeMeasure"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleSeatDetails">
				<div class="title marg-top">Информация о местах для сидения транспортного средства</div>
				<div>
					<xsl:apply-templates select="ifepifres:VehicleSeatDetails">
						
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:VehicleBrakingSystemDetailsType -->
	<xsl:template match="ifepifres:VehicleBrakingSystemDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:VehicleBrakingSystemKindCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="ifepifres:VehicleComponentText">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:VehicleClutchDetailsType -->
	<xsl:template match="ifepifres:VehicleClutchDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="ifepifres:VehicleComponentMakeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование марки компонента</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:VehicleComponentMakeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleComponentText">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание типа компонента</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:VehicleComponentText">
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
	<!-- Шаблон для типа ifepifres:VehicleDetailsType -->
	<xsl:template match="ifepifres:VehicleDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="ifepifres:UnifiedCountryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение страны</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="ifepifres:UnifiedCountryCode" mode="codeList"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:DocKindCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение вида документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="ifepifres:DocKindCode" mode="codeList"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:DocKindName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование вида документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:DocKindName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:DocName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:DocName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:DocSeriesId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Цифровое или буквенно-цифровое обозначение серии документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:DocSeriesId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:DocId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Цифровое или буквенно-цифровое обозначение, присваиваемое документу при его регистрации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:DocId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:DocCreationDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата выдачи, подписания, утверждения или регистрации документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="ifepifres:DocCreationDate"/>
							</xsl:call-template>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:StartDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата начала срока, в течение которого документ имеет силу</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="ifepifres:StartDate"/>
							</xsl:call-template>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:DocValidityDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата окончания срока, в течение которого документ имеет силу</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="ifepifres:DocValidityDate"/>
							</xsl:call-template>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:DocValidityDuration">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Продолжительность срока, в течение которого документ имеет силу</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:DocValidityDuration"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:AuthorityId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Строка, идентифицирующая орган государственной власти государства-члена либо уполномоченную им организацию, выдавшую или утвердившую документ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:AuthorityId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:AuthorityName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Полное наименование органа государственной власти государства-члена либо уполномоченной им организации, выдавшей документ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:AuthorityName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:DescriptionText">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание документа</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:DescriptionText">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:PageQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Общее количество листов в документе</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:PageQuantity">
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
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="ifepifres:VehicleIdInfoDetails">
				<div class="title marg-top">Информация об идентификационных номерах транспортного средства  или его компонента, присвоенных организацией-изготовителем</div>
				<div>
					<xsl:apply-templates select="ifepifres:VehicleIdInfoDetails">
						
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleCategoryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение категории транспортного средства в соответствии с Конвенцией о дорожном движении от 8 ноября 1968 года</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:VehicleCategoryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:MachineCategoryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение категории в соответствии с приложением № 7 к Порядку функционирования систем электронных паспортов транспортных средств (электронных паспортов шасси транспортных средств) и электронных паспортов самоходных машин и других видов техники, утвержденному Решением Коллегии Евразийской экономической комиссии от 22 сентября 2015 г. № 122</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:MachineCategoryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleCharacteristicsName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование транспортного средства , определяемое его конструкторскими особенностями и назначением</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:VehicleCharacteristicsName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Кодовое обозначение основного цвета, нанесенного на наружные поверхности кузова (кабины, прицепа) транспортного средства </td>
					<td class="graphMain value" style="width:50%">
						<xsl:for-each select="ifepifres:VehicleBodyColourCode">
							<xsl:value-of select="."/>
							<xsl:if test="position()!=last()">
								<xsl:text>, </xsl:text>
							</xsl:if>
						</xsl:for-each>
					</td>
				</tr>
			</table>
			<xsl:if test="ifepifres:BodyMultiColourIndicator">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак, определяющий наличие комбинированного цвета кузова (кабины, прицепа)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="ifepifres:BodyMultiColourIndicator='true' or ifepifres:BodyMultiColourIndicator='1'">
									<xsl:text>комбинированный (многоцветный)</xsl:text>
								</xsl:when>
								<xsl:when test="ifepifres:BodyMultiColourIndicator='false' or ifepifres:BodyMultiColourIndicator='0'">
									<xsl:text>одноцветный</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="ifepifres:BodyMultiColourIndicator"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleBodyColourName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование оттенка цвета или цвета в соответствии со спецификацией организации-изготовителя транспортного средства </td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:VehicleBodyColourName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:ManufactureYear">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Год изготовления транспортного средства </td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:ManufactureYear"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:ManufactureMonth">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Месяц изготовления транспортного средства </td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:ManufactureMonth"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleImportcodeList">
				<div class="title marg-top">Кодовое обозначение страны вывоза  в соответствии с классификатором стран мира</div>
				<div>
					<xsl:apply-templates select="ifepifres:VehicleImportcodeList">
						
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="ifepifres:NotCustomsDocumentIndicator">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наличие серии, номера таможенного приходного ордера, номера таможенной декларации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="ifepifres:NotCustomsDocumentIndicator='true' or ifepifres:NotCustomsDocumentIndicator='1'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:when test="ifepifres:NotCustomsDocumentIndicator='false' or ifepifres:NotCustomsDocumentIndicator='0'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="ifepifres:NotCustomsDocumentIndicator"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:CustomsDocumentId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Серия, номер таможенного приходного ордера или номер таможенной декларации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="ifepifres:CustomsDocumentId" mode="reg_num"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:RecyclingDutyPaidDetails">
				<div class="title marg-top">Информация об утилизационном сборе</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Государство, на территории которого осуществлена уплата утилизационного или иного аналогичного сбора</td>
							<td class="graphMain bordered">Необходимость уплаты утилизационного сбора с транспортного средства</td>
							<td class="graphMain bordered">Утилизационный сбор уплачен</td>
							<td class="graphMain bordered">Основание уплаты утилизационного сбора</td>
							<td class="graphMain bordered">Номер ТПО</td>
						</tr>
						<xsl:for-each select="ifepifres:RecyclingDutyPaidDetails">
							<xsl:apply-templates select=".">
								
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td>
						<br/>
					</td>
				</tr>
			</table>
			<xsl:if test="ifepifres:NotVehicleCustomsRestrictionIndicator">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Таможенные ограничения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="ifepifres:NotVehicleCustomsRestrictionIndicator='true' or ifepifres:NotVehicleCustomsRestrictionIndicator='1'">
									<xsl:text>Присутствуют</xsl:text>
								</xsl:when>
								<xsl:when test="ifepifres:NotVehicleCustomsRestrictionIndicator='false' or ifepifres:NotVehicleCustomsRestrictionIndicator='0'">
									<xsl:text>Отсутствуют</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="ifepifres:NotVehicleCustomsRestrictionIndicator"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleCustomsRestrictionText">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание таможенного ограничения по использованию и (или) распоряжению транспортным средством  в соответствии с условиями заявленной таможенной процедуры или в соответствии с условиями, установленными для отдельных категорий товаров, не подлежащих в соответствии с международными договорами и актами, составляющими право Союза, помещению под таможенные процедуры</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:VehicleCustomsRestrictionText">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:NoteText">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Сведения о базовом оборудовании транспортного средства , а также иная дополнительная информация, указанная организацией-изготовителем</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:NoteText">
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
	<!-- Шаблон для типа ifepifres:VehicleElectricalMachineDetailsType -->
	<xsl:template match="ifepifres:VehicleElectricalMachineDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:ElectricalMachineKindCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:VehicleComponentModelCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:VehicleComponentMakeName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="ifepifres:VehicleComponentText">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="ifepifres:ElectricMotorPowerMeasure">
						<xsl:apply-templates select="ifepifres:ElectricMotorPowerMeasure">
							
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="ifepifres:ElectricalMachineVoltageMeasure">
						
					</xsl:apply-templates>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:NumbersType -->
	<xsl:template match="ifepifres:VehicleGroundClearanceMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:NumbersType -->
	<xsl:template match="ifepifres:VehicleHitchLoadMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:VehicleIdCharacterDetailsType -->
	<xsl:template match="ifepifres:VehicleIdCharacterDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:IdCharacterStartingOrdinal"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:IdCharacterQuantity"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="ifepifres:IdCharacterText">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="ifepifres:IdCharacterValueDetails">
						<xsl:apply-templates select="ifepifres:IdCharacterValueDetails">
							
						</xsl:apply-templates>
					</xsl:if>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:VehicleIdInfoDetailsType -->
	<xsl:template match="ifepifres:VehicleIdInfoDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<table>
			<tbody>
				<xsl:if test="ifepifres:VehicleIdDetails">
					<xsl:for-each select="ifepifres:VehicleIdDetails">
						<xsl:apply-templates select="." mode="Number">
							<xsl:with-param name="name" select="'Идентификационный номер транспортного средства'"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</xsl:if>
				<xsl:if test="ifepifres:VehicleEngineIdDetails[ifepifres:NotVehicleIdentityNumberIndicator='f' or ifepifres:NotVehicleIdentityNumberIndicator='false' or ifepifres:NotVehicleIdentityNumberIndicator='0']">
					<tr>
						<td class="annot graphMain" width="50%">Номер двигателя</td>
						<td width="50%" class="value graphMain">
							<xsl:for-each select="ifepifres:VehicleEngineIdDetails[ifepifres:NotVehicleIdentityNumberIndicator='f' or ifepifres:NotVehicleIdentityNumberIndicator='false' or ifepifres:NotVehicleIdentityNumberIndicator='0']">
								<xsl:value-of select="ifepifres:VehicleIdentityNumberId"/>
								<xsl:if test="position()!=last()">
									<xsl:text> / </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="ifepifres:VehicleFrameIdDetails">
					<xsl:for-each select="ifepifres:VehicleFrameIdDetails">
						<xsl:apply-templates select="." mode="Number">
							<xsl:with-param name="name" select="'Номер шасси (рамы) транспортного средства'"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</xsl:if>
				<xsl:if test="ifepifres:VehicleBodyIdDetails">
					<xsl:for-each select="ifepifres:VehicleBodyIdDetails">
						<xsl:apply-templates select="." mode="Number">
							<xsl:with-param name="name" select="'Номер кузова (кабины, прицепа)'"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</xsl:if>
				<xsl:if test="ifepifres:MachineBodyIdDetails">
					<xsl:for-each select="ifepifres:MachineBodyIdDetails">
						<xsl:apply-templates select="." mode="Number">
							<xsl:with-param name="name" select="'Номер кузова (кабины, в том числе кабины оператора, прицепа, рамы) самоходной машины и других видов техники'"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</xsl:if>
				<xsl:if test="ifepifres:GearboxIdDetails">
					<xsl:for-each select="ifepifres:GearboxIdDetails">
						<xsl:apply-templates select="." mode="Number">
							<xsl:with-param name="name" select="'Идентификационный номер коробки передач'"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</xsl:if>
				<xsl:if test="ifepifres:MainPoweredAxleIdDetails[ifepifres:NotVehicleIdentityNumberIndicator='f' or ifepifres:NotVehicleIdentityNumberIndicator='false' or ifepifres:NotVehicleIdentityNumberIndicator='0']">
					<tr>
						<td class="annot graphMain" width="50%">Идентификационный номер основного ведущего моста</td>
						<td width="50%" class="value graphMain">
							<xsl:for-each select="ifepifres:MainPoweredAxleIdDetails[ifepifres:NotVehicleIdentityNumberIndicator='f' or ifepifres:NotVehicleIdentityNumberIndicator='false' or ifepifres:NotVehicleIdentityNumberIndicator='0']">
								<xsl:value-of select="ifepifres:VehicleIdentityNumberId"/>
								<xsl:if test="position()!=last()">
									<xsl:text> / </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="ifepifres:VehicleEmergencyCallDeviceIdDetails">
					<xsl:for-each select="ifepifres:VehicleEmergencyCallDeviceIdDetails">
						<xsl:apply-templates select="." mode="Number">
							<xsl:with-param name="name" select="'Идентификационный номер устройства вызова экстренных оперативных служб'"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</xsl:if>
				<xsl:if test="ifepifres:VehicleSatelliteNavigationIdDetails">
					<xsl:for-each select="ifepifres:VehicleSatelliteNavigationIdDetails">
						<xsl:apply-templates select="." mode="Number">
							<xsl:with-param name="name" select="'Идентификационный номер аппаратуры спутниковой навигации ГЛОНАСС или ГЛОНАСС совместно с иными глобальными навигационными спутниковыми системами'"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</xsl:if>
				<xsl:if test="ifepifres:VehicleTachographIdDetails">
					<xsl:for-each select="ifepifres:VehicleTachographIdDetails">
						<xsl:apply-templates select="." mode="Number">
							<xsl:with-param name="name" select="'Идентификационный номер технического средства контроля за соблюдением водителем транспортного средства режимов движения, труда и отдыха'"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:FuelFeedDetailsType -->
	<xsl:template mode="Number" match="*">
		<xsl:param name="name" select="''"/>
		<xsl:if test="ifepifres:VehicleIdentityNumberId">
			<tr>
				<td class="annot graphMain" width="50%"><xsl:value-of select="$name"/></td>
				<td width="50%" class="value graphMain">
					<xsl:value-of select="ifepifres:VehicleIdentityNumberId"/>
				</td>
			</tr>
		</xsl:if>
	</xsl:template>
	<xsl:template match="ifepifres:VehicleIgnitionDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="ifepifres:VehicleComponentMakeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование марки компонента</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:VehicleComponentMakeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleComponentText">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание типа компонента</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:VehicleComponentText">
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
	<!-- Шаблон для типа ifepifres:codeListType -->
	<xsl:template match="ifepifres:VehicleImportcodeList">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Обозначение справочника</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ifepifres:CodeListId"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код страны</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ifepifres:Value"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:VehicleLabelingDetailsType -->
	<xsl:template match="ifepifres:VehicleLabelingDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="ifepifres:VehicleComponentLocationText">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание места расположения таблички организации-изготовителя на транспортном средстве (шасси транспортного средства, самоходной машине и другом виде техники), достаточное для его обнаружения</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:VehicleComponentLocationText">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:NotManufacturerPlateIndicator">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отсутствие таблички изготовителя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="ifepifres:NotManufacturerPlateIndicator='true' or ifepifres:NotManufacturerPlateIndicator='1'">
									<xsl:text>Табличка отсутствует</xsl:text>
								</xsl:when>
								<xsl:when test="ifepifres:NotManufacturerPlateIndicator='false' or ifepifres:NotManufacturerPlateIndicator='0'">
									<xsl:text>Табличка присутствует</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="ifepifres:NotManufacturerPlateIndicator"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleIdentificationNumberLocationText">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание места расположения идентификационного номера на транспортном средстве (шасси транспортного средства), достаточное для его обнаружения</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:VehicleIdentificationNumberLocationText">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:EngineIdentificationNumberLocationText">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание места расположения идентификационного номера двигателя, достаточное для его обнаружения</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:EngineIdentificationNumberLocationText">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleIdCharacterDetails">
				<div class="title marg-top">Информация о символе (сочетании символов) в составе идентификационного номера транспортного средства </div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Порядковый номер символа (первого символа в сочетании символов) идентификационного номера</td>
							<td class="graphMain bordered">Количество символов в сочетании символов идентификационного номера</td>
							<td class="graphMain bordered">Описание символа (сочетания символов) идентификационного номера</td>
							<td class="graphMain bordered">Информация о значении символов (сочетания символов), составляющих идентификационный номер транспортного средства </td>
						</tr>
						<xsl:for-each select="ifepifres:VehicleIdCharacterDetails">
							<xsl:apply-templates select=".">
								
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:EngineIdCharacterDetails">
				<div class="title marg-top">Информация о символе (сочетании символов) в составе идентификационного номера двигателя</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Порядковый номер символа (первого символа в сочетании символов) идентификационного номера</td>
							<td class="graphMain bordered">Количество символов в сочетании символов идентификационного номера</td>
							<td class="graphMain bordered">Описание символа (сочетания символов) идентификационного номера</td>
							<td class="graphMain bordered">Информация о значении символов (сочетания символов), составляющих идентификационный номер транспортного средства </td>
						</tr>
						<xsl:for-each select="ifepifres:EngineIdCharacterDetails">
							<xsl:apply-templates select=".">
								
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:VehicleManufacturerDetailsType -->
	<xsl:template match="ifepifres:VehicleManufacturerDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="ifepifres:UnifiedCountryCode" mode="codeList"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:BusinessEntityName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:BusinessEntityBriefName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:BusinessEntityTypeName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="ifepifres:BusinessEntityId">
						<xsl:apply-templates select="ifepifres:BusinessEntityId">
							
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="ifepifres:SubjectAddressDetails"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="ifepifres:UnifiedCommunicationDetails">
						<xsl:for-each select="ifepifres:UnifiedCommunicationDetails">
							<br/>
							<xsl:apply-templates select="."/>
						</xsl:for-each>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:VehicleManufacturerKindCode"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:VehicleMassMeasureType -->
	<xsl:template match="ifepifres:VehicleMassMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:VehicleMassCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:NumbersType -->
	<xsl:template match="ifepifres:VehicleMaxBrakedTrailerWeightMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:NumbersType -->
	<xsl:template match="ifepifres:VehicleMaxSpeedMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:NumbersType -->
	<xsl:template match="ifepifres:VehicleMaxUnbrakedTrailerWeightMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:VehicleModificationDetailsType -->
	<xsl:template match="ifepifres:VehicleModificationDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="ifepifres:UnifiedCountryCode" mode="codeList"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="ifepifres:VehicleModificationText">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="ifepifres:VehicleFeatureText">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="bordered">
					<xsl:apply-templates select="ifepifres:DocumentDetails/ifepifres:UnifiedCountryCode" mode="codeList"/>
				</td>
				<td class="bordered">
					<xsl:apply-templates select="ifepifres:DocumentDetails/ifepifres:DocKindCode" mode="codeList"/>
				</td>
				<td class="bordered">
					<xsl:value-of select="ifepifres:DocumentDetails/ifepifres:DocKindName"/>
				</td>
				<td class="bordered">
					<xsl:value-of select="ifepifres:DocumentDetails/ifepifres:DocName"/>
				</td>
				<td class="bordered">
					<xsl:value-of select="ifepifres:DocumentDetails/ifepifres:DocSeriesId"/>
				</td>
				<td class="bordered">
					<xsl:value-of select="ifepifres:DocumentDetails/ifepifres:DocId"/>
				</td>
				<td class="bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="ifepifres:DocumentDetails/ifepifres:DocCreationDate"/>
					</xsl:call-template>
				</td>
				<td class="bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="ifepifres:DocumentDetails/ifepifres:StartDate"/>
					</xsl:call-template>
				</td>
				<td class="bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="ifepifres:DocumentDetails/ifepifres:DocValidityDate"/>
					</xsl:call-template>
				</td>
				<td class="bordered">
					<xsl:value-of select="ifepifres:DocumentDetails/ifepifres:DocValidityDuration"/>
				</td>
				<td class="bordered">
					<xsl:value-of select="ifepifres:DocumentDetails/ifepifres:AuthorityId"/>
				</td>
				<td class="bordered">
					<xsl:value-of select="ifepifres:DocumentDetails/ifepifres:AuthorityName"/>
				</td>
				<td class="bordered">
					<xsl:for-each select="ifepifres:DocumentDetails/ifepifres:DescriptionText">
						<xsl:value-of select="."/>
						<xsl:if test="position()!=last()">
							<xsl:text>, </xsl:text>
						</xsl:if>
					</xsl:for-each>
				</td>
				<td class="bordered">
					<xsl:for-each select="ifepifres:DocumentDetails/ifepifres:PageQuantity">
						<xsl:value-of select="."/>
						<xsl:if test="position()!=last()">
							<xsl:text>, </xsl:text>
						</xsl:if>
					</xsl:for-each>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:VehicleOverallDimensionDetailsType -->
	<xsl:template match="ifepifres:VehicleOverallDimensionDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="ifepifres:LengthMeasure">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Линейный размер объекта в продольном направлении</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="ifepifres:LengthMeasure"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:WidthMeasure">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Линейный размер объекта в поперечном направлении</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="ifepifres:WidthMeasure"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:HeightMeasure">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Линейный размер объекта в вертикальном направлении</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="ifepifres:HeightMeasure"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:LoadingHeightMeasure">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Линейный размер объекта в вертикальном направлении</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="ifepifres:LoadingHeightMeasure"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:MaxHeightMeasure">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Линейный размер объекта в вертикальном направлении</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="ifepifres:MaxHeightMeasure"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:PictureType -->
	<xsl:template match="ifepifres:VehiclePicture">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:FileName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:Value"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:VehiclePowerTakeOffDetailsType -->
	<xsl:template match="ifepifres:VehiclePowerTakeOffDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:for-each select="ifepifres:VehicleComponentText">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="ifepifres:VehicleComponentLocationText">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="ifepifres:VehicleShaftRotationFrequencyMeasure">
						<xsl:apply-templates select="ifepifres:VehicleShaftRotationFrequencyMeasure">
							
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="translate(ifepifres:TransmissionUnitGearRate, '.', ',')"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:NumbersType -->
	<xsl:template match="ifepifres:VehicleRangeMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:VehicleRegistrationDetailsType -->
	<xsl:template match="ifepifres:VehicleRegistrationDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="ifepifres:UnifiedCountryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение государства-члена, в котором осуществлены регистрационные действия</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="ifepifres:UnifiedCountryCode" mode="codeList"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:LegalPersonKindCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение вида собственника (владельца) транспортного средства или самоходной машины</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:LegalPersonKindCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:RegistrationEventKindCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование регистрационного действия, совершенного в отношении транспортного средства или самоходной машины</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:RegistrationEventKindCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:EventName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование регистрационного действия, совершенного в отношении транспортного средства или самоходной машины</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:EventName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:EventDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата совершения регистрационного действия в отношении транспортного средства или самоходной машины</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="ifepifres:EventDate"/>
							</xsl:call-template>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:TerritoryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение региона, на территории которого зарегистрирован собственник (владелец) транспортного средства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:TerritoryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:VehicleRunningGearDetailsType -->
	<xsl:template match="ifepifres:VehicleRunningGearDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="ifepifres:VehicleWheelQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Количество колес транспортного средства </td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:VehicleWheelQuantity"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:PoweredWheelQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Количество ведущих колес </td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:PoweredWheelQuantity"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:PoweredWheelLocation">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Ведущие колеса</td>
						<td class="value graphMain" style="width:50%">
							<xsl:for-each select="ifepifres:PoweredWheelLocation">
								<xsl:if test="position()!=1">, </xsl:if>
								<xsl:value-of select="translate(., '.', ',')"/>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleWheelLocationQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Количество и расположение колес</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:VehicleWheelLocationQuantity">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleFrameText">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание конструктивных особенностей (типа) рамы </td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:VehicleFrameText">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:MachineFrameText">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание конструктивных особенностей (типа) рамы самоходной машины и других видов техники</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:MachineFrameText">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleAxleDetails">
				<div class="title marg-top">Информация об оси транспортного средства </div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Порядковый номер оси по ходу движения транспортного средства </td>
							<td class="graphMain bordered">Технически допустимая максимальная масса, приходящаяся на ось транспортного средства , определенная изготовителем</td>
							<td class="graphMain bordered">Наличие на оси колес со сдвоенными шинами</td>
							<td class="graphMain bordered">Управляемая ось</td>
							<td class="graphMain bordered">Ведущая ось</td>
							<td class="graphMain bordered">Тормозная ось</td>
							<td class="graphMain bordered">Величина колеи оси </td>
							<td class="graphMain bordered">Кодовое обозначение вида применяемой пневматической шины транспортного средства </td>
						</tr>
						<xsl:for-each select="ifepifres:VehicleAxleDetails">
							<xsl:apply-templates select=".">
								
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleWheelbaseMeasure">
				<div class="title marg-top">Колесная база транспортного средства </div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Единица измерения</td>
							<td class="graphMain bordered">Значение</td>
						</tr>
						<xsl:for-each select="ifepifres:VehicleWheelbaseMeasure">
							<xsl:apply-templates select=".">
								
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td>
						<br/>
					</td>
				</tr>
			</table>
			<xsl:if test="ifepifres:VehicleGroundClearanceMeasure">
				<table>
					<tbody>
						<tr>
							<td class="annot graphMain" style="width:50%">Дорожный просвет самоходной машины и других видов техники</td>
							<td class="graphMain value" style="width:50%">
								<xsl:apply-templates select="ifepifres:VehicleGroundClearanceMeasure"/>
							</td>
						</tr>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleTransmissionText">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание типа трансмиссии транспортного средства </td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:VehicleTransmissionText">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:MachineTransmissionText">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание схемы трансмиссии самоходной машины и других видов техники</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:MachineTransmissionText">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:TransmissionUnitDetails">
				<div class="title marg-top">Информация об узле трансмиссии </div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td rowspan="2" class="graphMain bordered">Кодовое обозначение узла транспортного средства </td>
							<td rowspan="2" class="graphMain bordered">Распределение по осям для множественной Главной передачи</td>
							<td rowspan="2" class="graphMain bordered">Наименование марки узла трансмиссии</td>
							<td rowspan="2" class="graphMain bordered">Кодовое обозначение вида узла трансмиссии транспортного средства , присвоенное организацией-изготовителем</td>
							<td rowspan="2" class="graphMain bordered">Описание конструктивных особенностей (типа) узла трансмиссии транспортного средства </td>
							<td rowspan="2" class="graphMain bordered">Количество передач узла трансмиссии транспортного средства </td>
							<td colspan="5" class="graphMain bordered">Информация о передаче узла трансмиссии транспортного средства </td>
							<td class="graphMain bordered" colspan="4">Информация о вале отбора мощности</td>
						</tr>
						<tr class="title">
							<td class="graphMain bordered">Наименование передачи узла трансмиссии</td>
							<td class="graphMain bordered">Тип передаточного числа передачи узла трансмиссии</td>
							<td class="graphMain bordered">Передаточное число передачи узла трансмиссии (для бесступенчатой коробки передач – нижняя граница диапазона)</td>
							<td class="graphMain bordered">Передаточное число передачи узла трансмиссии (для бесступенчатой коробки передач – верхняя граница диапазона)</td>
							<td class="graphMain bordered">Признак, определяющий передачу заднего хода</td>
							<td class="graphMain bordered">Описание конструктивных особенностей (типа) вала отбора мощности</td>
							<td class="graphMain bordered">Описание места расположения компонента транспортного средства (шасси транспортного средства, самоходной машины и других видов техники), достаточное для его обнаружения</td>
							<td class="graphMain bordered">Скорость вращения вала транспортного средства (шасси транспортного средства, самоходной машины и других видов техники)</td>
							<td class="graphMain bordered">Отношение частоты вращения вала отбора мощности к коленчатому валу двигателя</td>
						</tr>
						<xsl:for-each select="ifepifres:TransmissionUnitDetails">
							<xsl:apply-templates select=".">
								
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleClutchDetails">
				<div class="title marg-top">Информация о сцеплении транспортного средства</div>
				<div>
					<xsl:apply-templates select="ifepifres:VehicleClutchDetails">
						
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleSuspensionDetails">
				<div class="title marg-top">Информация о подвеске транспортного средства </div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Кодовое обозначение вида подвески транспортного средства </td>
							<td class="graphMain bordered">Описание типа подвески транспортного средства </td>
						</tr>
						<xsl:for-each select="ifepifres:VehicleSuspensionDetails">
							<xsl:apply-templates select=".">
								
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleSteeringDetails">
				<div class="title marg-top">Информация о рулевом управлении транспортного средства </div>
				<div>
					<xsl:apply-templates select="ifepifres:VehicleSteeringDetails">
						
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleTyreKindCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение вида применяемой пневматической шины транспортного средства </td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:VehicleTyreKindCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:VehicleSeatDetailsType -->
	<xsl:template match="ifepifres:VehicleSeatDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Количество мест для сидения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="ifepifres:SeatQuantity"/>
					</td>
				</tr>
			</table>
			<xsl:if test="ifepifres:SeatDescription">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание мест для сидения. Для категорий М2 и М3</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:SeatDescription"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleSeatRawDetails">
				<div class="title marg-top">Информация о ряде мест для сидения транспортного средства</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Порядковый номер ряда мест для сидения</td>
							<td class="graphMain bordered">Количество мест для сидения в ряде мест для сидения</td>
						</tr>
						<xsl:for-each select="ifepifres:VehicleSeatRawDetails">
							<xsl:apply-templates select=".">
								
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:VehicleSeatRawDetailsType -->
	<xsl:template match="ifepifres:VehicleSeatRawDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:SeatRawOrdinal"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:SeatQuantity"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:VehicleShaftRotationFrequencyType -->
	<xsl:template match="ifepifres:VehicleShaftRotationFrequency">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:if test="ifepifres:VehicleShaftRotationFrequencyMinMeasure">
			<br/>
			<br/>Минимальная скорость вращения коленчатого вала двигателя внутреннего сгорания: <xsl:apply-templates select="ifepifres:VehicleShaftRotationFrequencyMinMeasure"/>
		</xsl:if>
		<xsl:if test="ifepifres:VehicleShaftRotationFrequencyMaxMeasure">
			<br/>
			<br/>Максимальная скорость вращения коленчатого вала двигателя внутреннего сгорания: <xsl:apply-templates select="ifepifres:VehicleShaftRotationFrequencyMaxMeasure"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:NumbersType -->
	<xsl:template match="ifepifres:VehicleShaftRotationFrequencyMaxMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:NumbersType -->
	<xsl:template match="ifepifres:VehicleShaftRotationFrequencyMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:NumbersType -->
	<xsl:template match="ifepifres:VehicleShaftRotationFrequencyMinMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:VehicleSteeringDetailsType -->
	<xsl:template match="ifepifres:VehicleSteeringDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Описание конструктивных особенностей (типа) рулевого управления транспортного средства </td>
					<td class="graphMain value" style="width:50%">
						<xsl:for-each select="ifepifres:VehicleComponentText">
							<xsl:value-of select="."/>
							<xsl:if test="position()!=last()">
								<xsl:text>, </xsl:text>
							</xsl:if>
						</xsl:for-each>
					</td>
				</tr>
			</table>
			<xsl:if test="ifepifres:VehicleComponentMakeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование марки рулевого управления </td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:VehicleComponentMakeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:SteeringWheelPositionCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение положения рулевого колеса (органов рулевого управления) относительно продольной оси самоходной машины</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:SteeringWheelPositionCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleComponentLocationText">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание места расположения рулевого управления транспортного средства , достаточное для его обнаружения</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:VehicleComponentLocationText">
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
	<!-- Шаблон для типа ifepifres:VehicleSuspensionDetailsType -->
	<xsl:template match="ifepifres:VehicleSuspensionDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:VehicleSuspensionKindCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="ifepifres:VehicleComponentText">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:NumbersType -->
	<xsl:template match="ifepifres:VehicleTechnicallyPermissibleMaxWeightOnAxleMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:NumbersType -->
	<xsl:template match="ifepifres:VehicleTrunkVolumeMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:VehicleTypeDetailsType -->
	<xsl:template match="ifepifres:VehicleTypeDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="ifepifres:NotVehicleMakeNameIndicator">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Марка транспортного средства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="ifepifres:NotVehicleMakeNameIndicator='true' or ifepifres:NotVehicleMakeNameIndicator='1'">
									<xsl:text>Отсутствует</xsl:text>
								</xsl:when>
								<xsl:when test="ifepifres:NotVehicleMakeNameIndicator='false' or ifepifres:NotVehicleMakeNameIndicator='0'">
									<xsl:text>Присутствует</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="ifepifres:NotVehicleMakeNameIndicator"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleMakeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование марки транспортного средства , присвоенное организацией-изготовителем</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:VehicleMakeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleMakeCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Краткое условное обозначение марки транспортного средства , присвоенное организацией-изготовителем</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:VehicleMakeCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:NotVehicleCommercialNameIndicator">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Коммерческое наименование транспортного средства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="ifepifres:NotVehicleCommercialNameIndicator='true' or ifepifres:NotVehicleCommercialNameIndicator='1'">
									<xsl:text>Отсутствует</xsl:text>
								</xsl:when>
								<xsl:when test="ifepifres:NotVehicleCommercialNameIndicator='false' or ifepifres:NotVehicleCommercialNameIndicator='0'">
									<xsl:text>Присутствует</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="ifepifres:NotVehicleCommercialNameIndicator"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleCommercialName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Коммерческое наименование транспортного средства , присвоенное организацией-изготовителем</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:VehicleCommercialName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleTypeId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификационный номер типа транспортного средства , присвоенный организацией-изготовителем</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:VehicleTypeId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleTechCategoryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение категории  в соответствии с техническим регламентом Таможенного союза «О безопасности колесных транспортных средств»
                        (ТР ТС 018/2011), принятым Решением Комиссии Таможенного союза от 9 декабря 2011 г. № 877, присвоенное организацией-изготовителем</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:VehicleTechCategoryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:MachineTechCategoryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение категории самоходной машины и других видов техники в соответствии с техническим регламентом Таможенного союза «О безопасности машин и оборудования»
                        (ТР ТС 010/2011), принятым Решением Комиссии Таможенного союза от 18 октября 2011 г. № 823, техническим регламентом Таможенного союза «О безопасности колесных транспортных средств»
                        (ТР ТС 018/2011), принятым Решением Комиссии Таможенного союза от 9 декабря 2011 г. № 877, техническим регламентом Таможенного союза «О безопасности сельскохозяйственных и лесохозяйственных
                        тракторов и прицепов к ним» (ТР ТС 031/2012), принятым Решением Совета Евразийской экономической комиссии от 20 июля 2012 г. № 60</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:MachineTechCategoryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:PropulsionKindCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение типа движителя самоходной машины</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:PropulsionKindCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:PropulsionKindName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование типа движителя самоходной машины и других видов техники</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:PropulsionKindName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:ReversibleControlIndicator">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наличие реверсивного места оператора в зависимости от наличия (отсутствия) в конструкции машины реверсивного места оператора</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="ifepifres:ReversibleControlIndicator='true' or ifepifres:ReversibleControlIndicator='1'">
									<xsl:text>Имеется</xsl:text>
								</xsl:when>
								<xsl:when test="ifepifres:ReversibleControlIndicator='false' or ifepifres:ReversibleControlIndicator='0'">
									<xsl:text>Отсутствует</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="ifepifres:ReversibleControlIndicator"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleLayoutPatternText">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание схемы компоновки транспортного средства </td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:VehicleLayoutPatternText"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleEquipmentText">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание оборудования (в том числе дополнительного) </td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:VehicleEquipmentText">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehiclePicture">
				<div class="title marg-top">Изображение общего вида (чертеж) транспортного средства </div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Наименование изображения</td>
							<td class="graphMain bordered">Изображение</td>
						</tr>
						<xsl:for-each select="ifepifres:VehiclePicture">
							<xsl:apply-templates select=".">
								
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleUseRestrictionIndicator">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наличие ограничений использования транспортного средства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="ifepifres:VehicleUseRestrictionIndicator='true' or ifepifres:VehicleUseRestrictionIndicator='1'">
									<xsl:text>Присутствуют</xsl:text>
								</xsl:when>
								<xsl:when test="ifepifres:VehicleUseRestrictionIndicator='false' or ifepifres:VehicleUseRestrictionIndicator='0'">
									<xsl:text>Отсутствуют</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="ifepifres:VehicleUseRestrictionIndicator"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleUseRestrictionText">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание возможности использования транспортного средства  на дорогах общего пользования без ограничений или с ограничениями из-за превышения нормативов по габаритам и осевым массам</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:VehicleUseRestrictionText">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleRoutingIndicator">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Возможность использования транспортного средства в качестве маршрутного</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="ifepifres:VehicleRoutingIndicator='true' or ifepifres:VehicleRoutingIndicator='1'">
									<xsl:text>Использование возможно</xsl:text>
								</xsl:when>
								<xsl:when test="ifepifres:VehicleRoutingIndicator='false' or ifepifres:VehicleRoutingIndicator='0'">
									<xsl:text>Использование невозможно</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="ifepifres:VehicleRoutingIndicator"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleMovementPermitIndicator">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Обязательность оформления специального разрешения для передвижения  по территории государств-членов</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="ifepifres:VehicleMovementPermitIndicator='true' or ifepifres:VehicleMovementPermitIndicator='1'">
									<xsl:text>Оформление обязательно</xsl:text>
								</xsl:when>
								<xsl:when test="ifepifres:VehicleMovementPermitIndicator='false' or ifepifres:VehicleMovementPermitIndicator='0'">
									<xsl:text>Оформление необязательно</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="ifepifres:VehicleMovementPermitIndicator"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:PreferentialManufacturingModeText">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Сведения о производстве с применением льготного режима производства транспортного средства </td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:PreferentialManufacturingModeText">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleHybridDesignText">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание конструкции гибридного транспортного средства </td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:VehicleHybridDesignText">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleLabelingDetails">
				<div class="title marg-top">Информация о маркировке транспортного средства</div>
				<div>
					<xsl:apply-templates select="ifepifres:VehicleLabelingDetails">
						
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:VehicleVariantDetailsType -->
	<xsl:template match="ifepifres:VehicleVariantDetails">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="ifepifres:VehicleTypeVariantId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Обозначение модификации транспортного средства , присвоенной организацией-изготовителем</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:VehicleTypeVariantId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:NotVehicleEcoClassCodeIndicator">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отсутствие экологического класса</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="ifepifres:NotVehicleEcoClassCodeIndicator='true' or ifepifres:NotVehicleEcoClassCodeIndicator='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="ifepifres:NotVehicleEcoClassCodeIndicator='false' or ifepifres:NotVehicleEcoClassCodeIndicator='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="ifepifres:NotVehicleEcoClassCodeIndicator"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleEcoClassCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение экологического класса , присвоенное организацией-изготовителем</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:VehicleEcoClassCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleChassisDesignCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение варианта изготовления шасси транспортного средства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:VehicleChassisDesignCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleBodyworkDetails">
				<div class="title marg-top">Информация о кузове (кабине) транспортного средства </div>
				<div>
					<xsl:apply-templates select="ifepifres:VehicleBodyworkDetails">
						
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleRunningGearDetails">
				<div class="title marg-top">Информация о ходовой части транспортного средства </div>
				<div>
					<xsl:apply-templates select="ifepifres:VehicleRunningGearDetails">
						
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="ifepifres:BaseVehicleDetails">
				<div class="title marg-top">Информация о транспортном средстве (шасси транспортного средства) другого изготовителя, использованном при изготовлении в качестве базового</div>
				<div>
					<xsl:apply-templates select="ifepifres:BaseVehicleDetails">
						
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleOverallDimensionDetails">
				<div class="title marg-top">Информация о габаритных размерах транспортного средства</div>
				<div>
					<xsl:apply-templates select="ifepifres:VehicleOverallDimensionDetails">
						
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td>
						<br/>
					</td>
				</tr>
			</table>
			<xsl:if test="ifepifres:NotVehicleTrailerIndicator">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Возможность буксировки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="ifepifres:NotVehicleTrailerIndicator='true' or ifepifres:NotVehicleTrailerIndicator='1'">
									<xsl:text>Буксировка предусмотрена</xsl:text>
								</xsl:when>
								<xsl:when test="ifepifres:NotVehicleTrailerIndicator='false' or ifepifres:NotVehicleTrailerIndicator='0'">
									<xsl:text>Буксировка не предусмотрена</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="ifepifres:NotVehicleTrailerIndicator"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleMaxUnbrakedTrailerWeightMeasure">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Максимальная технически допустимая масса буксируемого прицепа без тормозной системы, установленная производителем транспортного средства, или максимальная технически допустимая буксируемая масса самоходной машины</td>
						<td class="graphMain value" style="width:50%">
							<xsl:apply-templates select="ifepifres:VehicleMaxUnbrakedTrailerWeightMeasure"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleMaxBrakedTrailerWeightMeasure">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Максимальная технически допустимая масса буксируемого прицепа с тормозной системой, установленная производителем </td>
						<td class="graphMain value" style="width:50%">
							<xsl:apply-templates select="ifepifres:VehicleMaxBrakedTrailerWeightMeasure"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleHitchLoadMeasure">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Технически допустимая статическая вертикальная нагрузка в точке сцепки тягово-сцепного устройства самоходной машины и других видов техники</td>
						<td class="graphMain value" style="width:50%">
							<xsl:apply-templates select="ifepifres:VehicleHitchLoadMeasure"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:PermissibleTowableWeightMeasure">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Технически допустимая буксируемая масса самоходной машины, определенная изготовителем</td>
						<td class="graphMain value" style="width:50%">
							<xsl:apply-templates select="ifepifres:PermissibleTowableWeightMeasure"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleFuelKindCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение вида топлива транспортного средства </td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:VehicleFuelKindCode">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleFuelKindName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование вида топлива транспортного средства </td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="ifepifres:VehicleFuelKindName">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:FuelFeedDetails">
				<div class="title marg-top">Информация о системе питания транспортного средства </div>
				<div>
					<xsl:apply-templates select="ifepifres:FuelFeedDetails">
						
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleIgnitionDetails">
				<div class="title marg-top">Информация о системе зажигания транспортного средства </div>
				<div>
					<xsl:apply-templates select="ifepifres:VehicleIgnitionDetails">
						
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="ifepifres:ExhaustDetails">
				<div class="title marg-top">Информация о системе выпуска и нейтрализации отработавших газов транспортного средства </div>
				<div>
					<xsl:apply-templates select="ifepifres:ExhaustDetails">
						
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="ifepifres:PowerStorageDeviceDetails">
				<div class="title marg-top">Информация об устройстве накопления энергии транспортного средства </div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Описание устройства накопления энергии транспортного средства </td>
							<td class="graphMain bordered">Описание места расположения компонента транспортного средства , достаточное для его обнаружения</td>
							<td class="graphMain bordered">Запас хода транспортного средства , приводимого в движение только электроприводом</td>
							<td class="graphMain bordered">Рабочее напряжение устройства накопления энергии транспортного средства </td>
						</tr>
						<xsl:for-each select="ifepifres:PowerStorageDeviceDetails">
							<xsl:apply-templates select=".">
								
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td>
						<br/>
					</td>
				</tr>
			</table>
			<xsl:if test="ifepifres:VehicleVoltageMeasure">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номинальное напряжение электрической системы самоходной машины и других видов техники</td>
						<td class="graphMain value" style="width:50%">
							<xsl:apply-templates select="ifepifres:VehicleVoltageMeasure"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleMaxSpeedMeasure">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Максимально разрешенная скорость самоходной машины и других видов техники</td>
						<td class="graphMain value" style="width:50%">
							<xsl:apply-templates select="ifepifres:VehicleMaxSpeedMeasure"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleBrakingSystemDetails">
				<div class="title marg-top">Информация о тормозной системе транспортного средства </div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Кодовое обозначение вида тормозной системы транспортного средства </td>
							<td class="graphMain bordered">Описание конструкции тормозной системы транспортного средства </td>
						</tr>
						<xsl:for-each select="ifepifres:VehicleBrakingSystemDetails">
							<xsl:apply-templates select=".">
								
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:EngineQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Количество двигателей внутреннего сгорания</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:EngineQuantity"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:EngineDetails">
				<div class="title marg-top">Информация о двигателе внутреннего сгорания , приводном двигателе самоходной машины и других видов техники</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Наименование марки двигателя внутреннего сгорания</td>
							<td class="graphMain bordered">Описание конструктивных особенностей (типа) двигателя внутреннего сгорания, характеризующее принцип его действия</td>
							<td class="graphMain bordered">Кодовое обозначение типа двигателя, присвоенное организацией-изготовителем</td>
							<td class="graphMain bordered">Количество цилиндров двигателя внутреннего сгорания</td>
							<td class="graphMain bordered">Описание расположения цилиндров двигателя внутреннего сгорания</td>
							<td class="graphMain bordered">Рабочий объем цилиндров двигателя внутреннего сгорания</td>
							<td class="graphMain bordered">Кодовое обозначение единицы измерения</td>
							<td class="graphMain bordered">Информация о максимальной мощности двигателя внутреннего сгорания</td>
							<td class="graphMain bordered">Информация о максимальном крутящем моменте двигателя внутреннего сгорания</td>
							<td class="graphMain bordered">Описание расположения двигателя </td>
						</tr>
						<xsl:for-each select="ifepifres:EngineDetails">
							<xsl:apply-templates select=".">
								
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleMassMeasure">
				<div class="title marg-top">Масса , определенная изготовителем</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Кодовое обозначение единицы измерения</td>
							<td class="graphMain bordered">Кодовое обозначение вида массы транспортного средства</td>
							<td class="graphMain bordered">Значение</td>
						</tr>
						<xsl:for-each select="ifepifres:VehicleMassMeasure">
							<xsl:apply-templates select=".">
								
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<xsl:if test="ifepifres:VehicleElectricalMachineDetails">
				<div class="title marg-top">Информация об электродвигателе электромобиля или электромашине в составе трансмиссии гибридного транспортного средства </div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Кодовое обозначение вида электромашины транспортного средства </td>
							<td class="graphMain bordered">Кодовое обозначение электромашины транспортного средства , присвоенное организацией-изготовителем</td>
							<td class="graphMain bordered">Наименование марки электромашины транспортного средства </td>
							<td class="graphMain bordered">Описание типа и характеристики (постоянного или переменного тока, для переменного тока – синхронный или асинхронный, количество фаз) электромашины транспортного средства </td>
							<td class="graphMain bordered">Максимальная полезная мощность системы электротяги при постоянном токе, которую система тяги может обеспечивать в среднем в течение 30-минутного периода</td>
							<td class="graphMain bordered">Рабочее напряжение электромашины транспортного средства </td>
						</tr>
						<xsl:for-each select="ifepifres:VehicleElectricalMachineDetails">
							<xsl:apply-templates select=".">
								
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td>
						<br/>
					</td>
				</tr>
			</table>
			<xsl:if test="ifepifres:ECUModelCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">условное обозначение блока управления двигателем внутреннего сгорания, присвоенное организацией-изготовителем</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="ifepifres:ECUModelCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:NumbersType -->
	<xsl:template match="ifepifres:VehicleVoltageMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:NumbersType -->
	<xsl:template match="ifepifres:VehicleWheelbaseMeasure">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ifepifres:NumbersType -->
	<xsl:template mode="codeList" match="*">
		<xsl:value-of select="ifepifres:Value"/>
		<xsl:if test="ifepifres:CodeListId">
			<xsl:text> (по справ. </xsl:text>
			<xsl:value-of select="ifepifres:CodeListId"/>
			<xsl:text>) </xsl:text>
		</xsl:if>
	</xsl:template>
	<xsl:template match="ifepifres:WidthMeasure">
		<xsl:value-of select="translate(ifepifres:Value, '.', ',')"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="ifepifres:MeasurementUnitCode"/>
	</xsl:template>
	<xsl:template match="*" mode="reg_num">
		<xsl:value-of select="*[local-name() = 'CustomsCode']"/>
		<xsl:text>/</xsl:text>
		<xsl:call-template name="num_date"><xsl:with-param name="dateIn" select="*[local-name() = 'RegistrationDate']"/></xsl:call-template>
		<xsl:text>/</xsl:text>
		<xsl:value-of select="*[local-name() = 'DocNumber']"/>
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
