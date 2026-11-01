<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUSclt_ru="urn:customs.ru:RUSCommonLeafTypes:5.21.0" xmlns:pfm_res="urn:customs.ru:Information:SQDocuments:PermitForMovementOfLargeVehiclesResponse:5.24.0">
	<!-- Шаблон для типа PermitForMovementOfLargeVehiclesResponseType -->
	<xsl:template match="pfm_res:PermitForMovementOfLargeVehiclesResponse">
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
										<b>Сведения о результатах проверки наличия специального разрешения на движение крупногабаритных и (или) тяжеловесных транспортных средств</b>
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
					<xsl:if test="pfm_res:CheckResolutionResponse">
						<div class="title marg-top">Данные ответа на запрос проверки выданного разрешения на соответствие заданным параметрам</div>
						<div>
							<xsl:apply-templates select="pfm_res:CheckResolutionResponse">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
					<xsl:if test="pfm_res:ResolutionNotificationResponse">
						<div class="title marg-top">Данные ответа на запрос-уведомление о принятом решении</div>
						<div>
							<xsl:apply-templates select="pfm_res:ResolutionNotificationResponse">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</div>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа pfm_res:ResponseType -->
	<xsl:template match="pfm_res:CheckResolutionResponse">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор запроса</td>
					<td class="value graphMain" style="width:50%">
						<xsl:apply-templates select="pfm_res:RequestId"/>
					</td>
				</tr>
			</table>
			<xsl:if test="pfm_res:ResultCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результат выполнения запроса</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="pfm_res:ResultCode='1'">
									<xsl:text>Положительный результат проверки</xsl:text>
								</xsl:when>
								<xsl:when test="pfm_res:ResultCode='2'">
									<xsl:text>Параметры АТС, дата или место проезда не соответствуют указанным в разрешении</xsl:text>
								</xsl:when>
								<xsl:otherwise>
                  Код: <xsl:value-of select="pfm_res:ResultCode"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="pfm_res:CheckResult">
				<div class="title marg-top">Результат проверки параметров разрешения</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Код результата проверки параметров разрешения.</td>
							<td class="graphMain bordered">Описание результата проверки параметров разрешения</td>
						</tr>
						<xsl:for-each select="pfm_res:CheckResult">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
				</table>
			</xsl:if>
		</div>
	</xsl:template>
	<!-- Шаблон для типа pfm_res:CheckResultType -->
	<xsl:template match="pfm_res:CheckResult">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<!--div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;"-->
			<tr>
				<td class="graphMain bordered" style="vertical-align: top;" valign="top">
					<xsl:choose>
						<xsl:when test="pfm_res:Code='MultipleFound'">
							<xsl:text>Найдено несколько разрешений</xsl:text>
						</xsl:when>
						<xsl:when test="pfm_res:Code='ОК'">
							<xsl:text>Специальное разрешение действительно для проезда, параметры автопоезда соответствуют указанным в разрешении или Специальное разрешение действительно для проезда, параметры автопоезда соответствуют указанным в разрешении. Разрешение выдано в электронном виде</xsl:text>
						</xsl:when>
						<xsl:when test="pfm_res:Code='DifferentPeriod'">
							<xsl:text>Специальное разрешение выдано на другой период времени</xsl:text>
						</xsl:when>
						<xsl:when test="pfm_res:Code='DifferentVehicleNumber'">
							<xsl:text>Не соответствует номер государственной регистрации тягача</xsl:text>
						</xsl:when>
						<xsl:when test="pfm_res:Code='DifferentPost'">
							<xsl:text>Не соответствует код таможенного поста (наименование поста)</xsl:text>
						</xsl:when>
						<xsl:when test="pfm_res:Code='WeightExceeded'">
							<xsl:text>Полная масса автопоезда превышает указанную в разрешении</xsl:text>
						</xsl:when>
						<xsl:when test="pfm_res:Code='LengthExceeded'">
							<xsl:text>Длина автопоезда превышает указанную в разрешении</xsl:text>
						</xsl:when>
						<xsl:when test="pfm_res:Code='WidthExceeded'">
							<xsl:text>Ширина автопоезда превышает указанную в разрешении</xsl:text>
						</xsl:when>
						<xsl:when test="pfm_res:Code='HeightExceeded'">
							<xsl:text>Высота автопоезда превышает указанную в разрешении</xsl:text>
						</xsl:when>
						<xsl:when test="pfm_res:Code='DifferentAxlesCount'">
							<xsl:text>Количество осей в разрешении не совпадает с количеством осей в запросе</xsl:text>
						</xsl:when>
						<xsl:when test="pfm_res:Code='AxisLoadExceeded'">
							<xsl:text>Осевые нагрузки превышают указанные в специальном разрешении</xsl:text>
						</xsl:when>
						<xsl:when test="pfm_res:Code='DifferentAxisInvervalsCount'">
							<xsl:text>Количество межосевых интервалов в разрешении не совпадает с количеством в запросе</xsl:text>
						</xsl:when>
						<xsl:when test="pfm_res:Code='AxisInvervalExceeded'">
							<xsl:text>Межосевые расстояния превышают указанные в специальном разрешении</xsl:text>
						</xsl:when>
						<xsl:when test="pfm_res:Code='DifferentTransporter'">
							<xsl:text>Не соответствует наименование перевозчика</xsl:text>
						</xsl:when>
						<xsl:when test="pfm_res:Code='DetainRequired'">
							<xsl:text>Сигнал на задержание ТС</xsl:text>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="pfm_res:Code"/>
						</xsl:otherwise>
					</xsl:choose>
				</td>
				<td class="graphMain bordered" style="vertical-align: top;" valign="top">
					<xsl:for-each select="pfm_res:Description">
						<xsl:if test="position()!=1">
							<br/>
						</xsl:if>
						<xsl:apply-templates select="."/>
					</xsl:for-each>
				</td>
			</tr>
		<!--/div-->
	</xsl:template>
	<!-- Шаблон для типа pfm_res:ResponseType -->
	<xsl:template match="pfm_res:ResolutionNotificationResponse">
		<xsl:param name="wdth" select="0"/>
		<xsl:variable name="w" select="$wdth - 5"/>
		<div style="width:100%; min-width:{$w}mm; max-width:{$w}mm; padding-left:5mm;">
			<table>
				<tr>
					<td class="annot graphMain" style="width:50%">Идентификатор запроса</td>
					<td class="value graphMain" style="width:50%">
						<xsl:value-of select="pfm_res:RequestId"/>
					</td>
				</tr>
			</table>
			<xsl:if test="pfm_res:ResultCode">
				<table>
					<tr>
						<td class="annot graphMain" style="width:50%">Результат выполнения запроса</td>
						<td class="value graphMain" style="width:50%">
							<xsl:choose>
								<xsl:when test="pfm_res:ResultCode='1'">
									<xsl:text>Положительный результат проверки</xsl:text>
								</xsl:when>
								<xsl:when test="pfm_res:ResultCode='2'">
									<xsl:text>Параметры АТС, дата или место проезда не соответствуют указанным в разрешении</xsl:text>
								</xsl:when>
								<xsl:otherwise>
                  Код <xsl:value-of select="pfm_res:ResultCode"/>
								</xsl:otherwise>
							</xsl:choose>
						</td>
					</tr>
				</table>
			</xsl:if>
			<xsl:if test="pfm_res:CheckResult">
				<div class="title marg-top">Результат проверки параметров разрешения</div>
				<table class="bordered">
					<tbody>
						<tr class="title">
							<td class="graphMain bordered">Код результата проверки параметров разрешения</td>
							<td class="graphMain bordered">Описание результата проверки параметров разрешения</td>
						</tr>
						<xsl:for-each select="pfm_res:CheckResult">
							<xsl:apply-templates select=".">
								<xsl:with-param name="wdth" select="$w"/>
							</xsl:apply-templates>
						</xsl:for-each>
					</tbody>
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
	<xsl:template match="//*[local-name()='PermitForMovementOfLargeVehiclesRequest']//*" priority="-1">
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
