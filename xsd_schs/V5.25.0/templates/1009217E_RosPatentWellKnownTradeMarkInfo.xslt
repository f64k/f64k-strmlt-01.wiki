<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:rpwktmi="urn:customs.ru:Information:SQDocuments:RosPatentWellKnownTradeMarkInfo:5.24.0">
	<!-- Шаблон для типа RosPatentWellKnownTradeMarkInfoType -->
	<xsl:template match="rpwktmi:RosPatentWellKnownTradeMarkInfo">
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
				<xsl:variable name="cnt_rec" select="count(rpwktmi:Record)"/>
				<div class="page" style="width: {$w}mm;">
					<table>
						<tbody>
							<tr>
								<td align="center" class="title">
									<font size="4">
										<b>Сведения из Государственного реестра общеизвестных товарных знаков</b>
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
					<div class="title marg-top">Запись Государственного реестр общеизвестных товарных знаков</div>
					<table class="bordered">
						<tbody>
							<xsl:for-each select="rpwktmi:Record">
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
					<xsl:if test="rpwktmi:AttachedFile">
						<div class="title marg-top">Приложенные файлы</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Наименование файла</td>
									<td class="graphMain bordered">Содержимое файла в формате Base64</td>
								</tr>
								<xsl:for-each select="rpwktmi:AttachedFile">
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
	<xsl:template match="rpwktmi:WKTradeMarkRightProtectionRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Предоставление правовой охраны общеизвестному товарному знаку</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<b>Сведения о регистрации:</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:for-each select="rpwktmi:RegistrationDetails">
							<xsl:call-template name="RegistrationDetails"/>
						</xsl:for-each>
					</td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpwktmi:OwnerDetailsChangeRecord">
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
					<td width="100%" valign="top" class="normal" colspan="2">
						<br/>
						<b>Сведения о правообладателе:</b>
					</td>
				</tr>
				<tr>
					<td width="100%" class="value" valign="bottom" colspan="2">
						<xsl:apply-templates mode="org" select="rpwktmi:OwnerDetails"/>
					</td>
				</tr>
				<xsl:if test="rpwktmi:RegistrationActualState">
					<tr>
						<td colspan="2">
							<b>Актуальное состояние после внесения записи:</b>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rpwktmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpwktmi:CorrespondenceAddressChangeRecord">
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
					<td width="50%" valign="top" class="normal">
						<b>Адрес для переписки</b>
					</td>
					<td width="50%" class="value" valign="bottom">
						<xsl:apply-templates mode="ru_address" select="rpwktmi:CorrespondenceAddress"/>
					</td>
				</tr>
				<xsl:if test="rpwktmi:RegistrationActualState">
					<tr>
						<td colspan="2">
							<b>Актуальное состояние после внесения записи:</b>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rpwktmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpwktmi:GoodsServicesListLimitationRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Сокращение перечня товаров и/или услуг, для индивидуализации которых зарегистрирован общеизвестный товарный знак</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<tr>
					<td width="50%" valign="top" class="normal">
						<b>Указание об изменении</b>
					</td>
					<td width="50%" class="value" valign="bottom">
						<xsl:value-of select="rpwktmi:LimitationComment"/>
					</td>
				</tr>
				<xsl:if test="rpwktmi:RegistrationActualState">
					<tr>
						<td colspan="2">
							<b>Актуальное состояние после внесения записи:</b>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rpwktmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpwktmi:WKTradeMarkElementsChangeRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Изменение отдельных элементов общеизвестного товарного знака, не меняющее его существа</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<b>Изменение отдельных элементов товарного знака, не меняющее его существа:</b>
					</td>
				</tr>
				<tr>
					<td width="100%" class="value" valign="bottom" colspan="2">
						<xsl:apply-templates select="rpwktmi:TradeMarkElementsChanges"/>
					</td>
				</tr>
				<xsl:if test="rpwktmi:RegistrationActualState">
					<tr>
						<td colspan="2">
							<b>Актуальное состояние после внесения записи:</b>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rpwktmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpwktmi:WKTradeMarkRightProtectionTerminationRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Прекращение правовой охраны общеизвестного товарного знака полностью или частично</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rpwktmi:ExpiryDate">
					<td width="50%" valign="top" class="normal">
						<b>Дата прекращения правовой охраны</b>
					</td>
					<td width="50%" class="value" valign="bottom">
						<xsl:call-template name="russian_date">
							<xsl:with-param name="dateIn" select="rpwktmi:ExpiryDate"/>
						</xsl:call-template>
					</td>
				</xsl:if>
				<xsl:if test="rpwktmi:DecisionText">
					<tr>
						<td colspan="2">
							<b>Выписка из решения:</b>
						</td>
					</tr>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:apply-templates select="rpwktmi:DecisionText"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:RegistrationActualState">
					<tr>
						<td colspan="2">
							<b>Актуальное состояние после внесения записи:</b>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rpwktmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpwktmi:WKTradeMarkRightProtectionInvalidationRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Признание предоставления правовой охраны общеизвестному товарному знаку недействительным полностью или частично</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rpwktmi:DecisionText">
					<tr>
						<td colspan="2">
							<b>Выписка из решения:</b>
						</td>
					</tr>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:apply-templates select="rpwktmi:DecisionText"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:RegistrationActualState">
					<tr>
						<td colspan="2">
							<b>Актуальное состояние после внесения записи:</b>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rpwktmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpwktmi:WKTradeMarkOtherChangesRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Другие изменения, относящиеся к общеизвестному товарному знаку</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rpwktmi:Comment">
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">
							<br/>
							<b>Указание об изменении или выписка из решения суда:</b>
						</td>
					</tr>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:apply-templates select="rpwktmi:Comment"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:RegistrationActualState">
					<tr>
						<td colspan="2">
							<b>Актуальное состояние после внесения записи:</b>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rpwktmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpwktmi:CorrectionRecord">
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
				<xsl:if test="rpwktmi:RecordErrIdentifier">
					<tr>
						<td width="50%" valign="top" class="normal">
							<b>Идентификатор записи, содержащей очевидную или техническую ошибку</b>
						</td>
						<td width="50%" class="value" valign="bottom">
							<xsl:value-of select="rpwktmi:RecordErrIdentifier"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:CorrectionInfo">
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">
							<br/>
							<b>Сведения об исправлении записи:</b>
						</td>
					</tr>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:apply-templates select="rpwktmi:CorrectionInfo"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:RegistrationActualState">
					<tr>
						<td colspan="2">
							<b>Актуальное состояние после внесения записи:</b>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rpwktmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpwktmi:WKTradeMarkExclusiveRightTransferWithoutAgreementRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Государственная регистрация перехода исключительного права на общеизвестный товарный знак без договора</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rpwktmi:Owner">
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">
							<br/>
							<b>Сведения о правообладателе:</b>
						</td>
					</tr>
					<xsl:variable name="cntOwner" select="count(rpwktmi:Owner)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rpwktmi:Owner">
								<xsl:if test="$cntOwner &gt; 1">
									<xsl:if test="position()!=1">
										<br/>
									</xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:CorrespondenceAddress">
					<tr>
						<td width="50%" valign="top" class="normal">
							<b>Адрес для переписки</b>
						</td>
						<td width="50%" class="value" valign="bottom">
							<xsl:apply-templates mode="ru_address" select="rpwktmi:CorrespondenceAddress"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:RegistrationActualState">
					<tr>
						<td colspan="2">
							<b>Актуальное состояние после внесения записи:</b>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rpwktmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpwktmi:WKTradeMarkCertificateIssueRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Выдача свидетельства на общеизвестный товарный знак</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rpwktmi:CertificateIssueDate">
					<tr>
						<td width="50%" valign="top" class="normal">
							<b>Дата выдачи свидетельства</b>
						</td>
						<td width="50%" class="value" valign="bottom">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="rpwktmi:CertificateIssueDate"/>
							</xsl:call-template>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:RegistrationActualState">
					<tr>
						<td colspan="2">
							<b>Актуальное состояние после внесения записи:</b>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rpwktmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpwktmi:ReceivingDuplicateRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Выдача дубликата свидетельства на общеизвестный товарный знак</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rpwktmi:RegistrationActualState">
					<tr>
						<td colspan="2">
							<b>Актуальное состояние после внесения записи:</b>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rpwktmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpwktmi:WKTradeMarkExclusiveRigthFullTransferRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Государственная регистрация договора об отчуждении исключительного права на общеизвестный товарный знак в отношении всех товаров и/или услуг</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rpwktmi:PreviousHolder">
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">
							<br/>
							<b>Лицо, передающее исключительное право:</b>
						</td>
					</tr>
					<xsl:variable name="cntPreviousHolder" select="count(rpwktmi:PreviousHolder)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rpwktmi:PreviousHolder">
								<xsl:if test="$cntPreviousHolder &gt; 1">
									<xsl:if test="position()!=1">
										<br/>
									</xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:NewHolder">
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">
							<br/>
							<b>Приобретатель исключительного права:</b>
						</td>
					</tr>
					<xsl:variable name="cntNewHolder" select="count(rpwktmi:NewHolder)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rpwktmi:NewHolder">
								<xsl:if test="$cntNewHolder &gt; 1">
									<xsl:if test="position()!=1">
										<br/>
									</xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:CorrespondenceAddress">
					<tr>
						<td width="50%" valign="top" class="normal">
							<b>Адрес для переписки</b>
						</td>
						<td width="50%" class="value" valign="bottom">
							<xsl:apply-templates mode="ru_address" select="rpwktmi:CorrespondenceAddress"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:RegistrationActualState">
					<tr>
						<td colspan="2">
							<b>Актуальное состояние после внесения записи:</b>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rpwktmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpwktmi:WKTradeMarkExclusiveRigthPartialTransferRecord">
		<table width="100%" class="graphMain">
			<tbody>
				<tr>
					<td colspan="2" bgcolor="silver" class="normal">
						<b>Государственная регистрация договора об отчуждении исключительного права на общеизвестный товарный знак в отношении части товаров и/или услуг</b>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<xsl:call-template name="BaseRecord"/>
					</td>
				</tr>
				<xsl:if test="rpwktmi:Claimant">
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">
							<br/>
							<b>Лицо, передающее исключительное право:</b>
						</td>
					</tr>
					<xsl:variable name="cntClaimant" select="count(rpwktmi:Claimant)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rpwktmi:Claimant">
								<xsl:if test="$cntClaimant &gt; 1">
									<xsl:if test="position()!=1">
										<br/>
									</xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:Licensee">
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">
							<br/>
							<b>Приобретатель исключительного права:</b>
						</td>
					</tr>
					<xsl:variable name="cntLicensee" select="count(rpwktmi:Licensee)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rpwktmi:Licensee">
								<xsl:if test="$cntLicensee &gt; 1">
									<xsl:if test="position()!=1">
										<br/>
									</xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:Comment">
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">
							<br/>
							<b>Указание об отчуждении:</b>
						</td>
					</tr>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:apply-templates select="rpwktmi:Comment"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:ApplicationNumber">
					<tr>
						<td width="50%" valign="top" class="normal">
							<b>Номер свидетельства на товарный знак, выданного приобретателю исключительного права</b>
						</td>
						<td width="50%" class="value" valign="bottom">
							<xsl:value-of select="rpwktmi:ApplicationNumber"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:RegistrationActualState">
					<tr>
						<td colspan="2">
							<b>Актуальное состояние после внесения записи:</b>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rpwktmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpwktmi:UsingRightAgreementRecord">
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
				<xsl:if test="rpwktmi:Claimant">
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">
							<br/>
							<b>Лицо, предоставляющее право использования:</b>
						</td>
					</tr>
					<xsl:variable name="cntClaimant" select="count(rpwktmi:Claimant)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rpwktmi:Claimant">
								<xsl:if test="$cntClaimant &gt; 1">
									<xsl:if test="position()!=1">
										<br/>
									</xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:Licensee">
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">
							<br/>
							<b>Лицо, которому предоставлены права по договору:</b>
						</td>
					</tr>
					<xsl:variable name="cntLicensee" select="count(rpwktmi:Licensee)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rpwktmi:Licensee">
								<xsl:if test="$cntLicensee &gt; 1">
									<xsl:if test="position()!=1">
										<br/>
									</xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:Comment">
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">
							<br/>
							<b>Указание условий договора:</b>
						</td>
					</tr>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:apply-templates select="rpwktmi:Comment"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:RegistrationActualState">
					<tr>
						<td colspan="2">
							<b>Актуальное состояние после внесения записи:</b>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rpwktmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpwktmi:PledgeAgreementRecord">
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
				<xsl:if test="rpwktmi:Claimant">
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">
							<br/>
							<b>Залогодатель:</b>
						</td>
					</tr>
					<xsl:variable name="cntClaimant" select="count(rpwktmi:Claimant)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rpwktmi:Claimant">
								<xsl:if test="$cntClaimant &gt; 1">
									<xsl:if test="position()!=1">
										<br/>
									</xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:Licensee">
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">
							<br/>
							<b>Залогодержатель (последующий залогодержатель):</b>
						</td>
					</tr>
					<xsl:variable name="cntLicensee" select="count(rpwktmi:Licensee)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rpwktmi:Licensee">
								<xsl:if test="$cntLicensee &gt; 1">
									<xsl:if test="position()!=1">
										<br/>
									</xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:Comment">
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">
							<br/>
							<b>Указание условий договора:</b>
						</td>
					</tr>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:apply-templates select="rpwktmi:Comment"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:RegistrationActualState">
					<tr>
						<td colspan="2">
							<b>Актуальное состояние после внесения записи:</b>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rpwktmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpwktmi:RegistratedAgreementChangeRecord">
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
				<xsl:if test="rpwktmi:Claimant">
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">
							<br/>
							<b>Лицо, предоставляющее право использования/Лицо, передающее исключительное право/Залогодатель:</b>
						</td>
					</tr>
					<xsl:variable name="cntClaimant" select="count(rpwktmi:Claimant)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rpwktmi:Claimant">
								<xsl:if test="$cntClaimant &gt; 1">
									<xsl:if test="position()!=1">
										<br/>
									</xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:Licensee">
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">
							<br/>
							<b>Лицо, которому предоставлены права по договору/Приобретатель исключительного права/Залогодержатель (последующий залогодержатель):</b>
						</td>
					</tr>
					<xsl:variable name="cntLicensee" select="count(rpwktmi:Licensee)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rpwktmi:Licensee">
								<xsl:if test="$cntLicensee &gt; 1">
									<xsl:if test="position()!=1">
										<br/>
									</xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:Agreement">
					<tr>
						<td width="50%" valign="top" class="normal">
							<b>Дата и номер государственной регистрации, вид договора, в который вносятся изменения</b>
						</td>
						<td width="50%" class="value" valign="bottom">
							<xsl:apply-templates select="rpwktmi:Agreement"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:Comment">
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">
							<br/>
							<b>Указание об изменениях:</b>
						</td>
					</tr>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:apply-templates select="rpwktmi:Comment"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:RegistrationActualState">
					<tr>
						<td colspan="2">
							<b>Актуальное состояние после внесения записи:</b>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rpwktmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template match="rpwktmi:RegistratedAgreementInvalidationRecord">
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
				<xsl:if test="rpwktmi:Claimant">
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">
							<br/>
							<b>Лицо, предоставляющее право использования/Лицо, передающее исключительное право/Залогодатель:</b>
						</td>
					</tr>
					<xsl:variable name="cntClaimant" select="count(rpwktmi:Claimant)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rpwktmi:Claimant">
								<xsl:if test="$cntClaimant &gt; 1">
									<xsl:if test="position()!=1">
										<br/>
									</xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:Licensee">
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">
							<br/>
							<b>Лицо, которому предоставлены права по договору/Приобретатель исключительного права/Залогодержатель (последующий залогодержатель):</b>
						</td>
					</tr>
					<xsl:variable name="cntLicensee" select="count(rpwktmi:Licensee)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rpwktmi:Licensee">
								<xsl:if test="$cntLicensee &gt; 1">
									<xsl:if test="position()!=1">
										<br/>
									</xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:Agreement">
					<tr>
						<td width="50%" valign="top" class="normal">
							<b>Дата и номер государственной регистрации, вид расторгаемого договора</b>
						</td>
						<td width="50%" class="value" valign="bottom">
							<xsl:apply-templates select="rpwktmi:Agreement"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:Comment">
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">
							<br/>
							<b>Указание о расторжении:</b>
						</td>
					</tr>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:apply-templates select="rpwktmi:Comment"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:RegistrationActualState">
					<tr>
						<td colspan="2">
							<b>Актуальное состояние после внесения записи:</b>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<xsl:for-each select="rpwktmi:RegistrationActualState">
								<xsl:call-template name="RegistrationDetails"/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<!-- Шаблон для типа rpwktmi:AttachedFileType -->
	<xsl:template match="rpwktmi:AttachedFile">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<tr>
				<td class="graphMain bordered">
					<xsl:value-of select="rpwktmi:FileName"/>
				</td>
				<td class="graphMain bordered">
					<xsl:for-each select="rpwktmi:FileContent">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:value-of select="."/>
					</xsl:for-each>
				</td>
			</tr>
		</div>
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
					<td width="50%" valign="top" class="normal">Идентификатор записи</td>
					<td width="50%" class="value" valign="bottom">
						<xsl:value-of select="rpwktmi:RecordIdentifier"/>
					</td>
				</tr>
				<tr>
					<td width="50%" valign="top" class="normal">Номер общеизвестного товарного знака</td>
					<td width="50%" class="value" valign="bottom">
						<xsl:value-of select="rpwktmi:RegistrationNumber"/>
					</td>
				</tr>
				<xsl:if test="rpwktmi:EffectiveDate">
					<tr>
						<td width="50%" valign="top" class="normal">Дата вступления в силу решения</td>
						<td width="50%" class="value" valign="bottom">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="rpwktmi:EffectiveDate"/>
							</xsl:call-template>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:RegistrationDate">
					<tr>
						<td width="50%" valign="top" class="normal">Дата, с которой товарный знак признан общеизвестным</td>
						<td width="50%" class="value" valign="bottom">
							<xsl:call-template name="russian_date">
								<xsl:with-param name="dateIn" select="rpwktmi:RegistrationDate"/>
							</xsl:call-template>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:Owner">
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">
							<br/>
							<b>Сведения о правообладателе:</b>
						</td>
					</tr>
					<xsl:variable name="cntOwner" select="count(rpwktmi:Owner)"/>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:for-each select="rpwktmi:Owner">
								<xsl:if test="$cntOwner &gt; 1">
									<xsl:if test="position()!=1">
										<br/>
									</xsl:if>
									<xsl:value-of select="position()"/>
									<xsl:text>) </xsl:text>
								</xsl:if>
								<xsl:apply-templates mode="org" select="."/>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:CorrespondenceAddress">
					<tr>
						<td width="50%" valign="top" class="normal">Адрес для переписки</td>
						<td width="50%" class="value" valign="bottom">
							<xsl:apply-templates mode="ru_address" select="rpwktmi:CorrespondenceAddress"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:TradeMarkDetails">
					<tr>
						<td width="100%" valign="top" class="normal" colspan="2">
							<br/>
							<b>Сведения о характеристиках общеизвестного товарного знака:</b>
						</td>
					</tr>
					<tr>
						<td width="100%" class="value" valign="bottom" colspan="2">
							<xsl:apply-templates select="rpwktmi:TradeMarkDetails"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:GoodsServices">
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
									<xsl:for-each select="rpwktmi:GoodsServices/rpwktmi:GoodsServicesItem">
										<tr>
											<td>
												<xsl:value-of select="rpwktmi:ItemCount"/>
											</td>
											<td>
												<xsl:apply-templates select="rpwktmi:Description"/>
											</td>
										</tr>
									</xsl:for-each>
								</tbody>
							</table>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:StateRegistration">
					<tr>
						<td width="50%" valign="top" class="normal">Государственная регситрация договора, на основании которого выдано свидетельство</td>
						<td width="50%" class="value" valign="bottom">
							<xsl:apply-templates select="rpwktmi:StateRegistration"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:JuridicalConnectedApplication">
					<tr>
						<td width="50%" valign="top" class="normal">Номер и дата юридически связанной заявки</td>
						<td width="50%" class="value" valign="bottom">
							<xsl:for-each select="rpwktmi:JuridicalConnectedApplication">
								<xsl:apply-templates select="."/>
								<xsl:if test="position()!=last()">;<br/>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:JuridicalConnectedRegistration">
					<tr>
						<td width="50%" valign="top" class="normal">Номер и дата юридически связанной регистрации</td>
						<td width="50%" class="value" valign="bottom">
							<xsl:for-each select="rpwktmi:JuridicalConnectedRegistration">
								<xsl:apply-templates select="."/>
								<xsl:if test="position()!=last()">;<br/>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:MarkProtect">
					<tr>
						<td width="50%" valign="top" class="normal">Статус правовой охраны товарного знака</td>
						<td width="50%" class="value" valign="bottom">
							<xsl:choose>
								<xsl:when test="rpwktmi:MarkProtect = '1' or rpwktmi:MarkProtect = 'true' or rpwktmi:MarkProtect = 't' or rpwktmi:MarkProtect = 'TRUE'">ЕСТЬ</xsl:when>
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
						<xsl:value-of select="rpwktmi:RecordIdentifier"/>
					</td>
				</tr>
				<tr>
					<td class="normal" valign="top">Номер государственной регистрации</td>
					<td class="value" valign="bottom">
						<xsl:value-of select="rpwktmi:RegistrationNumber"/>
					</td>
				</tr>
				<xsl:if test="rpwktmi:Base">
					<tr>
						<td class="normal" valign="top">Основание</td>
						<td valign="bottom" class="value">
							<xsl:value-of select="rpwktmi:Base"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:RecordFillingDate">
					<tr>
						<td class="normal" valign="top">Дата внесения записи в реестр</td>
						<td valign="bottom" class="value">
							<xsl:call-template name="russian_date">
								<xsl:with-param select="rpwktmi:RecordFillingDate" name="dateIn"/>
							</xsl:call-template>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:PublicationDate">
					<tr>
						<td class="normal" valign="top">Дата публикации</td>
						<td valign="bottom" class="value">
							<xsl:call-template name="russian_date">
								<xsl:with-param select="rpwktmi:PublicationDate" name="dateIn"/>
							</xsl:call-template>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="rpwktmi:PublicationIdentifier">
					<tr>
						<td class="normal" valign="top">Номер бюллетеня</td>
						<td valign="bottom" class="value">
							<xsl:value-of select="rpwktmi:PublicationIdentifier"/>
						</td>
					</tr>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<!-- Шаблон для типа cat_ru:DocumentBaseType -->
	<xsl:template match="rpwktmi:StateRegistration|rpwktmi:JuridicalConnectedApplication|rpwktmi:JuridicalConnectedRegistration|rpwktmi:Agreement">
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
		<xsl:if test="rpwktmi:OPF">
			<xsl:text>, </xsl:text>
			<xsl:text>ОПФ</xsl:text>
			<xsl:text>: </xsl:text>
			<xsl:value-of select="rpwktmi:OPF"/>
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
	<!-- Шаблон для типа rpwktmi:TradeMarkDetailsType -->
	<xsl:template match="rpwktmi:TradeMarkDetails|rpwktmi:TradeMarkElementsChanges">
		<xsl:value-of select="rpwktmi:MarkType"/>
		<xsl:if test="rpwktmi:MarkFile">
			<xsl:for-each select="rpwktmi:MarkFile">
				<xsl:text>; </xsl:text>
				<xsl:value-of select="."/>
			</xsl:for-each>
		</xsl:if>
		<xsl:if test="rpwktmi:MarkVerbalElements">
			<xsl:text>; </xsl:text>
			<xsl:value-of select="rpwktmi:MarkVerbalElements"/>
		</xsl:if>
		<xsl:if test="rpwktmi:MarkDescription">
			<xsl:text>; Описание: </xsl:text>
			<xsl:apply-templates select="rpwktmi:MarkDescription"/>
		</xsl:if>
		<xsl:if test="rpwktmi:MarkDisclaimer">
			<xsl:text>; Неохраняемые элементы: </xsl:text>
			<xsl:apply-templates select="rpwktmi:MarkDisclaimer"/>
		</xsl:if>
		<xsl:if test="rpwktmi:CollectiveMark/rpwktmi:CollectiveMarkUsers">
			<xsl:text>; Сведения о лицах, имеющих право использования коллективного товарного знака: </xsl:text>
			<xsl:apply-templates select="rpwktmi:CollectiveMark/rpwktmi:CollectiveMarkUsers"/>
		</xsl:if>
		<xsl:if test="rpwktmi:CollectiveMark/rpwktmi:CollectiveMarkDescription">
			<xsl:text>; Выписка из устава коллективного знака о единых характеристиках качества или иных общих характеристиках товаров: </xsl:text>
			<xsl:apply-templates select="rpwktmi:CollectiveMark/rpwktmi:CollectiveMarkDescription"/>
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
		<xsl:if test="rpwktmi:ReceiverName">
			<xsl:text>, </xsl:text>
			<xsl:value-of select="rpwktmi:ReceiverName"/>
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
