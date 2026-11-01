<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:rev="urn:customs.ru:Information:CustomsDocuments:Review:5.24.0">
	<!-- Шаблон для типа ReviewType -->
	<xsl:output indent="no"/>
	<xsl:template match="rev:Review">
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



                  .bordered { border-collapse: collapse; border: 1px solid black;}
                  td.bordered
                  {
					  border: solid 1px windowtext;
					  padding: 5px;
                  }

                  td.graphMain
                  {
                  vertical-align:top;
                  }
                  td.value.graphMain
                  {
                  vertical-align:bottom;
                  }
                  .strikeout{
					text-decoration: line-through;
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
											<xsl:text>РЕЦЕНЗИЯ № </xsl:text>
											<xsl:apply-templates select="rev:ReviewContent/rev:ReviewNumber"/>
											<br/>
											<xsl:text>НА ЗАКЛЮЧЕНИЕ ТАМОЖЕННОГО ЭКСПЕРТА (ЭКСПЕРТА)</xsl:text>
										</b>
									</font>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
									<xsl:apply-templates select="rev:ReviewContent/rev:ReviewNumber/rev:Date" mode="month_name_date"/>
								</td>
							</tr>
							<tr>
								<td style="border-bottom: 1px solid black;">
									<br/>
									<xsl:apply-templates select="rev:ReviewContent/rev:Reviewer"/>
								</td>
							</tr>
							<tr align="center">
								<td style="font-size: 8pt;">
									<xsl:text>Ф.И.О., должность, наименование экспетного подразделения рецензента рецензента(ов)</xsl:text>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<br/>
					<table>
						<tbody>
							<tr>
								<td align="center">
									<b>
										<xsl:text>1. Общие сведения</xsl:text>
									</b>
								</td>
							</tr>
							<tr>
								<td>
									<xsl:text>1.1. Номер и дата заключения таможенного эксперта (эксперта):</xsl:text>
								</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:apply-templates select="rev:ReviewContent/rev:ExpertSummary"/>
								</td>
							</tr>
							<tr>
								<td>
									<xsl:text>1.2. Фамилия и инициалы таможенного(ых) эксперта(ов) (эксперта(ов)), проводившего(ших) таможенную экспертизу (экспертизу):</xsl:text>
								</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:apply-templates select="rev:ReviewContent/rev:Expert"/>
								</td>
							</tr>
							<tr>
								<td>
									<xsl:text>1.3. Наименование экспертного подразделения:</xsl:text>
								</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:apply-templates select="rev:ReviewContent/rev:ExpertSubdivision"/>
								</td>
							</tr>
							<tr>
								<td>
									<xsl:text>1.4. Вид экспертизы:</xsl:text>
								</td>
							</tr>
							<tr>
								<td>
									<table>
										<tbody>
											<tr align="center">
												<td class="bordered">
													<xsl:variable name="varPrimary">
														<xsl:if test="rev:ReviewContent/rev:ExpertiseType != 1">strikeout</xsl:if>
													</xsl:variable>
													<span class="{$varPrimary}">первичная</span>
												</td>
												<td class="bordered">
													<xsl:variable name="varAdditional">
														<xsl:if test="rev:ReviewContent/rev:ExpertiseType != 2">strikeout</xsl:if>
													</xsl:variable>
													<span class="{$varAdditional}">дополнительная</span>
												</td>
												<td class="bordered">
													<xsl:variable name="varRecheck">
														<xsl:if test="rev:ReviewContent/rev:ExpertiseType != 3">strikeout</xsl:if>
													</xsl:variable>
													<span class="{$varRecheck}">повторная</span>
												</td>
											</tr>
										</tbody>
									</table>
								</td>
							</tr>
							<tr>
								<td align="center" style="font-size: 8pt;">(ненужное зачеркнуть)</td>
							</tr>
							<tr>
								<td>
									<br/>
									<xsl:text>1.5. Соблюдение сроков проведения, приостановления, продления таможенной экспертизы (экспертизы):</xsl:text>
								</td>
							</tr>
							<tr>
								<td>
									<xsl:apply-templates select="rev:ReviewContent/rev:Deadlines/rev:DeadlinesSign" mode="yes_no">
										<xsl:with-param name="yes" select="'соблюдены'"/>
										<xsl:with-param name="no" select="'не соблюдены'"/>
									</xsl:apply-templates>
								</td>
							</tr>
							<tr>
								<td colspan="2" style="font-size: 8pt; text-align: center">(нужное отметить)</td>
							</tr>
							<tr>
								<td>
									<table>
										<tbody>
											<tr valign="top">
												<td class="bordered" width="70%">
													<xsl:text>Первоначально установленный срок</xsl:text>
												</td>
												<td class="bordered" width="30%">
													<xsl:apply-templates select="rev:ReviewContent/rev:Deadlines/rev:InitialDeadline" mode="russian_date"/>
												</td>
											</tr>
											<tr valign="top">
												<td class="bordered">
													<xsl:text>Приостановление таможенной экспертизы</xsl:text>
												</td>
												<td class="bordered">
													<xsl:apply-templates select="rev:ReviewContent/rev:Deadlines/rev:SuspensionDate"/>
												</td>
											</tr>
											<tr valign="top">
												<td class="bordered">
													<xsl:text>Продление таможенной экспертизы</xsl:text>
												</td>
												<td class="bordered">
													<xsl:for-each select="rev:ReviewContent/rev:Deadlines/rev:DateRenewal">
														<xsl:if test="position() != 1"><br/></xsl:if>
														<xsl:text>до </xsl:text>
														<xsl:apply-templates select="." mode="russian_date"/>
													</xsl:for-each>
												</td>
											</tr>
											<tr valign="top">
												<td class="bordered">
													<xsl:text>Дата заключения таможенного эксперта (эксперта)</xsl:text>
												</td>
												<td class="bordered">
													<xsl:apply-templates select="rev:ReviewContent/rev:Deadlines/rev:ConclusionDate" mode="russian_date"/>
												</td>
											</tr>
										</tbody>
									</table>
								</td>
							</tr>
							<tr>
								<td><br/></td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:text>Комментарий рецензента:</xsl:text>
									<br/>
									<xsl:apply-templates select="rev:ReviewContent/rev:Deadlines/rev:Comments"/>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
									<xsl:text>1.6. Соответствие поставленных перед таможенным(ыми) экспертом(ами) (экспертом(ами) вопросов его (их) специальным и (или) научным знаниями и компетенции:</xsl:text>
								</td>
							</tr>
							<tr>
								<td>
									<xsl:apply-templates select="rev:ReviewContent/rev:ComplianceCompetence/rev:Sign" mode="yes_no">
										<xsl:with-param name="yes" select="'соответствует'"/>
										<xsl:with-param name="no" select="'не соответствует'"/>
									</xsl:apply-templates>
								</td>
							</tr>
							<tr>
								<td colspan="2" style="font-size: 8pt; text-align: center">(нужное отметить)</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:text>Комментарий рецензента:</xsl:text>
									<br/>
									<xsl:apply-templates select="rev:ReviewContent/rev:ComplianceCompetence/rev:Comments"/>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr>
								<td align="center">
									<b>
										<xsl:text>2. Исследовательская часть заключения</xsl:text>
									</b>
								</td>
							</tr>
							
							<tr>
								<td>
									<br/>
									<xsl:text>2.1. Наличие данные о внешнем осмотре проб и (или) образцов товаров, изъятых документов или средств идентификации:</xsl:text>
								</td>
							</tr>
							<tr>
								<td>
									<xsl:apply-templates select="rev:ReviewContent/rev:ResearchPart/rev:Part_2_1/rev:Sign" mode="yes_no">
										<xsl:with-param name="yes" select="'в наличии'"/>
										<xsl:with-param name="no" select="'отсутствуют'"/>
									</xsl:apply-templates>
								</td>
							</tr>
							<tr>
								<td colspan="2" style="font-size: 8pt; text-align: center">(нужное отметить)</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:text>Комментарий рецензента:</xsl:text>
									<br/>
									<xsl:apply-templates select="rev:ReviewContent/rev:ResearchPart/rev:Part_2_1/rev:Comments"/>
								</td>
							</tr>
							
							<tr>
								<td>
									<br/>
									<xsl:text>2.2. Правильность и достаточность выбора метода(ов) исследования, последовательность исследования:</xsl:text>
								</td>
							</tr>
							<tr>
								<td>
									<table>
										<tbody>
											<tr>
												<td width="50%">
													<xsl:apply-templates select="rev:ReviewContent/rev:ResearchPart/rev:Part_2_2/rev:Sign" mode="yes_no">
														<xsl:with-param name="yes" select="'правильно'"/>
														<xsl:with-param name="no" select="'не правильно'"/>
													</xsl:apply-templates>
												</td>
												<td width="50%">
													<xsl:apply-templates select="rev:ReviewContent/rev:ResearchPart/rev:Part_2_2/rev:Sign2" mode="yes_no">
														<xsl:with-param name="yes" select="'достаточно'"/>
														<xsl:with-param name="no" select="'не достаточно'"/>
													</xsl:apply-templates>
												</td>
											</tr>
										</tbody>
									</table>
								</td>
							</tr>
							<tr>
								<td colspan="2" style="font-size: 8pt; text-align: center">(нужное отметить)</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:text>Комментарий рецензента:</xsl:text>
									<br/>
									<xsl:apply-templates select="rev:ReviewContent/rev:ResearchPart/rev:Part_2_2/rev:Comments"/>
								</td>
							</tr>
							
							<tr>
								<td>
									<br/>
									<xsl:text>2.3. Правильность выбора оборудования, приборов, средств измерений и иных вспомогательных средств:</xsl:text>
								</td>
							</tr>
							<tr>
								<td>
									<xsl:apply-templates select="rev:ReviewContent/rev:ResearchPart/rev:Part_2_3/rev:Sign" mode="yes_no">
										<xsl:with-param name="yes" select="'правильно'"/>
										<xsl:with-param name="no" select="'не правильно'"/>
									</xsl:apply-templates>
								</td>
							</tr>
							<tr>
								<td colspan="2" style="font-size: 8pt; text-align: center">(нужное отметить)</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:text>Комментарий рецензента:</xsl:text>
									<br/>
									<xsl:apply-templates select="rev:ReviewContent/rev:ResearchPart/rev:Part_2_3/rev:Comments"/>
								</td>
							</tr>
							
							<tr>
								<td>
									<br/>
									<xsl:text>2.4. Наличие перечня использованных справочных материалов (литературы):</xsl:text>
								</td>
							</tr>
							<tr>
								<td>
									<xsl:apply-templates select="rev:ReviewContent/rev:ResearchPart/rev:Part_2_4/rev:Sign" mode="yes_no">
										<xsl:with-param name="yes" select="'в наличии'"/>
										<xsl:with-param name="no" select="'отсутствуют'"/>
									</xsl:apply-templates>
								</td>
							</tr>
							<tr>
								<td colspan="2" style="font-size: 8pt; text-align: center">(нужное отметить)</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:text>Комментарий рецензента:</xsl:text>
									<br/>
									<xsl:apply-templates select="rev:ReviewContent/rev:ResearchPart/rev:Part_2_4/rev:Comments"/>
								</td>
							</tr>
							
							<tr>
								<td>
									<br/>
									<xsl:text>2.5. Наличие разъяснений использованных специальных терминов:</xsl:text>
								</td>
							</tr>
							<tr>
								<td>
									<xsl:apply-templates select="rev:ReviewContent/rev:ResearchPart/rev:Part_2_5/rev:Sign" mode="yes_no">
										<xsl:with-param name="yes" select="'в наличии'"/>
										<xsl:with-param name="no" select="'отсутствуют'"/>
									</xsl:apply-templates>
								</td>
							</tr>
							<tr>
								<td colspan="2" style="font-size: 8pt; text-align: center">(нужное отметить)</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:text>Комментарий рецензента:</xsl:text>
									<br/>
									<xsl:apply-templates select="rev:ReviewContent/rev:ResearchPart/rev:Part_2_5/rev:Comments"/>
								</td>
							</tr>
							
							<tr>
								<td>
									<br/>
									<xsl:text>2.6. Полнота, последовательность и всесторонность исследования:</xsl:text>
								</td>
							</tr>
							<tr>
								<td>
									<xsl:apply-templates select="rev:ReviewContent/rev:ResearchPart/rev:Part_2_6/rev:Sign" mode="yes_no">
										<xsl:with-param name="yes" select="'соответствует'"/>
										<xsl:with-param name="no" select="'не соответствует'"/>
									</xsl:apply-templates>
								</td>
							</tr>
							<tr>
								<td colspan="2" style="font-size: 8pt; text-align: center">(нужное отметить)</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:text>Комментарий рецензента:</xsl:text>
									<br/>
									<xsl:apply-templates select="rev:ReviewContent/rev:ResearchPart/rev:Part_2_6/rev:Comments"/>
								</td>
							</tr>
							
							<tr>
								<td>
									<br/>
									<xsl:text>2.7. Наличие приложений к заключению таможенного эксперта (эксперта), иллюстрирующих заключение таможенного эксперта (эксперта) (фотографии, схемы таблицы, графики, рисунки и т.п.) и являющихся составной частью такого заключения:</xsl:text>
								</td>
							</tr>
							<tr>
								<td>
									<xsl:apply-templates select="rev:ReviewContent/rev:ResearchPart/rev:Part_2_7/rev:Sign" mode="yes_no">
										<xsl:with-param name="yes" select="'в наличии'"/>
										<xsl:with-param name="no" select="'отсутствуют'"/>
									</xsl:apply-templates>
								</td>
							</tr>
							<tr>
								<td colspan="2" style="font-size: 8pt; text-align: center">(нужное отметить)</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:text>Комментарий рецензента:</xsl:text>
									<br/>
									<xsl:apply-templates select="rev:ReviewContent/rev:ResearchPart/rev:Part_2_7/rev:Comments"/>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr>
								<td align="center">
									<b>
										<xsl:text>3. Выводы и заключения</xsl:text>
									</b>
								</td>
							</tr>
							
							<tr>
								<td>
									<br/>
									<xsl:text>3.1. Соответствие выводов вопросам, поставленным на разрешение таможенному(ым) эксперту(ам) (эксперту(ам)), последовательность выводов:</xsl:text>
								</td>
							</tr>
							<tr>
								<td>
									<xsl:apply-templates select="rev:ReviewContent/rev:Conclusions/rev:Part_3_1/rev:Sign" mode="yes_no">
										<xsl:with-param name="yes" select="'соответствует'"/>
										<xsl:with-param name="no" select="'не соответствует'"/>
									</xsl:apply-templates>
								</td>
							</tr>
							<tr>
								<td colspan="2" style="font-size: 8pt; text-align: center">(нужное отметить)</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:text>Комментарий рецензента:</xsl:text>
									<br/>
									<xsl:apply-templates select="rev:ReviewContent/rev:Conclusions/rev:Part_3_1/rev:Comments"/>
								</td>
							</tr>
							
							<tr>
								<td>
									<br/>
									<xsl:text>3.2. Объективность, всесторонность и достоверность выводов:</xsl:text>
								</td>
							</tr>
							<tr>
								<td>
									<xsl:apply-templates select="rev:ReviewContent/rev:Conclusions/rev:Part_3_2/rev:Sign" mode="yes_no">
										<xsl:with-param name="yes" select="'обосновано'"/>
										<xsl:with-param name="no" select="'не обосновано'"/>
									</xsl:apply-templates>
								</td>
							</tr>
							<tr>
								<td colspan="2" style="font-size: 8pt; text-align: center">(нужное отметить)</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:text>Комментарий рецензента:</xsl:text>
									<br/>
									<xsl:apply-templates select="rev:ReviewContent/rev:Conclusions/rev:Part_3_2/rev:Comments"/>
								</td>
							</tr>
							
							<tr>
								<td>
									<br/>
									<xsl:text>3.3. Соответствие выводов экспертной практике ЦЭКТУ (соответствие расширенным рекламентам проведения экспертных исследований, методическим пояснениям, методическим рекомендациям, результатам исследований и т.д.):</xsl:text>
								</td>
							</tr>
							<tr>
								<td>
									<xsl:apply-templates select="rev:ReviewContent/rev:Conclusions/rev:Part_3_3/rev:Sign" mode="yes_no">
										<xsl:with-param name="yes" select="'соответствует'"/>
										<xsl:with-param name="no" select="'не соответствует'"/>
									</xsl:apply-templates>
								</td>
							</tr>
							<tr>
								<td colspan="2" style="font-size: 8pt; text-align: center">(нужное отметить)</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:text>Комментарий рецензента:</xsl:text>
									<br/>
									<xsl:apply-templates select="rev:ReviewContent/rev:Conclusions/rev:Part_3_3/rev:Comments"/>
								</td>
							</tr>
							
							<tr>
								<td>
									<br/>
									<xsl:text>3.4. Полнота раскрытия исследованием таможенного(ых) эксперта(ов) (эксперта(ов)) предмета экспертизы:</xsl:text>
								</td>
							</tr>
							<tr>
								<td>
									<xsl:apply-templates select="rev:ReviewContent/rev:Conclusions/rev:Part_3_4/rev:Sign" mode="yes_no">
										<xsl:with-param name="yes" select="'раскрыт полностью'"/>
										<xsl:with-param name="no" select="'раскрыт не полностью'"/>
									</xsl:apply-templates>
								</td>
							</tr>
							<tr>
								<td colspan="2" style="font-size: 8pt; text-align: center">(нужное отметить)</td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:text>Комментарий рецензента:</xsl:text>
									<br/>
									<xsl:apply-templates select="rev:ReviewContent/rev:Conclusions/rev:Part_3_4/rev:Comments"/>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<br/>
					<b>Заключение рецензента(ов):</b>
					<br/>
					<span style="display: inline-block; width:8mm; height: 4mm; text-align: center; border: 1px solid black;">
						<xsl:if test="rev:ReviewContent/rev:ReviewerOfConclusions/rev:Sign = 1 or translate(substring(rev:ReviewContent/rev:ReviewerOfConclusions/rev:Sign, 1, 1), 't', 'T') = 'T'">X</xsl:if>
					</span>
					<xsl:text> - вывод(ы) таможенного эксперта (эксперта) по поставленному(ым) вопросу(ам) обоснованы.</xsl:text>
					<br/>
					<span style="display: inline-block; width:8mm; height: 4mm; text-align: center; border: 1px solid black;">
						<xsl:if test="rev:ReviewContent/rev:ReviewerOfConclusions/rev:Sign = 0 or translate(substring(rev:ReviewContent/rev:ReviewerOfConclusions/rev:Sign, 1, 1), 'f', 'F') = 'F'">X</xsl:if>
					</span>
					<xsl:text> - вывод(ы) таможенного эксперта (эксперта) по поставленному(ым) вопросу(ам) необоснованы:</xsl:text>
					<div style="width: 100%; padding: 7px;" class="bordered">
						<xsl:text>Установленные факты:</xsl:text>
						<br/>
						<xsl:apply-templates select="rev:ReviewContent/rev:ReviewerOfConclusions/rev:EstablishedFacts"/>
					</div>
					<br/>
					<br/>
					<table>
						<tbody>
							<tr>
								<td colspan="2">Рецензент(ы):</td>
							</tr>
							<xsl:for-each select="rev:ReviewContent/rev:Reviewer">
								<tr valign="bottom">
									<td width="50%" style="border-bottom: 1px solid black;"/>
									<td width="50%" style="border-bottom: 1px solid black; text-align: left;">
										<br/>
										<xsl:apply-templates select="cat_ru:PersonSurname"/>
										<xsl:text> </xsl:text>
										<xsl:value-of select="substring(cat_ru:PersonName, 1, 1)"/>
										<xsl:text>.</xsl:text>
										<xsl:if test="cat_ru:PersonMiddleName">
											<xsl:value-of select="substring(cat_ru:PersonMiddleName, 1, 1)"/>
											<xsl:text>.</xsl:text>
										</xsl:if>
									</td>
								</tr>
								<tr>
									<td colspan="2" style="font-size: 8px; text-align: center;">(подпись и расшифровка подписи рецензента(ов))</td>
								</tr>
							</xsl:for-each>
						</tbody>
					</table>
					<br/>
					<br/>
					<br/>
					<hr style="height: 2px; border:0px; background: black;"/>
					<br/>
					<br/>
					<br/>
					<table>
						<tbody>
							<tr>
								<th>Резолюция Председателя НМС</th>
							</tr>
							<tr>
								<td>
									<br/>
									<xsl:apply-templates select="rev:SMSHead/rev:CoordinationSign" mode="yes_no">
										<xsl:with-param name="yes" select="'Согласовано'"/>
										<xsl:with-param name="no" select="'Не согласовано'"/>
									</xsl:apply-templates>
								</td>
							</tr>
							<tr>
								<td colspan="2" style="font-size: 8pt; text-align: center">(нужное отметить)</td>
							</tr>
							<tr>
								<td><br/></td>
							</tr>
							<tr>
								<td class="bordered">
									<xsl:text>Комментарий Председателя НМС:</xsl:text>
									<br/>
									<xsl:apply-templates select="rev:SMSHead/rev:Comments"/>
								</td>
							</tr>
							<tr>
								<td>
									<br/>
									<xsl:text>Председатель НМС </xsl:text>
									<br/>
									<xsl:apply-templates select="rev:SMSHead"/>
								</td>
							</tr>
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	
	<!-- Шаблон для типа rev:ExpertType -->
	<xsl:template match="rev:Expert">
		<xsl:if test="position() != 1"><br/></xsl:if>
		<xsl:apply-templates select="cat_ru:PersonSurname"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="substring(cat_ru:PersonName, 1, 1)"/>
		<xsl:text>.</xsl:text>
		<xsl:if test="cat_ru:PersonMiddleName">
			<xsl:value-of select="substring(cat_ru:PersonMiddleName, 1, 1)"/>
			<xsl:text>.</xsl:text>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа rev:ExpertSubdivisionType -->
	<xsl:template match="rev:ExpertSubdivision">
		<xsl:for-each select="*[local-name() = 'CustomsCode' or local-name() = 'Name']">
			<xsl:if test="position()!=1">, </xsl:if>
			<xsl:apply-templates select="."/>
		</xsl:for-each>		
	</xsl:template>
	<!-- Шаблон для типа rev:ExpertSummaryType -->
	<xsl:template match="rev:ExpertSummary">
		<xsl:if test="position() != 1"><br/></xsl:if>
		<xsl:text>№ </xsl:text>
		<xsl:apply-templates select="rev:ExpertSummaryNumber"/>
		<xsl:text> от </xsl:text>
		<xsl:apply-templates select="rev:ExpertSummaryDate" mode="russian_date"/>
	</xsl:template>
	<xsl:template match="rev:ResearchPart">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<xsl:if test="rev:Part_2_1">
				<div class="title marg-top">Наличие данных о внешнем осмотре проб и (или) образцов товаров, изъятых документов или средств идентификации</div>
				<div>
					<xsl:apply-templates select="rev:Part_2_1">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rev:Part_2_2">
				<div class="title marg-top">Правильность и достаточность выбора метода(ов) исследования, последовательность исследования</div>
				<div>
					<xsl:apply-templates select="rev:Part_2_2">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rev:Part_2_3">
				<div class="title marg-top">Правильность выбора оборудования, приборов, средств измерений и иных вспомогательных средства</div>
				<div>
					<xsl:apply-templates select="rev:Part_2_3">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rev:Part_2_4">
				<div class="title marg-top">Наличие перечня использованных справочных материалов (литературы)</div>
				<div>
					<xsl:apply-templates select="rev:Part_2_4">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rev:Part_2_5">
				<div class="title marg-top">Наличие разъяснений использованных специальных терминов</div>
				<div>
					<xsl:apply-templates select="rev:Part_2_5">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rev:Part_2_6">
				<div class="title marg-top">Полнота, последовательность и всесторонность исследования</div>
				<div>
					<xsl:apply-templates select="rev:Part_2_6">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
			<xsl:if test="rev:Part_2_7">
				<div class="title marg-top">Наличие приложений к заключению таможенного эксперта (эксперта), иллюстрирующих заключение таможенного эксперта (эксперта) (фотографии, схемы, таблицы, графики, рисунки и т.п.) и являющихся составной частью такого заключения</div>
				<div>
					<xsl:apply-templates select="rev:Part_2_7">
						<xsl:with-param name="wdth" select="$w"/>
					</xsl:apply-templates>
				</div>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа rev:ReviewNumberType -->
	<xsl:template match="rev:ReviewNumber">
		<xsl:apply-templates select="*[local-name() = 'Letter']"/><xsl:apply-templates select="*[local-name() = 'SMSCode']"/><xsl:text>.</xsl:text><xsl:apply-templates select="*[local-name() = 'Date']" mode="num_date"/><xsl:text>.</xsl:text><xsl:apply-templates select="*[local-name() = 'Number']"/>
	</xsl:template>
	<!-- Шаблон для типа rev:ReviewPersonType -->
	<xsl:template match="rev:Reviewer">
		<xsl:if test="position() != 1"><br/></xsl:if>
		<xsl:apply-templates select="cat_ru:PersonSurname"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="cat_ru:PersonName"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="cat_ru:PersonMiddleName"/>
		<xsl:if test="cat_ru:PersonPost">
			<xsl:text>, </xsl:text>
			<xsl:apply-templates select="cat_ru:PersonPost"/>
		</xsl:if>
		<xsl:if test="rev:CustomsCode">
			<xsl:text>, </xsl:text>
			<xsl:text>(</xsl:text>
			<xsl:apply-templates select="rev:CustomsCode/rev:Code"/>
			<xsl:text>) </xsl:text>
			<xsl:apply-templates select="rev:CustomsCode/rev:OfficeName"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа rev:SMSHeadType -->
	<xsl:template match="rev:SMSHead">
		<xsl:apply-templates select="cat_ru:PersonSurname"/>
		<xsl:text> </xsl:text>
		<xsl:value-of select="substring(cat_ru:PersonName, 1, 1)"/>
		<xsl:text>.</xsl:text>
		<xsl:if test="cat_ru:PersonMiddleName">
			<xsl:value-of select="substring(cat_ru:PersonMiddleName, 1, 1)"/>
			<xsl:text>.</xsl:text>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа rev:SuspensionDateType -->
	<xsl:template match="rev:SuspensionDate">
		<xsl:if test="position() != 1"><br/></xsl:if>
		<xsl:text>с </xsl:text>
		<xsl:apply-templates select="rev:StartDateSuspension" mode="russian_date"/>
		<xsl:text> по </xsl:text>
		<xsl:apply-templates select="rev:EndDateSuspension" mode="russian_date"/>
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
	<xsl:template name="month_name_date">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
			
				<xsl:text>"</xsl:text>
				<span style="dislay: inline_block; width: 10mm; text-align: center; border-bottom: 1px solid black;">
					<xsl:value-of select="substring($dateIn,9,2)"/>
				</span>
				<xsl:text>" </xsl:text>
				<xsl:variable name="month_num">
					<xsl:value-of select="substring($dateIn,6,2)"/>
				</xsl:variable>
				<xsl:variable name="month_name">
					<xsl:choose>
						<xsl:when test="$month_num = '01'">января</xsl:when>
						<xsl:when test="$month_num = '02'">февраля</xsl:when>
						<xsl:when test="$month_num = '03'">марта</xsl:when>
						<xsl:when test="$month_num = '04'">апреля</xsl:when>
						<xsl:when test="$month_num = '05'">мая</xsl:when>
						<xsl:when test="$month_num = '06'">июня</xsl:when>
						<xsl:when test="$month_num = '07'">июля</xsl:when>
						<xsl:when test="$month_num = '08'">августа</xsl:when>
						<xsl:when test="$month_num = '09'">сентября</xsl:when>
						<xsl:when test="$month_num = '10'">октября</xsl:when>
						<xsl:when test="$month_num = '11'">ноября</xsl:when>
						<xsl:when test="$month_num = '12'">декабря</xsl:when>
					</xsl:choose>
				</xsl:variable>
				<span style="display: inline-block; width: 30mm; text-align: center; border-bottom: 1px solid black;">
					<xsl:value-of select="$month_name"/>
				</span>
				<xsl:text> 20</xsl:text>
				<span style="display: inline-block; width: 10mm; text-align: center; border-bottom: 1px solid black;">
					<xsl:value-of select="substring($dateIn,3,2)"/>
				</span>
				<xsl:text> г.</xsl:text>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$dateIn"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template name="num_date">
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
	<xsl:template match="//*[local-name()='Review']//*" priority="-1">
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
	<xsl:template match="*" mode="date">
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
	<xsl:template match="*" mode="yes_no">
		<xsl:param name="yes"/>
		<xsl:param name="no"/>
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<table>
				<tbody>
					<tr>
						<td width="50%" align="right" style="padding: 2mm;">
							<span style="display: inline-block; width:4mm; height: 4mm; border: 1px solid black; text-align: center;">
								<xsl:if test=". = 1 or translate(substring(., 1, 1), 't', 'T') = 'T'">X</xsl:if>
							</span>
							<xsl:text> </xsl:text>
							<xsl:value-of select="$yes"/>
						</td>
						<td width="50%" align="left" style="padding: 2mm;">
							<span style="display: inline-block; width:4mm; height: 4mm; border: 1px solid black; text-align: center;">
								<xsl:if test=". = 0 or translate(substring(., 1, 1), 'f', 'F') = 'F'">X</xsl:if>
							</span>
							<xsl:text> </xsl:text>
							<xsl:value-of select="$no"/>
						</td>
					</tr>
				</tbody>
			</table>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="month_name_date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="month_name_date">
				<xsl:with-param name="dateIn" select="."/>
			</xsl:call-template>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="num_date">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="num_date">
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
