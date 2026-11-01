<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:gcqe_req="urn:customs.ru:Information:SQDocuments:GisGmpQuittancesExportRequest:5.24.0">
	<!-- Шаблон для типа GisGmpQuittancesExportRequestType -->
	<xsl:template match="gcqe_req:GisGmpQuittancesExportRequest">
		<html>
			<head>
				<style>
					body
					{background: #cccccc;}

					div
					{/*white-space: nowrap;*/}

					div.page
					{width: 190mm;
					margin-top: 3pt;
					margin-bottom: 3pt;
					padding: 5mm 5mm 5mm 5mm;
					background: #ffffff;
					border: solid 0pt #000000;}

					.marg-top
					{margin-top:5mm;}

					table
					{width: 100%;
					border: 0;
					empty-cells: show;
					border-collapse: collapse;
					margin-top: 1px;}

					table.border tr td
					{border: 1px solid gray;}

					table.w190 tr
					{font-family: Arial;
					font-size: 12pt;
					border: 1px solid black\}

					.graph
					{font-family: Arial;
					font-size: 10pt;}

					.value
					{border-bottom: solid 0px black;}

					div.title, tr.title td
					{font-weight:bold;}

					.bordered
					{border-collapse: collapse;}

					td.bordered
					{border: solid 1px windowtext;}

					td.graphMain
					{vertical-align:top;
					padding: 1mm 2mm 1mm 2mm;
					border: 1px solid black;
					font-family: Arial;
					font-size: 11pt;}

					td.value.graphMain
					{padding: 1mm 2mm 1mm 2mm;
					vertical-align:top;
					border: 1px solid black;
					font-family: Arial;
					font-size: 10pt;}
				</style>
			</head>
			<body>
				<div class="page">
					<table>
						<tbody>
							<tr>
								<td align="center">
									<font size="4">
										<b>Запрос информации о результатах квитирования начисления в ГИС ГМП</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/> 
					<table class="w190">
						<tr>
							<td class="graphMain" style="width:50%">Уникальный идентификатор документа</td>
							<td class="graphMain"  style="width:50%">
								<xsl:value-of select="cat_ru:DocumentID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="gcqe_req:OriginatorID">
						<br/>
						<table class="w190">
							<tr>
								<td class="graphMain" style="width:50%">УРН участника</td>
								<td class="graphMain"  style="width:50%">
									<xsl:value-of select="cat_ru:OriginatorID"/>
								</td>
							</tr>
							<xsl:if test="gcqe_req:Paging">
								<tr>
									<td class="graphMain" style="width:100%" align="center" colspan="2">
										Параметры постраничного предоставления из ГИС ГМП информации
									</td>
								</tr>
								<tr>
									<td class="graphMain" style="width:50%">Номер страницы выдачи</td>
									<td class="graphMain"  style="width:50%">
										<xsl:value-of select="gcqe_req:Paging/gcqe_req:PageNumber"/>
									</td>
								</tr>
									<tr>
									<td class="graphMain" style="width:50%">Количество элементов на странице выдачи</td>
									<td class="graphMain"  style="width:50%">
										<xsl:value-of select="gcqe_req:Paging/gcqe_req:PageLength"/>
									</td>
								</tr>
							</xsl:if>
						</table>
					</xsl:if>
					<br/> 
					<xsl:if test="gcqe_req:QuittancesExportConditions">
						<table class="w190">
							<tr>
								<td  class="graphMain" style="width:50%">Тип запроса</td>
								<td  class="graphMain" style="width:50%">
									<xsl:choose>
										<xsl:when test="gcqe_req:QuittancesExportConditions/gcqe_req:Kind='QUITTANCE'">Запрос результатов квитирования, за исключением неактивных</xsl:when>
										<xsl:when test="gcqe_req:QuittancesExportConditions/gcqe_req:Kind='ALLQUITTANCE'">Запрос результатов квитирования, за исключением неактивных</xsl:when>
										<xsl:when test="gcqe_req:QuittancesExportConditions/gcqe_req:Kind='QUITTANCEMAINCHARGE'">Запрос результатов квитирования, за исключением неактивных</xsl:when>
										<xsl:when test="gcqe_req:QuittancesExportConditions/gcqe_req:Kind='ALLPOSSIBLE'">Результат
										квитирования с указанием дополнительных сведений об извещениях о приеме к исполнению распоряжений, которые несквитированы с извещением о начислении, но совпали с ним по нескольким реквизитам квитирования</xsl:when>
										<xsl:otherwise><xsl:value-of select="gcqe_req:QuittancesExportConditions/gcqe_req:Kind"/></xsl:otherwise>
									</xsl:choose>
								</td>
							</tr>
							<xsl:if test="gcqe_req:QuittancesExportConditions/gcqe_req:ChargesConditions">
								<tr>
									<td class="graphMain" style="width:100%" align="center" colspan="2">
										<b>Условия для получения информации о результатах квитирования по УИН</b>
									</td>
								</tr>
								<tr>
									<td  class="graphMain" style="width:50%">Уникальный идентификатор начисления (УИН)</td>
									<td  class="graphMain" style="width:50%">
										<xsl:for-each select="gcqe_req:QuittancesExportConditions/gcqe_req:ChargesConditions/gcqe_req:SupplierBillID">
											<xsl:if test="position() &gt; 1"><br/></xsl:if>
											<xsl:value-of select="."/>
										</xsl:for-each>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="gcqe_req:QuittancesExportConditions/gcqe_req:TimeConditions">
								<tr>
									<td class="graphMain" style="width:100%" align="center" colspan="2">
										<b>Условия для получения информации о результатах квитирования за временной интервал</b>
									</td>
								</tr>
								<tr>
									<td  class="graphMain" style="width:50%">
										<xsl:text>Начальная дата: </xsl:text>
										<xsl:call-template name="russian_date"><xsl:with-param name="dateIn" select="gcqe_req:QuittancesExportConditions/gcqe_req:TimeConditions/gcqe_req:TimeInterval/gcqe_req:StartDate"/></xsl:call-template>
									</td>
									<td  class="graphMain" style="width:50%">
										<xsl:text>Конечная дата: </xsl:text>
										<xsl:call-template name="russian_date"><xsl:with-param name="dateIn" select="gcqe_req:QuittancesExportConditions/gcqe_req:TimeConditions/gcqe_req:TimeInterval/gcqe_req:EndDate"/></xsl:call-template>
									</td>
								</tr>
								<xsl:if test="gcqe_req:QuittancesExportConditions/gcqe_req:TimeConditions/gcqe_req:Beneficiary">
									<tr>
										<td class="graphMain" style="width:100%" align="center" colspan="2">
											Идентификация получателя средств
										</td>
									</tr>
									<tr>
										<td  class="graphMain" style="width:50%" align="center">
											ИНН
										</td>
										<td  class="graphMain" style="width:50%" align="center">
											КПП
										</td>
									</tr>
									<xsl:for-each select="gcqe_req:QuittancesExportConditions/gcqe_req:TimeConditions/gcqe_req:Beneficiary">
										<tr>
											<td  class="graphMain" style="width:50%" align="center">
												<xsl:value-of select="gcqe_req:INN"/>
											</td>
											<td  class="graphMain" style="width:50%" align="center">
												<xsl:value-of select="gcqe_req:KPP"/>
											</td>
										</tr>
									</xsl:for-each>
								</xsl:if>
								<xsl:if test="gcqe_req:QuittancesExportConditions/gcqe_req:TimeConditions/gcqe_req:KBK">
									<tr>
										<td class="graphMain" style="width:100%" align="center" colspan="2">
											КБК
										</td>
									</tr>
									<xsl:for-each select="gcqe_req:QuittancesExportConditions/gcqe_req:TimeConditions/gcqe_req:KBK">
										<tr>
											<td class="graphMain" style="width:100%" align="center" colspan="2">
												<xsl:value-of select="."/>
											</td>
										</tr>
									</xsl:for-each>
								</xsl:if>
							</xsl:if>
						</table>
					</xsl:if>
				</div>
			</body>
		</html>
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
