<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:ri_sdars="urn:customs.ru:Information:SQDocuments:RosImStatusDiffActAndReqScan:5.24.0">
	<!-- Шаблон для типа RosImStatusDiffActAndReqScanType -->
	<xsl:template match="ri_sdars:RosImStatusDiffActAndReqScan">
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
											<xsl:text>Передача </xsl:text>
											<xsl:choose>
												<xsl:when test="ri_sdars:WhoSendsStatus=1">
													<xsl:text>Росимуществом</xsl:text>
												</xsl:when>
												<xsl:when test="ri_sdars:WhoSendsStatus=2">
													<xsl:text>ФТС России</xsl:text>
												</xsl:when>
												<xsl:otherwise>
													<xsl:text>Росимуществом или ФТС России</xsl:text>
												</xsl:otherwise>
											</xsl:choose>
											<xsl:text>статуса о несовпадении данных в актах приема-передачи и запрос скан-образа акта приема-передачи и фото Имущества /Товаров</xsl:text>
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
								<xsl:value-of select="cat_ru:DocumentID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="cat_ru:RefDocumentID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="cat_ru:RefDocumentID"/>
								</td>
							</tr>
						</table>
					</xsl:if-->
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Регистрационный номер ПИБИ</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_sdars:NotifPIBIRegNumber"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Номер дела учета Имущества / Товара в таможенном органе</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_sdars:NumberCaseAcc"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата акта приема-передачи </td>
							<td class="value graphMain" style="width:50%">
								<xsl:call-template name="russian_date">
									<xsl:with-param name="dateIn" select="ri_sdars:ActDate"/>
								</xsl:call-template>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Номер акта приема-передачи Имущества / Товара</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_sdars:ActNumber"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Наименование Имущества / Товара</td>
							<td class="graphMain value" style="width:50%">
								<xsl:for-each select="ri_sdars:GoodsDescription">
									<xsl:value-of select="."/>
									<xsl:if test="position()!=last()">
										<xsl:text>, </xsl:text>
									</xsl:if>
								</xsl:for-each>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Идентификационный номер позиции Имущества / Товара</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_sdars:GoodsID"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Количество Имущества / Товара</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="translate(ri_sdars:CountGoods, '.', ',')"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Наименование единицы измерения (шт., кг, литры и т.п.)</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_sdars:MeasureUnitCountName"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Наименование парметра, по которому информация в акте приема-передаче не соответствует информации в запросе 10 / запросе 11</td>
							<td class="graphMain value" style="width:50%">
								<xsl:for-each select="ri_sdars:ParamName">
									<xsl:value-of select="."/>
									<xsl:if test="position()!=last()">
										<xsl:text>, </xsl:text>
									</xsl:if>
								</xsl:for-each>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Значение не соответствующего параметра </td>
							<td class="graphMain value" style="width:50%">
								<xsl:for-each select="ri_sdars:ParamValue">
									<xsl:value-of select="."/>
									<xsl:if test="position()!=last()">
										<xsl:text>, </xsl:text>
									</xsl:if>
								</xsl:for-each>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Статус принятия</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="ri_sdars:Status"/>
							</td>
						</tr>
					</table>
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
