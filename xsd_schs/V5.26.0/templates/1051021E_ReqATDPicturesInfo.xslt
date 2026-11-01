<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:rapi="urn:customs.ru:Information:CustomsDocuments:ReqATDPicturesInfo:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0">
	<!-- Шаблон для типа ReqATDPicturesInfoType -->
	<xsl:template match="rapi:ReqATDPicturesInfo">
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
										<b>Запроса списка превью фотографий, полученных в процессе таможенного досмотра/осмотра</b>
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
					<xsl:if test="rapi:ATDRegNumber">
						<div class="title marg-top">Порядковый номер АТД </div>
						<div>
							<xsl:apply-templates select="rapi:ATDRegNumber">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="rapi:DTRegNumber">
						<div class="title marg-top">Порядковый номер ДТ</div>
						<div>
							<xsl:apply-templates select="rapi:DTRegNumber">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="rapi:MemberVEDDesc">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Наименование участника ВЭД </td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="rapi:MemberVEDDesc"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="rapi:PhotoInfo">
						<div class="title marg-top">Информация о фото</div>
						<div>
							<xsl:apply-templates select="rapi:PhotoInfo">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Маска тэгов </td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="rapi:TagsMask"/>
							</td>
						</tr>
					</table>
					<xsl:if test="rapi:Comment">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">комментарий к фотографии </td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="rapi:Comment"/>
								</td>
							</tr>
						</table>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа rapi:DNumberType -->
	<xsl:template match="rapi:ATDRegNumber">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код ТО</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="rapi:RegCustomsCode"/>
					</td>
				</tr>
			</table>
			<xsl:if test="rapi:RegDate">
				<div class="title marg-top">Даты регистрации </div>
				<div>
					<xsl:apply-templates select="rapi:RegDate">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Порядковый номер </td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="rapi:RegSeqNumber"/>
					</td>
				</tr>
			</table>
			<xsl:if test="rapi:AddNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дополнительная составляющая 3ей части номера</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="rapi:AddNumber = 'ЗВ'">В</xsl:when>
								<xsl:otherwise><xsl:value-of select="rapi:AddNumber"/></xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rapi:DNumberType -->
	<xsl:template match="rapi:DTRegNumber">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код ТО</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="rapi:RegCustomsCode"/>
					</td>
				</tr>
			</table>
			<xsl:if test="rapi:RegDate">
				<div class="title marg-top">Даты регистрации </div>
				<div>
					<xsl:apply-templates select="rapi:RegDate">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Порядковый номер </td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="rapi:RegSeqNumber"/>
					</td>
				</tr>
			</table>
			<xsl:if test="rapi:AddNumber">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дополнительная составляющая 3ей части номера</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="rapi:AddNumber = 'ЗВ'">В</xsl:when>
								<xsl:otherwise><xsl:value-of select="rapi:AddNumber"/></xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rapi:PhotoInfoType -->
	<xsl:template match="rapi:PhotoInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="rapi:CreateDateTime">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Дата добавления фото </td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="rapi:CreateDateTime"/>
							</xsl:call-template>
							<xsl:text> </xsl:text>
							<xsl:value-of select="substring(rapi:CreateDateTime, 12, 8)"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rapi:Owner">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ФИО инспектора загрузившего фото</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="rapi:Owner"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="rapi:FileName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">именя файла </td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="rapi:FileName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rapi:RegDateType -->
	<xsl:template match="rapi:RegDate">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Начало периода регистрации </td>
					<td class="value graphMain" style="width:50%">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="rapi:BeginDate"/>
						</xsl:call-template>
					</td>
				</tr>
			</table>
			<xsl:if test="rapi:EndDate">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Конец периода регистрации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="rapi:EndDate"/>
							</xsl:call-template>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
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
