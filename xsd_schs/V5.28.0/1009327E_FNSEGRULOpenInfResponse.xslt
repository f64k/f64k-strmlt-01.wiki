<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="urn:schemas-microsoft-com:xslt" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:feuloi_res="urn:customs.ru:Information:SQDocuments:FNSEGRULOpenInfResponse:5.28.0">
	<!-- Шаблон для типа FNSEGRULOpenInfResponseType -->
	<xsl:template match="feuloi_res:FNSEGRULOpenInfResponse">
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
										<b>ВЫПИСКА<br/>из Единого государственного реестра юридических лиц</b>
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
									<xsl:apply-templates select="feuloi_res:SvJuL_DataVyp" mode="russian_date"/>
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
					<div>Настоящая выписка содержит сведения о юридическом лице</div>
					<table>
						<tbody>
							<tr>
								<td align="center" valign="top" style="border-bottom: 1px solid black;">
									<xsl:apply-templates select="feuloi_res:SvJuL_SvNaimJuL/feuloi_res:NaimJuLPoln"/>
								</td>
							</tr>
							<tr>
								<td align="center" valign="top" style="font-size: 8pt;">полное наименование юридического лица</td>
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
										<xsl:text>ОГРН </xsl:text>
									</b>
									<xsl:apply-templates select="feuloi_res:SvJuL_OGRN"/>
								</td>
							</tr>
						</tbody>
					</table>
					<br/>
					<br/>
					<div>включенные в Единый государственный реестр юридических лиц по состоянию на</div>
					<xsl:call-template name="full_date">
						<xsl:with-param name="dateIn" select="feuloi_res:SvJuL_DataOGRN"/>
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
							
								<xsl:apply-templates select="feuloi_res:SvJuL_SvNaimJuL"/>
								<xsl:apply-templates select="feuloi_res:SvJuL_SvAdresUL"/>
								<xsl:apply-templates select="feuloi_res:SvJuL_SvAdrElPochta"/>
								<xsl:apply-templates select="feuloi_res:SvJuL_SvObrJuL"/>
								<xsl:apply-templates select="feuloi_res:SvJuL_SvRegOrg"/>
								<xsl:apply-templates select="feuloi_res:SvRegSFR"/>
								<xsl:apply-templates select="feuloi_res:SvJuL_SvUstKap"/>
								<xsl:apply-templates select="feuloi_res:SvJuL_SvUprOrgs"/>
								<xsl:apply-templates select="feuloi_res:SvJuL_SvUchredit"/>
								<xsl:apply-templates select="feuloi_res:SvJuL_SvUchetNO"/>
								<xsl:apply-templates select="feuloi_res:SvJuL_SvRegPF"/>
								<xsl:apply-templates select="feuloi_res:SvJuL_SvRegFSS"/>
								<xsl:apply-templates select="feuloi_res:SvJuL_SvOKVED"/>
								<xsl:apply-templates select="feuloi_res:SvOKVEDOtch"/>
								
								<xsl:if test="feuloi_res:SvJuL_SvLicenzija">
									<data colspan="3">
										<xsl:text>Сведения о лицензиях</xsl:text>
									</data>
								</xsl:if>
								<xsl:apply-templates select="feuloi_res:SvJuL_SvLicenzija"/>
								
								<data colspan="3">
									<xsl:text>Сведения о записях, внесенных в Единый государственный реестр юридических лиц</xsl:text>
								</data>
								<xsl:apply-templates select="feuloi_res:SvJuL_SvZapEGRUL"/>
								
								<xsl:apply-templates select="feuloi_res:SvOxrOkrSr"/>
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
	
	<xsl:template match="feuloi_res:GrnDataNed">
		<data colspan="3">/$/</data>
		<data>
			<indicator>
				<xsl:text></xsl:text>
			</indicator>
		</data>
	</xsl:template>
	<xsl:template match="feuloi_res:SvStatusZap">
		<data colspan="3">/$/</data>
		<xsl:apply-templates select="feuloi_res:GrnDataNed"/>
		<xsl:apply-templates select="feuloi_res:GrnDataIspr" mode="status"/>
	</xsl:template>
	<xsl:template match="feuloi_res:SvSvid">
		<data colspan="3">/$/</data>
		<data>
			<indicator>
				<xsl:text>Серия, номер и дата выдачи свидетельства</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feuloi_res:Seria"/>
				<xsl:text> </xsl:text>
				<xsl:value-of select="feuloi_res:Number"/>
				<xsl:text>/$/</xsl:text>
				<xsl:apply-templates select="feuloi_res:DataVidSvid" mode="russian_date"/>
			</value>
		</data>
	</xsl:template>
	<xsl:template match="feuloi_res:SvedPredDoc">
		<data colspan="3">/$/</data>
		<data>
			<indicator>
				<xsl:text>Наименование документа</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feuloi_res:NaimDoc"/>
			</value>
		</data>
		<xsl:if test="feuloi_res:NomDoc">
			<data>
				<indicator>
					<xsl:text>Номер документа</xsl:text>
				</indicator>
				<value>
					<xsl:value-of select="feuloi_res:NomDoc"/>
				</value>
			</data>
		</xsl:if>
		<xsl:if test="feuloi_res:DateDoc">
			<data>
				<indicator>
					<xsl:text>Дата документа</xsl:text>
				</indicator>
				<value>
					<xsl:apply-templates select="feuloi_res:DateDoc" mode="russian_date"/>
				</value>
			</data>
		</xsl:if>
	</xsl:template>
	<xsl:template match="feuloi_res:SvJuL_SvZapEGRUL">
		<data colspan="3">
			<xsl:value-of select="position()"/>
		</data>
		<data>
			<indicator>
				<xsl:text>Причина внесения записи в ЕГРЮЛ</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feuloi_res:KodSPVZ"/>
				<xsl:text>/$/</xsl:text>
				<xsl:value-of select="feuloi_res:NaimVidZap"/>
			</value>
		</data>
		<data>
			<indicator>
				<xsl:text>ГРН и дата внесения записи в ЕГРЮЛ</xsl:text>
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
				<xsl:text>Код и наименование регистрирующего органа</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feuloi_res:KodNO"/>
				<xsl:text>/$/</xsl:text>
				<xsl:value-of select="feuloi_res:NaimNO"/>
			</value>
		</data>
		
		<xsl:if test="feuloi_res:SvedPredDoc">
			<data colspan="3">
				<xsl:text>/$/</xsl:text>
			</data>
			<data>
				<indicator>
					<xsl:text>Сведения о документах, представленных при внесении записи в ЕГРЮЛ</xsl:text>
				</indicator>
			</data>
		</xsl:if>
		<xsl:apply-templates select="feuloi_res:SvedPredDoc"/>
		
		<xsl:if test="feuloi_res:SvSvid">
			<data colspan="3">
				<xsl:text>/$/</xsl:text>
			</data>
			<data>
				<indicator>
					<xsl:text>Сведения о свидетельстве, подтверждающем факт внесения записи в ЕГРЮЛ</xsl:text>
				</indicator>
			</data>
		</xsl:if>
		<xsl:apply-templates select="feuloi_res:SvSvid"/>
		
		<!--xsl:if test="feuloi_res:SvStatusZap">
			<data colspan="3">
				<xsl:text>/$/</xsl:text>
			</data>
			<data>
				<indicator>
					<xsl:text>Сведения о статусе записи</xsl:text>
				</indicator>
			</data>
		</xsl:if>
		<xsl:apply-templates select="feuloi_res:SvStatusZap"/-->
	</xsl:template>
	
	<xsl:template match="feuloi_res:SvJuL_SvLicenzija">
		<xsl:variable name="locName" select="local-name(.)"/>
		<xsl:if test="count(../*[local-name() = $locName]) &gt; 1">
			<data colspan="3">
				<xsl:value-of select="position()"/>
			</data>
		</xsl:if>
		
		<xsl:if test="feuloi_res:NomerERUL">
			<data>
				<indicator>
					<xsl:text>Номер лицензии, присвоенный в Едином реестре учета лицензий</xsl:text>
				</indicator>
				<value>
					<xsl:value-of select="feuloi_res:NomerERUL"/>
				</value>
			</data>
		</xsl:if>
		<xsl:if test="feuloi_res:SerNomLic">
			<data>
				<indicator>
					<xsl:text>Серия и номер лицензии</xsl:text>
				</indicator>
				<value>
					<xsl:value-of select="feuloi_res:SerNomLic"/>
				</value>
			</data>
		</xsl:if>
		<data>
			<indicator>
				<xsl:text>Дата лицензии</xsl:text>
			</indicator>
			<value>
				<xsl:apply-templates select="feuloi_res:DataLic" mode="russian_date"/>
			</value>
		</data>
		<data>
			<indicator>
				<xsl:text>Дата начала действия лицензии</xsl:text>
			</indicator>
			<value>
				<xsl:apply-templates select="feuloi_res:DataNachLic" mode="russian_date"/>
			</value>
		</data>
		<xsl:if test="feuloi_res:DataOkonchLic">
			<data>
				<indicator>
					<xsl:text>Дата окончания действия лицензии</xsl:text>
				</indicator>
				<value>
					<xsl:apply-templates select="feuloi_res:DataOkonchLic" mode="russian_date"/>
				</value>
			</data>
		</xsl:if>
		<data>
			<indicator>
				<xsl:text>Наименование лицензирующего органа, выдавшего или переоформившего лицензию</xsl:text>
			</indicator>
			<value>
				<xsl:apply-templates select="feuloi_res:NaimLicVidDejat"/>
			</value>
		</data>
		<xsl:if test="feuloi_res:LicOrgVydLic">
			<indicator>
				<xsl:text>Наименование лицензируемого вида деятельности, на который выдана лицензия</xsl:text>
			</indicator>
			<value>
				<xsl:apply-templates select="feuloi_res:LicOrgVydLic"/>
			</value>
		</xsl:if>
		<xsl:apply-templates select="feuloi_res:GrnData"/>
		<xsl:apply-templates select="feuloi_res:GrnDataIspr"/>
	</xsl:template>
	
	<xsl:template match="feuloi_res:SvOKVEDOsn|feuloi_res:SvOKVEDDop|feuloi_res:SvOKVEDOtchOsn|feuloi_res:SvOKVEDOtchDop">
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
				<xsl:value-of select="feuloi_res:KodOKVED"/>/$/<xsl:apply-templates select="feuloi_res:NaimOKVED"/>
			</value>
		</data>
		<xsl:apply-templates select="feuloi_res:GrnData"/>
		<xsl:apply-templates select="feuloi_res:GrnDataIspr"/>
	</xsl:template>
	<xsl:template match="feuloi_res:SvJuL_SvOKVED">
		<data colspan="3">
			<xsl:text>Сведения о кодах по ОКВЭД заявительного типа</xsl:text>
		</data>
		<xsl:if test="feuloi_res:SvOKVEDOsn">
			<data colspan="3" decoration="italic">
				<xsl:text>Сведения об основном виде деятельности</xsl:text>
			</data>
		</xsl:if>
		<xsl:apply-templates select="feuloi_res:SvOKVEDOsn"/>
		<xsl:if test="feuloi_res:SvOKVEDDop">
			<data colspan="3" decoration="italic">
				<xsl:text>Сведения о дополнительных видах деятельности</xsl:text>
			</data>
		</xsl:if>
		<xsl:apply-templates select="feuloi_res:SvOKVEDDop"/>
	</xsl:template>
	
	<xsl:template match="feuloi_res:SvOKVEDOtch">
		<data colspan="3">
			<xsl:text>Сведения о кодах по ОКВЭД отчетного типа</xsl:text>
		</data>
		<data colspan="3" decoration="italic">
			<xsl:text>Сведения об основном виде деятельности</xsl:text>
		</data>
		<xsl:apply-templates select="feuloi_res:SvOKVEDOtchOsn"/>
		<xsl:if test="feuloi_res:SvOKVEDOtchDop">
			<data colspan="3" decoration="italic">
				<xsl:text>Сведения о дополнительных видах деятельности</xsl:text>
			</data>
		</xsl:if>
		<xsl:apply-templates select="feuloi_res:SvOKVEDOtchDop"/>
	</xsl:template>
	
	<xsl:template match="feuloi_res:SvJuL_SvRegFSS">
		<data colspan="3">/$/</data>
		<data colspan="3">
			<xsl:text>Сведения о регистрации в качестве страхователя по обязательному социальному страхованию</xsl:text>
		</data>
		<data>
			<indicator>
				<xsl:text>Регистрационный номер</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feuloi_res:RegNomFSS"/>
			</value>
		</data>
		<xsl:if test="feuloi_res:DataPrisvNom">
			<data>
				<indicator>
					<xsl:text>Дата присвоения единого регистрационного номера страхователя</xsl:text>
				</indicator>
				<value>
					<xsl:apply-templates select="feuloi_res:DataPrisvNom" mode="russian_date"/>
				</value>
			</data>
		</xsl:if>
		<data>
			<indicator>
				<xsl:text>Дата регистрации</xsl:text>
			</indicator>
			<value>
				<xsl:apply-templates select="feuloi_res:DataReg" mode="russian_date"/>
			</value>
		</data>
		<xsl:if test="feuloi_res:DataSnReg">
			<data>
				<indicator>
					<xsl:text>Дата снятия в качестве страхователя</xsl:text>
				</indicator>
				<value>
					<xsl:apply-templates select="feuloi_res:DataSnReg" mode="russian_date"/>
				</value>
			</data>
		</xsl:if>
		<!--xsl:if test="feuloi_res:KodFSS">
			<data>
				<indicator>
					<xsl:text>Код органа</xsl:text>
				</indicator>
				<value>
					<xsl:value-of select="feuloi_res:KodFSS"/>
				</value>
			</data>
		</xsl:if-->
		<xsl:if test="feuloi_res:NaimFSS">
			<data>
				<indicator>
					<xsl:text>Наименование территориального органа</xsl:text>
				</indicator>
				<value>
					<xsl:value-of select="feuloi_res:NaimFSS"/>
				</value>
			</data>
		</xsl:if>
		<xsl:apply-templates select="feuloi_res:GrnData"/>
		<xsl:apply-templates select="feuloi_res:GrnDataIspr"/>
	</xsl:template>
	
	<xsl:template match="feuloi_res:SvJuL_SvRegPF">
		<data colspan="3">/$/</data>
		<data colspan="3">
			<xsl:text>Сведения о регистрации в качестве страхователя по обязательному пенсионному страхованию</xsl:text>
		</data>
		<data>
			<indicator>
				<xsl:text>Регистрационный номер</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feuloi_res:RegNomPF"/>
			</value>
		</data>
		<xsl:if test="feuloi_res:DataPrisvNom">
			<data>
				<indicator>
					<xsl:text>Дата присвоения единого регистрационного номера страхователя</xsl:text>
				</indicator>
				<value>
					<xsl:apply-templates select="feuloi_res:DataPrisvNom" mode="russian_date"/>
				</value>
			</data>
		</xsl:if>
		<data>
			<indicator>
				<xsl:text>Дата регистрации</xsl:text>
			</indicator>
			<value>
				<xsl:apply-templates select="feuloi_res:DataReg" mode="russian_date"/>
			</value>
		</data>
		<xsl:if test="feuloi_res:KodPF">
			<data>
				<indicator>
					<xsl:text>Код органа</xsl:text>
				</indicator>
				<value>
					<xsl:value-of select="feuloi_res:KodPF"/>
				</value>
			</data>
		</xsl:if>
		<xsl:if test="feuloi_res:NaimPF">
			<data>
				<indicator>
					<xsl:text>Наименование территориального органа</xsl:text>
				</indicator>
				<value>
					<xsl:value-of select="feuloi_res:NaimPF"/>
				</value>
			</data>
		</xsl:if>
		<xsl:apply-templates select="feuloi_res:GrnData"/>
		<xsl:apply-templates select="feuloi_res:GrnDataIspr"/>
	</xsl:template>

	<xsl:template match="feuloi_res:SvJuL_SvUchetNO">
		<data colspan="3">/$/</data>
		<data colspan="3">
			<xsl:text>Сведения об учете в налоговом органе</xsl:text>
		</data>
		<data>
			<indicator>
				<xsl:text>ИНН юридического лица</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feuloi_res:INN"/>
			</value>
		</data>
		<data>
			<indicator>
				<xsl:text>КПП юридического лица</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feuloi_res:KPP"/>
			</value>
		</data>
		<data>
			<indicator>
				<xsl:text>Дата постановки на учет в налоговом органе</xsl:text>
			</indicator>
			<value>
				<xsl:apply-templates select="feuloi_res:DataPostUch" mode="russian_date"/>
			</value>
		</data>
		<data>
			<indicator>
				<xsl:text>Сведения о налоговом органе, в котором юридическое лицо состоит (для юридических лиц, прекративших деятельность - состояло) на учете</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feuloi_res:NaimNO"/>
			</value>
		</data>
		<xsl:apply-templates select="feuloi_res:GrnData"/>
		<xsl:apply-templates select="feuloi_res:GrnDataIspr"/>
	</xsl:template>
	
	<xsl:template match="feuloi_res:SvOxrOkrSr">
		<data colspan="3">
			<xsl:text>Сведения о том, что индивидуальному предпринимателю принадлежит производственный объект, указанный в пункте 1 статьи 56.1 Федерального закона от 10.01.2002 № 7-ФЗ «Об охране окружающей среды», отчуждение которого возможно при наличии заключения уполномоченного Правительством Российской Федерации федерального органа исполнительной власти о финансовой обеспеченности индивидуального предпринимателя или уведомления о сделке, предусмотренных законодательством в области охраны окружающей среды</xsl:text>
		</data>
		<xsl:apply-templates select="feuloi_res:GrnData"/>
	</xsl:template>
	
	<xsl:template match="feuloi_res:DoljaUstKap">
		<data colspan="3">/$/</data>
		<data>
			<indicator>Номинальная стоимость</indicator>
			<value>
				<xsl:value-of select="feuloi_res:NominStoim"/>
			</value>
		</data>
		<xsl:if test="feuloi_res:Prosent">
			<data>
				<indicator>Размер доли в процентах</indicator>
				<value>
					<xsl:value-of select="feuloi_res:Prosent"/>
				</value>
			</data>
		</xsl:if>
		<xsl:if test="feuloi_res:DrobDes">
			<data>
				<indicator>Размер доли в десятичных дробях</indicator>
				<value>
					<xsl:value-of select="feuloi_res:DrobDes"/>
				</value>
			</data>
		</xsl:if>
		<xsl:if test="feuloi_res:DrobProst">
			<data>
				<indicator>Размер доли в простых дробях</indicator>
				<value>
					<xsl:value-of select="feuloi_res:DrobProst/feuloi_res:Chislit"/>
					<xsl:text>/</xsl:text>
					<xsl:value-of select="feuloi_res:DrobProst/feuloi_res:Znamenat"/>
				</value>
			</data>
		</xsl:if>
		<xsl:apply-templates select="feuloi_res:GrnData"/>
		<xsl:apply-templates select="feuloi_res:GrnDataIspr"/>
	</xsl:template>
	<xsl:template match="feuloi_res:SvGrazhdFL">
		<data colspan="3">/$/</data>
		<data>
			<indicator>
				Гражданство
			</indicator>
			<value>
				<xsl:choose>
					<xsl:when test="feuloi_res:KodGrazhd = 1">гражданин Российской Федерации</xsl:when>
					<xsl:when test="feuloi_res:KodGrazhd = 2">иностранный гражданин</xsl:when>
					<xsl:when test="feuloi_res:KodGrazhd = 3">лицо без гражданства</xsl:when>
				</xsl:choose>
			</value>
		</data>
		<xsl:apply-templates select="feuloi_res:GrnData"/>
		<xsl:apply-templates select="feuloi_res:GrnDataIspr"/>
	</xsl:template>
	<xsl:template match="feuloi_res:SvPolFL">
		<data colspan="3">/$/</data>
		<data>
			<indicator>Пол</indicator>
			<value>
				<xsl:choose>
					<xsl:when test="feuloi_res:Pol = 1">мужской</xsl:when>
					<xsl:when test="feuloi_res:Pol = 2">женский</xsl:when>
				</xsl:choose>
			</value>
		</data>
		<xsl:apply-templates select="feuloi_res:GrnData"/>
		<xsl:apply-templates select="feuloi_res:GrnDataIspr"/>
	</xsl:template>
	<xsl:template match="feuloi_res:SvFl">
		<data colspan="3">/$/</data>
		<data>
			<indicator>Фамилия/$/Имя/$/Отчество</indicator>
			<value>
				<xsl:value-of select="feuloi_res:Surname"/>
				<xsl:text>/$/</xsl:text>
				<xsl:value-of select="feuloi_res:Name"/>
				<xsl:text>/$/</xsl:text>
				<xsl:value-of select="feuloi_res:MiddleName"/>
			</value>
		</data>
		<xsl:if test="feuloi_res:INNFL">
			<data>
				<indicator>ИНН</indicator>
				<value>
					<xsl:value-of select="feuloi_res:INNFL"/>
				</value>
			</data>
		</xsl:if>
		<xsl:apply-templates select="feuloi_res:GrnData"/>
		<xsl:apply-templates select="feuloi_res:GrnDataIspr"/>
	</xsl:template>
	<xsl:template match="feuloi_res:UchrFL">
		<data colspan="3">
			<xsl:value-of select="position()"/>
		</data>
		<xsl:apply-templates select="feuloi_res:GrnDataPerv"/>
		<xsl:apply-templates select="feuloi_res:SvFl"/>
		<xsl:apply-templates select="feuloi_res:SvPolFL"/>
		<xsl:apply-templates select="feuloi_res:SvGrazhdFL"/>
		<xsl:apply-templates select="feuloi_res:DoljaUstKap"/>
	</xsl:template>
	<xsl:template match="feuloi_res:SvJuL_SvUchredit">
		<data colspan="3">/$/</data>
		<data colspan="3">Сведения об участниках / учредителях юридического лица</data>
		<xsl:apply-templates select="feuloi_res:UchrFL"/>
	</xsl:template>
	
	<xsl:template match="feuloi_res:SvRegSFR">
		<data colspan="3">/$/</data>
		<data colspan="3">Сведения о регистрации в качестве страхователя в территориальном органе Социального Фонда России</data>
		<data>
			<indicator>
				<xsl:text>Регистрационный номер страхователя</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feuloi_res:RegNumSFR"/>
			</value>
		</data>
		<data>
			<indicator>
				<xsl:text>Дата постановки на учет в качестве страхователя</xsl:text>
			</indicator>
			<value>
				<xsl:call-template name="russian_date">
					<xsl:with-param name="dateIn" select="feuloi_res:DataReg"/>
				</xsl:call-template>
			</value>
		</data>
		<data>
			<indicator>
				<xsl:text>Код органа СФР</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feuloi_res:KodSFR"/>
			</value>
		</data>
		<data>
			<indicator>
				<xsl:text>Наименование органа СФР</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feuloi_res:NaimSFR"/>
			</value>
		</data>
		<xsl:apply-templates select="feuloi_res:GrnData"/>
		<xsl:apply-templates select="feuloi_res:GrnDataIspr"/>
	</xsl:template>
	
	<xsl:template match="feuloi_res:SvJuL_SvUstKap">
		<data colspan="3">/$/</data>
		<data colspan="3">Сведения об уставном капитале / скалдочном капитале / уставном фонде / паевом фонде</data>
		<data>
			<indicator>
				<xsl:text>Вид</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feuloi_res:NaimVidKap"/>
			</value>
		</data>
		<data>
			<indicator>
				<xsl:text>Размер (в рублях)</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feuloi_res:SumKap"/>
			</value>
		</data>
		<xsl:apply-templates select="feuloi_res:GrnData"/>
		<xsl:apply-templates select="feuloi_res:GrnDataIspr"/>
	</xsl:template>
	
	<xsl:template match="feuloi_res:SvJuL_SvUprOrgs">
		<data colspan="3">/$/</data>
		<data colspan="3">Сведения о лице, имеющем право без доверенности действовать от имени юридического лица</data>
		<xsl:apply-templates select="feuloi_res:GrnDataPerv"/>
	</xsl:template>
	
	
	<xsl:template match="feuloi_res:SvJuL_SvRegOrg">
		<data colspan="3">/$/</data>
		<data colspan="3">Сведения о регистрирующем органе по месту нахождения юридического лица</data>
		<data>
			<indicator>
				<xsl:text>Наименование регистрирующего органа</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feuloi_res:NaimNO"/>
			</value>
		</data>
		<xsl:if test="feuloi_res:AdrRO">
			<data>
				<indicator>
					<xsl:text>Адрес регистрирующего органа</xsl:text>
				</indicator>
				<value>
					<xsl:value-of select="feuloi_res:AdrRO"/>
				</value>
			</data>
		</xsl:if>
		<xsl:apply-templates select="feuloi_res:GrnData"/>
		<xsl:apply-templates select="feuloi_res:GrnDataIspr"/>
	</xsl:template>
	
	<xsl:template match="feuloi_res:SvJuL_SvObrJuL">
		<data colspan="3">/$/</data>
		<data colspan="3">Сведения о регистрации</data>
		<data>
			<indicator>
				<xsl:text>Способ образования</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feuloi_res:KodSpObrJuL"/>
				<xsl:text> </xsl:text>
				<xsl:value-of select="feuloi_res:NaimSpObrJuL"/>
			</value>
		</data>
		<data>
			<indicator>
				<xsl:text>ОГРН</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feuloi_res:OGRN"/>
			</value>
		</data>
		<data>
			<indicator>
				<xsl:text>Дата регистрации</xsl:text>
			</indicator>
			<value>
				<xsl:apply-templates select="feuloi_res:DataOgrn" mode="russian_date"/>
			</value>
		</data>
		<xsl:apply-templates select="feuloi_res:GrnData"/>
		<xsl:apply-templates select="feuloi_res:GrnDataIspr"/>
	</xsl:template>
	
	<xsl:template match="feuloi_res:SvJuL_SvAdrElPochta">
		<data colspan="3">
			<xsl:text>Сведения об адресе электронной почты юридического лица</xsl:text>
		</data>
		<data>
			<indicator>
				<xsl:text>Адрес электронной почты индивидуального предпринимателя или крестьянского (фермерского) хозяйства</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feuloi_res:E-mail"/>
			</value>
		</data>
		<xsl:apply-templates select="feuloi_res:GrnData"/>
		<xsl:apply-templates select="feuloi_res:GrnDataIspr"/>
	</xsl:template>
	
	<xsl:template match="feuloi_res:AdresRF">
		<data>
			<indicator>
				<xsl:text>Адрес юридического лица</xsl:text>
			</indicator>
			<value>
				<xsl:variable name="addressOrder">
					<xsl:copy-of select="feuloi_res:Indeks"/>
					<xsl:copy-of select="feuloi_res:Region"/>
					<xsl:copy-of select="feuloi_res:Gorod"/>
					<xsl:copy-of select="feuloi_res:Ulica"/>
					<xsl:copy-of select="feuloi_res:Dom"/>
					<xsl:copy-of select="feuloi_res:Kvart"/>
				</xsl:variable>
				<xsl:for-each select="exsl:node-set($addressOrder)/*">
					<xsl:if test="position() !=1"><xsl:text>/$/</xsl:text></xsl:if>
					<xsl:choose>
						<xsl:when test="*[local-name() = 'Naim']">
							<xsl:value-of select="*[local-name() = 'Naim']"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="."/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:for-each>
			</value>
		</data>
		<xsl:apply-templates select="feuloi_res:GrnData"/>
		<xsl:apply-templates select="feuloi_res:GrnDataIspr"/>
	</xsl:template>
	<xsl:template match="feuloi_res:SvJuL_SvAdresUL">
		<data colspan="3">/$/</data>
		<data colspan="3">Место нахождения и адрес юридического лица</data>
		<data colspan="3">/$/</data>
		<xsl:apply-templates select="feuloi_res:AdresRF"/>
	</xsl:template>
	
	<xsl:template match="feuloi_res:SvNaimJuLSokr">
		<data colspan="3">
			<xsl:text>/$/</xsl:text>
		</data>
		<data>
			<indicator>
				<xsl:text>Сокращенное наименование на русском языке</xsl:text>
			</indicator>
			<value>
				<xsl:value-of select="feuloi_res:NaimSokr"/>
			</value>
		</data>
		<xsl:apply-templates select="feuloi_res:GrnData"/>
		<xsl:apply-templates select="feuloi_res:GrnDataIspr"/>
	</xsl:template>
	<xsl:template match="feuloi_res:SvJuL_SvNaimJuL">
		<data colspan="3">
			<xsl:text>Наименование</xsl:text>
		</data>
		<data>
			<indicator>Полное наименование на русском языке</indicator>
			<value>
				<xsl:apply-templates select="feuloi_res:NaimJuLPoln"/>
			</value>
		</data>
		<xsl:apply-templates select="feuloi_res:GrnData"/>
		<xsl:apply-templates select="feuloi_res:GrnDataIspr"/>
		<xsl:apply-templates select="feuloi_res:SvNaimJuLSokr"/>
	</xsl:template>
	
	<xsl:template match="feuloi_res:GrnDataPerv">
		<data>
			<indicator>
				ГРН и дата внесения в ЕГРЮЛ сведений о данном лице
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
	<xsl:template match="feuloi_res:GrnData">
		<data>
			<indicator>
				ГРН и дата внесения в ЕГРЮЛ записи, содержащей указанные сведения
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
	<xsl:template match="feuloi_res:GrnDataIspr">
		<data>
			<indicator>
				<xsl:text>ГРН и дата внесения в ЕГРЮЛ записи об исправлении технической ошибки в указанных свесведениях</xsl:text>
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
	<xsl:template match="feuloi_res:SvJuL_OGRN">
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
	
	<!--xsl:template match="//*[local-name()='FNSEGRULOpenInfResponse']//*" priority="-1">
    <xsl:variable name="xpath">
      <xsl:call-template name="get_xpath">
        <xsl:with-param name="node" select="current()" />
      </xsl:call-template>
    </xsl:variable>
    <element xml_node="{$xpath}">
      <xsl:apply-templates />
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
