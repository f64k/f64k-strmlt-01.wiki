<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:dngwst="urn:customs.ru:Information:SQDocuments:RosPrirodDangerousWaste:5.24.0" xmlns:fo="http://www.w3.org/1999/XSL/Format" xmlns:sq_cat="urn:customs.ru:Information:SQDocuments:SQCommonAgregateTypesCust:5.24.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0">
	<xsl:output doctype-public="-//W3C//DTD XHTML 1.0 Strict//EN" doctype-system="http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd" encoding="utf-8" indent="yes" media-type="text/html" method="html" omit-xml-declaration="yes" version="1.0"/>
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
	<xsl:template match="dngwst:RosPrirodDangerousWaste">
		<html>
			<head>
				<meta content="text/html; charset=UTF-8" http-equiv="Content-Type"/>
				<title>Заключение (разрешительный документ) на ввоз и (или) вывоз опасных отходов</title>
				<style type="text/css">
				body {
					background: #cccccc;
					font-family: Arial;					
				}

				div.page {
					width: 180mm;
					max-width: 180mm;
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
					max-width: 267mm;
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
					font-size: 10pt;
					vertical-align:top;
				}

				th {
					border: 1px solid gray;
				}
			</style>
			</head>
			<body>
				<div class="page">
					<h2>Заключение (разрешительный документ) на ввоз и (или) вывоз опасных отходов</h2>
					<p class="remark">
						<xsl:choose>
							<xsl:when test="dngwst:IsCanceled='true' or dngwst:IsCanceled='t' or dngwst:IsCanceled='1' ">Документ не действителен</xsl:when>
							<xsl:otherwise>Документ действителен</xsl:otherwise>
						</xsl:choose>
					</p>
					<div style="margin-bottom: 15px;">
						<span class="header">Id документа</span>
						<span>
							<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
							<xsl:value-of select="dngwst:DocumentId"/>
						</span>
					</div>
					<div style="margin-bottom: 15px;">
						<span class="header">Заключение</span>
						<br/>
						<xsl:apply-templates select="dngwst:Conclusion"/>
					</div>
					<div style="margin-bottom: 15px;">
						<span class="header">Получатель заключения</span>
						<br/>
						<xsl:apply-templates select="dngwst:Receiver"/>
					</div>
					<xsl:if test="dngwst:Object">
						<div class="header">Перечень отходов</div>
						<table border="1" width="100%" style="word-break: break-all">
							<col width="30%" valign="top"/>
							<col width="10%" valign="top"/>
							<col width="10%" valign="top"/>
							<col width="10%" valign="top"/>
							<col width="10%" valign="top"/>
							<col width="10%" valign="top"/>
							<col width="10%" valign="top"/>
							<col width="10%" valign="top"/>
							<tbody>
								<tr>
									<xsl:if test="dngwst:Object/dngwst:Name">
										<th>Наименование</th>
									</xsl:if>
									<xsl:if test="dngwst:Object/dngwst:TNVED">
										<th>Код<br/>ТН ВЭД<br/>ЕАЭС</th>
									</xsl:if>
									<xsl:if test="dngwst:Object/dngwst:Numeric">
										<th>Номер<br/>позиции</th>
									</xsl:if>
									<xsl:if test="dngwst:Object/dngwst:FKKO">
										<th>Код<br/>ФККО</th>
									</xsl:if>
									<xsl:if test="dngwst:Object/dngwst:ExportCountry">
										<th>Экспортер</th>
									</xsl:if>
									<xsl:if test="dngwst:Object/dngwst:ImportCountry">
										<th>Импортер</th>
									</xsl:if>
									<xsl:if test="dngwst:Object/dngwst:Count">
										<th>Коли-<br/>чество</th>
									</xsl:if>
									<xsl:if test="dngwst:Object/dngwst:Contract">
										<th>Контракт</th>
									</xsl:if>
								</tr>
								<xsl:for-each select="dngwst:Object">
									<tr>
										<xsl:if test="../dngwst:Object/dngwst:Name">
											<td>
												<xsl:for-each select="dngwst:Name">
													<xsl:value-of select="."/>
													<xsl:text disable-output-escaping="yes">&amp;nbsp</xsl:text>
												</xsl:for-each>
											</td>
										</xsl:if>
										<xsl:if test="../dngwst:Object/dngwst:TNVED">
											<td>
												<xsl:value-of select="dngwst:TNVED"/>
											</td>
										</xsl:if>
										<xsl:if test="../dngwst:Object/dngwst:Numeric">
											<td>
												<xsl:value-of select="dngwst:Numeric"/>
											</td>
										</xsl:if>
										<xsl:if test="../dngwst:Object/dngwst:FKKO">
											<td>
												<xsl:value-of select="dngwst:FKKO"/>
											</td>
										</xsl:if>
										<xsl:if test="../dngwst:Object/dngwst:ExportCountry">
											<td>
												<xsl:value-of select="dngwst:ExportCountry"/>
											</td>
										</xsl:if>
										<xsl:if test="../dngwst:Object/dngwst:ImportCountry">
											<td>
												<xsl:value-of select="dngwst:ImportCountry"/>
											</td>
										</xsl:if>
										<xsl:if test="../dngwst:Object/dngwst:Count">
											<td>
												<xsl:apply-templates select="dngwst:Count"/>
											</td>
										</xsl:if>
										<xsl:if test="../dngwst:Object/dngwst:Contract">
											<td>
												<xsl:apply-templates select="dngwst:Contract"/>
											</td>
										</xsl:if>
									</tr>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
					<div style="margin-bottom: 15px;">
						<span class="header">Номер бланка</span>
						<br/>
						<xsl:value-of select="dngwst:BlankNumber"/>
					</div>
					<div style="margin-bottom: 15px;">
						<span class="header">Особые условия</span>
						<br/>
						<xsl:apply-templates select="dngwst:SpecialConditions"/>
					</div>
					<xsl:apply-templates select="dngwst:AuthorizedPerson"/>
				</div>
			</body>
		</html>
	</xsl:template>
	<xsl:template match="dngwst:Conclusion | dngwst:Contract">
		<span>
			<xsl:value-of select="cat_ru:PrDocumentName"/>
			<xsl:if test="cat_ru:PrDocumentDate">
				<xsl:text> от </xsl:text>
				<xsl:call-template name="russian_date">
					<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
				</xsl:call-template>
				<xsl:text> г. </xsl:text>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentNumber">
				<xsl:text> № </xsl:text>
				<xsl:value-of select="cat_ru:PrDocumentNumber"/>
			</xsl:if>
			<br/>
		</span>
		<br/>
		<xsl:if test="sq_cat:DateTo">
			<span>Документ действителен до </span>
			<xsl:call-template name="date_time">
				<xsl:with-param name="dateTimeIn" select="sq_cat:DateTo"/>
			</xsl:call-template>
			<br/>
		</xsl:if>
		<!--xsl:if test="sq_cat:ConclusionType">
         <span>
			Тип заключения: 
			<xsl:value-of select="sq_cat:ConclusionType"/>
         </span>
      </xsl:if-->
	</xsl:template>
	<xsl:template match="dngwst:Receiver">
		<xsl:if test="cat_ru:OrganizationLanguage">
		Язык заполнения: 
		<xsl:value-of select="cat_ru:OrganizationLanguage"/>
			<br/>
		</xsl:if>
		<xsl:value-of select="cat_ru:OrganizationName"/>
		<xsl:if test="cat_ru:ShortName">
			<xsl:if test="cat_ru:OrganizationName">(</xsl:if>
			<xsl:value-of select="cat_ru:ShortName"/>
			<xsl:if test="cat_ru:OrganizationName">)</xsl:if>
		</xsl:if>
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
			<br/>
		Код страны:
		<xsl:value-of select="RUScat_ru:CountryA2Code"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:BusinessEntityTypeCode">
			<br/>
			<xsl:apply-templates select="RUScat_ru:BusinessEntityTypeCode"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:BusinessEntityTypeName">
			<br/>
		Наименование ОПФ:
		<xsl:value-of select="RUScat_ru:BusinessEntityTypeName"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:UITN">
			<br/>
		УИТН:
			<xsl:apply-templates select="RUScat_ru:UITN"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:PersonId">
			<br/>
		УИ ФЛ:
		<xsl:value-of select="RUScat_ru:PersonId"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:SubjectAddressDetails">
			<br/>
			<span class="header">Адрес:</span>
			<br/>
			<xsl:for-each select="RUScat_ru:SubjectAddressDetails">
				<xsl:apply-templates select="."/>
				<br/>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCard">
			<xsl:apply-templates select="RUScat_ru:IdentityCard"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:RUAddressType -->
	<xsl:template match="RUScat_ru:SubjectAddressDetails">
		<xsl:choose>
			<xsl:when test="RUScat_ru:AddressText">
				<xsl:if test="RUScat_ru:AddressKindCode">
					<xsl:choose>
						<xsl:when test="RUScat_ru:AddressKindCode='1'">Адрес регистрации: </xsl:when>
						<xsl:when test="RUScat_ru:AddressKindCode='2'">Фактический адрес: </xsl:when>
						<xsl:when test="RUScat_ru:AddressKindCode='3'">Почтовый адрес: </xsl:when>
						<xsl:otherwise>(код вида адреса: <xsl:value-of select="RUScat_ru:AddressKindCode"/>) </xsl:otherwise>
					</xsl:choose>
				</xsl:if>
				<xsl:value-of select="RUScat_ru:AddressText"/>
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
	<xsl:template match="cat_ru:RFOrganizationFeatures">
		<xsl:if test="cat_ru:OGRN">
			<span>ОГРН: <xsl:value-of select="cat_ru:OGRN"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:if test="cat_ru:INN">
			<span>ИНН: <xsl:value-of select="cat_ru:INN"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:if test="cat_ru:KPP">
			<span>	КПП: <xsl:value-of select="cat_ru:KPP"/>
			</span>
			<br/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="cat_ru:RBOrganizationFeatures">
		<xsl:if test="cat_ru:UNP">
			<span>УНП: <xsl:value-of select="cat_ru:UNP"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:if test="cat_ru:RBIdentificationNumber">
			<span>Идентификационный номер: <xsl:value-of select="cat_ru:RBIdentificationNumber"/>
			</span>
			<br/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="cat_ru:RKOrganizationFeatures">
		<xsl:if test="cat_ru:BIN">
			<span>БИН: <xsl:value-of select="cat_ru:BIN"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:if test="cat_ru:IIN">
			<span>ИИН: <xsl:value-of select="cat_ru:IIN"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:for-each select="cat_ru:ITN">
			<span>	
			ИТН: 
			<xsl:value-of select="cat_ru:CategoryCode"/>/<xsl:value-of select="cat_ru:KATOCode"/>/<xsl:value-of select="cat_ru:RNN"/>
				<xsl:if test="cat_ru:ITNReserv">/<xsl:value-of select="cat_ru:ITNReserv"/>
				</xsl:if>
			</span>
			<br/>
		</xsl:for-each>
	</xsl:template>
	<xsl:template match="RUScat_ru:IdentityCard">
		<span class="header">Документ, удостоверяющий личность:</span>
		<br/>
		<xsl:if test="RUScat_ru:IdentityCardCode or RUScat_ru:FullIdentityCardName">
			(<xsl:value-of select="RUScat_ru:IdentityCardCode"/>
			<xsl:if test="RUScat_ru:FullIdentityCardName">&#160;<xsl:value-of select="RUScat_ru:FullIdentityCardName"/>
			</xsl:if>)
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardName">
			<xsl:text> </xsl:text>
			<xsl:value-of select="RUScat_ru:IdentityCardName"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardSeries">
			<xsl:text>серия </xsl:text>
			<xsl:value-of select="RUScat_ru:IdentityCardSeries"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardNumber">
			<xsl:text>№ </xsl:text>
			<xsl:value-of select="RUScat_ru:IdentityCardNumber"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardDate or RUScat_ru:OrganizationName or RUScat_ru:IssuerCode">выдан </xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardDate">
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="RUScat_ru:IdentityCardDate"/>
			</xsl:call-template>
		</xsl:if>
		<xsl:if test="RUScat_ru:OrganizationName or RUScat_ru:IssuerCode">
			&#160;<xsl:value-of select="RUScat_ru:OrganizationName"/>
			<xsl:if test="RUScat_ru:IssuerCode"> код подразделения: <xsl:value-of select="RUScat_ru:IssuerCode"/>
			</xsl:if>
		</xsl:if>
		<xsl:if test="RUScat_ru:AuthorityId">&#160;ID органа гос.власти: <xsl:value-of select="RUScat_ru:AuthorityId"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:CountryCode">&#160;код страны: <xsl:value-of select="RUScat_ru:CountryCode"/>
		</xsl:if>
		<br/>
	</xsl:template>
	<xsl:template match="dngwst:AuthorizedPerson">
		<br/>
	Уполномоченное должностное лицо, подписавшее заключение: 
	<span style="text-decoration:underline">
			<xsl:value-of select="."/>
		</span>
	</xsl:template>
	<xsl:template match="RUScat_ru:BusinessEntityTypeCode">Код ОПФ: <xsl:value-of select="RUScat_ru:UnifiedCode"/>
		<xsl:if test="RUScat_ru:CodeListId"> (по справ. <xsl:value-of select="RUScat_ru:CodeListId"/>)</xsl:if>
	</xsl:template>
	<xsl:template match="RUScat_ru:UITN">
		<xsl:value-of select="RUScat_ru:UITNCode"/>
		<xsl:if test="RUScat_ru:CountryCode">&#160;(<xsl:value-of select="RUScat_ru:CountryCode"/>)</xsl:if>
	</xsl:template>
	<xsl:template match="dngwst:Count">
		<xsl:value-of select="cat_ru:GoodsQuantity"/>
		<xsl:value-of select="cat_ru:MeasureUnitQualifierName"/>
		<xsl:if test="cat_ru:MeasureUnitQualifierCode">
		(код <xsl:value-of select="cat_ru:MeasureUnitQualifierCode"/>)
	</xsl:if>
	</xsl:template>
</xsl:stylesheet>
