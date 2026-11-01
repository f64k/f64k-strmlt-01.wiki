<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
	xmlns:msxsl="urn:schemas-microsoft-com:xslt" 
	xmlns:xs="http://www.w3.org/2001/XMLSchema"
	xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.24.0"
	xmlns:RUDECLcat="urn:customs.ru:RUDeclCommonAggregateTypesCust:5.24.0"
	xmlns:argb="urn:customs.ru:Information:CustomsDocuments:AppReleaseGoodsBeforeDT:5.24.0"	
	xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0"	
	xmlns:rrsk="urn:customs.ru:Information:CustomsDocuments:RevealedRisks:5.25.0"
	xmlns:ii="urn:customs.ru:Information:CustomsDocuments:InstrInspection:5.24.0"	
	xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0"
	xmlns:nGTDr="urn:customs.ru:Information:ExchangeDocuments:NotifGTDRegistration:5.24.0"
	xmlns:ESADout_CU="urn:customs.ru:Information:CustomsDocuments:ESADout_CU:5.24.0"
	xmlns:nar="urn:customs.ru:Information:CustomsDocuments:NoApplyRisk:5.24.0"
	exclude-result-prefixes="msxsl xs catESAD_cu RUDECLcat argb rrsk ii RUScat_ru nGTDr ESADout_CU"
	>
  <xsl:output method="xml" encoding="UTF-8" indent="yes"/>
  <xsl:param name="_ActionCode"/>
  <xsl:param name="_ActionName"/>
  <xsl:param name="_RiskProfiles" />
  <xsl:param name="_DocumentID"/>
  <xsl:param name="_UserInfo"/>
  <xsl:param name="_CurrentDate"/>
  <xsl:param name="_CurrentTime"/>
  <xsl:param name="_CustomsCode"/>
  <xsl:param name="_GoodsNumeric" />
  <xsl:param name="ESADout_CU"/>
  <xsl:param name="AppReleaseGoodsBeforeDT" />
  <xsl:param name="NotifGTDRegistration" />
  <xsl:template match="rrsk:RevealedRisks">
    <xsl:variable name="var1_RevealedRisks" select="."/>
    <nar:NoApplyRisk DocumentModeID="1006301E">     
      <cat_ru:DocumentID>
        <xsl:value-of select="$_DocumentID"/>
      </cat_ru:DocumentID>
      <xsl:for-each select="rrsk:RevealledRisks/rrsk:RiskAction[rrsk:ActionCode=$_ActionCode]">
        <xsl:if test="position()=1">
          <xsl:apply-templates mode="rrsk:RiskAction" select="."/>
        </xsl:if>
      </xsl:for-each>
      <nar:CustomsDocument>
        <xsl:choose>
          <xsl:when test="$AppReleaseGoodsBeforeDT">
            <nar:AppRelNum>
              <xsl:copy-of select="$NotifGTDRegistration/nGTDr:GTDID/cat_ru:CustomsCode" />
              <xsl:copy-of select="$NotifGTDRegistration/nGTDr:GTDID/cat_ru:RegistrationDate" />
              <xsl:copy-of select="$NotifGTDRegistration/nGTDr:GTDID/cat_ru:GTDNumber" />
              <xsl:if test="$NotifGTDRegistration/nGTDr:GTDID/nGTDr:AddNumber">
                <nar:AddNumber>
                  <xsl:value-of select="$NotifGTDRegistration/nGTDr:GTDID/nGTDr:AddNumber" />
                </nar:AddNumber>
              </xsl:if>
            </nar:AppRelNum>
          </xsl:when>
          <xsl:otherwise>
            <xsl:for-each select="$var1_RevealedRisks/rrsk:DocID/rrsk:DTRegNum">
              <xsl:variable name="var2_resultof_cast" select="string(cat_ru:GTDNumber)"/>
              <xsl:if test="string((not(boolean(rrsk:AddNumber)) and not(starts-with($var2_resultof_cast, 'П')))) != 'false'">
                <nar:DTRegNum>
                  <cat_ru:CustomsCode>
                    <xsl:value-of select="string(cat_ru:CustomsCode)"/>
                  </cat_ru:CustomsCode>
                  <cat_ru:RegistrationDate>
                    <xsl:value-of select="string(cat_ru:RegistrationDate)"/>
                  </cat_ru:RegistrationDate>
                  <cat_ru:GTDNumber>
                    <xsl:value-of select="$var2_resultof_cast"/>
                  </cat_ru:GTDNumber>
                </nar:DTRegNum>
              </xsl:if>
            </xsl:for-each>
            <xsl:for-each select="$var1_RevealedRisks/rrsk:DocID/rrsk:MPORegNum">
              <nar:MPORegNum>
                <xsl:for-each select="rrsk:CustomsCode">
                  <nar:CustomsCode>
                    <xsl:value-of select="string(.)"/>
                  </nar:CustomsCode>
                </xsl:for-each>
                <xsl:for-each select="rrsk:RegistrationDate">
                  <nar:RegistrationDate>
                    <xsl:value-of select="string(.)"/>
                  </nar:RegistrationDate>
                </xsl:for-each>
                <nar:Number>
                  <xsl:value-of select="string(rrsk:MPO_Number)"/>
                </nar:Number>
              </nar:MPORegNum>
            </xsl:for-each>
            <xsl:for-each select="$var1_RevealedRisks/rrsk:DocID/rrsk:DTRegNum">
              <xsl:variable name="var4_resultof_cast" select="string(cat_ru:GTDNumber)"/>
              <xsl:if test="string(starts-with($var4_resultof_cast, 'П')) != 'false'">
                <nar:ExpressNumber>
                  <cat_ru:CustomsCode>
                    <xsl:value-of select="string(cat_ru:CustomsCode)"/>
                  </cat_ru:CustomsCode>
                  <cat_ru:RegistrationDate>
                    <xsl:value-of select="string(cat_ru:RegistrationDate)"/>
                  </cat_ru:RegistrationDate>
                  <cat_ru:GTDNumber>
                    <xsl:value-of select="$var4_resultof_cast"/>
                  </cat_ru:GTDNumber>
                </nar:ExpressNumber>
              </xsl:if>
            </xsl:for-each>
          </xsl:otherwise>
        </xsl:choose>
      </nar:CustomsDocument>
      <xsl:if test="$ESADout_CU">
        <xsl:variable name="doc" select="$ESADout_CU/ESADout_CU:ESADout_CUGoodsShipment/ESADout_CU:ESADout_CUGoods[1]/ESADout_CU:ESADout_CUPresentedDocument[starts-with(catESAD_cu:PresentedDocumentModeCode, '02')][1]"/>
        <xsl:if test="$doc">
          <nar:PresentedDocumentModeCode>
            <xsl:value-of select="$doc/catESAD_cu:PresentedDocumentModeCode"/>
          </nar:PresentedDocumentModeCode>
          <xsl:if test="$doc/cat_ru:PrDocumentNumber or $doc/cat_ru:PrDocumentDate">
            <nar:TrDocument>
              <xsl:apply-templates select="$doc/cat_ru:PrDocumentName" mode="copy"/>
              <xsl:apply-templates select="$doc/cat_ru:PrDocumentNumber" mode="copy"/>
              <xsl:apply-templates select="$doc/cat_ru:PrDocumentDate" mode="copy"/>
            </nar:TrDocument>
          </xsl:if>
        </xsl:if>
        <xsl:variable name="DAT" select="$ESADout_CU/ESADout_CU:ESADout_CUGoodsShipment/ESADout_CU:ESADout_CUConsigment/ESADout_CU:ESADout_CUDepartureArrivalTransport"/>
        <xsl:if test="$DAT/cat_ru:TransportModeCode">
          <nar:TransportModeCode>
            <xsl:apply-templates select="$DAT/cat_ru:TransportModeCode"/>
          </nar:TransportModeCode>
        </xsl:if>
        <xsl:if test="$DAT/ESADout_CU:TransportMeansQuantity">
          <nar:TransportMeansQuantity>
            <xsl:apply-templates select="$DAT/ESADout_CU:TransportMeansQuantity"/>
          </nar:TransportMeansQuantity>
        </xsl:if>
        <xsl:for-each select="$DAT/ESADout_CU:TransportMeans[cat_ru:TransportIdentifier]">
          <nar:TransportIdentifier>
            <xsl:apply-templates select="cat_ru:TransportIdentifier"/>
          </nar:TransportIdentifier>
        </xsl:for-each>
      </xsl:if>
      <xsl:if test="$AppReleaseGoodsBeforeDT">
        <xsl:variable name="doc1" select="$AppReleaseGoodsBeforeDT/argb:GoodsShipmentDetails/argb:GoodsItemDetails[1]/argb:PresentedDocDetails[starts-with(RUDECLcat:DocKindCode, '02')][1]"/>
        <xsl:if test="$doc1">
          <nar:PresentedDocumentModeCode>
            <xsl:value-of select="$doc1/RUDECLcat:DocKindCode"/>
          </nar:PresentedDocumentModeCode>
          <xsl:if test="$doc1/cat_ru:PrDocumentNumber or $doc1/cat_ru:PrDocumentDate">
            <nar:TrDocument>
              <xsl:apply-templates select="$doc1/cat_ru:PrDocumentName" mode="copy"/>
              <xsl:apply-templates select="$doc1/cat_ru:PrDocumentNumber" mode="copy"/>
              <xsl:apply-templates select="$doc1/cat_ru:PrDocumentDate" mode="copy"/>
            </nar:TrDocument>
          </xsl:if>
        </xsl:if>
      </xsl:if>
	  <nar:Reason/>
      <nar:OfferPerson>
        <cat_ru:PersonSurname>
          <xsl:value-of select="$_UserInfo/SURNAME"/>
        </cat_ru:PersonSurname>
        <cat_ru:PersonName>
          <xsl:value-of select="$_UserInfo/NAME"/>
        </cat_ru:PersonName>
        <xsl:if test="$_UserInfo/MIDDLENAME and not($_UserInfo/MIDDLENAME='')">
          <cat_ru:PersonMiddleName>
            <xsl:value-of select="$_UserInfo/MIDDLENAME"/>
          </cat_ru:PersonMiddleName>
        </xsl:if>
        <xsl:if test="$_UserInfo/PERSONPOST and not($_UserInfo/PERSONPOST='')">
          <cat_ru:PersonPost>
            <xsl:value-of select="$_UserInfo/PERSONPOST"/>
          </cat_ru:PersonPost>
        </xsl:if>
        <nar:StatusDate>
          <xsl:value-of select="concat($_CurrentDate, 'T', $_CurrentTime)"/>
        </nar:StatusDate>
        <nar:Decision>1</nar:Decision>
        <nar:DecisionText>предложение внесено</nar:DecisionText>
        <nar:CustomsCode>
          <xsl:value-of select="$_CustomsCode"/>
        </nar:CustomsCode>
        <nar:CustomsType>2</nar:CustomsType>
        <xsl:if test="$_UserInfo/LNP and not($_UserInfo/LNP='')">
          <nar:LNP>
            <xsl:value-of select="$_UserInfo/LNP"/>
          </nar:LNP>
        </xsl:if>
      </nar:OfferPerson>
	  <nar:TUV>true</nar:TUV>
    </nar:NoApplyRisk>
  </xsl:template>
  <xsl:template mode="rrsk:RiskAction" match="*">
    <xsl:for-each select="../../rrsk:GTDDocumentID">
      <nar:GTDDocumentID>
        <xsl:value-of select="string(.)"/>
      </nar:GTDDocumentID>
    </xsl:for-each>
    <xsl:for-each select="../rrsk:Consigment">
      <nar:Consigment>
        <xsl:value-of select="string(.)"/>
      </nar:Consigment>
    </xsl:for-each>
    <xsl:choose>
      <xsl:when test="$_GoodsNumeric">
        <xsl:for-each select="$_GoodsNumeric/num">
          <nar:GoodsNumeric>
            <xsl:value-of select="."/>
          </nar:GoodsNumeric>
        </xsl:for-each>
      </xsl:when>
      <xsl:otherwise>
        <xsl:for-each select="../rrsk:GoodsNumeric">
          <nar:GoodsNumeric>
            <xsl:value-of select="string(number(string(.)))"/>
          </nar:GoodsNumeric>
        </xsl:for-each>
      </xsl:otherwise>
    </xsl:choose>
    <xsl:for-each select="../../rrsk:RevealledRisks[rrsk:RiskAction/rrsk:ActionCode=$_ActionCode]">
      <xsl:choose>
        <xsl:when test="$_RiskProfiles">
          <xsl:variable name="key" select="concat(rrsk:CustomsActionCode, '|', substring(rrsk:RiskProfileRegDate, 1, 10), '|', rrsk:RiskProfileNumber, '|', rrsk:RiskProfileNumberVersion, '|', rrsk:TerrActionCode, '|', rrsk:PointCode)" />
          <xsl:if test="$_RiskProfiles/RiskProfile[text()=$key]">
            <nar:RevealledRisks>
              <nar:TerrActionCode>
                <xsl:value-of select="string(rrsk:TerrActionCode)"/>
              </nar:TerrActionCode>
              <nar:CustomsActionCode>
                <xsl:value-of select="string(rrsk:CustomsActionCode)"/>
              </nar:CustomsActionCode>
              <nar:RiskProfileRegDate>
                <xsl:value-of select="string(rrsk:RiskProfileRegDate)"/>
              </nar:RiskProfileRegDate>
              <nar:RiskProfileNumber>
                <xsl:value-of select="string(rrsk:RiskProfileNumber)"/>
              </nar:RiskProfileNumber>
              <nar:RiskProfileNumberVersion>
                <xsl:value-of select="string(number(string(rrsk:RiskProfileNumberVersion)))"/>
              </nar:RiskProfileNumberVersion>
            </nar:RevealledRisks>
          </xsl:if>
        </xsl:when>
        <xsl:otherwise>
          <nar:RevealledRisks>
            <nar:TerrActionCode>
              <xsl:value-of select="string(rrsk:TerrActionCode)"/>
            </nar:TerrActionCode>
            <nar:CustomsActionCode>
              <xsl:value-of select="string(rrsk:CustomsActionCode)"/>
            </nar:CustomsActionCode>
            <nar:RiskProfileRegDate>
              <xsl:value-of select="string(rrsk:RiskProfileRegDate)"/>
            </nar:RiskProfileRegDate>
            <nar:RiskProfileNumber>
              <xsl:value-of select="string(rrsk:RiskProfileNumber)"/>
            </nar:RiskProfileNumber>
            <nar:RiskProfileNumberVersion>
              <xsl:value-of select="string(number(string(rrsk:RiskProfileNumberVersion)))"/>
            </nar:RiskProfileNumberVersion>
          </nar:RevealledRisks>
        </xsl:otherwise>
      </xsl:choose>
    </xsl:for-each>
    <nar:ActionCode>
      <xsl:value-of select="string(rrsk:ActionCode)"/>
    </nar:ActionCode>
    <nar:ActionName>
      <xsl:value-of select="$_ActionName"/>
    </nar:ActionName>
    <nar:NonActionType>0</nar:NonActionType>
  </xsl:template>
  <xsl:template match="ii:InstrInspection">
    <xsl:variable name="var1_InstrInspection" select="."/>
    <nar:NoApplyRisk DocumentModeID="1006301E">
      <cat_ru:DocumentID>
        <xsl:value-of select="$_DocumentID"/>
      </cat_ru:DocumentID>
      <xsl:for-each select="$var1_InstrInspection/ii:InspectionObject/ii:InspGoods/ii:DTGoods">
        <nar:GoodsNumeric>
          <xsl:value-of select="string(number(string(.)))"/>
        </nar:GoodsNumeric>
      </xsl:for-each>
      <xsl:for-each select="$var1_InstrInspection/ii:InspectionObject/ii:RiskProfile">
        <nar:RevealledRisks>
          <nar:TerrActionCode>
            <xsl:value-of select="string(ii:RiskProfileKind)"/>
          </nar:TerrActionCode>
          <nar:CustomsActionCode>
            <xsl:value-of select="string(ii:CustomsCode)"/>
          </nar:CustomsActionCode>
          <nar:RiskProfileRegDate>
            <xsl:value-of select="string(ii:RegistryDate)"/>
          </nar:RiskProfileRegDate>
          <nar:RiskProfileNumber>
            <xsl:value-of select="string(ii:SequenceNumber)"/>
          </nar:RiskProfileNumber>
          <nar:RiskProfileNumberVersion>
            <xsl:value-of select="string(number(string(ii:RiskProfileNumberVersion)))"/>
          </nar:RiskProfileNumberVersion>
        </nar:RevealledRisks>
      </xsl:for-each>
      <xsl:for-each select="$var1_InstrInspection">
        <xsl:variable name="var4_" select="string(number(string(ii:FormSign)))"/>
        <xsl:variable name="var5_resultof_equal" select="($var4_ = '1')"/>
        <xsl:if test="string(((string($var5_resultof_equal) != 'false') or ($var4_ = '0'))) != 'false'">
          <nar:ActionCode>
            <xsl:choose>
              <xsl:when test="string((string($var5_resultof_equal) != 'false')) != 'false'">
                <xsl:value-of select="'109'"/>
              </xsl:when>
              <xsl:otherwise>
                <xsl:if test="string(($var4_ = '0')) != 'false'">
                  <xsl:value-of select="'105'"/>
                </xsl:if>
              </xsl:otherwise>
            </xsl:choose>
          </nar:ActionCode>
        </xsl:if>
      </xsl:for-each>
      <nar:CustDocumentModeCode>09035</nar:CustDocumentModeCode>
      <nar:CustomsDocument>
        <xsl:for-each select="$var1_InstrInspection/ii:DTNumber/ii:DTRegNum[not(RUScat_ru:AddNumber='ЗВ')]">
          <nar:DTRegNum>
            <cat_ru:CustomsCode>
              <xsl:value-of select="string(cat_ru:CustomsCode)"/>
            </cat_ru:CustomsCode>
            <cat_ru:RegistrationDate>
              <xsl:value-of select="string(cat_ru:RegistrationDate)"/>
            </cat_ru:RegistrationDate>
            <cat_ru:GTDNumber>
              <xsl:value-of select="string(cat_ru:GTDNumber)"/>
            </cat_ru:GTDNumber>
          </nar:DTRegNum>
        </xsl:for-each>
        <xsl:for-each select="$var1_InstrInspection/ii:DTNumber/ii:DTRegNum[RUScat_ru:AddNumber='ЗВ']">
          <nar:AppRelNum>
            <cat_ru:CustomsCode>
              <xsl:value-of select="cat_ru:CustomsCode"/>
            </cat_ru:CustomsCode>
            <cat_ru:RegistrationDate>
              <xsl:value-of select="cat_ru:RegistrationDate"/>
            </cat_ru:RegistrationDate>
            <cat_ru:GTDNumber>
              <xsl:value-of select="cat_ru:GTDNumber"/>
            </cat_ru:GTDNumber>
            <nar:AddNumber>
              <xsl:value-of select="RUScat_ru:AddNumber"/>
            </nar:AddNumber>
          </nar:AppRelNum>
        </xsl:for-each>
        <xsl:for-each select="$var1_InstrInspection/ii:DTNumber/ii:ReestrNum">
          <xsl:variable name="var7_resultof_cast" select="string(ii:ReestrNumber)"/>
          <xsl:if test="string((string(string-length($var7_resultof_cast)) &gt; '7')) != 'false'">
            <nar:MPORegNum>
              <xsl:for-each select="ii:CustomsCode">
                <nar:CustomsCode>
                  <xsl:value-of select="string(.)"/>
                </nar:CustomsCode>
              </xsl:for-each>
              <xsl:for-each select="ii:RegistrationDate">
                <nar:RegistrationDate>
                  <xsl:value-of select="string(.)"/>
                </nar:RegistrationDate>
              </xsl:for-each>
              <nar:Number>
                <xsl:value-of select="$var7_resultof_cast"/>
              </nar:Number>
            </nar:MPORegNum>
          </xsl:if>
        </xsl:for-each>
        <xsl:for-each select="$var1_InstrInspection/ii:DTNumber/ii:ReestrNum">
          <xsl:variable name="var8_RegistrationDate" select="ii:RegistrationDate"/>
          <xsl:variable name="var9_CustomsCode" select="ii:CustomsCode"/>
          <xsl:variable name="var10_resultof_cast" select="string(ii:ReestrNumber)"/>
          <xsl:if test="string(((boolean($var9_CustomsCode) and boolean($var8_RegistrationDate)) and (string(string-length($var10_resultof_cast)) &lt;= '7'))) != 'false'">
            <nar:ExpressNumber>
              <xsl:for-each select="$var9_CustomsCode">
                <cat_ru:CustomsCode>
                  <xsl:value-of select="string(.)"/>
                </cat_ru:CustomsCode>
              </xsl:for-each>
              <xsl:for-each select="$var8_RegistrationDate">
                <cat_ru:RegistrationDate>
                  <xsl:value-of select="string(.)"/>
                </cat_ru:RegistrationDate>
              </xsl:for-each>
              <cat_ru:GTDNumber>
                <xsl:value-of select="$var10_resultof_cast"/>
              </cat_ru:GTDNumber>
            </nar:ExpressNumber>
          </xsl:if>
        </xsl:for-each>
        <xsl:for-each select="$var1_InstrInspection/ii:DTNumber/ii:OtherDoc">
          <nar:OtherDoc>
            <xsl:for-each select="cat_ru:PrDocumentName">
              <cat_ru:PrDocumentName>
                <xsl:value-of select="string(.)"/>
              </cat_ru:PrDocumentName>
            </xsl:for-each>
            <xsl:for-each select="cat_ru:PrDocumentNumber">
              <cat_ru:PrDocumentNumber>
                <xsl:value-of select="string(.)"/>
              </cat_ru:PrDocumentNumber>
            </xsl:for-each>
            <xsl:for-each select="cat_ru:PrDocumentDate">
              <cat_ru:PrDocumentDate>
                <xsl:value-of select="string(.)"/>
              </cat_ru:PrDocumentDate>
            </xsl:for-each>
          </nar:OtherDoc>
        </xsl:for-each>
      </nar:CustomsDocument>
      <xsl:for-each select="$var1_InstrInspection">
        <xsl:for-each select="ii:InspectionObject/ii:InspDocuments[starts-with(ii:PresentedDocumentModeCode, '02')]">
          <xsl:if test="position()='1'">
            <nar:PresentedDocumentModeCode>
              <xsl:value-of select="ii:PresentedDocumentModeCode"/>
            </nar:PresentedDocumentModeCode>
            <nar:TrDocument>
              <xsl:for-each select="cat_ru:PrDocumentName">
                <cat_ru:PrDocumentName>
                  <xsl:value-of select="string(.)"/>
                </cat_ru:PrDocumentName>
              </xsl:for-each>
              <xsl:for-each select="cat_ru:PrDocumentNumber">
                <cat_ru:PrDocumentNumber>
                  <xsl:value-of select="string(.)"/>
                </cat_ru:PrDocumentNumber>
              </xsl:for-each>
              <xsl:for-each select="cat_ru:PrDocumentDate">
                <cat_ru:PrDocumentDate>
                  <xsl:value-of select="string(.)"/>
                </cat_ru:PrDocumentDate>
              </xsl:for-each>
            </nar:TrDocument>
          </xsl:if>
        </xsl:for-each>
      </xsl:for-each>
      <xsl:for-each select="$var1_InstrInspection/ii:InspectionObject/ii:InspTransportMeans/ii:TransportMeans/cat_ru:TransportModeCode">
        <nar:TransportModeCode>
          <xsl:value-of select="string(.)"/>
        </nar:TransportModeCode>
      </xsl:for-each>
      <xsl:for-each select="$var1_InstrInspection/ii:InspectionObject/ii:InspTransportMeans/ii:TransportMeans/ii:TransportMean/cat_ru:TransportIdentifier">
        <nar:TransportIdentifier>
          <xsl:value-of select="string(.)"/>
        </nar:TransportIdentifier>
      </xsl:for-each>
	  <nar:Reason/>
      <nar:OfferPerson>
        <cat_ru:PersonSurname>
          <xsl:value-of select="$_UserInfo/SURNAME"/>
        </cat_ru:PersonSurname>
        <cat_ru:PersonName>
          <xsl:value-of select="$_UserInfo/NAME"/>
        </cat_ru:PersonName>
        <xsl:if test="$_UserInfo/MIDDLENAME and not($_UserInfo/MIDDLENAME='')">
          <cat_ru:PersonMiddleName>
            <xsl:value-of select="$_UserInfo/MIDDLENAME"/>
          </cat_ru:PersonMiddleName>
        </xsl:if>
        <xsl:if test="$_UserInfo/PERSONPOST and not($_UserInfo/PERSONPOST='')">
          <cat_ru:PersonPost>
            <xsl:value-of select="$_UserInfo/PERSONPOST"/>
          </cat_ru:PersonPost>
        </xsl:if>
        <nar:StatusDate>
          <xsl:value-of select="concat($_CurrentDate, 'T', $_CurrentTime)"/>
        </nar:StatusDate>
        <nar:Decision>1</nar:Decision>
        <nar:DecisionText>предложение внесено</nar:DecisionText>
        <nar:CustomsCode>
          <xsl:value-of select="$_CustomsCode"/>
        </nar:CustomsCode>
        <nar:CustomsType>1</nar:CustomsType>
        <xsl:if test="$_UserInfo/LNP and not($_UserInfo/LNP='')">
          <nar:LNP>
            <xsl:value-of select="$_UserInfo/LNP"/>
          </nar:LNP>
        </xsl:if>
      </nar:OfferPerson>
      <nar:TUV>true</nar:TUV>
    </nar:NoApplyRisk>
  </xsl:template>
  <xsl:template match="*" mode="copy">
    <xsl:element name="{name()}" namespace="{namespace-uri()}">
      <xsl:apply-templates select="@*|node()" mode="copy"/>
    </xsl:element>
  </xsl:template>
  <xsl:template match="@*|text()|comment()" mode="copy">
    <xsl:copy/>
  </xsl:template>
</xsl:stylesheet>
