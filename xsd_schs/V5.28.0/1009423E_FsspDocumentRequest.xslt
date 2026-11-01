<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:fssp_req="urn:customs.ru:Information:SQDocuments:FsspDocumentRequest:5.28.0" xmlns:fbt="urn:customs.ru:Information:SQDocuments:FileTransfer:5.24.0">
	<!-- Шаблон для типа FsspDocumentRequestType -->
	<xsl:template match="fssp_req:FsspDocumentRequest">
		<xsl:param name="w" select="297"/>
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
										<b>Исполнительные документы и постановления по исполнительному производству</b>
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
					</xsl:if>
					<xsl:if test="cat_ru:INNSign">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">ИНН владельца МЧД</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="cat_ru:INNSign"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="cat_ru:MCD_ID">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Единый регистрационный номер доверенности в формате МЧД</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="cat_ru:MCD_ID"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Идентификатор пакета</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="fssp_req:ID"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Дата формирования</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="fssp_req:Date" mode="russian_date"/>
							</td>
						</tr>
					</table>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Идентификатор отправителя в СМЭВ 3</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="fssp_req:SenderID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="fssp_req:SenderDepartmentCode">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код подразделения отправителя пакета</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="fssp_req:SenderDepartmentCode"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<table>
						<tr>
							<td class="annot graphMain" style="width:50%">Идентификатор получателя пакета в СМЭВ 3</td>
							<td class="value graphMain" style="width:50%">
								<xsl:apply-templates select="fssp_req:ReceiverID"/>
							</td>
						</tr>
					</table>
					<xsl:if test="fssp_req:ReceiverDepartmentCode">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код подразделения получателя пакета</td>
								<td class="value graphMain" style="width:50%">
									<xsl:apply-templates select="fssp_req:ReceiverDepartmentCode"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="fssp_req:Document">
						<div class="title marg-top">Документ</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Идентификатор документа отправителя</td>
									<td class="graphMain bordered">Идентификатор входящего документа</td>
									<td class="graphMain bordered">Код типа документа</td>
									<td class="graphMain bordered">Регистрационная дата документа</td>
									<td class="graphMain bordered">Регистрационный номер документа</td>
									<td class="graphMain bordered">Номер дела</td>
									<td class="graphMain bordered">Описание вложений</td>
								</tr>
								<xsl:apply-templates select="fssp_req:Document"/>
							</tbody>
						</table>
					</xsl:if>
					<xsl:if test="fssp_req:DocumentStatus">
						<div class="title marg-top">Сообщение о статусе документа</div>
						<table class="bordered">
							<tbody>
								<tr class="title">
									<td class="graphMain bordered">Идентификатор сообщения о статусе</td>
									<td class="graphMain bordered">Идентификатор исходного документа отправителя</td>
									<td class="graphMain bordered">Дата и время статуса документа</td>
									<td class="graphMain bordered">Статус документа</td>
									<td class="graphMain bordered">Сообщение</td>
								</tr>
								<xsl:apply-templates select="fssp_req:DocumentStatus"/>
							</tbody>
						</table>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа fssp_req:FsspAttachmentType -->
	<xsl:template match="fssp_req:Attachment">
		<xsl:for-each select="*[local-name() != 'FileData']">
			<xsl:if test="position() != 1">, </xsl:if>
			<xsl:apply-templates select="."/>
		</xsl:for-each>
	</xsl:template>
	<!-- Шаблон для типа fssp_req:DocumentType -->
	<xsl:template match="fssp_req:Document">

		<tr>
			<td class="bordered">
				<xsl:apply-templates select="fssp_req:ID"/>
			</td>
			<td class="bordered">
				<xsl:apply-templates select="fssp_req:IncomingDocKey"/>
			</td>
			<td class="bordered">
				<xsl:apply-templates select="fssp_req:Type"/>
			</td>
			<td class="bordered">
				<xsl:apply-templates select="fssp_req:DocumentDate" mode="russian_date"/>
			</td>
			<td class="bordered">
				<xsl:apply-templates select="fssp_req:DocumentNumber"/>
			</td>
			<td class="bordered">
				<xsl:apply-templates select="fssp_req:DocumentCaseNumber"/>
			</td>
			<td class="bordered">
				<xsl:apply-templates select="fssp_req:Attachment"/>
			</td>
		</tr>
	</xsl:template>
	<!-- Шаблон для типа fssp_req:DocumentStatusType -->
	<xsl:template match="fssp_req:DocumentStatus">
		<tr>
			<td class="bordered">
				<xsl:apply-templates select="fssp_req:ID"/>
			</td>
			<td class="bordered">
				<xsl:apply-templates select="fssp_req:ReferencedDocumentId"/>
			</td>
			<td class="bordered">
				<xsl:apply-templates select="fssp_req:StatusDate" mode="russian_date"/>
			</td>
			<td class="bordered">
				<xsl:apply-templates select="fssp_req:StatusId"/>
			</td>
			<td class="bordered">
				<xsl:apply-templates select="fssp_req:MessageText"/>
			</td>
		</tr>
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
	<xsl:template match="//*[local-name()='FsspDocumentRequest']//*" priority="-1">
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
