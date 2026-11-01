<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:rskrad="urn:customs.ru:Information:SQDocuments:RosKomRadio:5.24.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:sq_cat="urn:customs.ru:Information:SQDocuments:SQCommonAgregateTypesCust:5.24.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:output doctype-public="-//W3C//DTD XHTML 1.0 Strict//EN" doctype-system="http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd" encoding="utf-8" indent="yes" media-type="text/html" method="html" omit-xml-declaration="yes" version="1.0"/>
	<xsl:template match="//*[local-name()='RosKomRadio']//*" priority="-1">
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
	<xsl:template match="rskrad:RosKomRadio">
		<html>
			<head>
				<meta content="text/html; charset=UTF-8" http-equiv="Content-Type"/>
				<style type="text/css">
					body {
					background: #cccccc;
					font-family: Arial;					
					}

					div.page {
					width: 180mm;
					max-width: 180mm;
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
					max-width: 100%;
					border: 0;
					empty-cells: show;
					border-collapse: collapse;
					margin-top: 1px;
					}

					.inlinetable
					{
					border: 0;
					empty-cells: show;
					border-collapse: collapse;
					margin-top: 1px;
					display:-moz-inline-stack;/*Firefox 2*/
					display:inline-table; /*Хорошие браузеры*/
					_overflow:hidden;/*IE6, IE7*/
					*zoom:1;/*включаем hasLayout для IE6, IE7*/
					*display:inline;/*при hasLayout true display:inline в IE6, IE7 ведёт себя как display:inline-block*/	
					text-indent: 0;
					vertical-align: top;
					align: center;
					text-align: center;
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

					td.graphMain
					{
					vertical-align:top;
					}
					td.value.graphMain
					{
					vertical-align:bottom;
					}
					.descr{
						font-size: 8pt;
						text-align: center;
					}
					.indent{
						text-indent: 1.5em;
					}
			</style>
			</head>
			<body>
				<xsl:choose>
					<xsl:when test="rskrad:DocType='0'">
						<div class="page">
							<table class="w190">
								<tbody>
									<tr>
										<td align="right" class="graphMain">
											<u>
												<xsl:choose>
													<xsl:when test="not(rskrad:IsCanceled) and rskrad:DocumentInfo/rskrad:Status">
														<xsl:text>Код статуса документа </xsl:text>
														<xsl:apply-templates select="rskrad:DocumentInfo/rskrad:Status"/>
													</xsl:when>
													<xsl:when test="rskrad:IsCanceled and (rskrad:IsCanceled='1' or rskrad:IsCanceled='t' or rskrad:IsCanceled='true' or rskrad:IsCanceled='TRUE')">
														<b>
															<xsl:text>Статус документа: не действует</xsl:text>
														</b>
													</xsl:when>
													<xsl:when test="rskrad:IsCanceled and (rskrad:IsCanceled='0' or rskrad:IsCanceled='f' or rskrad:IsCanceled='false' or rskrad:IsCanceled='FALSE')">
														<b>
															<xsl:text>Статус документа: действует</xsl:text>
														</b>
													</xsl:when>
												</xsl:choose>
											</u>
										</td>
									</tr>
								</tbody>
							</table>
							<br/>
							<br/>
							<table class="w190">
								<tbody>
									<tr>
										<td align="center" class="graphMain">
											<font size="4">
												<b>ЗАКЛЮЧЕНИЕ<br/>(разрешительный документ)</b>
											</font>
										</td>
									</tr>
								</tbody>
							</table>
							<table class="w190">
								<tbody>
									<tr>
										<td align="right">
										№ <xsl:apply-templates select="rskrad:DocumentInfo/rskrad:ConclusionNumber"/>
										</td>
									</tr>
								</tbody>
							</table>
							<br/>
							<table class="w190">
								<tbody>
									<tr>
										<td align="center" style="border-bottom: 1px solid black;">Федеральная служба по контролю в сфере связи, информационных технологий и массовых коммуникаций</td>
									</tr>
									<tr>
										<td class="descr">(Наименование органа государственной власти государства - члена Таможенного союза, выдавшего заключение)</td>
									</tr>
								</tbody>
							</table>
							<br/>
							<br/>
							<xsl:text>Выдано </xsl:text>
							<table class="w190">
								<tbody>
									<tr>
										<td class="value">
											<xsl:apply-templates select="rskrad:Owner"/>
										</td>
									</tr>
									<tr>
										<td class="descr">(Название организаии, юридичекий адрес, страна, /для физических лиц Ф.И.О.)</td>
									</tr>
								</tbody>
							</table>
							<br/>
							<br/>
							<xsl:text>Вид перемещения </xsl:text>
							<table class="w190">
								<tbody>
									<tr>
										<td align="center" class="value">
											<xsl:choose>
												<xsl:when test="rskrad:DocumentInfo/rskrad:DocType='1'">Временный ввоз</xsl:when>
												<xsl:when test="rskrad:DocumentInfo/rskrad:DocType='2'">Ввоз для личного использования</xsl:when>
											</xsl:choose>
										</td>
									</tr>
									<tr>
										<td class="descr">(Вид перемещения)</td>
									</tr>
								</tbody>
							</table>
							<br/>
							<br/>
							<table>
								<tbody>
									<tr>
										<td width="25%" style="border-bottom: 1px solid black; border-right: 1px solid black;" align="center">
											<xsl:text>2.16</xsl:text>
										</td>
										<td/>
										<td width="25%" style="border-bottom: 1px solid black; border-left: 1px solid black;" align="center"/>
									</tr>
									<tr>
										<td class="descr">(Раздел единого перечня товаров)</td>
										<td/>
										<td class="descr">(Код ТН ВЭД ЕАЭС*)</td>
									</tr>
								</tbody>
							</table>
							<br/>
							<table>
								<tbody>
									<tr align="center" valign="top">
										<td style="width:70%" class="bordered">Наименование товара</td>
										<td style="width:15%" class="bordered">Количество</td>
										<td style="width:15%" class="bordered">Единица измерения</td>
									</tr>
									<xsl:for-each select="rskrad:ResItem">
										<tr align="left" valign="top">
											<td style="width:70%" class="bordered">
												<xsl:apply-templates select="rskrad:ResType"/>
												<xsl:if test="rskrad:Model">
													<xsl:if test="rskrad:ResType">
														<xsl:text>,  </xsl:text>
													</xsl:if>
													<xsl:text>модель </xsl:text>
													<xsl:apply-templates select="rskrad:Model"/>
												</xsl:if>
												<xsl:if test="rskrad:Manufacturer">
													<xsl:if test="rskrad:ResType or rskrad:Model">
														<xsl:text>,  </xsl:text>
													</xsl:if>
													<xsl:text>производитель </xsl:text>
													<xsl:apply-templates select="rskrad:Manufacturer"/>
												</xsl:if>
												<xsl:if test="rskrad:Country">
													<xsl:if test="rskrad:ResType or rskrad:Model or rskrad:Manufacturer">
														<xsl:text>,  </xsl:text>
													</xsl:if>
													<xsl:text>страна производителя </xsl:text>
													<xsl:for-each select="rskrad:Country">
														<xsl:apply-templates select="."/>
													</xsl:for-each>
												</xsl:if>
											</td>
											<td style="width:15%" class="bordered" align="center">
												<xsl:apply-templates select="rskrad:Quantity/cat_ru:GoodsQuantity"/>
											</td>
											<td style="width:15%" class="bordered" align="center">
												<xsl:apply-templates select="rskrad:Quantity/cat_ru:MeasureUnitQualifierName"/>
												<xsl:if test="rskrad:Quantity/cat_ru:MeasureUnitQualifierCode">
													<xsl:text> (</xsl:text>
													<xsl:apply-templates select="rskrad:Quantity/cat_ru:MeasureUnitQualifierCode"/>
													<xsl:text>)</xsl:text>
												</xsl:if>
											</td>
										</tr>
									</xsl:for-each>
								</tbody>
							</table>
							<br/>
							<xsl:text>Получатель/отправитель *: </xsl:text>
							<table class="w190">
								<tbody>
									<tr>
										<td class="value">
											<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
										</td>
									</tr>
									<tr>
										<td class="descr">(Название, юридический адрес, страна)</td>
									</tr>
								</tbody>
							</table>
							<br/>
							<br/>
							<table>
								<tbody>
									<tr valign="top">
										<td width="40%">Страна назначения/отправления *: </td>
										<td width="60%" class="value" align="center">
									</td>
									</tr>
								</tbody>
							</table>
							<br/>
							<table>
								<tbody>
									<tr valign="top">
										<td width="25%">Цель ввоза (вывоза): </td>
										<td width="75%" class="value">
											<xsl:apply-templates select="rskrad:ImportObjective"/>
										</td>
									</tr>
								</tbody>
							</table>
							<br/>
							<table>
								<tbody>
									<tr valign="top">
										<td width="35%">Срок временного ввоза (вывоза): </td>
										<td width="65%" class="value" align="center">
											<xsl:apply-templates select="rskrad:OutDate" mode="russian_date"/>
										</td>
									</tr>
								</tbody>
							</table>
							<br/>
							<table>
								<tbody>
									<tr valign="top">
										<td width="15%">Основание: </td>
										<td width="85%" class="value">
									</td>
									</tr>
								</tbody>
							</table>
							<br/>
							<table>
								<tbody>
									<tr valign="top">
										<td width="35%">Дополнительная информация: </td>
										<td width="65%" class="value">
									</td>
									</tr>
								</tbody>
							</table>
							<br/>
							<table>
								<tbody>
									<tr valign="top">
										<td width="25%">
											<xsl:text>Страна транзита *: </xsl:text>
										</td>
										<td class="value" width="75%">
											<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
										</td>
									</tr>
									<tr>
										<td/>
										<td class="descr">(Транзит по территории)</td>
									</tr>
								</tbody>
							</table>
							<br/>
							<br/>
							<table>
								<tbody>
									<tr>
										<td/>
										<td width="44%" align="right">
											<xsl:text>Подпись</xsl:text>
										</td>
										<td width="2%"/>
										<td width="19%" style="border-bottom:1px solid black;"/>
										<td width="15%" align="right">
											<xsl:text>Дата</xsl:text>
										</td>
										<td width="2%"/>
										<td width="18%" style="border-bottom:1px solid black;" align="center">
											<xsl:apply-templates select="rskrad:DocumentInfo/rskrad:ConclusionDate" mode="russian_date"/>
										</td>
									</tr>
								</tbody>
							</table>
							<br/>
							<br/>
							<table>
								<tbody>
									<tr>
										<td width="35%">Заключение действительно по </td>
										<td width="30%" style="border-bottom:1px solid black;" align="center">
											<xsl:apply-templates select="rskrad:DocumentInfo/rskrad:DateTo" mode="russian_date"/>
										</td>
										<td/>
									</tr>
								</tbody>
							</table>
							<br/>
							<table>
								<tbody>
									<tr>
										<td width="70%"/>
										<td style="border-bottom: 1px solid black;">
											<xsl:for-each select="rskrad:PostFio">
												<xsl:apply-templates select="."/>
												<xsl:if test="position()!=last()">
													<xsl:text>, </xsl:text>
												</xsl:if>
											</xsl:for-each>
										</td>
									</tr>
									<tr>
										<td/>
										<td class="descr">(Ф.И.О.)</td>
									</tr>
									<tr>
										<td align="center">МП</td>
										<td style="border-bottom: 1px solid black;"/>
									</tr>
									<tr>
										<td/>
										<td class="descr">(должность)</td>
									</tr>
								</tbody>
							</table>
							<br/>
							<div class="descr" style="text-align:left;">* - строки заполняются с учетом требований к категориям товаров</div>
							<br/>
							<!--div class="descr" style="text-align:left;">
							<xsl:if test="rskrad:DocType=0">заключение (разрешительный документ) на ввоз радиоэлектронных средств и высокочастотных устройств, в том числе встроенных либо входящих в состав других товаров</xsl:if>
						</div-->
						</div>
					</xsl:when>
					<xsl:when test="rskrad:DocType='1'">
						<xsl:for-each select="rskrad:ResItem">
							<div class="page">
								<h2>Сведения об объекте реестра радиоэлектронных средств и (или) высокочастотных устройств гражданского назначения, в том числе встроенных либо входящих в состав других товаров, в единый реестр радиоэлектронных средств и высокочастотных устройств гражданского назначения, в том числе встроенных либо входящих в состав других товаров, при ввозе которых на таможенную территорию Евразийского экономического союза не требуется представление лицензии или заключения (разрешительного документа)</h2>
								<p class="remark">
									<xsl:choose>
										<xsl:when test="../rskrad:IsCanceled='true' or ../rskrad:IsCanceled='t' or ../rskrad:IsCanceled='1' ">
											<xsl:text>Статус документа: не действует</xsl:text>
										</xsl:when>
										<xsl:when test="../rskrad:IsCanceled='false' or ../rskrad:IsCanceled='0' or ../rskrad:IsCanceled='0' ">
											<xsl:text> Статус документа: действует</xsl:text>
										</xsl:when>
									</xsl:choose>
								</p>
								<xsl:if test="rskrad:ReestrRecordInfo/rskrad:StatusCodeInReestr">
									<p class="remark">
										<xsl:text>Кодовое обозначение статуса объекта в едином реестре радиоэлектронных средств и высокочастотных устройств: </xsl:text>
										<xsl:apply-templates select="rskrad:ReestrRecordInfo/rskrad:StatusCodeInReestr"/>
									</p>
								</xsl:if>
								<table border="1">
									<tbody>
										<tr>
											<td class="common" width="50%">Номер в едином реестре</td>
											<td>
												<xsl:apply-templates select="rskrad:ReestrRecordInfo/rskrad:RadioElectronicDeviceRecordId"/>
											</td>
										</tr>
										<tr>
											<td class="common" width="50%">Дата включения в единый реестр</td>
											<td>
												<xsl:apply-templates select="rskrad:ReestrRecordInfo/rskrad:StartDate" mode="russian_date"/>
											</td>
										</tr>
										<xsl:if test="rskrad:ReestrRecordInfo/rskrad:EndDate">
											<tr>
												<td class="common" width="50%">Дата исключения из единого реестра</td>
												<td>
													<xsl:apply-templates select="rskrad:ReestrRecordInfo/rskrad:EndDate" mode="russian_date"/>
												</td>
											</tr>
										</xsl:if>
										<xsl:if test="rskrad:ReestrRecordInfo/rskrad:ResourceItemStatusDetails">
											<xsl:for-each select="rskrad:ReestrRecordInfo/rskrad:ResourceItemStatusDetails">
												<xsl:if test="RUScat_ru:ValidityPeriodDetails">
													<tr>
														<td class="common" width="50%">Период действия записи общего ресурса</td>
														<td>
															<xsl:if test="RUScat_ru:ValidityPeriodDetails/RUScat_ru:StartDateTime">
																<xsl:text> с </xsl:text>
																<xsl:apply-templates select="RUScat_ru:ValidityPeriodDetails/RUScat_ru:StartDateTime" mode="russian_date"/>
																<xsl:text> </xsl:text>
																<xsl:value-of select="substring(RUScat_ru:ValidityPeriodDetails/RUScat_ru:StartDateTime, 12, 8)"/>
															</xsl:if>
															<xsl:if test="RUScat_ru:ValidityPeriodDetails/RUScat_ru:EndDateTime">
																<xsl:if test="RUScat_ru:ValidityPeriodDetails/RUScat_ru:StartDateTime">
																	<br/>
																</xsl:if>
																<xsl:text>по </xsl:text>
																<xsl:apply-templates select="RUScat_ru:ValidityPeriodDetails/RUScat_ru:EndDateTime" mode="russian_date"/>
																<xsl:text> </xsl:text>
																<xsl:value-of select="substring(RUScat_ru:ValidityPeriodDetails/RUScat_ru:EndDateTime, 12, 8)"/>
															</xsl:if>
														</td>
													</tr>
												</xsl:if>
												<xsl:if test="RUScat_ru:UpdateDateTime">
													<tr>
														<td class="common" width="50%">Дата и время обновления записи общего ресурса</td>
														<td>
															<xsl:apply-templates select="RUScat_ru:UpdateDateTime" mode="russian_date"/>
															<xsl:text> </xsl:text>
															<xsl:value-of select="substring(RUScat_ru:UpdateDateTime, 12, 8)"/>
														</td>
													</tr>
												</xsl:if>
											</xsl:for-each>
										</xsl:if>
										<xsl:if test="rskrad:ReestrRecordInfo/rskrad:PropositionInclusionRadioElectronicDeviceId">
											<tr>
												<td class="common" width="50%">Регистрационный номер предложения о включении сведений в единый реестр радиоэлектронных средств и высокочастотных устройств</td>
												<td>
													<xsl:apply-templates select="rskrad:ReestrRecordInfo/rskrad:PropositionInclusionRadioElectronicDeviceId"/>
												</td>
											</tr>
										</xsl:if>
										<xsl:if test="rskrad:ReestrRecordInfo/rskrad:StatusCodeInReestr">
											<tr>
												<td class="common" width="50%">Кодовое обозначение статуса объекта в едином реестре</td>
												<td>
													<xsl:apply-templates select="rskrad:ReestrRecordInfo/rskrad:StatusCodeInReestr"/>
												</td>
											</tr>
										</xsl:if>
										<tr>
											<td class="common" width="50%">Государство, инициировавшее внесение сведений в единый реестр</td>
											<td>
												<xsl:apply-templates select="rskrad:ReestrRecordInfo/rskrad:CountryName"/>
												<xsl:if test="rskrad:ReestrRecordInfo/rskrad:CountryName and rskrad:ReestrRecordInfo/rskrad:CountryCode"> (</xsl:if>
												<xsl:apply-templates select="rskrad:ReestrRecordInfo/rskrad:CountryCode"/>
												<xsl:if test="rskrad:ReestrRecordInfo/rskrad:CountryName and rskrad:ReestrRecordInfo/rskrad:CountryCode">)</xsl:if>
											</td>
										</tr>
										<xsl:if test="rskrad:ReestrRecordInfo/rskrad:ImportPossibilityBelarusIndicator">
											<tr>
												<td class="common" width="50%">Возможность ввоза на территорию Республики Беларусь физическими лицами для личного пользования</td>
												<td>
													<xsl:choose>
														<xsl:when test="rskrad:ReestrRecordInfo/rskrad:ImportPossibilityBelarusIndicator='1' or rskrad:ReestrRecordInfo/rskrad:ImportPossibilityBelarusIndicator='true' or rskrad:ReestrRecordInfo/rskrad:ImportPossibilityBelarusIndicator='t' or rskrad:ReestrRecordInfo/rskrad:ImportPossibilityBelarusIndicator='True' or rskrad:ReestrRecordInfo/rskrad:ImportPossibilityBelarusIndicator='TRUE'">Ввоз возможен</xsl:when>
														<xsl:otherwise>Ввоз невозможен</xsl:otherwise>
													</xsl:choose>
												</td>
											</tr>
										</xsl:if>
										<xsl:if test="rskrad:ReestrRecordInfo/rskrad:DescriptionText">
											<tr>
												<td class="common" width="50%">Описание причины исключения сведений из единого реестра радиоэлектронных средств и высокочастотных устройств</td>
												<td>
													<xsl:for-each select="rskrad:ReestrRecordInfo/rskrad:DescriptionText">
														<xsl:apply-templates select="."/>
													</xsl:for-each>
												</td>
											</tr>
										</xsl:if>
										<tr>
											<td class="common" width="50%">Наименование и тип радиоэлектронного средства или высокочастотного устройства</td>
											<td>
												<xsl:apply-templates select="rskrad:ResType"/>
											</td>
										</tr>
										<xsl:if test="rskrad:Numeric">
											<tr>
												<td class="common" width="50%">Номер позиции товара по приложению разрешительного документа</td>
												<td>
													<xsl:for-each select="rskrad:Numeric">
														<xsl:apply-templates select="."/>
													</xsl:for-each>
												</td>
											</tr>
										</xsl:if>
										<tr>
											<td class="common" width="50%">Модель</td>
											<td>
												<xsl:for-each select="rskrad:Model">
													<xsl:apply-templates select="."/>
												</xsl:for-each>
											</td>
										</tr>
										<tr>
											<td class="common" width="50%">Полоса радиочастот, радиочастотный канал или радиочастота</td>
											<td>
												<xsl:for-each select="rskrad:RadioBandInfo">
													<xsl:apply-templates select="."/>
													<xsl:if test="position() != last()">;<br/>
														<br/>
													</xsl:if>
												</xsl:for-each>
											</td>
										</tr>
										<xsl:if test="rskrad:Quantity">
											<tr>
												<td class="common" width="50%">Количество</td>
												<td>
													<xsl:apply-templates mode="Measure" select="rskrad:Quantity"/>
												</td>
											</tr>
										</xsl:if>
										<xsl:if test="rskrad:Manufacturer">
											<tr>
												<td class="common" width="50%">Изготовитель</td>
												<td>
													<xsl:apply-templates select="rskrad:Manufacturer"/>
												</td>
											</tr>
										</xsl:if>
										<xsl:if test="rskrad:Country">
											<tr>
												<td class="common" width="50%">Страна изготовителя</td>
												<td>
													<xsl:for-each select="rskrad:Country">
														<xsl:apply-templates select="."/>
														<xsl:if test="position()!=last()">
															<br/>
														</xsl:if>
													</xsl:for-each>
												</td>
											</tr>
										</xsl:if>
										<xsl:if test="rskrad:OtherInfo">
											<tr>
												<td class="common" width="50%">Иная техническая информация</td>
												<td>
													<xsl:for-each select="rskrad:OtherInfo">
														<xsl:apply-templates select="."/>
													</xsl:for-each>
												</td>
											</tr>
										</xsl:if>
										<xsl:if test="../rskrad:DocumentInfo/rskrad:DateTo">
											<tr>
												<td class="common" width="50%">Срок действия</td>
												<td>
													<xsl:apply-templates select="../rskrad:DocumentInfo/rskrad:DateTo" mode="russian_date"/>
												</td>
											</tr>
										</xsl:if>
									</tbody>
								</table>
							</div>
						</xsl:for-each>
					</xsl:when>
				</xsl:choose>
			</body>
		</html>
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
	<!-- Шаблон для типа RUScat_ru:SubjectDetailsTypee -->
	<xsl:template match="rskrad:Manufacturer">
		<xsl:for-each select="*">
			<xsl:choose>
				<xsl:when test="local-name()='OrganizationLanguage'">
					<xsl:text>Код языка для заполнения наименования: </xsl:text>
					<xsl:apply-templates select="."/>
				</xsl:when>
				<xsl:when test="local-name()='RFOrganizationFeatures'">
					<xsl:for-each select=".">
						<xsl:for-each select="*">
							<xsl:if test="local-name()='OGRN'">ОГРН/ОГРНИП: </xsl:if>
							<xsl:if test="local-name()='INN'">ИНН: </xsl:if>
							<xsl:if test="local-name()='KPP'">КПП: </xsl:if>
							<xsl:apply-templates select="."/>
							<xsl:if test="position()!=last()">
								<xsl:text>, </xsl:text>
							</xsl:if>
						</xsl:for-each>
					</xsl:for-each>
				</xsl:when>
				<xsl:when test="local-name()='RKOrganizationFeatures'">
					<xsl:for-each select=".">
						<xsl:for-each select="*">
							<xsl:if test="local-name()='BIN'">БИН: </xsl:if>
							<xsl:if test="local-name()='IIN'">ИИН: </xsl:if>
							<xsl:if test="local-name()='ITN'">ИТН: </xsl:if>
							<xsl:choose>
								<xsl:when test="local-name()='ITN'">
									Категория лица: <xsl:apply-templates select="./cat_ru:CategoryCode"/>, Код КАТО: <xsl:apply-templates select="./cat_ru:KATOCode"/>
									<xsl:if test="./cat_ru:RNN">
										<xsl:text>, РНН: </xsl:text>
										<xsl:apply-templates select="./cat_ru:RNN"/>
									</xsl:if>
									<xsl:if test="./cat_ru:ITNReserv">
										<xsl:text>, Резерв для ИТН: </xsl:text>
										<xsl:apply-templates select="./cat_ru:ITNReserv"/>
									</xsl:if>
								</xsl:when>
								<xsl:otherwise>
									<xsl:apply-templates select="."/>
								</xsl:otherwise>
							</xsl:choose>
							<xsl:if test="position()!=last()">
								<xsl:text>, </xsl:text>
							</xsl:if>
						</xsl:for-each>
					</xsl:for-each>
				</xsl:when>
				<xsl:when test="local-name()='RBOrganizationFeatures'">
					<xsl:for-each select=".">
						<xsl:for-each select="*">
							<xsl:if test="local-name()='UNP'">УНП: </xsl:if>
							<xsl:if test="local-name()='RBIdentificationNumber'">Идентификационный номер физ. лица: </xsl:if>
							<xsl:apply-templates select="."/>
							<xsl:if test="position()!=last()">
								<xsl:text>, </xsl:text>
							</xsl:if>
						</xsl:for-each>
					</xsl:for-each>
				</xsl:when>
				<xsl:when test="local-name()='RAOrganizationFeatures'">
					<xsl:for-each select=".">
						<xsl:for-each select="*">
							<xsl:if test="local-name()='UNN'">УНН: </xsl:if>
							<xsl:if test="local-name()='SocialServiceNumber'">НЗОУ: </xsl:if>
							<xsl:if test="local-name()='SocialServiceCertificate'">Номер справки об отсутствии НЗОУ: </xsl:if>
							<xsl:apply-templates select="."/>
							<xsl:if test="position()!=last()">
								<xsl:text>, </xsl:text>
							</xsl:if>
						</xsl:for-each>
					</xsl:for-each>
				</xsl:when>
				<xsl:when test="local-name()='KGOrganizationFeatures'">
					<xsl:for-each select=".">
						<xsl:for-each select="*">
							<xsl:if test="local-name()='KGINN'">ИНН: </xsl:if>
							<xsl:if test="local-name()='KGOKPO'">ОКПО: </xsl:if>
							<xsl:apply-templates select="."/>
							<xsl:if test="position()!=last()">
								<xsl:text>, </xsl:text>
							</xsl:if>
						</xsl:for-each>
					</xsl:for-each>
				</xsl:when>
				<xsl:when test="local-name()='BusinessEntityTypeCode'">
					<xsl:for-each select=".">
						<xsl:for-each select="*">
							<xsl:if test="local-name()='UnifiedCode'">Код ОПФ: </xsl:if>
							<xsl:if test="local-name()='CodeListId'">Справочник ОПФ: </xsl:if>
							<xsl:apply-templates select="."/>
							<xsl:if test="position()!=last()">
								<xsl:text>, </xsl:text>
							</xsl:if>
						</xsl:for-each>
					</xsl:for-each>
				</xsl:when>
				<xsl:when test="local-name()='UITN'">
					<xsl:for-each select=".">
						<xsl:for-each select="*">
							<xsl:if test="local-name()='UITNCode'">Код УТН: </xsl:if>
							<xsl:if test="local-name()='CountryCode'">Страна УТН: </xsl:if>
							<xsl:apply-templates select="."/>
							<xsl:if test="position()!=last()">
								<xsl:text>, </xsl:text>
							</xsl:if>
						</xsl:for-each>
					</xsl:for-each>
				</xsl:when>
				<xsl:when test="local-name()='PersonId'">
					<xsl:text>Уникальный идентификатор физ. лица: </xsl:text>
					<xsl:apply-templates select="."/>
				</xsl:when>
				<xsl:when test="local-name()='IdentityCard'">
					<xsl:text>Сведения о документе, удостоверяющем личность физ. лица: </xsl:text>
					<xsl:for-each select=".">
						<xsl:for-each select="*">
							<xsl:apply-templates select="."/>
							<xsl:if test="position()!=last()">
								<xsl:text>, </xsl:text>
							</xsl:if>
						</xsl:for-each>
					</xsl:for-each>
				</xsl:when>
				<xsl:when test="local-name()='SubjectAddressDetails'">
					<br/>Адрес: 
					<xsl:for-each select=".">
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</xsl:when>
				<xsl:when test="local-name()='CommunicationDetails'">
					<br/>
					<xsl:text>Контакты: </xsl:text>
					<xsl:apply-templates select="."/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:apply-templates select="."/>
				</xsl:otherwise>
			</xsl:choose>
			<xsl:if test="position()!=last()">
				<xsl:if test="local-name()!='SubjectAddressDetails'">
					<xsl:text>; </xsl:text>
				</xsl:if>
			</xsl:if>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:ContactType -->
	<xsl:template match="RUScat_ru:CommunicationDetails">
		<xsl:for-each select="*">
			<xsl:choose>
				<xsl:when test="local-name()='Phone'">
					<xsl:text>тел: </xsl:text>
				</xsl:when>
				<xsl:when test="local-name()='Fax'">
					<xsl:text>факс: </xsl:text>
				</xsl:when>
				<xsl:when test="local-name()='Telex'">
					<xsl:text>телекс: </xsl:text>
				</xsl:when>
				<xsl:when test="local-name()='E_mail'">
					<xsl:text>e-mail: </xsl:text>
				</xsl:when>
			</xsl:choose>
			<xsl:apply-templates select="."/>
			<xsl:if test="position()!=last()">
				<xsl:text>, </xsl:text>
			</xsl:if>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:RUAddressType -->
	<xsl:template match="RUScat_ru:SubjectAddressDetails">
		<xsl:for-each select="*">
			<xsl:if test="local-name()='AddressKindCode'">Код вида адреса: </xsl:if>
			<xsl:if test="local-name()='PostalCode'">Почтовый индекс: </xsl:if>
			<xsl:if test="local-name()='OKTMO'">ОКТМО: </xsl:if>
			<xsl:if test="local-name()='OKATO'"> ОКАТО: </xsl:if>
			<xsl:if test="local-name()='KLADR'">Код КЛАДР: </xsl:if>
			<xsl:if test="local-name()='AOGUID'">Глобальный ИД по ФИАС: </xsl:if>
			<xsl:if test="local-name()='AOID'">Уникальный ИД по ФИАС: </xsl:if>
			<xsl:if test="local-name()='TerritoryCode'">Код единицы административно - территориального деления: </xsl:if>
			<xsl:if test="local-name()='PostOfficeBoxId'">Номер а/я: </xsl:if>
			<xsl:choose>
				<xsl:when test="local-name()='CountryCode'">
					<xsl:if test="not(../RUScat_ru:CountryName)">
						<xsl:apply-templates select="."/>
					</xsl:if>
				</xsl:when>
				<xsl:otherwise>
					<xsl:apply-templates select="."/>
					<xsl:if test="local-name()='CountryName'">
						<xsl:if test="../RUScat_ru:CountryCode"> (<xsl:apply-templates select="../RUScat_ru:CountryCode"/>)</xsl:if>
					</xsl:if>
				</xsl:otherwise>
			</xsl:choose>
			<xsl:if test="position()!=last()">, </xsl:if>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа rskrad:RadioBandInfoType-->
	<xsl:template match="rskrad:RadioBandInfo">
		<xsl:for-each select="*">
			<xsl:if test="local-name()='RadioFrequencyChannelOrdinal'">№ п/п радиочастоты (полосы радиочастот, радиочастотного канала): </xsl:if>
			<xsl:if test="local-name()='RadioFrequencyMeasure'">Значение радиочастоты: </xsl:if>
			<xsl:if test="local-name()='MinRadioFrequencyMeasure'">Минимальное значение полосы радиочастот (радиочастотного канала): </xsl:if>
			<xsl:if test="local-name()='MaxRadioFrequencyMeasure'">Максимальное значение полосы радиочастот (радиочастотного канала): </xsl:if>
			<xsl:if test="local-name()='NominalRadioFrequencyMeasure'">Номинальное значение радиочастоты: </xsl:if>
			<xsl:if test="local-name()='DeviationRadioFrequencyMeasure'">Значение отклонения от номинального значения радиочастоты: </xsl:if>
			<xsl:if test="local-name()='RadioBandStr'">Полоса радиочастот, радиочастотный канал или радиочастота РЭС или ВЧУ: </xsl:if>
			<xsl:if test="local-name()='MeasureUnitNameRadioBand'">Наименование ед. изм. частоты для Полосы радиочастот, радиочастотного канала или радиочастот РЭС или ВЧУ: </xsl:if>
			<xsl:choose>
				<xsl:when test="contains(local-name(), 'FrequencyMeasure')">
					<xsl:apply-templates mode="Measure" select="."/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:apply-templates select="."/>
				</xsl:otherwise>
			</xsl:choose>
			<xsl:if test="position()!=last()">
				<xsl:text>,</xsl:text>
				<br/>
			</xsl:if>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:SupplementaryQuantityType -->
	<xsl:template match="*" mode="Measure">
		<xsl:value-of select="translate(cat_ru:GoodsQuantity, '.', ',')"/>
		<xsl:if test="cat_ru:MeasureUnitQualifierName">
			<xsl:text> </xsl:text>
			<xsl:apply-templates select="cat_ru:MeasureUnitQualifierName"/>
		</xsl:if>
		<xsl:if test="cat_ru:MeasureUnitQualifierCode">
			<xsl:text> (</xsl:text>
			<xsl:apply-templates select="cat_ru:MeasureUnitQualifierCode"/>
			<xsl:text>)</xsl:text>
		</xsl:if>
	</xsl:template>
	<xsl:template match="rskrad:DocumentInfo | rskrad:Contract">
		<span>
			<xsl:if test="rskrad:ConclusionNumber">
			  Номер: <xsl:apply-templates select="rskrad:ConclusionNumber"/>
			</xsl:if>
			<!--xsl:value-of select="cat_ru:PrDocumentName"/>
         <xsl:if test="cat_ru:PrDocumentNumber">
			№ <xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
         </xsl:if>
         <br/>
         <xsl:if test="cat_ru:PrDocumentDate">
			создан(о) 
			<xsl:call-template name="russian_date">
               <xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
            </xsl:call-template>
         </xsl:if-->
		</span>
		<br/>
		<xsl:if test="rskrad:DateTo">
			<span>Действителен до </span>
			<xsl:apply-templates select="rskrad:DateTo" mode="russian_date"/>
			<br/>
		</xsl:if>
		<!--xsl:if test="sq_cat:ConclusionType">
         <span>
			Тип заключения: 
			<xsl:value-of select="sq_cat:ConclusionType"/>
         </span>
         <br/>
      </xsl:if-->
		<xsl:if test="rskrad:DocId">
			<span>
			Id документа:
			<xsl:apply-templates select="rskrad:DocId"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:choose>
			<xsl:when test="rskrad:DocType=1">
				<span>Тип документа: Временный ввоз РЭС</span>
				<br/>
			</xsl:when>
			<xsl:when test="rskrad:DocType=2">
				<span>Тип документа: Ввоз РЭС для личного использования</span>
				<br/>
			</xsl:when>
		</xsl:choose>
		<xsl:if test="rskrad:ChangeDate">
			<span>
			Дата последнего изменения: 
			<xsl:apply-templates select="rskrad:ChangeDate" mode="russian_date"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:if test="rskrad:Status">
			<span>
			Статус разрешения на ввоз: 
			<xsl:apply-templates select="rskrad:Status"/>
			</span>
			<br/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="rskrad:Owner | rskrad:OrganizationName">
		<!--xsl:if test="cat_ru:OrganizationLanguage">
		Язык заполнения: 
		<xsl:apply-templates select="cat_ru:OrganizationLanguage"/>
			<br/>
		</xsl:if-->
		<xsl:apply-templates select="cat_ru:OrganizationName"/>
		<xsl:if test="cat_ru:ShortName">
			<xsl:if test="cat_ru:OrganizationName">
				<xsl:text> (</xsl:text>
			</xsl:if>
			<xsl:apply-templates select="cat_ru:ShortName"/>
			<xsl:if test="cat_ru:OrganizationName">
				<xsl:text>)</xsl:text>
			</xsl:if>
		</xsl:if>
		<xsl:text> </xsl:text>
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
		<!--xsl:if test="rskrad:OwnerId">
			<span>
			<xsl:text> Идентификатор владельца в ЕИС: </xsl:text>
			<xsl:apply-templates select="rskrad:OwnerId"/>
			</span>
		</xsl:if>
		<xsl:if test="rskrad:OwnerVersionId">
			<span>	
			<xsl:text> Идентификатор версии владельца в ЕИС: </xsl:text>
			<xsl:apply-templates select="rskrad:OwnerVersionId"/>
			</span>
		</xsl:if-->
	</xsl:template>
	<xsl:template match="cat_ru:RFOrganizationFeatures">
		<xsl:if test="cat_ru:INN">
			<span>
				<xsl:text> ИНН: </xsl:text>
				<xsl:apply-templates select="cat_ru:INN"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:if test="cat_ru:KPP">
			<span>
				<xsl:text> КПП: </xsl:text>
				<xsl:apply-templates select="cat_ru:KPP"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:if test="cat_ru:OGRN">
			<span>
				<xsl:text> ОГРН: </xsl:text>
				<xsl:apply-templates select="cat_ru:OGRN"/>
			</span>
		</xsl:if>
	</xsl:template>
	<xsl:template match="cat_ru:RBOrganizationFeatures">
		<xsl:if test="cat_ru:UNP">
			<span>
				<xsl:text> УНП: </xsl:text>
				<xsl:apply-templates select="cat_ru:UNP"/>
			</span>
		</xsl:if>
		<xsl:if test="cat_ru:RBIdentificationNumber">
			<span>
				<xsl:text> Идентификационный номер: </xsl:text>
				<xsl:apply-templates select="cat_ru:RBIdentificationNumber"/>
			</span>
		</xsl:if>
	</xsl:template>
	<xsl:template match="cat_ru:RKOrganizationFeatures">
		<xsl:if test="cat_ru:BIN">
			<span>
				<xsl:text> БИН: </xsl:text>
				<xsl:apply-templates select="cat_ru:BIN"/>
			</span>
		</xsl:if>
		<xsl:if test="cat_ru:IIN">
			<span>
				<xsl:text> ИИН: </xsl:text>
				<xsl:apply-templates select="cat_ru:IIN"/>
			</span>
			<br/>
		</xsl:if>
		<xsl:for-each select="cat_ru:ITN">
			<span>
				<xsl:text> ИТН: </xsl:text>
				<xsl:apply-templates select="cat_ru:CategoryCode"/>/<xsl:apply-templates select="cat_ru:KATOCode"/>/<xsl:apply-templates select="cat_ru:RNN"/>
				<xsl:if test="cat_ru:ITNReserv">/<xsl:apply-templates select="cat_ru:ITNReserv"/>
				</xsl:if>
			</span>
		</xsl:for-each>
	</xsl:template>
	<xsl:template match="rskrad:ResItem">
		<tr>
			<td>
				<xsl:apply-templates select="rskrad:ResType"/>
			</td>
			<td>
				<xsl:apply-templates select="rskrad:Numeric"/>
			</td>
			<td>
				<xsl:apply-templates select="rskrad:Model"/>
			</td>
			<td>
				<xsl:apply-templates select="rskrad:Manufacturer"/>
			</td>
			<td>
				<xsl:apply-templates select="rskrad:Quantity/cat_ru:GoodsQuantity"/> <xsl:if test="rskrad:Quantity/cat_ru:MeasureUnitQualifierName">
					<xsl:apply-templates select="rskrad:Quantity/cat_ru:MeasureUnitQualifierName"/>
				</xsl:if>
				<xsl:if test="rskrad:Quantity/cat_ru:MeasureUnitQualifierCode"> (<xsl:apply-templates select="rskrad:Quantity/cat_ru:MeasureUnitQualifierCode"/>)</xsl:if>
			</td>
			<td>
				<xsl:for-each select="rskrad:Country">
					<xsl:apply-templates select="."/>
					<br/>
				</xsl:for-each>
			</td>
		</tr>
	</xsl:template>
</xsl:stylesheet>
