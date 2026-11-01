<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:pcdm_in="urn:customs.ru:Information:CustomsDocuments:PassengerCDMarkIn:5.24.0">
	<!-- Шаблон для типа PassengerCDMarkInType -->
	<xsl:template match="pcdm_in:PassengerCDMarkIn">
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
										<b>Пассажирская таможенная декларация. Внутренний формат с решением по пассажирской таможенной декларации</b>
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
								<xsl:apply-templates select="cat_ru:DocumentID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="cat_ru:RefDocumentID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="cat_ru:RefDocumentID"/>
								</td>
							</tr>
						</table>
					</xsl:if-->
					<xsl:if test="pcdm_in:PassengerCDBasicDocumentID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Уникальный идентификатор ПТД</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="pcdm_in:PassengerCDBasicDocumentID"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="pcdm_in:PassengerCDBasicDocumentNumber">
						<div class="title marg-top">Регистрационный номер ПТД </div>
						<div>
							<xsl:apply-templates select="pcdm_in:PassengerCDBasicDocumentNumber">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="pcdm_in:CurDecision">
						<div class="title marg-top">Текущее принятое решение</div>
						<div>
							<xsl:apply-templates select="pcdm_in:CurDecision">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="pcdm_in:HistoryDecision">
						<div class="title marg-top">История принятых решений</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Дата и время решения </td>
									<td class="graphMain bordered">Решение</td>
									<td class="graphMain bordered">Описание принятого решения</td>
									<td class="graphMain bordered">Код причины принятого решения</td>
									<td class="graphMain bordered">Описание причины принятого решения</td>
									<td class="graphMain bordered">Описание рекомендации</td>
									<td class="graphMain bordered">Комментарии</td>
									<td class="graphMain bordered">Должностное лицо таможенного органа</td>
								</tr>
								<xsl:for-each select="pcdm_in:HistoryDecision">
									<xsl:apply-templates select=".">
										<xsl:with-param name="wdth" select="$w"/>
									</xsl:apply-templates>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="pcdm_in:CustomsMark">
						<div class="title marg-top">Служебные отметки</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Идентификатор проставленной технологической отметки - 1 (номер этапа)</td>
									<td class="graphMain bordered">Идентификатор проставленной технологической отметки  -  2 (тип примечания)</td>
									<td class="graphMain bordered">Описание отметки</td>
									<td class="graphMain bordered">Служебная запись </td>
									<td class="graphMain bordered">Номер ТПО</td>
									<td class="graphMain bordered">Информация о документе</td>
									<td class="graphMain bordered">Срок временного ввоза/вывоза</td>
									<td class="graphMain bordered">Дата обратного вывоза/вывоза</td>
									<td class="graphMain bordered">Должностное лицо таможенного органа</td>
									<td class="graphMain bordered">Дата и время проставления отметки</td>
								</tr>
								<xsl:for-each select="pcdm_in:CustomsMark">
									<xsl:apply-templates select=".">
										<xsl:with-param name="wdth" select="$w"/>
									</xsl:apply-templates>
								</xsl:for-each>
							</tbody>
						</table>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа pcdm_in:InfoDecisionType -->
	<xsl:template match="pcdm_in:CurDecision">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Дата и время решения </td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates mode="russian_date_time" select="pcdm_in:DecisionDate"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Решение</td>
					<td class="value graphMain" style="width:50%">
						<xsl:choose>
							<xsl:when test="pcdm_in:Decision='40'">
								<xsl:text>отзыв разрешен</xsl:text>
							</xsl:when>
							<xsl:when test="pcdm_in:Decision='10'">
								<xsl:text>выпуск без уплаты</xsl:text>
							</xsl:when>
							<xsl:when test="pcdm_in:Decision='31'">
								<xsl:text>требуется уплата</xsl:text>
							</xsl:when>
							<xsl:when test="pcdm_in:Decision='32'">
								<xsl:text>выпуск с уплатой</xsl:text>
							</xsl:when>
							<xsl:when test="pcdm_in:Decision='33'">
								<xsl:text>выпуск разрешен</xsl:text>
							</xsl:when>
							<xsl:when test="pcdm_in:Decision='90'">
								<xsl:text>выпуск запрещен</xsl:text>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="pcdm_in:Decision"/>
							</xsl:otherwise>
						</xsl:choose>
					</td>
				</tr>
			</table>
			<xsl:if test="pcdm_in:DecisionDescription">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание принятого решения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="pcdm_in:DecisionDescription"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="pcdm_in:ReasonCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код причины принятого решения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="pcdm_in:ReasonCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="pcdm_in:ReasonDescription">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание причины принятого решения</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="pcdm_in:ReasonDescription"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="pcdm_in:RecomDescription">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Описание рекомендации</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="pcdm_in:RecomDescription"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="pcdm_in:Comments">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Комментарии</td>
						<td class="graphMain value" style="width:50%">
							<xsl:for-each select="pcdm_in:Comments">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">
									<xsl:text>, </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="pcdm_in:CustomsPerson">
				<div class="title marg-top">Должностное лицо таможенного органа</div>
				<div>
					<xsl:apply-templates select="pcdm_in:CustomsPerson">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа pcdm_in:CustomsMarkType -->
	<xsl:template match="pcdm_in:CustomsMark">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pcdm_in:StageMarkIdentifier"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pcdm_in:NoteMarkIdentifier"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pcdm_in:StageDescription"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pcdm_in:MarkDescription"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="pcdm_in:TPORegNumber">
						<xsl:apply-templates select="pcdm_in:TPORegNumber">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="pcdm_in:DocumentInfo">
						<xsl:apply-templates select="pcdm_in:DocumentInfo">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pcdm_in:Deadline" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pcdm_in:ReturnDate" mode="russian_date"/>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="pcdm_in:CustomsPerson">
						<xsl:apply-templates select="pcdm_in:CustomsPerson" mode="table">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pcdm_in:DateTimeInf" mode="russian_date_time"/>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа RUScat_ru:CustomsPersonDetails -->
	<xsl:template match="pcdm_in:CustomsPerson" mode="table">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="100"/>
		<div style="min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Фамилия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:PersonSurname"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Имя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:PersonName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:PersonMiddleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PersonMiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PersonPost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Должность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PersonPost"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:LNP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ЛНП должностного лица таможенного органа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:LNP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:CustomsCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код таможенного органа, указанный на оттиске ЛНП</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:CustomsCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	
	<xsl:template match="pcdm_in:CustomsPerson">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Фамилия</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:PersonSurname"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Имя</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:PersonName"/>
					</td>
				</tr>
			</table>
			<xsl:if test="cat_ru:PersonMiddleName">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Отчество</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PersonMiddleName"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="cat_ru:PersonPost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Должность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="cat_ru:PersonPost"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:LNP">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">ЛНП должностного лица таможенного органа</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:LNP"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="RUScat_ru:CustomsCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Код таможенного органа, указанный на оттиске ЛНП</td>
						<td class="value graphMain" style="width:50%">
							<xsl:apply-templates select="RUScat_ru:CustomsCode"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	
	
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="pcdm_in:DocumentInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->

		<xsl:apply-templates select="cat_ru:PrDocumentName"/>
		<xsl:if test="cat_ru:PrDocumentNumber">
			<xsl:text> № </xsl:text>
			<xsl:apply-templates select="cat_ru:PrDocumentNumber"/>
		</xsl:if>
		<xsl:if test="cat_ru:PrDocumentDate">
			<xsl:text> от </xsl:text>
			<xsl:apply-templates select="cat_ru:PrDocumentDate" mode="russian_date"/>
		</xsl:if>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа pcdm_in:InfoDecisionType -->
	<xsl:template match="pcdm_in:HistoryDecision">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:apply-templates mode="russian_date_time" select="pcdm_in:DecisionDate"/>
				</td>
				<td class="graphMain bordered">
					<xsl:choose>
						<xsl:when test="pcdm_in:Decision='40'">
							<xsl:text>отзыв разрешен</xsl:text>
						</xsl:when>
						<xsl:when test="pcdm_in:Decision='10'">
							<xsl:text>выпуск без уплаты</xsl:text>
						</xsl:when>
						<xsl:when test="pcdm_in:Decision='31'">
							<xsl:text>требуется уплата</xsl:text>
						</xsl:when>
						<xsl:when test="pcdm_in:Decision='32'">
							<xsl:text>выпуск с уплатой</xsl:text>
						</xsl:when>
						<xsl:when test="pcdm_in:Decision='33'">
							<xsl:text>выпуск разрешен</xsl:text>
						</xsl:when>
						<xsl:when test="pcdm_in:Decision='90'">
							<xsl:text>выпуск запрещен</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="pcdm_in:Decision"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pcdm_in:DecisionDescription"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pcdm_in:ReasonCode"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pcdm_in:ReasonDescription"/>
				</td>
				<td class="graphMain bordered">
					<xsl:apply-templates select="pcdm_in:RecomDescription"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="pcdm_in:Comments">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</td>
				<td class="graphMain bordered">
					<xsl:if test="pcdm_in:CustomsPerson">
						<xsl:apply-templates select="pcdm_in:CustomsPerson" mode="table">
							<xsl:with-param name="wdth" select="$w"/>
						</xsl:apply-templates>
					</xsl:if>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="pcdm_in:PassengerCDBasicDocumentNumber">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Номер</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="cat_ru:CustomsCode"/>
						<xsl:text>/</xsl:text>
						<xsl:apply-templates select="cat_ru:RegistrationDate" mode="russian_date_gtd"/>
						<xsl:text>/</xsl:text>
						<xsl:apply-templates select="cat_ru:GTDNumber"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
	<!-- Шаблон для типа pcdm_in:TPORegNumberType -->
	<xsl:template match="pcdm_in:TPORegNumber">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->

		<xsl:apply-templates select="pcdm_in:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="pcdm_in:RegistrationDate" mode="russian_date_gtd"/>
		<xsl:text>/</xsl:text>
		<xsl:apply-templates select="pcdm_in:DocNumber"/>
		<xsl:if test="pcdm_in:NumPP">
			<xsl:text>-</xsl:text>
			<xsl:apply-templates select="pcdm_in:NumPP"/>
		</xsl:if>
		<!--/div-->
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
	<xsl:template name="russian_date_gtd">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>
				<xsl:text></xsl:text>
				<xsl:value-of select="substring($dateIn,6,2)"/>
				<xsl:text></xsl:text>
				<xsl:value-of select="substring($dateIn,3,2)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template name="russian_date_time">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:value-of select="substring($dateIn,9,2)"/>
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,6,2)"/>
				<xsl:text>.</xsl:text>
				<xsl:value-of select="substring($dateIn,1,4)"/>
				<xsl:text> </xsl:text>
				<xsl:value-of select="substring($dateIn, 12, 8)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template name="russian_time">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,3,1)=':' and substring($dateIn,6,1)=':'">
				<xsl:value-of select="substring($dateIn, 1, 8)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template match="//*[local-name()='PassengerCDMarkIn']//*" priority="-1">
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
	<xsl:template match="*" mode="russian_date_time">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date_time">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="russian_time">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_time">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="russian_date_gtd">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date_gtd">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="translate_number">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:value-of select="translate(.,'.', ',')"/>
		</element>
	</xsl:template>
</xsl:stylesheet>
