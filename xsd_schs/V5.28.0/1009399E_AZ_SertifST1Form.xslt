<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" xmlns:clt_ru="urn:customs.ru:CommonLeafTypes:5.10.0" xmlns:sst="urn:customs.ru:Information:SertifDocuments:AZ_SertifST1Form:5.25.0">
   <xsl:output encoding="UTF-8" indent="yes" method="html" version="1.0"/>
   <xsl:template match="sst:AZ_SertifST1Form">
      <html>
         <head>
            <META CONTENT="text/html; charset=UTF-8" HTTP-EQUIV="Content-Type"/>
            <title>Сертификат о происхождении товаров формы СТ-1 из Азербайджанской республики</title>
            <style type="text/css">
				body {
					text-align: center;
						background: #cccccc;
						}
						
					div.page {
						width: 210mm;
						/*height: 297mm;*/
						margin-top: 6pt;
						margin-bottom: 6pt;
						padding:	10mm;
						padding-left:	20mm;
						background: #ffffff;
						border: solid 1pt #000000;
						}
						
					.bordered {
						border: solid 1pt #000000;
						padding-top:4pt;
						padding-bottom:4pt;
						font-family: Arial;
						font-size: 9pt;
						font-weight: bold;
						}
						
					.underlined {
						border-bottom: solid 0.8pt #000000;
						}
						
					p.NumberDate {
						font-weight: bold;
						}
						
					.graph {
						font-family: Arial;
						font-size: 8pt;
						}
					td {
						font-family:Courier;
						}
	
					.graphMain {
						font-family: Arial;
						font-size: 9pt;
						font-weight: bold;
						}
						
						.graphLittle {
						font-family: Arial;
						font-size: 7pt;
						}
				</style>
         </head>
         <body>
            <div class="page">
               <table border="1" cellpadding="3" cellspacing="0" width="100%">
                  <tbody>
                     <tr>
                        <td class="graph" style="width:80mm;" valign="top">
                           <span class="graphNo">1 </span>
                           <span class="graph">Грузоотправитель/экспортер (наименование и адрес)</span>
                           <br/>
                           <xsl:value-of select="sst:GoodsShipment/sst:Exporter/sst:OrganizationName"/>
                           <br/>
                           <xsl:value-of select="sst:GoodsShipment/sst:Exporter/sst:Address"/>
                        </td>
                        <td class="graph" style="width:100mm;" valign="top">
                           <span class="graphNo">4 </span>
                           <span class="graph">№ </span>
                           <xsl:value-of select="sst:SertifNumberInfo/sst:SertifNumber"/>
                           <h3>Сертификат о происхождении товара</h3>
                           <xsl:text>Форма </xsl:text><xsl:value-of select="sst:SertifCode"/>
                        </td>
                     </tr>
                     <tr>
                        <td class="graph" style="width:80mm;" valign="top">
                           <span class="graphNo">2 </span>
                           <span class="graph">Грузополучатель/импортер (наименование и адрес)</span>
                           <br/>
                           <xsl:value-of select="sst:GoodsShipment/sst:Importer/sst:OrganizationName"/>
                           <br/>
                           <xsl:value-of select="sst:GoodsShipment/sst:Importer/sst:Address"/>
                        </td>
                        <td>
                           <table>
                              <tbody>
                                 <tr>
                                    <td class="graph" style="width:50mm;">
                                       <xsl:text>Выдан в</xsl:text>
                                    </td>
                                    <td align="center" class="graph" style="width:50mm;border-bottom:solid 0.8pt #000000;">
                                       <xsl:value-of select="sst:IssueCountryName"/>
                                    </td>
                                 </tr>
                                 <tr>
                                    <td class="graph" style="width:50mm;">
                                       <xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
                                    </td>
                                    <td align="center" class="graphLittle" style="width:50mm;">
                                       <xsl:text>(наименование страны)</xsl:text>
                                    </td>
                                 </tr>
                                 <tr>
                                    <td class="graph" style="width:50mm;">
                                       <xsl:text>Для предоставления в</xsl:text>
                                    </td>
                                    <td align="center" class="graph" style="width:50mm;border-bottom:solid 0.8pt #000000;">
                                       <xsl:value-of select="sst:DestinCountryName"/>
                                    </td>
                                 </tr>
                                 <tr>
                                    <td class="graph" style="width:50mm;">
                                       <xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
                                    </td>
                                    <td align="center" class="graphLittle" style="width:50mm;">
                                       <xsl:text>(наименование страны)</xsl:text>
                                    </td>
                                 </tr>
                              </tbody>
                           </table>
                        </td>
                     </tr>
                     <tr>
                        <td class="graph" style="width:80mm;" valign="top">
                           <span class="graphNo">3 </span>
                           <span class="graph">Средства транспорта и маршрут следования (насколько это известно)</span>
                           <br/>
                           <xsl:for-each select="sst:GoodsShipment/sst:TransportMeansRoute">
                              <xsl:value-of select="."/>
                              <xsl:text> </xsl:text>
                           </xsl:for-each>
                        </td>
                        <td class="graph" style="width:100mm;" valign="top">
                           <span class="graphNo">5 </span>
                           <span class="graph">Для служебных отметок</span>
                           <br/>
						   <xsl:value-of select="sst:SpecialComments"/>
						   <xsl:text> </xsl:text>
                           <xsl:if test="sst:Contract">
                              <br/>Сведения о ранее выданном сертификате
							  <xsl:for-each select="sst:PreviousSertifInfo">
                                 <xsl:if test="sst:SertifNumber">№<xsl:value-of select="sst:SertifNumber"/>
                                    <xsl:text> </xsl:text>
                                 </xsl:if>
                                 <xsl:if test="sst:SertifDate">
                                    <xsl:text>от  </xsl:text>
                                    <xsl:call-template name="russian_date">
                                       <xsl:with-param name="dateIn" select="sst:SertifDate"/>
                                    </xsl:call-template>
                                 </xsl:if>
                                 <br/>
                              </xsl:for-each>
                           </xsl:if>
                        </td>
                     </tr>
                  </tbody>
               </table>
               <table border="1" cellpadding="3" cellspacing="0" width="100%">
                  <tbody>
                     <tr>
                        <td align="center" class="graph" style="width:10mm;" valign="middle">
                           <span class="graphNo">6 </span>
                           <span class="graph">№</span>
                        </td>
                        <td align="center" class="graph" style="width:30mm;" valign="middle">
                           <span class="graphNo">7 </span>
                           <span class="graph">Количество мест и вид упаковки</span>
                        </td>
                        <td align="center" class="graph" style="width:70mm;" valign="middle">
                           <span class="graphNo">8 </span>
                           <span class="graph">Описание товара</span>
                        </td>
                        <td align="center" class="graph" style="width:10mm;" valign="middle">
                           <span class="graphNo">9 </span>
                           <span class="graph">Критерий проис- хождения</span>
                        </td>
                        <td align="center" class="graph" style="width:30mm;" valign="middle">
                           <span class="graphNo">10 </span>
                           <span class="graph">Количество товара</span>
                        </td>
                        <td align="center" class="graph" style="width:30mm;" valign="middle">
                           <span class="graphNo">11 </span>
                           <span class="graph">Номер и дата счета фактуры</span>
                        </td>
                     </tr>
                     <xsl:for-each select="sst:GoodsShipment/sst:Goods">
                        <tr>
                           <td align="center" class="graph" style="width:10mm;">
                              <xsl:value-of select="sst:GoodsNumeric"/>
                              <xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
                           </td>
                           <td class="graph" style="width:30mm;">
                              <xsl:for-each select="sst:GoodsPackageInfo">
								  <xsl:if test="position()!=1"><xsl:text>, </xsl:text></xsl:if>
								  <xsl:value-of select="sst:PackCode"/>
								  <xsl:text> </xsl:text>
								  <xsl:value-of select="sst:PackQuantity"/>
                              </xsl:for-each>
                           </td>
                           <td class="graph" style="width:70mm;">
                              <xsl:for-each select="sst:GoodsDescription">
                                 <xsl:value-of select="."/>
                              </xsl:for-each>
                           </td>
                           <td align="center" class="graph" style="width:10mm;">
                              <xsl:value-of select="sst:OriginCriterionCode"/>
                              <xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
                           </td>
                           <td align="center" class="graph" style="width:30mm;">
                               <xsl:for-each select="sst:GoodsQuantity">
									<xsl:apply-templates select="cat_ru:GoodsQuantity"/>
									<xsl:text> </xsl:text>
									<xsl:apply-templates select="cat_ru:MeasureUnitQualifierName"/>
									<xsl:if test="cat_ru:MeasureUnitQualifierCode">
										<xsl:text> (код </xsl:text>
										<xsl:apply-templates select="cat_ru:MeasureUnitQualifierCode"/>
										<xsl:text>)</xsl:text>
									</xsl:if>
									<xsl:text> </xsl:text>
							   </xsl:for-each>
                           </td>
                           <td align="center" class="graph" style="width:30mm;">
                              <xsl:for-each select="sst:GoodsInvoice">
                                 <xsl:if test="sst:InvoiceNumber">
                                    <xsl:value-of select="sst:InvoiceNumber"/>
                                 </xsl:if>
                                 <xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
                                 <xsl:if test="sst:InvoiceDate">
                                    <xsl:call-template name="russian_date">
                                       <xsl:with-param name="dateIn" select="sst:InvoiceDate"/>
                                    </xsl:call-template>
                                 </xsl:if>,
							  </xsl:for-each>
                              <xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
                           </td>
                        </tr>
                     </xsl:for-each>
                  </tbody>
               </table>
               <table border="1" cellpadding="3" cellspacing="0" width="100%">
                  <tbody>
                     <tr>
                        <td class="graph" style="width:100mm;" valign="top">
                           <span class="graphNo">12 </span>
                           <span class="graph">Удостоверение</span>
                           <br/>
                           <xsl:text>Настоящим удостоверяется, что декларация заявителя соответствует действительности</xsl:text>
                           <table border="0" cellpadding="3" cellspacing="0" width="100%">
                              <tbody>
                                 <tr>
                                    <td align="center" class="graph" colspan="3" style="width:100mm;">
                                       <xsl:value-of select="sst:SertifInf/sst:OrganizationName"/>
                                       <br/>
                                       <xsl:if test="sst:SertifInf/sst:Place/cat_ru:CountryCode">
                                          <xsl:value-of select="sst:SertifInf/sst:Place"/>, 
									   </xsl:if>
                                    </td>
                                 </tr>
                                 <tr>
                                    <td class="graph" colspan="3" style="width:100mm;">
                                       <xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
                                    </td>
                                 </tr>
                                 <tr>
                                    <td class="graph" colspan="3" style="width:100mm;">
                                       <xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
                                    </td>
                                 </tr>
                                 <tr>
                                    <td class="graph" colspan="2" style="width:50mm;">
                                       <xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
                                    </td>
                                    <td class="graph" style="width:50mm;">
                                       <xsl:value-of select="sst:SertifInf/sst:FIO"/>
                                    </td>
                                 </tr>
                                 <tr>
                                    <td class="graph" colspan="3" style="width:100mm;">
                                       <xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
                                    </td>
                                 </tr>
                                 <tr>
                                    <td class="graph" colspan="3" style="width:100mm;">
                                       <xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
                                    </td>
                                 </tr>
                                 <tr>
                                    <td class="graph" style="width:25mm;">
                                       <xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
                                    </td>
                                    <td align="center" class="graph" style="width:25mm;">
                                       <xsl:call-template name="russian_date">
                                          <xsl:with-param name="dateIn" select="sst:SertifInf/sst:DateInf"/>
                                       </xsl:call-template>
                                    </td>
                                    <td class="graph" style="width:50mm;">
                                       <!--xsl:value-of select="sst:SertifInf/sst:SignPlace"/-->
                                    </td>
                                 </tr>
                                 <tr>
                                    <td class="graph" style="width:25mm;border-top: 2px dotted #000000;">
                                       <xsl:text>Подпись</xsl:text>
                                    </td>
                                    <td align="center" class="graph" style="width:25mm;border-top: 2px dotted #000000;">
                                       <xsl:text>Дата</xsl:text>
                                    </td>
                                    <td class="graph" style="width:50mm;border-top: 2px dotted #000000;">
                                       <xsl:text>Место подписи</xsl:text>
                                    </td>
                                 </tr>
                                 <xsl:if test="sst:AnnuledSertifForm">
                                    <tr>
                                       <td colspan="3">Сведения о ранее выданном сертификате: 
										  <xsl:for-each select="sst:PreviousSertifInfo">
											  <br/>
											  <xsl:if test="sst:SertifNumber">№ <xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
												 <xsl:value-of select="sst:SertifNumber"/>
												 <xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
											  </xsl:if>
											  <xsl:if test="sst:SertifDate">от<xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
												 <xsl:call-template name="russian_date">
													<xsl:with-param name="dateIn" select="sst:SertifDate"/>
												 </xsl:call-template>
											  </xsl:if>
                                          </xsl:for-each>
                                       </td>
                                       <td>
                                          <xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
                                       </td>
                                    </tr>
                                 </xsl:if>
                              </tbody>
                           </table>
                        </td>
                        <td class="graph" style="width:80mm;" valign="top">
                           <span class="graphNo">13 </span>
                           <span class="graph">Декларация заявителя</span>
                           <br/>
                           <xsl:text>Нижеподписавшийся заявляет, что вышеприведенные сведения соответствуют действительности; что все товары полностью произведены или подвергнуты достаточной переработке в</xsl:text>
                           <table border="0" cellpadding="3" cellspacing="0" width="100%">
                              <tbody>
                                 <tr>
                                    <td align="center" class="graph" colspan="3" style="width:80mm;border-bottom:solid 0.8pt #000000;">
                                       <xsl:value-of select="sst:AppDeclaration/sst:AppCountry"/>
                                       <xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
                                    </td>
                                 </tr>
                                 <tr>
                                    <td align="center" class="graphLittle" colspan="3" style="width:80mm;">
                                       <xsl:text>(наименование страны)</xsl:text>
                                    </td>
                                 </tr>
                                 <tr>
                                    <td class="graph" colspan="3" style="width:80mm;">
                                       <xsl:text>и что все они отвечают требованиям происхождения, установленным в отношении таких товаров</xsl:text>
                                    </td>
                                 </tr>
                                 <tr>
                                    <td class="graph" colspan="2" style="width:40mm;">
                                       <xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
                                    </td>
                                    <td class="graph" style="width:40mm;">
                                       <xsl:value-of select="sst:AppDeclaration/sst:FIO"/>
                                    </td>
                                 </tr>
                                 <tr>
                                    <td class="graph" colspan="3" style="width:80mm;">
                                       <xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
                                    </td>
                                 </tr>
                                 <tr>
                                    <td class="graph" style="width:20mm;">
                                       <xsl:text disable-output-escaping="yes">&amp;nbsp;</xsl:text>
                                    </td>
                                    <td align="center" class="graph" style="width:20mm;">
                                       <xsl:call-template name="russian_date">
                                          <xsl:with-param name="dateIn" select="sst:AppDeclaration/sst:DateInf"/>
                                       </xsl:call-template>
                                    </td>
                                    <td class="graph" style="width:40mm;">
                                       <!--xsl:value-of select="sst:AppDeclaration/sst:SignPlace"/-->
                                    </td>
                                 </tr>
                                 <tr>
                                    <td class="graph" style="width:20mm;border-top: 2px dotted #000000;">
                                       <xsl:text>Подпись</xsl:text>
                                    </td>
                                    <td align="center" class="graph" style="width:20mm;border-top: 2px dotted #000000;">
                                       <xsl:text>Дата</xsl:text>
                                    </td>
                                    <td class="graph" style="width:40mm;border-top: 2px dotted #000000;">
                                       <xsl:text>Место подписи</xsl:text>
                                    </td>
                                 </tr>
                              </tbody>
                           </table>
                        </td>
                     </tr>
                  </tbody>
               </table>
            </div>
         </body>
      </html>
   </xsl:template>
   <xsl:template name="russian_date">
      <xsl:param name="dateIn"/>
      <xsl:choose>
         <xsl:when test="substring($dateIn,5,1)='-' and substring($dateIn,8,1)='-'">
            <xsl:value-of select="substring($dateIn,9,2)"/>.<xsl:value-of select="substring($dateIn,6,2)"/>.<xsl:value-of select="substring($dateIn,1,4)"/>
         </xsl:when>
         <xsl:otherwise>
            <xsl:value-of select="$dateIn"/>
         </xsl:otherwise>
      </xsl:choose>
   </xsl:template>
</xsl:stylesheet>