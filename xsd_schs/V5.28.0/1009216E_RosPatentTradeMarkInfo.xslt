<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:rptmi="urn:customs.ru:Information:SQDocuments:RosPatentTradeMarkInfo:5.24.0">
	<!-- Шаблон для типа RosPatentTradeMarkInfoType -->
	<xsl:template match="rptmi:RosPatentTradeMarkInfo">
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
				<div class="page" style="width: {$w}mm;">
					<xsl:variable name="cnt_rec" select="count(rptmi:Record)"/>
					<table>
						<tbody>
							<tr>
								<td align="center" class="title">
									<font size="4">
										<b>Сведения из Государственного реестра товарных знаков и знаков обслуживания</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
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
					</xsl:if>
					<div class="title marg-top">Запись Государственного реестра товарных знаков и знаков обслуживания</div>
					<table class="bordered">
						<tbody>
							<xsl:for-each select="rptmi:Record">
								<xsl:if test="$cnt_rec &gt; 1">
									<tr>
										<td class="normal">
											<b>Запись № <xsl:value-of select="position()"/>
											</b>
										</td>
									</tr>
								</xsl:if>
								<tr>
									<td>
										<xsl:apply-templates select="./*"/>
									</td>
								</tr>
								<xsl:if test="position()!=last()">
									<tr>
										<td class="normal">
											<span style="width: 100%;display: inline-block;border-bottom:3px solid;"> </span>
										</td>
									</tr>
									<tr>
										<td class="normal">
											<br/>
										</td>
									</tr>
								</xsl:if>
							</xsl:for-each>
						</tbody>
					</table>
					<xsl:if test="rptmi:AttachedFile">
						<div class="title marg-top">Приложенные файлы</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Наименование файла</td>
									<td class="graphMain bordered">Содержимое файла в формате Base64</td>
								</tr>
								<xsl:for-each select="rptmi:AttachedFile">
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
	<xsl:template match="rptmi:TradeMarkStateRegistrationRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Государственная регистрация товарного знака, знака обслуживания</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<tr>
					<td colspan="2"><b>Сведения о регистрации:</b></td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:for-each select="rptmi:RegistrationDetails">
							<xsl:call-template name="RegistrationDetails"/>
						</xsl:for-each>	
					</td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rptmi:TradeMarkRightsProlongationRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Продление срока действия исключительного права на товарный знак</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<tr>
					<td width="50%" valign="top" class="normal">Дата, до которой продлен срок действия исключительного права</td>
					<td width="50%" class="value" valign="bottom">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="rptmi:ProlongationDate"/>
						</xsl:call-template>
					</td>
				</tr>
				<xsl:if test="rptmi:RegistrationActualState">
					<tr>
						<td colspan="2"><b>Актуальное состояние после внесения записи:</b></td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rptmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>	
						</td>
					</tr>
				</xsl:if>	
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rptmi:OwnerDetailsChangeRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Изменение наименования, фамилии, имени, отчества правообладателя и/или места нахождения или места жительства</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<tr>					
					<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Сведения о правообладателе:</b></td>
				</tr>
				<tr>
					<td width="100%" class="value" valign="bottom" colspan="2">
						<xsl:apply-templates mode="org" select="rptmi:OwnerDetails"/>
					</td>
				</tr>
				<xsl:if test="rptmi:RegistrationActualState">
					<tr>
						<td colspan="2"><b>Актуальное состояние после внесения записи:</b></td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rptmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>	
						</td>
					</tr>
				</xsl:if>	
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rptmi:CorrespondenceAddressChangeRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Изменение адреса для переписки</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<tr>					
					<td width="50%" valign="top" class="normal"><b>Адрес для переписки</b></td>
					<td width="50%" class="value" valign="bottom">
						<xsl:apply-templates mode="ru_address" select="rptmi:CorrespondenceAddress"/>
					</td>
				</tr>
				<xsl:if test="rptmi:RegistrationActualState">
					<tr>
						<td colspan="2"><b>Актуальное состояние после внесения записи:</b></td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rptmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>	
						</td>
					</tr>
				</xsl:if>	
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rptmi:GoodsServicesListLimitationRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Сокращение перечня товаров и/или услуг, для индивидуализации которых зарегистрирован товарный знак</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<tr>					
					<td width="50%" valign="top" class="normal"><b>Указание об изменении</b></td>
					<td width="50%" class="value" valign="bottom">
						<xsl:value-of select="rptmi:LimitationComment"/>
					</td>
				</tr>
				<xsl:if test="rptmi:RegistrationActualState">
					<tr>
						<td colspan="2"><b>Актуальное состояние после внесения записи:</b></td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rptmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>	
						</td>
					</tr>
				</xsl:if>	
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rptmi:TradeMarkElementsChangeRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Изменение отдельных элементов товарного знака, не меняющее его существа</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<tr>					
					<td colspan="2"><b>Изменение отдельных элементов товарного знака, не меняющее его существа:</b></td>
				</tr>
				<tr>					
					<td width="100%" class="value" valign="bottom" colspan="2">
						<xsl:apply-templates select="rptmi:TradeMarkElementsChanges"/>
					</td>
				</tr>
				<xsl:if test="rptmi:RegistrationActualState">
					<tr>
						<td colspan="2"><b>Актуальное состояние после внесения записи:</b></td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rptmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>	
						</td>
					</tr>
				</xsl:if>	
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rptmi:TradeMarkDivisionRegistrationRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Выделение отдельной регистрации товарного знака</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<tr>					
					<td width="50%" valign="top" class="normal"><b>Номер свидетельства на товарный знак по выделенной отдельной регистрации</b></td>
					<td width="50%" class="value" valign="bottom">
						<xsl:value-of select="rptmi:AssociatedApplicationNumber"/>
					</td>
				</tr>
				<xsl:if test="rptmi:ChangeComment">
					<tr>					
						<td width="50%" valign="top" class="normal"><b>Указание об изменении</b></td>
						<td width="50%" class="value" valign="bottom">
							<xsl:value-of select="rptmi:ChangeComment"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:RegistrationActualState">
					<tr>
						<td colspan="2"><b>Актуальное состояние после внесения записи:</b></td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rptmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>	
						</td>
					</tr>
				</xsl:if>	
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rptmi:CollectiveMarkUsersChangesRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Изменение перечня лиц, имеющих право использования коллективного знака</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rptmi:CollectiveMarkUsers">
					<tr>
						<td colspan="2"><b>Сведения о лицах, имеющих право использования коллективного товарного знака:</b></td>
					</tr>
					<tr>					
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:apply-templates select="rptmi:CollectiveMarkUsers"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:RegistrationActualState">
					<tr>
						<td colspan="2"><b>Актуальное состояние после внесения записи:</b></td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rptmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>	
						</td>
					</tr>
				</xsl:if>	
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rptmi:TradeMarkEarlyRightProtectionTerminationRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Досрочное прекращение правовой охраны товарного знака полностью или частично</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rptmi:ExpiryDate">
					<td width="50%" valign="top" class="normal"><b>Дата прекращения правовой охраны</b></td>
					<td width="50%" class="value" valign="bottom">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="rptmi:ExpiryDate"/>
						</xsl:call-template>
					</td>
				</xsl:if>	
				<xsl:if test="rptmi:DecisionText">
					<tr>
						<td colspan="2"><b>Выписка из решения:</b></td>
					</tr>
					<tr>					
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:apply-templates select="rptmi:DecisionText"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:RegistrationActualState">
					<tr>
						<td colspan="2"><b>Актуальное состояние после внесения записи:</b></td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rptmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>	
						</td>
					</tr>
				</xsl:if>	
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rptmi:TradeMarkRightProtectionInvalidationRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Признание предоставления правовой охраны товарному знаку недействительным полностью или частично</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rptmi:DecisionText">
					<tr>
						<td colspan="2"><b>Выписка из решения:</b></td>
					</tr>
					<tr>					
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:apply-templates select="rptmi:DecisionText"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:RegistrationActualState">
					<tr>
						<td colspan="2"><b>Актуальное состояние после внесения записи:</b></td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rptmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>	
						</td>
					</tr>
				</xsl:if>	
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rptmi:ConvertionToCollectiveTradeMarkRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Преобразование товарного знака в коллективный знак</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rptmi:Owner">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Сведения о правообладателе:</b></td>
					</tr>
					<xsl:variable name="cntOwner" select="count(rptmi:Owner)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rptmi:Owner">
								<xsl:if test="$cntOwner &gt; 1">
									<xsl:if test="position()!=1"><br/></xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:CorrespondenceAddress">
					<tr>					
						<td width="50%" valign="top" class="normal"><b>Адрес для переписки</b></td>
						<td width="50%" class="value" valign="bottom">
							<xsl:apply-templates mode="ru_address" select="rptmi:CorrespondenceAddress"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:CollectiveMark">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Признак того, что товарный знак является коллективным, характеристики коллективного товарного знака:</b></td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:CollectiveMark/rptmi:CollectiveMarkUsers">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2">Сведения о лицах, имеющих право использования коллективного товарного знака:</td>
					</tr>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:apply-templates select="rptmi:CollectiveMark/rptmi:CollectiveMarkUsers"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:CollectiveMark/rptmi:CollectiveMarkDescription">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2">Выписка из устава коллективного знака о единых характеристиках качества или иных общих характеристиках товаров:</td>
					</tr>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:apply-templates select="rptmi:CollectiveMark/rptmi:CollectiveMarkDescription"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:RegistrationActualState">
					<tr>
						<td colspan="2"><b>Актуальное состояние после внесения записи:</b></td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rptmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>	
						</td>
					</tr>
				</xsl:if>	
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rptmi:ConvertionToCollectiveTradeMarkRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Преобразование коллективного знака в товарный знак</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rptmi:Owner">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Сведения о правообладателе:</b></td>
					</tr>
					<xsl:variable name="cntOwner" select="count(rptmi:Owner)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rptmi:Owner">
								<xsl:if test="$cntOwner &gt; 1">
									<xsl:if test="position()!=1"><br/></xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:CorrespondenceAddress">
					<tr>					
						<td width="50%" valign="top" class="normal"><b>Адрес для переписки</b></td>
						<td width="50%" class="value" valign="bottom">
							<xsl:apply-templates mode="ru_address" select="rptmi:CorrespondenceAddress"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:RegistrationActualState">
					<tr>
						<td colspan="2"><b>Актуальное состояние после внесения записи:</b></td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rptmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>	
						</td>
					</tr>
				</xsl:if>	
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rptmi:TradeMarkOtherChangesRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Другие изменения, относящиеся к регистрации товарного знака</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rptmi:Comment">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Указание об изменении или выписка из решения суда:</b></td>
					</tr>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:apply-templates select="rptmi:Comment"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:RegistrationActualState">
					<tr>
						<td colspan="2"><b>Актуальное состояние после внесения записи:</b></td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rptmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>	
						</td>
					</tr>
				</xsl:if>	
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rptmi:CorrectionRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Исправление очевидных и технических ошибок в записях Государственного реестра товарных знаков и знаков обслуживания Российской Федерации</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rptmi:RecordErrIdentifier">
					<tr>					
						<td width="50%" valign="top" class="normal"><b>Идентификатор записи, содержащей очевидную или техническую ошибку</b></td>
						<td width="50%" class="value" valign="bottom">
							<xsl:value-of select="rptmi:RecordErrIdentifier"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:CorrectionInfo">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Сведения об исправлении записи:</b></td>
					</tr>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:apply-templates select="rptmi:CorrectionInfo"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:RegistrationActualState">
					<tr>
						<td colspan="2"><b>Актуальное состояние после внесения записи:</b></td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rptmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>	
						</td>
					</tr>
				</xsl:if>	
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rptmi:TradeMarkExclusiveRightTransferWithoutAgreementRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Государственная регистрация перехода исключительного права на товарный знак без договора</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rptmi:Owner">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Сведения о правообладателе:</b></td>
					</tr>
					<xsl:variable name="cntOwner" select="count(rptmi:Owner)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rptmi:Owner">
								<xsl:if test="$cntOwner &gt; 1">
									<xsl:if test="position()!=1"><br/></xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:CorrespondenceAddress">
					<tr>					
						<td width="50%" valign="top" class="normal"><b>Адрес для переписки</b></td>
						<td width="50%" class="value" valign="bottom">
							<xsl:apply-templates mode="ru_address" select="rptmi:CorrespondenceAddress"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:RegistrationActualState">
					<tr>
						<td colspan="2"><b>Актуальное состояние после внесения записи:</b></td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rptmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>	
						</td>
					</tr>
				</xsl:if>	
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rptmi:TradeMarkRightProtectionExpirationRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Прекращение правовой охраны товарного знака</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rptmi:ExpiryDate">
					<tr>					
						<td width="50%" valign="top" class="normal"><b>Дата прекращения правовой охраны</b></td>
						<td width="50%" class="value" valign="bottom">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="rptmi:ExpiryDate"/>
							</xsl:call-template>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:RegistrationActualState">
					<tr>
						<td colspan="2"><b>Актуальное состояние после внесения записи:</b></td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rptmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>	
						</td>
					</tr>
				</xsl:if>	
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rptmi:ConvertionToWellKnownTradeMarkRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Признание зарегистрированного товарного знака общеизвестным в Российской Федерации</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rptmi:WellKnownTradeMarkNumber">
					<tr>					
						<td width="50%" valign="top" class="normal"><b>Номер общеизвестного товарного знака</b></td>
						<td width="50%" class="value" valign="bottom">
							<xsl:value-of select="rptmi:WellKnownTradeMarkNumber"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:Comment">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Указание о признании:</b></td>
					</tr>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:apply-templates select="rptmi:Comment"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:RegistrationActualState">
					<tr>
						<td colspan="2"><b>Актуальное состояние после внесения записи:</b></td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rptmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>	
						</td>
					</tr>
				</xsl:if>	
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rptmi:ConvertionOfNationalRegistrationToInternationalRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Замена национальной регистрации международной регистрацией</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rptmi:InternationalRegistrationNumber">
					<tr>					
						<td width="50%" valign="top" class="normal"><b>Номер международной регистрации</b></td>
						<td width="50%" class="value" valign="bottom">
							<xsl:value-of select="rptmi:InternationalRegistrationNumber"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:RegistrationActualState">
					<tr>
						<td colspan="2"><b>Актуальное состояние после внесения записи:</b></td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rptmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>	
						</td>
					</tr>
				</xsl:if>	
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rptmi:PartialConvertionOfNationalRegistrationToInternationalRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Замена национальной регистрации международной регистрацией для отдельных классов</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rptmi:InternationalRegistrationNumber">
					<tr>					
						<td width="50%" valign="top" class="normal"><b>Номер международной регистрации</b></td>
						<td width="50%" class="value" valign="bottom">
							<xsl:value-of select="rptmi:InternationalRegistrationNumber"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:Comment">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Указание о замене:</b></td>
					</tr>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:apply-templates select="rptmi:Comment"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:RegistrationActualState">
					<tr>
						<td colspan="2"><b>Актуальное состояние после внесения записи:</b></td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rptmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>	
						</td>
					</tr>
				</xsl:if>	
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rptmi:ReceivingDuplicateRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Выдача дубликата свидетельства на товарный знак</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rptmi:RegistrationActualState">
					<tr>
						<td colspan="2"><b>Актуальное состояние после внесения записи:</b></td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rptmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>	
						</td>
					</tr>
				</xsl:if>	
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rptmi:TradeMarkExclusiveRigthFullTransferRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Государственная регистрация договора об отчуждении исключительного права на товарный знак в отношении всех товаров и/или услуг</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rptmi:PreviousHolder">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Лицо, передающее исключительное право:</b></td>
					</tr>
					<xsl:variable name="cntPreviousHolder" select="count(rptmi:PreviousHolder)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rptmi:PreviousHolder">
								<xsl:if test="$cntPreviousHolder &gt; 1">
									<xsl:if test="position()!=1"><br/></xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:NewHolder">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Приобретатель исключительного права:</b></td>
					</tr>
					<xsl:variable name="cntNewHolder" select="count(rptmi:NewHolder)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rptmi:NewHolder">
								<xsl:if test="$cntNewHolder &gt; 1">
									<xsl:if test="position()!=1"><br/></xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:CorrespondenceAddress">
					<tr>					
						<td width="50%" valign="top" class="normal"><b>Адрес для переписки</b></td>
						<td width="50%" class="value" valign="bottom">
							<xsl:apply-templates mode="ru_address" select="rptmi:CorrespondenceAddress"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:RegistrationActualState">
					<tr>
						<td colspan="2"><b>Актуальное состояние после внесения записи:</b></td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rptmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>	
						</td>
					</tr>
				</xsl:if>	
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rptmi:TradeMarkExclusiveRigthPartialTransferRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Государственная регистрация договора об отчуждении исключительного права на товарный знак в отношении части товаров и/или услуг</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rptmi:Claimant">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Лицо, передающее исключительное право:</b></td>
					</tr>
					<xsl:variable name="cntClaimant" select="count(rptmi:Claimant)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rptmi:Claimant">
								<xsl:if test="$cntClaimant &gt; 1">
									<xsl:if test="position()!=1"><br/></xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:Licensee">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Приобретатель исключительного права:</b></td>
					</tr>
					<xsl:variable name="cntLicensee" select="count(rptmi:Licensee)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rptmi:Licensee">
								<xsl:if test="$cntLicensee &gt; 1">
									<xsl:if test="position()!=1"><br/></xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:Comment">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Указание об отчуждении:</b></td>
					</tr>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:apply-templates select="rptmi:Comment"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:ApplicationNumber">
					<tr>					
						<td width="50%" valign="top" class="normal"><b>Номер свидетельства на товарный знак, выданного приобретателю исключительного права</b></td>
						<td width="50%" class="value" valign="bottom">
							<xsl:value-of select="rptmi:ApplicationNumber"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:RegistrationActualState">
					<tr>
						<td colspan="2"><b>Актуальное состояние после внесения записи:</b></td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rptmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>	
						</td>
					</tr>
				</xsl:if>	
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rptmi:UsingRightAgreementRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Государственная регистрация договора о предоставлении права использования</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rptmi:Claimant">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Лицо, предоставляющее право использования:</b></td>
					</tr>
					<xsl:variable name="cntClaimant" select="count(rptmi:Claimant)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rptmi:Claimant">
								<xsl:if test="$cntClaimant &gt; 1">
									<xsl:if test="position()!=1"><br/></xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:Licensee">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Лицо, которому предоставлены права по договору:</b></td>
					</tr>
					<xsl:variable name="cntLicensee" select="count(rptmi:Licensee)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rptmi:Licensee">
								<xsl:if test="$cntLicensee &gt; 1">
									<xsl:if test="position()!=1"><br/></xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:Comment">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Указание условий договора:</b></td>
					</tr>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:apply-templates select="rptmi:Comment"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:RegistrationActualState">
					<tr>
						<td colspan="2"><b>Актуальное состояние после внесения записи:</b></td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rptmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>	
						</td>
					</tr>
				</xsl:if>	
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rptmi:PledgeAgreementRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Государственная регистрация договора залога (последующего залога)</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rptmi:Claimant">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Залогодатель:</b></td>
					</tr>
					<xsl:variable name="cntClaimant" select="count(rptmi:Claimant)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rptmi:Claimant">
								<xsl:if test="$cntClaimant &gt; 1">
									<xsl:if test="position()!=1"><br/></xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:Licensee">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Залогодержатель (последующий залогодержатель):</b></td>
					</tr>
					<xsl:variable name="cntLicensee" select="count(rptmi:Licensee)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rptmi:Licensee">
								<xsl:if test="$cntLicensee &gt; 1">
									<xsl:if test="position()!=1"><br/></xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:Comment">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Указание условий договора:</b></td>
					</tr>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:apply-templates select="rptmi:Comment"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:RegistrationActualState">
					<tr>
						<td colspan="2"><b>Актуальное состояние после внесения записи:</b></td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rptmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>	
						</td>
					</tr>
				</xsl:if>	
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rptmi:RegistratedAgreementChangeRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Государственная регистрация изменений, внесенных в зарегистрированный договор</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rptmi:Claimant">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Лицо, предоставляющее право использования/Лицо, передающее исключительное право/Залогодатель:</b></td>
					</tr>
					<xsl:variable name="cntClaimant" select="count(rptmi:Claimant)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rptmi:Claimant">
								<xsl:if test="$cntClaimant &gt; 1">
									<xsl:if test="position()!=1"><br/></xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:Licensee">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Лицо, которому предоставлены права по договору/Приобретатель исключительного права/Залогодержатель (последующий залогодержатель):</b></td>
					</tr>
					<xsl:variable name="cntLicensee" select="count(rptmi:Licensee)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rptmi:Licensee">
								<xsl:if test="$cntLicensee &gt; 1">
									<xsl:if test="position()!=1"><br/></xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:Agreement">
					<tr>					
						<td width="50%" valign="top" class="normal"><b>Дата и номер государственной регистрации, вид договора, в который вносятся изменения</b></td>
						<td width="50%" class="value" valign="bottom">
							<xsl:apply-templates select="rptmi:Agreement"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:Comment">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Указание об изменениях:</b></td>
					</tr>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:apply-templates select="rptmi:Comment"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:RegistrationActualState">
					<tr>
						<td colspan="2"><b>Актуальное состояние после внесения записи:</b></td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rptmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>	
						</td>
					</tr>
				</xsl:if>	
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rptmi:RegistratedAgreementInvalidationRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Государственная регистрация расторжения зарегистрированного договора</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rptmi:Claimant">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Лицо, предоставляющее право использования/Лицо, передающее исключительное право/Залогодатель:</b></td>
					</tr>
					<xsl:variable name="cntClaimant" select="count(rptmi:Claimant)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rptmi:Claimant">
								<xsl:if test="$cntClaimant &gt; 1">
									<xsl:if test="position()!=1"><br/></xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:Licensee">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Лицо, которому предоставлены права по договору/Приобретатель исключительного права/Залогодержатель (последующий залогодержатель):</b></td>
					</tr>
					<xsl:variable name="cntLicensee" select="count(rptmi:Licensee)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rptmi:Licensee">
								<xsl:if test="$cntLicensee &gt; 1">
									<xsl:if test="position()!=1"><br/></xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:Agreement">
					<tr>					
						<td width="50%" valign="top" class="normal"><b>Дата и номер государственной регистрации, вид расторгаемого договора</b></td>
						<td width="50%" class="value" valign="bottom">
							<xsl:apply-templates select="rptmi:Agreement"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:Comment">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Указание о расторжении:</b></td>
					</tr>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:apply-templates select="rptmi:Comment"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:RegistrationActualState">
					<tr>
						<td colspan="2"><b>Актуальное состояние после внесения записи:</b></td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rptmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>	
						</td>
					</tr>
				</xsl:if>	
			</tbody>
		</table>
	</xsl:template>
	<xsl:template name="RegistrationDetails">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td class="delim" colspan="2">
						<br/>
					</td>
				</tr>
				<tr>
					<td width="50%" valign="top" class="normal">Номер государственной регистрации</td>
					<td width="50%" class="value" valign="bottom">
						<xsl:value-of select="rptmi:RegistrationNumber"/>
					</td>
				</tr>
				<xsl:if test="rptmi:RegistrationDate">
					<tr>
						<td width="50%" valign="top" class="normal">Дата государственной регистрации</td>
						<td width="50%" class="value" valign="bottom">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="rptmi:RegistrationDate"/>
							</xsl:call-template>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:ApplicationNumber">
					<tr>
						<td width="50%" valign="top" class="normal">Номер заявки</td>
						<td width="50%" class="value" valign="bottom">
							<xsl:value-of select="rptmi:ApplicationNumber"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:ApplicationDate">
					<tr>
						<td width="50%" valign="top" class="normal">Дата подачи заявки</td>
						<td width="50%" class="value" valign="bottom">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="rptmi:ApplicationDate"/>
							</xsl:call-template>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:PriorityDate">
					<tr>
						<td width="50%" valign="top" class="normal">Дата приоритета</td>
						<td width="50%" class="value" valign="bottom">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="rptmi:PriorityDate"/>
							</xsl:call-template>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:ExhibitionDate">
					<tr>
						<td width="50%" valign="top" class="normal">Дата выставочного приоритета</td>
						<td width="50%" class="value" valign="bottom">
							<xsl:for-each select="rptmi:ExhibitionDate">
								<xsl:call-template name="russian_date">
									<xsl:with-param name="dateIn" select="."/>
								</xsl:call-template>
								<xsl:if test="position()!=last()">, </xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:ConvectionalPriority">
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">Первая заявка, на основании которой установлен конвекционный приоритет товарного знака</td>
					</tr>
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">
							<table class="border">
								<tbody>
									<tr>
										<td>Код страны подачи первой заявки</td>
										<td>Номер первой заявки</td>
										<td>Дата первой заявки</td>
									</tr>
									<xsl:for-each select="rptmi:ConvectionalPriority">
										<tr>
											<td>
												<xsl:value-of select="rptmi:CountryCode"/>
											</td>
											<td>
												<xsl:value-of select="rptmi:Number"/>
											</td>
											<td>
												<xsl:call-template name="russian_date">
													<xsl:with-param name="dateIn" select="rptmi:Date"/>
												</xsl:call-template>
											</td>
										</tr>
									</xsl:for-each>
								</tbody>
							</table>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:ExpiryDate">
					<tr>
						<td width="50%" valign="top" class="normal">Дата истечения срока действия исключительного права на товарный знак</td>
						<td width="50%" class="value" valign="bottom">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="rptmi:ExpiryDate"/>
							</xsl:call-template>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:Owner">
					<tr>					
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Сведения о правообладателе:</b></td>
					</tr>
					<xsl:variable name="cntOwner" select="count(rptmi:Owner)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rptmi:Owner">
								<xsl:if test="$cntOwner &gt; 1">
									<xsl:if test="position()!=1"><br/></xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:CorrespondenceAddress">
					<tr>
						<td width="50%" valign="top" class="normal">Адрес для переписки</td>
						<td width="50%" class="value" valign="bottom">
							<xsl:apply-templates mode="ru_address" select="rptmi:CorrespondenceAddress"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:TradeMarkDetails">
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2"><br/><b>Сведения о характеристиках товарного знака:</b></td>
					</tr>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:apply-templates select="rptmi:TradeMarkDetails"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:GoodsServices">
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">Перечень товаров и услуг, в отношении которых зарегистрирован товарный знак</td>
					</tr>
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">
							<table class="border">
								<tbody>
									<tr>
										<td width="10%">№ п/п</td>
										<td width="90%">Описание товара/услуги</td>
									</tr>
									<xsl:for-each select="rptmi:GoodsServices/rptmi:GoodsServicesItem">
										<tr>
											<td>
												<xsl:value-of select="rptmi:ItemCount"/>
											</td>
											<td>
												<xsl:apply-templates select="rptmi:Description"/>
											</td>
										</tr>
									</xsl:for-each>
								</tbody>
							</table>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:StateRegistration">
					<tr>
						<td width="50%" valign="top" class="normal">Государственная регситрация договора, на основании которого выдано свидетельство</td>
						<td width="50%" class="value" valign="bottom">
							<xsl:apply-templates select="rptmi:StateRegistration"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:JuridicalConnectedApplication">
					<tr>
						<td width="50%" valign="top" class="normal">Номер и дата юридически связанной заявки</td>
						<td width="50%" class="value" valign="bottom">
							<xsl:for-each select="rptmi:JuridicalConnectedApplication">
								<xsl:apply-templates select="."/>
								<xsl:if test="position()!=last()">;<br/>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:JuridicalConnectedRegistration">
					<tr>
						<td width="50%" valign="top" class="normal">Номер и дата юридически связанной регистрации</td>
						<td width="50%" class="value" valign="bottom">
							<xsl:for-each select="rptmi:JuridicalConnectedRegistration">
								<xsl:apply-templates select="."/>
								<xsl:if test="position()!=last()">;<br/>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:MarkProtect">
					<tr>
						<td width="50%" valign="top" class="normal">Статус правовой охраны товарного знака</td>
						<td width="50%" class="value" valign="bottom">
							<xsl:choose>
								<xsl:when test="rptmi:MarkProtect = '1' or rptmi:MarkProtect = 'true' or rptmi:MarkProtect = 't' or rptmi:MarkProtect = 'TRUE'">ЕСТЬ</xsl:when>
								<xsl:otherwise>НЕТ</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template name="BaseRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td class="delim" colspan="2">
						<br/>
					</td>
				</tr>
				<tr>
					<td width="50%" valign="top" class="normal">Идентификатор записи</td>
					<td width="50%" class="value" valign="bottom">
						<xsl:value-of select="rptmi:RecordIdentifier"/>
					</td>
				</tr>
				<tr>
					<td class="normal" valign="top">Номер свидетельства</td>
					<td class="value" valign="bottom">
						<xsl:value-of select="rptmi:RegistrationNumber"/>
					</td>
				</tr>
				<xsl:if test="rptmi:Base">
					<tr>
						<td class="normal" valign="top">Основание</td>
						<td valign="bottom" class="value">
							<xsl:value-of select="rptmi:Base"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:RecordFillingDate">
					<tr>
						<td class="normal" valign="top">Дата внесения записи в реестр</td>
						<td valign="bottom" class="value">
							<xsl:call-template name="russian_date">
								<xsl:with-param select="rptmi:RecordFillingDate" name="dateIn"/>
							</xsl:call-template>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:PublicationDate">
					<tr>
						<td class="normal" valign="top">Дата публикации</td>
						<td valign="bottom" class="value">
							<xsl:call-template name="russian_date">
								<xsl:with-param select="rptmi:PublicationDate" name="dateIn"/>
							</xsl:call-template>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rptmi:PublicationIdentifier">
					<tr>
						<td class="normal" valign="top">Номер бюллетеня</td>
						<td valign="bottom" class="value">
							<xsl:value-of select="rptmi:PublicationIdentifier"/>
						</td>
					</tr>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="rptmi:StateRegistration|rptmi:JuridicalConnectedApplication|rptmi:JuridicalConnectedRegistration|rptmi:Agreement">
		<xsl:if test="cat_ru:PrDocumentName">
			<xsl:value-of select="cat_ru:PrDocumentName"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:PrDocumentNumber">
			<xsl:text>№ </xsl:text>
			<xsl:value-of select="cat_ru:PrDocumentNumber"/>
			<xsl:text> </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:PrDocumentDate">
			<xsl:text>от </xsl:text>
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="cat_ru:PrDocumentDate"/>
			</xsl:call-template>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа rptmi:AttachedFileType -->
	<xsl:template match="rptmi:AttachedFile">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="rptmi:FileName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="rptmi:FileContent">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
			</tr>
		</div>
	</xsl:template>
	<!-- Реквизиты организации -->
	<xsl:template match="*" mode="org">
		<xsl:if test="RUScat_ru:OrganizationName">
			<xsl:apply-templates select="RUScat_ru:OrganizationName"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:ShortName">
			<xsl:if test="RUScat_ru:OrganizationName">
				<xsl:text> (</xsl:text>
			</xsl:if>
			<xsl:value-of select="RUScat_ru:ShortName"/>
			<xsl:if test="RUScat_ru:OrganizationName">
				<xsl:text>)</xsl:text>
			</xsl:if>
		</xsl:if>
		<xsl:apply-templates select="RUScat_ru:RFOrganizationFeatures"/>
		<xsl:apply-templates select="RUScat_ru:RKOrganizationFeatures"/>
		<xsl:apply-templates select="RUScat_ru:RBOrganizationFeatures"/>
		<xsl:apply-templates select="RUScat_ru:RAOrganizationFeatures"/>
		<xsl:apply-templates select="RUScat_ru:KGOrganizationFeatures"/>
		<xsl:if test="rptmi:OPF">
			<xsl:text>, </xsl:text>
			<xsl:text>ОПФ</xsl:text>
			<xsl:text>: </xsl:text>
			<xsl:value-of select="rptmi:OPF"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCard">
			<xsl:apply-templates select="RUScat_ru:IdentityCard"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:Address">
			<xsl:for-each select="RUScat_ru:Address">
				<xsl:if test="position()=1">
					<xsl:text>;</xsl:text>
					<br/>
					<xsl:text>Адрес</xsl:text>
					<xsl:text>: </xsl:text>
				</xsl:if>
				<xsl:apply-templates mode="ru_address" select="."/>
				<xsl:if test="position()!=last()">
					<xsl:text>;</xsl:text>
					<br/>
				</xsl:if>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="RUScat_ru:Contact">
			<br/>
			<xsl:for-each select="RUScat_ru:Contact">
				<xsl:call-template name="CommunicationDetails"/>
			</xsl:for-each>
		</xsl:if>
	</xsl:template>
	<xsl:template name="CommunicationDetails">
		<xsl:text>Контактные данные</xsl:text>
		<xsl:text>: </xsl:text>
		<xsl:variable name="temp">
			<xsl:call-template name="RUScat_ru:CommunicationDetails"/>
		</xsl:variable>
		<xsl:value-of select="substring($temp,1,string-length($temp)-2)"/>
	</xsl:template>
	<xsl:template name="RUScat_ru:CommunicationDetails" match="RUScat_ru:CommunicationDetails">
		<xsl:if test="cat_ru:Phone">
			<xsl:text>Тел</xsl:text>
			<xsl:text>: </xsl:text>
			<xsl:for-each select="cat_ru:Phone">
				<xsl:value-of select="."/>
				<span class="normal">, </span>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="cat_ru:Fax">
			<xsl:text>Факс</xsl:text>
			<xsl:text>: </xsl:text>
			<xsl:value-of select="cat_ru:Fax"/>
			<xsl:text>, </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:Telex">
			<xsl:text>Телекс</xsl:text>
			<xsl:text>: </xsl:text>
			<xsl:value-of select="cat_ru:Telex"/>
			<xsl:text>, </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:E_mail">
			<xsl:text>Email</xsl:text>
			<xsl:text>: </xsl:text>
			<xsl:for-each select="cat_ru:E_mail">
				<xsl:value-of select="."/>
				<xsl:text>, </xsl:text>
			</xsl:for-each>
		</xsl:if>
	</xsl:template>
	<xsl:template match="RUScat_ru:IdentityCard">
		<xsl:text>, </xsl:text>
		<xsl:text>Документ, удостоверяющий личность ФЛ</xsl:text>
		<xsl:text>: </xsl:text>
		<xsl:if test="RUScat_ru:IdentityCardCode">
			<xsl:value-of select="RUScat_ru:IdentityCardCode"/>
			<xsl:text>&#160;</xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardName">
			<xsl:value-of select="RUScat_ru:IdentityCardName"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:FullIdentityCardName">
			<xsl:if test="string-length(RUScat_ru:IdentityCardName) &gt; 0">
				<xsl:text> (</xsl:text>
			</xsl:if>
			<xsl:value-of select="RUScat_ru:FullIdentityCardName"/>
			<xsl:if test="string-length(RUScat_ru:IdentityCardName) &gt; 0">
				<xsl:text>)</xsl:text>
			</xsl:if>
		</xsl:if>
		<xsl:if test="string-length(RUScat_ru:IdentityCardSeries) &gt; 0 or string-length(RUScat_ru:IdentityCardNumber) &gt; 0">
			<xsl:text>, </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardSeries">
			<xsl:text>серия</xsl:text>
			<xsl:text>: </xsl:text>
			<xsl:value-of select="RUScat_ru:IdentityCardSeries"/>
			<xsl:if test="string-length(RUScat_ru:IdentityCardNumber) &gt; 0">
				<xsl:text>&#160;</xsl:text>
			</xsl:if>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardNumber">
			<xsl:text>№</xsl:text>
			<xsl:text>: </xsl:text>
			<xsl:value-of select="RUScat_ru:IdentityCardNumber"/>
		</xsl:if>
		<xsl:if test="string-length(RUScat_ru:IdentityCardDate) &gt; 0 or string-length(RUScat_ru:OrganizationName) &gt; 0">
			<xsl:text>, </xsl:text>
			<xsl:text>выдан</xsl:text>
			<xsl:text>: </xsl:text>
		</xsl:if>
		<xsl:if test="RUScat_ru:IdentityCardDate">
			<xsl:call-template name="russian_date">
				<xsl:with-param name="dateIn" select="RUScat_ru:IdentityCardDate"/>
			</xsl:call-template>
		</xsl:if>
		<xsl:if test="RUScat_ru:OrganizationName">
			<xsl:text>&#160;</xsl:text>
			<xsl:value-of select="RUScat_ru:OrganizationName"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:IssuerCode">
			<xsl:text>, </xsl:text>
			<xsl:text>код подразделения</xsl:text>
			<xsl:text>: </xsl:text>
			<xsl:value-of select="RUScat_ru:IssuerCode"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:AuthorityId">
			<xsl:text>, </xsl:text>
			<xsl:text>идентификатор организации</xsl:text>
			<xsl:text>: </xsl:text>
			<xsl:value-of select="RUScat_ru:AuthorityId"/>
		</xsl:if>
		<xsl:if test="RUScat_ru:CountryCode">
			<xsl:text>, </xsl:text>
			<xsl:text>страна в уд.личности</xsl:text>
			<xsl:text>: </xsl:text>
			<xsl:value-of select="RUScat_ru:CountryCode"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="RUScat_ru:RFOrganizationFeatures">
		<xsl:if test="string-length(cat_ru:INN) &gt; 0 or string-length(cat_ru:KPP) &gt; 0">
			<xsl:text>, </xsl:text>
			<xsl:if test="string-length(cat_ru:INN) &gt; 0">
				<xsl:text>ИНН</xsl:text>
			</xsl:if>
			<xsl:if test="string-length(cat_ru:INN) &gt; 0 and string-length(cat_ru:KPP) &gt; 0">
				<xsl:text>/</xsl:text>
			</xsl:if>
			<xsl:if test="string-length(cat_ru:KPP) &gt; 0">
				<xsl:text>КПП</xsl:text>
			</xsl:if>
			<xsl:text>: </xsl:text>
		</xsl:if>
		<xsl:if test="cat_ru:INN">
			<xsl:value-of select="cat_ru:INN"/>
		</xsl:if>
		<xsl:if test="cat_ru:KPP">
			<xsl:if test="string-length(cat_ru:INN) &gt; 0">
				<xsl:text> / </xsl:text>
			</xsl:if>
			<xsl:value-of select="cat_ru:KPP"/>
		</xsl:if>
		<xsl:if test="cat_ru:OGRN">
			<xsl:text>, </xsl:text>
			<xsl:text>ОГРН</xsl:text>
			<xsl:text>: </xsl:text>
			<xsl:value-of select="cat_ru:OGRN"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="RUScat_ru:RKOrganizationFeatures">
		<xsl:if test="cat_ru:BIN">
			<xsl:text>, </xsl:text>
			<xsl:text>БИН</xsl:text>
			<xsl:text>: </xsl:text>
			<xsl:value-of select="cat_ru:BIN"/>
		</xsl:if>
		<xsl:if test="cat_ru:IIN">
			<xsl:if test="string-length(cat_ru:BIN) &gt; 0">
				<xsl:text> / </xsl:text>
			</xsl:if>
			<xsl:if test="string-length(cat_ru:BIN) = 0">
				<xsl:text>, </xsl:text>
			</xsl:if>
			<xsl:text>ИИН</xsl:text>
			<xsl:text>: </xsl:text>
			<xsl:value-of select="cat_ru:IIN"/>
		</xsl:if>
		<xsl:if test="cat_ru:ITN">
			<xsl:text>, </xsl:text>
			<xsl:text>ИТН</xsl:text>
			<xsl:text>: </xsl:text>
			<xsl:value-of select="cat_ru:CategoryCode"/>
			<xsl:text> / </xsl:text>
			<xsl:value-of select="cat_ru:KATOCode"/>
			<xsl:if test="cat_ru:RNN">
				<xsl:text> / </xsl:text>
				<xsl:value-of select="cat_ru:RNN"/>
			</xsl:if>
			<xsl:if test="cat_ru:ITNReserv">
				<xsl:text> / </xsl:text>
				<xsl:value-of select="cat_ru:ITNReserv"/>
			</xsl:if>
		</xsl:if>
	</xsl:template>
	<xsl:template match="RUScat_ru:RBOrganizationFeatures">
		<xsl:if test="cat_ru:UNP">
			<xsl:text>, </xsl:text>
			<xsl:text>УНП</xsl:text>
			<xsl:text>: </xsl:text>
			<xsl:value-of select="cat_ru:UNP"/>
		</xsl:if>
		<xsl:if test="cat_ru:RBIdentificationNumber">
			<xsl:text>, </xsl:text>
			<xsl:text>ИНФЛ</xsl:text>
			<xsl:text>: </xsl:text>
			<xsl:value-of select="cat_ru:RBIdentificationNumber"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="RUScat_ru:RAOrganizationFeatures">
		<xsl:if test="cat_ru:UNN">
			<xsl:text>, </xsl:text>
			<xsl:text>УНН</xsl:text>
			<xsl:text>: </xsl:text>
			<xsl:value-of select="cat_ru:UNN"/>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceNumber">
			<xsl:text>, </xsl:text>
			<xsl:text>НЗОУ</xsl:text>
			<xsl:text>: </xsl:text>
			<xsl:value-of select="cat_ru:SocialServiceNumber"/>
		</xsl:if>
		<xsl:if test="cat_ru:SocialServiceCertificate">
			<xsl:text>, </xsl:text>
			<xsl:text>№ справки об отсутв. НЗОУ</xsl:text>
			<xsl:text>: </xsl:text>
			<xsl:value-of select="cat_ru:SocialServiceCertificate"/>
		</xsl:if>
	</xsl:template>
	<xsl:template match="RUScat_ru:KGOrganizationFeatures">
		<xsl:if test="cat_ru:KGINN">
			<xsl:text>, ИНН(ПИН)</xsl:text>
			<xsl:text>: </xsl:text>
			<xsl:value-of select="cat_ru:KGINN"/>
		</xsl:if>
		<xsl:if test="cat_ru:KGOKPO">
			<xsl:text>, ОКПО</xsl:text>
			<xsl:text>: </xsl:text>
			<xsl:value-of select="cat_ru:KGOKPO"/>
		</xsl:if>
	</xsl:template>
	<!-- Шаблон для типа rptmi:TradeMarkDetailsType -->
	<xsl:template match="rptmi:TradeMarkDetails|rptmi:TradeMarkElementsChanges">
		<xsl:value-of select="rptmi:MarkType"/>
		<xsl:if test="rptmi:MarkFile">
			<xsl:for-each select="rptmi:MarkFile">
				<xsl:text>; </xsl:text>
				<xsl:value-of select="."/>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="rptmi:MarkVerbalElements">
			<xsl:text>; </xsl:text>
			<xsl:value-of select="rptmi:MarkVerbalElements"/>
		</xsl:if>
		<xsl:if test="rptmi:MarkDescription">
			<xsl:text>; Описание: </xsl:text>
			<xsl:apply-templates select="rptmi:MarkDescription"/>
		</xsl:if>
		<xsl:if test="rptmi:MarkDisclaimer">
			<xsl:text>; Неохраняемые элементы: </xsl:text>
			<xsl:apply-templates select="rptmi:MarkDisclaimer"/>
		</xsl:if>
		<xsl:if test="rptmi:CollectiveMark/rptmi:CollectiveMarkUsers">
			<xsl:text>; Сведения о лицах, имеющих право использования коллективного товарного знака: </xsl:text>
			<xsl:apply-templates select="rptmi:CollectiveMark/rptmi:CollectiveMarkUsers"/>
		</xsl:if>
		<xsl:if test="rptmi:CollectiveMark/rptmi:CollectiveMarkDescription">
			<xsl:text>; Выписка из устава коллективного знака о единых характеристиках качества или иных общих характеристиках товаров: </xsl:text>
			<xsl:apply-templates select="rptmi:CollectiveMark/rptmi:CollectiveMarkDescription"/>
		</xsl:if>
	</xsl:template>
	<!-- Адрес -->
	<xsl:template match="*" mode="ru_address">
		<xsl:choose>
			<xsl:when test="RUScat_ru:AddressText">
				<xsl:if test="RUScat_ru:AddressKindCode">
					<xsl:choose>
						<xsl:when test="RUScat_ru:AddressKindCode='1'">Адрес регистрации: </xsl:when>
						<xsl:when test="RUScat_ru:AddressKindCode='2'">Фактический адрес: </xsl:when>
						<xsl:when test="RUScat_ru:AddressKindCode='3'">Почтовый адрес: </xsl:when>
					</xsl:choose>
				</xsl:if>
				<xsl:value-of select="RUScat_ru:AddressText"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:for-each select="*">
					<xsl:if test="local-name()='OKTMO'">ОКТМО: </xsl:if>
					<xsl:if test="local-name()='OKATO'"> ОКАТО: </xsl:if>
					<xsl:if test="local-name()='KLADR'">Код КЛАДР: </xsl:if>
					<xsl:if test="local-name()='AOGUID'">Глобальный ИД по ФИАС: </xsl:if>
					<xsl:if test="local-name()='AOID'">Уникальный ИД по ФИАС: </xsl:if>
					<xsl:if test="local-name()='TerritoryCode'">Код единицы административно - территориального деления: </xsl:if>
					<xsl:if test="local-name()='PostOfficeBoxId'">Номер а/я: </xsl:if>
					<xsl:choose>
						<xsl:when test="local-name()='AddressKindCode'">
							<xsl:choose>
								<xsl:when test=".='1'">Адрес регистрации: </xsl:when>
								<xsl:when test=".='2'">Фактический адрес: </xsl:when>
								<xsl:when test=".='3'">Почтовый адрес: </xsl:when>
							</xsl:choose>
						</xsl:when>
						<xsl:when test="local-name()='CountryCode'">
							<xsl:if test="not(../RUScat_ru:CounryName)">
								<xsl:value-of select="."/>
								<xsl:if test="position()!=last()">, </xsl:if>
							</xsl:if>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="."/>
							<xsl:if test="position()!=last()">, </xsl:if>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:for-each>
			</xsl:otherwise>
		</xsl:choose>
		<xsl:if test="rptmi:ReceiverName">
			<xsl:text>, </xsl:text>
			<xsl:value-of select="rptmi:ReceiverName"/>
		</xsl:if>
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
