<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:fdres="urn:customs.ru:Information:SQDocuments:FnsDocRes:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<!-- Шаблон для типа FnsDocResType -->
	<xsl:template match="fdres:FnsDocRes">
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
										<b>Ответ на предоставление сведений о наличии задолженности по обязательным платежам</b>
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
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Номер уведомления налогового органа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="fdres:NumberNotificationTaxAuthority"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата уведомления налогового органа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:call-template name="russian_date">
									<xsl:with-param name="dateIn" select="fdres:DateNotificationTaxAuthority"/>
								</xsl:call-template>
							</td>
						</tr>
					</table>
					<xsl:if test="fdres:DebtorUL">
						<div class="title marg-top">Сведения о юр.лице</div>
						<div>
							<xsl:apply-templates select="fdres:DebtorUL">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="fdres:DebtorIP">
						<div class="title marg-top">Сведения об ИП</div>
						<div>
							<xsl:apply-templates select="fdres:DebtorIP">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<div class="title marg-top">Задолженность в разрезе ТО</div>
					<table class="bordered">
						<tbody>
							<tr class="title">
								<td class="graphMain bordered">Наименование уполномоченного органа</td>
								<td class="graphMain bordered">Адрес</td>
								<td class="graphMain bordered">Размер основного долга</td>
								<td class="graphMain bordered">Размер пеней</td>
								<td class="graphMain bordered">Дата, на которую предоставлены сведения о задолженности по основному долгу и пеням</td>
								<td class="graphMain bordered">Размер штрафов</td>
								<td class="graphMain bordered">Дата, на которую предоставлены сведения о задолженности по штрафам</td>
							</tr>
							<xsl:for-each select="fdres:CustFNSDebt">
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
	<!-- Шаблон для типа RUScat_ru:RUAddressType -->
	<xsl:template match="fdres:Address">
		<xsl:for-each select="RUScat_ru:PostalCode|RUScat_ru:CountryCode|RUScat_ru:CounryName|RUScat_ru:Region|RUScat_ru:District|RUScat_ru:Town|RUScat_ru:City|RUScat_ru:StreetHouse|RUScat_ru:House|RUScat_ru:Room|RUScat_ru:AddressText">
			<xsl:value-of select="."/>
			<xsl:if test="position()!=last()">, </xsl:if>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа fdres:CustFNSDebtType -->
	<xsl:template match="fdres:CustFNSDebt">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="annot graphMain bordered">
					<xsl:value-of select="fdres:FullName"/>
				</td>
				<td class="annot graphMain bordered">
					<xsl:apply-templates select="fdres:Address"/>
				</td>
				<td class="annot graphMain bordered">
					<xsl:value-of select="fdres:DebtSize"/>
				</td>
				<td class="annot graphMain bordered">
					<xsl:value-of select="fdres:FinesSize"/>
				</td>
				<td class="annot graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="fdres:DebtFinesDate"/>
					</xsl:call-template>
				</td>
				<td class="annot graphMain bordered">
					<xsl:value-of select="fdres:PenaltySize"/>
				</td>
				<td class="annot graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="fdres:PenaltyDate"/>
					</xsl:call-template>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа fdres:DebtorIPType -->
	<xsl:template match="fdres:DebtorIP">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Фамилия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="fdres:LastName"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Имя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="fdres:FirstName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="fdres:Patronymic">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="fdres:Patronymic"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ИНН</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="fdres:INN"/>
					</td>
				</tr>
			</table>
			<xsl:if test="fdres:OGRNIP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ОГРН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="fdres:OGRNIP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа fdres:DebtorULType -->
	<xsl:template match="fdres:DebtorUL">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Полное наименование</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="fdres:FullNameUL"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Организационно-правовая форма</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="fdres:Form"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ИНН</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="fdres:INN"/>
					</td>
				</tr>
			</table>
			<xsl:if test="fdres:OGRN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ОГРН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="fdres:OGRN"/>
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
