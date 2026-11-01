<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:ncuni="urn:customs.ru:Information:SQDocuments:NoticeCustUnion:5.24.0">
	<!-- Шаблон для типа NoticeCustUnionType -->
	<xsl:template match="ncuni:NoticeCustUnion">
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
										<b>Сведения из реестра уведомлений Таможенного союза</b>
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
					</xsl:if-->
					<xsl:if test="ncuni:RequestID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Идентификатор пакета данных</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="ncuni:RequestID"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Идентификатор записи в реестре уведомлений Таможенного Союза</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="ncuni:UniNotificationID"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Контрольный пункт для представления недостающих документов (Наименование)</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="ncuni:DestOrganizationName"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Местонахождение контрольного пункта для представления недостающих документов (код страны)</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="ncuni:DestRegionCode"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата/время проведения контроля</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates mode="russian_date_time" select="ncuni:InspectionDateTime"/>
							</td>
						</tr>
					</table>
					<xsl:if test="ncuni:PassTGNumber">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Номер специального разрешения на перевозку тяжеловесных грузов</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="ncuni:PassTGNumber"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ncuni:PassKGNumber">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Номер специального разрешения на перевозку крупногабаритных грузов</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="ncuni:PassKGNumber"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ncuni:PassOGNumber">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Номер специального разрешения на перевозку опасных грузов</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="ncuni:PassOGNumber"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Отметка об устранении всех нарушений, представлении всех документов</td>
							<td class="value graphMain" style="width:50%">
								<xsl:choose>
									<xsl:when test="ncuni:IsPerformed='true' or ncuni:IsPerformed='1'">
										<xsl:text>ДА</xsl:text>
									</xsl:when>
									<xsl:when test="ncuni:IsPerformed='false' or ncuni:IsPerformed='0'">
										<xsl:text>НЕТ</xsl:text>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="ncuni:IsPerformed"/>
									</xsl:otherwise>
								</xsl:choose>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата установки отметки</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates mode="russian_date" select="ncuni:PerformedDate"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Наименование КП, на котором установили отметку</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="ncuni:PerformedOrganization"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">ФИО инспектора, установившего отметку</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="ncuni:PerformedEmployee"/>
							</td>
						</tr>
					</table>
					<xsl:if test="ncuni:Notification">
						<div class="title marg-top">Уведомление</div>
						<div>
							<xsl:apply-templates select="ncuni:Notification">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="ncuni:NotificationOrgName">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Организация, выдавшая уведомление (Наименование пункта пропуска)</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="ncuni:NotificationOrgName"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ncuni:NotificationRegionCode">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Место проведения контроля (код страны)</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="ncuni:NotificationRegionCode"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ncuni:Driver">
						<div class="title marg-top">Водитель</div>
						<div>
							<xsl:apply-templates select="ncuni:Driver">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Перевозчик</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="ncuni:Carrier"/>
							</td>
						</tr>
					</table>
					<xsl:if test="ncuni:TransitPermit">
						<div class="title marg-top">Разрешение на поездку</div>
						<div>
							<xsl:apply-templates select="ncuni:TransitPermit">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<div class="title marg-top">Выявленное нарушение</div>
					<table class="bordered">
						<tbody>
							<tr class="title">
								<td class="graphMain bordered">Порядковый номер нарушения</td>
								<td class="graphMain bordered">Идентификатор нарушения</td>
								<td class="graphMain bordered">Текст нарушения</td>
								<td class="graphMain bordered">Идентификатор статуса нарушения</td>
								<td class="graphMain bordered">Отметка об устранении нарушения</td>
							</tr>
							<xsl:for-each select="ncuni:Violation">
								<xsl:apply-templates select=".">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</xsl:for-each>
						</tbody>
					</table>
					<xsl:if test="ncuni:TSInfo">
						<div class="title marg-top">Регистрационные данные ТС</div>
						<div>
							<xsl:apply-templates select="ncuni:TSInfo">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:PersonBaseType -->
	<xsl:template match="ncuni:Driver">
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
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="ncuni:Notification">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:PrDocumentName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:TransportMeansBaseType -->
	<xsl:template match="ncuni:TSInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:VIN">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер шасси (VIN)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:VIN"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:TransportKindCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код типа транспортного средства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:TransportKindCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:TransportMarkCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код марки транспортного средства</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:TransportMarkCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:TransportIdentifier">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор. Номер транспортного средства, наименование судна, номер авиарейса, номер поезда, номер железнодорожного вагона (платформ, цистерн и т.п.)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:TransportIdentifier"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:TransportMeansNationalityCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Буквенный код страны принадлежности транспортного средства по классификатору стран мира</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:TransportMeansNationalityCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:ActiveTransportIdentifier">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Идентификатор активного транспортного средства для прицепов, полуприцепов и др. (Резерв)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:ActiveTransportIdentifier"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:TransportRegNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер свидетельства о регистрации транспортного средства для РБ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:TransportRegNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="ncuni:TransitPermit">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:PrDocumentName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Номер документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата документа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа ncuni:ViolationType -->
	<xsl:template match="ncuni:Violation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="ncuni:NodeNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="ncuni:ViolationID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="ncuni:ViolationName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="ncuni:ControlStatusID"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="ncuni:ControlStatusName"/>
				</td>
			</tr>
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
	<xsl:template name="russian_date_time">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,6,2)"/>
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,1,4)"/>
				<xsl:text> </xsl:text>
				<xsl:value-of select="substring($dateIn, 12, 8)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="//*[local-name()='NoticeCustUnion']//*" priority="-1">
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
	<xsl:template match="*" mode="russian_date_time">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date_time">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
</xsl:stylesheet>
