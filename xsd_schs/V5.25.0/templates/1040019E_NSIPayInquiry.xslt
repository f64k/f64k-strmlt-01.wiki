<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:grn_cat="urn:customs.ru:Information:GuaranteeDocuments:GuaranteeCommonAggregateTypesCust:5.24.0" xmlns:nsi_inq="urn:customs.ru:Information:NSIPayInquiry:5.24.0">
	<!-- Шаблон для типа NSIPayInquiryType -->
	<xsl:template match="nsi_inq:NSIPayInquiry">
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
					width: 270mm;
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
					margin-bottom:2mm;
					font-family: Verdana;
					font-size: 10pt;
					}

					table
					{
					width: 100%;
					border: 0;
					empty-cells: show;
					border-collapse: collapse;
					margin-top: 1px;
					font-family: Verdana;
					font-size: 10pt;
					}

					table.border tr td
					{
					border: 1px solid gray;
					}

					.graph {
					font-family: Verdana;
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
					font-size: 9pt;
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
						<tr>
							<td align="center" class="graphMain">
								<font size="3">
									<b>
									Запрос на выбор ставок таможенных платежей из НСИ
									</b>
								</font>
							</td>
						</tr>
					</table>
					<br/>
					<table class="w190">
						<!-- Направление перемещения товаров -->
						<tr>
							<td class="annot graphMain" style="width:50%">Направление перемещения товаров</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="nsi_inq:GoodsDirection"/>
							</td>
						</tr>
						<!-- Код таможенной процедуры -->
						<tr>
							<td class="annot graphMain" style="width:50%">Код таможенной процедуры</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="nsi_inq:CustomsModeCode"/>
							</td>
						</tr>
						<!-- Признак расчета  -->
						<xsl:if test="nsi_inq:CalcSign">
							<tr>
								<td class="annot graphMain" style="width:50%">Признак особенностей выбора ставок</td>
								<td class="value graphMain" style="width:50%">
									<xsl:choose>
										<xsl:when test="nsi_inq:CalcSign=0">без особенностей</xsl:when>
										<xsl:when test="nsi_inq:CalcSign=1">для физ. лица</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="nsi_inq:CalcSign"/>
										</xsl:otherwise>
									</xsl:choose>
								</td>
							</tr>
						</xsl:if>
						<!-- Дата  -->
						<xsl:if test="nsi_inq:CheckDate">
							<tr>
								<td class="annot graphMain" style="width:50%">Дата, на которую необходимо произвести выбор данных из НСИ</td>
								<td class="value graphMain" style="width:50%">
									<xsl:call-template name="russian_date">
										<xsl:with-param name="dateIn" select="nsi_inq:CheckDate"/>
									</xsl:call-template>
								</td>
							</tr>
						</xsl:if>
						<!-- Маршрут -->
						<xsl:if test="nsi_inq:RouteInfo">
							<tr>
								<td class="annot graphMain" style="width:50%">Коды стран-членов ЕАЭС, через которые происходит транзит товаров</td>
								<td class="value graphMain" style="width:50%">
									<xsl:for-each select="nsi_inq:RouteInfo">
										<xsl:apply-templates select="."/>
									</xsl:for-each>
								</td>
							</tr>
						</xsl:if>
					</table>
					<!-- Информация по товарам  -->
					<div class="title marg-top">Информация по товарам</div>
					<table class="bordered w190">
						<xsl:choose>
							<xsl:when test="nsi_inq:GoodsInfo/nsi_inq:TobaccoNaim">
								<tr class="title">
									<td class="graphMain bordered" style="vertical-align:middle; width:5%">№ тов. п/п</td>
									<td class="graphMain bordered" style="vertical-align:middle; width:15%">Код товара по ТН ВЭД ЕАЭС</td>
									<td class="graphMain bordered" style="vertical-align:middle; width:30%">Описание товара</td>
									<td class="graphMain bordered" style="vertical-align:middle; width:30%">Описание марки, упаковки табачного изделия для поиска в НСИ максимальных розничных цен</td>
									<td class="graphMain bordered" style="vertical-align:middle; width:5%">
										<xsl:text>Код страны </xsl:text>
										<xsl:choose>
											<xsl:when test="nsi_inq:GoodsDirection='ИМ'">происхождения</xsl:when>
											<xsl:when test="nsi_inq:GoodsDirection='ЭК'">назначения</xsl:when>
											<xsl:otherwise> </xsl:otherwise>
										</xsl:choose>
									</td>
									<td class="graphMain bordered" style="vertical-align:middle; width:15%">Дата, на которую производится выбор данных из НСИ по товару, если отличается от общей</td>
								</tr>
							</xsl:when>
							<xsl:otherwise>
								<tr class="title">
									<td class="graphMain bordered" style="vertical-align:middle; width:5%">№ тов. п/п</td>
									<td class="graphMain bordered" style="vertical-align:middle; width:15%">Код товара по ТН ВЭД ЕАЭС</td>
									<td class="graphMain bordered" style="vertical-align:middle; width:55%">Описание товара</td>
									<td class="graphMain bordered" style="vertical-align:middle; width:5%">
										<xsl:text>Код страны </xsl:text>
										<xsl:choose>
											<xsl:when test="nsi_inq:GoodsDirection='ИМ'">происхождения</xsl:when>
											<xsl:when test="nsi_inq:GoodsDirection='ЭК'">назначения</xsl:when>
											<xsl:otherwise> </xsl:otherwise>
										</xsl:choose>
									</td>
									<td class="graphMain bordered" style="vertical-align:middle; width:20%">Дата, на которую производится выбор данных из НСИ по товару, если отличается от общей</td>
								</tr>
							</xsl:otherwise>
						</xsl:choose>
						<xsl:for-each select="nsi_inq:GoodsInfo">
							<xsl:apply-templates select="."/>
						</xsl:for-each>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа nsi_inq:RouteInfo -->
	<xsl:template match="nsi_inq:RouteInfo">
		<xsl:value-of select="grn_cat:CountryCode"/>
		<xsl:text> </xsl:text>
	</xsl:template>
	<!-- Шаблон для типа nsi_inq:GoodsInfoType -->
	<xsl:template match="nsi_inq:GoodsInfo">
		<tr>
			<td class="graphMain bordered">
				<xsl:value-of select="nsi_inq:Numeric"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="nsi_inq:TNVEDCode"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="nsi_inq:GoodsDescription"/>
			</td>
			<xsl:if test="//nsi_inq:GoodsInfo/nsi_inq:TobaccoNaim">
				<td class="graphMain bordered">
					<xsl:value-of select="nsi_inq:TobaccoNaim"/>
				</td>
			</xsl:if>
			<td class="graphMain bordered">
				<xsl:value-of select="nsi_inq:CountryA2Code"/>
			</td>
			<td class="graphMain bordered">
				<xsl:value-of select="nsi_inq:CheckDate"/>
			</td>
		</tr>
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
</xsl:stylesheet>
