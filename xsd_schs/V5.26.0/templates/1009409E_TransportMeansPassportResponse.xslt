<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:tmp_res="urn:customs.ru:Information:SQDocuments:TransportMeansPassportResponse:5.24.0">
	<!-- Шаблон для типа TransportMeansPassportResponseType -->
	<xsl:template match="tmp_res:TransportMeansPassportResponse">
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
										<b>Универсальные сведения о транспортном средстве</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					
					<xsl:if test="tmp_res:VehicleBox">
						<div class="title marg-top">Сведения о транспортном средстве</div>
								<xsl:for-each select="tmp_res:VehicleBox">
									<xsl:apply-templates select=".">
										<xsl:with-param name="wdth" select="$w"/>
									</xsl:apply-templates>
								</xsl:for-each>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа tmp_res:OwnerAddress -->
	<xsl:template match="tmp_res:Address">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tmp_res:GUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">GUID Адреса</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:GUID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:HouseID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">House ID</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:HouseID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:RegionID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код субъекта РФ или код иностранного государства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:RegionID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:RegionName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование субъекта РФ или код иностранного государства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:RegionName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:District">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование района</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:District"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:MunDistrict">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Муниципальный район/городской округ, поселение</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:MunDistrict"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Settlement">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование населенного пункта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Settlement"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Street">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование улицы</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Street"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Building">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Корпус</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Building"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:StructureId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код адресного объекта для описания структуры объекта (строение, литер и сооружение)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:StructureId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:StructureName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование адресного объекта для описания структуры объекта (строение, литер и сооружение)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:StructureName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Structure">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Значение адресного объекта для описания структуры объекта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Structure"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:EstateID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код адресного объекта для строений (дом, домовладение, гараж, здание и др.)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:EstateID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:EstateName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование адресного объекта для строений (дом, домовладение, гараж, здание и др.)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:EstateName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Estate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Значение адресного объекта для строений</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Estate"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:FlatID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код адресного объекта для помещений (комната, квартира, офис и др...)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:FlatID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:FlatName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование адресного объекта для помещений (комната, квартира, офис и др...)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:FlatName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Flat">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Значение адресного объекта для помещений</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Flat"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:PostalCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Почтовый индекс</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:PostalCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:MobilePhone">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Мобильный телефон</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:MobilePhone"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Phone">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Домашний телефон</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Phone"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Email">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Адрес электронной почты</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Email"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tmp_res:Approval -->
	<xsl:template match="tmp_res:Approval">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tmp_res:ApprovalNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Серия и номер одобрения типа ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:ApprovalNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:ApprovalDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата выдачи одобрения типа ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:ApprovalDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:ApprovalType">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кем выдано одобрение типа</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="tmp_res:ApprovalType">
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
	<!-- Шаблон для типа tmp_res:CustomsDoc -->
	<xsl:template match="tmp_res:CustomsDoc">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tmp_res:DocName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ТД, ТПО</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:DocName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:DocDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата выдачи</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:DocDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:DocDepartment">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кем выдано</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:DocDepartment"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:DocRestriction">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Таможенные ограничения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:DocRestriction"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:CountryRemovalID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код страна вывоза</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:CountryRemovalID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:CountryRemovalName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование страны вывоза</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:CountryRemovalName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tmp_res:HoldRestriction -->
	<xsl:template match="tmp_res:HoldRestriction">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tmp_res:EndDateRegistration">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Срок окончания регистрации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:EndDateRegistration" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:DocName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Документ для регистрации на ограниченный срок</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:DocName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:DocNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Серия и номер документа для рег. на ограниченный срок</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:DocNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:DocDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата выдачи документа для рег. на ограниченный срок</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:DocDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:DocDepartment">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кем выдан документ для рег. на ограниченный срок</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:DocDepartment"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tmp_res:Holder -->
	<xsl:template match="tmp_res:Holder">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tmp_res:HolderType">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код владельца (1 - юридическое лицо, 2-  физическое лицо)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="tmp_res:HolderType='1'">
									<xsl:text>юридическое лицо</xsl:text>
								</xsl:when>
								<xsl:when test="tmp_res:HolderType='2'">
									<xsl:text>физическое лицо</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="tmp_res:HolderType"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:HolderPerson">
				<div class="title marg-top">Информация о владельце (ФЛ)</div>
				<div>
					<xsl:apply-templates select="tmp_res:HolderPerson">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tmp_res:HolderAddress">
				<div class="title marg-top">Адрес владельца</div>
				<div>
					<xsl:apply-templates select="tmp_res:HolderAddress">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tmp_res:HolderOrg">
				<div class="title marg-top">Информация о владельце (ЮЛ). Обособленные подразделения</div>
				<div>
					<xsl:apply-templates select="tmp_res:HolderOrg">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tmp_res:HolderMain">
				<div class="title marg-top">Информация о владельце (ЮЛ). Головная организация</div>
				<div>
					<xsl:apply-templates select="tmp_res:HolderMain">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tmp_res:HolderAddress -->
	<xsl:template match="tmp_res:HolderAddress">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tmp_res:GUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">GUID Адреса</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:GUID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:HouseID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">House ID</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:HouseID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:RegionID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код субъекта РФ или код иностранного государства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:RegionID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:RegionName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование субъекта РФ или наименование иностранного государства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:RegionName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:District">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование района</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:District"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:MunDistrict">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Муниципальный район/городской округ, поселение</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:MunDistrict"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Settlement">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование населенного пункта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Settlement"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Street">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование улицы</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Street"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Building">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Корпус</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Building"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:StructureId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код адресного объекта для описания структуры объекта (строение, литер и сооружение)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:StructureId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:StructureName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование адресного объекта для описания структуры объекта (строение, литер и сооружение)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:StructureName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Structure">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Значение адресного объекта для описания структуры объекта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Structure"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:EstateID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код адресного объекта для строений (дом, домовладение, гараж, здание и др.)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:EstateID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:EstateName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование адресного объекта для строений (дом, домовладение, гараж, здание и др.)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:EstateName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Estate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Значение адресного объекта для строений</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Estate"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:FlatID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код адресного объекта для помещений (комната, квартира, офис и др.)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:FlatID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:FlatName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование адресного объекта для помещений (комната, квартира, офис и др.)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:FlatName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Flat">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Значение адресного объекта для помещений</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Flat"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:PostalCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Почтовый индекс</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:PostalCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:MobilePhone">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Мобильный телефон</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:MobilePhone"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Phone">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Домашний телефон</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Phone"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Email">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Адрес электронной почты</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Email"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tmp_res:HolderMain -->
	<xsl:template match="tmp_res:HolderMain">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tmp_res:MainType">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Тип  лица (головная организация владельца)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:MainType"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OPFID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код ОПФ организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OPFID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OPFName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование ОПФ организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OPFName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Name"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OKPO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ОКПО</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OKPO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:INNDepartment">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Выдан ИНН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:INNDepartment"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:KPP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">КПП</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:KPP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OGRN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ОГРН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OGRN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:HolderAddress">
				<div class="title marg-top">Адрес</div>
				<div>
					<xsl:apply-templates select="tmp_res:HolderAddress">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tmp_res:HolderOrg -->
	<xsl:template match="tmp_res:HolderOrg">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tmp_res:OPFID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код ОПФ организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OPFID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OPFName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование ОПФ организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OPFName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Name"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:NameENG">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Латинское наименование организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:NameENG"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:DateCreate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата регистрации ЮЛ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:DateCreate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Branch">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак того, что организация является Филиалом</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Branch"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Doc">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Серия и номер документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Doc"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:DocDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата внесения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:DocDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OKPO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ОКПО</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OKPO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:INNDepartment">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Выдан ИНН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:INNDepartment"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:KPP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">КПП</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:KPP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OGRN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ОГРН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OGRN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tmp_res:HolderPerson -->
	<xsl:template match="tmp_res:HolderPerson">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tmp_res:DocCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код документа, удостоверяющего личность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:DocCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:DocNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Серия, номер документа, удостоверяющего личность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:DocNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:DocDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата выдачи документа, удостоверяющего личность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:DocDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:DocDepartment">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код подразделения, выдавшего ДУЛ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:DocDepartment"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:DocIssuer">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кем выдан документ, удостоверяющий личность владельца</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:DocIssuer"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:LastName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Фамилия</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:LastName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:FirstName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Имя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:FirstName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:MiddleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:MiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:BirthDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата рождения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:BirthDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:BirthRegionID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код субъекта РФ или наименование (код) иностранного государства - места рождения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:BirthRegionID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Sex">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Пол (1 – мужской, 2 – женский)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Sex" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:BirthPlace">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Место рождения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:BirthPlace"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:INNDepartment">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кем выдан ИНН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:INNDepartment"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:NationalityID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Гражданство</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:NationalityID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:SNILS">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">СНИЛС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:SNILS"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OGRNIP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ОГРНИП</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OGRNIP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OGRNIPDepartment">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кем выдан ОГРНИП</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OGRNIPDepartment"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tmp_res:Owner -->
	<xsl:template match="tmp_res:Owner">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tmp_res:OwnerType">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код собственника (1 - юридическое лицо, 2- физическое лицо)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="tmp_res:OwnerType='1'">
									<xsl:text>юридическое лицо</xsl:text>
								</xsl:when>
								<xsl:when test="tmp_res:OwnerType='2'">
									<xsl:text>физическое лицо</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="tmp_res:OwnerType"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OwnerPerson">
				<div class="title marg-top">Информация о собственнике (ФЛ)</div>
				<div>
					<xsl:apply-templates select="tmp_res:OwnerPerson">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tmp_res:OwnerAddress">
				<div class="title marg-top">Адрес собственника</div>
				<div>
					<xsl:apply-templates select="tmp_res:OwnerAddress">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tmp_res:OwnerOrg">
				<div class="title marg-top">Информация о собственнике (ЮЛ). Обособленные подразделения</div>
				<div>
					<xsl:apply-templates select="tmp_res:OwnerOrg">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="tmp_res:OwnerMain">
				<div class="title marg-top">Информация о собственнике (ЮЛ). Головная организация</div>
				<div>
					<xsl:apply-templates select="tmp_res:OwnerMain">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tmp_res:OwnerAddress -->
	<xsl:template match="tmp_res:OwnerAddress">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tmp_res:GUID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">GUID Адреса</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:GUID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:HouseID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">House ID</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:HouseID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:RegionID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код субъекта РФ или код иностранного государства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:RegionID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:RegionName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование субъекта РФ или код иностранного государства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:RegionName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:District">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование района</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:District"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:MunDistrict">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Муниципальный район/городской округ, поселение</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:MunDistrict"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Settlement">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование населенного пункта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Settlement"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Street">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование улицы</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Street"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Building">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Корпус</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Building"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:StructureId">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код адресного объекта для описания структуры объекта (строение, литер и сооружение)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:StructureId"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:StructureName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование адресного объекта для описания структуры объекта (строение, литер и сооружение)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:StructureName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Structure">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Значение адресного объекта для описания структуры объекта</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Structure"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:EstateID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код адресного объекта для строений (дом, домовладение, гараж, здание и др.)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:EstateID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:EstateName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование адресного объекта для строений (дом, домовладение, гараж, здание и др.)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:EstateName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Estate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Значение адресного объекта для строений</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Estate"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:FlatID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код адресного объекта для помещений (комната, квартира, офис и др...)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:FlatID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:FlatName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование адресного объекта для помещений (комната, квартира, офис и др...)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:FlatName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Flat">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Значение адресного объекта для помещений</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Flat"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:PostalCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Почтовый индекс</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:PostalCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:MobilePhone">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Мобильный телефон</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:MobilePhone"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Phone">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Домашний телефон</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Phone"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Email">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Адрес электронной почты</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Email"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tmp_res:OwnerMain -->
	<xsl:template match="tmp_res:OwnerMain">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tmp_res:OPFID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код ОПФ организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OPFID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OPFName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование ОПФ организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OPFName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Name"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:NameENG">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Латинское наименование организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:NameENG"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:DateCreate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата регистрации ЮЛ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:DateCreate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Branch">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак того, что организация является Филиалом</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Branch"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Doc">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Серия и номер документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Doc"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:DocDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата внесения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:DocDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OKPO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ОКПО</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OKPO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:INNDepartment">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кем выдан ИНН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:INNDepartment"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:KPP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">КПП</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:KPP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OGRN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ОГРН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OGRN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Address">
				<div class="title marg-top">Адрес</div>
				<div>
					<xsl:apply-templates select="tmp_res:Address">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tmp_res:OwnerOrg -->
	<xsl:template match="tmp_res:OwnerOrg">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tmp_res:OPFID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код ОПФ организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OPFID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OPFName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование ОПФ организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OPFName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Name"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:NameENG">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Латинское наименование организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:NameENG"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:DateCreate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата регистрации ЮЛ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:DateCreate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Branch">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак того, что организация является Филиалом</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Branch"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Doc">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Серия и номер документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Doc"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:DocDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата внесения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:DocDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OKPO">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ОКПО</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OKPO"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:INNDepartment">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кем выдан ИНН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:INNDepartment"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:KPP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">КПП</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:KPP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OGRN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ОГРН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OGRN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tmp_res:OwnerPerson -->
	<xsl:template match="tmp_res:OwnerPerson">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tmp_res:DocCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код документа, удостоверяющего личность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:DocCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:DocNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Серия, номер документа, удостоверяющего личность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:DocNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:DocDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата выдачи документа, удостоверяющего личность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:DocDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:DocDepartment">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код подразделения, выдавшего ДУЛ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:DocDepartment"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:DocIssuer">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кем выдан документ, удостоверяющий личность владельца</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:DocIssuer"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:LastName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Фамилия</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:LastName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:FirstName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Имя</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:FirstName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:MiddleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:MiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:BirthDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата рождения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:BirthDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:BirthRegionID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код субъекта РФ или наименование (код) иностранного государства - места рождения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:BirthRegionID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Sex">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Пол (1 – мужской, 2 – женский)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Sex" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:BirthPlace">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Место рождения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:BirthPlace"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:INNDepartment">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кем выдан ИНН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:INNDepartment"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:NationalityID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код страны гражданства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:NationalityID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:NationalityName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование страны гражданства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:NationalityName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:SNILS">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">СНИЛС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:SNILS"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:IP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак того, что ФЛ является ИП</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:IP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OGRNIP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ОГРНИП</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OGRNIP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OGRNIPDepartment">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кем выдан ОГРНИП</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OGRNIPDepartment"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tmp_res:PTS -->
	<xsl:template match="tmp_res:PTS">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tmp_res:PTSType">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код типа паспорта ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:PTSType"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:PTSTypeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование типа паспорта ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:PTSTypeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:PTSNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Серия, номер паспорта ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:PTSNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:PTSIssueDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата выдачи паспорта ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:PTSIssueDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:PTSIssuer">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кем выдан паспорт ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:PTSIssuer"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:PTSComments">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Особые отметки в паспорте ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:PTSComments"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tmp_res:ReestrRecord -->
	<xsl:template match="tmp_res:ReestrRecord">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tmp_res:ReestrStatus">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Статус записи</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:ReestrStatus"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:ReestrBeginDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата начала действия записи</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:ReestrBeginDate"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:ReestrEndDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата окончания действия записи</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:ReestrEndDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:ReestrID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ID записи в ГРТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:ReestrID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:ReestrIsCurrent">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак последей записи ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="tmp_res:ReestrIsCurrent='true' or tmp_res:ReestrIsCurrent='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="tmp_res:ReestrIsCurrent='false' or tmp_res:ReestrIsCurrent='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="tmp_res:ReestrIsCurrent"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:ReestrPrevRecord">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ID предыдущей записи в ГРТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:ReestrPrevRecord"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tmp_res:RegDoc -->
	<xsl:template match="tmp_res:RegDoc">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tmp_res:RegDocTypeID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код типа регистрационного документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:RegDocTypeID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:RegDocTypeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование типа регистрационного документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:RegDocTypeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:RegDocNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Серия, номер регистрационного документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:RegDocNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:RegDocIssueDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата выдачи регистрационного документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:RegDocIssueDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:RegDocIssuer">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кем выдан регистрационный документ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:RegDocIssuer"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:RegDocComments">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Особые отметки в регистрационном документе</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:RegDocComments"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tmp_res:RegOperation -->
	<xsl:template match="tmp_res:RegOperation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tmp_res:OperationCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код регистрационного действия</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OperationCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OperationName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование регистрационного действия</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OperationName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OperationDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата регистрационного действия</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OperationDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OperationDepartmentCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код подразделения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OperationDepartmentCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OperationDepartmentName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование подразделения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OperationDepartmentName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OperationOrdernum">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер заявления</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OperationOrdernum"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OperationRegionID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код субъекта РФ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:OperationRegionID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OperationStatus">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Статус операции</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="tmp_res:OperationStatus='true' or tmp_res:OperationStatus='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="tmp_res:OperationStatus='false' or tmp_res:OperationStatus='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="tmp_res:OperationStatus"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OperationAttorney">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак того, что регистрационное действие осуществлялось доверенным лицом</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="tmp_res:OperationAttorney='true' or tmp_res:OperationAttorney='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="tmp_res:OperationAttorney='false' or tmp_res:OperationAttorney='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="tmp_res:OperationAttorney"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OperationLising">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак лизинга</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="tmp_res:OperationLising='true' or tmp_res:OperationLising='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="tmp_res:OperationLising='false' or tmp_res:OperationLising='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="tmp_res:OperationLising"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:OperationKid">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак регистрации за лицом, не достигшим 16-летнего возраста</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="tmp_res:OperationKid='true' or tmp_res:OperationKid='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="tmp_res:OperationKid='false' or tmp_res:OperationKid='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="tmp_res:OperationKid"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tmp_res:UtilizationFee -->
	<xsl:template match="tmp_res:UtilizationFee">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tmp_res:UtilizationFeeID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код статуса утилизационного сбора</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:UtilizationFeeID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:UtilizationFeeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование статуса утилизационного сбора</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:UtilizationFeeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:UtilizationFeeSum">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Размер утилизационного сбора</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:UtilizationFeeSum"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tmp_res:VehicleBoxType -->
	<xsl:template match="tmp_res:VehicleBox">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">

					<xsl:if test="tmp_res:VehicleInfo">
						<div class="title marg-top">Отличительные признаки транспортного средства</div>
						<xsl:apply-templates select="tmp_res:VehicleInfo">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
					<xsl:if test="tmp_res:VehicleEngine">
						<div class="title marg-top">Двигатель танспортного средства</div>
						<xsl:apply-templates select="tmp_res:VehicleEngine">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
					<xsl:if test="tmp_res:RegDoc">
						<div class="title marg-top">Регистрационный документ транспортного средства</div>
						<xsl:apply-templates select="tmp_res:RegDoc">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
					<xsl:if test="tmp_res:PTS">
						<div class="title marg-top">Паспорт транспортного средства</div>
						<xsl:apply-templates select="tmp_res:PTS">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
					<xsl:if test="tmp_res:Owner">
						<div class="title marg-top">Собственник ТС</div>
						<xsl:apply-templates select="tmp_res:Owner">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
					<xsl:if test="tmp_res:Holder">
						<div class="title marg-top">Информация о собственнике (ФЛ)</div>
						<xsl:apply-templates select="tmp_res:Holder">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
					<xsl:if test="tmp_res:HoldRestriction">
						<div class="title marg-top">Владелец ТС</div>
						<xsl:apply-templates select="tmp_res:HoldRestriction">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
					<xsl:if test="tmp_res:Approval">
						<div class="title marg-top">Одобрение типа ТС</div>
						<xsl:apply-templates select="tmp_res:Approval">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
					<xsl:if test="tmp_res:UtilizationFee">
						<div class="title marg-top">Информация о утилизационном сборе</div>
						<xsl:apply-templates select="tmp_res:UtilizationFee">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
					<xsl:if test="tmp_res:CustomsDoc">
						<div class="title marg-top">Информация о прохождении таможенного поста</div>
						<xsl:apply-templates select="tmp_res:CustomsDoc">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
					<xsl:if test="tmp_res:RegOperation">
						<div class="title marg-top">Информация о регистрационном действии</div>
						<xsl:apply-templates select="tmp_res:RegOperation">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
					<xsl:if test="tmp_res:ReestrRecord">
						<div class="title marg-top">Информация о записи в ГРТС</div>
						<xsl:apply-templates select="tmp_res:ReestrRecord">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tmp_res:VehicleEngine -->
	<xsl:template match="tmp_res:VehicleEngine">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="tmp_res:EngineVolume" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="tmp_res:EngineModel"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="tmp_res:EngineNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="tmp_res:EnginePower" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="tmp_res:EnginePowerKW" mode="translate_number"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="tmp_res:EngineTypeID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="tmp_res:EngineType"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа tmp_res:VehicleInfo -->
	<xsl:template match="tmp_res:VehicleInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="tmp_res:VehicleID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификационный номер ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:VehicleID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:EquippedForDisabled">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак установленного специального оборудования для инвалидов</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="tmp_res:EquippedForDisabled='true' or tmp_res:EquippedForDisabled='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="tmp_res:EquippedForDisabled='false' or tmp_res:EquippedForDisabled='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="tmp_res:EquippedForDisabled"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:RegNoTypeCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код типа государственного регистрационного знака</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:RegNoTypeCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:RegNoName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование типа государственного регистрационного знака</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="tmp_res:RegNoName">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:RegNo">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Государственный регистрационный знак</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:RegNo"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:VIN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификационный номер (VIN)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:VIN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:VIN2">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификационный номер 2 (VIN2)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:VIN2"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:ChassisNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер шасси (рамы)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:ChassisNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:ReleaseYear">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Год выпуска</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:ReleaseYear"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:ICCID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификационный номер устройства ГЛОНАСС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:ICCID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Glonass">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак наличия устройства ГЛОНАСС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="tmp_res:Glonass='true' or tmp_res:Glonass='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="tmp_res:Glonass='false' or tmp_res:Glonass='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="tmp_res:Glonass"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:BodyColor">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Полное наименование цвета кузова (кабины)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:BodyColor"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:BodyColorGroup">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код цветовой группы цвета кузова (кабины)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:BodyColorGroup"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:MarkID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код марки</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:MarkID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:ModelID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код модели</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:ModelID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:MarkName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Марка</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:MarkName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:ModelName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Модель</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:ModelName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:MarkModelModification">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Марка, модель (модификация)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:MarkModelModification"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:BodyNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер кузова (кабина, прицеп)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:BodyNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Cost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Стоимость</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Cost"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:GasEquip">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Признак оснащенности газобаллонным оборудованием</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="tmp_res:GasEquip='true' or tmp_res:GasEquip='1'">
									<xsl:text>ДА</xsl:text>
								</xsl:when>
								<xsl:when test="tmp_res:GasEquip='false' or tmp_res:GasEquip='0'">
									<xsl:text>НЕТ</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="tmp_res:GasEquip"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:ManufacturerID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код изготовителя ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:ManufacturerID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:ManufacturerName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Изготовитель ТС</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="tmp_res:ManufacturerName">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:MassaMax">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Разрешенная максимальная масса, кг</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:MassaMax" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Massa">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Масса без нагрузки, кг</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Massa" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:SteeringWheelTypeID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Положение руля (1-левый, 2-правый)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="tmp_res:SteeringWheelTypeID='1'">
									<xsl:text>левый</xsl:text>
								</xsl:when>
								<xsl:when test="tmp_res:SteeringWheelTypeID='2'">
									<xsl:text>правый</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="tmp_res:SteeringWheelTypeID"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:KPPType">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Тип коробки передач (1-МКПП, 2-АКПП)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="tmp_res:KPPType='1'">
									<xsl:text>МКПП</xsl:text>
								</xsl:when>
								<xsl:when test="tmp_res:KPPType='2'">
									<xsl:text>АКПП</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="tmp_res:KPPType"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:TransmissionType">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Тип привода (1-передний, 2-задний, 3-полный, 4-прочее)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="tmp_res:TransmissionType='1'">
									<xsl:text>передний</xsl:text>
								</xsl:when>
								<xsl:when test="tmp_res:TransmissionType='2'">
									<xsl:text>задний</xsl:text>
								</xsl:when>
								<xsl:when test="tmp_res:TransmissionType='3'">
									<xsl:text>полный</xsl:text>
								</xsl:when>
								<xsl:when test="tmp_res:TransmissionType='4'">
									<xsl:text>прочее</xsl:text>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="tmp_res:TransmissionType"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:TypeCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код типа ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:TypeCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:TypeName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование типа ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:TypeName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:CategoryID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код категории ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:CategoryID" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:Category">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Категория ТС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:Category"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:CategoryUnitCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код категории ТС (Там. союз)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:CategoryUnitCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:CategoryUnit">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Категория ТС (Там. союз)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:CategoryUnit"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:EcoClass">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Экологический класс</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:EcoClass" mode="translate_number"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="tmp_res:SpecfuncName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование спец. назначения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="tmp_res:SpecfuncName"/>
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
	<xsl:template match="//*[local-name()='TransportMeansPassportResponse']//*" priority="-1">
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
