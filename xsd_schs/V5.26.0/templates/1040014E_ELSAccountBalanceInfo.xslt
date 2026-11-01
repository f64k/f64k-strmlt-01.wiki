<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:acbi="urn:customs.ru:Information:ELSDocuments:ELSAccountBalanceInfo:5.24.0">
	<xsl:template match="acbi:ELSAccountBalanceInfo">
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
				padding: 3px;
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
								<td align="center" class="graphHeader">Информация об остатках на лицевом счете участника ВЭД<br/>
									<br/>
									<br/>
								</td>
							</tr>
							<tr>
								<td>
									<table width="100%" class="graphMain">
										<tbody>
											<tr>
												<td class="normal" valign="top" width="40%">Уникальный идентификатор<br/>документа</td>
												<td class="value" width="60%" valign="bottom">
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
													<td valign="top" class="normal" width="40%">Уникальный идентификатор<br/>исходного документа</td>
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
												<td width="40%" valign="top" class="normal">Идентификационный номер лицевого счета</td>
												<td valign="bottom" width="60%" class="value">
													<xsl:value-of select="acbi:PayerID"/>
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
							<xsl:if test="acbi:RestAmount">
								<tr>
									<td>
										<table width="100%" class="graphMain">
											<tbody align="center">
												<tr>
													<td class="bordered bold">КБК</td>
													<td class="bordered bold">Сумма, доступная для списания</td>
													<td class="bordered bold">Сумма, доступная для возврата</td>
													<td class="bordered bold">Сумма за- резервированная</td>
												</tr>
												<xsl:for-each select="acbi:RestAmount">
													<tr>
														<td class="bordered" style="word-break: break-all;">
															<xsl:value-of select="acbi:CBC"/>
														</td>
														<td class="bordered" align="right">
															<xsl:value-of select="translate(translate(format-number(acbi:WriteOffAmountCBC, '#,###.00'),',',' '),'.',',')"/>
														</td>
														<td class="bordered" align="right">
															<xsl:value-of select="translate(translate(format-number(acbi:ReturnAmountCBC, '#,###.00'),',',' '),'.',',')"/>
														</td>
														<td class="bordered" align="right">
															<xsl:value-of select="translate(translate(format-number(acbi:ReservedAmountCBC, '#,###.00'),',',' '),'.',',')"/>
														</td>
													</tr>
												</xsl:for-each>
											</tbody>
										</table>
									</td>
								</tr>
							</xsl:if>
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
