<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet exclude-result-prefixes="ExCnc" version="1.0" xmlns:ExCnc="urn:customs.ru:Information:CustomsDocuments:ExportCancellation:5.24.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:catSCVV="urn:customs.ru:SCVVCommonAggregateTypesCust:5.24.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<!-- Уведомление об аннулировании фактического вывоза товаров -->
	<xsl:output encoding="UTF-8" indent="yes" method="html" version="5.0"/>
	<xsl:template match="/">
		<xsl:apply-templates/>
	</xsl:template>
	<!--шаблон для преобразования даты формата "yyyy-mm-dd" в формат "dd.mm.yyyy"-->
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
	<!--шаблон для преобразования даты формата "yyyy-mm-dd" в формат "ddmmyy" для использования в регистрационных номерах-->
	<xsl:template name="russian_date_td">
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
	<xsl:template match="ExCnc:ExportCancellation">
		<html>
			<head>
				<META CONTENT="text/html; charset=UTF-8" HTTP-EQUIV="Content-Type"/>
				<title>
Уведомление об аннулировании фактического вывоза товаров
</title>
				<style type="text/css">
				body {
					text-align: center;
						background: #cccccc;
						}
						
					    div.page {
						border: solid 1pt #000000;
						margin-top: 6pt;
						margin-bottom: 6pt;
						padding: 10mm;
						padding-left: 15mm;
						background: #ffffff;
						width: 210mm;
						}
						
						table { 
						width:180mm 
						border: solid  2pt #ffffff;
						border-collapse: collapse; 
						cellspacing:0;
						}
							
						.bheader {
						border: solid 1pt #bbbbbb;
						text-align:center;
						padding-left:	5pt;
						padding-top:4pt;
						padding-bottom:4pt;
						font-family: Arial;
						font-size: 10pt;
						font-weight: bold;
						background: #CFECEC;
						}			
						
						p {
						text-indent: 5pt;
					    padding-top:4pt;
						padding-bottom:4pt;
						font-family: Arial;
						font-size: 11pt;
						}
						
					    .b0 {
						border: solid 1pt #bbbbbb;
						padding-left: 5pt;
					    padding-top:4pt;
						padding-bottom:4pt;
						margin-left:4pt;
						font-family: Arial;
						font-size: 9pt;
						font-weight: bold;
						background: #ffffff;
   					    }
					    
					   .b1 {
						border: solid 1pt #bbbbbb;
					    padding-left: 20pt;	
						padding-top:4pt;
						padding-bottom:4pt;
						font-family: Arial;
						font-size: 9pt;
						background: #ffffff;
						}
						
					    .b1h {
						border: solid 1pt #bbbbbb;
					    text-indent: 20pt;	
						padding-top:4pt;
						padding-bottom:4pt;
						font-family: Arial;
						font-size: 9pt;
						font-weight: bold;
						background: #ffffff;
						}
						
						.b2 {
						border: solid 1pt #bbbbbb;
					    padding-left: 40pt;	
						padding-top:4pt;
						padding-bottom:4pt;
						font-family: Arial;
						font-size: 9pt;
						background: #ffffff;
						}
						
						
						.b3 {
						border: solid 1pt #bbbbbb;
					    text-indent: 60pt;	
						padding-top:4pt;
						padding-bottom:4pt;
						font-family: Arial;
						font-size: 9pt;
						background: #ffffff;						
						}
						
						.b4 {
						border: solid 1pt #bbbbbb;
					    text-indent: 80pt;	
						padding-top:4pt;
						padding-bottom:4pt;
						font-family: Arial;
						font-size: 9pt;
						background: #ffffff;						
						}
						
						.btext {
						border: solid 1pt #bbbbbb;
					    padding-left:	5pt;
					    padding-top:4pt;
						padding-bottom:4pt;
						font-family: Arial;
						font-size: 9pt;
						background: #ffffff;
						}
						
				</style>
			</head>
			<body>
				<div class="page">
					<h2>Уведомление об аннулировании фактического вывоза товаров</h2>
					<table>
						<tbody>
							<tr>
								<td class="bheader" style="width:80mm;">Поле</td>
								<td class="bheader" style="width:80mm;">Значение</td>
							</tr>
							<tr>
								<td class="b0" style="width:80mm;">
		Дата и время аннулирования
		</td>
								<td class="btext" style="width:100mm;">
									<xsl:call-template name="russian_date">
										<xsl:with-param name="dateIn" select="ExCnc:ExportCancelDateTime"/>
									</xsl:call-template>
									<xsl:text> </xsl:text>
									<xsl:value-of select="substring(ExCnc:ExportCancelDateTime, 12, 5)"/>
								</td>
							</tr>
							<xsl:for-each select="ExCnc:ShipmentInfo">
								<tr>
									<td class="b0" style="width:80mm;">
			Номер ДТ, по которой аннулирован вывоз
			</td>
									<td class="btext" style="width:100mm;">
										<xsl:value-of select="catSCVV:DTID/catSCVV:CustomsCode"/>
										<xsl:text>/</xsl:text>
										<xsl:call-template name="russian_date_td">
											<xsl:with-param name="dateIn" select="catSCVV:DTID/catSCVV:RegistrationDate"/>
										</xsl:call-template>
										<xsl:text>/</xsl:text>
										<xsl:value-of select="catSCVV:DTID/catSCVV:GTDNumber"/>
										
										<xsl:if test="catSCVV:GoodsNumeric">
											<br/>
											<xsl:text>Номер товара по порядку: </xsl:text>
											<xsl:for-each select="catSCVV:DTID/catSCVV:GoodsNumeric">
												<xsl:if test="position()!=1">, </xsl:if>
												<xsl:value-of select="."/>
											</xsl:for-each>
										</xsl:if>
									</td>
								</tr>
								<tr>
									<td class="b0" style="width:80mm;">
			Таможенный номер накладной
			</td>
									<td class="btext" style="width:100mm;">
										<xsl:value-of select="catSCVV:CustomsNumber"/>
									</td>
								</tr>
							</xsl:for-each>
							<tr>
								<td class="b0" style="80mm;">
			ТО, оформивший аннулирование
			</td>
								<td class="btext" style="100mm;">
									<xsl:value-of select="ExCnc:CustomsOffice/cat_ru:Code"/>
									<xsl:if test="ExCnc:CustomsOffice/cat_ru:OfficeName"> (<xsl:value-of select="ExCnc:CustomsOffice/cat_ru:OfficeName"/>)</xsl:if>
								</td>
							</tr>
							<tr>
								<td class="b0" style="80mm;">
			Должностное лицо ТО
			</td>
								<td class="btext" style="100mm;">
									<xsl:value-of select="ExCnc:CustomsOfficial/cat_ru:PersonSurname"/>
									<xsl:text> </xsl:text>
									<xsl:value-of select="ExCnc:CustomsOfficial/cat_ru:PersonName"/>
									<xsl:text> </xsl:text>
									<xsl:value-of select="ExCnc:CustomsOfficial/cat_ru:PersonMiddleName"/>
								</td>
							</tr>
							<xsl:if test="ExCnc:CustomsOfficial/RUScat_ru:LNP">
								<tr>
									<td class="b1" style="80mm;">
			ЛНП должностного лица
			</td>
									<td class="btext" style="100mm;">
										<xsl:value-of select="ExCnc:CustomsOfficial/RUScat_ru:LNP"/>
										<xsl:if test="ExCnc:CustomsOfficial/RUScat_ru:CustomsCode">
											<xsl:text> (код ТО - </xsl:text>
											<xsl:value-of select="ExCnc:CustomsOfficial/RUScat_ru:CustomsCode"/>
											<xsl:text>)</xsl:text>
										</xsl:if>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="ExCnc:AddInfo">
								<tr>
									<td class="b0" style="width:80mm;">
			Комментарий к аннулированию фактического вывоза
			</td>
									<td class="btext" style="width:100mm;">
										<xsl:value-of select="ExCnc:AddInfo/ExCnc:ReasonCode"/>
										<xsl:if test="ExCnc:AddInfo/ExCnc:Reason">
											<br/>
											<xsl:value-of select="ExCnc:AddInfo/ExCnc:Reason"/>
										</xsl:if>
										<xsl:if test="ExCnc:AddInfo/ExCnc:AddInfoText">
											<br/>
											<xsl:value-of select="ExCnc:AddInfo/ExCnc:AddInfoText"/>
										</xsl:if>
									</td>
								</tr>
							</xsl:if>
						</tbody>
					</table>
					<xsl:if test="ExCnc:ShipmentInfo">
						<br/>
						<table style="width:180mm">
							<tbody>
								<tr>
									<td class="bheader" colspan="3">Информация о товарной партии, вывоз по которой аннулирован</td>
								</tr>
								<tr>
									<td class="b0">Таможенный номер накладной</td>
									<td class="b0">Регистрационный номер декларации</td>
									<td class="b0">Номер товара по порядку</td>
								</tr>
								<xsl:for-each select="ExCnc:ShipmentInfo">
									<tr>
										<td class="btext">
											<xsl:value-of select="catSCVV:CustomsNumber"/>
										</td>
										<td class="btext">
											<xsl:apply-templates select="catSCVV:DTID" mode="reg_num"/>
										</td>
										<td class="btext">
											<xsl:for-each select="catSCVV:DTID/catSCVV:GoodsNumeric">
												<xsl:if test="position() != 1">, </xsl:if>
												<xsl:value-of select="."/>
											</xsl:for-each>
										</td>
									</tr>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<xsl:template match="*" mode="reg_num">
		<xsl:value-of select="*[local-name() = 'CustomsCode']"/>
		<xsl:text>/</xsl:text>
		<xsl:call-template name="russian_date_td"><xsl:with-param name="dateIn" select="*[local-name() = 'RegistrationDate']"/></xsl:call-template>
		<xsl:text>/</xsl:text>
		<xsl:value-of select="*[local-name() = 'GTDNumber']"/>
	</xsl:template>
</xsl:stylesheet>
