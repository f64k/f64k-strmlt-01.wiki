<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:pao="urn:customs.ru:Informational:ELSDocuments:ELSPersonalAccountOperations:5.27.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:els_agr="urn:customs.ru:Information:ELSDocuments:ELSAggregateTypes:5.27.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<!-- Шаблон для типа ELSPersonalAccountOperationsType -->
	<xsl:template match="pao:ELSPersonalAccountOperations">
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
										<b>Информация о движении средств по лицевым счета участников ВЭД</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br />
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
					<xsl:if test="cat_ru:INNSign">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">ИНН владельца МЧД</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="cat_ru:INNSign" />
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="cat_ru:MCD_ID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Единый регистрационный номер доверенности в формате МЧД</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="cat_ru:MCD_ID" />
								</td>
							</tr>
						</table>
					</xsl:if>
					<div class="title marg-top">Информация об операции по л/с</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Вид операции</td>
									<td class="graphMain bordered">Дата операции</td>
									<td class="graphMain bordered">Документ, подтверждающий совершение операции</td>
									<td class="graphMain bordered">Участник ВЭД</td>
									<td class="graphMain bordered">Плательщик / получатель</td>
									<td class="graphMain bordered">Информация о суммах и БК</td>
								</tr>
								<xsl:for-each select="pao:Operations">
									<xsl:apply-templates select=".">
										<xsl:with-param name="wdth" select="$w" />
									</xsl:apply-templates>
								</xsl:for-each>
							</tbody>
						</table>
					<xsl:if test="pao:PeriodBegin">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дата начала периода</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="pao:PeriodBegin" mode="russian_date" />
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="pao:PeriodEnd">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дата окончания периода</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="pao:PeriodEnd" mode="russian_date" />
								</td>
							</tr>
						</table>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>

	<!-- Шаблон для типа els_agr:ELSAmountType -->
	<xsl:template match="pao:AmountInfo">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="els_agr:BCC">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код бюджетной классификации (КБК)</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="els_agr:BCC" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="els_agr:PaymentModeCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код вида платежа в соответствии с Классификатором  видов налогов, сборов и иных платежей, взимание которых возложено на таможенные органы</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="els_agr:PaymentModeCode" />
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Сумма</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="els_agr:Amount" mode="translate_number" />
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа pao:OperationsType -->
	<xsl:template match="pao:Operations">
		<xsl:param name="wdth" select="0" />
		<xsl:variable name="w" select="$wdth - 5" />
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="pao:OperationType='0'">
							<xsl:text>поступление д.с. на л/с</xsl:text>
						</xsl:when>
						<xsl:when test="pao:OperationType='1'">
							<xsl:text>списание д.с. с л/с</xsl:text>
						</xsl:when>
						<xsl:when test="pao:OperationType='2'">
							<xsl:text>возврат д.с. с л/с</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="pao:OperationType" />
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pao:OperationDate" mode="russian_date" />
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pao:ConfirmationDocument">
						<xsl:with-param name="wdth" select="$w" />
					</xsl:apply-templates>
					<xsl:if test="pao:ConfirmationDocument/cat_ru:PrDocumentName">
						<xsl:value-of select="pao:ConfirmationDocument/cat_ru:PrDocumentName"/>
						<xsl:text> </xsl:text>
					</xsl:if>
					<xsl:if test="pao:ConfirmationDocument/cat_ru:PrDocumentDate">
						<xsl:text>от </xsl:text>
						<xsl:apply-templates mode="russian_date" select="pao:ConfirmationDocument/cat_ru:PrDocumentDate"/>
						<xsl:text> </xsl:text>
					</xsl:if>
					<xsl:if test="pao:ConfirmationDocument/cat_ru:PrDocumentNumber">
						<xsl:text>№ </xsl:text>
						<xsl:value-of select="pao:ConfirmationDocument/cat_ru:PrDocumentNumber"/>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="pao:Declarant">
						ИНН - <xsl:apply-templates select="pao:Declarant/pao:INN"/>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					ИНН - <xsl:apply-templates select="pao:Payer/pao:INN" />
					<xsl:if test="pao:Payer/pao:Account">
						<br/>
						Расчетный счет - <xsl:apply-templates select="pao:Payer/pao:Account" />
					</xsl:if>
					<xsl:if test="pao:Payer/pao:BIC">
						<br/>
						БИК - <xsl:apply-templates select="pao:Payer/pao:BIC" />
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="pao:AmountInfo/els_agr:BCC">
						КБК - <xsl:apply-templates select="pao:AmountInfo/els_agr:BCC" />
						<br/>
					</xsl:if>
					<xsl:if test="pao:AmountInfo/els_agr:PaymentModeCode">
						Код вида платежа - <xsl:apply-templates select="pao:AmountInfo/els_agr:PaymentModeCode" />
						<br/>
					</xsl:if>
					Сумма - <xsl:apply-templates select="pao:AmountInfo/els_agr:Amount" mode="translate_number" />
				</td>
			</tr>
		</div>
	</xsl:template>
	<xsl:template name="russian_date">
		<xsl:param name="dateIn" />
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)" />
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,6,2)" />
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,1,4)" />
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn" />
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="//*[local-name()='ELSPersonalAccountOperations']//*" priority="-1">
		<xsl:variable name="xpath">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="current()" />
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath}">
			<xsl:apply-templates />
		</element>
	</xsl:template>
	<xsl:template name="get_xpath">
		<xsl:param name="node" select="." />
		<xsl:variable name="xpath">
			<xsl:for-each select="$node/ancestor-or-self::*">
				<xsl:variable name="name">
					<xsl:value-of select="name()" />
				</xsl:variable>
				<xsl:variable name="pos">
					<xsl:value-of select="count(node()/parent::*/preceding-sibling::*[name()=$name])" />
				</xsl:variable>
				<xsl:choose>
					<xsl:when test="position()=last()">
						<xsl:value-of select="concat($name,'[',$pos,']')" />
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="concat($name,'[',$pos,']','/')" />
					</xsl:otherwise>
				</xsl:choose>
			</xsl:for-each>
		</xsl:variable>
		<xsl:value-of select="$xpath" />
	</xsl:template>
	<xsl:template match="*" mode="date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="." />
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="." />
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="russian_date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="." />
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="." />
			</xsl:call-template>
		</element>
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