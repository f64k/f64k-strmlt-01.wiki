<?xml version="1.0" encoding="UTF-8"?>
<!--xmlns:msxsl="urn:schemas-microsoft-com:xslt"-->
<xsl:stylesheet version="1.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:rzdmed="urn:customs.ru:Information:SQDocuments:RZNMedizd:5.24.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0">
	<xsl:output doctype-public="-//W3C//DTD XHTML 1.0 Strict//EN" doctype-system="http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd" encoding="utf-8" indent="yes" media-type="text/html" method="html" omit-xml-declaration="yes" version="1.0"/>
	<xsl:template match="//*[local-name()='RZNMedizd']//*" priority="-1">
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
					<xsl:when test="position()=last()"><xsl:value-of select="concat($name,'[',$pos,']')"/></xsl:when>
					<xsl:otherwise><xsl:value-of select="concat($name,'[',$pos,']','/')"/></xsl:otherwise>
				</xsl:choose>
			</xsl:for-each>
		</xsl:variable>
		<xsl:value-of select="$xpath"/>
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
	<xsl:template match="rzdmed:RZNMedizd">
		<html>
			<head>
				<meta content="text/html; charset=UTF-8" http-equiv="Content-Type"/>
				<title>Регистрационное удостоверение</title>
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
					/*padding-left: 20mm;*/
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
				
				.title {
					font-weight: bold;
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
					/*border: 1px solid gray;
					font-family: Arial;*/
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
					<h2>
						<xsl:choose>
							<xsl:when test="rzdmed:Registration/cat_ru:PrDocumentName">
								<xsl:apply-templates select="rzdmed:Registration/cat_ru:PrDocumentName"/>
							</xsl:when>
							<xsl:otherwise>РЕГИСТРАЦИОННОЕ УДОСТОВЕРЕНИЕ<br/>НА МЕДИЦИНСКОЕ ИЗДЕЛИЕ</xsl:otherwise>
						</xsl:choose>
						<br/>
						<xsl:if test="rzdmed:Registration/cat_ru:PrDocumentNumber">
						№ <xsl:apply-templates select="rzdmed:Registration/cat_ru:PrDocumentNumber"/>
						</xsl:if>
					</h2>
					<xsl:if test="rzdmed:Registration/cat_ru:PrDocumentDate">
						<br/>
						<b>
						<xsl:variable name="xpath_PrDocumentDate">
							<xsl:call-template name="get_xpath">
								<xsl:with-param name="node" select="rzdmed:Registration/cat_ru:PrDocumentDate"/>
							</xsl:call-template>
						</xsl:variable>
						<element xml_node="{$xpath_PrDocumentDate}">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="rzdmed:Registration/cat_ru:PrDocumentDate"/>
							</xsl:call-template>
						</element>
						</b>
					</xsl:if>
					<xsl:if test="rzdmed:Registration/rzdmed:ExpirationDate">
						<br/>Действителен до 
						<xsl:variable name="xpath_ExpirationDate">
							<xsl:call-template name="get_xpath">
								<xsl:with-param name="node" select="rzdmed:Registration/rzdmed:ExpirationDate"/>
							</xsl:call-template>
						</xsl:variable>
						<element xml_node="{$xpath_ExpirationDate}">
							<xsl:call-template name="date_time">
								<xsl:with-param name="dateTimeIn" select="rzdmed:Registration/rzdmed:ExpirationDate"/>
							</xsl:call-template>
						</element>
					</xsl:if>
					<br/>
					<br/>Настоящее регистрационное удостоверение выдано<br/>
					<xsl:apply-templates select="rzdmed:ApplicantOrg"/>
					<br/>
					<span>и подтверждает, что медицинское изделие</span>
					<br/>
					<xsl:apply-templates select="rzdmed:GoodsDescription"/>
					<br/>
					<span>соответствующее регистрационному досье № 40354 от 16.11.2012</span>
					<br/>
					<br/>
					<br/>
					<br/>
					<span>В соответствии с приказом Росздравнадзора от 05 июня 2013 года № 2246-Пр/13 допущено к обращению на территории Российской Федерации.</span>
					<br/>
					<br/>
					<br/>
					<br/>
					<xsl:if test="rzdmed:Application">Cм. приложение.</xsl:if>
				</div>
				<div class="page">
					<h2>ПРИЛОЖЕНИЕ</h2>
					<table>
						<tr>
							<td style="width: 30%">Идентификатор документа по БД РД</td>
							<td style="border-bottom: 1px solid gray">
								<xsl:apply-templates select="rzdmed:BDRDID"/>
							</td>
						</tr>
					</table>
					<br/>
					<xsl:for-each select="rzdmed:Application">
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</div>
			</body>
		</html>
	</xsl:template>
	<xsl:template match="rzdmed:Registration">
		<span>
			<xsl:apply-templates select="cat_ru:PrDocumentName"/>
			<xsl:if test="cat_ru:PrDocumentNumber"> № <xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
			</xsl:if>
			<xsl:if test="cat_ru:PrDocumentDate"> от 
				<xsl:variable name="xpath_PrDocumentDate">
					<xsl:call-template name="get_xpath">
						<xsl:with-param name="node" select="cat_ru:PrDocumentDate"/>
					</xsl:call-template>
				</xsl:variable>
				<element xml_node="{$xpath_PrDocumentDate}">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
					</xsl:call-template>
				</element>
			</xsl:if>
		</span>
		<br/>
		<xsl:if test="rzdmed:ExpirationDate">
			<span>Действителен до </span>
				<xsl:variable name="xpath_ExpirationDate">
					<xsl:call-template name="get_xpath">
						<xsl:with-param name="node" select="rzdmed:Registration/rzdmed:ExpirationDate"/>
					</xsl:call-template>
				</xsl:variable>
				<element xml_node="{$xpath_ExpirationDate}">
					<xsl:call-template name="date_time">
						<xsl:with-param name="dateTimeIn" select="rzdmed:ExpirationDate"/>
					</xsl:call-template>
				</element>
			<br/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="rzdmed:ApplicantOrg | rzdmed:Producer">
		<!--xsl:if test="rzdmed:OrganizationLanguage">
		Язык заполнения: 
		<xsl:value-of select="rzdmed:OrganizationLanguage"/>
         <br/>
      </xsl:if-->
		<span class="title">
			<xsl:for-each select="rzdmed:OrganizationName">
				<xsl:apply-templates select="."/>
			</xsl:for-each>
			<xsl:if test="rzdmed:ShortName">
				<xsl:if test="rzdmed:OrganizationName">(</xsl:if>
				<xsl:apply-templates select="rzdmed:ShortName"/>
				<xsl:if test="rzdmed:OrganizationName">)</xsl:if>
			</xsl:if>
			<xsl:choose>
				<xsl:when test="rzdmed:RFOrganizationFeatures">, 
				<xsl:apply-templates select="rzdmed:RFOrganizationFeatures"/>
				</xsl:when>
				<xsl:when test="rzdmed:RKOrganizationFeatures">, 
				<xsl:apply-templates select="rzdmed:RKOrganizationFeatures"/>
				</xsl:when>
				<xsl:when test="rzdmed:RBOrganizationFeatures">, 
				<xsl:apply-templates select="rzdmed:RBOrganizationFeatures"/>
				</xsl:when>
				<xsl:when test="rzdmed:KGOrganizationFeatures">
					<xsl:apply-templates select="cat_ru:KGOrganizationFeatures"/>
				</xsl:when>
				<xsl:when test="rzdmed:RAOrganizationFeatures">
					<xsl:apply-templates select="cat_ru:RAOrganizationFeatures"/>
				</xsl:when>
			</xsl:choose>
		</span>
		<xsl:if test="rzdmed:Address">
			<br/>
			<xsl:apply-templates select="rzdmed:Address"/>
		</xsl:if>
		<xsl:if test="rzdmed:IdentityCard">
			<br/>
			<xsl:apply-templates select="rzdmed:IdentityCard"/>
		</xsl:if>
		<!--xsl:if test="rzdmed:Id">
         <span>
			Внутренний идентификатор организации 
			<xsl:value-of select="rzdmed:Id"/>
         </span>
      </xsl:if-->
		<br/>
	</xsl:template>
	<xsl:template match="rzdmed:RFOrganizationFeatures">
		<xsl:if test="cat_ru:OGRN">ОГРН: <xsl:apply-templates select="cat_ru:OGRN"/>
		</xsl:if>
		<xsl:if test="cat_ru:INN"> ИНН: <xsl:apply-templates select="cat_ru:INN"/>
		</xsl:if>
		<xsl:if test="cat_ru:KPP"> КПП: <xsl:apply-templates select="cat_ru:KPP"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="rzdmed:RBOrganizationFeatures">
		<xsl:if test="cat_ru:UNP">УНП: <xsl:apply-templates select="cat_ru:UNP"/>
		</xsl:if>
		<xsl:if test="cat_ru:RBIdentificationNumber"> Идентификационный номер: <xsl:apply-templates select="cat_ru:RBIdentificationNumber"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="rzdmed:RKOrganizationFeatures">
		<xsl:if test="cat_ru:BIN">БИН: <xsl:apply-templates select="cat_ru:BIN"/>
		</xsl:if>
		<xsl:if test="cat_ru:IIN"> ИИН: <xsl:apply-templates select="cat_ru:IIN"/>
		</xsl:if>
		<xsl:for-each select="cat_ru:ITN">
			 ИТН: 
			<xsl:apply-templates select="cat_ru:CategoryCode"/>/
			<xsl:apply-templates select="cat_ru:KATOCode"/>/
			<xsl:apply-templates select="cat_ru:RNN"/>
			<xsl:if test="cat_ru:ITNReserv">/<xsl:apply-templates select="cat_ru:ITNReserv"/>
			</xsl:if>
		</xsl:for-each>
	</xsl:template>
	<xsl:template match="rzdmed:KGOrganizationFeatures">
		<xsl:if test="cat_ru:KGINN">ИНН/ПИН: <xsl:apply-templates select="cat_ru:KGINN"/>
		</xsl:if>
		<xsl:if test="cat_ru:KGOKPO"> ОКПО: <xsl:apply-templates select="cat_ru:KGOKPO"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="rzdmed:RAOrganizationFeatures">
		<xsl:if test="cat_ru:UNN">УНН: <xsl:apply-templates select="cat_ru:UNN"/>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceNumber"> НЗОУ: <xsl:apply-templates select="cat_ru:SocialServiceNumber"/>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceCertificate"> Номер справки об НЗОУ: 
			<xsl:apply-templates select="cat_ru:SocialServiceCertificate"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="rzdmed:Address">
		<span class="title">
			<xsl:for-each select="*">
				<xsl:choose>
					<xsl:when test="local-name()='CountryCode'">
						<xsl:if test="not(../cat_ru:CountryName)">
							<xsl:apply-templates select="."/>
						</xsl:if>
					</xsl:when>
					<xsl:otherwise>
						<xsl:apply-templates select="."/>
						<xsl:if test="local-name()='CountryName'">
							<xsl:if test="../cat_ru:CountryCode"> (<xsl:apply-templates select="../cat_ru:CountryCode"/>)</xsl:if>
						</xsl:if>
					</xsl:otherwise>
				</xsl:choose>
				<!--xsl:if test="position()!=last()">, </xsl:if-->
			</xsl:for-each>
		</span>
	</xsl:template>
	<xsl:template match="rzdmed:IdentityCard">
		<span class="title">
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
				<xsl:variable name="xpath_IdentityCardDate">
					<xsl:call-template name="get_xpath">
						<xsl:with-param name="node" select="RUScat_ru:IdentityCardDate"/>
					</xsl:call-template>
				</xsl:variable>
				<element xml_node="{$xpath_IdentityCardDate}">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="RUScat_ru:IdentityCardDate"/>
					</xsl:call-template>
				</element>
			</xsl:if>
			<xsl:if test="RUScat_ru:OrganizationName or RUScat_ru:IssuerCode">
			&#160;<xsl:apply-templates select="RUScat_ru:OrganizationName"/>
				<xsl:if test="RUScat_ru:IssuerCode"> код подразделения: <xsl:apply-templates select="RUScat_ru:IssuerCode"/>
				</xsl:if>
			</xsl:if>
			<xsl:if test="RUScat_ru:AuthorityId">&#160;идентификатор организации: <xsl:apply-templates select="RUScat_ru:AuthorityId"/>
			</xsl:if>
			<xsl:if test="RUScat_ru:CountryCode">&#160;код страны: <xsl:apply-templates select="RUScat_ru:CountryCode"/>
			</xsl:if>
		</span>
	</xsl:template>
	<xsl:template match="rzdmed:GoodsDescription">
		<span class="title">
			<xsl:for-each select="rzdmed:GoodsName">
				<xsl:apply-templates select="."/>
			</xsl:for-each>
		</span>
		<br/>
		<br/>
		<span>производства</span>
		<br/>
		<xsl:for-each select="rzdmed:Producer">
			<xsl:apply-templates select="."/>
			<br/>
		</xsl:for-each>
		<span>место производства</span>
		<br/>
		<xsl:for-each select="rzdmed:Producer/rzdmed:Address">
			<xsl:apply-templates select="."/>
			<br/>
		</xsl:for-each>
		<br/>
		<table>
			<tr>
				<td>класс потенциального риска <b>
						<xsl:apply-templates select="rzdmed:Class"/>
					</b>
				</td>
				<td align="right">ОКП <b>
						<xsl:apply-templates select="rzdmed:OKP"/>
					</b>
				</td>
			</tr>
		</table>
		<br/>
		<span>вид медицинского изделия </span>
		<b>
			<xsl:apply-templates select="rzdmed:Category"/>
		</b>
		<br/>
	</xsl:template>
	<xsl:template match="rzdmed:OKP | rzdmed:Category">
		<xsl:if test="rzdmed:Code">
			<xsl:apply-templates select="rzdmed:Code"/>
		</xsl:if>
		<xsl:if test="rzdmed:Description"> (<xsl:for-each select="rzdmed:Description">
				<xsl:apply-templates select="."/>
			</xsl:for-each>)</xsl:if>
	</xsl:template>
	<xsl:template match="rzdmed:Class">
		<xsl:if test="rzdmed:ClassId">
			<xsl:apply-templates select="rzdmed:ClassId"/>
		</xsl:if>
		<xsl:if test="rzdmed:Name"> (<xsl:apply-templates select="rzdmed:Name"/>)</xsl:if>
	</xsl:template>
</xsl:stylesheet>
