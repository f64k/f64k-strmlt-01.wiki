<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:cords="urn:customs.ru:Information:SQDocuments:ContentOfReferenceDataStatus:5.24.0">
	<!-- Шаблон для типа ContentOfReferenceDataStatusType -->
	<xsl:template match="cords:ContentOfReferenceDataStatus">
		<html>
			<head>
				<style>
									body {
									background: #cccccc;
									}

									div
									{
									white-space: nowrap;
									}

									div.page {
									width: 190mm;
									margin: 10px auto;
									margin-top: 6pt;
									margin-bottom: 6pt;
									padding: 10mm;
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
									border: 1px solid gray;
									}

									.graph {
									font-family: Arial;
									font-size: 10pt;
									}

									.value
									{
									border-bottom: solid 1px black;
									}

									div.title, tr.title td { font-weight:bold;  }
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
				<div class="page">
					<table class="w190">
						<tbody>
							<tr>
								<td align="center" class="graphMain">
									<font size="4">
										<b>Состояние актуализации справочных данных</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<!--table class="w190">
						<tr>
							<td class="annot graphMain" style="width:50%">Уникальный идентификатор документа</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="cat_ru:DocumentID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="cat_ru:RefDocumentID">
						<table class="w190">
							<tr>
								<td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="cat_ru:RefDocumentID"/>
								</td>
							</tr>
						</table>
					</xsl:if-->
					<br/>
					<table class="w190">
						<tr>
							<td class="annot graphMain" style="width:50%">Идентификатор из реестра нормативно-справочной информации Евразийского экономического союза</td>
							<td class="value graphMain" style="width:50%"><xsl:apply-templates select="cords:ReferenceDataId"/></td>
						</tr>
					</table>
					<xsl:if test="cords:UpdateDateTime">
						<table class="w190">
							<tr>
								<td class="annot graphMain" style="width:50%">Дата и время актуализации справочных данных</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="cords:UpdateDateTime" mode="russian_date_time"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<div class="title marg-top">Дополнительные технологические реквизиты электронного документа (сведений)</div>
					<xsl:apply-templates select="cords:EECEDocHeaderAddInfo"/>
					<xsl:if test="cords:EAEUDocDetails">
						<div class="title marg-top">Сведения об акте органа Союза</div>
						<xsl:apply-templates select="cords:EAEUDocDetails"/>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа cords:EAEUDocDetailsType -->
	<xsl:template match="cords:EAEUDocDetails">
		<xsl:if test="cords:EAEUDocKindCode or cords:EAEUDocName or cords:EAEUDocId or cords:EAEUDocCreationDate">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование акта</td>
					<td class="value graphMain" style="width:50%">
						<xsl:if test="cords:EAEUDocKindCode">
							<xsl:text>(</xsl:text>
							<xsl:apply-templates select="cords:EAEUDocKindCode"/>
							<xsl:text>) </xsl:text>
						</xsl:if>
						<xsl:if test="cords:EAEUDocName">
							<xsl:apply-templates select="cords:EAEUDocName"/>
							<xsl:text> </xsl:text>
						</xsl:if>
						<xsl:if test="cords:EAEUDocId">
							<xsl:text>№ </xsl:text>
							<xsl:apply-templates select="cords:EAEUDocId"/>
							<xsl:text> </xsl:text>
						</xsl:if>
						<xsl:if test="cords:EAEUDocCreationDate">
							<xsl:text>от </xsl:text>
							<xsl:apply-templates select="cords:EAEUDocCreationDate" mode="russian_date"/>
						</xsl:if>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cords:EAEUDocEffectiveDate or cords:EAEUDocValidityDate">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Период действия акта</td>
					<td class="value graphMain" style="width:50%">
						<xsl:if test="cords:EAEUDocEffectiveDate">
							<xsl:text>с </xsl:text>
							<xsl:apply-templates select="cords:EAEUDocEffectiveDate" mode="russian_date"/>
							<xsl:text> </xsl:text>
						</xsl:if>
						<xsl:if test="cords:EAEUDocValidityDate">
							<xsl:text>по </xsl:text>
								<xsl:apply-templates select="cords:EAEUDocValidityDate" mode="russian_date"/>
							<xsl:text> </xsl:text>
						</xsl:if>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cords:DescriptionText">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Описание акта</td>
					<td class="value graphMain" style="width:50%"><xsl:apply-templates select="cords:DescriptionText"/></td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="cords:EAEUDocIssuerId or cords:EAEUDocIssuerName">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Орган Союза, принявший акт</td>
					<td class="value graphMain" style="width:50%">
						<xsl:if test="cords:EAEUDocIssuerId">(<xsl:apply-templates select="cords:EAEUDocIssuerId"/>) </xsl:if>
						<xsl:if test="cords:EAEUDocIssuerName"><xsl:apply-templates select="cords:EAEUDocIssuerName"/></xsl:if>
					</td>
				</tr>
			</table>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:EECEDocHeaderAddInfoType -->
	<xsl:template match="cords:EECEDocHeaderAddInfo">
		<xsl:if test="RUScat_ru:InfEnvelopeCode">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Кодовое обозначение сообщения общего процесса</td>
					<td class="value graphMain" style="width:50%"><xsl:apply-templates select="RUScat_ru:InfEnvelopeCode"/></td>
				</tr>
			</table>
		</xsl:if>
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Кодовое обозначение электронного документа (сведений) в соответствии с реестром структур электронных документов и сведений</td>
				<td class="value graphMain" style="width:50%"><xsl:apply-templates select="RUScat_ru:EDocCode"/></td>
			</tr>
		</table>
		<table class="w190">
			<tr>
				<td class="annot graphMain" style="width:50%">Дата и время создания электронного документа (сведений)</td>
				<td class="value graphMain" style="width:50%">
					<xsl:apply-templates select="RUScat_ru:EDocDateTime" mode="russian_date_time"/>
				</td>
			</tr>
		</table>
		<xsl:if test="RUScat_ru:LanguageCode">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Кодовое обозначение языка</td>
					<td class="value graphMain" style="width:50%"><xsl:apply-templates select="RUScat_ru:LanguageCode"/></td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="RUScat_ru:SourceCountryCode">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код страны - отправителя сообщения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="RUScat_ru:SourceCountryCode"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="RUScat_ru:DestinationCountryCode">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код страны - получателя сообщения</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="RUScat_ru:DestinationCountryCode"/>
					</td>
				</tr>
			</table>
		</xsl:if>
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
	
	<xsl:template match="//*[local-name()='ContentOfReferenceDataStatus']//*" priority="-1">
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
	<xsl:template match="*" mode="time">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:value-of select="substring(., 1, 8)"/>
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
