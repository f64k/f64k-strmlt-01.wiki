<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0" xmlns:ifepifreq="urn:customs.ru:Information:SQDocuments:InfFromElectronicPassportInFullRequest:5.24.0">
	<!-- Шаблон для типа InfFromElectronicPassportInFullRequestType -->
	<xsl:template match="ifepifreq:InfFromElectronicPassportInFullRequest">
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
										<b>Запрос сведений из электронного паспорта транспортного средства (шасси транспортного средства) и электронного паспорта самоходной машины</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<!--<table>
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
					</xsl:if>-->
					<xsl:if test="ifepifreq:VehicleEPassportKindCode">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Код вида электронного паспорта транспортного средства</td>
								<td class="value graphMain" style="width:50%">
									<xsl:choose>
										<xsl:when test="ifepifreq:VehicleEPassportKindCode='1'">1 - транспортное средство</xsl:when>
										<xsl:when test="ifepifreq:VehicleEPassportKindCode='2'">2 - шасси ТС</xsl:when>
										<xsl:when test="ifepifreq:VehicleEPassportKindCode='3'">3 - самоходная машина</xsl:when>
										<xsl:otherwise><xsl:value-of select="ifepifreq:VehicleEPassportKindCode"/></xsl:otherwise>
									</xsl:choose>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ifepifreq:VehicleEPassportId">
						<table>
							<tr>
								<td class="annot graphMain" style="width:50%">Номер электронного паспорта транспортного средства</td>
								<td class="value graphMain" style="width:50%">
									<xsl:value-of select="ifepifreq:VehicleEPassportId"/>
								</td>
							</tr>
						</table>
					</xsl:if>
					<xsl:if test="ifepifreq:VehicleIdInfoDetails">
						<div class="title marg-top">Сведения об идентификационных номерах</div>
						<xsl:apply-templates select="ifepifreq:VehicleIdInfoDetails"/>
					</xsl:if>
				</div>
			</body>
		</html>
	</xsl:template>
	<!-- Шаблон для типа ifepifreq:VehicleIdInfoDetailsType -->
	<xsl:template match="ifepifreq:VehicleIdInfoDetails">
		<table>
			<tbody>
				<xsl:if test="ifepifreq:VehicleIdDetails">
					<xsl:for-each select="ifepifreq:VehicleIdDetails">
						<xsl:apply-templates select="." mode="Number">
							<xsl:with-param name="name" select="'Идентификационный номер транспортного средства'"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</xsl:if>
				<xsl:if test="ifepifreq:VehicleEngineIdDetails[ifepifreq:NotVehicleIdentityNumberIndicator='f' or ifepifreq:NotVehicleIdentityNumberIndicator='false' or ifepifreq:NotVehicleIdentityNumberIndicator='0']">
					<tr>
						<td class="annot graphMain" width="50%">Номер двигателя</td>
						<td width="50%" class="value graphMain">
							<xsl:for-each select="ifepifreq:VehicleEngineIdDetails[ifepifreq:NotVehicleIdentityNumberIndicator='f' or ifepifreq:NotVehicleIdentityNumberIndicator='false' or ifepifreq:NotVehicleIdentityNumberIndicator='0']">
								<xsl:value-of select="ifepifreq:VehicleIdentityNumberId"/>
								<xsl:if test="position()!=last()">
									<xsl:text> / </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="ifepifreq:VehicleFrameIdDetails">
					<xsl:for-each select="ifepifreq:VehicleFrameIdDetails">
						<xsl:apply-templates select="." mode="Number">
							<xsl:with-param name="name" select="'Номер шасси (рамы) транспортного средства'"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</xsl:if>
				<xsl:if test="ifepifreq:VehicleBodyIdDetails">
					<xsl:for-each select="ifepifreq:VehicleBodyIdDetails">
						<xsl:apply-templates select="." mode="Number">
							<xsl:with-param name="name" select="'Номер кузова (кабины, прицепа)'"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</xsl:if>
				<xsl:if test="ifepifreq:MachineBodyIdDetails">
					<xsl:for-each select="ifepifreq:MachineBodyIdDetails">
						<xsl:apply-templates select="." mode="Number">
							<xsl:with-param name="name" select="'Номер кузова (кабины, в том числе кабины оператора, прицепа, рамы) самоходной машины и других видов техники'"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</xsl:if>
				<xsl:if test="ifepifreq:GearboxIdDetails">
					<xsl:for-each select="ifepifreq:GearboxIdDetails">
						<xsl:apply-templates select="." mode="Number">
							<xsl:with-param name="name" select="'Идентификационный номер коробки передач'"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</xsl:if>
				<xsl:if test="ifepifreq:MainPoweredAxleIdDetails[ifepifreq:NotVehicleIdentityNumberIndicator='f' or ifepifreq:NotVehicleIdentityNumberIndicator='false' or ifepifreq:NotVehicleIdentityNumberIndicator='0']">
					<tr>
						<td class="annot graphMain" width="50%">Идентификационный номер основного ведущего моста</td>
						<td width="50%" class="value graphMain">
							<xsl:for-each select="ifepifreq:MainPoweredAxleIdDetails[ifepifreq:NotVehicleIdentityNumberIndicator='f' or ifepifreq:NotVehicleIdentityNumberIndicator='false' or ifepifreq:NotVehicleIdentityNumberIndicator='0']">
								<xsl:value-of select="ifepifreq:VehicleIdentityNumberId"/>
								<xsl:if test="position()!=last()">
									<xsl:text> / </xsl:text>
								</xsl:if>
							</xsl:for-each>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="ifepifreq:VehicleEmergencyCallDeviceIdDetails">
					<xsl:for-each select="ifepifreq:VehicleEmergencyCallDeviceIdDetails">
						<xsl:apply-templates select="." mode="Number">
							<xsl:with-param name="name" select="'Идентификационный номер устройства вызова экстренных оперативных служб'"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</xsl:if>
				<xsl:if test="ifepifreq:VehicleSatelliteNavigationIdDetails">
					<xsl:for-each select="ifepifreq:VehicleSatelliteNavigationIdDetails">
						<xsl:apply-templates select="." mode="Number">
							<xsl:with-param name="name" select="'Идентификационный номер аппаратуры спутниковой навигации ГЛОНАСС или ГЛОНАСС совместно с иными глобальными навигационными спутниковыми системами'"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</xsl:if>
				<xsl:if test="ifepifreq:VehicleTachographIdDetails">
					<xsl:for-each select="ifepifreq:VehicleTachographIdDetails">
						<xsl:apply-templates select="." mode="Number">
							<xsl:with-param name="name" select="'Идентификационный номер технического средства контроля за соблюдением водителем транспортного средства режимов движения, труда и отдыха'"/>
						</xsl:apply-templates>
					</xsl:for-each>
				</xsl:if>
			</tbody>
		</table>
	</xsl:template>
	<xsl:template mode="Number" match="*">
		<xsl:param name="name" select="''"/>
		<xsl:if test="ifepifreq:VehicleIdentityNumberId">
			<tr>
				<td class="annot graphMain" width="50%"><xsl:value-of select="$name"/></td>
				<td width="50%" class="value graphMain">
					<xsl:value-of select="ifepifreq:VehicleIdentityNumberId"/>
				</td>
			</tr>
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
