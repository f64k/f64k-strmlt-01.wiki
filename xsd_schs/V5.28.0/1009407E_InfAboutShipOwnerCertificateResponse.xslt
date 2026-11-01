<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:iasocr="urn:customs.ru:Information:SQDocuments:InfAboutShipOwnerCertificateResponse:5.24.0">
	<!-- Шаблон для типа InfAboutShipOwnerCertificateResponseType -->
	<xsl:template match="iasocr:InfAboutShipOwnerCertificateResponse">
		<xsl:param name="w" select="270"/>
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
										<b>Ответ на запрос сведений из свидетельства о праве собственности на судно</b>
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
					<xsl:if test="cat_ru:INNSign">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">ИНН владельца МЧД</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="cat_ru:INNSign"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="cat_ru:MCD_ID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Единый регистрационный номер доверенности в формате МЧД</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="cat_ru:MCD_ID"/>
								</td>
							</tr>
						</table>
					</xsl:if-->
					<xsl:if test="iasocr:GUID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Идентификатор запроса</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="iasocr:GUID"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="iasocr:StatementDate">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дата и время направления запроса </td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="iasocr:StatementDate" mode="russian_date"/>
									<xsl:text> </xsl:text>
									<xsl:value-of select="substring(iasocr:StatementDate, 12, 8)"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="iasocr:DataResponse">
						<div class="title marg-top">Сведения о зарегистрированных правах собственности на маломерное судно, используемое в некоммерческих целях</div>
						<div>
							<xsl:apply-templates select="iasocr:DataResponse">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="iasocr:Reject">
						<div class="title marg-top">Отказ в предоставлении сведений</div>
						<div>
							<xsl:apply-templates select="iasocr:Reject">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа iasocr:BoatType -->
	<xsl:template match="iasocr:Boat">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="iasocr:Registered"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="iasocr:Share"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="iasocr:RegisterNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="iasocr:DateRegistry" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="iasocr:RegistrationStatus">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="iasocr:BoatNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="iasocr:BrandModel">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="iasocr:FactoryNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="iasocr:YearBuilding"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="iasocr:Engine">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа iasocr:BrandModelType -->
	<xsl:template match="iasocr:BrandModel">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>

		<xsl:apply-templates select="iasocr:Type">
			<xsl:with-param name="wdth" select="$w"/>
		</xsl:apply-templates>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="iasocr:Brand"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="iasocr:Model"/>

	</xsl:template>
	<!-- Шаблон для типа iasocr:DataResponseType -->
	<xsl:template match="iasocr:DataResponse">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="iasocr:InfoOwnerRes">
				<div class="title marg-top">Сведения об объекте запроса – дублирование данных собственника из запроса</div>
				<div>
					<xsl:apply-templates select="iasocr:InfoOwnerRes">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<div class="title marg-top">Сведения о судне</div>
			<table class="bordered">
				<tbody>
					<tr class="title">
						<td class="graphMain bordered">Наименование органа, осуществившего регистрацию</td>
						<td class="graphMain bordered">Размер доли собственности</td>
						<td class="graphMain bordered">Номер реестровой записи</td>
						<td class="graphMain bordered">Дата регистрации в реестре</td>
						<td class="graphMain bordered">Статус регистрационной записи</td>
						<td class="graphMain bordered">Идентификационный (бортовой) номер</td>
						<td class="graphMain bordered">Тип судна</td>
						<td class="graphMain bordered">Строительный идентификационный номер</td>
						<td class="graphMain bordered">Год постройки судна</td>
						<td class="graphMain bordered">Сведения о двигателе</td>
					</tr>
					<xsl:for-each select="iasocr:Boat">
						<xsl:apply-templates select=".">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</tbody>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа iasocr:EngineType -->
	<xsl:template match="iasocr:Engine">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:if test="position()!=1"><br/></xsl:if>
			<xsl:apply-templates select="iasocr:BrandModel">
				<xsl:with-param name="wdth" select="$w"/>
			</xsl:apply-templates>
			<xsl:text>, </xsl:text>
			<xsl:apply-templates select="iasocr:EngineNumber"/>
			<xsl:if test="iasocr:PowerHp">
				<xsl:text>, </xsl:text>
				<xsl:apply-templates select="iasocr:PowerHp" mode="translate_number"/>
				<xsl:text> л.с.</xsl:text>
			</xsl:if>
			<xsl:if test="iasocr:PowerKWt">
				<xsl:text>, </xsl:text>
				<xsl:apply-templates select="iasocr:PowerKWt" mode="translate_number"/>
				<xsl:text> кВт</xsl:text>
			</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа iasocr:InfoOwnerResType -->
	<xsl:template match="iasocr:InfoOwnerRes">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="iasocr:PhysicalPersonRes">
				<div class="title marg-top">Сведения о ФЛ</div>
				<div>
					<xsl:apply-templates select="iasocr:PhysicalPersonRes">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="iasocr:LegalPersonRes">
				<div class="title marg-top">Сведения о ЮЛ</div>
				<div>
					<xsl:apply-templates select="iasocr:LegalPersonRes">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<xsl:template match="iasocr:LegalPersonRes">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="iasocr:Name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="iasocr:Name"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ИНН</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="iasocr:INN"/>
					</td>
				</tr>
			</table>
			<xsl:if test="iasocr:KPP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">КПП</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="iasocr:KPP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="iasocr:OGRN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ОГРН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="iasocr:OGRN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="iasocr:NZA">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер записи об аккредитации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="iasocr:NZA"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<xsl:template match="iasocr:PhysicalPersonRes">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">

			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Фамилия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="iasocr:FamilyName"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Имя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="iasocr:FirstName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="iasocr:Patronymic">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="iasocr:Patronymic"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="iasocr:DateBirth">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата рождения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="iasocr:DateBirth" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="iasocr:INN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ИНН</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="iasocr:INN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="iasocr:SNILS">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">СНИЛС</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="iasocr:SNILS"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Паспорт</td>
					<td class="value graphMain" style="width:50%">
						<xsl:for-each select="iasocr:Passport/*">
							<xsl:if test="position() != 1"><xsl:text> </xsl:text></xsl:if>
							<xsl:apply-templates select="."/>
						</xsl:for-each>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа iasocr:ReferenceType -->
	<xsl:template match="iasocr:RegistrationStatus">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>

		<xsl:apply-templates select="iasocr:Code"/>
		<xsl:text> - </xsl:text>
		<xsl:apply-templates select="iasocr:Title"/>
	</xsl:template>
	<!-- Шаблон для типа iasocr:RejectType -->
	<xsl:template match="iasocr:Reject">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Отказ в предоставлении сведений</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="iasocr:Reject"/>
					</td>
				</tr>
			</table>
			<xsl:if test="iasocr:RejectCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код причины отказа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="iasocr:RejectCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа iasocr:ReferenceType -->
	<xsl:template match="iasocr:Type">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>

		<xsl:apply-templates select="iasocr:Code"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="iasocr:Title"/>
		<xsl:text> </xsl:text>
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
	<xsl:template match="//*[local-name()='InfAboutShipOwnerCertificateResponse']//*" priority="-1">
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
