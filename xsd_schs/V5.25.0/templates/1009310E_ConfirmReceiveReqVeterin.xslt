<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:crreqv="urn:customs.ru:Information:SQDocuments:ConfirmReceiveReqVeterin:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0">
	<!-- Шаблон для типа ConfirmReceiveReqVeterinType -->
	<xsl:template match="crreqv:ConfirmReceiveReqVeterin">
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
										<b>Запрос подтверждения получения Акта о возврате груза, Декларации о возврате груза, Акта о нарушении</b>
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
							<td class="annot graphMain" style="width:50%">Идентификатор цепочки обмена сообщениями</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="crreqv:GUID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="crreqv:ActCargoReturn">
						<div class="title marg-top">Сведения об Акте о возврате груза</div>
						<div>
							<xsl:apply-templates select="crreqv:ActCargoReturn">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="crreqv:DeclarationReturn">
						<div class="title marg-top">Сведения о Декларации о возврате груза</div>
						<div>
							<xsl:apply-templates select="crreqv:DeclarationReturn">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="crreqv:ViolationAct">
						<div class="title marg-top">Сведения об Акте о нарушении</div>
						<div>
							<xsl:apply-templates select="crreqv:ViolationAct">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа crreqv:DocType -->
	<xsl:template match="crreqv:Act">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:DocNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:DocDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа crreqv:ActCargoReturnType -->
	<xsl:template match="crreqv:ActCargoReturn">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="crreqv:Act">
				<div class="title marg-top">Акт о возврате груза </div>
				<div>
					<xsl:apply-templates select="crreqv:Act">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="crreqv:CustomsPerson">
				<div class="title marg-top">Должностное лицо таможенного органа</div>
				<div>
					<xsl:apply-templates select="crreqv:CustomsPerson">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="crreqv:OwnerRepresentative">
				<div class="title marg-top">Сведения о представителе владельца груза</div>
				<div>
					<xsl:apply-templates select="crreqv:OwnerRepresentative">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование товара</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:GoodsName"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Количество грузовых мест</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:PackageQuantity" mode="translate_number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Вес товара, брутто (кг)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:GrossWeightQuantity" mode="translate_number"/>
					</td>
				</tr>
			</table>
			<xsl:if test="crreqv:NetWeightQuantity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Вес товара, нетто (кг)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="crreqv:NetWeightQuantity" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код страны отправления</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:CountryDispatchCode"/>
					</td>
				</tr>
			</table>
			<xsl:if test="crreqv:Consignee">
				<div class="title marg-top">Сведения о получателе</div>
				<div>
					<xsl:apply-templates select="crreqv:Consignee">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="crreqv:TransportInfo">
				<div class="title marg-top">Сведения о транспортном средстве</div>
				<div>
					<xsl:apply-templates select="crreqv:TransportInfo">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="crreqv:VetCertificate">
				<div class="title marg-top">Сведени я сопроводительном документа (ветеринарном сертификате)</div>
				<div>
					<xsl:apply-templates select="crreqv:VetCertificate">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="crreqv:VetPermit">
				<div class="title marg-top">Сведения о ветеринарном разрешении</div>
				<div>
					<xsl:apply-templates select="crreqv:VetPermit">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование отправителя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:ConsignorName"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Список причин возврата</td>
					<td class="graphMain value" style="width:50%">
						<xsl:for-each select="crreqv:ReturnReason">
							<xsl:value-of select="."/>
							<xsl:if test="position()!=last()">
								<xsl:text>, </xsl:text>
							</xsl:if>
						</xsl:for-each>
					</td>
				</tr>
			</table>
			<xsl:if test="crreqv:CustomsRepresentative">
				<div class="title marg-top">Представитель подразделения таможенного органа</div>
				<div>
					<xsl:apply-templates select="crreqv:CustomsRepresentative">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<div class="title marg-top">Присутствующие должностные лица</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Фамилия </td>
						<td class="graphMain bordered">Имя </td>
						<td class="graphMain bordered">Отчество</td>
						<td class="graphMain bordered">Должность</td>
					</tr>
					<xsl:for-each select="crreqv:OfficialsPresent">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа crreqv:AutoTransportType -->
	<xsl:template match="crreqv:AutoTransport">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер транспортного средства</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:TransportIdentifier"/>
					</td>
				</tr>
			</table>
			<xsl:if test="crreqv:TrailerID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор прицепа</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="crreqv:TrailerID">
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
	<!-- Шаблон для типа crreqv:CargoOwnerRepresentativeType -->
	<xsl:template match="crreqv:CargoOwnerRepresentative">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Фамилия </td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:PersonSurname"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Имя </td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:PersonName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="crreqv:PersonMiddleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="crreqv:PersonMiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="crreqv:PersonPost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Должность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="crreqv:PersonPost"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="crreqv:AttorneyNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер доверенности</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="crreqv:AttorneyNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="crreqv:AttorneyDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата доверенности</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="crreqv:AttorneyDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа crreqv:OrganizationType -->
	<xsl:template match="crreqv:Consignee">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование организации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:OrganizationName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="crreqv:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="crreqv:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Адрес </td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:Address"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа crreqv:OrganizationType -->
	<xsl:template match="crreqv:Consignor">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование организации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:OrganizationName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="crreqv:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="crreqv:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Адрес </td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:Address"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа crreqv:CustomsPersonType -->
	<xsl:template match="crreqv:CustomsPerson">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Фамилия </td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:PersonSurname"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Имя </td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:PersonName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="crreqv:PersonMiddleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="crreqv:PersonMiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Должность</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:PersonPost"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:PersonBaseType -->
	<xsl:template match="crreqv:CustomsRepresentative">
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
		</div>
	</xsl:template>
	<!-- Шаблон для типа crreqv:DeclarationReturnType -->
	<xsl:template match="crreqv:DeclarationReturn">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование товара</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:GoodsName"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код страны происхождения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:OriginCountryCode"/>
					</td>
				</tr>
			</table>
			<xsl:if test="crreqv:TransportInfo">
				<div class="title marg-top">Сведения о транспортном средстве</div>
				<div>
					<xsl:apply-templates select="crreqv:TransportInfo">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер пломбы прибытия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:ArrivalSealNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Количество грузовых мест</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:PackageQuantity" mode="translate_number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Вес товара, брутто (кг)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:GrossWeightQuantity" mode="translate_number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Маркировка</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:Marking"/>
					</td>
				</tr>
			</table>
			<xsl:if test="crreqv:VetCertificate">
				<div class="title marg-top">Сведения о ветеринарном сертификате</div>
				<div>
					<xsl:apply-templates select="crreqv:VetCertificate">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код страны отправления</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:CountryDispatchCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Соответствие груза представленным документам</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="crreqv:ConformityCargoSign='true' or crreqv:ConformityCargoSign='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="crreqv:ConformityCargoSign='false' or crreqv:ConformityCargoSign='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="crreqv:ConformityCargoSign"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Соответствие ТС и режима транспортировки</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="crreqv:TransportationSign='true' or crreqv:TransportationSign='1'">
								<xsl:text>ДА</xsl:text>
							</xsl:when>
							<xsl:when test="crreqv:TransportationSign='false' or crreqv:TransportationSign='0'">
								<xsl:text>НЕТ</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="crreqv:TransportationSign"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код страны назначения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:CountryDestinationCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Список причин возврата</td>
					<td class="graphMain value" style="width:50%">
						<xsl:for-each select="crreqv:ReturnReason">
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
					<td class="annot graphMain" style="width:50%">Номер пломбы убытия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:DepartureSealNumber"/>
					</td>
				</tr>
			</table>
			<xsl:if test="crreqv:CustomsPerson">
				<div class="title marg-top">Должностное лицо таможенного органа</div>
				<div>
					<xsl:apply-templates select="crreqv:CustomsPerson">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код таможенного органа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:CustomsCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата составления декларации</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:DeclarationDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа crreqv:CustomsPersonType -->
	<xsl:template match="crreqv:OfficialsPresent">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="*[local-name() = 'PersonSurname']"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="*[local-name() = 'PersonName']"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="*[local-name() = 'PersonMiddleName']"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="*[local-name() = 'PersonPost']"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон с дублирующимся match закомментирован -->
	<!--
<xsl:template match="crreqv:OfficialsPresent">
<xsl:param name="wdth" select="0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><xsl:variable name="w" select="$wdth - 5" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"><tr><td class="graphMain bordered"><xsl:apply-templates select="cat_ru:PersonSurname" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td><td class="graphMain bordered"><xsl:apply-templates select="cat_ru:PersonName" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td><td class="graphMain bordered"><xsl:apply-templates select="cat_ru:PersonMiddleName" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td><td class="graphMain bordered"><xsl:apply-templates select="cat_ru:PersonPost" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /></td></tr></div></xsl:template>
-->
	<!-- Шаблон для типа crreqv:PersonType -->
	<xsl:template match="crreqv:OwnerRepresentative">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Фамилия </td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:PersonSurname"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Имя </td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:PersonName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="crreqv:PersonMiddleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="crreqv:PersonMiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="crreqv:PersonPost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Должность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="crreqv:PersonPost"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа crreqv:RWTransportType -->
	<xsl:template match="crreqv:RWTransport">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="crreqv:TrainNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер поезда</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="crreqv:TrainNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер вагона</td>
					<td class="graphMain value" style="width:50%">
						<xsl:for-each select="crreqv:CarriageNumber">
							<xsl:value-of select="."/>
							<xsl:if test="position()!=last()">
								<xsl:text>, </xsl:text>
							</xsl:if>
						</xsl:for-each>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа crreqv:DocType -->
	<xsl:template match="crreqv:TransportDoc">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:DocNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:DocDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа crreqv:TransportInfoType -->
	<xsl:template match="crreqv:TransportInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код вида транспортного средства </td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:TransportModeCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование судна / номер авиарейса</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:TransportIdentifier"/>
					</td>
				</tr>
			</table>
			<xsl:if test="crreqv:RWTransport">
				<div class="title marg-top">Сведения о железнодорожном транспортном стредстве</div>
				<div>
					<xsl:apply-templates select="crreqv:RWTransport">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="crreqv:AutoTransport">
				<div class="title marg-top">Сведения об автомобильном транспортном средстве</div>
				<div>
					<xsl:apply-templates select="crreqv:AutoTransport">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа crreqv:VetPermitDocType -->
	<xsl:template match="crreqv:VetCertificate">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:DocNumber"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата документа</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:DocDate" mode="russian_date"/>
					</td>
				</tr>
			</table>
			<xsl:if test="crreqv:IssueCountryCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Буквенный код страны, выдавшей сертификат</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="crreqv:IssueCountryCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон с дублирующимся match закомментирован -->
	<!--
<xsl:template match="crreqv:VetCertificate">
<xsl:param name="wdth" select="0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><xsl:variable name="w" select="$wdth - 5" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" /><div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"><xsl:if test="crreqv:DocNumber" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Номер документа</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="crreqv:DocNumber" /></td></tr></table></xsl:if><xsl:if test="crreqv:DocDate" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><table><tr><td class="annot graphMain" style="width:50%">Дата документа</td><td class="value graphMain" style="width:50%"><xsl:apply-templates select="crreqv:DocDate" mode="russian_date" /></td></tr></table></xsl:if></div></xsl:template>
-->
	<!-- Шаблон для типа crreqv:PermitDocType -->
	<xsl:template match="crreqv:VetPermit">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="crreqv:DocNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="crreqv:DocNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="crreqv:DocDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="crreqv:DocDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа crreqv:ViolationActType -->
	<xsl:template match="crreqv:ViolationAct">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="crreqv:Act">
				<div class="title marg-top">Акт о нарушении</div>
				<div>
					<xsl:apply-templates select="crreqv:Act">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="crreqv:CustomsPerson">
				<div class="title marg-top">Должностное лицо таможенного органа</div>
				<div>
					<xsl:apply-templates select="crreqv:CustomsPerson">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="crreqv:CargoOwnerRepresentative">
				<div class="title marg-top">Сведения о представителе владельца груза</div>
				<div>
					<xsl:apply-templates select="crreqv:CargoOwnerRepresentative">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата и время прибытия товара</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:GoodsArrivalDate"/>
					</td>
				</tr>
			</table>
			<xsl:if test="crreqv:TransportDoc">
				<div class="title marg-top">Сведения о товарно-транспортном документе</div>
				<div>
					<xsl:apply-templates select="crreqv:TransportDoc">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование товара</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:GoodsName"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Количество грузовых мест</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:PackageQuantity" mode="translate_number"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Вес товара, брутто (кг)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:GrossWeightQuantity" mode="translate_number"/>
					</td>
				</tr>
			</table>
			<xsl:if test="crreqv:VetCertificate">
				<div class="title marg-top">Сведения о ветеринарном сопроводительном документе</div>
				<div>
					<xsl:apply-templates select="crreqv:VetCertificate">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код страны отправления</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:CountryDispatchCode"/>
					</td>
				</tr>
			</table>
			<xsl:if test="crreqv:Consignee">
				<div class="title marg-top">Сведения о получателе</div>
				<div>
					<xsl:apply-templates select="crreqv:Consignee">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="crreqv:Consignor">
				<div class="title marg-top">Сведения об отправителе</div>
				<div>
					<xsl:apply-templates select="crreqv:Consignor">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Список нарушений</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="crreqv:ViolationsList"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Решение инспектора)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="crreqv:InspectorDecision = 1">Недостаточно сведений</xsl:when>
							<xsl:when test="crreqv:InspectorDecision = 2">Предъявить ветнадзору / подлежит ветнадзору (результат документарного контроля)</xsl:when>
							<xsl:when test="crreqv:InspectorDecision = 3">Провести досмотр таможенным органом в пункте пропуска (результат документарного контроля)</xsl:when>
							<xsl:when test="crreqv:InspectorDecision = 4">Ввоз разрешен (окончательное решение)</xsl:when>
							<xsl:when test="crreqv:InspectorDecision = 5">Ввоз запрещен (окончательное решение)</xsl:when>
							<xsl:when test="crreqv:InspectorDecision = 6">Ввоз разрешен. Подлежит досмотру в месте назаначения (доставки) (окончательное решение)</xsl:when>
							<xsl:when test="crreqv:InspectorDecision = 7">Ввоз разрешен. Подлежит досмотру в специально оборудованных и оснащенных местах (окончательное решение)</xsl:when>
							<xsl:when test="crreqv:InspectorDecision = 8">Ввоз разрешен. Предъявить ветнадзору (окончательное решение)</xsl:when>
							<xsl:when test="crreqv:InspectorDecision = 9">Ввоз разрешен/Выпуск разрешен (Решение после контроля в СВХ)</xsl:when>
							<xsl:when test="crreqv:InspectorDecision = 10">Выпуск разрешен (Решение после контроля в СВХ)</xsl:when>
							<xsl:otherwise><xsl:apply-templates select="crreqv:InspectorDecision"/></xsl:otherwise>
						</xsl:choose>
						
					</td>
				</tr>
			</table>
			<div class="title marg-top">Присутствующие должностные лица</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Фамилия</td>
						<td class="graphMain bordered">Имя</td>
						<td class="graphMain bordered">Отчество</td>
						<td class="graphMain bordered">Должность</td>
					</tr>
					<xsl:for-each select="crreqv:OfficialsPresent">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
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
	<xsl:template match="//*[local-name()='ConfirmReceiveReqVeterin']//*" priority="-1">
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
