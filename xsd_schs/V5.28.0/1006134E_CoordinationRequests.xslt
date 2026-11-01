<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet exclude-result-prefixes="coorr cat_ru" version="1.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:coorr="urn:customs.ru:Information:CustomsDocuments:CoordinationRequests:5.24.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0">
	<xsl:output encoding="UTF-8" indent="yes" method="html" version="1.0"/>
	<xsl:template match="/">
		<xsl:apply-templates/>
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
	<xsl:template name="russian_date_gtd">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>
				<xsl:value-of select="substring($dateIn,6,2)"/>
				<xsl:value-of select="substring($dateIn,3,2)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template name="russian_fulldate_gtd">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>
				<xsl:value-of select="substring($dateIn,6,2)"/>
				<xsl:value-of select="substring($dateIn,1,4)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="coorr:CoordinationRequests">
		<html>
			<head>
				<META CONTENT="text/html; charset=UTF-8" HTTP-EQUIV="Content-Type"/>
				<title>Направление для принятия решений структурным подразделением таможни</title>
				<style type="text/css">
				body {
					text-align: center;
						background: #cccccc;
						}
						
					div.page {
						width: 267mm;
						margin-top: 6pt;
						margin-bottom: 6pt;
						padding:	10mm;
						padding-left:	20mm;
						background: #ffffff;
						border: solid 1pt #000000;
						font-family: Arial;
						font-size: 11pt;
						}
						
					.bordered {
						border: solid 1pt #000000;
						padding-top:4pt;
						padding-bottom:4pt;
						font-family: Arial;
						font-size: 11pt;
						}

					.value{
						border-bottom: solid 1px black;
						}
						
					table{
						width: 100%;
						border: 0;
						empty-cells: show;
						border-collapse: collapse;
						margin-top: 1px;
						}

					.underlined {
						border-bottom: solid 0.5pt #000000;
						}
						
					p.NumberDate {
						font-weight: bold;
						}
						
					.graph {
						font-family: Arial;
						font-size: 11pt;
						}
					td {
						font-family: Arial;
						font-size: 11pt;
						padding: 4pt;
						}
	
					.graphMain {
						font-family: Arial;
						font-size: 11pt;
						font-weight: bold;
						}
						
						.graphLittle {
						font-family: Arial;
						font-size: 7pt;
						}
						
						.graphNo {
							font-family: Arial;
							font-size: 11pt;
							font-weight: bold;
							}
				</style>
			</head>
			<body>
				<div class="page">
					<table border="0" cellspacing="0" width="100%">
						<tr>
							<td align="center">
								<span class="graphMain">
									<xsl:text>Направление для принятия решений структурным подразделением таможни</xsl:text>
									<br/>
									<xsl:text>рег. № </xsl:text>
									<xsl:apply-templates select="coorr:GTDID"/>
									<xsl:text> - </xsl:text>
									<xsl:value-of select="coorr:CoordReqNumber"/>
								</span>
							</td>
						</tr>
						<tr>
							<td>
								<br/>
							</td>
						</tr>
						<tr>
							<td style="text-indent: 5%;text-align: justify;">
								<xsl:text>По ДТ № </xsl:text>
								<xsl:apply-templates select="coorr:GTDID"/>
								<xsl:text> требуется принятие решения (решений) в соответствии с профилем риска по следующему направлению деятельности:</xsl:text>
							</td>
						</tr>
						<tr>
							<td>
								<br/>
							</td>
						</tr>
						<xsl:for-each select="coorr:MeasureList">
							<tr>
								<td>
									<xsl:value-of select="position()"/>
									<xsl:text>. </xsl:text>
									<xsl:text>Мера: </xsl:text>
									<xsl:value-of select="coorr:MeasureCode"/>
								</td>
							</tr>
							<tr>
								<td>
									<table width="100%">
										<tbody>
											<tr>
												<td width="20%" align="center" class="bordered">
													<xsl:text>Товар</xsl:text>
												</td>
												<td width="40%" align="center" class="bordered">
													<xsl:text>№ профиля риска и его версия</xsl:text>
												</td>
												<td width="40%" align="center" class="bordered">
													<xsl:text>Решение</xsl:text>
												</td>
											</tr>
											<xsl:variable name="cnt_goods" select="count(coorr:GoodsPRInfo)"/>
											<xsl:for-each select="coorr:GoodsPRInfo">
												<tr>
													<td class="bordered">
														<xsl:choose>
															<xsl:when test="coorr:GoodsNumber='0'">
																<xsl:text>Все товары</xsl:text>
															</xsl:when>
															<xsl:otherwise>
																<xsl:text>Товар № </xsl:text>
																<xsl:value-of select="coorr:GoodsNumber"/>
															</xsl:otherwise>
														</xsl:choose>
													</td>
													<td class="bordered">
														<xsl:value-of select="coorr:PRRegKind"/>
														<xsl:text>/</xsl:text>
														<xsl:value-of select="coorr:PRRegCustomCode"/>
														<xsl:text>/</xsl:text>
														<xsl:call-template name="russian_fulldate_gtd">
															<xsl:with-param name="dateIn" select="coorr:PRRegDate"/>
														</xsl:call-template>
														<xsl:text>/</xsl:text>
														<xsl:value-of select="coorr:PRRegNumber"/>
														<xsl:text> (</xsl:text>
														<xsl:value-of select="coorr:PRVersion"/>
														<xsl:text>)</xsl:text>
													</td>
													<td class="bordered"/>
												</tr>
											</xsl:for-each>
										</tbody>
									</table>
								</td>
							</tr>
						</xsl:for-each>
						<tr>
							<td>
								<br/>
							</td>
						</tr>
						<tr>
							<td>
								<table>
									<tbody>
										<tr>
											<td width="35%">
												<xsl:text>Должностное лицо таможенного поста:</xsl:text>
											</td>
											<td width="20%" class="value">
												<xsl:text> </xsl:text>
											</td>
											<td width="5%">
												<xsl:text> </xsl:text>
											</td>
											<td width="45%">
												<xsl:text>(</xsl:text>
												<xsl:value-of select="coorr:CreateUserNameFIO/cat_ru:PersonSurname"/> 
												<xsl:text> </xsl:text>
												<xsl:value-of select="coorr:CreateUserNameFIO/cat_ru:PersonName"/>
												<xsl:if test="coorr:CreateUserNameFIO/cat_ru:PersonMiddleName">
													<xsl:text> </xsl:text>
													<xsl:value-of select="coorr:CreateUserNameFIO/cat_ru:PersonMiddleName"/> 
												</xsl:if>
												<xsl:text>)</xsl:text>
											</td>
										</tr>
									</tbody>
								</table>
							</td>
						</tr>
						<tr>
							<td>
								<br/>
							</td>
						</tr>
						<tr>
							<td>
								<xsl:text>&#171;</xsl:text>
								<xsl:value-of select="substring(coorr:CoordReqTime,1,2)"/>
								<xsl:text>&#187;&#160;ч.&#160;&#171;</xsl:text>
								<xsl:value-of select="substring(coorr:CoordReqTime,4,2)"/>
								<xsl:text>&#187;&#160;мин.&#160;&#171;</xsl:text>
								<xsl:value-of select="substring(coorr:CoordReqDate,9,2)"/>
								<xsl:text>&#187;&#160;</xsl:text>
								<xsl:choose>
									<xsl:when test="substring(coorr:CoordReqDate,6,2)='01'"><xsl:text>Январь </xsl:text></xsl:when>
									<xsl:when test="substring(coorr:CoordReqDate,6,2)='02'"><xsl:text>Февраль </xsl:text></xsl:when>
									<xsl:when test="substring(coorr:CoordReqDate,6,2)='03'"><xsl:text>Март </xsl:text></xsl:when>
									<xsl:when test="substring(coorr:CoordReqDate,6,2)='04'"><xsl:text>Апрель </xsl:text></xsl:when>
									<xsl:when test="substring(coorr:CoordReqDate,6,2)='05'"><xsl:text>Май </xsl:text></xsl:when>
									<xsl:when test="substring(coorr:CoordReqDate,6,2)='06'"><xsl:text>Июнь </xsl:text></xsl:when>
									<xsl:when test="substring(coorr:CoordReqDate,6,2)='07'"><xsl:text>Июль </xsl:text></xsl:when>
									<xsl:when test="substring(coorr:CoordReqDate,6,2)='08'"><xsl:text>Август </xsl:text></xsl:when>
									<xsl:when test="substring(coorr:CoordReqDate,6,2)='09'"><xsl:text>Сентябрь </xsl:text></xsl:when>
									<xsl:when test="substring(coorr:CoordReqDate,6,2)='10'"><xsl:text>Октябрь </xsl:text></xsl:when>
									<xsl:when test="substring(coorr:CoordReqDate,6,2)='11'"><xsl:text>Ноябрь </xsl:text></xsl:when>
									<xsl:when test="substring(coorr:CoordReqDate,6,2)='12'"><xsl:text>Декабрь </xsl:text></xsl:when>
								</xsl:choose>
								<xsl:value-of select="substring(coorr:CoordReqDate,1,4)"/>
								<xsl:text>&#160;г. (дата и время формирования направления)</xsl:text>
							</td>
						</tr>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	<xsl:template match="coorr:GTDID">
		<xsl:value-of select="cat_ru:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:call-template name="russian_date_gtd">
			<xsl:with-param name="dateIn" select="cat_ru:RegistrationDate"/>
		</xsl:call-template>
		<xsl:text>/</xsl:text>
		<xsl:value-of select="cat_ru:GTDNumber"/>
	</xsl:template>
</xsl:stylesheet>
