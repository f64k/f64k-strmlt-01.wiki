<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:res_so="urn:customs.ru:Information:SQDocuments:ShipOwnerResponse:5.24.0">
	<!-- Шаблон для типа ShipOwnerResponseType -->
	<xsl:template match="res_so:ShipOwnerResponse">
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
										<b>Росморречфлот. Ответ на запрос сведений о регистрации судов и прав на них</b>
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
					<xsl:if test="res_so:Res">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Количество найденных юридических лиц</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="res_so:Res"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="res_so:Owners">
						<div class="title marg-top">Сведения о юридических лицах</div>
						<div>
							<xsl:apply-templates select="res_so:Owners">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа res_so:OwnerType -->
	<xsl:template match="res_so:Owner">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор записи</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="res_so:OId"/>
					</td>
				</tr>
			</table>
			<xsl:if test="res_so:IMO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИМО</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:IMO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:CompanyNameFull">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Полное наименование юридического лица</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:CompanyNameFull"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:CompanyNameFull">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Сокращенное наименование юридического лица</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:CompanyNameShort"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:Address">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Адрес юридического лица</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:Address"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:Country">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Страна нахождения юридического лица</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:Country"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:CountryReg">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Страна регистрации юридического лица</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:CountryReg"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:Phone">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Телефон</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:Phone"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:Fax">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Факс</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:Fax"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:Email">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Электронный почтовый ящик</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:Email"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:OGRN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ОГРН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:OGRN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:OwnerShips">
				<xsl:apply-templates select="res_so:OwnerShips">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа res_so:OwnerEncumbranceType -->
	<xsl:template match="res_so:OwnerEncumbrance">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="res_so:SONumberReg"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="res_so:OENumRight"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="res_so:OERightTxt"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="res_so:OEDateEndRight" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="res_so:OERightTxtExc"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="res_so:OEDateEntry" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="res_so:OEDateExpire" mode="russian_date"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа res_so:OwnerEncumbrancesType -->
	<xsl:template match="res_so:OwnerEncumbrances">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top">Сведения о вещных правах и обременениях, указанных в регистрации
                    </div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Номер регистрации в системе</td>
						<td class="graphMain bordered">Номер обременения</td>
						<td class="graphMain bordered">Текст обременения</td>
						<td class="graphMain bordered">Дата окончания обременения</td>
						<td class="graphMain bordered">Текст исключения обременения</td>
						<td class="graphMain bordered">Дата внесения записи об обременении</td>
						<td class="graphMain bordered">Дата аннулирования записи об обременении</td>
					</tr>
					<xsl:for-each select="res_so:OwnerEncumbrance">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа res_so:OwnerRegistrationType -->
	<xsl:template match="res_so:OwnerRegistration">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор записи о судне в системе</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="res_so:OSShipID"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер регистрации в системе</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="res_so:ORNumberReg"/>
					</td>
				</tr>
			</table>
			<xsl:if test="res_so:ORNumRegInternal">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер регистрации, присвоенный в порту</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:ORNumRegInternal"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:ORDateReg">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата регистрации в порту</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:ORDateReg" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:ORArchive">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Архивная регистрация или нет</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:ORArchive"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:ORDateEndReg">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата исключения регистрации (заполняется когда регистрация архивная)
                    </td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:ORDateEndReg" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:ORReestrSection">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Раздел реестра (торговые суда/рыболовные суда)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:ORReestrSection"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:ORReestrName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Название реестра</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:ORReestrName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:ORPortReg">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Порт регистрации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:ORPortReg"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:ORPortRegOld">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Предыдущий порт регистрации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:ORPortRegOld"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:ORDateEndRegOld">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата окончания предыдущей регистрации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:ORDateEndRegOld" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:ORConsuleCountry">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Страна, в которой находится консульство РФ, регистрирующее судно
                    </td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:ORConsuleCountry"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:ORConsuleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Название консульства РФ, регистрирующего судно</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:ORConsuleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:ORDateEndFlag">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата окончания срока, на который судну предоставлено право плавания под флагом РФ
                        (указывается в бербоут-чартерных реестрах)
                    </td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:ORDateEndFlag" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:ORShipNameRus">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Название судна на русском языке</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:ORShipNameRus"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:ORShipNameEng">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Название судна клером</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:ORShipNameEng"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:ORShipNameRusOld">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Все предыдущие названия судна на русском языке</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:ORShipNameRusOld"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:ORShipNameEngOld">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Все предыдущие названия судна клером</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:ORShipNameEngOld"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:ORShipImoNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИМО номер судна</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:ORShipImoNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:ORNumberRRR">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Регистровый номер судна (речные)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:ORNumberRRR"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:ORNumberIdentity">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификационный номер судна (речные)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:ORNumberIdentity"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:ORYearOfBuild">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Год постройки судна</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:ORYearOfBuild"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:ORShipTypeNameRus">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Тип судна</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:ORShipTypeNameRus"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:ORFlag">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Флаг предыдущей регистрации судна</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="res_so:ORFlag"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="res_so:ShipOwners">
				<div class="title marg-top">Сведения о собственниках и владельцах в регистрации</div>
				<div>
					<xsl:apply-templates select="res_so:ShipOwners">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="res_so:OwnerEncumbrances">
				<div class="title marg-top">Сведения о вещных правах и обременениях, указанных в регистрации
                    </div>
				<div>
					<xsl:apply-templates select="res_so:OwnerEncumbrances">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа res_so:OwnerRegistrationsType -->
	<xsl:template match="res_so:OwnerRegistrations">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="res_so:OwnerRegistration">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа res_so:OwnerShipType -->
	<xsl:template match="res_so:OwnerShip">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор записи о юридическом лице в системе</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="res_so:OId"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ИИдентификатор записи о судне в системе</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="res_so:OSShipID"/>
					</td>
				</tr>
			</table>		
			<xsl:if test="res_so:OwnerRegistrations">
				<xsl:apply-templates select="res_so:OwnerRegistrations">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</xsl:if>

		</div>
	</xsl:template>
	<!-- Шаблон для типа res_so:OwnerShipsType -->
	<xsl:template match="res_so:OwnerShips">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="res_so:OwnerShip">
				<div class="title marg-top">Информация о судах, принадлежащих юридическому лицу</div>
				<xsl:for-each select="res_so:OwnerShip">
					<xsl:apply-templates select=".">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</xsl:for-each>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа res_so:OwnersType -->
	<xsl:template match="res_so:Owners">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="res_so:Owner">
				<div class="title marg-top">Сведения о юридическом лице</div>
				<xsl:for-each select="res_so:Owner">
					<xsl:apply-templates select=".">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</xsl:for-each>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа res_so:ShipOwnerType -->
	<xsl:template match="res_so:ShipOwner">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="res_so:ORNumberReg"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="res_so:SOTypeRight"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="res_so:SOIMO"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="res_so:SOCompanyNameFull">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="res_so:SOCompanyNameShort"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="res_so:SOAddress"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="res_so:SOCountry"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="res_so:SOCountryReg"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="res_so:SOPhone"/>
					<br/>
					<xsl:apply-templates select="res_so:SOFax"/>
					<br/>
					<xsl:apply-templates select="res_so:SOEmail"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="res_so:SOINN"/>
					<br/>
					<xsl:apply-templates select="res_so:SOOGRN"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа res_so:ShipOwnersType -->
	<xsl:template match="res_so:ShipOwners">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<div class="title marg-top">Сведения о собственнике или владельце в регистрации</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">№</td>
						<td class="graphMain bordered">Тип</td>
						<td class="graphMain bordered">ИМО</td>
						<td class="graphMain bordered">Полное название</td>
						<td class="graphMain bordered">Сокращенное название</td>
						<td class="graphMain bordered">Адрес</td>
						<td class="graphMain bordered">Страна нахождения</td>
						<td class="graphMain bordered">Страна регистрации</td>
						<td class="graphMain bordered">Телефон, Факс, Электронный ящик</td>
						<td class="graphMain bordered">ИНН, ОГРН</td>
					</tr>
					<xsl:for-each select="res_so:ShipOwner">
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
	<xsl:template match="//*[local-name()='ShipOwnerResponse']//*" priority="-1">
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
