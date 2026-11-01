<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="urn:schemas-microsoft-com:xslt" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" xmlns:feipoi_res="urn:customs.ru:Information:SQDocuments:FNSEGRIPOpenInfResponse:5.24.0" xmlns:CategoryCust="urn:customs.ru:Categories:3.0.0">
	<!-- Шаблон для типа FNSEGRIPOpenInfResponseType -->
	<xsl:template match="feipoi_res:FNSEGRIPOpenInfResponse">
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
                  .subtitle{
					column-span: 3;
					font-weight: bold;
					text-align: center;
                  }
                </style>
			</head>
			<body>
				<div class="page" style="width: {$w}mm;">
					<table>
						<tbody>
							<tr>
								<td align="center">
									<font size="4">
										<b>ВЫПИСКА<br/>из Единого государственного реестра индивидуальных предпринимателей</b>
									</font>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<table>
						<tbody>
							<tr align="center" valign="top">
								<td width="20%" style="border-bottom: 1px solid black;">
									<xsl:apply-templates select="feipoi_res:SvIP_DataVyp" mode="russian_date"/>
								</td>
								<td width="60%"/>
								<td width="20%" style="border-bottom: 1px solid black;">
									<!--?-->
								</td>
							</tr>
							<tr align="center" valign="top">
								<td style="font-size: 8pt">дата формирования выписки</td>
								<td/>
								<td/>
							</tr>
						</tbody>
					</table>
					<br/>
					<br/>
					<div>Настоящая выписка содержит сведения об индивидуальном предпринимателе</div>
					<table>
						<tbody>
							<tr>
								<td align="center" valign="top" style="border-bottom: 1px solid black;">
									<xsl:for-each select="feipoi_res:Sv_IP/feipoi_res:FIO_Rus/*">
										<xsl:if test="position()!=1">
											<xsl:text> </xsl:text>
										</xsl:if>
										<xsl:apply-templates select="."/>
									</xsl:for-each>
								</td>
							</tr>
							<tr>
								<td align="center" valign="top" style="font-size: 8pt;">фамилия, имя и отчество (при наличии)</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<br/>
					<table>
						<tbody>
							<tr>
								<td align="center" valign="baseline">
									<b>
										<xsl:text>ОГРНИП </xsl:text>
									</b>
									<xsl:apply-templates select="feipoi_res:SvIP_OGRNIP"/>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<br/>
					<div>включенные в Единый государственный реестр индивидуальных предпринимателей по состоянию на</div>
					<xsl:call-template name="full_date">
						<xsl:with-param name="dateIn" select="feipoi_res:SvIP_DataOGRNIP"/>
					</xsl:call-template>
					<br/>
					<br/>
					<table>
						<tbody>
							<tr align="center">
								<td class="bordered" style="width: 8%">№ п/п</td>
								<td class="bordered" style="width: 46%">Наименование показателя</td>
								<td class="bordered" style="width: 46%">Значение показателя</td>
							</tr>
							<tr align="center">
								<td class="bordered">1</td>
								<td class="bordered">2</td>
								<td class="bordered">3</td>
							</tr>
							<xsl:variable name="flattenData">
								<xsl:apply-templates select="feipoi_res:Sv_IP"/>
								<xsl:apply-templates select="feipoi_res:SvIP_FIOZAGS"/>
								<xsl:apply-templates select="feipoi_res:SvIP_SvGrazhd"/>
								<xsl:apply-templates select="feipoi_res:SvIP_SvAdrElPochta"/>
								<xsl:apply-templates select="feipoi_res:SvIP_SvRegIP"/>
								<xsl:apply-templates select="feipoi_res:SvIP_SvRegOrg"/>
								<xsl:apply-templates select="feipoi_res:SvIP_SvStatus"/>
								<xsl:apply-templates select="feipoi_res:SvIP_SvPrekrasch"/>
								<xsl:apply-templates select="feipoi_res:SvIP_SvUchetNO"/>
								<xsl:apply-templates select="feipoi_res:SvIP_SvRegPF"/>
								<xsl:apply-templates select="feipoi_res:SvIP_SvRegFSS"/>
								<xsl:apply-templates select="feipoi_res:SvIP_SvOKVED"/>
								
								<xsl:if test="feipoi_res:SvIP_SvLicenzija">
									<data colspan="3">
										<xsl:text>Сведения о лицензиях, выданных индивидуальному предпринимателю</xsl:text>
									</data>
								</xsl:if>
								<xsl:apply-templates select="feipoi_res:SvIP_SvLicenzija"/>
								
								<data colspan="3">
									<xsl:text>Сведения о записях, внесенных в ЕГРИП</xsl:text>
								</data>
								<xsl:apply-templates select="feipoi_res:SvIP_SvZapEGRIP"/>
							</xsl:variable>
							<xsl:apply-templates select="exsl:node-set($flattenData)/data"/>
						</tbody>
					</table>
				</div>
			</body>
		</html>
	</xsl:template>
	
	<xsl:template match="data">
		<tr valign="top">			
			<xsl:choose>
				<xsl:when test="@colspan = '3'">
					<td class="bordered subtitle" colspan="3">
						<xsl:if test="@decoration = 'italic'">
							<xsl:attribute name="style">
								<xsl:text>font-style: italic;</xsl:text>
							</xsl:attribute>
						</xsl:if>
						<xsl:call-template name="replace_str">
							<xsl:with-param name="input" select="."/>
						</xsl:call-template>
					</td>
				</xsl:when>
				<xsl:otherwise>
					<td class="bordered" align="center">
						<xsl:if test="*[local-name() = 'value']">
							<xsl:number level="single" count="*[value]"/>
						</xsl:if>
					</td>
					<td class="bordered" align="left">
						<xsl:call-template name="replace_str">
							<xsl:with-param name="input" select="indicator"/>
						</xsl:call-template>
					</td>
					<td class="bordered" align="left">
						<xsl:call-template name="replace_str">
							<xsl:with-param name="input" select="value"/>
						</xsl:call-template>
					</td>
				</xsl:otherwise>
			</xsl:choose>
		</tr>
	</xsl:template>
	
	<xsl:template name="replace_str">
		<xsl:param name="input"/>
		<xsl:param name="from" select="'/$/'"/>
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
	
	<xsl:template match="feipoi_res:SvIP_SvZapEGRIP">
		<data colspan="3">
			<xsl:value-of select="position()"/>
		</data>
		<data>
			<indicator>
				<xsl:text>ГРН и дата внесения записи в ЕГРИП</xsl:text>
			</indicator>
			<value>
				<xsl:for-each select="*[local-name() = 'Grnip' or local-name() = 'DataZap']">
					<xsl:if test="position()!=1"><xsl:text>/$/</xsl:text></xsl:if>
					<xsl:choose>
						<xsl:when test="contains(local-name(), 'Data')">
							<xsl:apply-templates select="." mode="russian_date"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="."/>
						</xsl:otherwise>
					</xsl:choose>
					
				</xsl:for-each>
			</value>
		</data>
		<data>
			<indicator>
				<xsl:text>Причина внесения записи в ЕГРИП</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feipoi_res:KodSPVZ"/>
				<xsl:text>/$/</xsl:text>
				<xsl:value-of select="feipoi_res:NaimVidZap"/>
			</value>
		</data>
		<data>
			<indicator>
				<xsl:text>Код и наименование регистрирующего органа</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feipoi_res:KodNO"/>
				<xsl:text>/$/</xsl:text>
				<xsl:value-of select="feipoi_res:NaimNO"/>
			</value>
		</data>
		
		<xsl:if test="feipoi_res:SvedPredDoc">
			<data colspan="3">
				<xsl:text>/$/</xsl:text>
			</data>
			<data>
				<indicator>
					<xsl:text>Сведения о документах, представленных при внесении записи в ЕГРИП</xsl:text>
				</indicator>
			</data>
		</xsl:if>
		<xsl:apply-templates select="feipoi_res:SvedPredDoc"/>
		
		<xsl:if test="feipoi_res:SvSvid">
			<data colspan="3">
				<xsl:text>/$/</xsl:text>
			</data>
			<data>
				<indicator>
					<xsl:text>Сведения о свидетельстве, подтверждающем факт внесения записи в ЕГРИП</xsl:text>
				</indicator>
			</data>
		</xsl:if>
		<xsl:apply-templates select="feipoi_res:SvSvid"/>
	</xsl:template>	
	
	<xsl:template match="feipoi_res:SvSvid">
		<data>
			<indicator>
				<xsl:text>Серия, номер и дата выдачи свидетельства</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feipoi_res:Seria"/>
				<xsl:text> </xsl:text>
				<xsl:value-of select="feipoi_res:Number"/>
				<xsl:text>/$/</xsl:text>
				<xsl:apply-templates select="feipoi_res:DataVidSvid" mode="russian_date"/>
			</value>
		</data>
	</xsl:template>
	
	<xsl:template match="feipoi_res:SvedPredDoc">
		<data>
			<indicator>
				<xsl:text>Наименование документа</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feipoi_res:NaimDoc"/>
			</value>
		</data>
		<xsl:if test="feipoi_res:NomDoc">
			<data>
				<indicator>
					<xsl:text>Номер документа</xsl:text>
				</indicator>
				<value>
					<xsl:value-of select="feipoi_res:NomDoc"/>
				</value>
			</data>
		</xsl:if>
		<xsl:if test="feipoi_res:DateDoc">
			<data>
				<indicator>
					<xsl:text>Дата документа</xsl:text>
				</indicator>
				<value>
					<xsl:apply-templates select="feipoi_res:DateDoc" mode="russian_date"/>
				</value>
			</data>
		</xsl:if>
	</xsl:template>
	
	<xsl:template match="feipoi_res:SvIP_SvLicenzija">
		<xsl:variable name="locName" select="local-name(.)"/>
		<xsl:if test="count(../*[local-name() = $locName]) &gt; 1">
			<data colspan="3">
				<xsl:value-of select="position()"/>
			</data>
		</xsl:if>
		
		<xsl:if test="feipoi_res:SerNomLic">
			<data>
				<indicator>
					<xsl:text>Номер лицензии, присвоенный в Едином реестре учета лицензий</xsl:text>
				</indicator>
				<value>
					<xsl:value-of select="feipoi_res:NomerERUL"/>
				</value>
			</data>
		</xsl:if>
		<xsl:if test="feipoi_res:SerNomLic">
			<data>
				<indicator>
					<xsl:text>Серия и номер лицензии</xsl:text>
				</indicator>
				<value>
					<xsl:value-of select="feipoi_res:SerNomLic"/>
				</value>
			</data>
		</xsl:if>
		<data>
			<indicator>
				<xsl:text>Дата лицензии</xsl:text>
			</indicator>
			<value>
				<xsl:apply-templates select="feipoi_res:DataLic" mode="russian_date"/>
			</value>
		</data>
		<data>
			<indicator>
				<xsl:text>Дата начала действия лицензии</xsl:text>
			</indicator>
			<value>
				<xsl:apply-templates select="feipoi_res:DataNachLic" mode="russian_date"/>
			</value>
		</data>
		<xsl:if test="feipoi_res:DataOkonchLic">
			<data>
				<indicator>
					<xsl:text>Дата окончания действия лицензии</xsl:text>
				</indicator>
				<value>
					<xsl:apply-templates select="feipoi_res:DataOkonchLic" mode="russian_date"/>
				</value>
			</data>
		</xsl:if>
		<data>
			<indicator>
				<xsl:text>Наименование лицензирующего органа, выдавшего или переоформившего лицензию</xsl:text>
			</indicator>
			<value>
				<xsl:apply-templates select="feipoi_res:NaimLicVidDejat"/>
			</value>
		</data>
		<xsl:if test="feipoi_res:LicOrgVydLic">
			<indicator>
				<xsl:text>Наименование лицензируемого вида деятельности, на который выдана лицензия</xsl:text>
			</indicator>
			<value>
				<xsl:apply-templates select="feipoi_res:LicOrgVydLic"/>
			</value>
		</xsl:if>
		<xsl:apply-templates select="feipoi_res:GrnipData"/>
		<xsl:apply-templates select="feipoi_res:GrnipDataIspr"/>
	</xsl:template>
	
	<xsl:template match="feipoi_res:SvIP_SvOKVED">
		<data colspan="3">
			<xsl:text>Сведения о видах экономической деятельности по Общероссийскому классификатору видов экономической деятельности</xsl:text>
		</data>
		<xsl:if test="feipoi_res:SvOKVEDOsn">
			<data colspan="3" decoration="italic">
				<xsl:text>Сведения об основном виде деятельности</xsl:text>
			</data>
		</xsl:if>
		<xsl:apply-templates select="feipoi_res:SvOKVEDOsn"/>
		<xsl:if test="feipoi_res:SvOKVEDDop">
			<data colspan="3" decoration="italic">
				<xsl:text>Сведения о дополнительных видах деятельности</xsl:text>
			</data>
		</xsl:if>
		<xsl:apply-templates select="feipoi_res:SvOKVEDDop"/>
	</xsl:template>
	
	<xsl:template match="feipoi_res:SvOKVEDOsn|feipoi_res:SvOKVEDDop">
		<xsl:variable name="locName" select="local-name(.)"/>
		<xsl:if test="count(../*[local-name() = $locName]) &gt; 1">
			<data colspan="3">
				<xsl:value-of select="position()"/>
			</data>
		</xsl:if>
		
		<data>
			<indicator>
				<xsl:text>Код и наименование вида деятельности</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feipoi_res:KodOKVED"/>/$/<xsl:apply-templates select="feipoi_res:NaimOKVED"/>
			</value>
		</data>
		<xsl:apply-templates select="feipoi_res:GrnipData"/>
		<xsl:apply-templates select="feipoi_res:GrnipDataIspr"/>
	</xsl:template>
	
	<xsl:template match="feipoi_res:SvIP_SvRegFSS">
		<data colspan="3">
			<xsl:text>Сведения о регистрации в качестве страхователя по обязательному социальному страхованию (ОСС)</xsl:text>
		</data>
		<data>
			<indicator>
				<xsl:text>Регистрационный номер в исполнительном органе Фонда социального страхования Российской Федерации / Единый регистрационный номер страхователя</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feipoi_res:RegNomFSS"/>
			</value>
		</data>
		<xsl:if test="feipoi_res:DataPrisvNom">
			<data>
				<indicator>
					<xsl:text>Дата присвоения единого регистрационного номера страхователя</xsl:text>
				</indicator>
				<value>
					<xsl:apply-templates select="feipoi_res:DataPrisvNom" mode="russian_date"/>
				</value>
			</data>
		</xsl:if>
		<data>
			<indicator>
				<xsl:text>Дата регистрации / постановки на учет индивидуального предпринимателя (главы КФХ) в качестве страхователя</xsl:text>
			</indicator>
			<value>
				<xsl:apply-templates select="feipoi_res:DataReg" mode="russian_date"/>
			</value>
		</data>
		<xsl:if test="feipoi_res:DataSnReg">
			<data>
				<indicator>
					<xsl:text>Дата снятия индивидуального предпринимателя (главы КФХ) в качестве страхователя</xsl:text>
				</indicator>
				<value>
					<xsl:apply-templates select="feipoi_res:DataSnReg" mode="russian_date"/>
				</value>
			</data>
		</xsl:if>
		<xsl:if test="feipoi_res:KodFSS">
			<data>
				<indicator>
					<xsl:text>Код органа</xsl:text>
				</indicator>
				<value>
					<xsl:value-of select="feipoi_res:KodFSS"/>
				</value>
			</data>
		</xsl:if>
		<xsl:if test="feipoi_res:NaimFSS">
			<data>
				<indicator>
					<xsl:text>Наименование</xsl:text>
				</indicator>
				<value>
					<xsl:value-of select="feipoi_res:NaimFSS"/>
				</value>
			</data>
		</xsl:if>
		<xsl:apply-templates select="feipoi_res:GrnipData"/>
		<xsl:apply-templates select="feipoi_res:GrnipDataIspr"/>
	</xsl:template>
	
	<xsl:template match="feipoi_res:SvIP_SvRegPF">
		<data colspan="3">
			<xsl:text>Сведения о регистрации в качестве страхователя по обязательному пенсионному страхованию (ОПС)</xsl:text>
		</data>
		<data>
			<indicator>
				<xsl:text>Регистрационный номер в территориальном органе Пенсионного фонда Российской Федерации / Единый регистрационный номер страхователя</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feipoi_res:RegNomPF"/>
			</value>
		</data>
		<xsl:if test="feipoi_res:DataPrisvNom">
			<data>
				<indicator>
					<xsl:text>Дата присвоения единого регистрационного номера страхователя</xsl:text>
				</indicator>
				<value>
					<xsl:apply-templates select="feipoi_res:DataPrisvNom" mode="russian_date"/>
				</value>
			</data>
		</xsl:if>
		<data>
			<indicator>
				<xsl:text>Дата регистрации / постановки на учет индивидуального предпринимателя (главы КФХ) в качестве страхователя</xsl:text>
			</indicator>
			<value>
				<xsl:apply-templates select="feipoi_res:DataReg" mode="russian_date"/>
			</value>
		</data>
		<xsl:if test="feipoi_res:KodPF">
			<data>
				<indicator>
					<xsl:text>Код органа</xsl:text>
				</indicator>
				<value>
					<xsl:value-of select="feipoi_res:KodPF"/>
				</value>
			</data>
		</xsl:if>
		<xsl:if test="feipoi_res:NaimPF">
			<data>
				<indicator>
					<xsl:text>Наименование</xsl:text>
				</indicator>
				<value>
					<xsl:value-of select="feipoi_res:NaimPF"/>
				</value>
			</data>
		</xsl:if>
		<data>
			<indicator>
				<xsl:text>Наименование регистрирующего (налогового) органа</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feipoi_res:NaimNO"/>
			</value>
		</data>
		<xsl:apply-templates select="feipoi_res:GrnipData"/>
		<xsl:apply-templates select="feipoi_res:GrnipDataIspr"/>
	</xsl:template>
	
	<xsl:template match="feipoi_res:SvIP_SvUchetNO">
		<data colspan="3">
			<xsl:text>Сведения об учете в налоговом органе</xsl:text>
		</data>
		<data>
			<indicator>
				<xsl:text>ИНН физического лица</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feipoi_res:INN"/>
			</value>
		</data>
		<data>
			<indicator>
				<xsl:text>Дата постановки на учет в налоговом органе</xsl:text>
			</indicator>
			<value>
				<xsl:apply-templates select="feipoi_res:DataPostUch" mode="russian_date"/>
			</value>
		</data>
		<data>
			<indicator>
				<xsl:text>Код органа по справочнику СОУН</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feipoi_res:KodNO"/>
			</value>
		</data>
		<data>
			<indicator>
				<xsl:text>Наименование регистрирующего (налогового) органа</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feipoi_res:NaimNO"/>
			</value>
		</data>
		<xsl:apply-templates select="feipoi_res:GrnipData"/>
		<xsl:apply-templates select="feipoi_res:GrnipDataIspr"/>
	</xsl:template>
	
	<xsl:template match="feipoi_res:SvIP_SvPrekrasch">
		<data colspan="3">
			<xsl:text>Сведения о прекращении деятельности в качестве ИП или о прекращении КФХ</xsl:text>
		</data>
		<data>
			<indicator>
				<xsl:text>Код способа прекращения по справочнику СИППД</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feipoi_res:KodStatus"/>
			</value>
		</data>
		<data>
			<indicator>
				<xsl:text>Наименование способа прекращения по справочнику СИППД</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feipoi_res:NaimStatus"/>
			</value>
		</data>
		<data>
			<indicator>
				<xsl:text>Дата прекращения</xsl:text>
			</indicator>
			<value>
				<xsl:apply-templates select="feipoi_res:DataPrekrasch" mode="russian_date"/>
			</value>
		</data>
		<xsl:apply-templates select="feipoi_res:GrnipData"/>
	</xsl:template>
	
	<xsl:template match="feipoi_res:SvIP_SvStatus">
		<data colspan="3">
			<xsl:text>Сведения о состоянии (статусе) ИП или КФХ</xsl:text>
		</data>
		<data>
			<indicator>
				<xsl:text>Код статуса по справочнику СИПСТ</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feipoi_res:KodStatus"/>
			</value>
		</data>
		<data>
			<indicator>
				<xsl:text>Наименование статуса по справочнику СИПСТ</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feipoi_res:NaimStatus"/>
			</value>
		</data>
		<xsl:apply-templates select="feipoi_res:GrnipData"/>
	</xsl:template>
	
	<xsl:template match="feipoi_res:SvIP_SvRegOrg">
		<data colspan="3">
			<xsl:text>Сведения о регистрирующем органе по месту жительства индивидуального предпринимателя</xsl:text>
		</data>
		<data>
			<indicator>
				Наименование регистрирующего (налогового) органа
			</indicator>
			<value>
				<xsl:value-of select="feipoi_res:NaimNO"/>
			</value>
		</data>
		<data>
			<indicator>
				Адрес регистрирующего органа
			</indicator>
			<value>
				<xsl:value-of select="feipoi_res:AdrRO"/>
			</value>
		</data>
		<xsl:apply-templates select="feipoi_res:GrnipData"/>
		<xsl:apply-templates select="feipoi_res:GrnipDataIspr"/>
	</xsl:template>
	
	<xsl:template match="feipoi_res:SvIP_SvRegIP">
		<data colspan="3">
			<xsl:text>Сведения о регистрации индивидуального предпринимателя</xsl:text>
		</data>
		<data>
			<indicator>
				<xsl:text>ОГРНИП</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feipoi_res:OGRNIP"/>
			</value>
		</data>
		<data>
			<indicator>
				<xsl:text>Дата регистрации</xsl:text>
			</indicator>
			<value>
				<xsl:apply-templates select="feipoi_res:DataOGRNIP" mode="russian_date"/>
			</value>
		</data>
	</xsl:template>
	
	<xsl:template match="feipoi_res:SvIP_SvAdrElPochta">
		<data colspan="3">
			<xsl:text>Сведения об адресе электронной почты индивидуального предпринимателя или крестьянского (фермерского) хозяйства</xsl:text>
		</data>
		<data>
			<indicator>
				<xsl:text>Адрес электронной почты индивидуального предпринимателя или крестьянского (фермерского) хозяйства</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feipoi_res:Email"/>
			</value>
		</data>
		<xsl:apply-templates select="feipoi_res:GrnipData"/>
		<xsl:apply-templates select="feipoi_res:GrnipDataIspr"/>
	</xsl:template>
	
	<xsl:template match="feipoi_res:SvIP_SvGrazhd">
		<data colspan="3">
			<xsl:text>Сведения о гражданстве</xsl:text>
		</data>
		<data>
			<indicator>
				Гражданство
			</indicator>
			<value>
				<xsl:choose>
					<xsl:when test="feipoi_res:VidGrazhd = 1">гражданин Российской Федерации</xsl:when>
					<xsl:when test="feipoi_res:VidGrazhd = 2">иностранный гражданин</xsl:when>
					<xsl:when test="feipoi_res:VidGrazhd = 3">лицо без гражданства</xsl:when>
				</xsl:choose>
			</value>
		</data>
		<xsl:apply-templates select="feipoi_res:GrnipData"/>
		<xsl:apply-templates select="feipoi_res:GrnipDataIspr"/>
	</xsl:template>
	
	<xsl:template match="feipoi_res:SvIP_FIOZAGS">
		<data colspan="3">
			<xsl:text>Сведения о фамилии, имени, отчестве индивидуального предпринимателя или главы КФХ по данным ЗАГС</xsl:text>
		</data>
		<data>
			<indicator>
				<xsl:text>Фамилия/$/Имя/$/Отчество</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feipoi_res:Surname"/>
				<xsl:text>/$/</xsl:text>
				<xsl:value-of select="feipoi_res:Name"/>
				<xsl:text>/$/</xsl:text>
				<xsl:value-of select="feipoi_res:MiddeName"/>
			</value>
		</data>
		<xsl:apply-templates select="feipoi_res:GrnipData"/>
		<xsl:apply-templates select="feipoi_res:GrnipDataIspr"/>
	</xsl:template>
	
	<xsl:template match="feipoi_res:Sv_IP">
		<data colspan="3">
			<xsl:text>Фамилия, имя, отчество (при наличии) индивидуального предпринимателя</xsl:text>
		</data>
		<data>
			<indicator>
				Фамилия/$/Имя/$/Отчество
			</indicator>
			<value>
				<xsl:for-each select="feipoi_res:FIO_Rus/*">
					<xsl:if test="position()!=1">
						<xsl:text>/$/</xsl:text>
					</xsl:if>
					<xsl:value-of select="."/>
				</xsl:for-each>
			</value>
		</data>
		<xsl:apply-templates select="feipoi_res:GrnipData"/>
		<xsl:apply-templates select="feipoi_res:GrnipDataIspr"/>
		<data colspan="3">
			<xsl:text>/$/</xsl:text>
		</data>
		<data>
			<indicator>
				Пол
			</indicator>
			<value>
				<xsl:choose>
					<xsl:when test="feipoi_res:SvIP_SvFL_Pol = 1">мужской</xsl:when>
					<xsl:when test="feipoi_res:SvIP_SvFL_Pol = 2">женский</xsl:when>
				</xsl:choose>
			</value>
		</data>
	</xsl:template>
	
	
	<xsl:template match="feipoi_res:GrnipDataIspr">
		<data>
			<indicator>
				<xsl:text>ГРН и дата внесения в ЕГРИП записи об исправлении технической ошибки в указанных свесведениях</xsl:text>
			</indicator>
			<value>
				<xsl:for-each select="*">
					<xsl:if test="position()!=1">
						<xsl:text>/$/</xsl:text>
					</xsl:if>
					<xsl:choose>
						<xsl:when test="contains(local-name(), 'Date')">
							<xsl:apply-templates select="." mode="russian_date"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="."/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:for-each>
			</value>
		</data>
	</xsl:template>
	<xsl:template match="feipoi_res:GrnipData">
		<data>
			<indicator>
				ГРН и дата внесения в ЕГРИП записи, содержащей указанные сведения
			</indicator>
			<value>
				<xsl:for-each select="*">
					<xsl:if test="position()!=1">
						<xsl:text>/$/</xsl:text>
					</xsl:if>
					<xsl:choose>
						<xsl:when test="contains(local-name(), 'Date')">
							<xsl:apply-templates select="." mode="russian_date"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="."/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:for-each>
			</value>
		</data>
	</xsl:template>
	
	<xsl:template name="full_date">
		<xsl:param name="dateIn"/>
		<table style="display: inline-block;table-layout:fixed;width: 15mm">
			<tbody>
				<tr align="center" valign="bottom">
					<td style="border-bottom: 1px solid black;">
						<xsl:text>"</xsl:text>
						<span style="display: inline-block; width: 8mm;">
							<xsl:value-of select="substring($dateIn, 9, 2)"/>
						</span>
						<xsl:text>"</xsl:text>
					</td>
				</tr>
				<tr>
					<td align="center" valign="top" style="font-size: 8pt;">число</td>
				</tr>
			</tbody>
		</table>
		<table style="display: inline-block;table-layout:fixed;width: 40mm">
			<tbody>
				<tr align="center" valign="bottom">
					<td style="border-bottom: 1px solid black;">
						<span style="display: inline-block; width: 35mm;">
							<xsl:variable name="month" select="substring($dateIn, 6, 2)"/>
							<xsl:choose>
								<xsl:when test="$month = '01'">января</xsl:when>
								<xsl:when test="$month = '02'">февраля</xsl:when>
								<xsl:when test="$month = '03'">марта</xsl:when>
								<xsl:when test="$month = '04'">апреля</xsl:when>
								<xsl:when test="$month = '05'">мая</xsl:when>
								<xsl:when test="$month = '06'">июня</xsl:when>
								<xsl:when test="$month = '07'">июля</xsl:when>
								<xsl:when test="$month = '08'">августа</xsl:when>
								<xsl:when test="$month = '09'">сентября</xsl:when>
								<xsl:when test="$month = '10'">октября</xsl:when>
								<xsl:when test="$month = '11'">ноября</xsl:when>
								<xsl:when test="$month = '12'">декабря</xsl:when>
							</xsl:choose>
						</span>
					</td>
				</tr>
				<tr>
					<td align="center" valign="top" style="font-size: 8pt;">месяц прописью</td>
				</tr>
			</tbody>
		</table>
		<table style="display: inline-block;table-layout:fixed;width: 20mm">
			<tbody>
				<tr align="center" valign="bottom">
					<td style="border-bottom: 1px solid black;">
						<xsl:text> 20</xsl:text>
						<span style="display: inline-block; width: 8mm;">
							<xsl:value-of select="substring($dateIn, 3, 2)"/>
						</span>
						<xsl:text> г.</xsl:text>
					</td>
				</tr>
				<tr>
					<td align="center" valign="top" style="font-size: 8pt;">год</td>
				</tr>
			</tbody>
		</table>
	</xsl:template>
	
	<xsl:template name="borderedNumber">
		<xsl:param name="strIn"/>
		
		<td style="border: 1px solid black; width: 5mm;">
			<xsl:value-of select="substring($strIn, 1, 1)"/>
		</td>
		
		<xsl:variable name="restStr" select="substring($strIn, 2)"/>
		<xsl:if test="string-length($restStr) &gt; 0">
			<xsl:call-template name="borderedNumber">
				<xsl:with-param name="strIn" select="$restStr"/>
			</xsl:call-template>
		</xsl:if>
	</xsl:template>
	<xsl:template match="feipoi_res:SvIP_OGRNIP">
		<xsl:variable name="wdt" select="string-length(.) * 5"/>
		<table style="display: inline-block;table-layout: fixed; width:{$wdt}mm;">
			<tbody>
				<tr align="center" valign="middle">
					<xsl:call-template name="borderedNumber">
						<xsl:with-param name="strIn" select="."/>
					</xsl:call-template>
				</tr>
			</tbody>
		</table>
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
	<!--xsl:template match="//*[local-name()='FNSEGRIPOpenInfResponse']//*" priority="-1">
		<xsl:variable name="xpath">
			<xsl:call-template name="get_xpath">
				<xsl:with-param name="node" select="current()"/>
			</xsl:call-template>
		</xsl:variable>
		<element xml_node="{$xpath}">
			<xsl:apply-templates/>
		</element>
	</xsl:template-->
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
