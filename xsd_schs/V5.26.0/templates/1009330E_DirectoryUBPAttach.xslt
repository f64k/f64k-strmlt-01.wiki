<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:dua="urn:customs.ru:Information:SQDocuments:DirectoryUBPAttach:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0">
	<!-- Шаблон для типа DirectoryUBPAttachType -->
	<xsl:template match="dua:DirectoryUBPAttach">
		<xsl:param name="w" select="190" />
		<html>
			<head>
				<style>
					body
					{background: #cccccc;}

					div
					{white-space: normal;}

					div.page
					{margin: 10px auto;
					margin-top: 6pt;
					margin-bottom: 6pt;
					padding: 10mm 10mm 10mm 20mm;
					background: #ffffff;
					border: solid 1pt #000000;}

					.marg-top
					{margin-top:5mm;}

					table
					{width: 100%;
					border: 0;
					empty-cells: show;
					border-collapse: collapse;
					margin-top: 1px;}

					table.border tr td
					{border: 1px solid windowtext;}

					.value
					{border-bottom: solid 1px black;
					font-family: Arial;
					font-size: 11pt;
					font-style: italic;}

					.annot
					{font-family: Arial;
					font-size: 11pt;}

					.title
					{font-weight:bold;
					font-family: Arial;
					font-size: 11pt;}

					tr.title td
					{font-weight:bold;
					font-family: Arial;
					font-size: 9pt;}

					.bordered
					{border-collapse: collapse;}

					td.bordered
					{border: solid 1px windowtext;}

					td.graphMain
					{vertical-align:top;}

					td.value.graphMain
					{vertical-align:bottom;}
				</style>
			</head>
			<body>
				<div class="page" style="width: {$w}mm;">
					<table>
						<tbody>
							<tr>
								<td align="center" class="title">
									<font size="4">
										<b>Справочник Участников бюджетного процесса (УБП)</b>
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
								<xsl:apply-templates select="cat_ru:DocumentID" />
							</td>
						</tr>
					</table>
					<xsl:if test="cat_ru:RefDocumentID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="cat_ru:RefDocumentID" />
								</td>
							</tr>
						</table>
					</xsl:if>
					<div class="title marg-top">Нормативно-справочная информация об участнике-получателе средств</div>
					<table class="bordered">
						<tbody>
							<tr class="title" align="center">
								<td class="graphMain bordered" rowspan="2">Наименование организации</td>
								<td class="graphMain bordered" rowspan="2">ИНН организации</td>
								<td class="graphMain bordered" rowspan="2">КПП организации</td>
								<td class="graphMain bordered" rowspan="2">Код Главы по бюджетной классификации</td>
								<td class="graphMain bordered" rowspan="2">Код статуса организации</td>
								<td class="graphMain bordered" rowspan="2">Дата и время обновления справочника</td>
								<td class="graphMain bordered" rowspan="2">Перечень КБК</td>
								<td class="graphMain bordered" colspan="5">Перечень реквизитов счетов организации</td>
							</tr>
							<tr class="title" align="center">
								<td class="graphMain bordered">Номер казначейского счета или номер счета получателя средств в банке получателя</td>
								<td class="graphMain bordered">БИК ТОФК, структурного подразделения кредитной организации или подразделения Банка России, в котором открыт счет</td>
								<td class="graphMain bordered">Номер единого казначейского счета или номер корреспондентского счета кредитной организации, открытый в подразделении Банка России</td>
								<td class="graphMain bordered">Статус казначейского счета</td>
								<td class="graphMain bordered">Дата вступления изменений в силу</td>
							</tr>
							<xsl:for-each select="dua:PayeeNSIInfo">
								<xsl:apply-templates select=".">
									<xsl:with-param name="wdth" select="$w" />
								</xsl:apply-templates>
							</xsl:for-each>
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>

	<!-- Шаблон для типа dua:OrgAccountType -->
	<xsl:template match="dua:OrgAccountlist/dua:OrgAccount">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="dua:AccountNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="dua:BIK"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="dua:CorrespondentBankAccount"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="dua:Status"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="dua:DateIn"/>
				</td>
			</tr>
		</div>
	</xsl:template>

	<!-- Шаблон для типа dua:PayeeNSIInfoType -->
	<xsl:template match="dua:PayeeNSIInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<xsl:variable name="org_acc" select="count(dua:OrgAccountlist/dua:OrgAccount)"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered" rowspan="{$org_acc}">
					<xsl:apply-templates select="dua:Name"/>
				</td>
				<td class="graphMain bordered" rowspan="{$org_acc}">
					<xsl:apply-templates select="dua:INN"/>
				</td>
				<td class="graphMain bordered" rowspan="{$org_acc}">
					<xsl:apply-templates select="dua:KPP"/>
				</td>
				<td class="graphMain bordered" rowspan="{$org_acc}">
					<xsl:apply-templates select="dua:KBKGlavaCode"/>
				</td>
				<td class="graphMain bordered" rowspan="{$org_acc}">
					<xsl:apply-templates select="dua:OrgStatus" mode="translate_number"/>
				</td>
				<td class="graphMain bordered" rowspan="{$org_acc}">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="dua:UpdateDate"/>
					</xsl:call-template>
					<xsl:text> </xsl:text>
					<xsl:value-of select="substring(dua:UpdateDate, 12, 8)"/>
				</td>
				<td class="graphMain bordered" rowspan="{$org_acc}">
					<xsl:for-each select="dua:KBKlist/dua:KBK">
						<xsl:value-of select="."/>
							<xsl:if test="position()!=last()">
						<xsl:text>, </xsl:text>
					</xsl:if>
					</xsl:for-each>
				</td>
				<xsl:for-each select="dua:OrgAccountlist/dua:OrgAccount[position()=1]">
					<td class="graphMain bordered">
						<xsl:apply-templates select="dua:AccountNumber"/>
					</td>
					<td class="graphMain bordered">
						<xsl:apply-templates select="dua:BIK"/>
					</td>
					<td class="graphMain bordered">
						<xsl:apply-templates select="dua:CorrespondentBankAccount"/>
					</td>
					<td class="graphMain bordered">
						<xsl:apply-templates select="dua:Status"/>
					</td>
					<td class="graphMain bordered">
						<xsl:apply-templates select="dua:DateIn"/>
					</td>
				</xsl:for-each>
			</tr>
			<xsl:for-each select="dua:OrgAccountlist/dua:OrgAccount[position()!=1]">
				<tr>
					<td class="graphMain bordered">
						<xsl:apply-templates select="dua:AccountNumber"/>
					</td>
					<td class="graphMain bordered">
						<xsl:apply-templates select="dua:BIK"/>
					</td>
					<td class="graphMain bordered">
						<xsl:apply-templates select="dua:CorrespondentBankAccount"/>
					</td>
					<td class="graphMain bordered">
						<xsl:apply-templates select="dua:Status"/>
					</td>
					<td class="graphMain bordered">
						<xsl:apply-templates select="dua:DateIn"/>
					</td>
				</tr>
			</xsl:for-each>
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

	<xsl:template match="*" mode="translate_number">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="." />
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:value-of select="translate(.,'.', ',')" />
		</element>
	</xsl:template>
</xsl:stylesheet>