<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:grn_cat="urn:customs.ru:Information:GuaranteeDocuments:GuaranteeCommonAggregateTypesCust:5.24.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:BnkInf="urn:customs.ru:Information:GuaranteeDocuments:BankInfo:5.24.0">
	<!-- Шаблон для типа BankInfoType -->
	<xsl:decimal-format name="spaces" decimal-separator="," grouping-separator=" "/>
	<xsl:template match="BnkInf:BankInfo">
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
                  
                  td{
					font-family: Arial;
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
										<b>
											<xsl:choose>
												<xsl:when test="BnkInf:DocType='0'">
													<xsl:text>Cведения о кредитной организации</xsl:text>
												</xsl:when>
												<xsl:when test="BnkInf:DocType='1'">
													<xsl:text>Cведения об измененных максимальных сумм банковских гарантий</xsl:text>
												</xsl:when>
												<xsl:otherwise>
													Сведения о кредитной организации / Cведения об измененных максимальных сумм банковских гарантий, выдаваемых банком
												</xsl:otherwise>
											</xsl:choose>
										</b>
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
					<!--xsl:if test="BnkInf:DocType">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Тип документа; 0 - сведения о кредитной организации, 1 - сведения об измененных максимальных сумм банковских гарантий, выдаваемых банком </td>
								<td class="value graphMain" style="width:50%">
									<xsl:choose>
										<xsl:when test="BnkInf:DocType='0'">
											<xsl:text>сведения о кредитной организации</xsl:text>
										</xsl:when>
										<xsl:when test="BnkInf:DocType='1'">
											<xsl:text>сведения об измененных максимальных сумм банковских гарантий</xsl:text>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="BnkInf:DocType"/>
										</xsl:otherwise>
									</xsl:choose>
								</td>
							</tr>
						</table>
					</xsl:if-->
					<xsl:if test="BnkInf:BankInfo">
						<div class="title marg-top">Сведения о кредитной организации</div>
						<div>
							<xsl:apply-templates select="BnkInf:BankInfo" mode="mode1">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="BnkInf:GuaranteeInformation">
						<div class="title marg-top">Сведения об установленных для банка максимальных суммах одной банковской гарантии и всех одновременно действующих на момент запроса банковских гарантий</div>
						<div>
							<xsl:apply-templates select="BnkInf:GuaranteeInformation">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="BnkInf:GuaranteeChange">
						<div class="title marg-top">Cведения об измененных максимальных сумм банковских гарантий</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Дата начала периода</td>
									<td class="graphMain bordered">Дата конца периода</td>
									<td class="graphMain bordered">Максимальная сумма одной банковской гарантии</td>
									<td class="graphMain bordered">Максимальная сумма всех одновременно действующих банковских гарантий </td>
								</tr>
								<xsl:for-each select="BnkInf:GuaranteeChange">
									<xsl:apply-templates select=".">
										<xsl:with-param name="wdth" select="$w"/>
									</xsl:apply-templates>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<xsl:template match="*" mode="amount">
		<xsl:value-of select="format-number(grn_cat:Amount, '# ###,##', 'spaces')"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="grn_cat:CurrencyCode"/>
	</xsl:template>
	<!-- Шаблон с дублирующимся match закомментирован -->
	<xsl:template match="BnkInf:BankInfo" mode="mode1">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ИНН банка</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="BnkInf:BankINN"/>
					</td>
				</tr>
			</table>
			<xsl:if test="BnkInf:BankName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование банка</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="BnkInf:BankName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="BnkInf:Address">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Адрес организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:for-each select="BnkInf:Address/*">
								<xsl:if test="position() != 1">, </xsl:if>
								<xsl:apply-templates select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="BnkInf:BICID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">БИК</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="BnkInf:BICID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="BnkInf:CorrAccount">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Корреспондентский счет</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="BnkInf:CorrAccount"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="BnkInf:BankAccount">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Расчетный счет</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="BnkInf:BankAccount"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="BnkInf:TransitCurrencyAccount">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Валютный счет</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="BnkInf:TransitCurrencyAccount"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="BnkInf:OKPOID">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ОКПО организации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="BnkInf:OKPOID"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="BnkInf:CBRLicense">
				<div class="title marg-top">Лицензия ЦБ</div>
				<div>
					<xsl:apply-templates select="BnkInf:CBRLicense">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="BnkInf:GuaranteeBankStatus">
				<div class="title marg-top">Статус банка</div>
				<div>
					<xsl:apply-templates select="BnkInf:GuaranteeBankStatus">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="BnkInf:CBRLicense">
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
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="BnkInf:ChangeOrder">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cat_ru:PrDocumentName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="BnkInf:FTSOrder">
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
	<!-- Шаблон для типа BnkInf:GuaranteeBankStatusType -->
	<xsl:template match="BnkInf:GuaranteeBankStatus">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Статус банка</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="BnkInf:BankStatus='0'">
								<xsl:text>документы на рассмотрении</xsl:text>
							</xsl:when>
							<xsl:when test="BnkInf:BankStatus='1'">
								<xsl:text>включен</xsl:text>
							</xsl:when>
							<xsl:when test="BnkInf:BankStatus='2'">
								<xsl:text>исключен</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="BnkInf:BankStatus"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<xsl:if test="BnkInf:FTSOrder">
				<div class="title marg-top">Приказ ФТС о включении/исключении</div>
				<div>
					<xsl:apply-templates select="BnkInf:FTSOrder">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="BnkInf:ChangeOrder">
				<div class="title marg-top">Приказ о внесении изменений</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Наименование документа</td>
							<td class="graphMain bordered">Номер документа</td>
							<td class="graphMain bordered">Дата документа</td>
						</tr>
						<xsl:for-each select="BnkInf:ChangeOrder">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа BnkInf:GuaranteeChangeType -->
	<xsl:template match="BnkInf:GuaranteeChange">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="BnkInf:StartDate" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="BnkInf:ExpireDate" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="BnkInf:OneMaxAmount">
						<xsl:apply-templates select="BnkInf:OneMaxAmount" mode="amount"/>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="BnkInf:AllActualMaxAmount">
						<xsl:apply-templates select="BnkInf:AllActualMaxAmount" mode="amount"/>
					</xsl:if>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа BnkInf:GuaranteeInformationType -->
	<xsl:template match="BnkInf:GuaranteeInformation">
		<xsl:if test="BnkInf:OneMaxAmount">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Максимальная сумма одной банковской гарантии</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="BnkInf:OneMaxAmount" mode="amount"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="BnkInf:AllActualMaxAmount">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Максимальная сумма всех одновременно действующих банковских гарантий</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="BnkInf:AllActualMaxAmount" mode="amount"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="BnkInf:ActualReceiveAmount">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Общая сумма принятых и действующих на текущий момент банковских гарантий</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="BnkInf:ActualReceiveAmount" mode="amount"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="BnkInf:Amount15Start">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Cумма банковских гарантий, которые вступают в силу в течение 15 дней</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="BnkInf:Amount15Start" mode="amount"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="BnkInf:Amount15End">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Cумма банковских гарантий, которые прекращают свое действие в течение 15 дней</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="BnkInf:Amount15End" mode="amount"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="BnkInf:RestAmount">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Сумма, на которую банк может еще выдать гарантии (Максимальная сумма всех минус общая сумма принятых)</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="BnkInf:RestAmount" mode="amount"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="BnkInf:SoftQuantity">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Количество принятых банковских гарантий, выданных в электронном виде</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="BnkInf:SoftQuantity"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<xsl:if test="BnkInf:HardQuantity">
			<table class="w190">
				<tr>
					<td class="annot graphMain" style="width:50%">Количество принятых банковских гарантий, выданных на бумажном носителе</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="BnkInf:HardQuantity"/>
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
	<xsl:template match="//*[local-name()='BankInfo']//*" priority="-1">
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
