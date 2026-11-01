<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:epet="urn:customs.ru:Information:CustomsDocuments:ExpertisePetition:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
	<!-- Шаблон для типа ExpertisePetitionType -->
	<xsl:template match="epet:ExpertisePetition">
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
                  padding-left: 3px;
                  padding-right: 3px;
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
										<b>ФЕДЕРАЛЬНАЯ ТАМОЖЕННАЯ СЛУЖБА</b>
									</font>
								</td>
							</tr>
							<tr>
								<td align="center" class="title">
									<br/>
								</td>
							</tr>
							<tr>
								<td align="center" class="title">
									<font size="4">
										<b>
											<xsl:choose>
												<xsl:when test="string(epet:DocKind)='1'">Ходатайство эксперта</xsl:when>
												<xsl:when test="string(epet:DocKind)='2'">Уведомление о приостановке ЭИР</xsl:when>
												<xsl:when test="string(epet:DocKind)='3'">Запрос о необходимости устранения несоответствия</xsl:when>
												<xsl:when test="string(epet:DocKind)='4'">Запрос об уточнении вопросов</xsl:when>
												<xsl:otherwise>Неизвестный документ</xsl:otherwise>
											</xsl:choose>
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
                <xsl:value-of select="cat_ru:DocumentID" />
              </td>
            </tr>
          </table>
          <xsl:if test="cat_ru:RefDocumentID">
            <table>
              <tr>
                <td class="annot graphMain" style="width:50%">Уникальный идентификатор исходного документа</td>
                <td class="value graphMain" style="width:50%">
                  <xsl:value-of select="cat_ru:RefDocumentID" />
                </td>
              </tr>
            </table>
          </xsl:if-->

					<xsl:if test="epet:DocumentRegNumber">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">
									<xsl:choose>
										<xsl:when test="string(epet:DocKind)='1'">Номер ходатайства эксперта</xsl:when>
										<xsl:when test="string(epet:DocKind)='2'">Номер уведомления о приостановке ЭИР</xsl:when>
										<xsl:when test="string(epet:DocKind)='3'">Номер запроса о приостановке ЭИР</xsl:when>
										<xsl:when test="string(epet:DocKind)='4'">Номер запроса о приостановке ЭИР</xsl:when>
										<xsl:otherwise>Регистрационный номер документа</xsl:otherwise>
									</xsl:choose>
								</td>	
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="epet:DocumentRegNumber"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Номер ЭИР</td>
							<td class="value graphMain" style="width:50%">
								<xsl:value-of select="epet:ExpertiseNumber"/>
							</td>
						</tr>
					</table>
					<!--table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата решения о приостановлении ЭИР</td>
							<td class="value graphMain" style="width:50%">
								<xsl:call-template name="russian_date">
									<xsl:with-param name="dateIn" select="epet:DecisionSuspendExpertiseDate"/>
								</xsl:call-template>
							</td>
						</tr>
					</table-->
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата, до которой приостанавливается ЭИР</td>
							<td class="value graphMain" style="width:50%">
								<xsl:call-template name="russian_date">
									<xsl:with-param name="dateIn" select="epet:SuspendExpertiseDate"/>
								</xsl:call-template>
							</td>
						</tr>
					</table>
					<xsl:if test="epet:CEKTUDivision">
						<div class="title marg-top">Код и наименование подразделения ЦЭКТУ</div>
						<div>
							<xsl:apply-templates select="epet:CEKTUDivision">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<br/>
					<div class="title marg-top">
						<xsl:choose>
							<xsl:when test="string(epet:DocKind)='1'">Обращение:</xsl:when>
							<xsl:when test="string(epet:DocKind)='2'">Причина приостановки:</xsl:when>
							<xsl:when test="string(epet:DocKind)='3'">Причина приостановки и/или текст запроса:</xsl:when>
							<xsl:when test="string(epet:DocKind)='4'">Причина приостановки и/или текст запроса:</xsl:when>
						</xsl:choose>
					</div>
					<table>
						<tr>
							<td class="graphMain value" style="width:100%">
								<xsl:for-each select="epet:ExpertisePetitionText">
									<xsl:value-of select="."/>
									<!--xsl:if test="position()!=last()">
                    <xsl:text>, </xsl:text>
                  </xsl:if-->
								</xsl:for-each>
							</td>
						</tr>
					</table>
					<xsl:if test="epet:ExpertInfo">
						<div class="title marg-top">
							<xsl:choose>
								<xsl:when test="string(epet:DocKind)='1'">Должностное лицо, сформировавшее Ходатайство</xsl:when>
								<xsl:when test="string(epet:DocKind)='2'">Должностное лицо, сформировавшее Уведомление о приостановке ЭИР</xsl:when>
								<xsl:when test="string(epet:DocKind)='3'">Должностное лицо, сформировавшее Запрос</xsl:when>
								<xsl:when test="string(epet:DocKind)='4'">Должностное лицо, сформировавшее Запрос</xsl:when>
							</xsl:choose>
						</div>
						<div>
							<xsl:apply-templates select="epet:ExpertInfo">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:GTDIDType -->
	<xsl:template match="epet:DocumentRegNumber">
		<xsl:value-of select="cat_ru:CustomsCode"/>
		<xsl:text>/</xsl:text>
		<xsl:call-template name="gtd_date">
			<xsl:with-param name="dateIn" select="cat_ru:RegistrationDate"/>
		</xsl:call-template>
		<xsl:text>/</xsl:text>
		<xsl:value-of select="cat_ru:GTDNumber"/>
	</xsl:template>
	<!-- Шаблон для типа epet:CEKTUDivisionInformationType -->
	<xsl:template match="epet:CEKTUDivision">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Код подразделения ЦЭКТУ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="epet:CustomsCode"/>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Наименование подразделения ЦЭКТУ</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="epet:Name"/>
					</td>
				</tr>
			</table>
			<xsl:if test="epet:Address">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Адрес подразделения ЦЭКТУ</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="epet:Address"/>
						</td>
					</tr>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа epet:PersonType -->
	<xsl:template match="epet:ExpertInfo">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="cat_ru:PersonPost">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Должность</td>
						<td class="value graphMain" style="width:50%">
							<xsl:value-of select="cat_ru:PersonPost"/>
						</td>
					</tr>
				</table>
			</xsl:if>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Фамилия Имя Отчество</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="cat_ru:PersonSurname"/>
						<xsl:text> </xsl:text>
						<xsl:value-of select="cat_ru:PersonName"/>
						<xsl:if test="cat_ru:PersonMiddleName">
							<xsl:text> </xsl:text>
							<xsl:value-of select="cat_ru:PersonMiddleName"/>
						</xsl:if>
					</td>
				</tr>
			</table>
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Телефон</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="epet:Phone"/>
					</td>
				</tr>
			</table>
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
	<xsl:template name="gtd_date">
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
</xsl:stylesheet>
