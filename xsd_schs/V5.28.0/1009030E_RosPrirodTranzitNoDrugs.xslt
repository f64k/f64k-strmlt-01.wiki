<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:sq_cat="urn:customs.ru:Information:SQDocuments:SQCommonAgregateTypesCust:5.24.0" xmlns:trndrg="urn:customs.ru:Information:SQDocuments:RosPrirodTranzitNoDrugs:5.24.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0">
	<xsl:output doctype-public="-//W3C//DTD XHTML 1.0 Strict//EN" doctype-system="http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd" encoding="utf-8" indent="yes" media-type="text/html" method="html" omit-xml-declaration="yes" version="1.0"/>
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
	<xsl:template match="//*[local-name()='RosPrirodTranzitNoDrugs']//*" priority="-1">
		<xsl:variable name="xpath">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="current()"/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath}">
			<xsl:apply-templates/>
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
	<xsl:template match="trndrg:RosPrirodTranzitNoDrugs">
		<html>
			<head>
				<meta content="text/html; charset=UTF-8" http-equiv="Content-Type"/>
				<title>Заключение уполномоченного органа государств - членов Евразийского экономического союза на транзит ядовитых веществ, не являющихся прекурсорами наркотических средств и психотропных веществ через таможенную территорию Евразийского экономического союза</title>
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
					background: #ffffff;
					border: solid 1pt #000000;
				}
				
				div.album_page {
					width: 267mm;
					margin: auto;
					margin-top: 6pt;
					margin-bottom: 6pt;
					padding: 10mm;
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
			</style>
			</head>
			<body>
				<div class="page">
					<h2>Заключение уполномоченного органа государств - членов Евразийского экономического союза на транзит ядовитых веществ, не являющихся прекурсорами наркотических средств и психотропных веществ через таможенную территорию Евразийского экономического союза</h2>
					<p class="remark">
						<xsl:variable name="xpath_IsCanceled">
							<xsl:call-template name="get_xpath">
								<xsl:with-param name="node" select="trndrg:IsCanceled"/>
							</xsl:call-template>
						</xsl:variable>
						<element xml_node="{$xpath_IsCanceled}">
							<xsl:choose>
								<xsl:when test="trndrg:IsCanceled='true' or trndrg:IsCanceled='t' or trndrg:IsCanceled='1' ">Статус документа: не действует</xsl:when>
								<xsl:when test="trndrg:IsCanceled='false' or trndrg:IsCanceled='f' or trndrg:IsCanceled='0' ">Статус документа: действует</xsl:when>
							</xsl:choose>
						</element>
					</p>
					<div style="margin-bottom:15px">
						<span class="header">Id документа</span>
						<xsl:text disable-output-escaping="yes">&amp;nbsp</xsl:text>
						<span>
							<xsl:apply-templates select="trndrg:DocumentId"/>
						</span>
					</div>
					<xsl:if test="trndrg:BDRDID">
						<div style="margin-bottom:15px">
							<span class="header">Id док-та по БД РД</span>
							<xsl:text disable-output-escaping="yes">&amp;nbsp</xsl:text>
							<span>
								<xsl:apply-templates select="trndrg:BDRDID"/>
							</span>
						</div>
					</xsl:if>
					<div style="margin-bottom:15px">
						<span class="header">Сведения о заключении</span>
						<br/>
						<span>
							<xsl:apply-templates select="trndrg:Conclusion"/>
						</span>
					</div>
					<xsl:if test="trndrg:AuthorizedPerson">
						<div style="margin-bottom:15px">
							<span class="header">Уполномоченное должностное лицо, подписавшее заключение</span>
							<br/>
							<span>
								<xsl:apply-templates select="trndrg:AuthorizedPerson"/>
							</span>
						</div>
					</xsl:if>
					<div style="margin-bottom:15px">
						<span class="header">Цель вывоза</span>
						<br/>
						<span>
							<xsl:apply-templates select="trndrg:PurposeTransit"/>
						</span>
					</div>
					<div style="margin-bottom:15px">
						<span class="header">Страна  назначения</span>
						<br/>
						<span>
							<xsl:apply-templates select="trndrg:CountryTransit"/>
						</span>
					</div>
					<div style="margin-bottom:15px">
						<span class="header">Срок вывоза</span>
						<br/>
						<span>
							<xsl:apply-templates select="trndrg:RemovalTime"/>
						</span>
					</div>
					<div style="margin-bottom:15px">
						<span class="header">Отправитель</span>
						<xsl:text disable-output-escaping="yes">&amp;nbsp</xsl:text>
						<span>
							<xsl:apply-templates select="trndrg:Sender"/>
						</span>
					</div>
					<div style="margin-bottom:15px">
						<span class="header">Получатель</span>
						<xsl:text disable-output-escaping="yes">&amp;nbsp</xsl:text>
						<span>
							<xsl:apply-templates select="trndrg:Receiver"/>
						</span>
					</div>
					<xsl:if test="trndrg:Object">
						<div class="header">Перечень ядовитых веществ</div>
						<table border="1">
							<tbody>
								<tr>
									<xsl:if test="trndrg:Object/trndrg:Numeric">
										<th>№</th>
									</xsl:if>
									<xsl:if test="trndrg:Object/trndrg:Info">
										<th>Описание ядовитых веществ</th>
									</xsl:if>
									<xsl:if test="trndrg:Object/trndrg:TNVED">
										<th>Код ТН ВЭД ЕАЭС</th>
									</xsl:if>
									<xsl:if test="trndrg:Object/trndrg:Count">
										<th>Количество</th>
									</xsl:if>
									<xsl:if test="trndrg:Object/trndrg:Contract">
										<th>Контракт</th>
									</xsl:if>
									<xsl:if test="trndrg:Object/trndrg:Description">
										<th>Перечень товаров</th>
									</xsl:if>
								</tr>
								<xsl:for-each select="trndrg:Object">
									<tr>
										<xsl:if test="../trndrg:Object/trndrg:Numeric">
											<td>
												<xsl:apply-templates select="trndrg:Numeric"/>
											</td>
										</xsl:if>
										<xsl:if test="../trndrg:Object/trndrg:Info">
											<td>
												<xsl:for-each select="trndrg:Info">
													<xsl:apply-templates select="."/>
													<xsl:text disable-output-escaping="yes">&amp;nbsp</xsl:text>
												</xsl:for-each>
											</td>
										</xsl:if>
										<xsl:if test="../trndrg:Object/trndrg:TNVED">
											<td>
												<xsl:apply-templates select="trndrg:TNVED"/>
											</td>
										</xsl:if>
										<xsl:if test="../trndrg:Object/trndrg:Count">
											<td>
												<xsl:apply-templates select="trndrg:Count"/>
											</td>
										</xsl:if>
										<xsl:if test="../trndrg:Object/trndrg:Contract">
											<td>
												<xsl:apply-templates select="trndrg:Contract"/>
											</td>
										</xsl:if>
										<xsl:if test="../trndrg:Object/trndrg:Description">
											<td>
												<xsl:for-each select="trndrg:Info">
													<xsl:apply-templates select="."/>
												</xsl:for-each>
											</td>
										</xsl:if>
									</tr>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<xsl:template match="trndrg:Conclusion | trndrg:Contract">
		<span>
			<xsl:apply-templates select="cat_ru:PrDocumentName"/>
			<xsl:if test="cat_ru:PrDocumentNumber">
			№ <xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
			</xsl:if>
			<br/>
			<xsl:if test="cat_ru:PrDocumentDate">
			создан(о) 
			<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
			</xsl:if>
		</span>
		<br/>
		<xsl:if test="sq_cat:DateTo">
			<span>Действителен до </span>
			<xsl:apply-templates select="sq_cat:DateTo" mode="date_time"/>
			<br/>
		</xsl:if>
		<xsl:if test="sq_cat:ConclusionType">
			<span>
			Тип заключения: 
			<xsl:apply-templates select="sq_cat:ConclusionType"/>
			</span>
		</xsl:if>
	</xsl:template>
	<xsl:template match="trndrg:Sender | trndrg:Receiver">
		<xsl:if test="RUScat_ru:OrganizationLanguage">
		Язык заполнения: 
		<xsl:apply-templates select="RUScat_ru:OrganizationLanguage"/>
			<br/>
		</xsl:if>
		<xsl:apply-templates select="RUScat_ru:OrganizationName"/>
		<xsl:if test="RUScat_ru:ShortName">
			<xsl:if test="RUScat_ru:OrganizationName"> (</xsl:if>
			<xsl:apply-templates select="RUScat_ru:ShortName"/>
			<xsl:if test="RUScat_ru:OrganizationName">)</xsl:if>
		</xsl:if>
		<br/>
		<xsl:if test="RUScat_ru:RFOrganizationFeatures or RUScat_ru:RKOrganizationFeatures or RUScat_ru:RBOrganizationFeatures or RUScat_ru:RAOrganizationFeatures or RUScat_ru:KGOrganizationFeatures">
			<xsl:apply-templates select="RUScat_ru:RFOrganizationFeatures"/>
			<xsl:apply-templates select="RUScat_ru:RKOrganizationFeatures"/>
			<xsl:apply-templates select="RUScat_ru:RBOrganizationFeatures"/>
			<xsl:apply-templates select="RUScat_ru:RAOrganizationFeatures"/>
			<xsl:apply-templates select="RUScat_ru:KGOrganizationFeatures"/>
			<br/>
		</xsl:if>
		<xsl:if test="RUScat_ru:OrganizationFullDatas">
			<xsl:for-each select="RUScat_ru:OrganizationFullDatas">
				<xsl:apply-templates select="."/>
			</xsl:for-each>
			<br/>
		</xsl:if>
		<xsl:if test="RUScat_ru:Address">
			<xsl:apply-templates select="RUScat_ru:Address"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCard">
			<xsl:apply-templates select="RUScat_ru:IdentityCard"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:Contact">
			<xsl:apply-templates select="RUScat_ru:Contact"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:ITNKZType -->
	<xsl:template match="cat_ru:ITN">
		<xsl:apply-templates select="cat_ru:CategoryCode"/>
		<xsl:text>-</xsl:text>
		<xsl:apply-templates select="cat_ru:KATOCode"/>
		<xsl:if test="cat_ru:RNN">
			<xsl:text>/</xsl:text>
			<xsl:apply-templates select="cat_ru:RNN"/>
		</xsl:if>
		<!--xsl:if test="cat_ru:ITNReserv">
			<xsl:if test="cat_ru:RNN"><xsl:text>/00000000</xsl:text></xsl:if>
			<xsl:text>/</xsl:text>
			<xsl:apply-templates select="cat_ru:ITNReserv"/>
		</xsl:if-->
	</xsl:template>
	<!-- Шаблон для типа cat_ru:KGOrganizationFeaturesType -->
	<xsl:template match="RUScat_ru:KGOrganizationFeatures">
		<xsl:if test="cat_ru:KGINN">
			<xsl:text>ИНН / ПИН: </xsl:text>
			<xsl:apply-templates select="cat_ru:KGINN"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:KGOKPO">
			<xsl:text>ОКПО: </xsl:text>
			<xsl:apply-templates select="cat_ru:KGOKPO"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RAOrganizationFeaturesType -->
	<xsl:template match="RUScat_ru:RAOrganizationFeatures">
		<xsl:if test="cat_ru:UNN">
			<xsl:text>УНН: </xsl:text>
			<xsl:apply-templates select="cat_ru:UNN"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceNumber">
			<xsl:text>НЗОУ: </xsl:text>
			<xsl:apply-templates select="cat_ru:SocialServiceNumber"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceCertificate">
			<xsl:text>Номер справки об отсутствии НЗОУ: </xsl:text>
			<xsl:apply-templates select="cat_ru:SocialServiceCertificate"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RBOrganizationFeaturesType -->
	<xsl:template match="RUScat_ru:RBOrganizationFeatures">
		<xsl:if test="cat_ru:UNP">
			<xsl:text>УНП: </xsl:text>
			<xsl:apply-templates select="cat_ru:UNP"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:RBIdentificationNumber">
			<xsl:text>Идентификационный номер физ.лица: </xsl:text>
			<xsl:apply-templates select="cat_ru:RBIdentificationNumber"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RFOrganizationFeaturesType -->
	<xsl:template match="RUScat_ru:RFOrganizationFeatures">
		<xsl:if test="cat_ru:OGRN">
			<xsl:text>ОГРН/ОГРНИП: </xsl:text>
			<xsl:apply-templates select="cat_ru:OGRN"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:INN">
			<xsl:text>ИНН: </xsl:text>
			<xsl:apply-templates select="cat_ru:INN"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:KPP">
			<xsl:text>КПП: </xsl:text>
			<xsl:apply-templates select="cat_ru:KPP"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:RKOrganizationFeaturesType -->
	<xsl:template match="RUScat_ru:RKOrganizationFeatures">
		<xsl:if test="cat_ru:BIN">
			<xsl:text>БИН: </xsl:text>
			<xsl:apply-templates select="cat_ru:BIN"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:IIN">
			<xsl:text>ИИН: </xsl:text>
			<xsl:apply-templates select="cat_ru:IIN"/>
			<xsl:text>  </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:ITN">
			<xsl:text>ИТН: </xsl:text>
			<xsl:apply-templates select="cat_ru:ITN"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="RUScat_ru:Address">
		<span class="header">Адрес:</span>
		<br/>
		<xsl:if test="RUScat_ru:AddressKindCode">
			<xsl:text>Вид адреса - </xsl:text>
			<xsl:apply-templates select="RUScat_ru:AddressKindCode"/>
			<xsl:text>:  </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:PostalCode">
			<xsl:apply-templates select="RUScat_ru:PostalCode"/>, </xsl:if>
		<xsl:if test="RUScat_ru:CountryCode">(<xsl:apply-templates select="RUScat_ru:CountryCode"/>) </xsl:if>
		<xsl:if test="RUScat_ru:CounryName">
			<xsl:apply-templates select="RUScat_ru:CounryName"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:Region">
			<xsl:if test="RUScat_ru:CountryCode or RUScat_ru:CounryName">, </xsl:if>
			<xsl:apply-templates select="RUScat_ru:Region"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:District">
			<xsl:if test="RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region">, </xsl:if>
			<xsl:apply-templates select="RUScat_ru:District"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:Town">
			<xsl:if test="RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region or RUScat_ru:District">, </xsl:if>
			<xsl:apply-templates select="RUScat_ru:Town"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:City">
			<xsl:if test="RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region or RUScat_ru:District or RUScat_ru:Town">, </xsl:if>
			<xsl:apply-templates select="RUScat_ru:City"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:StreetHouse">
			<xsl:if test="RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region or RUScat_ru:District or RUScat_ru:Town or RUScat_ru:City">, </xsl:if>
			<xsl:apply-templates select="RUScat_ru:StreetHouse"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:House">
			<xsl:if test="RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region or RUScat_ru:District or RUScat_ru:Town or RUScat_ru:City or RUScat_ru:StreetHouse">, </xsl:if>
			<xsl:apply-templates select="RUScat_ru:House"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:Room">
			<xsl:if test="RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region or RUScat_ru:District or RUScat_ru:Town or RUScat_ru:City or RUScat_ru:StreetHouse or RUScat_ru:House">, </xsl:if>
			<xsl:apply-templates select="RUScat_ru:Room"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:PostOfficeBoxId">
			<xsl:if test="RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region or RUScat_ru:District or RUScat_ru:Town or RUScat_ru:City or RUScat_ru:StreetHouse or RUScat_ru:House or RUScat_ru:Room or RUScat_ru:AddressText">, </xsl:if>
			<xsl:text>номер а/я: </xsl:text>
			<xsl:apply-templates select="RUScat_ru:PostOfficeBoxId"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:AddressText">
			<xsl:if test="RUScat_ru:CountryCode or RUScat_ru:CounryName or RUScat_ru:Region or RUScat_ru:District or RUScat_ru:Town or RUScat_ru:City or RUScat_ru:StreetHouse or RUScat_ru:House or RUScat_ru:Room">, </xsl:if>
			<xsl:apply-templates select="RUScat_ru:AddressText"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:OKTMO or RUScat_ru:OKATO or RUScat_ru:TerritoryCode">
			<xsl:text> (</xsl:text>
			<xsl:if test="RUScat_ru:OKTMO">ОКТМО: <xsl:apply-templates select="RUScat_ru:OKTMO"/>
			</xsl:if>
			<xsl:if test="RUScat_ru:OKATO"> ОКАТО: <xsl:apply-templates select="RUScat_ru:OKATO"/>
			</xsl:if>
			<xsl:if test="RUScat_ru:TerritoryCode"> Код единицы административно-территориального деления: <xsl:apply-templates select="RUScat_ru:TerritoryCode"/>
			</xsl:if>
			<xsl:if test="RUScat_ru:KLADR"> Код КЛАДР: <xsl:apply-templates select="RUScat_ru:KLADR"/>
			</xsl:if>
			<xsl:text>)</xsl:text>
		</xsl:if>
		<br/>
	</xsl:template>
	<xsl:template match="RUScat_ru:IdentityCard">
		<span class="header">Документ, удостоверяющий личность:</span>
		<br/>
		<xsl:if test="RUScat_ru:IdentityCardCode or RUScat_ru:FullIdentityCardName">
			(<xsl:apply-templates select="RUScat_ru:IdentityCardCode"/>
			<xsl:if test="RUScat_ru:FullIdentityCardName">&#160;<xsl:apply-templates select="RUScat_ru:FullIdentityCardName"/>
			</xsl:if>)
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardName">
			<xsl:text> </xsl:text>
			<xsl:apply-templates select="RUScat_ru:IdentityCardName"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardSeries">
			<xsl:text>серия </xsl:text>
			<xsl:apply-templates select="RUScat_ru:IdentityCardSeries"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardNumber">
			<xsl:text>№ </xsl:text>
			<xsl:apply-templates select="RUScat_ru:IdentityCardNumber"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardDate or RUScat_ru:OrganizationName or RUScat_ru:IssuerCode">выдан </xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardDate">
			<xsl:apply-templates select="RUScat_ru:IdentityCardDate" mode="russian_date"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:OrganizationName or RUScat_ru:IssuerCode">
			&#160;<xsl:apply-templates select="RUScat_ru:OrganizationName"/>
			<xsl:if test="RUScat_ru:IssuerCode"> код подразделения: <xsl:apply-templates select="RUScat_ru:IssuerCode"/>
			</xsl:if>
		</xsl:if>
		<xsl:if test="RUScat_ru:AuthorityId">&#160;ID органа гос.власти: <xsl:apply-templates select="RUScat_ru:AuthorityId"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:CountryCode">&#160;код страны: <xsl:apply-templates select="RUScat_ru:CountryCode"/>
		</xsl:if>
		<br/>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:ContactType -->
	<xsl:template match="RUScat_ru:Contact">
		<span class="header">Контактные данные:</span>
		<br/>
		<xsl:if test="cat_ru:Phone or cat_ru:Telex">
			<span>тел. / телекс: 
			<xsl:for-each select="cat_ru:Phone">
					<xsl:apply-templates select="."/>
					<xsl:if test="position()!=last()">, </xsl:if>
				</xsl:for-each>
				<xsl:if test="cat_ru:Telex"> / <xsl:apply-templates select="cat_ru:Telex"/>
				</xsl:if>
			</span>
		</xsl:if>
		<xsl:if test="cat_ru:Fax">
			<span> факс: <xsl:apply-templates select="cat_ru:Fax"/>
			</span>
		</xsl:if>
		<xsl:if test="cat_ru:E_mail">
			<span> эл.почта: 
				<xsl:for-each select="cat_ru:E_mail">
					<xsl:apply-templates select="."/>
					<xsl:if test="position()!=last()">, </xsl:if>
				</xsl:for-each>
			</span>
		</xsl:if>
	</xsl:template>
	<xsl:template match="trndrg:Count">
		<xsl:apply-templates select="cat_ru:GoodsQuantity"/>&#160;
      <xsl:apply-templates select="cat_ru:MeasureUnitQualifierName"/>
		<xsl:if test="cat_ru:MeasureUnitQualifierCode">
		(код <xsl:apply-templates select="cat_ru:MeasureUnitQualifierCode"/>)
	</xsl:if>
	</xsl:template>
</xsl:stylesheet>
