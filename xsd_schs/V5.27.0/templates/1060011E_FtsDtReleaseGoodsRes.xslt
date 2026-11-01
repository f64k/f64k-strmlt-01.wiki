<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:drg_res="urn:customs.ru:Information:SQDocuments:FtsDtReleaseGoodsRes:5.24.0">
	<!-- Шаблон для типа FtsDtReleaseGoodsResType -->
	<xsl:template match="drg_res:FtsDtReleaseGoodsRes">
		<xsl:param name="w" select="190"/>
		<html>
			<head>
				<style>
                  body {
                  background: #cccccc;
                  font-family: Arial;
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
				<!--div class="page" style="width: {$w}mm;"-->
				<div class="page">
					<table>
						<tbody>
							<tr>
								<td align="center" class="title">
									<font size="4">
										<b>Ответ на запрос на предоставление сведений из ДТ о товарах, выпущенных в соответствии с таможенными процедурами «Выпуск для внутреннего потребления», «Реэкспорт», «Экспорт»</b>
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
					<xsl:if test="drg_res:Description">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Дополнительное описание сведений</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="drg_res:Description"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<div class="title marg-top">Cведения из таможенных деклараций, по которым осуществлен выпуск для внутреннего потребления, через СМЭВ, либо включающих прослеживаемые товары, выпущенные в соответствии с таможенными процедурами «Экспорт»</div>
					<table class="bordered">
						<tbody>
							<tr class="title">
								<td class="graphMain bordered">Номер декларации на товары (ДТ)</td>
								<td class="graphMain bordered">Порядковый номер товара в ДТ / Заявления о выпуски товара до подачи ДТ</td>
								<td class="graphMain bordered">Дата ввода / дата последней модификации</td>
								<td class="graphMain bordered">Получатель</td>
								<td class="graphMain bordered">Лицо, ответственное за финансовое регулирование</td>
								<td class="graphMain bordered">Код товара по ТН ВЭД ЕАЭС</td>
								<td class="graphMain bordered">Наименование товара</td>
								<td class="graphMain bordered">Количество товара (в единице измерения из перечня)</td>
								<td class="graphMain bordered">Код единицы измерения (в соответствии с перечнем)</td>
								<td class="graphMain bordered">Идентификационный номер (идентификатор) контрольных (идентификационных) знаков</td>
								<td class="graphMain bordered">Код страны происхождения товаров</td>
								<td class="graphMain bordered">Фактурная стоимость товаров</td>
								<td class="graphMain bordered">Таможенная стоимость товаров</td>
								<td class="graphMain bordered">Статистическая стоимость товара</td>
								<td class="graphMain bordered">Сумма начисленных таможенных платежей (по ДТ)</td>
								<td class="graphMain bordered">Сумма уплаченных таможенных платежей (по ДТ)</td>
								<td class="graphMain bordered">Таможенная процедура</td>
								<td class="graphMain bordered">Код валюты договора</td>
								<td class="graphMain bordered">Предшествующие документы</td>
								<td class="graphMain bordered">Выпуск для внутреннего потребления/Экспорт/Реэкспорт</td>
							</tr>
							<xsl:for-each select="drg_res:Row">
								<xsl:apply-templates select=".">
									<xsl:with-param name="wdth" select="$w"/>
								</xsl:apply-templates>
							</xsl:for-each>
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа drg_res:ExportReexportType -->
	<xsl:template match="drg_res:ExportReexport">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="drg_res:Exporter">
				<div class="title marg-top">Экспортер</div>
				<div>
					<xsl:apply-templates select="drg_res:Exporter">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата вывоза</td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="drg_res:DateExp"/>
						</xsl:call-template>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Страна вывоза</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="drg_res:ExpCo"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа drg_res:PersonType -->
	<xsl:template match="drg_res:Exporter">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="drg_res:Name">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Наименование</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="drg_res:Name"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">ИНН</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="drg_res:INN"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">КПП</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="drg_res:KPP"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа drg_res:PersonType -->
	<xsl:template match="drg_res:FinancialRegulation">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
		<xsl:if test="drg_res:Name">
			<table>
				<tr>
					<td class="value graphMain">
						<xsl:value-of select="drg_res:Name"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<table>
			<tr>
				<td class="annot graphMain" style="width:50%">ИНН</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="drg_res:INN"/>
				</td>
			</tr>
		</table>
		<table>
			<tr>
				<td class="annot graphMain" style="width:50%">КПП</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="drg_res:KPP"/>
				</td>
			</tr>
		</table>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа drg_res:PersonType -->
	<xsl:template match="drg_res:Importer">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
		<xsl:if test="drg_res:Name">
			<table>
				<tr>
					<td class="value graphMain">
						<xsl:value-of select="drg_res:Name"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<table>
			<tr>
				<td class="annot graphMain" style="width:50%">ИНН</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="drg_res:INN"/>
				</td>
			</tr>
		</table>
		<table>
			<tr>
				<td class="annot graphMain" style="width:50%">КПП</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="drg_res:KPP"/>
				</td>
			</tr>
		</table>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа drg_res:InternalConsumerType -->
	<xsl:template match="drg_res:InternalConsumer">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
		<xsl:if test="drg_res:Importer">
			<!--div class="title marg-top">Импортер (декларанта)</div-->
			<div>
				<xsl:apply-templates select="drg_res:Importer">
					<xsl:with-param name="wdth" select="$w"/>
				</xsl:apply-templates>
			</div>
		</xsl:if>
		<table>
			<tr>
				<td class="value graphMain">
					<xsl:call-template name="russian_date">
						<xsl:with-param name="dateIn" select="drg_res:DateImp"/>
					</xsl:call-template>
				</td>
			</tr>
		</table>
		<table>
			<tr>
				<td class="value graphMain">
					<xsl:value-of select="drg_res:ImpCo"/>
				</td>
			</tr>
		</table>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа drg_res:PersonType -->
	<xsl:template match="drg_res:Recipient">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
		<xsl:if test="drg_res:Name">
			<table>
				<tr>
					<td class="value graphMain">
						<xsl:value-of select="drg_res:Name"/>
					</td>
				</tr>
			</table>
		</xsl:if>
		<table>
			<tr>
				<td class="annot graphMain" style="width:50%">ИНН</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="drg_res:INN"/>
				</td>
			</tr>
		</table>
		<table>
			<tr>
				<td class="annot graphMain" style="width:50%">КПП</td>
				<td class="value graphMain" style="width:50%">
					<xsl:value-of select="drg_res:KPP"/>
				</td>
			</tr>
		</table>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа drg_res:RowType -->
	<xsl:template match="drg_res:Row">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="annot graphMain bordered">
					<xsl:value-of select="drg_res:DeclarNum"/>
				</td>
				<td class="annot graphMain bordered">
					<xsl:value-of select="drg_res:Numbering"/>
				</td>
				<td class="annot graphMain bordered">
					<xsl:call-template name="russian_date">
						<xsl:with-param select="drg_res:ModifyDate" name="dateIn"/>
					</xsl:call-template>
				</td>
				<td class="annot graphMain bordered">
					<xsl:if test="drg_res:Recipient">
						<xsl:apply-templates select="drg_res:Recipient">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="annot graphMain bordered">
					<xsl:if test="drg_res:FinancialRegulation">
						<xsl:apply-templates select="drg_res:FinancialRegulation">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="annot graphMain bordered">
					<xsl:value-of select="drg_res:CodeTnVedEaec"/>
				</td>
				<td class="annot graphMain bordered">
					<xsl:for-each select="drg_res:NameGoods">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
				<td class="annot graphMain bordered">
					<xsl:value-of select="translate(drg_res:QuantGoods, '.', ',')"/>
				</td>
				<td class="annot graphMain bordered">
					<xsl:value-of select="drg_res:UnitCode"/>
				</td>
				<td class="annot graphMain bordered">
					<xsl:value-of select="drg_res:IdentNum"/>
				</td>
				<td class="annot graphMain bordered">
					<xsl:value-of select="drg_res:CodeCoProd"/>
				</td>
				<td class="annot graphMain bordered">
					<xsl:value-of select="translate(drg_res:FactPrice, '.', ',')"/>
				</td>
				<td class="annot graphMain bordered">
					<xsl:value-of select="translate(drg_res:CustomsPrice, '.', ',')"/>
				</td>
				<td class="annot graphMain bordered">
					<xsl:value-of select="translate(drg_res:StatPrice, '.', ',')"/>
				</td>
				<td class="annot graphMain bordered">
					<xsl:value-of select="translate(drg_res:SummaNachPaym, '.', ',')"/>
				</td>
				<td class="annot graphMain bordered">
					<xsl:value-of select="translate(drg_res:SummaUplatPaym, '.', ',')"/>
				</td>
				<td class="annot graphMain bordered">
					<xsl:value-of select="drg_res:CustomsProc"/>
				</td>
				<td class="annot graphMain bordered">
					<xsl:value-of select="drg_res:KodCurDog"/>
				</td>
				<td class="annot graphMain bordered">
					<xsl:for-each select="drg_res:PrecedingDocument">
						<xsl:value-of select="drg_res:PrecedingDocumentCustomsCode"/>
						<xsl:if test="drg_res:PrecedingDocumentDate">
							<xsl:text>/</xsl:text>
							<xsl:call-template name="russian_date_gtd">
								<xsl:with-param select="drg_res:PrecedingDocumentDate" name="dateIn"/>
							</xsl:call-template>
						</xsl:if>
						<xsl:if test="drg_res:PrecedingDocumentNumber">
							<xsl:text>/</xsl:text>
							<xsl:value-of select="drg_res:PrecedingDocumentNumber"/>
						</xsl:if>
						<xsl:if test="drg_res:PrecedingDocumentGoodsNumeric">
							<xsl:text>/</xsl:text>
							<xsl:value-of select="drg_res:PrecedingDocumentGoodsNumeric"/>
						</xsl:if>
						<xsl:if test="drg_res:AddNumberPart">
							<xsl:text>/</xsl:text>
							<xsl:value-of select="drg_res:AddNumberPart"/>
						</xsl:if>
						<xsl:if test="position()!=last()">
							<xsl:text>,</xsl:text>
							<br/>
						</xsl:if>
					</xsl:for-each>
				</td>
				<td class="annot graphMain bordered">
					<xsl:apply-templates select="drg_res:InternalConsumer">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
					<xsl:apply-templates select="drg_res:ExportReexport">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</td>
			</tr>
		</div>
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
