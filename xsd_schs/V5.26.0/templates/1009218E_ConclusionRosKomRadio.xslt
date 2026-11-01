<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:crskrad="urn:customs.ru:Information:SQDocuments:ConclusionRosKomRadio:5.24.0">
	<!-- Шаблон для типа ConclusionRosKomRadioType -->
	<xsl:template match="crskrad:ConclusionRosKomRadio">
		<xsl:param name="level" select="0"/>
		<xsl:param name="wdth" select="190"/>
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
                  table-layout: fixed;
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

                  .header
                  {
                  font-weight:bold;
                  font-family: Arial;
                  font-size: 13pt;
                  }

                  .title
                  {
                  /*font-weight:bold;*/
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
				<div class="page" style="width: {$wdth}mm;">
					<table>
						<tbody>
							<tr>
								<td align="center" class="header" width="100%">
                    Сведения о решении уполномоченного органа<br/>государства-члена на предложение о включении сведений<br/>в единый реестр радиоэлектронных средств и<br/>высокочастотных устройств
                </td>
							</tr>
						</tbody>
					</table>
					<br/>
					<!--table>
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
					</xsl:if-->
					<xsl:if test="crskrad:EECEDocHeaderAddInfo">
						<div class="title marg-top" style="width: 100%; min-width: {$wdth}mm; max-width: {$wdth}mm;">Дополнительные технологические реквизиты электронного документа (сведений):</div>
						<xsl:apply-templates select="crskrad:EECEDocHeaderAddInfo">
							<xsl:with-param name="level" select="$level+1"/>
							<xsl:with-param name="wdth" select="$wdth"/>
						</xsl:apply-templates>
						<br/>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Регистрационный номер предложения о включении сведений в единый реестр радиоэлектронных средств и высокочастотных устройств</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="crskrad:PropositionInclusionRadioElectronicDeviceId"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Код государства-члена Евразийского экономического союза, представившего решение о включении сведений в единый реестр радиоэлектронных средств и высокочастотных устройств</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="crskrad:CountryCode"/>
							</td>
						</tr>
					</table>
					<xsl:if test="crskrad:ImportPossibilityBelarusIndicator">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Признак, определяющий возможность ввоза радиоэлектронного средства или высокочастотного устройства на территорию Республики Беларусь физическими лицами для личного пользования</td>
								<td class="value graphMain" style="width:50%">
									<xsl:choose>
										<xsl:when test="crskrad:ImportPossibilityBelarusIndicator='true' or crskrad:ImportPossibilityBelarusIndicator='1'">
											<xsl:text>ввоз возможен</xsl:text>
										</xsl:when>
										<xsl:otherwise>
											<xsl:text>ввоз невозможен</xsl:text>
										</xsl:otherwise>
									</xsl:choose>
								</td>
							</tr>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Признак, определяющий согласие государства-члена с предложением о включении сведений о радиоэлектронном средстве или высокочастотном устройстве в единый реестр радиоэлектронных средств и высокочастотных устройств</td>
							<td class="value graphMain" style="width:50%">
								<xsl:choose>
									<xsl:when test="crskrad:ConclusionRadioElectronicDeviceRegisterAcceptIndicator='true' or crskrad:ConclusionRadioElectronicDeviceRegisterAcceptIndicator='1'">
										<xsl:text>согласие дано</xsl:text>
									</xsl:when>
									<xsl:otherwise>
										<xsl:text>согласие не дано</xsl:text>
									</xsl:otherwise>
								</xsl:choose>
							</td>
						</tr>
					</table>
					<xsl:if test="crskrad:NoteText">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дополнительный поясняющий текст</td>
								<td class="graphMain value" style="width:50%">
									<xsl:for-each select="crskrad:NoteText">
										<xsl:apply-templates select="."/>
									</xsl:for-each>
								</td>
							</tr>
						</table>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:EECEDocHeaderAddInfoType -->
	<xsl:template match="crskrad:EECEDocHeaderAddInfo">
		<xsl:param name="level" select="0"/>
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - $level*5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:{$level*5}mm;">
			<xsl:if test="RUScat_ru:InfEnvelopeCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение сообщения общего процесса</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:InfEnvelopeCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Кодовое обозначение электронного документа (сведений) в соответствии с реестром структур электронных документов и сведений</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="RUScat_ru:EDocCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата и время создания электронного документа (сведений)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="RUScat_ru:EDocDateTime" mode="russian_date_time"/>
					</td>
				</tr>
			</table>
			<xsl:if test="RUScat_ru:LanguageCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Кодовое обозначение языка</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:LanguageCode"/>
						</td>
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
				<xsl:text>   </xsl:text>
				<xsl:value-of select="substring($dateIn,12,8)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	
	<xsl:template match="//*[local-name()='ConclusionRosKomRadio']//*" priority="-1">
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
