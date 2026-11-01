<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:trwepn="urn:customs.ru:Information:SQDocuments:MVDTransitWeapon:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<xsl:output doctype-public="-//W3C//DTD XHTML 1.0 Strict//EN" doctype-system="http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd" encoding="utf-8" indent="yes" media-type="text/html" method="html" omit-xml-declaration="yes" version="1.0"/>
	<xsl:template match="//*[local-name()='MVDTransitWeapon']//*" priority="-1">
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
	<xsl:template match="*" mode="date_time">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="date_time">
				<xsl:with-param name="dateTimeIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template name="russian_date">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>.<xsl:value-of select="substring($dateIn,6,2)"/>.<xsl:value-of select="substring($dateIn,1,4)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template name="date_time">
		<xsl:param name="dateTimeIn"/>
		<xsl:call-template name="russian_date">
			<xsl:with-param name="dateIn" select="substring($dateTimeIn,1,10)"/>
		</xsl:call-template>
		<xsl:text> </xsl:text>
		<xsl:value-of select="substring($dateTimeIn,12,5)"/>
	</xsl:template>
	<xsl:template match="trwepn:MVDTransitWeapon">
		<html>
			<head>
				<meta content="text/html; charset=UTF-8" http-equiv="Content-Type"/>
				<title>Заключение (разрешительный документ) на ввоз и (или) вывоз гражданского и служебного оружия, его основных (составных) частей и патронов к нему</title>
				<style type="text/css">
				body {
					background: #cccccc;
					font-family: Arial;					
				}

				div.page {
					width: 180mm;
					margin: auto;
					margin-top: 6pt;
					margin-bottom: 6pt;
					padding: 10mm;
					padding-left: 20mm;
					background: #ffffff;
					border: solid 1pt #000000;
				}
				
				div.album_page {
					width: 267mm;
					margin: auto;
					margin-top: 6pt;
					margin-bottom: 6pt;
					padding: 10mm;
					padding-left: 20mm;
					background: #ffffff;
					border: solid 1pt #000000;
				}

				h2 {
					text-align:center;
					font: 20 ;
					font-family: Arial;
				}
				
				.remark {
					text-align:right;
					font: 15;
					font-family: Arial;
					text-decoration: underline;
				}
				
				.header {
					font-weight: bold;
					margin-top:20px;
				}
				
				 table {
					width: 100%;
					border: 0;
					empty-cells: show;
					border-collapse: collapse;
					margin-top: 1px;
				}

				td {
					border: 1px solid gray;
					font-family: Arial;
					vertical-align:top;
				}
				
				.low {
					font: 12;
					font-family: Arial;
				}
			</style>
			</head>
			<body>
				<div class="page">
					<h2>Заключение (разрешительный документ) на ввоз и (или) вывоз гражданского и служебного оружия, его основных (составных) частей и патронов к нему</h2>
					<table>
						<tbody>
							<xsl:if test="trwepn:IsCanceled = 'true' or trwepn:IsCanceled='1' or trwepn:IsCanceled = 't' ">
								<div class="remark">Статус документа: не действует </div>
								<br/>
							</xsl:if>
							<xsl:if test="trwepn:IsCanceled = 'false' or trwepn:IsCanceled='0' or trwepn:IsCanceled = 'f' ">
								<div class="remark">Статус документа: действует </div>
								<br/>
							</xsl:if>
							<tr>
								<td width="50%">Страна отправления</td>
								<td width="50%">
									<xsl:apply-templates select="trwepn:DepartureCountry"/>
								</td>
							</tr>
							<tr>
								<td>Страна назначения</td>
								<td>
									<xsl:apply-templates select="trwepn:DestinationCountry"/>
								</td>
							</tr>
							<tr>
								<td>Вид перемещения</td>
								<td>
									<xsl:apply-templates select="trwepn:MoveDirection"/>
								</td>
							</tr>
							<tr>
								<td>Цель ввоза<br/>(вывоза)</td>
								<td>
									<xsl:apply-templates select="trwepn:GoalAction"/>
								</td>
							</tr>
							<tr>
								<td>Срок временного ввоза<br/>(вывоза)</td>
								<td>
									<xsl:apply-templates mode="russian_date" select="trwepn:InitialPeriod"/>
								</td>
							</tr>
							<tr>
								<td>Дополнительная информация</td>
								<td>
									<xsl:apply-templates select="trwepn:AddInfo"/>
								</td>
							</tr>
							<tr>
								<td>Страна транзита</td>
								<td>
									<xsl:apply-templates select="trwepn:TransitCountry"/>
								</td>
							</tr>
							<tr>
								<td>Отправитель</td>
								<td>
									<xsl:apply-templates select="trwepn:Consignor"/>
								</td>
							</tr>
							<tr>
								<td>Получатель</td>
								<td>
									<xsl:apply-templates select="trwepn:Consignee"/>
								</td>
							</tr>
							<tr>
								<td>Орган государственной власти государства-члена Таможенного союза, выдавший заключение</td>
								<td>
									<xsl:apply-templates select="trwepn:OrganizationName"/>
								</td>
							</tr>
							<tr>
								<td>Разрешение</td>
								<td>
									<xsl:apply-templates select="trwepn:Permission"/>
								</td>
							</tr>
							<tr>
								<td>Юридическое лицо</td>
								<td>
									<xsl:apply-templates select="trwepn:Organization"/>
								</td>
							</tr>
							<tr>
								<td>Описание</td>
								<td>
									<xsl:for-each select="trwepn:WeaponDescription">
										<xsl:apply-templates select="."/>
									</xsl:for-each>
								</td>
							</tr>
							<tr>
								<td>Основание</td>
								<td>
									<xsl:apply-templates select="trwepn:BaseDocument"/>
								</td>
							</tr>
							<tr>
								<td>Дата ввоза/вывоза оружия</td>
								<td>
									<xsl:apply-templates mode="russian_date" select="trwepn:docInfo_importDate"/>
								</td>
							</tr>
						</tbody>
					</table>
					<xsl:apply-templates select="trwepn:Signer"/>
				</div>
			</body>
		</html>
	</xsl:template>
	<xsl:template match="cat_ru:RFOrganizationFeatures">
		<xsl:if test="cat_ru:OGRN">
			<span>ОГРН: <xsl:apply-templates select="cat_ru:OGRN"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:if test="cat_ru:INN">
			<span>ИНН: <xsl:apply-templates select="cat_ru:INN"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:if test="cat_ru:KPP">
			<span>	КПП: <xsl:apply-templates select="cat_ru:KPP"/>
			</span>
			<br/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="cat_ru:RBOrganizationFeatures">
		<xsl:if test="cat_ru:UNP">
			<span>УНП: <xsl:apply-templates select="cat_ru:UNP"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:if test="cat_ru:RBIdentificationNumber">
			<span>Идентификационный номер: <xsl:apply-templates select="cat_ru:RBIdentificationNumber"/>
			</span>
			<br/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="cat_ru:RKOrganizationFeatures">
		<xsl:if test="cat_ru:BIN">
			<span>БИН: <xsl:apply-templates select="cat_ru:BIN"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:if test="cat_ru:IIN">
			<span>ИИН: <xsl:apply-templates select="cat_ru:IIN"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:for-each select="cat_ru:ITN">
			<span>	
			ИТН: 
			<xsl:apply-templates select="cat_ru:CategoryCode"/>/<xsl:apply-templates select="cat_ru:KATOCode"/>/<xsl:apply-templates select="cat_ru:RNN"/>
				<xsl:if test="cat_ru:ITNReserv">/<xsl:apply-templates select="cat_ru:ITNReserv"/>
				</xsl:if>
			</span>
			<br/>
		</xsl:for-each>
	</xsl:template>
	<xsl:template mode="identity" match="*">
		<span class="header">Документ, удостоверяющий личность:</span>
		<br/>
		<xsl:for-each select="*">
			<xsl:choose>
				<xsl:when test="contains(local-name(.), 'Date')">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="."/>
					</xsl:call-template>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="."/>
				</xsl:otherwise>
			</xsl:choose>
			<xsl:if test="position()!=last()">, </xsl:if>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:ContactType -->
	<xsl:template match="RUScat_ru:CommunicationDetails">
		<xsl:if test="cat_ru:Phone">
			<xsl:text>тел.: </xsl:text>
			<xsl:for-each select="cat_ru:Phone">
				<xsl:apply-templates select="."/>
				<xsl:if test="position()!=last()">, </xsl:if>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="cat_ru:Fax">
			<xsl:if test="cat_ru:Phone">, </xsl:if>
			<xsl:text>факс: </xsl:text>
			<xsl:apply-templates select="cat_ru:Fax"/>
		</xsl:if>
		<xsl:if test="cat_ru:Telex">
			<xsl:if test="cat_ru:Phone or cat_ru:Fax">, </xsl:if>
			<xsl:text>телекс: </xsl:text>
			<xsl:apply-templates select="cat_ru:Telex"/>
		</xsl:if>
		<xsl:if test="cat_ru:E_mail">
			<xsl:if test="cat_ru:Phone or cat_ru:Fax or cat_ru:Telex">, </xsl:if>
			<xsl:text>e-mail: </xsl:text>
			<xsl:for-each select="cat_ru:E_mail">
				<xsl:apply-templates select="."/>
				<xsl:if test="position()!=last()">, </xsl:if>
			</xsl:for-each>
		</xsl:if>
	</xsl:template>
	<xsl:template match="trwepn:WeaponDescription">
		<span>Вид оружия <xsl:apply-templates select="trwepn:Kind"/>
		</span>
		<xsl:if test="trwepn:ETNVEDCode">(<xsl:apply-templates select="trwepn:ETNVEDCode"/>) </xsl:if>
		<br/>
		<span>Тип оружия <xsl:apply-templates select="trwepn:Type"/>
		</span>
		<br/>
		<span>Количество <xsl:apply-templates select="trwepn:Quantity"/>
		</span>
		<br/>
		<span>Количество в доп. ед. измерения <xsl:apply-templates select="trwepn:AddQuantity"/>
		</span>
		<br/>
		<xsl:if test="trwepn:Lefttover">
			<span>Остаток по квоте:<br/>
				<table class="bordered w190">
					<tbody>
						<tr>
							<td class="graphMain bordered">Количество товара</td>
							<td class="graphMain bordered">Условное обозначение ед.изм.</td>
							<td class="graphMain bordered">Код ед.изм.</td>
						</tr>
						<xsl:for-each select="trwepn:Lefttover">
							<tr>
								<td class="graphMain bordered">
									<xsl:apply-templates select="cat_ru:GoodsQuantity"/>
								</td>
								<td class="graphMain bordered">
									<xsl:apply-templates select="cat_ru:MeasureUnitQualifierName"/>
								</td>
								<td class="graphMain bordered">
									<xsl:apply-templates select="cat_ru:MeasureUnitQualifierCode"/>
								</td>
							</tr>
						</xsl:for-each>
					</tbody>
				</table>
			</span>
			<br/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="trwepn:Quantity | trwepn:AddQuantity">
		<xsl:apply-templates select="cat_ru:GoodsQuantity"/>
		<xsl:apply-templates select="cat_ru:MeasureUnitQualifierName"/>
		<xsl:if test="cat_ru:MeasureUnitQualifierCode">
		(код <xsl:apply-templates select="cat_ru:MeasureUnitQualifierCode"/>)
	</xsl:if>
	</xsl:template>
	<xsl:template match="trwepn:Permission | trwepn:BaseDocument">
		<span>
			<xsl:apply-templates select="cat_ru:PrDocumentName"/>
			<xsl:if test="cat_ru:PrDocumentDate">
				<xsl:text> от </xsl:text>
				<xsl:apply-templates mode="russian_date" select="cat_ru:PrDocumentDate"/>
				<xsl:text> г.</xsl:text>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentNumber">
				<xsl:text> № </xsl:text>
				<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
			</xsl:if>
			<br/>
		</span>
		<br/>
		<xsl:if test="trwepn:Series">
		Серия <xsl:apply-templates select="trwepn:Series"/>
		</xsl:if>
		<xsl:if test="trwepn:LimitDate">
			<br/>(срок действия: до  <xsl:apply-templates mode="russian_date" select="trwepn:LimitDate"/>)</xsl:if>
	</xsl:template>
	<xsl:template match="trwepn:Signer">
		<table border="0" style="margin-top:50px; width:100%">
			<tbody>
				<tr>
					<td align="center" style="border-right:0; border-left:0; border-top:0;vertical-align:bottom;">
						<xsl:apply-templates select="cat_ru:PersonSurname"/>
						<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
						<xsl:apply-templates select="cat_ru:PersonName"/>
						<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
						<xsl:apply-templates select="cat_ru:PersonMiddleName"/>
					</td>
					<td style="border:0;" width="40px"/>
					<td align="center" style="border-right:0; border-left:0; border-top:0;vertical-align:bottom;" width="25%">
						<xsl:apply-templates select="cat_ru:PersonPost"/>
					</td>
					<td style="border:0;" width="40px"/>
					<td align="center" style="border-right:0; border-left:0; border-top:0;vertical-align:bottom;" width="25%">
						<xsl:apply-templates mode="russian_date" select="cat_ru:IssueDate"/>
					</td>
				</tr>
				<tr>
					<td align="center" class="low" style="border:0;">Ф.И.О.</td>
					<td style="border:0;"/>
					<td align="center" class="low" style="border:0;">Должность</td>
					<td style="border:0;"/>
					<td align="center" class="low" style="border:0;">Дата подписания</td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="trwepn:Consignee|trwepn:Consignor|trwepn:OrganizationName|trwepn:Organization">
		<xsl:apply-templates select="cat_ru:OrganizationName"/>
		<br/>
		<xsl:choose>
			<xsl:when test="cat_ru:RFOrganizationFeatures">
				<xsl:apply-templates select="cat_ru:RFOrganizationFeatures"/>
			</xsl:when>
			<xsl:when test="cat_ru:RKOrganizationFeatures">
				<xsl:apply-templates select="cat_ru:RKOrganizationFeatures"/>
			</xsl:when>
			<xsl:when test="cat_ru:RBOrganizationFeatures">
				<xsl:apply-templates select="cat_ru:RBOrganizationFeatures"/>
			</xsl:when>
		</xsl:choose>
		<xsl:if test="RUScat_ru:CountryA2Code">
			<xsl:text> </xsl:text>
		Код страны:
		<xsl:apply-templates select="RUScat_ru:CountryA2Code"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:BusinessEntityTypeCode">
			<br/>
			<xsl:text> </xsl:text>
			<xsl:apply-templates select="RUScat_ru:BusinessEntityTypeCode"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:BusinessEntityTypeName">
			<br/>
			<xsl:text> </xsl:text>
		Наименование ОПФ:
		<xsl:apply-templates select="RUScat_ru:BusinessEntityTypeName"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:UITN">
			<br/>
			<xsl:text> </xsl:text>
		УИТН:
			<xsl:apply-templates select="RUScat_ru:UITN"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:PersonId">
			<br/>
			<xsl:text> </xsl:text>
		УИ ФЛ:
		<xsl:apply-templates select="RUScat_ru:PersonId"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:SubjectAddressDetails">
			<br/>
			<span class="header">Адрес:</span>
			<br/>
			<xsl:for-each select="RUScat_ru:SubjectAddressDetails">
				<xsl:apply-templates select="."/>
				<xsl:if test="position()!=last()">
					<br/>
				</xsl:if>
			</xsl:for-each>
		</xsl:if>
		<br/>
		<xsl:apply-templates select="RUScat_ru:IdentityCard" mode="identity"/>
		<xsl:if test="RUScat_ru:CommunicationDetails">
			<br/>
			<span class="header">Контактные данные:</span>
			<br/>
			<xsl:apply-templates select="RUScat_ru:CommunicationDetails"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:RUAddressType -->
	<xsl:template match="RUScat_ru:BusinessEntityTypeCode">Код ОПФ: <xsl:apply-templates select="RUScat_ru:UnifiedCode"/>
		<xsl:if test="RUScat_ru:CodeListId"> (по справ. <xsl:apply-templates select="RUScat_ru:CodeListId"/>)</xsl:if>
	</xsl:template>
	<xsl:template match="RUScat_ru:UITN">
		<xsl:apply-templates select="RUScat_ru:UITNCode"/>
		<xsl:if test="RUScat_ru:CountryCode">&#160;(<xsl:apply-templates select="RUScat_ru:CountryCode"/>)</xsl:if>
	</xsl:template>
	<xsl:template match="RUScat_ru:SubjectAddressDetails">
		<xsl:choose>
			<xsl:when test="RUScat_ru:AddressText">
				<xsl:if test="RUScat_ru:AddressKindCode">
					<xsl:choose>
						<xsl:when test="RUScat_ru:AddressKindCode='1'">Адрес регистрации: </xsl:when>
						<xsl:when test="RUScat_ru:AddressKindCode='2'">Фактический адрес: </xsl:when>
						<xsl:when test="RUScat_ru:AddressKindCode='3'">Почтовый адрес: </xsl:when>
						<xsl:otherwise>(код вида адреса: <xsl:apply-templates select="RUScat_ru:AddressKindCode"/>) </xsl:otherwise>
					</xsl:choose>
				</xsl:if>
				<xsl:apply-templates select="RUScat_ru:AddressText"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:variable name="last">
					<!-- надо через переменную, т.к. смещение на невыводимые KLADR, AOGUID, AOID -->
					<xsl:choose>
						<xsl:when test="local-name(*[last()])='KLADR' or local-name(*[last()])='AOGUID' or local-name(*[last()])='AOID'">
							<xsl:choose>
								<xsl:when test="RUScat_ru:KLADR and RUScat_ru:AOGUID and RUScat_ru:AOID">
									<xsl:value-of select="count(*) - 3"/>
								</xsl:when>
								<xsl:when test="(not(RUScat_ru:KLADR) and RUScat_ru:AOGUID and RUScat_ru:AOID) or (RUScat_ru:KLADR and not(RUScat_ru:AOGUID) and RUScat_ru:AOID) or (RUScat_ru:KLADR and RUScat_ru:AOGUID and not(RUScat_ru:AOID)) ">
									<xsl:value-of select="count(*) - 2"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="count(*) - 1"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="count(*)"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:variable>
				<xsl:for-each select="*">
					<xsl:if test="local-name()='OKTMO'">ОКТМО: </xsl:if>
					<xsl:if test="local-name()='OKATO'"> ОКАТО: </xsl:if>
					<!--xsl:if test="local-name()='KLADR'">Код КЛАДР: </xsl:if>
					<xsl:if test="local-name()='AOGUID'">Глобальный ИД по ФИАС: </xsl:if>
					<xsl:if test="local-name()='AOID'">Уникальный ИД по ФИАС: </xsl:if-->
					<xsl:if test="local-name()='TerritoryCode'">Код единицы административно - территориального деления: </xsl:if>
					<xsl:if test="local-name()='PostOfficeBoxId'">Номер а/я: </xsl:if>
					<xsl:choose>
						<xsl:when test="local-name()='AddressKindCode'">
							<xsl:choose>
								<xsl:when test=".='1'">Адрес регистрации: </xsl:when>
								<xsl:when test=".='2'">Фактический адрес: </xsl:when>
								<xsl:when test=".='3'">Почтовый адрес: </xsl:when>
								<xsl:otherwise>(код вида адреса: <xsl:value-of select="."/>) </xsl:otherwise>
							</xsl:choose>
						</xsl:when>
						<xsl:when test="local-name()='CountryCode'">
							<xsl:if test="not(../RUScat_ru:CounryName)">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=$last">, </xsl:if>
							</xsl:if>
						</xsl:when>
						<xsl:when test="local-name()='KLADR' or local-name()='AOGUID' or local-name()='AOID'">
							<!--в этом случае ничего не выводим-->
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="."/>
							<xsl:if test="position()!=$last">, </xsl:if>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:for-each>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
</xsl:stylesheet>
