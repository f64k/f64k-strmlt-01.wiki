<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:fc_req="urn:customs.ru:Information:SQDocuments:GisGmpForcedConfirmationRequest:5.24.0">
<xsl:template match="fc_req:GisGmpForcedConfirmationRequest">
		<html>
			<head>
				<style>
									body {
									background: #cccccc;
									}

									div
									{
									/*white-space: nowrap;*/
									}

									div.page {
									width: 190mm;
									margin-top: 3pt;
									margin-bottom: 3pt;
									padding: 5mm 5mm 5mm 5mm;
									background: #ffffff;
									border: solid 0pt #000000;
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
									
									table.w190 tr
									{
									font-family: Arial;
									font-size: 12pt;
									border: 1px solid black
									
									}


									.graph {
									font-family: Arial;
									font-size: 10pt;
									}

									.value
									{
									border-bottom: solid 0px black;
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
									padding: 1mm 2mm 1mm 2mm;
									border: 1px solid black;
									font-family: Arial;
									font-size: 11pt;
									}
									td.value.graphMain
									{
									padding: 1mm 2mm 1mm 2mm;
									vertical-align:top;
									border: 1px solid black;
									font-family: Arial;
									font-size: 10pt;
									}
					</style>
				</head>
			<body>
				<div class="page">
					<table>
						<tbody>
							<tr>
								<td align="center">
									<font size="4">
										<b>Обращение в ГИС ГМП по принудительному квитированию начисления</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/> 
					<table class="w190">
						<tr>
							<td class="graphMain" style="width:50%">Уникальный идентификатор документа ЕАИС ТО</td>
							<td class="graphMain"  style="width:50%">
								<xsl:value-of select="cat_ru:DocumentID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="fc_req:OriginatorID">
						<br/>
						<table class="w190">
							<tr>
								<td class="graphMain" style="width:50%">УРН участника косвенного взаимодействия</td>
								<td class="graphMain"  style="width:50%">
									<xsl:value-of select="fc_req:OriginatorID"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<br/>
					<table class="w190">
						<tr>
							<td class="graphMain" style="width:100%" align="center" colspan="2">
								<b>
									<xsl:choose>
										<xsl:when test="fc_req:Option/fc_req:Reconcile">Принудительное квитирование</xsl:when>
										<xsl:when test="fc_req:Option/fc_req:AnnulmentReconcile">Отмена принудительного квитирования</xsl:when>
										<xsl:when test="fc_req:Option/fc_req:ServiceProvided">Установление признака «Услуга предоставлена»</xsl:when>
										<xsl:when test="fc_req:Option/fc_req:AnnulmentServiceProvided">Отмена факта установления признака «Услуга предоставлена»</xsl:when>
										<xsl:when test="fc_req:Option/fc_req:ExcludeQuittance">Исключение из автоматического квитирования платежа с начислением</xsl:when>
										<xsl:when test="fc_req:Option/fc_req:AnnulmentExcludeQuittance">Включение в автоматическое квитирование платежа с начислением</xsl:when>
									</xsl:choose>
								</b>
							</td>
						</tr>
						<xsl:apply-templates mode="data" select="fc_req:Option/fc_req:Reconcile"/>
						<xsl:apply-templates mode="data" select="fc_req:Option/fc_req:AnnulmentReconcile"/>
						<xsl:apply-templates mode="data" select="fc_req:Option/fc_req:ServiceProvided"/>
						<xsl:apply-templates mode="data" select="fc_req:Option/fc_req:AnnulmentServiceProvided"/>
						<xsl:apply-templates mode="data" select="fc_req:Option/fc_req:ExcludeQuittance"/>
						<xsl:apply-templates mode="data" select="fc_req:Option/fc_req:AnnulmentExcludeQuittance"/>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	<xsl:template match="*" mode="data">
		<xsl:if test="fc_req:SupplierBillID">
			<tr>
				<td  class="graphMain" style="width:50%">Уникальный идентификатор начисления (УИН)</td>
				<td  class="graphMain" style="width:50%">
					<xsl:value-of select="fc_req:SupplierBillID"/>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="fc_req:PaymentNotLoaded">
			<tr>
				<td  class="graphMain" style="width:50%">Признак принудительного квитирования начисления</td>
				<td  class="graphMain" style="width:50%">
					<xsl:choose>
						<xsl:when test="fc_req:PaymentNotLoaded = 'true' or fc_req:PaymentNotLoaded = '1'">Сквитировано с отсутствующим в ГИС ГМП платежом</xsl:when>
						<xsl:otherwise>Отсутствует</xsl:otherwise>
					</xsl:choose>
				</td>
			</tr>
		</xsl:if>
		<xsl:if test="fc_req:PaymentId or fc_req:PaymentDataInfo/fc_req:PaymentId or fc_req:PaymentDataID/fc_req:PaymentId">
			<tr>
				<td  class="graphMain" style="width:50%">Идентификаторы платежей</td>
				<td  class="graphMain" style="width:50%">
					<xsl:for-each select="fc_req:PaymentId">
						<xsl:if test="position() &gt; 1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
					<xsl:for-each select="fc_req:PaymentDataInfo/fc_req:PaymentId">
						<xsl:if test="position() &gt; 1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
					<xsl:for-each select="fc_req:PaymentDataID/fc_req:PaymentId">
						<xsl:if test="position() &gt; 1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
			</tr>
		</xsl:if>
	</xsl:template>
</xsl:stylesheet>
