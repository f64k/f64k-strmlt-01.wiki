<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:acbr="urn:customs.ru:Information:ELSDocuments:ELSAccountBalanceReq:5.24.0">
	<xsl:template match="acbr:ELSAccountBalanceReq">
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
			width: 180mm;
			max-width: 180mm;
			margin: 10px auto;
			margin-top: 6pt;
			margin-bottom: 6pt;
			padding: 10mm;
			padding-left: 20mm;
			background: #ffffff;
			border: solid 1pt #000000;
			page-break-after: always;
			}

			.marg-top
			{
			margin-top:5mm;
			}

			table
			{
			table-layout: fixed;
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

			.border_bottom
			{
			border-bottom: 1px solid black;
			}

			.graphMain
			{
			font-family: Arial;
			font-size: 11pt;
			}

			.graphLittle 
			{
			font-family: Arial;
			font-size: 7pt;
			}
	
			.graphDelim 
			{
			font-family: Arial;
			font-size: 4pt;
			}

			td.graphMain
			{
			vertical-align:top;
			}
			td.value.graphMain
			{
			vertical-align:top;
			}

			.graphHeader
			{
			font-family: Arial;
			font-size: 12pt;
			font-weight:bold;
			}

			td.graphHeader
			{
			vertical-align:top;
			}
			td.value.graphHeader
			{
			vertical-align:bottom;
			}

			.normal
			{
			font-size: 11pt;
			font-family:Arial;
			}					

			.bold
			{
			font-weight: bold;
			font-family:Arial;
			font-size: 11pt;
			}		

			.italic
			{
			font-style: italic;
			font-family:Arial;
			font-size: 11pt;
			}		
			
			.delim {
				height: 7pt;
			}

			.delim_3 {
				height: 3pt;
			}
								</style>
			</head>
			<body>
				<div class="page">
					<table width="100%" class="graphMain">
						<tbody>
							<tr>
								<td align="center" class="graphHeader">Запрос остатков по лицевому счету участника ВЭД<br/>
									<br/>
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<table width="100%" class="graphMain">
										<tbody>
											<tr>
												<td valign="top" class="normal" width="40%">Уникальный идентификатор документа</td>
												<td valign="bottom" class="value" width="60%">
													<xsl:value-of select="cat_ru:DocumentID"/>
												</td>
											</tr>
											<tr>
												<td colspan="2" class="delim">
													<br/>
												</td>
											</tr>
											<xsl:if test="cat_ru:RefDocumentID">
												<tr>
													<td valign="top" class="normal" width="40%">Уникальный идентификатор исходного документа</td>
													<td valign="bottom" class="value" width="60%">
														<xsl:value-of select="cat_ru:RefDocumentID"/>
													</td>
												</tr>
											</xsl:if>
											<tr>
												<td colspan="2" class="delim">
													<br/>
												</td>
											</tr>
											<tr>
												<td valign="top" width="40%" class="normal">Идентификационный номер лицевого счета</td>
												<td valign="bottom" width="60%" class="value">
													<xsl:value-of select="acbr:PayerID"/>
												</td>
											</tr>
										</tbody>
									</table>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
									<br/>
								</td>
							</tr>
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>
