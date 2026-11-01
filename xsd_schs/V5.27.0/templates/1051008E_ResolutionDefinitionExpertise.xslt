<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:rdexp="urn:customs.ru:Information:CustomsDocuments:ResolutionDefinitionExpertise:5.24.0" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0">
	<!-- Шаблон для типа ResolutionDefinitionExpertiseType -->
	<xsl:template match="rdexp:ResolutionDefinitionExpertise">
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
                  
                  .inlinetable
					{
					border: 0;
					empty-cells: show;
					border-collapse: collapse;
					margin-top: 1px;
					display:-moz-inline-stack;/*Firefox 2*/
					display:inline-table; /*Хорошие браузеры*/
					_overflow:hidden;/*IE6, IE7*/
					*zoom:1;/*включаем hasLayout для IE6, IE7*/
					*display:inline;/*при hasLayout true display:inline в IE6, IE7 ведёт себя как display:inline-block*/	
					text-indent: 0;
					vertical-align: top;
					align: center;
					text-align: center;
					}
					.descr{
						font-size: 8pt;
						text-align: center;
					}
					.indent{
						text-indent: 1.5em;
					}
					.underlined{
						border-bottom: 1px solid windowtext;
					}
                </style>
			</head>
			<body>
				<div class="page" style="width: {$w}mm;">
					<xsl:if test="rdexp:DefinitionOrResolution = 1"> <!-- Определение -->
						<table>
							<tbody>
								<tr>
									<td width="100%" align="center">
										<b>Федеральная таможенная служба</b>
										<table class="inlinetable" style="width: 100%;">
											<tbody>
												<tr align="center">
													<td class="value">
														<xsl:apply-templates select="rdexp:Initiator"/>
														<br/>
													</td>
												</tr>
												<tr align="center">
													<td class="descr">
														(наименование таможенного органа)
													</td>
												</tr>
											</tbody>
										</table>
									</td>
								</tr>
							</tbody>
						</table>
						<br/>
						<br/>
						<br/>
						<table>
							<tbody>
								<tr align="center">
									<td>
										<b>ОПРЕДЕЛЕНИЕ</b>
									</td>
								</tr>
								<tr align="center">
									<td>
										<b>
										<xsl:text>о назначении </xsl:text>
										<table class="inlinetable" style="width: 70mm;">
											<tbody>
												<tr align="center">
													<td class="value">
														<xsl:apply-templates select="rdexp:CustomExpertiseKind"><xsl:with-param name="ending" select="'ой'"/></xsl:apply-templates>
													</td>
												</tr>
												<tr align="center">
													<td class="descr">
														(наименование экспертизы)
													</td>
												</tr>
											</tbody>
										</table>
										<xsl:text> экспертизы</xsl:text>
										</b>
									</td>
								</tr>
							</tbody>
						</table>
						<br/>
						<table>
							<tbody>
								<tr valign="top">
									<td width="40%">
										<xsl:apply-templates select="rdexp:RDEDate" mode="russian_date_month"/>
									</td>
									<td width="30%"></td>
									<td width="30%">
										<table class="inlinetable" style="width: 100%;">
											<tbody>
												<tr align="center">
													<td class="value">
														<xsl:apply-templates select="rdexp:RDEPlace"/>
													</td>
												</tr>
												<tr align="center">
													<td class="descr">
														(место составления)
													</td>
												</tr>
											</tbody>
										</table>
									</td>
								</tr>
							</tbody>
						</table>
						<br/>
						<table class="inlinetable" style="width: 100%;">
							<tbody>
								<tr align="center">
									<td class="value">
										<xsl:if test="rdexp:InspectorInfo/cat_ru:PersonPost">
											<xsl:apply-templates select="rdexp:InspectorInfo/cat_ru:PersonPost"/>
											<xsl:text>, </xsl:text>
										</xsl:if>
										<xsl:apply-templates select="rdexp:Initiator/cat_ru:OfficeName"/>
										<xsl:text> </xsl:text>
										<xsl:apply-templates select="rdexp:Initiator/cat_ru:Code"/>
										<xsl:text>, </xsl:text>
										<xsl:apply-templates select="rdexp:InspectorInfo" mode="Surname_IO"/>
									</td>
								</tr>
								<tr align="center">
									<td class="descr">
										(должность, таможенный орган, фамилия и инициалы лица, вынесшего определение)
									</td>
								</tr>
							</tbody>
						</table>
						<table>
							<tbody>
								<tr>
									<td>
										<xsl:text>изучив материалы дела об административном правонарушении № </xsl:text>
										<span style="display: inline-block; width: 20mm; text-align: center;" class="underlined">
											<xsl:apply-templates select="rdexp:Offence/rdexp:ActNumber"/>
										</span>
										<xsl:text> в отношении</xsl:text>
									</td>
								</tr>
							</tbody>
						</table>
						<table class="inlinetable" style="width: 100%;">
							<tbody>
								<tr align="center">
									<td class="value">
										<xsl:choose>
											<xsl:when test="rdexp:Offence/rdexp:SubjectofAct[rdexp:UnidentifiedPersonSign = 1 or translate(substring(rdexp:UnidentifiedPersonSign, 1, 1), 'T', 't') = 't']">неустановленное лицо</xsl:when>
											<xsl:otherwise>
												<xsl:if test="rdexp:Offence/rdexp:SubjectofAct/rdexp:SubjectofActName">
													<xsl:apply-templates select="rdexp:Offence/rdexp:SubjectofAct/rdexp:SubjectofActName"/>
												</xsl:if>
												<xsl:if test="rdexp:Offence/rdexp:SubjectofAct/rdexp:SubjectofActName and rdexp:Offence/rdexp:SubjectofAct/rdexp:SubjectofActINN">
													<xsl:text> </xsl:text>
												</xsl:if>
												<xsl:if test="rdexp:Offence/rdexp:SubjectofAct/rdexp:SubjectofActINN">
													<xsl:text>ИНН </xsl:text>
													<xsl:apply-templates select="rdexp:Offence/rdexp:SubjectofAct/rdexp:SubjectofActINN"/>
												</xsl:if>
											</xsl:otherwise>
										</xsl:choose>
									</td>
								</tr>
								<tr align="center">
									<td class="descr">
										(лицо, в отношении которого ведется производство по делу))
									</td>
								</tr>
							</tbody>
						</table>
						<table>
							<tbody>
								<tr>
									<td>
										<xsl:text>по ч. </xsl:text>
										<span style="display: inline-block; width: 20mm; text-align: center;" class="underlined">
											<xsl:apply-templates select="rdexp:Offence/rdexp:PartNumber"/>
										</span>
										<xsl:text> ст. </xsl:text>
										<span style="display: inline-block; width: 20mm; text-align: center;" class="underlined">
											<xsl:apply-templates select="rdexp:Offence/rdexp:ArticleNumber"/>
										</span>
										<xsl:text> КоАП РФ,</xsl:text>
									</td>
								</tr>
							</tbody>
						</table>
						<br/>
						<table>
							<tbody>
								<tr align="center">
									<td>УСТАНОВИЛ</td>
								</tr>
							</tbody>
						</table>
						<table class="inlinetable" style="width: 100%;">
							<tbody>
								<tr align="left">
									<td class="value">
										<!--xsl:apply-templates select="rdexp:BasisOfExpertise"/-->
										<xsl:variable name="BasisOfExpertise_CustC">
											<xsl:apply-templates select="rdexp:BasisOfExpertise"/>
											<!-- в функцию надо сразу содержимое всех элементов -->
										</xsl:variable>
										<xsl:call-template name="replace_p">
											<xsl:with-param name="input" select="$BasisOfExpertise_CustC"/>
										</xsl:call-template>
									</td>
								</tr>
								<tr align="center">
									<td class="descr">
										(основания для назначения экспертизы))
									</td>
								</tr>
							</tbody>
						</table>
						<!--table>
							<tbody>
								<tr>
									<td>
										<xsl:text>Принимая во внимание, что для правильного разрешения дела об административном правонарушении необходимо проведение исследований</xsl:text>
										<br/><xsl:apply-templates select="rdexp:BasisOfExpertise"/><br/>
										<xsl:text>, что требует специальных познаний в науке, технике, искусстве или ремесле (нужное подчеркнуть), руководствуясь ст. 26.4 КоАП РФ,</xsl:text>
									</td>
								</tr>
							</tbody>
						</table-->
						<br/>
						<br/>
						<table>
							<tbody>
								<tr align="center">
									<td>ОПРЕДЕЛИЛ:<br/><br/></td>
								</tr>
								<tr>
									<td>
										<xsl:text>1. Назначить по настоящему делу об административном правонарушении </xsl:text>
										<table class="inlinetable" style="width: 100mm;">
											<tbody>
												<tr align="center">
													<td class="value">
														<xsl:apply-templates select="rdexp:CustomExpertiseKind"><xsl:with-param name="ending" select="'ую'"/></xsl:apply-templates>
													</td>
												</tr>
												<tr align="center">
													<td class="descr">
														(наименование экспертизы)
													</td>
												</tr>
											</tbody>
										</table>
										<xsl:text> экспертизу, поручив ее производство</xsl:text>
										<table class="inlinetable" style="width: 100%;">
											<tbody>
												<tr align="center">
													<td class="value">
														<xsl:apply-templates select="rdexp:CEKTUDivision/rdexp:Name"/>
													</td>
												</tr>
												<tr align="center">
													<td class="descr">
														(фамилия, имя, отчество эксперта или наименование учреждения, в котором должна быть проведена экспертиза)
													</td>
												</tr>
											</tbody>
										</table>
										<br/>
									</td>
								</tr>
								<tr>
									<td>
										<br/>
										<xsl:text>2. Поставить на разрешение эксперту следующие вопросы:</xsl:text>
										<xsl:for-each select="rdexp:Question">
											<table class="inlinetable" style="width: 100%;">
												<tbody>
													<tr align="left">
														<td class="value">
															<xsl:apply-templates select="rdexp:QuestionNumber"/>
															<xsl:text>. </xsl:text>
															<xsl:apply-templates select="rdexp:QuestionText"/>
														</td>
													</tr>
													<tr align="center">
														<td class="descr">
															(формулировка каждого вопроса)
														</td>
													</tr>
												</tbody>
											</table>
										</xsl:for-each>
									</td>
								</tr>
								<tr>
									<td>
										<br/>
										<xsl:text>3. Предоставить в распоряжение эксперта:</xsl:text>
										<table class="inlinetable" style="width: 100%;">
											<tbody>
												<tr align="left">
													<td class="value">
														<xsl:if test="rdexp:StudyObject">
															<br/>
															<xsl:text>Образцы:</xsl:text><br/>
															<xsl:for-each select="rdexp:StudyObject">
																<xsl:value-of select="position()"/><xsl:text>. </xsl:text>
																<xsl:apply-templates select="rdexp:Template"/>
																<xsl:if test="rdexp:TNVEDGroup">
																	<xsl:text> (код ТН ВЭД ЕАЭС - </xsl:text>
																	<xsl:apply-templates select="rdexp:TNVEDGroup"/>
																	<xsl:text>)</xsl:text>
																</xsl:if>
																<xsl:text>; </xsl:text>
																<xsl:apply-templates select="rdexp:Quantity" mode="quantity"/>
																<xsl:text>; </xsl:text>
																<xsl:apply-templates select="rdexp:TemplateType"/>
																<xsl:if test="rdexp:Note">
																	<xsl:text>; примечание: </xsl:text>
																	<xsl:apply-templates select="rdexp:Note"/>
																</xsl:if>
																<br/>
															</xsl:for-each>
														</xsl:if>
														<xsl:if test="rdexp:PresentedDocuments/rdexp:Document">
															<br/>
															<xsl:text>Документы:</xsl:text><br/>
															<xsl:for-each select="rdexp:PresentedDocuments/rdexp:Document">
																<xsl:value-of select="position()"/><xsl:text>. </xsl:text>
																<xsl:apply-templates select="." mode="doc"/>
																<br/>
															</xsl:for-each>
														</xsl:if>
													</td>
												</tr>
												<tr align="center">
													<td class="descr">
														(указывается перечень материалов, предоставляемых в распоряжение эксперта:<br/>
														образцы почерка, пробы и образцы товаров и иных предметов, а также документы,<br/>
														переданные в распоряжение эксперта)
													</td>
												</tr>
											</tbody>
										</table>
									</td>
								</tr>
								<tr>
									<td>
										<br/>
										<xsl:text>Разрешение эксперту повредить или использовать предоставленные пробы и образцы товаров и документы в той мере, в какой это необходимо для проведения исследования и дачи заключения: </xsl:text>
										<xsl:apply-templates select="rdexp:DestructionResolution"/>
										<xsl:if test="not(rdexp:DestructionResolution)"> (да/нет)</xsl:if>
										<xsl:text>.</xsl:text>
									</td>
								</tr>
								<tr>
									<td>
										<br/>
										<xsl:text>4. Поручить </xsl:text>
										<table class="inlinetable" style="width: 120mm;">
											<tbody>
												<tr align="center">
													<td class="value">
														<xsl:apply-templates select="rdexp:PersonWhoInstructedExpert"/>
													</td>
												</tr>
												<tr align="center">
													<td class="descr">
														(кому именно)
													</td>
												</tr>
											</tbody>
										</table>
										<xsl:text> разъяснить</xsl:text><br/>
										<xsl:text>Эксперту его права и обязанности, предусмотренные ст. 25.9 КоАП РФ, и предупредить его об административной ответственности за дачу заведомо ложного заключения (ст. 17.9 КоАП РФ).</xsl:text>
									</td>
								</tr>
								<tr>
									<td>
										<br/>
										<table>
											<tbody>
												<tr valign="bottom" align="center">
													<td width="30%">Должностное лицо таможенного органа</td>
													<td width="2%"></td>
													<td width="28%" class="underlined"></td>
													<td width="2%"></td>
													<td width="38%" class="underlined">
														<xsl:apply-templates select="rdexp:InspectorInfo" mode="Surname_IO"/>
													</td>
												</tr>
												<tr align="center">
													<td></td>
													<td></td>
													<td class="descr">(подпись)</td>
													<td></td>
													<td class="descr">(инициалы и фамилия)</td>
												</tr>
											</tbody>
										</table>
									</td>
								</tr>
								<tr>
									<td>
										<br/>
										<xsl:text>Права и обязанности, предусмотренные ст. 25.9 КоАП РФ, мне разъяснены "___" _______________ 20___г. Одновременно я предупрежден об административной
ответственности за дачу заведомо ложного заключения (ст. 17.9 КоАП РФ).</xsl:text>
									</td>
								</tr>
								<tr>
									<td>
										<br/>
										<table>
											<tbody>
												<tr valign="bottom" align="center">
													<td width="30%">Эксперт</td>
													<td width="2%"></td>
													<td width="28%" class="underlined"></td>
													<td width="2%"></td>
													<td width="38%" class="underlined">
														
													</td>
												</tr>
												<tr align="center">
													<td></td>
													<td></td>
													<td class="descr">(подпись)</td>
													<td></td>
													<td class="descr">(инициалы и фамилия)</td>
												</tr>
											</tbody>
										</table>
									</td>
								</tr>
								<tr>
									<td>
										<br/>
										<xsl:text>С настоящим определением ознакомлен "___" _______________ 20___г.</xsl:text>
									</td>
								</tr>
								<tr>
									<td>
										<br/>
										<xsl:text>До направления настоящего определения для исполнения мне</xsl:text>
										<table class="inlinetable" style="width: 100%;">
											<tbody>
												<tr align="center">
													<td class="value">
														<br/>
													</td>
												</tr>
												<tr align="center">
													<td class="descr">
														(наименование, организационно-правовая форма юридического лица;<br/>
														фамилия, имя, отчество, должность законного представителя юридического лица;<br/>
														фамилия, имя, отчество индивидуального предпринимателя;<br/>
														фамилия, имя, отчество, физического лица (или его законного представителя) серия, номер документа,<br/>
														удостоверяющего личность, кем и когда выдан)
													</td>
												</tr>
											</tbody>
										</table>
										<xsl:text>разъяснены права лица, в отношении которого ведется производство по делу об административном правонарушении (статья 51 Конституции Российской Федерации, статьи 24.2, 24.4, 25.1, 25.3, 25.4, 25.5, 28.7 КоАП РФ), в том числе: заявлять отвод эксперту, просить о привлечении в качестве эксперта указанных мной лиц, ставить вопросы для дачи на них ответов в заключении эксперта.</xsl:text>
									</td>
								</tr>
								<tr>
									<td>
										<br/>
										<table>
											<tbody>
												<tr valign="bottom" align="center">
													<td width="30%"></td>
													<td width="2%"></td>
													<td width="28%" class="underlined"></td>
													<td width="2%"></td>
													<td width="38%" class="underlined">
														<!--xsl:apply-templates select="rdexp:Offence/rdexp:SubjectofAct/rdexp:SubjectofActName"/-->
													</td>
												</tr>
												<tr align="center">
													<td></td>
													<td></td>
													<td class="descr">(подпись)</td>
													<td></td>
													<td class="descr">(инициалы и фамилия)</td>
												</tr>
											</tbody>
										</table>
									</td>
								</tr>
								<tr>
									<td>
										<br/>
										<xsl:text>С настоящим определением ознакомлен "___" _______________ 20___г.</xsl:text>
									</td>
								</tr>
								<tr>
									<td>
										<br/>
										<xsl:text>До направления настоящего определения для исполнения мне</xsl:text>
										<table class="inlinetable" style="width: 100%;">
											<tbody>
												<tr align="center">
													<td class="value">
														<br/>
													</td>
												</tr>
												<tr align="center">
													<td class="descr">
														(наименование, организационно-правовая форма юридического лица;<br/>
														фамилия, имя, отчество, должность законного представителя юридического лица;<br/>
														фамилия, имя, отчество индивидуального предпринимателя;<br/>
														фамилия, имя, отчество, физического лица (или его законного представителя) серия, номер документа,<br/>
														удостоверяющего личность, кем и когда выдан)
													</td>
												</tr>
											</tbody>
										</table>
										<xsl:text>разъяснены права потерпевшего по делу об административном правонарушении (статья 51 Конституции Российской Федерации, статьи 24.2, 24.4, 25.2, 25.3, 25.4, 25.5, 28.7 КоАП РФ), в том числе: заявлять отвод эксперту, просить о привлечении в качестве эксперта указанных мной лиц, ставить вопросы для дачи на них ответов в заключении эксперта.</xsl:text>
									</td>
								</tr>
								<tr>
									<td>
										<br/>
										<table>
											<tbody>
												<tr valign="bottom" align="center">
													<td width="30%"></td>
													<td width="2%"></td>
													<td width="28%" class="underlined"></td>
													<td width="2%"></td>
													<td width="38%" class="underlined">
														<!--span style="color: red;">?</span-->
													</td>
												</tr>
												<tr align="center">
													<td></td>
													<td></td>
													<td class="descr">(подпись)</td>
													<td></td>
													<td class="descr">(инициалы и фамилия)</td>
												</tr>
											</tbody>
										</table>
									</td>
								</tr>
								<tr>
									<td>
										<br/>
										<xsl:text>Примечание: Должностное лицо таможенного органа, в производстве которого находится дело об административном правонарушении, в соответствии с ч. 4 статьи 26.4 КоАП РФ обязано ознакомить лицо, в отношении которого ведется производство по делу об административном правонарушении или его законного представителя, а также потерпевшего или его законного представителя с определением о назначении экспертизы до его направления эксперту или в учреждение, которому поручено проведение экспертизы.</xsl:text>
									</td>
								</tr>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="rdexp:DefinitionOrResolution = 2"> <!-- Постановление -->
						<table>
							<tbody>
								<tr>
									<td width="100%" align="center">
										<b>Федеральная таможенная служба</b>
										<table class="inlinetable" style="width: 100%;">
											<tbody>
												<tr align="center">
													<td class="value">
														<xsl:apply-templates select="rdexp:Initiator"/>
														<br/>
													</td>
												</tr>
												<tr align="center">
													<td class="descr">
														(наименование таможенного органа)
													</td>
												</tr>
											</tbody>
										</table>
									</td>
								</tr>
							</tbody>
						</table>
						<br/>
						<br/>
						<br/>
						<table>
							<tbody>
								<tr align="center">
									<td>
										<b>ПОСТАНОВЛЕНИЕ</b>
									</td>
								</tr>
								<tr align="center">
									<td>
										<b>
										<xsl:text>о назначении </xsl:text>
										<table class="inlinetable" style="width: 70mm;">
											<tbody>
												<tr align="center">
													<td class="value">
														<xsl:apply-templates select="rdexp:CustomExpertiseKind"><xsl:with-param name="ending" select="'ой'"/></xsl:apply-templates>
													</td>
												</tr>
												<tr align="center">
													<td class="descr">
														(наименование экспертизы)
													</td>
												</tr>
											</tbody>
										</table>
										<xsl:text> экспертизы</xsl:text>
										</b>
									</td>
								</tr>
							</tbody>
						</table>
						<br/>
						<table>
							<tbody>
								<tr valign="top">
									<td width="40%">
										<xsl:apply-templates select="rdexp:RDEDate" mode="russian_date_month"/>
									</td>
									<td width="30%"></td>
									<td width="30%">
										<table class="inlinetable" style="width: 100%;">
											<tbody>
												<tr align="center">
													<td class="value">
														<xsl:apply-templates select="rdexp:RDEPlace"/>
													</td>
												</tr>
												<tr align="center">
													<td class="descr">
														(место составления)
													</td>
												</tr>
											</tbody>
										</table>
									</td>
								</tr>
							</tbody>
						</table>
						<br/>
						<table class="inlinetable" style="width: 100%;">
							<tbody>
								<tr align="center">
									<td class="value">
										<xsl:if test="rdexp:InspectorInfo/cat_ru:PersonPost">
											<xsl:apply-templates select="rdexp:InspectorInfo/cat_ru:PersonPost"/>
											<xsl:text>, </xsl:text>
										</xsl:if>
										<xsl:apply-templates select="rdexp:Initiator/cat_ru:OfficeName"/>
										<xsl:text> </xsl:text>
										<xsl:apply-templates select="rdexp:Initiator/cat_ru:Code"/>
										<xsl:text>, </xsl:text>
										<xsl:apply-templates select="rdexp:InspectorInfo" mode="Surname_IO"/>
									</td>
								</tr>
								<tr align="center">
									<td class="descr">
										(должность, таможенный орган, фамилия и инициалы лица, вынесшего определение)
									</td>
								</tr>
							</tbody>
						</table>
						<table>
							<tbody>
								<tr>
									<td>
										<xsl:text>изучив материалы сообщения о преступлении/уголовного дела № </xsl:text>
										<span style="display: inline-block; width: 40mm; text-align: center;" class="underlined">
											<xsl:apply-templates select="rdexp:Offence/rdexp:MsgOffenceNumber"/>
										</span>
									</td>
								</tr>
							</tbody>
						</table>
						<table>
							<tbody>
								<tr>
									<td>
										<xsl:text>по ч. </xsl:text>
										<span style="display: inline-block; width: 20mm; text-align: center;" class="underlined">
											<xsl:apply-templates select="rdexp:Offence/rdexp:PartNumber"/>
										</span>
										<xsl:text> ст. </xsl:text>
										<span style="display: inline-block; width: 20mm; text-align: center;" class="underlined">
											<xsl:apply-templates select="rdexp:Offence/rdexp:ArticleNumber"/>
										</span>
										<xsl:text> УК РФ,</xsl:text>
									</td>
								</tr>
							</tbody>
						</table>
						<br/>
						<table>
							<tbody>
								<tr align="center">
									<td>УСТАНОВИЛ</td>
								</tr>
							</tbody>
						</table>
						<table class="inlinetable" style="width: 100%;">
							<tbody>
								<tr align="left">
									<td class="value">
										<!--xsl:apply-templates select="rdexp:BasisOfExpertise"/-->
										<xsl:variable name="BasisOfExpertise_CustC">
											<xsl:apply-templates select="rdexp:BasisOfExpertise"/>
											<!-- в функцию надо сразу содержимое всех элементов -->
										</xsl:variable>
										<xsl:call-template name="replace_p">
											<xsl:with-param name="input" select="$BasisOfExpertise_CustC"/>
										</xsl:call-template>
									</td>
								</tr>
								<tr align="center">
									<td class="descr">
										(основания для назначения экспертизы))
									</td>
								</tr>
							</tbody>
						</table>
						<!--table>
							<tbody>
								<tr>
									<td>
										<xsl:text>Принимая во внимание, что для правильного разрешения дела об административном правонарушении необходимо проведение исследований</xsl:text>
										<br/><xsl:apply-templates select="rdexp:BasisOfExpertise"/><br/>
										<xsl:text>, что требует специальных познаний в науке, технике, искусстве или ремесле (нужное подчеркнуть), руководствуясь ст. 26.4 КоАП РФ,</xsl:text>
									</td>
								</tr>
							</tbody>
						</table-->
						<br/>
						<br/>
						<table>
							<tbody>
								<tr align="center">
									<td>ПОСТАНОВИЛ:<br/><br/></td>
								</tr>
								<tr>
									<td>
										<xsl:text>1. Назначить </xsl:text>
										<table class="inlinetable" style="width: 100mm;">
											<tbody>
												<tr align="center">
													<td class="value">
														<xsl:apply-templates select="rdexp:CustomExpertiseKind"><xsl:with-param name="ending" select="'ую'"/></xsl:apply-templates>
													</td>
												</tr>
												<tr align="center">
													<td class="descr">
														(наименование экспертизы)
													</td>
												</tr>
											</tbody>
										</table>
										<xsl:text> судебную экспертизу, поручив ее производство</xsl:text>
										<table class="inlinetable" style="width: 100%;">
											<tbody>
												<tr align="center">
													<td class="value">
														<xsl:apply-templates select="rdexp:CEKTUDivision/rdexp:Name"/>
													</td>
												</tr>
												<tr align="center">
													<td class="descr">
														(фамилия, имя, отчество эксперта или наименование учреждения, в котором должна быть проведена экспертиза)
													</td>
												</tr>
											</tbody>
										</table>
										<br/>
									</td>
								</tr>
								<tr>
									<td>
										<br/>
										<xsl:text>2. Поставить перед экспертом вопросы:</xsl:text>
										<xsl:for-each select="rdexp:Question">
											<table class="inlinetable" style="width: 100%;">
												<tbody>
													<tr align="left">
														<td class="value">
															<xsl:apply-templates select="rdexp:QuestionNumber"/>
															<xsl:text>. </xsl:text>
															<xsl:apply-templates select="rdexp:QuestionText"/>
														</td>
													</tr>
													<tr align="center">
														<td class="descr">
															(формулировка каждого вопроса)
														</td>
													</tr>
												</tbody>
											</table>
										</xsl:for-each>
									</td>
								</tr>
								<tr>
									<td>
										<br/>
										<xsl:text>3. Предоставить в распоряжение эксперта:</xsl:text>
										<table class="inlinetable" style="width: 100%;">
											<tbody>
												<tr align="left">
													<td class="value">
														<xsl:if test="rdexp:StudyObject">
															<br/>
															<xsl:text>Образцы:</xsl:text><br/>
															<xsl:for-each select="rdexp:StudyObject">
																<xsl:value-of select="position()"/><xsl:text>. </xsl:text>
																<xsl:apply-templates select="rdexp:Template"/>
																<xsl:text>; </xsl:text>
																<xsl:if test="rdexp:TNVEDGroup">
																	<xsl:text> (код ТН ВЭД ЕАЭС - </xsl:text>
																	<xsl:apply-templates select="rdexp:TNVEDGroup"/>
																	<xsl:text>)</xsl:text>
																</xsl:if>
																<xsl:apply-templates select="rdexp:Quantity" mode="quantity"/>
																<xsl:text>; </xsl:text>
																<xsl:apply-templates select="rdexp:TemplateType"/>
																<xsl:if test="rdexp:Note">
																	<xsl:text>; примечание: </xsl:text>
																	<xsl:apply-templates select="rdexp:Note"/>
																</xsl:if>
																<br/>
															</xsl:for-each>
														</xsl:if>
														<xsl:if test="rdexp:PresentedDocuments/rdexp:Document">
															<br/>
															<xsl:text>Документы:</xsl:text><br/>
															<xsl:for-each select="rdexp:PresentedDocuments/rdexp:Document">
																<xsl:value-of select="position()"/><xsl:text>. </xsl:text>
																<xsl:apply-templates select="." mode="doc"/>
																<br/>
															</xsl:for-each>
														</xsl:if>
													</td>
												</tr>
												<tr align="center">
													<td class="descr">
														(указывается перечень материалов, предоставляемых в распоряжение эксперта:<br/>
														образцы почерка, пробы и образцы товаров и иных предметов, а также документы,<br/>
														переданные в распоряжение эксперта)
													</td>
												</tr>
											</tbody>
										</table>
									</td>
								</tr>
								<tr>
									<td>
										<br/>
										<xsl:text>Разрешение эксперту повредить или использовать предоставленные пробы и образцы товаров и документы в той мере, в какой это необходимо для проведения исследования и дачи заключения: </xsl:text>
										<xsl:apply-templates select="rdexp:DestructionResolution"/>
										<xsl:if test="not(rdexp:DestructionResolution)"> (да/нет)</xsl:if>
										<xsl:text>.</xsl:text>
									</td>
								</tr>
								<tr>
									<td>
										<br/>
										<xsl:text>4. Поручить </xsl:text>
										<table class="inlinetable" style="width: 120mm;">
											<tbody>
												<tr align="center">
													<td class="value">
														<xsl:apply-templates select="rdexp:PersonWhoInstructedExpert"/>
													</td>
												</tr>
												<tr align="center">
													<td class="descr">
														(кому именно)
													</td>
												</tr>
											</tbody>
										</table>
										<xsl:text> разъяснить</xsl:text><br/>
										<xsl:text>эксперту его права и обязанности, предусмотренные ст. 57 УПК РФ, и предупредить его об уголовной ответственности в соответствии со ст. 307 УК РФ за дачу заведомо ложного заключения.</xsl:text>
									</td>
								</tr>
								<tr>
									<td>
										<br/>
										<table>
											<tbody>
												<tr valign="bottom" align="center">
													<td width="30%">Должностное лицо таможенного органа</td>
													<td width="2%"></td>
													<td width="28%" class="underlined"></td>
													<td width="2%"></td>
													<td width="38%" class="underlined">
														<xsl:apply-templates select="rdexp:InspectorInfo" mode="Surname_IO"/>
													</td>
												</tr>
												<tr align="center">
													<td></td>
													<td></td>
													<td class="descr">(подпись)</td>
													<td></td>
													<td class="descr">(инициалы и фамилия)</td>
												</tr>
											</tbody>
										</table>
									</td>
								</tr>
								<tr>
									<td>
										<br/>
										<xsl:text>Права и обязанности, предусмотренные ст. 57 УПК РФ, мне разъяснены "__" _________ 20__г. Одновременно я предупрежден об уголовной ответственности со ст. 307 УК РФ за дачу заведомо ложного заключения.</xsl:text>
									</td>
								</tr>
								<tr>
									<td>
										<br/>
										<table>
											<tbody>
												<tr valign="bottom" align="center">
													<td width="30%">Эксперт</td>
													<td width="2%"></td>
													<td width="28%" class="underlined"></td>
													<td width="2%"></td>
													<td width="38%" class="underlined">
														
													</td>
												</tr>
												<tr align="center">
													<td></td>
													<td></td>
													<td class="descr">(подпись)</td>
													<td></td>
													<td class="descr">(инициалы и фамилия)</td>
												</tr>
											</tbody>
										</table>
									</td>
								</tr>
							</tbody>
						</table>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<xsl:template match="rdexp:DestructionResolution">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:choose>
				<xsl:when test=". = 1 or translate(substring(., 1, 1), 'T', 't') = 't'">да</xsl:when>
				<xsl:otherwise>нет</xsl:otherwise>
			</xsl:choose>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="doc">
		<xsl:apply-templates select="*[local-name() = 'PrDocumentName']"/>
		<xsl:text> № </xsl:text>
		<xsl:apply-templates select="*[local-name() = 'PrDocumentNumber']"/>
		<xsl:text> от </xsl:text>
		<xsl:apply-templates select="*[local-name() = 'PrDocumentDate']" mode="russian_date"/>
	</xsl:template>
	<xsl:template match="rdexp:TemplateType">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:choose>
				<xsl:when test=". = 0">товарные образцы</xsl:when>
				<xsl:when test=". = 1">СВХ</xsl:when>
				<xsl:when test=". = 2">документы</xsl:when>
			</xsl:choose>
		</element>
	</xsl:template>
	<xsl:template match="*" mode="quantity">
		<xsl:apply-templates select="*[local-name() = 'GoodsQuantity']"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="*[local-name() = 'MeasureUnitQualifierName']"/>
		<xsl:if test="*[local-name() = 'MeasureUnitQualifierCode']">
			<xsl:text> (</xsl:text>
			<xsl:apply-templates select="*[local-name() = 'MeasureUnitQualifierCode']"/>
			<xsl:text>)</xsl:text>
		</xsl:if>
	</xsl:template>
	<xsl:template match="*" mode="Surname_IO">
		<xsl:apply-templates select="cat_ru:PersonSurname"/>
		<xsl:text> </xsl:text>
		<xsl:apply-templates select="cat_ru:PersonName" mode="initials"/>
		<xsl:apply-templates select="cat_ru:PersonMiddleName" mode="initials"/>
	</xsl:template>
	<xsl:template match="*" mode="initials">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:value-of select="concat(substring(., 1, 1),'.')"/>
		</element>
	</xsl:template>
	<xsl:template match="rdexp:CustomExpertiseKind">
		<xsl:param name="ending"/>
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:variable name="val">
				<xsl:choose>
					<xsl:when test=". = 1">первичн</xsl:when>
					<xsl:when test=". = 2">дополнительн</xsl:when>
					<xsl:when test=". = 3">повторн</xsl:when>
				</xsl:choose>
			</xsl:variable>
			<xsl:value-of select="concat($val,$ending)"/>
		</element>
	</xsl:template>
	<xsl:template match="rdexp:Initiator">
		<xsl:apply-templates select="cat_ru:OfficeName"/>
		<xsl:text> </xsl:text>
		<xsl:if test="cat_ru:OfficeName">
			<xsl:text>(</xsl:text>
		</xsl:if>
		<xsl:apply-templates select="cat_ru:Code"/>
		<xsl:if test="cat_ru:OfficeName">
			<xsl:text>)</xsl:text>
		</xsl:if>
	</xsl:template>
	<xsl:template name="month">
		<xsl:param name="number"/>
		<xsl:if test="$number='01'">января</xsl:if>
		<xsl:if test="$number='02'">февраля</xsl:if>
		<xsl:if test="$number='03'">марта</xsl:if>
		<xsl:if test="$number='04'">апреля</xsl:if>
		<xsl:if test="$number='05'">мая</xsl:if>
		<xsl:if test="$number='06'">июня</xsl:if>
		<xsl:if test="$number='07'">июля</xsl:if>
		<xsl:if test="$number='08'">августа</xsl:if>
		<xsl:if test="$number='09'">сентября</xsl:if>
		<xsl:if test="$number='10'">октября</xsl:if>
		<xsl:if test="$number='11'">ноября</xsl:if>
		<xsl:if test="$number='12'">декабря</xsl:if>
	</xsl:template>
	<xsl:template name="russian_date_month">
		<xsl:param name="dateIn"/>
		<xsl:choose>
			<xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
				<xsl:text>"</xsl:text>
				<u>&#160;
				<xsl:value-of select="substring($dateIn,9,2)"/>
				&#160;</u>
				<xsl:text>"&#160;</xsl:text>
				<u>&#160;
				<xsl:call-template name="month"><xsl:with-param name="number" select="substring($dateIn,6,2)"/></xsl:call-template> 
				&#160;</u>
				<xsl:text>&#160;</xsl:text>
				<xsl:value-of select="substring($dateIn,1,2)"/>
				<u>
					<xsl:value-of select="substring($dateIn, 3, 2)"/>
				</u>
				<xsl:text> г.</xsl:text>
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
	<xsl:template match="//*[local-name()='ResolutionDefinitionExpertise']//*" priority="-1">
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
	<xsl:template match="*" mode="russian_date_month">
		<xsl:variable name="xpath_date">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="."/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath_date}">
			<xsl:call-template name="russian_date_month">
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
	
	<xsl:template name="replace_p">
		<xsl:param name="input" select="''"/>
		<xsl:param name="pref" select="''"/>
		<xsl:if test="string-length($input) &gt; 0">
			<xsl:variable name="beg_p_left" select="'&lt;p left&gt;'"/>
			<xsl:variable name="beg_p_right" select="'&lt;p right&gt;'"/>
			<xsl:variable name="beg_p_center" select="'&lt;p center&gt;'"/>
			<xsl:variable name="beg_p_justify" select="'&lt;p justify&gt;'"/>
			<xsl:variable name="end_p" select="'&lt;/p&gt;'"/>
			<xsl:variable name="beg_str" select="'&lt;s&gt;'"/>
			<xsl:variable name="str_p" select="substring-before(substring-after($input, '&lt;p '), '&gt;')"/>
			<xsl:variable name="align">
				<xsl:choose>
					<xsl:when test="$str_p = 'right' or $str_p = 'center' or $str_p = 'justify'">
						<xsl:value-of select="$str_p"/>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="'left'"/>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:variable>
			<xsl:variable name="from" select="concat('&lt;p ',$align,'&gt;')"/>
			<xsl:variable name="before_from" select="substring-before($input, $from)"/>
			<xsl:choose>
				<xsl:when test="contains($input, $from)">
					<!--   вывод подстроки предшествующей образцу  + вывод строки замены -->
					<xsl:if test="(string-length($before_from) &gt; 0) and (string-length($pref) &gt; 0)">
						<xsl:value-of select="$pref"/>
					</xsl:if>
					<xsl:value-of select="$before_from"/>
					<xsl:choose>
						<xsl:when test="$from = $beg_p_left or $from = $beg_p_right or $from = $beg_p_center or $from = $beg_p_justify">
							<p style="text-align:{$align};text-indent: 20mm;">
								<xsl:if test="(string-length($before_from) = 0) and (string-length($pref) &gt; 0)">
									<xsl:value-of select="$pref"/>
								</xsl:if>
								<xsl:call-template name="replace_str">
									<xsl:with-param name="input">
										<xsl:choose>
											<xsl:when test="contains(substring-after($input, $from), $end_p)">
												<xsl:value-of select="substring-before(substring-after($input, $from), $end_p)"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="substring-after($input, $from)"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:with-param>
									<xsl:with-param name="from" select="$beg_str"/>
								</xsl:call-template>
							</p>
						</xsl:when>
					</xsl:choose>
					<!--   вход в итерацию -->
					<xsl:call-template name="replace_p">
						<!--  в качестве входного параметра задается подстрока после образца замены  -->
						<xsl:with-param name="input" select="substring-after($input, $end_p)"/>
					</xsl:call-template>
				</xsl:when>
				<xsl:otherwise>
					<xsl:if test="string-length($pref) &gt; 0">
						<xsl:value-of select="$pref"/>
					</xsl:if>
					<xsl:value-of select="$input"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:if>
	</xsl:template>
	<xsl:template name="replace_str">
		<xsl:param name="input"/>
		<xsl:param name="from"/>
		<xsl:choose>
			<xsl:when test="contains($input, $from)">
				<!--   вывод подстроки предшествующей образцу  + вывод строки замены -->
				<xsl:value-of select="substring-before($input, $from)"/>
				<br/>
				<!--   вход в итерацию -->
				<xsl:call-template name="replace_str">
					<!--  в качестве входного параметра задается подстрока после образца замены  -->
					<xsl:with-param name="input" select="substring-after($input, $from)"/>
					<xsl:with-param name="from" select="$from"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$input"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

</xsl:stylesheet>
