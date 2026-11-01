<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
	xmlns:xs="http://www.w3.org/2001/XMLSchema" 
	xmlns:ns0="urn:EEC:M:CA:ComplexDataObjects:v1.8.1" 
	xmlns:ns1="urn:EEC:M:CA:SimpleDataObjects:v1.8.1" 
	xmlns:ns2="urn:EEC:M:ComplexDataObjects:v0.4.14" 
	xmlns:ns3="urn:EEC:M:SimpleDataObjects:v0.4.14" 
	xmlns:ns4="urn:EEC:R:038:CustomsValueDeclaration:v1.5.0" 
	exclude-result-prefixes="xs ns0 ns1 ns2 ns3 ns4">
	<xsl:output method="xml" encoding="UTF-8" indent="yes"/>
	<xsl:template match="/">
		<xsl:variable name="var1_CustomsValueDeclaration" select="ns4:CustomsValueDeclaration"/>
		<DTSout_CU:DTSout_CU xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" 
			xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" 
			xmlns:cat_EDTS_cu="urn:customs.ru:CUESADDTSCommonAggregateTypes:5.24.0" 
			xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.24.0" 
			xmlns:RUDECLcat="urn:customs.ru:RUDeclCommonAggregateTypesCust:5.24.0" 
			xmlns:DTSout_CU="urn:customs.ru:Information:CustomsDocuments:DTSout_CU:5.24.0">
			<xsl:attribute name="DocumentModeID">1006112E</xsl:attribute>
			<xsl:for-each select="$var1_CustomsValueDeclaration">
				<cat_ru:DocumentID>
					<xsl:value-of select="string(ns3:EDocId)"/>
				</cat_ru:DocumentID>
			</xsl:for-each>
			<xsl:for-each select="$var1_CustomsValueDeclaration/ns3:EDocRefId">
				<cat_ru:RefDocumentID>
					<xsl:value-of select="string(.)"/>
				</cat_ru:RefDocumentID>
			</xsl:for-each>
			<DTSout_CU:EECEDocHeaderAddInfo>
				<xsl:for-each select="$var1_CustomsValueDeclaration">
					<RUScat_ru:EDocCode>
						<xsl:value-of select="string(ns3:EDocCode)"/>
					</RUScat_ru:EDocCode>
				</xsl:for-each>
				<xsl:for-each select="$var1_CustomsValueDeclaration">
					<RUScat_ru:EDocDateTime>
						<xsl:value-of select="string(ns3:EDocDateTime)"/>
					</RUScat_ru:EDocDateTime>
				</xsl:for-each>
			</DTSout_CU:EECEDocHeaderAddInfo>
			<xsl:for-each select="$var1_CustomsValueDeclaration/ns1:AddPageQuantity">
				<DTSout_CU:AdditionalSheetNumber>
					<xsl:value-of select="substring(string(.), '1', '3')"/>
				</DTSout_CU:AdditionalSheetNumber>
			</xsl:for-each>
			<xsl:for-each select="$var1_CustomsValueDeclaration/ns1:ReferenceDocumentId">
				<DTSout_CU:GTDDocumentID>
					<xsl:value-of select="substring(string(.), '1', '36')"/>
				</DTSout_CU:GTDDocumentID>
			</xsl:for-each>
			<xsl:for-each select="$var1_CustomsValueDeclaration">
				<DTSout_CU:ElectronicDocumentSign>
					<xsl:value-of select="string(ns1:EDocIndicatorCode)"/>
				</DTSout_CU:ElectronicDocumentSign>
			</xsl:for-each>
			<xsl:for-each select="$var1_CustomsValueDeclaration">
				<DTSout_CU:FormDTS>
					<xsl:value-of select="string(number(string(ns1:CVDFormCode)))"/>
				</DTSout_CU:FormDTS>
			</xsl:for-each>
			<xsl:for-each select="$var1_CustomsValueDeclaration">
				<DTSout_CU:CustomsCostMethodCode>
					<xsl:value-of select="string(ns1:ValuationMethodCode)"/>
				</DTSout_CU:CustomsCostMethodCode>
			</xsl:for-each>
			<xsl:for-each select="$var1_CustomsValueDeclaration/ns1:BaseValuationMethodCode">
				<DTSout_CU:BaseMethodCode>
					<xsl:value-of select="string(.)"/>
				</DTSout_CU:BaseMethodCode>
			</xsl:for-each>
			<xsl:for-each select="$var1_CustomsValueDeclaration">
				<xsl:variable name="var6_SellerDetails" select="ns0:SellerDetails"/>
				<xsl:variable name="var7_UnifiedCountryCode" select="$var6_SellerDetails/ns3:UnifiedCountryCode"/>
				<DTSout_CU:DTSoutSeller>
					<xsl:for-each select="$var6_SellerDetails/ns3:SubjectName">
						<cat_ru:OrganizationName>
							<xsl:value-of select="substring(string(.), '1', '150')"/>
						</cat_ru:OrganizationName>
					</xsl:for-each>
					<xsl:for-each select="$var6_SellerDetails/ns3:SubjectBriefName">
						<cat_ru:ShortName>
							<xsl:value-of select="string(.)"/>
						</cat_ru:ShortName>
					</xsl:for-each>
					<xsl:variable name="var8_result">
						<xsl:for-each select="$var7_UnifiedCountryCode">
							<xsl:choose>
								<xsl:when test="string((string(.) = 'RU')) != 'false'">
									<xsl:choose>
										<xsl:when test="string(boolean($var6_SellerDetails/ns3:BusinessEntityId)) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:when>
								<xsl:when test="string(false()) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:variable name="var9_result">
						<xsl:for-each select="$var7_UnifiedCountryCode">
							<xsl:choose>
								<xsl:when test="string((string(.) = 'RU')) != 'false'">
									<xsl:choose>
										<xsl:when test="string(boolean($var6_SellerDetails/ns3:TaxpayerId)) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:when>
								<xsl:when test="string(false()) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:variable name="var10_result">
						<xsl:for-each select="$var7_UnifiedCountryCode">
							<xsl:choose>
								<xsl:when test="string((string(.) = 'RU')) != 'false'">
									<xsl:choose>
										<xsl:when test="string(boolean($var6_SellerDetails/ns3:TaxRegistrationReasonCode)) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:when>
								<xsl:when test="string(false()) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:if test="string(((boolean(string($var8_result)) or boolean(string($var9_result))) or boolean(string($var10_result)))) != 'false'">
						<cat_ru:RFOrganizationFeatures>
							<xsl:for-each select="$var7_UnifiedCountryCode">
								<xsl:variable name="var11_resultof_equal" select="(string(.) = 'RU')"/>
								<xsl:if test="string(((string($var11_resultof_equal) != 'false') and boolean($var6_SellerDetails/ns3:BusinessEntityId))) != 'false'">
									<xsl:variable name="var12_result">
										<xsl:if test="string((string($var11_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var6_SellerDetails/ns3:BusinessEntityId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:OGRN>
										<xsl:value-of select="substring($var12_result, '1', '15')"/>
									</cat_ru:OGRN>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var7_UnifiedCountryCode">
								<xsl:variable name="var13_resultof_equal" select="(string(.) = 'RU')"/>
								<xsl:if test="string(((string($var13_resultof_equal) != 'false') and boolean($var6_SellerDetails/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var14_result">
										<xsl:if test="string((string($var13_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var6_SellerDetails/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:INN>
										<xsl:value-of select="substring($var14_result, '1', '12')"/>
									</cat_ru:INN>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var7_UnifiedCountryCode">
								<xsl:variable name="var15_resultof_equal" select="(string(.) = 'RU')"/>
								<xsl:if test="string(((string($var15_resultof_equal) != 'false') and boolean($var6_SellerDetails/ns3:TaxRegistrationReasonCode))) != 'false'">
									<xsl:variable name="var16_result">
										<xsl:if test="string((string($var15_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var6_SellerDetails/ns3:TaxRegistrationReasonCode">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:KPP>
										<xsl:value-of select="substring($var16_result, '1', '9')"/>
									</cat_ru:KPP>
								</xsl:if>
							</xsl:for-each>
						</cat_ru:RFOrganizationFeatures>
					</xsl:if>
					<xsl:for-each select="$var7_UnifiedCountryCode">
						<xsl:variable name="var17_resultof_equal" select="(string(.) = 'KZ')"/>
						<xsl:if test="string(((string($var17_resultof_equal) != 'false') and boolean($var6_SellerDetails/ns3:TaxpayerId))) != 'false'">
							<xsl:variable name="var18_result">
								<xsl:if test="string((string($var17_resultof_equal) != 'false')) != 'false'">
									<xsl:for-each select="$var6_SellerDetails/ns3:TaxpayerId">
										<xsl:value-of select="string(.)"/>
									</xsl:for-each>
								</xsl:if>
							</xsl:variable>
							<cat_ru:RKOrganizationFeatures>
								<cat_ru:BIN>
									<xsl:value-of select="substring($var18_result, '1', '12')"/>
								</cat_ru:BIN>
							</cat_ru:RKOrganizationFeatures>
						</xsl:if>
					</xsl:for-each>
					<xsl:for-each select="$var7_UnifiedCountryCode">
						<xsl:variable name="var19_resultof_equal" select="(string(.) = 'BY')"/>
						<xsl:if test="string(((string($var19_resultof_equal) != 'false') and boolean($var6_SellerDetails/ns3:TaxpayerId))) != 'false'">
							<xsl:variable name="var20_result">
								<xsl:if test="string((string($var19_resultof_equal) != 'false')) != 'false'">
									<xsl:for-each select="$var6_SellerDetails/ns3:TaxpayerId">
										<xsl:value-of select="string(.)"/>
									</xsl:for-each>
								</xsl:if>
							</xsl:variable>
							<cat_ru:RBOrganizationFeatures>
								<cat_ru:UNP>
									<xsl:value-of select="substring($var20_result, '1', '9')"/>
								</cat_ru:UNP>
							</cat_ru:RBOrganizationFeatures>
						</xsl:if>
					</xsl:for-each>
					<xsl:for-each select="$var7_UnifiedCountryCode">
						<xsl:variable name="var21_resultof_equal" select="(string(.) = 'AM')"/>
						<xsl:if test="string(((string($var21_resultof_equal) != 'false') and boolean($var6_SellerDetails/ns3:TaxpayerId))) != 'false'">
							<xsl:variable name="var22_result">
								<xsl:if test="string((string($var21_resultof_equal) != 'false')) != 'false'">
									<xsl:for-each select="$var6_SellerDetails/ns3:TaxpayerId">
										<xsl:value-of select="string(.)"/>
									</xsl:for-each>
								</xsl:if>
							</xsl:variable>
							<cat_ru:RAOrganizationFeatures>
								<cat_ru:UNN>
									<xsl:value-of select="substring($var22_result, '1', '8')"/>
								</cat_ru:UNN>
							</cat_ru:RAOrganizationFeatures>
						</xsl:if>
					</xsl:for-each>
					<xsl:variable name="var23_result">
						<xsl:for-each select="$var7_UnifiedCountryCode">
							<xsl:choose>
								<xsl:when test="string((string(.) = 'KG')) != 'false'">
									<xsl:choose>
										<xsl:when test="string(boolean($var6_SellerDetails/ns3:BusinessEntityId)) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:when>
								<xsl:when test="string(false()) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:variable name="var24_result">
						<xsl:for-each select="$var7_UnifiedCountryCode">
							<xsl:choose>
								<xsl:when test="string((string(.) = 'KG')) != 'false'">
									<xsl:choose>
										<xsl:when test="string(boolean($var6_SellerDetails/ns3:TaxpayerId)) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:when>
								<xsl:when test="string(false()) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:if test="string((boolean(string($var23_result)) or boolean(string($var24_result)))) != 'false'">
						<cat_ru:KGOrganizationFeatures>
							<xsl:for-each select="$var7_UnifiedCountryCode">
								<xsl:variable name="var25_resultof_equal" select="(string(.) = 'KG')"/>
								<xsl:if test="string(((string($var25_resultof_equal) != 'false') and boolean($var6_SellerDetails/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var26_result">
										<xsl:if test="string((string($var25_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var6_SellerDetails/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:KGINN>
										<xsl:value-of select="substring($var26_result, '1', '14')"/>
									</cat_ru:KGINN>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var7_UnifiedCountryCode">
								<xsl:variable name="var27_resultof_equal" select="(string(.) = 'KG')"/>
								<xsl:if test="string(((string($var27_resultof_equal) != 'false') and boolean($var6_SellerDetails/ns3:BusinessEntityId))) != 'false'">
									<xsl:variable name="var28_result">
										<xsl:if test="string((string($var27_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var6_SellerDetails/ns3:BusinessEntityId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:KGOKPO>
										<xsl:value-of select="substring($var28_result, '1', '8')"/>
									</cat_ru:KGOKPO>
								</xsl:if>
							</xsl:for-each>
						</cat_ru:KGOrganizationFeatures>
					</xsl:if>
					<xsl:for-each select="$var7_UnifiedCountryCode">
						<RUScat_ru:CountryA2Code>
							<xsl:value-of select="string(.)"/>
						</RUScat_ru:CountryA2Code>
					</xsl:for-each>
					<xsl:for-each select="$var6_SellerDetails/ns3:BusinessEntityTypeCode">
						<RUScat_ru:BusinessEntityTypeCode>
							<RUScat_ru:UnifiedCode>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:UnifiedCode>
							<RUScat_ru:CodeListId>
								<xsl:value-of select="string(@codeListId)"/>
							</RUScat_ru:CodeListId>
						</RUScat_ru:BusinessEntityTypeCode>
					</xsl:for-each>
					<xsl:for-each select="$var6_SellerDetails/ns3:BusinessEntityTypeName">
						<RUScat_ru:BusinessEntityTypeName>
							<xsl:value-of select="string(.)"/>
						</RUScat_ru:BusinessEntityTypeName>
					</xsl:for-each>
					<xsl:for-each select="$var6_SellerDetails/ns1:CAUniqueCustomsNumberId">
						<xsl:variable name="var29_countryCode" select="@countryCode"/>
						<RUScat_ru:UITN>
							<RUScat_ru:UITNCode>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:UITNCode>
							<xsl:if test="string(boolean($var29_countryCode)) != 'false'">
								<RUScat_ru:CountryCode>
									<xsl:value-of select="string($var29_countryCode)"/>
								</RUScat_ru:CountryCode>
							</xsl:if>
						</RUScat_ru:UITN>
					</xsl:for-each>
					<xsl:for-each select="$var6_SellerDetails/ns1:PersonId">
						<RUScat_ru:PersonId>
							<xsl:value-of select="string(.)"/>
						</RUScat_ru:PersonId>
					</xsl:for-each>
					<xsl:for-each select="$var6_SellerDetails/ns2:IdentityDocV3Details">
						<RUScat_ru:IdentityCard>
							<xsl:for-each select="ns3:IdentityDocKindCode">
								<RUScat_ru:IdentityCardCode>
									<xsl:value-of select="substring(string(.), '1', '7')"/>
								</RUScat_ru:IdentityCardCode>
							</xsl:for-each>
							<xsl:for-each select="ns3:DocKindName">
								<RUScat_ru:FullIdentityCardName>
									<xsl:value-of select="substring(string(.), '1', '250')"/>
								</RUScat_ru:FullIdentityCardName>
							</xsl:for-each>
							<xsl:for-each select="ns3:DocSeriesId">
								<RUScat_ru:IdentityCardSeries>
									<xsl:value-of select="substring(string(.), '1', '11')"/>
								</RUScat_ru:IdentityCardSeries>
							</xsl:for-each>
							<RUScat_ru:IdentityCardNumber>
								<xsl:value-of select="substring(string(ns3:DocId), '1', '25')"/>
							</RUScat_ru:IdentityCardNumber>
							<xsl:for-each select="ns3:DocCreationDate">
								<RUScat_ru:IdentityCardDate>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:IdentityCardDate>
							</xsl:for-each>
							<xsl:for-each select="ns3:DocValidityDate">
								<RUScat_ru:DocValidityDate>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:DocValidityDate>
							</xsl:for-each>
							<xsl:for-each select="ns3:AuthorityName">
								<RUScat_ru:OrganizationName>
									<xsl:value-of select="substring(string(.), '1', '150')"/>
								</RUScat_ru:OrganizationName>
							</xsl:for-each>
							<xsl:for-each select="ns3:AuthorityId">
								<RUScat_ru:AuthorityId>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:AuthorityId>
							</xsl:for-each>
							<RUScat_ru:CountryCode>
								<xsl:value-of select="string(ns3:UnifiedCountryCode)"/>
							</RUScat_ru:CountryCode>
						</RUScat_ru:IdentityCard>
					</xsl:for-each>
					<xsl:for-each select="$var6_SellerDetails/ns2:SubjectAddressDetails">
						<RUScat_ru:SubjectAddressDetails>
							<xsl:for-each select="ns3:AddressKindCode">
								<RUScat_ru:AddressKindCode>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:AddressKindCode>
							</xsl:for-each>
							<xsl:for-each select="ns3:PostCode">
								<RUScat_ru:PostalCode>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:PostalCode>
							</xsl:for-each>
							<xsl:for-each select="ns3:UnifiedCountryCode">
								<RUScat_ru:CountryCode>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:CountryCode>
							</xsl:for-each>
							<xsl:for-each select="ns3:RegionName">
								<RUScat_ru:Region>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:Region>
							</xsl:for-each>
							<xsl:for-each select="ns3:DistrictName">
								<RUScat_ru:District>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:District>
							</xsl:for-each>
							<xsl:for-each select="ns3:CityName">
								<RUScat_ru:Town>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:Town>
							</xsl:for-each>
							<xsl:for-each select="ns3:SettlementName">
								<RUScat_ru:City>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:City>
							</xsl:for-each>
							<xsl:for-each select="ns3:StreetName">
								<RUScat_ru:StreetHouse>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:StreetHouse>
							</xsl:for-each>
							<xsl:for-each select="ns3:BuildingNumberId">
								<RUScat_ru:House>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:House>
							</xsl:for-each>
							<xsl:for-each select="ns3:RoomNumberId">
								<RUScat_ru:Room>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:Room>
							</xsl:for-each>
							<xsl:for-each select="ns3:TerritoryCode">
								<RUScat_ru:TerritoryCode>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:TerritoryCode>
							</xsl:for-each>
							<xsl:for-each select="ns3:PostOfficeBoxId">
								<RUScat_ru:PostOfficeBoxId>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:PostOfficeBoxId>
							</xsl:for-each>
						</RUScat_ru:SubjectAddressDetails>
					</xsl:for-each>
					<xsl:if test="string(boolean($var6_SellerDetails/ns2:CommunicationDetails)) != 'false'">
						<RUScat_ru:CommunicationDetails>
							<xsl:call-template name="transformCommunicationDetails">
								<xsl:with-param name="parent" select="$var6_SellerDetails"/>
								<xsl:with-param name="nodePrefix" select="'cat_ru'"/>
								<xsl:with-param name="nodeNS" select="'urn:customs.ru:CommonAggregateTypes:5.10.0'"/>
							</xsl:call-template>
						</RUScat_ru:CommunicationDetails>
					</xsl:if>
					<xsl:for-each select="$var6_SellerDetails/ns0:SubjectBranchDetails">
						<xsl:variable name="var57_cur" select="."/>
						<xsl:variable name="var34_UnifiedCountryCode" select="ns3:UnifiedCountryCode"/>
						<RUScat_ru:SubjectBranch>
							<xsl:for-each select="ns3:SubjectName">
								<cat_ru:OrganizationName>
									<xsl:value-of select="substring(string(.), '1', '150')"/>
								</cat_ru:OrganizationName>
							</xsl:for-each>
							<xsl:for-each select="ns3:SubjectBriefName">
								<cat_ru:ShortName>
									<xsl:value-of select="string(.)"/>
								</cat_ru:ShortName>
							</xsl:for-each>
							<xsl:variable name="var35_result">
								<xsl:for-each select="$var34_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var57_cur/ns3:BusinessEntityId)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:when>
										<xsl:when test="string(false()) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:for-each>
							</xsl:variable>
							<xsl:variable name="var36_result">
								<xsl:for-each select="$var34_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var57_cur/ns3:TaxpayerId)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:when>
										<xsl:when test="string(false()) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:for-each>
							</xsl:variable>
							<xsl:variable name="var37_result">
								<xsl:for-each select="$var34_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var57_cur/ns3:TaxRegistrationReasonCode)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:when>
										<xsl:when test="string(false()) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:for-each>
							</xsl:variable>
							<xsl:if test="string(((boolean(string($var35_result)) or boolean(string($var36_result))) or boolean(string($var37_result)))) != 'false'">
								<cat_ru:RFOrganizationFeatures>
									<xsl:for-each select="$var34_UnifiedCountryCode">
										<xsl:variable name="var38_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var38_resultof_equal) != 'false') and boolean($var57_cur/ns3:BusinessEntityId))) != 'false'">
											<xsl:variable name="var39_result">
												<xsl:if test="string((string($var38_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var57_cur/ns3:BusinessEntityId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:OGRN>
												<xsl:value-of select="substring($var39_result, '1', '15')"/>
											</cat_ru:OGRN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var34_UnifiedCountryCode">
										<xsl:variable name="var40_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var40_resultof_equal) != 'false') and boolean($var57_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var41_result">
												<xsl:if test="string((string($var40_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var57_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:INN>
												<xsl:value-of select="substring($var41_result, '1', '12')"/>
											</cat_ru:INN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var34_UnifiedCountryCode">
										<xsl:variable name="var42_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var42_resultof_equal) != 'false') and boolean($var57_cur/ns3:TaxRegistrationReasonCode))) != 'false'">
											<xsl:variable name="var43_result">
												<xsl:if test="string((string($var42_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var57_cur/ns3:TaxRegistrationReasonCode">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KPP>
												<xsl:value-of select="substring($var43_result, '1', '9')"/>
											</cat_ru:KPP>
										</xsl:if>
									</xsl:for-each>
								</cat_ru:RFOrganizationFeatures>
							</xsl:if>
							<xsl:for-each select="$var34_UnifiedCountryCode">
								<xsl:variable name="var44_resultof_equal" select="(string(.) = 'KZ')"/>
								<xsl:if test="string(((string($var44_resultof_equal) != 'false') and boolean($var57_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var45_result">
										<xsl:if test="string((string($var44_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var57_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RKOrganizationFeatures>
										<cat_ru:BIN>
											<xsl:value-of select="substring($var45_result, '1', '12')"/>
										</cat_ru:BIN>
									</cat_ru:RKOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var34_UnifiedCountryCode">
								<xsl:variable name="var46_resultof_equal" select="(string(.) = 'BY')"/>
								<xsl:if test="string(((string($var46_resultof_equal) != 'false') and boolean($var57_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var47_result">
										<xsl:if test="string((string($var46_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var57_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RBOrganizationFeatures>
										<cat_ru:UNP>
											<xsl:value-of select="substring($var47_result, '1', '9')"/>
										</cat_ru:UNP>
									</cat_ru:RBOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var34_UnifiedCountryCode">
								<xsl:variable name="var48_resultof_equal" select="(string(.) = 'AM')"/>
								<xsl:if test="string(((string($var48_resultof_equal) != 'false') and boolean($var57_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var49_result">
										<xsl:if test="string((string($var48_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var57_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RAOrganizationFeatures>
										<cat_ru:UNN>
											<xsl:value-of select="substring($var49_result, '1', '8')"/>
										</cat_ru:UNN>
									</cat_ru:RAOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:variable name="var50_result">
								<xsl:for-each select="$var34_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'KG')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var57_cur/ns3:BusinessEntityId)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:when>
										<xsl:when test="string(false()) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:for-each>
							</xsl:variable>
							<xsl:variable name="var51_result">
								<xsl:for-each select="$var34_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'KG')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var57_cur/ns3:TaxpayerId)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:when>
										<xsl:when test="string(false()) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:for-each>
							</xsl:variable>
							<xsl:if test="string((boolean(string($var50_result)) or boolean(string($var51_result)))) != 'false'">
								<cat_ru:KGOrganizationFeatures>
									<xsl:for-each select="$var34_UnifiedCountryCode">
										<xsl:variable name="var52_resultof_equal" select="(string(.) = 'KG')"/>
										<xsl:if test="string(((string($var52_resultof_equal) != 'false') and boolean($var57_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var53_result">
												<xsl:if test="string((string($var52_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var57_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KGINN>
												<xsl:value-of select="substring($var53_result, '1', '14')"/>
											</cat_ru:KGINN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var34_UnifiedCountryCode">
										<xsl:variable name="var54_resultof_equal" select="(string(.) = 'KG')"/>
										<xsl:if test="string(((string($var54_resultof_equal) != 'false') and boolean($var57_cur/ns3:BusinessEntityId))) != 'false'">
											<xsl:variable name="var55_result">
												<xsl:if test="string((string($var54_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var57_cur/ns3:BusinessEntityId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KGOKPO>
												<xsl:value-of select="substring($var55_result, '1', '8')"/>
											</cat_ru:KGOKPO>
										</xsl:if>
									</xsl:for-each>
								</cat_ru:KGOrganizationFeatures>
							</xsl:if>
							<xsl:for-each select="$var34_UnifiedCountryCode">
								<RUScat_ru:CountryA2Code>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:CountryA2Code>
							</xsl:for-each>
							<xsl:for-each select="ns3:BusinessEntityTypeCode">
								<RUScat_ru:BusinessEntityTypeCode>
									<RUScat_ru:UnifiedCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:UnifiedCode>
									<RUScat_ru:CodeListId>
										<xsl:value-of select="string(@codeListId)"/>
									</RUScat_ru:CodeListId>
								</RUScat_ru:BusinessEntityTypeCode>
							</xsl:for-each>
							<xsl:for-each select="ns3:BusinessEntityTypeName">
								<RUScat_ru:BusinessEntityTypeName>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:BusinessEntityTypeName>
							</xsl:for-each>
							<xsl:for-each select="ns1:CAUniqueCustomsNumberId">
								<xsl:variable name="var56_countryCode" select="@countryCode"/>
								<RUScat_ru:UITN>
									<RUScat_ru:UITNCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:UITNCode>
									<xsl:if test="string(boolean($var56_countryCode)) != 'false'">
										<RUScat_ru:CountryCode>
											<xsl:value-of select="string($var56_countryCode)"/>
										</RUScat_ru:CountryCode>
									</xsl:if>
								</RUScat_ru:UITN>
							</xsl:for-each>
							<xsl:for-each select="ns2:SubjectAddressDetails">
								<RUScat_ru:SubjectAddressDetails>
									<xsl:for-each select="ns3:AddressKindCode">
										<RUScat_ru:AddressKindCode>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:AddressKindCode>
									</xsl:for-each>
									<xsl:for-each select="ns3:PostCode">
										<RUScat_ru:PostalCode>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:PostalCode>
									</xsl:for-each>
									<xsl:for-each select="ns3:UnifiedCountryCode">
										<RUScat_ru:CountryCode>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:CountryCode>
									</xsl:for-each>
									<xsl:for-each select="ns3:RegionName">
										<RUScat_ru:Region>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:Region>
									</xsl:for-each>
									<xsl:for-each select="ns3:DistrictName">
										<RUScat_ru:District>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:District>
									</xsl:for-each>
									<xsl:for-each select="ns3:CityName">
										<RUScat_ru:Town>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:Town>
									</xsl:for-each>
									<xsl:for-each select="ns3:SettlementName">
										<RUScat_ru:City>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:City>
									</xsl:for-each>
									<xsl:for-each select="ns3:StreetName">
										<RUScat_ru:StreetHouse>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:StreetHouse>
									</xsl:for-each>
									<xsl:for-each select="ns3:BuildingNumberId">
										<RUScat_ru:House>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:House>
									</xsl:for-each>
									<xsl:for-each select="ns3:RoomNumberId">
										<RUScat_ru:Room>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:Room>
									</xsl:for-each>
									<xsl:for-each select="ns3:TerritoryCode">
										<RUScat_ru:TerritoryCode>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:TerritoryCode>
									</xsl:for-each>
									<xsl:for-each select="ns3:PostOfficeBoxId">
										<RUScat_ru:PostOfficeBoxId>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:PostOfficeBoxId>
									</xsl:for-each>
								</RUScat_ru:SubjectAddressDetails>
							</xsl:for-each>
							<xsl:if test="string(boolean(ns2:CommunicationDetails)) != 'false'">
								<RUScat_ru:CommunicationDetails>
									<xsl:call-template name="transformCommunicationDetails">
										<xsl:with-param name="parent" select="."/>
										<xsl:with-param name="nodePrefix" select="'cat_ru'"/>
										<xsl:with-param name="nodeNS" select="'urn:customs.ru:CommonAggregateTypes:5.10.0'"/>
									</xsl:call-template>
								</RUScat_ru:CommunicationDetails>
							</xsl:if>
						</RUScat_ru:SubjectBranch>
					</xsl:for-each>
					<!--xsl:for-each select="$var6_SellerDetails/ns0:RegisterDocumentIdDetails">
						<RUDECLcat:AEORegistryIdDetails>
						</RUDECLcat:AEORegistryIdDetails>
					</xsl:for-each-->
					<xsl:for-each select="ns1:EqualIndicator">
						<xsl:variable name="var58_resultof_cast" select="string(.)"/>
						<RUDECLcat:EqualIndicator>
							<xsl:value-of select="string(((normalize-space($var58_resultof_cast) = 'true') or (normalize-space($var58_resultof_cast) = '1')))"/>
						</RUDECLcat:EqualIndicator>
					</xsl:for-each>
					<xsl:for-each select="$var6_SellerDetails/ns1:ExchangePostOfficeCode">
						<RUDECLcat:ExchangePostOfficeCode>
							<xsl:value-of select="string(.)"/>
						</RUDECLcat:ExchangePostOfficeCode>
					</xsl:for-each>
					<xsl:for-each select="$var6_SellerDetails/ns1:SubjectAdditionalCode">
						<RUDECLcat:SubjectAdditionalCode>
							<xsl:value-of select="string(.)"/>
						</RUDECLcat:SubjectAdditionalCode>
					</xsl:for-each>
				</DTSout_CU:DTSoutSeller>
			</xsl:for-each>
			<xsl:for-each select="$var1_CustomsValueDeclaration">
				<xsl:variable name="var30_BuyerDetails" select="ns0:BuyerDetails"/>
				<xsl:variable name="var31_UnifiedCountryCode" select="$var30_BuyerDetails/ns3:UnifiedCountryCode"/>
				<DTSout_CU:DTSoutBuyer>
					<xsl:for-each select="$var30_BuyerDetails/ns3:SubjectName">
						<cat_ru:OrganizationName>
							<xsl:value-of select="substring(string(.), '1', '150')"/>
						</cat_ru:OrganizationName>
					</xsl:for-each>
					<xsl:for-each select="$var30_BuyerDetails/ns3:SubjectBriefName">
						<cat_ru:ShortName>
							<xsl:value-of select="string(.)"/>
						</cat_ru:ShortName>
					</xsl:for-each>
					<xsl:variable name="var32_result">
						<xsl:for-each select="$var31_UnifiedCountryCode">
							<xsl:choose>
								<xsl:when test="string((string(.) = 'RU')) != 'false'">
									<xsl:choose>
										<xsl:when test="string(boolean($var30_BuyerDetails/ns3:BusinessEntityId)) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:when>
								<xsl:when test="string(false()) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:variable name="var33_result">
						<xsl:for-each select="$var31_UnifiedCountryCode">
							<xsl:choose>
								<xsl:when test="string((string(.) = 'RU')) != 'false'">
									<xsl:choose>
										<xsl:when test="string(boolean($var30_BuyerDetails/ns3:TaxpayerId)) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:when>
								<xsl:when test="string(false()) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:variable name="var34_result">
						<xsl:for-each select="$var31_UnifiedCountryCode">
							<xsl:choose>
								<xsl:when test="string((string(.) = 'RU')) != 'false'">
									<xsl:choose>
										<xsl:when test="string(boolean($var30_BuyerDetails/ns3:TaxRegistrationReasonCode)) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:when>
								<xsl:when test="string(false()) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:if test="string(((boolean(string($var32_result)) or boolean(string($var33_result))) or boolean(string($var34_result)))) != 'false'">
						<cat_ru:RFOrganizationFeatures>
							<xsl:for-each select="$var31_UnifiedCountryCode">
								<xsl:variable name="var35_resultof_equal" select="(string(.) = 'RU')"/>
								<xsl:if test="string(((string($var35_resultof_equal) != 'false') and boolean($var30_BuyerDetails/ns3:BusinessEntityId))) != 'false'">
									<xsl:variable name="var36_result">
										<xsl:if test="string((string($var35_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var30_BuyerDetails/ns3:BusinessEntityId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:OGRN>
										<xsl:value-of select="substring($var36_result, '1', '15')"/>
									</cat_ru:OGRN>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var31_UnifiedCountryCode">
								<xsl:variable name="var37_resultof_equal" select="(string(.) = 'RU')"/>
								<xsl:if test="string(((string($var37_resultof_equal) != 'false') and boolean($var30_BuyerDetails/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var38_result">
										<xsl:if test="string((string($var37_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var30_BuyerDetails/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:INN>
										<xsl:value-of select="substring($var38_result, '1', '12')"/>
									</cat_ru:INN>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var31_UnifiedCountryCode">
								<xsl:variable name="var39_resultof_equal" select="(string(.) = 'RU')"/>
								<xsl:if test="string(((string($var39_resultof_equal) != 'false') and boolean($var30_BuyerDetails/ns3:TaxRegistrationReasonCode))) != 'false'">
									<xsl:variable name="var40_result">
										<xsl:if test="string((string($var39_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var30_BuyerDetails/ns3:TaxRegistrationReasonCode">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:KPP>
										<xsl:value-of select="substring($var40_result, '1', '9')"/>
									</cat_ru:KPP>
								</xsl:if>
							</xsl:for-each>
						</cat_ru:RFOrganizationFeatures>
					</xsl:if>
					<xsl:for-each select="$var31_UnifiedCountryCode">
						<xsl:variable name="var41_resultof_equal" select="(string(.) = 'KZ')"/>
						<xsl:if test="string(((string($var41_resultof_equal) != 'false') and boolean($var30_BuyerDetails/ns3:TaxpayerId))) != 'false'">
							<xsl:variable name="var42_result">
								<xsl:if test="string((string($var41_resultof_equal) != 'false')) != 'false'">
									<xsl:for-each select="$var30_BuyerDetails/ns3:TaxpayerId">
										<xsl:value-of select="string(.)"/>
									</xsl:for-each>
								</xsl:if>
							</xsl:variable>
							<cat_ru:RKOrganizationFeatures>
								<cat_ru:BIN>
									<xsl:value-of select="substring($var42_result, '1', '12')"/>
								</cat_ru:BIN>
							</cat_ru:RKOrganizationFeatures>
						</xsl:if>
					</xsl:for-each>
					<xsl:for-each select="$var31_UnifiedCountryCode">
						<xsl:variable name="var43_resultof_equal" select="(string(.) = 'BY')"/>
						<xsl:if test="string(((string($var43_resultof_equal) != 'false') and boolean($var30_BuyerDetails/ns3:TaxpayerId))) != 'false'">
							<xsl:variable name="var44_result">
								<xsl:if test="string((string($var43_resultof_equal) != 'false')) != 'false'">
									<xsl:for-each select="$var30_BuyerDetails/ns3:TaxpayerId">
										<xsl:value-of select="string(.)"/>
									</xsl:for-each>
								</xsl:if>
							</xsl:variable>
							<cat_ru:RBOrganizationFeatures>
								<cat_ru:UNP>
									<xsl:value-of select="substring($var44_result, '1', '9')"/>
								</cat_ru:UNP>
							</cat_ru:RBOrganizationFeatures>
						</xsl:if>
					</xsl:for-each>
					<xsl:for-each select="$var31_UnifiedCountryCode">
						<xsl:variable name="var45_resultof_equal" select="(string(.) = 'AM')"/>
						<xsl:if test="string(((string($var45_resultof_equal) != 'false') and boolean($var30_BuyerDetails/ns3:TaxpayerId))) != 'false'">
							<xsl:variable name="var46_result">
								<xsl:if test="string((string($var45_resultof_equal) != 'false')) != 'false'">
									<xsl:for-each select="$var30_BuyerDetails/ns3:TaxpayerId">
										<xsl:value-of select="string(.)"/>
									</xsl:for-each>
								</xsl:if>
							</xsl:variable>
							<cat_ru:RAOrganizationFeatures>
								<cat_ru:UNN>
									<xsl:value-of select="substring($var46_result, '1', '8')"/>
								</cat_ru:UNN>
							</cat_ru:RAOrganizationFeatures>
						</xsl:if>
					</xsl:for-each>
					<xsl:variable name="var47_result">
						<xsl:for-each select="$var31_UnifiedCountryCode">
							<xsl:choose>
								<xsl:when test="string((string(.) = 'KG')) != 'false'">
									<xsl:choose>
										<xsl:when test="string(boolean($var30_BuyerDetails/ns3:BusinessEntityId)) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:when>
								<xsl:when test="string(false()) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:variable name="var48_result">
						<xsl:for-each select="$var31_UnifiedCountryCode">
							<xsl:choose>
								<xsl:when test="string((string(.) = 'KG')) != 'false'">
									<xsl:choose>
										<xsl:when test="string(boolean($var30_BuyerDetails/ns3:TaxpayerId)) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:when>
								<xsl:when test="string(false()) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:if test="string((boolean(string($var47_result)) or boolean(string($var48_result)))) != 'false'">
						<cat_ru:KGOrganizationFeatures>
							<xsl:for-each select="$var31_UnifiedCountryCode">
								<xsl:variable name="var49_resultof_equal" select="(string(.) = 'KG')"/>
								<xsl:if test="string(((string($var49_resultof_equal) != 'false') and boolean($var30_BuyerDetails/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var50_result">
										<xsl:if test="string((string($var49_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var30_BuyerDetails/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:KGINN>
										<xsl:value-of select="substring($var50_result, '1', '14')"/>
									</cat_ru:KGINN>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var31_UnifiedCountryCode">
								<xsl:variable name="var51_resultof_equal" select="(string(.) = 'KG')"/>
								<xsl:if test="string(((string($var51_resultof_equal) != 'false') and boolean($var30_BuyerDetails/ns3:BusinessEntityId))) != 'false'">
									<xsl:variable name="var52_result">
										<xsl:if test="string((string($var51_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var30_BuyerDetails/ns3:BusinessEntityId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:KGOKPO>
										<xsl:value-of select="substring($var52_result, '1', '8')"/>
									</cat_ru:KGOKPO>
								</xsl:if>
							</xsl:for-each>
						</cat_ru:KGOrganizationFeatures>
					</xsl:if>
					<xsl:for-each select="$var31_UnifiedCountryCode">
						<RUScat_ru:CountryA2Code>
							<xsl:value-of select="string(.)"/>
						</RUScat_ru:CountryA2Code>
					</xsl:for-each>
					<xsl:for-each select="$var30_BuyerDetails/ns3:BusinessEntityTypeCode">
						<RUScat_ru:BusinessEntityTypeCode>
							<RUScat_ru:UnifiedCode>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:UnifiedCode>
							<RUScat_ru:CodeListId>
								<xsl:value-of select="string(@codeListId)"/>
							</RUScat_ru:CodeListId>
						</RUScat_ru:BusinessEntityTypeCode>
					</xsl:for-each>
					<xsl:for-each select="$var30_BuyerDetails/ns3:BusinessEntityTypeName">
						<RUScat_ru:BusinessEntityTypeName>
							<xsl:value-of select="string(.)"/>
						</RUScat_ru:BusinessEntityTypeName>
					</xsl:for-each>
					<xsl:for-each select="$var30_BuyerDetails/ns1:CAUniqueCustomsNumberId">
						<xsl:variable name="var53_countryCode" select="@countryCode"/>
						<RUScat_ru:UITN>
							<RUScat_ru:UITNCode>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:UITNCode>
							<xsl:if test="string(boolean($var53_countryCode)) != 'false'">
								<RUScat_ru:CountryCode>
									<xsl:value-of select="string($var53_countryCode)"/>
								</RUScat_ru:CountryCode>
							</xsl:if>
						</RUScat_ru:UITN>
					</xsl:for-each>
					<xsl:for-each select="$var30_BuyerDetails/ns1:PersonId">
						<RUScat_ru:PersonId>
							<xsl:value-of select="string(.)"/>
						</RUScat_ru:PersonId>
					</xsl:for-each>
					<xsl:for-each select="$var30_BuyerDetails/ns2:IdentityDocV3Details">
						<RUScat_ru:IdentityCard>
							<xsl:for-each select="ns3:IdentityDocKindCode">
								<RUScat_ru:IdentityCardCode>
									<xsl:value-of select="substring(string(.), '1', '7')"/>
								</RUScat_ru:IdentityCardCode>
							</xsl:for-each>
							<xsl:for-each select="ns3:DocKindName">
								<RUScat_ru:FullIdentityCardName>
									<xsl:value-of select="substring(string(.), '1', '250')"/>
								</RUScat_ru:FullIdentityCardName>
							</xsl:for-each>
							<xsl:for-each select="ns3:DocSeriesId">
								<RUScat_ru:IdentityCardSeries>
									<xsl:value-of select="substring(string(.), '1', '11')"/>
								</RUScat_ru:IdentityCardSeries>
							</xsl:for-each>
							<RUScat_ru:IdentityCardNumber>
								<xsl:value-of select="substring(string(ns3:DocId), '1', '25')"/>
							</RUScat_ru:IdentityCardNumber>
							<xsl:for-each select="ns3:DocCreationDate">
								<RUScat_ru:IdentityCardDate>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:IdentityCardDate>
							</xsl:for-each>
							<xsl:for-each select="ns3:DocValidityDate">
								<RUScat_ru:DocValidityDate>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:DocValidityDate>
							</xsl:for-each>
							<xsl:for-each select="ns3:AuthorityName">
								<RUScat_ru:OrganizationName>
									<xsl:value-of select="substring(string(.), '1', '150')"/>
								</RUScat_ru:OrganizationName>
							</xsl:for-each>
							<xsl:for-each select="ns3:AuthorityId">
								<RUScat_ru:AuthorityId>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:AuthorityId>
							</xsl:for-each>
							<RUScat_ru:CountryCode>
								<xsl:value-of select="string(ns3:UnifiedCountryCode)"/>
							</RUScat_ru:CountryCode>
						</RUScat_ru:IdentityCard>
					</xsl:for-each>
					<xsl:for-each select="$var30_BuyerDetails/ns2:SubjectAddressDetails">
						<RUScat_ru:SubjectAddressDetails>
							<xsl:for-each select="ns3:AddressKindCode">
								<RUScat_ru:AddressKindCode>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:AddressKindCode>
							</xsl:for-each>
							<xsl:for-each select="ns3:PostCode">
								<RUScat_ru:PostalCode>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:PostalCode>
							</xsl:for-each>
							<xsl:for-each select="ns3:UnifiedCountryCode">
								<RUScat_ru:CountryCode>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:CountryCode>
							</xsl:for-each>
							<xsl:for-each select="ns3:RegionName">
								<RUScat_ru:Region>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:Region>
							</xsl:for-each>
							<xsl:for-each select="ns3:DistrictName">
								<RUScat_ru:District>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:District>
							</xsl:for-each>
							<xsl:for-each select="ns3:CityName">
								<RUScat_ru:Town>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:Town>
							</xsl:for-each>
							<xsl:for-each select="ns3:SettlementName">
								<RUScat_ru:City>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:City>
							</xsl:for-each>
							<xsl:for-each select="ns3:StreetName">
								<RUScat_ru:StreetHouse>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:StreetHouse>
							</xsl:for-each>
							<xsl:for-each select="ns3:BuildingNumberId">
								<RUScat_ru:House>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:House>
							</xsl:for-each>
							<xsl:for-each select="ns3:RoomNumberId">
								<RUScat_ru:Room>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:Room>
							</xsl:for-each>
							<xsl:for-each select="ns3:TerritoryCode">
								<RUScat_ru:TerritoryCode>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:TerritoryCode>
							</xsl:for-each>
							<xsl:for-each select="ns3:PostOfficeBoxId">
								<RUScat_ru:PostOfficeBoxId>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:PostOfficeBoxId>
							</xsl:for-each>
						</RUScat_ru:SubjectAddressDetails>
					</xsl:for-each>
					<xsl:if test="string(boolean($var30_BuyerDetails/ns2:CommunicationDetails)) != 'false'">
						<RUScat_ru:CommunicationDetails>
							<xsl:call-template name="transformCommunicationDetails">
								<xsl:with-param name="parent" select="$var30_BuyerDetails"/>
								<xsl:with-param name="nodePrefix" select="'cat_ru'"/>
								<xsl:with-param name="nodeNS" select="'urn:customs.ru:CommonAggregateTypes:5.10.0'"/>
							</xsl:call-template>
						</RUScat_ru:CommunicationDetails>
					</xsl:if>
					<xsl:for-each select="$var30_BuyerDetails/ns0:SubjectBranchDetails">
						<xsl:variable name="var57_cur" select="."/>
						<xsl:variable name="var34_UnifiedCountryCode" select="ns3:UnifiedCountryCode"/>
						<RUScat_ru:SubjectBranch>
							<xsl:for-each select="ns3:SubjectName">
								<cat_ru:OrganizationName>
									<xsl:value-of select="substring(string(.), '1', '150')"/>
								</cat_ru:OrganizationName>
							</xsl:for-each>
							<xsl:for-each select="ns3:SubjectBriefName">
								<cat_ru:ShortName>
									<xsl:value-of select="string(.)"/>
								</cat_ru:ShortName>
							</xsl:for-each>
							<xsl:variable name="var35_result">
								<xsl:for-each select="$var34_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var57_cur/ns3:BusinessEntityId)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:when>
										<xsl:when test="string(false()) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:for-each>
							</xsl:variable>
							<xsl:variable name="var36_result">
								<xsl:for-each select="$var34_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var57_cur/ns3:TaxpayerId)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:when>
										<xsl:when test="string(false()) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:for-each>
							</xsl:variable>
							<xsl:variable name="var37_result">
								<xsl:for-each select="$var34_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var57_cur/ns3:TaxRegistrationReasonCode)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:when>
										<xsl:when test="string(false()) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:for-each>
							</xsl:variable>
							<xsl:if test="string(((boolean(string($var35_result)) or boolean(string($var36_result))) or boolean(string($var37_result)))) != 'false'">
								<cat_ru:RFOrganizationFeatures>
									<xsl:for-each select="$var34_UnifiedCountryCode">
										<xsl:variable name="var38_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var38_resultof_equal) != 'false') and boolean($var57_cur/ns3:BusinessEntityId))) != 'false'">
											<xsl:variable name="var39_result">
												<xsl:if test="string((string($var38_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var57_cur/ns3:BusinessEntityId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:OGRN>
												<xsl:value-of select="substring($var39_result, '1', '15')"/>
											</cat_ru:OGRN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var34_UnifiedCountryCode">
										<xsl:variable name="var40_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var40_resultof_equal) != 'false') and boolean($var57_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var41_result">
												<xsl:if test="string((string($var40_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var57_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:INN>
												<xsl:value-of select="substring($var41_result, '1', '12')"/>
											</cat_ru:INN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var34_UnifiedCountryCode">
										<xsl:variable name="var42_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var42_resultof_equal) != 'false') and boolean($var57_cur/ns3:TaxRegistrationReasonCode))) != 'false'">
											<xsl:variable name="var43_result">
												<xsl:if test="string((string($var42_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var57_cur/ns3:TaxRegistrationReasonCode">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KPP>
												<xsl:value-of select="substring($var43_result, '1', '9')"/>
											</cat_ru:KPP>
										</xsl:if>
									</xsl:for-each>
								</cat_ru:RFOrganizationFeatures>
							</xsl:if>
							<xsl:for-each select="$var34_UnifiedCountryCode">
								<xsl:variable name="var44_resultof_equal" select="(string(.) = 'KZ')"/>
								<xsl:if test="string(((string($var44_resultof_equal) != 'false') and boolean($var57_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var45_result">
										<xsl:if test="string((string($var44_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var57_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RKOrganizationFeatures>
										<cat_ru:BIN>
											<xsl:value-of select="substring($var45_result, '1', '12')"/>
										</cat_ru:BIN>
									</cat_ru:RKOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var34_UnifiedCountryCode">
								<xsl:variable name="var46_resultof_equal" select="(string(.) = 'BY')"/>
								<xsl:if test="string(((string($var46_resultof_equal) != 'false') and boolean($var57_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var47.1_result">
										<xsl:if test="string((string($var46_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var57_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RBOrganizationFeatures>
										<cat_ru:UNP>
											<xsl:value-of select="substring($var47.1_result, '1', '9')"/>
										</cat_ru:UNP>
									</cat_ru:RBOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var34_UnifiedCountryCode">
								<xsl:variable name="var48_resultof_equal" select="(string(.) = 'AM')"/>
								<xsl:if test="string(((string($var48_resultof_equal) != 'false') and boolean($var57_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var49_result">
										<xsl:if test="string((string($var48_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var57_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RAOrganizationFeatures>
										<cat_ru:UNN>
											<xsl:value-of select="substring($var49_result, '1', '8')"/>
										</cat_ru:UNN>
									</cat_ru:RAOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:variable name="var50_result">
								<xsl:for-each select="$var34_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'KG')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var57_cur/ns3:BusinessEntityId)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:when>
										<xsl:when test="string(false()) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:for-each>
							</xsl:variable>
							<xsl:variable name="var51_result">
								<xsl:for-each select="$var34_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'KG')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var57_cur/ns3:TaxpayerId)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:when>
										<xsl:when test="string(false()) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:for-each>
							</xsl:variable>
							<xsl:if test="string((boolean(string($var50_result)) or boolean(string($var51_result)))) != 'false'">
								<cat_ru:KGOrganizationFeatures>
									<xsl:for-each select="$var34_UnifiedCountryCode">
										<xsl:variable name="var52_resultof_equal" select="(string(.) = 'KG')"/>
										<xsl:if test="string(((string($var52_resultof_equal) != 'false') and boolean($var57_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var53_result">
												<xsl:if test="string((string($var52_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var57_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KGINN>
												<xsl:value-of select="substring($var53_result, '1', '14')"/>
											</cat_ru:KGINN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var34_UnifiedCountryCode">
										<xsl:variable name="var54_resultof_equal" select="(string(.) = 'KG')"/>
										<xsl:if test="string(((string($var54_resultof_equal) != 'false') and boolean($var57_cur/ns3:BusinessEntityId))) != 'false'">
											<xsl:variable name="var55_result">
												<xsl:if test="string((string($var54_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var57_cur/ns3:BusinessEntityId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KGOKPO>
												<xsl:value-of select="substring($var55_result, '1', '8')"/>
											</cat_ru:KGOKPO>
										</xsl:if>
									</xsl:for-each>
								</cat_ru:KGOrganizationFeatures>
							</xsl:if>
							<xsl:for-each select="$var34_UnifiedCountryCode">
								<RUScat_ru:CountryA2Code>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:CountryA2Code>
							</xsl:for-each>
							<xsl:for-each select="ns3:BusinessEntityTypeCode">
								<RUScat_ru:BusinessEntityTypeCode>
									<RUScat_ru:UnifiedCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:UnifiedCode>
									<RUScat_ru:CodeListId>
										<xsl:value-of select="string(@codeListId)"/>
									</RUScat_ru:CodeListId>
								</RUScat_ru:BusinessEntityTypeCode>
							</xsl:for-each>
							<xsl:for-each select="ns3:BusinessEntityTypeName">
								<RUScat_ru:BusinessEntityTypeName>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:BusinessEntityTypeName>
							</xsl:for-each>
							<xsl:for-each select="ns1:CAUniqueCustomsNumberId">
								<xsl:variable name="var56_countryCode" select="@countryCode"/>
								<RUScat_ru:UITN>
									<RUScat_ru:UITNCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:UITNCode>
									<xsl:if test="string(boolean($var56_countryCode)) != 'false'">
										<RUScat_ru:CountryCode>
											<xsl:value-of select="string($var56_countryCode)"/>
										</RUScat_ru:CountryCode>
									</xsl:if>
								</RUScat_ru:UITN>
							</xsl:for-each>
							<xsl:for-each select="ns2:SubjectAddressDetails">
								<RUScat_ru:SubjectAddressDetails>
									<xsl:for-each select="ns3:AddressKindCode">
										<RUScat_ru:AddressKindCode>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:AddressKindCode>
									</xsl:for-each>
									<xsl:for-each select="ns3:PostCode">
										<RUScat_ru:PostalCode>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:PostalCode>
									</xsl:for-each>
									<xsl:for-each select="ns3:UnifiedCountryCode">
										<RUScat_ru:CountryCode>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:CountryCode>
									</xsl:for-each>
									<xsl:for-each select="ns3:RegionName">
										<RUScat_ru:Region>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:Region>
									</xsl:for-each>
									<xsl:for-each select="ns3:DistrictName">
										<RUScat_ru:District>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:District>
									</xsl:for-each>
									<xsl:for-each select="ns3:CityName">
										<RUScat_ru:Town>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:Town>
									</xsl:for-each>
									<xsl:for-each select="ns3:SettlementName">
										<RUScat_ru:City>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:City>
									</xsl:for-each>
									<xsl:for-each select="ns3:StreetName">
										<RUScat_ru:StreetHouse>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:StreetHouse>
									</xsl:for-each>
									<xsl:for-each select="ns3:BuildingNumberId">
										<RUScat_ru:House>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:House>
									</xsl:for-each>
									<xsl:for-each select="ns3:RoomNumberId">
										<RUScat_ru:Room>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:Room>
									</xsl:for-each>
									<xsl:for-each select="ns3:TerritoryCode">
										<RUScat_ru:TerritoryCode>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:TerritoryCode>
									</xsl:for-each>
									<xsl:for-each select="ns3:PostOfficeBoxId">
										<RUScat_ru:PostOfficeBoxId>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:PostOfficeBoxId>
									</xsl:for-each>
								</RUScat_ru:SubjectAddressDetails>
							</xsl:for-each>
							<xsl:if test="string(boolean(ns2:CommunicationDetails)) != 'false'">
								<RUScat_ru:CommunicationDetails>
									<xsl:call-template name="transformCommunicationDetails">
										<xsl:with-param name="parent" select="."/>
										<xsl:with-param name="nodePrefix" select="'cat_ru'"/>
										<xsl:with-param name="nodeNS" select="'urn:customs.ru:CommonAggregateTypes:5.10.0'"/>
									</xsl:call-template>
								</RUScat_ru:CommunicationDetails>
							</xsl:if>
						</RUScat_ru:SubjectBranch>
					</xsl:for-each>
					<xsl:for-each select="$var30_BuyerDetails/ns1:EqualIndicator">
						<xsl:variable name="var58_resultof_cast" select="string(.)"/>
						<RUDECLcat:EqualIndicator>
							<xsl:value-of select="string(((normalize-space($var58_resultof_cast) = 'true') or (normalize-space($var58_resultof_cast) = '1')))"/>
						</RUDECLcat:EqualIndicator>
					</xsl:for-each>
					<xsl:for-each select="$var30_BuyerDetails/ns1:ExchangePostOfficeCode">
						<RUDECLcat:ExchangePostOfficeCode>
							<xsl:value-of select="string(.)"/>
						</RUDECLcat:ExchangePostOfficeCode>
					</xsl:for-each>
					<xsl:for-each select="$var30_BuyerDetails/ns1:SubjectAdditionalCode">
						<RUDECLcat:SubjectAdditionalCode>
							<xsl:value-of select="string(.)"/>
						</RUDECLcat:SubjectAdditionalCode>
					</xsl:for-each>
				</DTSout_CU:DTSoutBuyer>
			</xsl:for-each>
			<xsl:for-each select="$var1_CustomsValueDeclaration/ns0:CVDMethod1Details/ns0:PaymentInvoiceDetails">
				<DTSout_CU:DTSInvoiceDocuments>
					<xsl:for-each select="ns3:DocName">
						<cat_ru:PrDocumentName>
							<xsl:value-of select="substring(string(.), '1', '250')"/>
						</cat_ru:PrDocumentName>
					</xsl:for-each>
					<xsl:for-each select="ns3:DocId">
						<cat_ru:PrDocumentNumber>
							<xsl:value-of select="string(.)"/>
						</cat_ru:PrDocumentNumber>
					</xsl:for-each>
					<xsl:for-each select="ns3:DocCreationDate">
						<cat_ru:PrDocumentDate>
							<xsl:value-of select="string(.)"/>
						</cat_ru:PrDocumentDate>
					</xsl:for-each>
					<xsl:for-each select="ns3:DocKindCode">
						<cat_EDTS_cu:PresentedDocumentModeCode>
							<xsl:value-of select="substring(string(.), '1', '5')"/>
						</cat_EDTS_cu:PresentedDocumentModeCode>
					</xsl:for-each>
					<cat_EDTS_cu:PositionNumber>
						<xsl:value-of select="string(number('4'))"/>
					</cat_EDTS_cu:PositionNumber>
				</DTSout_CU:DTSInvoiceDocuments>
			</xsl:for-each>
			<xsl:for-each select="$var1_CustomsValueDeclaration/ns0:CVDMethod1Details/ns0:ContractDetails">
				<DTSout_CU:DTSInvoiceDocuments>
					<xsl:for-each select="ns3:DocName">
						<cat_ru:PrDocumentName>
							<xsl:value-of select="substring(string(.), '1', '250')"/>
						</cat_ru:PrDocumentName>
					</xsl:for-each>
					<xsl:for-each select="ns3:DocId">
						<cat_ru:PrDocumentNumber>
							<xsl:value-of select="string(.)"/>
						</cat_ru:PrDocumentNumber>
					</xsl:for-each>
					<xsl:for-each select="ns3:DocCreationDate">
						<cat_ru:PrDocumentDate>
							<xsl:value-of select="string(.)"/>
						</cat_ru:PrDocumentDate>
					</xsl:for-each>
					<xsl:for-each select="ns3:DocKindCode">
						<cat_EDTS_cu:PresentedDocumentModeCode>
							<xsl:value-of select="substring(string(.), '1', '5')"/>
						</cat_EDTS_cu:PresentedDocumentModeCode>
					</xsl:for-each>
					<cat_EDTS_cu:PositionNumber>
						<xsl:value-of select="string(number('5'))"/>
					</cat_EDTS_cu:PositionNumber>
				</DTSout_CU:DTSInvoiceDocuments>
			</xsl:for-each>
			<xsl:for-each select="$var1_CustomsValueDeclaration/ns0:CVDMethod1Details/ns2:DocV4Details">
				<DTSout_CU:DTSInvoiceDocuments>
					<xsl:for-each select="ns3:DocName">
						<cat_ru:PrDocumentName>
							<xsl:value-of select="substring(string(.), '1', '250')"/>
						</cat_ru:PrDocumentName>
					</xsl:for-each>
					<xsl:for-each select="ns3:DocId">
						<cat_ru:PrDocumentNumber>
							<xsl:value-of select="string(.)"/>
						</cat_ru:PrDocumentNumber>
					</xsl:for-each>
					<xsl:for-each select="ns3:DocCreationDate">
						<cat_ru:PrDocumentDate>
							<xsl:value-of select="string(.)"/>
						</cat_ru:PrDocumentDate>
					</xsl:for-each>
					<xsl:for-each select="ns3:DocKindCode">
						<cat_EDTS_cu:PresentedDocumentModeCode>
							<xsl:value-of select="substring(string(.), '1', '5')"/>
						</cat_EDTS_cu:PresentedDocumentModeCode>
					</xsl:for-each>
					<cat_EDTS_cu:PositionNumber>
						<xsl:value-of select="string(number('6'))"/>
					</cat_EDTS_cu:PositionNumber>
				</DTSout_CU:DTSInvoiceDocuments>
			</xsl:for-each>
			<xsl:for-each select="$var1_CustomsValueDeclaration/ns0:CVDOtherMethodDetails/ns2:DocV4Details">
				<DTSout_CU:DTSInvoiceDocuments>
					<xsl:for-each select="ns3:DocName">
						<cat_ru:PrDocumentName>
							<xsl:value-of select="substring(string(.), '1', '250')"/>
						</cat_ru:PrDocumentName>
					</xsl:for-each>
					<xsl:for-each select="ns3:DocId">
						<cat_ru:PrDocumentNumber>
							<xsl:value-of select="string(.)"/>
						</cat_ru:PrDocumentNumber>
					</xsl:for-each>
					<xsl:for-each select="ns3:DocCreationDate">
						<cat_ru:PrDocumentDate>
							<xsl:value-of select="string(.)"/>
						</cat_ru:PrDocumentDate>
					</xsl:for-each>
					<xsl:for-each select="ns3:DocKindCode">
						<cat_EDTS_cu:PresentedDocumentModeCode>
							<xsl:value-of select="substring(string(.), '1', '5')"/>
						</cat_EDTS_cu:PresentedDocumentModeCode>
					</xsl:for-each>
					<cat_EDTS_cu:PositionNumber>
						<xsl:value-of select="string(number('4'))"/>
					</cat_EDTS_cu:PositionNumber>
				</DTSout_CU:DTSInvoiceDocuments>
			</xsl:for-each>
			<xsl:for-each select="$var1_CustomsValueDeclaration/ns0:CVDOtherMethodDetails/ns0:CVDDecisionDocDetails">
				<DTSout_CU:DTSInvoiceDocuments>
					<xsl:for-each select="ns3:DocName">
						<cat_ru:PrDocumentName>
							<xsl:value-of select="substring(string(.), '1', '250')"/>
						</cat_ru:PrDocumentName>
					</xsl:for-each>
					<xsl:for-each select="ns3:DocId">
						<cat_ru:PrDocumentNumber>
							<xsl:value-of select="string(.)"/>
						</cat_ru:PrDocumentNumber>
					</xsl:for-each>
					<xsl:for-each select="ns3:DocCreationDate">
						<cat_ru:PrDocumentDate>
							<xsl:value-of select="string(.)"/>
						</cat_ru:PrDocumentDate>
					</xsl:for-each>
					<xsl:for-each select="ns3:DocKindCode">
						<cat_EDTS_cu:PresentedDocumentModeCode>
							<xsl:value-of select="substring(string(.), '1', '5')"/>
						</cat_EDTS_cu:PresentedDocumentModeCode>
					</xsl:for-each>
					<cat_EDTS_cu:PositionNumber>
						<xsl:value-of select="string(number('5'))"/>
					</cat_EDTS_cu:PositionNumber>
				</DTSout_CU:DTSInvoiceDocuments>
			</xsl:for-each>
			<xsl:for-each select="$var1_CustomsValueDeclaration/ns0:CVDOtherMethodDetails/ns0:CVDEvidenceDocumentDetails">
				<xsl:variable name="var3_DocVDetails" select="ns2:DocV4Details"/>
				<DTSout_CU:DTSInvoiceDocuments>
					<xsl:for-each select="$var3_DocVDetails/ns3:DocName">
						<cat_ru:PrDocumentName>
							<xsl:value-of select="substring(string(.), '1', '250')"/>
						</cat_ru:PrDocumentName>
					</xsl:for-each>
					<xsl:for-each select="$var3_DocVDetails/ns3:DocId">
						<cat_ru:PrDocumentNumber>
							<xsl:value-of select="string(.)"/>
						</cat_ru:PrDocumentNumber>
					</xsl:for-each>
					<xsl:for-each select="$var3_DocVDetails/ns3:DocCreationDate">
						<cat_ru:PrDocumentDate>
							<xsl:value-of select="string(.)"/>
						</cat_ru:PrDocumentDate>
					</xsl:for-each>
					<xsl:for-each select="$var3_DocVDetails/ns3:DocKindCode">
						<cat_EDTS_cu:PresentedDocumentModeCode>
							<xsl:value-of select="substring(string(.), '1', '5')"/>
						</cat_EDTS_cu:PresentedDocumentModeCode>
					</xsl:for-each>
					<cat_EDTS_cu:PositionNumber>
						<xsl:value-of select="string(number('8'))"/>
					</cat_EDTS_cu:PositionNumber>
					<xsl:for-each select="ns1:ConsignmentItemOrdinal">
						<cat_EDTS_cu:ConsignmentItemOrdinal>
							<xsl:value-of select="string(floor(number(string(.))))"/>
						</cat_EDTS_cu:ConsignmentItemOrdinal>
					</xsl:for-each>
					<xsl:for-each select="ns0:CustomsDocIdDetails">
						<cat_EDTS_cu:CustomsDocIdDetails>
							<cat_ru:CustomsCode>
								<xsl:value-of select="string(ns3:CustomsOfficeCode)"/>
							</cat_ru:CustomsCode>
							<cat_ru:RegistrationDate>
								<xsl:value-of select="string(ns3:DocCreationDate)"/>
							</cat_ru:RegistrationDate>
							<cat_ru:GTDNumber>
								<xsl:value-of select="string(ns1:CustomsDocumentId)"/>
							</cat_ru:GTDNumber>
							<xsl:for-each select="ns1:CustomsDocumentOrdinalId">
								<cat_EDTS_cu:Code>
									<xsl:value-of select="string(.)"/>
								</cat_EDTS_cu:Code>
							</xsl:for-each>
						</cat_EDTS_cu:CustomsDocIdDetails>
					</xsl:for-each>
					<xsl:for-each select="ns1:DTConsignmentItemOrdinal">
						<cat_EDTS_cu:DTConsignmentItemOrdinal>
							<xsl:value-of select="string(floor(number(string(.))))"/>
						</cat_EDTS_cu:DTConsignmentItemOrdinal>
					</xsl:for-each>
				</DTSout_CU:DTSInvoiceDocuments>
			</xsl:for-each>
			<xsl:for-each select="$var1_CustomsValueDeclaration/ns0:CVDMethod1Details">
				<xsl:variable name="var54_BuyerSellerRelationDetails" select="ns0:BuyerSellerRelationDetails"/>
				<xsl:variable name="var55_resultof_cast" select="string($var54_BuyerSellerRelationDetails/ns1:RelationIndicator)"/>
				<DTSout_CU:DTSBuyerSellerDependence>
					<cat_EDTS_cu:Column7A>
						<xsl:choose>
							<xsl:when test="string(((normalize-space($var55_resultof_cast) = 'true') or (normalize-space($var55_resultof_cast) = '1'))) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="'0'"/>
							</xsl:otherwise>
						</xsl:choose>
					</cat_EDTS_cu:Column7A>
					<xsl:for-each select="$var54_BuyerSellerRelationDetails/ns1:PriceInfluenceIndicator">
						<xsl:variable name="var56_resultof_cast" select="string(.)"/>
						<cat_EDTS_cu:Column7B>
							<xsl:choose>
								<xsl:when test="string(((normalize-space($var56_resultof_cast) = 'true') or (normalize-space($var56_resultof_cast) = '1'))) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="'0'"/>
								</xsl:otherwise>
							</xsl:choose>
						</cat_EDTS_cu:Column7B>
					</xsl:for-each>
					<xsl:for-each select="$var54_BuyerSellerRelationDetails/ns1:ApproximateValueIndicator">
						<xsl:variable name="var57_resultof_cast" select="string(.)"/>
						<cat_EDTS_cu:Column7C>
							<xsl:choose>
								<xsl:when test="string(((normalize-space($var57_resultof_cast) = 'true') or (normalize-space($var57_resultof_cast) = '1'))) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="'0'"/>
								</xsl:otherwise>
							</xsl:choose>
						</cat_EDTS_cu:Column7C>
					</xsl:for-each>
				</DTSout_CU:DTSBuyerSellerDependence>
			</xsl:for-each>
			<xsl:for-each select="$var1_CustomsValueDeclaration/ns0:CVDMethod1Details">
				<xsl:variable name="var58_GoodsUseRestrictionDetails" select="ns0:GoodsUseRestrictionDetails"/>
				<xsl:variable name="var59_resultof_cast" select="string($var58_GoodsUseRestrictionDetails/ns1:ValueConditionIndicator)"/>
				<xsl:variable name="var60_resultof_cast" select="string($var58_GoodsUseRestrictionDetails/ns1:RestrictionIndicator)"/>
				<DTSout_CU:DTSSellingLimitation>
					<cat_EDTS_cu:Column8A>
						<xsl:choose>
							<xsl:when test="string(((normalize-space($var60_resultof_cast) = 'true') or (normalize-space($var60_resultof_cast) = '1'))) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="'0'"/>
							</xsl:otherwise>
						</xsl:choose>
					</cat_EDTS_cu:Column8A>
					<cat_EDTS_cu:Column8B>
						<xsl:choose>
							<xsl:when test="string(((normalize-space($var59_resultof_cast) = 'true') or (normalize-space($var59_resultof_cast) = '1'))) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="'0'"/>
							</xsl:otherwise>
						</xsl:choose>
					</cat_EDTS_cu:Column8B>
				</DTSout_CU:DTSSellingLimitation>
			</xsl:for-each>
			<xsl:for-each select="$var1_CustomsValueDeclaration/ns0:CVDMethod1Details">
				<xsl:variable name="var61_BuyerSellerFeeDetails" select="ns0:BuyerSellerFeeDetails"/>
				<xsl:variable name="var62_resultof_cast" select="string($var61_BuyerSellerFeeDetails/ns1:SubsequentResaleIndicator)"/>
				<xsl:variable name="var63_resultof_cast" select="string($var61_BuyerSellerFeeDetails/ns1:RoyaltyFeeIndicator)"/>
				<DTSout_CU:DTSAdditionalPayments>
					<cat_EDTS_cu:Column9A>
						<xsl:choose>
							<xsl:when test="string(((normalize-space($var63_resultof_cast) = 'true') or (normalize-space($var63_resultof_cast) = '1'))) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="'0'"/>
							</xsl:otherwise>
						</xsl:choose>
					</cat_EDTS_cu:Column9A>
					<cat_EDTS_cu:Column9B>
						<xsl:choose>
							<xsl:when test="string(((normalize-space($var62_resultof_cast) = 'true') or (normalize-space($var62_resultof_cast) = '1'))) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="'0'"/>
							</xsl:otherwise>
						</xsl:choose>
					</cat_EDTS_cu:Column9B>
				</DTSout_CU:DTSAdditionalPayments>
			</xsl:for-each>
			<xsl:for-each select="$var1_CustomsValueDeclaration/ns0:CVDGoodsItemDetails">
				<xsl:variable name="var64_CVDMethodCalculationDetails" select="ns0:CVDMethod1CalculationDetails"/>
				<xsl:variable name="var65_CustomsValueAmount" select="ns1:CustomsValueAmount"/>
				<xsl:variable name="var66_CVDMethodCalculationDetails" select="ns0:CVDMethod56CalculationDetails"/>
				<xsl:variable name="var67_CVDMethodCalculationDetails" select="ns0:CVDMethod46CalculationDetails"/>
				<xsl:variable name="var68_CVDMethodCalculationDetails" select="ns0:CVDMethod236CalculationDetails"/>
				<DTSout_CU:DTSout_CUGoodsCustomsCost>
					<DTSout_CU:SheetNumber>
						<xsl:value-of select="string(floor(number(string(ns1:PageOrdinal))))"/>
					</DTSout_CU:SheetNumber>
					<xsl:for-each select="ns1:CDVConsignmentItemOrdinal">
						<DTSout_CU:GoodsSerialNumberRB>
							<xsl:value-of select="string(floor(number(string(.))))"/>
						</DTSout_CU:GoodsSerialNumberRB>
					</xsl:for-each>
					<xsl:for-each select="ns1:PageConsignmentItemOrdinal">
						<DTSout_CU:SheetGoodsSerialNumber>
							<xsl:value-of select="string(floor(number(string(.))))"/>
						</DTSout_CU:SheetGoodsSerialNumber>
					</xsl:for-each>
					<DTSout_CU:GTDGoodsNumber>
						<xsl:value-of select="string(floor(number(string(ns1:ConsignmentItemOrdinal))))"/>
					</DTSout_CU:GTDGoodsNumber>
					<DTSout_CU:GoodsTNVEDCode>
						<xsl:value-of select="string(ns3:CommodityCode)"/>
					</DTSout_CU:GoodsTNVEDCode>
					<xsl:for-each select="$var65_CustomsValueAmount[not((string(@currencyCode) = 'USD'))]">
						<DTSout_CU:NationalDeclaredCustomsCost>
							<xsl:value-of select="string(number(string(.)))"/>
						</DTSout_CU:NationalDeclaredCustomsCost>
					</xsl:for-each>
					<xsl:for-each select="$var65_CustomsValueAmount[(string(@currencyCode) = 'USD')]">
						<DTSout_CU:DollarDeclaredCustomsCost>
							<xsl:value-of select="string(number(string(.)))"/>
						</DTSout_CU:DollarDeclaredCustomsCost>
					</xsl:for-each>
					<xsl:for-each select="ns1:ExchangeRate">
						<xsl:variable name="var4_scaleNumber" select="@scaleNumber"/>
						<DTSout_CU:ExchangeRate>
							<RUScat_ru:CurrencyRate>
								<xsl:value-of select="string(number(string(.)))"/>
							</RUScat_ru:CurrencyRate>
							<RUScat_ru:CurrencyA3Code>
								<xsl:value-of select="string(@currencyCode)"/>
							</RUScat_ru:CurrencyA3Code>
							<xsl:if test="string(boolean($var4_scaleNumber)) != 'false'">
								<RUScat_ru:ScaleNumber>
									<xsl:value-of select="string(floor(number(string($var4_scaleNumber))))"/>
								</RUScat_ru:ScaleNumber>
							</xsl:if>
						</DTSout_CU:ExchangeRate>
					</xsl:for-each>
					<xsl:for-each select="ns1:CommodityAddCode">
						<DTSout_CU:GoodsAddTNVEDCode>
							<xsl:value-of select="string(.)"/>
						</DTSout_CU:GoodsAddTNVEDCode>
					</xsl:for-each>
					<DTSout_CU:MethodNumberCode>
						<xsl:value-of select="string(ns1:ValuationMethodCode)"/>
					</DTSout_CU:MethodNumberCode>
					<xsl:for-each select="ns1:BaseValuationMethodCode">
						<DTSout_CU:BaseMethodNumberCode>
							<xsl:value-of select="string(.)"/>
						</DTSout_CU:BaseMethodNumberCode>
					</xsl:for-each>
					<xsl:for-each select="ns1:CustomsValueDate">
						<DTSout_CU:CustomsCostDate>
							<xsl:value-of select="string(.)"/>
						</DTSout_CU:CustomsCostDate>
					</xsl:for-each>
					<xsl:for-each select="ns0:CVDAdditionalInformationDetails">
						<DTSout_CU:AdditionalData>
							<cat_EDTS_cu:CVDAdditionalInformationKindCode>
								<xsl:value-of select="string(ns1:CVDAdditionalInformationKindCode)"/>
							</cat_EDTS_cu:CVDAdditionalInformationKindCode>
							<xsl:for-each select="ns3:DescriptionText">
								<xsl:call-template name="splitBy">
									<xsl:with-param name="nodeName" select="'AdditionalInformation'"/>
									<xsl:with-param name="nodeNS" select="'urn:customs.ru:CUESADDTSCommonAggregateTypes:5.24.0'"/>
									<xsl:with-param name="nodePrefix" select="'cat_EDTS_cu'"/>
									<xsl:with-param name="text" select="."/>
									<xsl:with-param name="chunkSize" select="'250'"/>
								</xsl:call-template>
							</xsl:for-each>
							<xsl:for-each select="ns0:CustomsDocIdDetails">
								<cat_EDTS_cu:CustomsDocIdDetails>
									<cat_ru:CustomsCode>
										<xsl:value-of select="string(ns3:CustomsOfficeCode)"/>
									</cat_ru:CustomsCode>
									<cat_ru:RegistrationDate>
										<xsl:value-of select="string(ns3:DocCreationDate)"/>
									</cat_ru:RegistrationDate>
									<cat_ru:GTDNumber>
										<xsl:value-of select="string(ns1:CustomsDocumentId)"/>
									</cat_ru:GTDNumber>
									<xsl:for-each select="ns1:CustomsDocumentOrdinalId">
										<cat_EDTS_cu:Code>
											<xsl:value-of select="string(.)"/>
										</cat_EDTS_cu:Code>
									</xsl:for-each>
								</cat_EDTS_cu:CustomsDocIdDetails>
							</xsl:for-each>
							<xsl:for-each select="ns1:DTConsignmentItemOrdinal">
								<cat_EDTS_cu:DTConsignmentItemOrdinal>
									<xsl:value-of select="string(floor(number(string(.))))"/>
								</cat_EDTS_cu:DTConsignmentItemOrdinal>
							</xsl:for-each>
						</DTSout_CU:AdditionalData>
					</xsl:for-each>
					<xsl:for-each select="ns0:CVDCurrencyExchangeDetails">
						<xsl:variable name="var69_ExchangeRate" select="ns1:ExchangeRate"/>
						<xsl:variable name="var70_CAValueAmount" select="ns1:CAValueAmount"/>
						<xsl:variable name="var71_scaleNumber" select="$var69_ExchangeRate/@scaleNumber"/>
						<xsl:variable name="var72_resultof_exists" select="boolean($var71_scaleNumber)"/>
						<DTSout_CU:DTSCurrencyPayment>
							<cat_EDTS_cu:PositionsNumber>
								<xsl:value-of select="substring(string(ns1:DocumentBoxId), '1', '3')"/>
							</cat_EDTS_cu:PositionsNumber>
							<cat_EDTS_cu:CurrencyAmount>
								<xsl:value-of select="string(number(string($var70_CAValueAmount)))"/>
							</cat_EDTS_cu:CurrencyAmount>
							<cat_EDTS_cu:CurrencyCode>
								<xsl:value-of select="string($var70_CAValueAmount/@currencyCode)"/>
							</cat_EDTS_cu:CurrencyCode>
							<cat_EDTS_cu:CurrencyRate>
								<xsl:value-of select="string(number(substring(string(number(string($var69_ExchangeRate))), '1', '11')))"/>
							</cat_EDTS_cu:CurrencyRate>
							<xsl:if test="string((string($var72_resultof_exists) != 'false')) != 'false'">
								<xsl:variable name="var73_result">
									<xsl:if test="string((string($var72_resultof_exists) != 'false')) != 'false'">
										<xsl:call-template name="Power">
											<xsl:with-param name="degree" select="$var71_scaleNumber"/>
										</xsl:call-template>
									</xsl:if>
								</xsl:variable>
								<cat_EDTS_cu:CurrencyQuantity>
									<xsl:value-of select="string(number($var73_result))"/>
								</cat_EDTS_cu:CurrencyQuantity>
							</xsl:if>
						</DTSout_CU:DTSCurrencyPayment>
					</xsl:for-each>
					<xsl:if test="string((((boolean($var64_CVDMethodCalculationDetails) or boolean($var68_CVDMethodCalculationDetails)) or boolean($var67_CVDMethodCalculationDetails)) or boolean($var66_CVDMethodCalculationDetails))) != 'false'">
						<DTSout_CU:DTS_CUCustomsCostCalculation>
							<xsl:for-each select="$var64_CVDMethodCalculationDetails">
								<xsl:variable name="var74_MethodBasisCalculationDetails" select="ns0:Method1BasisCalculationDetails"/>
								<xsl:variable name="var75_IndirectPaymentCurrencyRate" select="$var74_MethodBasisCalculationDetails/ns1:IndirectPaymentCurrencyRate"/>
								<xsl:variable name="var76_PriceCurrencyRate" select="$var74_MethodBasisCalculationDetails/ns1:PriceCurrencyRate"/>
								<xsl:variable name="var77_NationalIndirectPaymentAmount" select="$var74_MethodBasisCalculationDetails/ns1:NationalIndirectPaymentAmount"/>
								<xsl:variable name="var78_InvoicePriceAmount" select="$var74_MethodBasisCalculationDetails/ns1:InvoicePriceAmount"/>
								<xsl:variable name="var79_result">
									<xsl:for-each select="$var76_PriceCurrencyRate">
										<xsl:choose>
											<xsl:when test="string(boolean(@scaleNumber)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:variable name="var80_resultof_any" select="boolean(string($var79_result))"/>
								<xsl:variable name="var81_result">
									<xsl:for-each select="$var75_IndirectPaymentCurrencyRate">
										<xsl:choose>
											<xsl:when test="string(boolean(@scaleNumber)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:variable name="var82_resultof_any" select="boolean(string($var81_result))"/>
								<cat_EDTS_cu:DTSMethod1>
									<cat_EDTS_cu:Method1CalculationBasis>
										<cat_EDTS_cu:DealCurrencyAmount>
											<xsl:value-of select="string(number(string($var78_InvoicePriceAmount)))"/>
										</cat_EDTS_cu:DealCurrencyAmount>
										<cat_EDTS_cu:DealCurrencyCode>
											<xsl:value-of select="string($var78_InvoicePriceAmount/@currencyCode)"/>
										</cat_EDTS_cu:DealCurrencyCode>
										<cat_EDTS_cu:DealNationalAmount>
											<xsl:value-of select="string(number(string($var74_MethodBasisCalculationDetails/ns1:NationalInvoicePriceAmount)))"/>
										</cat_EDTS_cu:DealNationalAmount>
										<xsl:for-each select="$var76_PriceCurrencyRate">
											<cat_EDTS_cu:DealCurrencyRate>
												<xsl:value-of select="string(number(substring(string(number(string(.))), '1', '11')))"/>
											</cat_EDTS_cu:DealCurrencyRate>
										</xsl:for-each>
										<xsl:variable name="var86_result">
											<xsl:choose>
												<xsl:when test="string((string((string($var80_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:variable name="var83_result">
														<xsl:for-each select="$var76_PriceCurrencyRate">
															<xsl:choose>
																<xsl:when test="string(boolean(@scaleNumber)) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:value-of select="boolean(string($var83_result))"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="false()"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:variable>
										<xsl:if test="string((string($var86_result) != 'false')) != 'false'">
											<xsl:variable name="var85_result">
												<xsl:if test="string((string((string($var80_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:for-each select="$var76_PriceCurrencyRate">
														<xsl:variable name="var84_scaleNumber" select="@scaleNumber"/>
														<xsl:if test="string(boolean($var84_scaleNumber)) != 'false'">
															<xsl:call-template name="Power">
																<xsl:with-param name="degree" select="$var84_scaleNumber"/>
															</xsl:call-template>
														</xsl:if>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_EDTS_cu:CurrencyQuantity>
												<xsl:value-of select="string(number($var85_result))"/>
											</cat_EDTS_cu:CurrencyQuantity>
										</xsl:if>
										<xsl:for-each select="$var77_NationalIndirectPaymentAmount">
											<cat_EDTS_cu:IndirectNationalPayment>
												<xsl:value-of select="string(number(string(.)))"/>
											</cat_EDTS_cu:IndirectNationalPayment>
										</xsl:for-each>
										<xsl:for-each select="$var77_NationalIndirectPaymentAmount">
											<cat_EDTS_cu:IndirectCurrencyCode>
												<xsl:value-of select="string(@currencyCode)"/>
											</cat_EDTS_cu:IndirectCurrencyCode>
										</xsl:for-each>
										<xsl:for-each select="$var75_IndirectPaymentCurrencyRate">
											<cat_EDTS_cu:IndirectCurrencyRate>
												<xsl:value-of select="string(number(substring(string(number(string(.))), '1', '11')))"/>
											</cat_EDTS_cu:IndirectCurrencyRate>
										</xsl:for-each>
										<xsl:variable name="var90_result">
											<xsl:choose>
												<xsl:when test="string((string((string($var82_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:variable name="var87_result">
														<xsl:for-each select="$var75_IndirectPaymentCurrencyRate">
															<xsl:choose>
																<xsl:when test="string(boolean(@scaleNumber)) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:value-of select="boolean(string($var87_result))"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="false()"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:variable>
										<xsl:if test="string((string($var90_result) != 'false')) != 'false'">
											<xsl:variable name="var89_result">
												<xsl:if test="string((string((string($var82_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:for-each select="$var75_IndirectPaymentCurrencyRate">
														<xsl:variable name="var88_scaleNumber" select="@scaleNumber"/>
														<xsl:if test="string(boolean($var88_scaleNumber)) != 'false'">
															<xsl:call-template name="Power">
																<xsl:with-param name="degree" select="$var88_scaleNumber"/>
															</xsl:call-template>
														</xsl:if>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_EDTS_cu:IndirectCurrencyQuantity>
												<xsl:value-of select="string(number($var89_result))"/>
											</cat_EDTS_cu:IndirectCurrencyQuantity>
										</xsl:if>
										<cat_EDTS_cu:BasisNationalAmount>
											<xsl:value-of select="string(number(string($var74_MethodBasisCalculationDetails/ns1:TotalAmount)))"/>
										</cat_EDTS_cu:BasisNationalAmount>
									</cat_EDTS_cu:Method1CalculationBasis>
									<xsl:for-each select="ns0:Method1AddCostsDetails">
										<cat_EDTS_cu:Method1AdditionalSum>
											<xsl:for-each select="ns1:BrokerageAmount">
												<cat_EDTS_cu:AgentBonus>
													<xsl:value-of select="string(number(string(.)))"/>
												</cat_EDTS_cu:AgentBonus>
											</xsl:for-each>
											<xsl:for-each select="ns1:PackageValueAmount">
												<cat_EDTS_cu:PackageExpenses>
													<xsl:value-of select="string(number(string(.)))"/>
												</cat_EDTS_cu:PackageExpenses>
											</xsl:for-each>
											<xsl:for-each select="ns1:ResourceValueAmount">
												<cat_EDTS_cu:StoreCost>
													<xsl:value-of select="string(number(string(.)))"/>
												</cat_EDTS_cu:StoreCost>
											</xsl:for-each>
											<xsl:for-each select="ns1:ToolsValueAmount">
												<cat_EDTS_cu:ProductionToolkitCost>
													<xsl:value-of select="string(number(string(.)))"/>
												</cat_EDTS_cu:ProductionToolkitCost>
											</xsl:for-each>
											<xsl:for-each select="ns1:MaterialsValueAmount">
												<cat_EDTS_cu:WorkingStockCost>
													<xsl:value-of select="string(number(string(.)))"/>
												</cat_EDTS_cu:WorkingStockCost>
											</xsl:for-each>
											<xsl:for-each select="ns1:DesignValueAmount">
												<cat_EDTS_cu:DesignPayment>
													<xsl:value-of select="string(number(string(.)))"/>
												</cat_EDTS_cu:DesignPayment>
											</xsl:for-each>
											<xsl:for-each select="ns1:RoyaltyAmount">
												<cat_EDTS_cu:IntellectualPropertyPayment>
													<xsl:value-of select="string(number(string(.)))"/>
												</cat_EDTS_cu:IntellectualPropertyPayment>
											</xsl:for-each>
											<xsl:for-each select="ns1:SubsequentResaleAmount">
												<cat_EDTS_cu:SellerIncome>
													<xsl:value-of select="string(number(string(.)))"/>
												</cat_EDTS_cu:SellerIncome>
											</xsl:for-each>
											<xsl:for-each select="ns1:TransportValueAmount">
												<cat_EDTS_cu:BorderTransportCharges>
													<xsl:value-of select="string(number(string(.)))"/>
												</cat_EDTS_cu:BorderTransportCharges>
											</xsl:for-each>
											<xsl:for-each select="ns1:PlaceName">
												<cat_EDTS_cu:BorderPlace>
													<xsl:value-of select="substring(string(.), '1', '40')"/>
												</cat_EDTS_cu:BorderPlace>
											</xsl:for-each>
											<xsl:for-each select="ns1:LoadingValueAmount">
												<cat_EDTS_cu:LoadCharges>
													<xsl:value-of select="string(number(string(.)))"/>
												</cat_EDTS_cu:LoadCharges>
											</xsl:for-each>
											<xsl:for-each select="ns1:InsuranceValueAmount">
												<cat_EDTS_cu:InsuranceCharges>
													<xsl:value-of select="string(number(string(.)))"/>
												</cat_EDTS_cu:InsuranceCharges>
											</xsl:for-each>
											<cat_EDTS_cu:TotalAdditionalSum>
												<xsl:value-of select="string(number(string(ns1:TotalAmount)))"/>
											</cat_EDTS_cu:TotalAdditionalSum>
										</cat_EDTS_cu:Method1AdditionalSum>
									</xsl:for-each>
									<xsl:for-each select="ns0:Method1DeductionDetails">
										<cat_EDTS_cu:Method1Deduction>
											<xsl:for-each select="ns1:AssemblyValueAmount">
												<cat_EDTS_cu:BuildingAmount>
													<xsl:value-of select="string(number(string(.)))"/>
												</cat_EDTS_cu:BuildingAmount>
											</xsl:for-each>
											<xsl:for-each select="ns1:TransportValueAmount">
												<cat_EDTS_cu:UnionTransportCharge>
													<xsl:value-of select="string(number(string(.)))"/>
												</cat_EDTS_cu:UnionTransportCharge>
											</xsl:for-each>
											<xsl:for-each select="ns1:UnionTaxPaymentAmount">
												<cat_EDTS_cu:UnionTaxPayment>
													<xsl:value-of select="string(number(string(.)))"/>
												</cat_EDTS_cu:UnionTaxPayment>
											</xsl:for-each>
											<cat_EDTS_cu:TotalDeductionAmount>
												<xsl:value-of select="string(number(string(ns1:TotalAmount)))"/>
											</cat_EDTS_cu:TotalDeductionAmount>
										</cat_EDTS_cu:Method1Deduction>
									</xsl:for-each>
								</cat_EDTS_cu:DTSMethod1>
							</xsl:for-each>
							<xsl:for-each select="$var68_CVDMethodCalculationDetails">
								<xsl:variable name="var91_DeductionAdjustmentsDetails" select="ns0:DeductionAdjustmentsDetails"/>
								<xsl:variable name="var92_AdditionsAdjustmentsDetails" select="ns0:AdditionsAdjustmentsDetails"/>
								<cat_EDTS_cu:DTSMethod236>
									<cat_EDTS_cu:Method2Basis>
										<cat_EDTS_cu:IdenticalDealNationalAmount>
											<xsl:value-of select="string(number(string(ns1:IdenticalGoodsValueAmount)))"/>
										</cat_EDTS_cu:IdenticalDealNationalAmount>
									</cat_EDTS_cu:Method2Basis>
									<cat_EDTS_cu:Method2DealCorrect>
										<xsl:for-each select="$var91_DeductionAdjustmentsDetails/ns1:QuantityAdjustmentAmount">
											<cat_EDTS_cu:MinusQuantityCorrect>
												<xsl:value-of select="string(number(string(.)))"/>
											</cat_EDTS_cu:MinusQuantityCorrect>
										</xsl:for-each>
										<xsl:for-each select="$var91_DeductionAdjustmentsDetails/ns1:CommercialLevelAdjustmentAmount">
											<cat_EDTS_cu:MinusCommerceCorrect>
												<xsl:value-of select="string(number(string(.)))"/>
											</cat_EDTS_cu:MinusCommerceCorrect>
										</xsl:for-each>
										<xsl:for-each select="$var91_DeductionAdjustmentsDetails/ns1:TransportAdjustmentAmount">
											<cat_EDTS_cu:MinusBorderTransportCharges>
												<xsl:value-of select="string(number(string(.)))"/>
											</cat_EDTS_cu:MinusBorderTransportCharges>
										</xsl:for-each>
										<xsl:for-each select="$var91_DeductionAdjustmentsDetails/ns1:LoadingAdjustmentAmount">
											<cat_EDTS_cu:MinusLoadCharges>
												<xsl:value-of select="string(number(string(.)))"/>
											</cat_EDTS_cu:MinusLoadCharges>
										</xsl:for-each>
										<xsl:for-each select="$var91_DeductionAdjustmentsDetails/ns1:PlaceName">
											<cat_EDTS_cu:MinusArrivalPlace>
												<xsl:value-of select="substring(string(.), '1', '40')"/>
											</cat_EDTS_cu:MinusArrivalPlace>
										</xsl:for-each>
										<xsl:for-each select="$var91_DeductionAdjustmentsDetails/ns1:InsuranceAdjustmentAmount">
											<cat_EDTS_cu:MinusInsuranceCharges>
												<xsl:value-of select="string(number(string(.)))"/>
											</cat_EDTS_cu:MinusInsuranceCharges>
										</xsl:for-each>
										<xsl:for-each select="$var91_DeductionAdjustmentsDetails">
											<cat_EDTS_cu:MinusTotalSum>
												<xsl:value-of select="string(number(string(ns1:TotalAmount)))"/>
											</cat_EDTS_cu:MinusTotalSum>
										</xsl:for-each>
										<xsl:for-each select="$var92_AdditionsAdjustmentsDetails/ns1:QuantityAdjustmentAmount">
											<cat_EDTS_cu:PlusQuantityCorrect>
												<xsl:value-of select="string(number(string(.)))"/>
											</cat_EDTS_cu:PlusQuantityCorrect>
										</xsl:for-each>
										<xsl:for-each select="$var92_AdditionsAdjustmentsDetails/ns1:CommercialLevelAdjustmentAmount">
											<cat_EDTS_cu:PlusCommerceCorrect>
												<xsl:value-of select="string(number(string(.)))"/>
											</cat_EDTS_cu:PlusCommerceCorrect>
										</xsl:for-each>
										<xsl:for-each select="$var92_AdditionsAdjustmentsDetails/ns1:TransportAdjustmentAmount">
											<cat_EDTS_cu:PlusBorderTransportCharges>
												<xsl:value-of select="string(number(string(.)))"/>
											</cat_EDTS_cu:PlusBorderTransportCharges>
										</xsl:for-each>
										<xsl:for-each select="$var92_AdditionsAdjustmentsDetails/ns1:LoadingAdjustmentAmount">
											<cat_EDTS_cu:PlusLoadCharges>
												<xsl:value-of select="string(number(string(.)))"/>
											</cat_EDTS_cu:PlusLoadCharges>
										</xsl:for-each>
										<xsl:for-each select="$var92_AdditionsAdjustmentsDetails/ns1:PlaceName">
											<cat_EDTS_cu:PlusArrivalPlace>
												<xsl:value-of select="substring(string(.), '1', '40')"/>
											</cat_EDTS_cu:PlusArrivalPlace>
										</xsl:for-each>
										<xsl:for-each select="$var92_AdditionsAdjustmentsDetails/ns1:InsuranceAdjustmentAmount">
											<cat_EDTS_cu:PlusInsuranceCharges>
												<xsl:value-of select="string(number(string(.)))"/>
											</cat_EDTS_cu:PlusInsuranceCharges>
										</xsl:for-each>
										<xsl:for-each select="$var92_AdditionsAdjustmentsDetails">
											<cat_EDTS_cu:PlusTotalSum>
												<xsl:value-of select="string(number(string(ns1:TotalAmount)))"/>
											</cat_EDTS_cu:PlusTotalSum>
										</xsl:for-each>
										<cat_EDTS_cu:TotalDealCorrect>
											<xsl:value-of select="string(number(string(ns1:CAValueAmount)))"/>
										</cat_EDTS_cu:TotalDealCorrect>
									</cat_EDTS_cu:Method2DealCorrect>
									<xsl:for-each select="ns0:IdenticalGoodsMeasureDetails">
										<xsl:variable name="var93_GoodsMeasure" select="ns1:GoodsMeasure"/>
										<cat_EDTS_cu:IdenticalGoodsQuantity>
											<cat_EDTS_cu:GoodsQuantity>
												<xsl:value-of select="string(number(string($var93_GoodsMeasure)))"/>
											</cat_EDTS_cu:GoodsQuantity>
											<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
												<cat_EDTS_cu:MeasureUnitQualifierName>
													<xsl:value-of select="substring(string(.),'1','13')"/>
												</cat_EDTS_cu:MeasureUnitQualifierName>
											</xsl:for-each>
											<cat_EDTS_cu:MeasureUnitQualifierCode>
												<xsl:value-of select="substring(string($var93_GoodsMeasure/@measurementUnitCode),'1','3')"/>
											</cat_EDTS_cu:MeasureUnitQualifierCode>
										</cat_EDTS_cu:IdenticalGoodsQuantity>
									</xsl:for-each>
									<xsl:for-each select="ns0:GoodsMeasureDetails">
										<xsl:variable name="var94_GoodsMeasure" select="ns1:GoodsMeasure"/>
										<cat_EDTS_cu:DeclaratedGoodsQuantity>
											<cat_EDTS_cu:GoodsQuantity>
												<xsl:value-of select="string(number(string($var94_GoodsMeasure)))"/>
											</cat_EDTS_cu:GoodsQuantity>
											<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
												<cat_EDTS_cu:MeasureUnitQualifierName>
													<xsl:value-of select="substring(string(.),'1','13')"/>
												</cat_EDTS_cu:MeasureUnitQualifierName>
											</xsl:for-each>
											<cat_EDTS_cu:MeasureUnitQualifierCode>
												<xsl:value-of select="substring(string($var94_GoodsMeasure/@measurementUnitCode),'1','3')"/>
											</cat_EDTS_cu:MeasureUnitQualifierCode>
										</cat_EDTS_cu:DeclaratedGoodsQuantity>
									</xsl:for-each>
								</cat_EDTS_cu:DTSMethod236>
							</xsl:for-each>
							<xsl:for-each select="$var67_CVDMethodCalculationDetails">
								<xsl:variable name="var95_ProcessingValueAmount" select="ns1:ProcessingValueAmount"/>
								<xsl:variable name="var96_UnionTaxPaymentAmount" select="ns1:UnionTaxPaymentAmount"/>
								<xsl:variable name="var97_TransportValueAmount" select="ns1:TransportValueAmount"/>
								<xsl:variable name="var98_ProfitAmount" select="ns1:ProfitAmount"/>
								<xsl:variable name="var99_GoodsMeasureDetails" select="ns0:GoodsMeasureDetails"/>
								<xsl:variable name="var100_GoodsMeasure" select="$var99_GoodsMeasureDetails/ns1:GoodsMeasure"/>
								<cat_EDTS_cu:DTSMethod46>
									<cat_EDTS_cu:Method46Basis>
										<cat_EDTS_cu:IdenticalDealNationalPrice>
											<xsl:value-of select="string(number(string(ns1:GoodsUnitPriceAmount)))"/>
										</cat_EDTS_cu:IdenticalDealNationalPrice>
										<cat_EDTS_cu:IdenticalDealCode>
											<xsl:value-of select="substring(string(ns3:UnifiedMeasurementUnitCode), '1', '3')"/>
										</cat_EDTS_cu:IdenticalDealCode>
									</cat_EDTS_cu:Method46Basis>
									<cat_EDTS_cu:Method46Deduction>
										<xsl:variable name="var101_result">
											<xsl:choose>
												<xsl:when test="string(boolean($var98_ProfitAmount)) != 'false'">
													<xsl:for-each select="$var98_ProfitAmount">
														<xsl:value-of select="string(number(string(.)))"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="'0'"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:variable>
										<cat_EDTS_cu:AgentCharge>
											<xsl:value-of select="string(number($var101_result))"/>
										</cat_EDTS_cu:AgentCharge>
										<xsl:variable name="var102_result">
											<xsl:choose>
												<xsl:when test="string(boolean($var97_TransportValueAmount)) != 'false'">
													<xsl:for-each select="$var97_TransportValueAmount">
														<xsl:value-of select="string(number(string(.)))"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="'0'"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:variable>
										<cat_EDTS_cu:UnionTransportCharge>
											<xsl:value-of select="string(number($var102_result))"/>
										</cat_EDTS_cu:UnionTransportCharge>
										<xsl:variable name="var103_result">
											<xsl:choose>
												<xsl:when test="string(boolean($var96_UnionTaxPaymentAmount)) != 'false'">
													<xsl:for-each select="$var96_UnionTaxPaymentAmount">
														<xsl:value-of select="string(number(string(.)))"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="'0'"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:variable>
										<cat_EDTS_cu:UnionTaxPayment>
											<xsl:value-of select="string(number($var103_result))"/>
										</cat_EDTS_cu:UnionTaxPayment>
										<xsl:variable name="var104_result">
											<xsl:choose>
												<xsl:when test="string(boolean($var95_ProcessingValueAmount)) != 'false'">
													<xsl:for-each select="$var95_ProcessingValueAmount">
														<xsl:value-of select="string(number(string(.)))"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="'0'"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:variable>
										<cat_EDTS_cu:ProcessingAddedCost>
											<xsl:value-of select="string(number($var104_result))"/>
										</cat_EDTS_cu:ProcessingAddedCost>
										<cat_EDTS_cu:TotalDeductionAmount>
											<xsl:value-of select="string(number(string(ns1:TotalAmount)))"/>
										</cat_EDTS_cu:TotalDeductionAmount>
									</cat_EDTS_cu:Method46Deduction>
									<cat_EDTS_cu:DeclaratedGoodsQuantity>
										<cat_EDTS_cu:GoodsQuantity>
											<xsl:value-of select="string(number(string($var100_GoodsMeasure)))"/>
										</cat_EDTS_cu:GoodsQuantity>
										<xsl:for-each select="$var99_GoodsMeasureDetails/ns1:MeasureUnitAbbreviationCode">
											<cat_EDTS_cu:MeasureUnitQualifierName>
												<xsl:value-of select="substring(string(.),'1','13')"/>
											</cat_EDTS_cu:MeasureUnitQualifierName>
										</xsl:for-each>
										<cat_EDTS_cu:MeasureUnitQualifierCode>
											<xsl:value-of select="substring(string($var100_GoodsMeasure/@measurementUnitCode),'1','3')"/>
										</cat_EDTS_cu:MeasureUnitQualifierCode>
									</cat_EDTS_cu:DeclaratedGoodsQuantity>
								</cat_EDTS_cu:DTSMethod46>
							</xsl:for-each>
							<xsl:for-each select="$var66_CVDMethodCalculationDetails">
								<cat_EDTS_cu:DTSMethod56>
									<cat_EDTS_cu:Method56Basis>
										<xsl:for-each select="ns1:ProductionValueAmount">
											<cat_EDTS_cu:ProductionStoreExpense>
												<xsl:value-of select="string(.)"/>
											</cat_EDTS_cu:ProductionStoreExpense>
										</xsl:for-each>
										<xsl:for-each select="ns1:PackageValueAmount">
											<cat_EDTS_cu:PackageExpenses>
												<xsl:value-of select="string(.)"/>
											</cat_EDTS_cu:PackageExpenses>
										</xsl:for-each>
										<xsl:for-each select="ns1:DesignUnionValueAmount">
											<cat_EDTS_cu:DesignPaymentProduction>
												<xsl:value-of select="string(.)"/>
											</cat_EDTS_cu:DesignPaymentProduction>
										</xsl:for-each>
										<xsl:for-each select="ns1:ResourceValueAmount">
											<cat_EDTS_cu:StoreCost>
												<xsl:value-of select="string(.)"/>
											</cat_EDTS_cu:StoreCost>
										</xsl:for-each>
										<xsl:for-each select="ns1:ToolsValueAmount">
											<cat_EDTS_cu:ProductionToolkitCost>
												<xsl:value-of select="string(.)"/>
											</cat_EDTS_cu:ProductionToolkitCost>
										</xsl:for-each>
										<xsl:for-each select="ns1:MaterialsValueAmount">
											<cat_EDTS_cu:ConsumablesCost>
												<xsl:value-of select="string(.)"/>
											</cat_EDTS_cu:ConsumablesCost>
										</xsl:for-each>
										<xsl:for-each select="ns1:DesignValueAmount">
											<cat_EDTS_cu:DesignPayment>
												<xsl:value-of select="string(.)"/>
											</cat_EDTS_cu:DesignPayment>
										</xsl:for-each>
										<xsl:for-each select="ns1:AddProductionValueAmount">
											<cat_EDTS_cu:AddProductionValueAmount>
												<xsl:value-of select="string(.)"/>
											</cat_EDTS_cu:AddProductionValueAmount>
										</xsl:for-each>
										<xsl:for-each select="ns1:ProfitAmount">
											<cat_EDTS_cu:CommerceExpense>
												<xsl:value-of select="string(.)"/>
											</cat_EDTS_cu:CommerceExpense>
										</xsl:for-each>
										<xsl:for-each select="ns1:TransportValueAmount">
											<cat_EDTS_cu:BorderTransportCharges>
												<xsl:value-of select="string(.)"/>
											</cat_EDTS_cu:BorderTransportCharges>
										</xsl:for-each>
										<xsl:for-each select="ns1:PlaceName">
											<cat_EDTS_cu:BorderPlace>
												<xsl:value-of select="string(.)"/>
											</cat_EDTS_cu:BorderPlace>
										</xsl:for-each>
										<xsl:for-each select="ns1:LoadingValueAmount">
											<cat_EDTS_cu:LoadCharges>
												<xsl:value-of select="string(.)"/>
											</cat_EDTS_cu:LoadCharges>
										</xsl:for-each>
										<xsl:for-each select="ns1:InsuranceValueAmount">
											<cat_EDTS_cu:InsuranceCharges>
												<xsl:value-of select="string(.)"/>
											</cat_EDTS_cu:InsuranceCharges>
										</xsl:for-each>
									</cat_EDTS_cu:Method56Basis>
								</cat_EDTS_cu:DTSMethod56>
							</xsl:for-each>
						</DTSout_CU:DTS_CUCustomsCostCalculation>
					</xsl:if>
				</DTSout_CU:DTSout_CUGoodsCustomsCost>
			</xsl:for-each>
			<xsl:for-each select="$var1_CustomsValueDeclaration/ns0:CustomsDeclarationIdDetails">
				<DTSout_CU:GTDNumber>
					<cat_ru:CustomsCode>
						<xsl:value-of select="string(ns3:CustomsOfficeCode)"/>
					</cat_ru:CustomsCode>
					<cat_ru:RegistrationDate>
						<xsl:value-of select="string(ns3:DocCreationDate)"/>
					</cat_ru:RegistrationDate>
					<cat_ru:GTDNumber>
						<xsl:value-of select="string(ns1:CustomsDocumentId)"/>
					</cat_ru:GTDNumber>
				</DTSout_CU:GTDNumber>
			</xsl:for-each>
			<xsl:for-each select="$var1_CustomsValueDeclaration">
				<xsl:variable name="var118_SignatoryPersonV2Details" select="ns0:SignatoryPersonV2Details"/>
				<xsl:variable name="var119_SigningDetails" select="$var118_SignatoryPersonV2Details/ns0:SigningDetails"/>
				<xsl:variable name="var120_FullNameDetails" select="$var119_SigningDetails/ns2:FullNameDetails"/>
				<xsl:variable name="var121_FirstName" select="$var120_FullNameDetails/ns3:FirstName"/>
				<xsl:variable name="var122_LastName" select="$var120_FullNameDetails/ns3:LastName"/>
				<DTSout_CU:DTSout_CUFilledPerson>
					<RUDECLcat:SigningDetails>
						<cat_ru:PersonSurname>
							<xsl:choose>
								<xsl:when test="string(boolean($var122_LastName)) != 'false'">
									<xsl:for-each select="$var122_LastName">
										<xsl:value-of select="string(.)"/>
									</xsl:for-each>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="'не указано'"/>
								</xsl:otherwise>
							</xsl:choose>
						</cat_ru:PersonSurname>
						<cat_ru:PersonName>
							<xsl:choose>
								<xsl:when test="string(boolean($var121_FirstName)) != 'false'">
									<xsl:for-each select="$var121_FirstName">
										<xsl:value-of select="string(.)"/>
									</xsl:for-each>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="'не указано'"/>
								</xsl:otherwise>
							</xsl:choose>
						</cat_ru:PersonName>
						<xsl:for-each select="$var120_FullNameDetails/ns3:MiddleName">
							<cat_ru:PersonMiddleName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:PersonMiddleName>
						</xsl:for-each>
						<xsl:for-each select="$var119_SigningDetails/ns3:PositionName">
							<cat_ru:PersonPost>
								<xsl:value-of select="string(.)"/>
							</cat_ru:PersonPost>
						</xsl:for-each>
						<xsl:if test="string(boolean($var119_SigningDetails/ns2:CommunicationDetails)) != 'false'">
							<RUScat_ru:CommunicationDetails>
								<xsl:call-template name="transformCommunicationDetails">
									<xsl:with-param name="parent" select="$var119_SigningDetails"/>
									<xsl:with-param name="nodePrefix" select="'cat_ru'"/>
									<xsl:with-param name="nodeNS" select="'urn:customs.ru:CommonAggregateTypes:5.10.0'"/>
								</xsl:call-template>
							</RUScat_ru:CommunicationDetails>
						</xsl:if>
						<RUScat_ru:SigningDate>
							<xsl:value-of select="concat(string($var119_SigningDetails/ns1:SigningDate), 'T00:00:00Z')"/>
						</RUScat_ru:SigningDate>
					</RUDECLcat:SigningDetails>
					<xsl:for-each select="$var118_SignatoryPersonV2Details/ns2:IdentityDocV3Details">
						<RUDECLcat:SignatoryPersonIdentityDetails>
							<xsl:for-each select="ns3:IdentityDocKindCode">
								<RUScat_ru:IdentityCardCode>
									<xsl:value-of select="substring(string(.), '1', '7')"/>
								</RUScat_ru:IdentityCardCode>
							</xsl:for-each>
							<xsl:for-each select="ns3:DocKindName">
								<RUScat_ru:FullIdentityCardName>
									<xsl:value-of select="substring(string(.), '1', '250')"/>
								</RUScat_ru:FullIdentityCardName>
							</xsl:for-each>
							<xsl:for-each select="ns3:DocSeriesId">
								<RUScat_ru:IdentityCardSeries>
									<xsl:value-of select="substring(string(.), '1', '11')"/>
								</RUScat_ru:IdentityCardSeries>
							</xsl:for-each>
							<RUScat_ru:IdentityCardNumber>
								<xsl:value-of select="substring(string(ns3:DocId), '1', '25')"/>
							</RUScat_ru:IdentityCardNumber>
							<xsl:for-each select="ns3:DocCreationDate">
								<RUScat_ru:IdentityCardDate>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:IdentityCardDate>
							</xsl:for-each>
							<xsl:for-each select="ns3:DocValidityDate">
								<RUScat_ru:DocValidityDate>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:DocValidityDate>
							</xsl:for-each>
							<xsl:for-each select="ns3:AuthorityName">
								<RUScat_ru:OrganizationName>
									<xsl:value-of select="substring(string(.), '1', '150')"/>
								</RUScat_ru:OrganizationName>
							</xsl:for-each>
							<xsl:for-each select="ns3:DocKindName"/>
							<xsl:for-each select="ns3:AuthorityId">
								<RUScat_ru:AuthorityId>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:AuthorityId>
							</xsl:for-each>
							<RUScat_ru:CountryCode>
								<xsl:value-of select="string(ns3:UnifiedCountryCode)"/>
							</RUScat_ru:CountryCode>
						</RUDECLcat:SignatoryPersonIdentityDetails>
					</xsl:for-each>
					<xsl:for-each select="$var118_SignatoryPersonV2Details/ns1:QualificationCertificateId">
						<RUDECLcat:QualificationCertificate>
							<xsl:value-of select="string(.)"/>
						</RUDECLcat:QualificationCertificate>
					</xsl:for-each>
					<xsl:for-each select="$var118_SignatoryPersonV2Details/ns0:PowerOfAttorneyDetails">
						<RUDECLcat:PowerOfAttorneyDetails>
							<xsl:for-each select="ns3:DocName">
								<cat_ru:PrDocumentName>
									<xsl:value-of select="substring(string(.), '1', '250')"/>
								</cat_ru:PrDocumentName>
							</xsl:for-each>
							<xsl:for-each select="ns3:DocId">
								<cat_ru:PrDocumentNumber>
									<xsl:value-of select="string(.)"/>
								</cat_ru:PrDocumentNumber>
							</xsl:for-each>
							<xsl:for-each select="ns3:DocCreationDate">
								<cat_ru:PrDocumentDate>
									<xsl:value-of select="string(.)"/>
								</cat_ru:PrDocumentDate>
							</xsl:for-each>
							<xsl:for-each select="ns3:DocStartDate">
								<RUScat_ru:DocStartDate>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:DocStartDate>
							</xsl:for-each>
							<xsl:for-each select="ns3:DocValidityDate">
								<RUScat_ru:DocValidityDate>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:DocValidityDate>
							</xsl:for-each>
							<xsl:for-each select="ns3:DocKindCode">
								<RUScat_ru:DocKindCode>
									<xsl:value-of select="substring(string(.), '1', '5')"/>
								</RUScat_ru:DocKindCode>
							</xsl:for-each>
						</RUDECLcat:PowerOfAttorneyDetails>
					</xsl:for-each>
				</DTSout_CU:DTSout_CUFilledPerson>
			</xsl:for-each>
			<xsl:for-each select="$var1_CustomsValueDeclaration">
				<xsl:variable name="var124_DeclarantDetails" select="ns0:DeclarantDetails"/>
				<xsl:variable name="var125_UnifiedCountryCode" select="$var124_DeclarantDetails/ns3:UnifiedCountryCode"/>
				<DTSout_CU:DTSoutDeclarant>
					<xsl:for-each select="$var124_DeclarantDetails/ns3:SubjectName">
						<cat_ru:OrganizationName>
							<xsl:value-of select="substring(string(.), '1', '150')"/>
						</cat_ru:OrganizationName>
					</xsl:for-each>
					<xsl:for-each select="$var124_DeclarantDetails/ns3:SubjectBriefName">
						<cat_ru:ShortName>
							<xsl:value-of select="string(.)"/>
						</cat_ru:ShortName>
					</xsl:for-each>
					<xsl:variable name="var126_result">
						<xsl:for-each select="$var125_UnifiedCountryCode">
							<xsl:choose>
								<xsl:when test="string((string(.) = 'RU')) != 'false'">
									<xsl:choose>
										<xsl:when test="string(boolean($var124_DeclarantDetails/ns3:BusinessEntityId)) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:when>
								<xsl:when test="string(false()) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:variable name="var127_result">
						<xsl:for-each select="$var125_UnifiedCountryCode">
							<xsl:choose>
								<xsl:when test="string((string(.) = 'RU')) != 'false'">
									<xsl:choose>
										<xsl:when test="string(boolean($var124_DeclarantDetails/ns3:TaxpayerId)) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:when>
								<xsl:when test="string(false()) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:variable name="var128_result">
						<xsl:for-each select="$var125_UnifiedCountryCode">
							<xsl:choose>
								<xsl:when test="string((string(.) = 'RU')) != 'false'">
									<xsl:choose>
										<xsl:when test="string(boolean($var124_DeclarantDetails/ns3:TaxRegistrationReasonCode)) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:when>
								<xsl:when test="string(false()) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:if test="string(((boolean(string($var126_result)) or boolean(string($var127_result))) or boolean(string($var128_result)))) != 'false'">
						<cat_ru:RFOrganizationFeatures>
							<xsl:for-each select="$var125_UnifiedCountryCode">
								<xsl:variable name="var129_resultof_equal" select="(string(.) = 'RU')"/>
								<xsl:if test="string(((string($var129_resultof_equal) != 'false') and boolean($var124_DeclarantDetails/ns3:BusinessEntityId))) != 'false'">
									<xsl:variable name="var130_result">
										<xsl:if test="string((string($var129_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var124_DeclarantDetails/ns3:BusinessEntityId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:OGRN>
										<xsl:value-of select="substring($var130_result, '1', '15')"/>
									</cat_ru:OGRN>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var125_UnifiedCountryCode">
								<xsl:variable name="var131_resultof_equal" select="(string(.) = 'RU')"/>
								<xsl:if test="string(((string($var131_resultof_equal) != 'false') and boolean($var124_DeclarantDetails/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var132_result">
										<xsl:if test="string((string($var131_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var124_DeclarantDetails/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:INN>
										<xsl:value-of select="substring($var132_result, '1', '12')"/>
									</cat_ru:INN>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var125_UnifiedCountryCode">
								<xsl:variable name="var133_resultof_equal" select="(string(.) = 'RU')"/>
								<xsl:if test="string(((string($var133_resultof_equal) != 'false') and boolean($var124_DeclarantDetails/ns3:TaxRegistrationReasonCode))) != 'false'">
									<xsl:variable name="var134_result">
										<xsl:if test="string((string($var133_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var124_DeclarantDetails/ns3:TaxRegistrationReasonCode">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:KPP>
										<xsl:value-of select="substring($var134_result, '1', '9')"/>
									</cat_ru:KPP>
								</xsl:if>
							</xsl:for-each>
						</cat_ru:RFOrganizationFeatures>
					</xsl:if>
					<xsl:for-each select="$var125_UnifiedCountryCode">
						<xsl:variable name="var135_resultof_equal" select="(string(.) = 'KZ')"/>
						<xsl:if test="string(((string($var135_resultof_equal) != 'false') and boolean($var124_DeclarantDetails/ns3:TaxpayerId))) != 'false'">
							<xsl:variable name="var136_result">
								<xsl:if test="string((string($var135_resultof_equal) != 'false')) != 'false'">
									<xsl:for-each select="$var124_DeclarantDetails/ns3:TaxpayerId">
										<xsl:value-of select="string(.)"/>
									</xsl:for-each>
								</xsl:if>
							</xsl:variable>
							<cat_ru:RKOrganizationFeatures>
								<cat_ru:BIN>
									<xsl:value-of select="substring($var136_result, '1', '12')"/>
								</cat_ru:BIN>
							</cat_ru:RKOrganizationFeatures>
						</xsl:if>
					</xsl:for-each>
					<xsl:for-each select="$var125_UnifiedCountryCode">
						<xsl:variable name="var137_resultof_equal" select="(string(.) = 'BY')"/>
						<xsl:if test="string(((string($var137_resultof_equal) != 'false') and boolean($var124_DeclarantDetails/ns3:TaxpayerId))) != 'false'">
							<xsl:variable name="var138_result">
								<xsl:if test="string((string($var137_resultof_equal) != 'false')) != 'false'">
									<xsl:for-each select="$var124_DeclarantDetails/ns3:TaxpayerId">
										<xsl:value-of select="string(.)"/>
									</xsl:for-each>
								</xsl:if>
							</xsl:variable>
							<cat_ru:RBOrganizationFeatures>
								<cat_ru:UNP>
									<xsl:value-of select="substring($var138_result, '1', '9')"/>
								</cat_ru:UNP>
							</cat_ru:RBOrganizationFeatures>
						</xsl:if>
					</xsl:for-each>
					<xsl:for-each select="$var125_UnifiedCountryCode">
						<xsl:variable name="var139_resultof_equal" select="(string(.) = 'AM')"/>
						<xsl:if test="string(((string($var139_resultof_equal) != 'false') and boolean($var124_DeclarantDetails/ns3:TaxpayerId))) != 'false'">
							<xsl:variable name="var140_result">
								<xsl:if test="string((string($var139_resultof_equal) != 'false')) != 'false'">
									<xsl:for-each select="$var124_DeclarantDetails/ns3:TaxpayerId">
										<xsl:value-of select="string(.)"/>
									</xsl:for-each>
								</xsl:if>
							</xsl:variable>
							<cat_ru:RAOrganizationFeatures>
								<cat_ru:UNN>
									<xsl:value-of select="substring($var140_result, '1', '8')"/>
								</cat_ru:UNN>
							</cat_ru:RAOrganizationFeatures>
						</xsl:if>
					</xsl:for-each>
					<xsl:variable name="var141_result">
						<xsl:for-each select="$var125_UnifiedCountryCode">
							<xsl:choose>
								<xsl:when test="string((string(.) = 'KG')) != 'false'">
									<xsl:choose>
										<xsl:when test="string(boolean($var124_DeclarantDetails/ns3:BusinessEntityId)) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:when>
								<xsl:when test="string(false()) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:variable name="var142_result">
						<xsl:for-each select="$var125_UnifiedCountryCode">
							<xsl:choose>
								<xsl:when test="string((string(.) = 'KG')) != 'false'">
									<xsl:choose>
										<xsl:when test="string(boolean($var124_DeclarantDetails/ns3:TaxpayerId)) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:when>
								<xsl:when test="string(false()) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:if test="string((boolean(string($var141_result)) or boolean(string($var142_result)))) != 'false'">
						<cat_ru:KGOrganizationFeatures>
							<xsl:for-each select="$var125_UnifiedCountryCode">
								<xsl:variable name="var143_resultof_equal" select="(string(.) = 'KG')"/>
								<xsl:if test="string(((string($var143_resultof_equal) != 'false') and boolean($var124_DeclarantDetails/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var144_result">
										<xsl:if test="string((string($var143_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var124_DeclarantDetails/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:KGINN>
										<xsl:value-of select="substring($var144_result, '1', '14')"/>
									</cat_ru:KGINN>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var125_UnifiedCountryCode">
								<xsl:variable name="var145_resultof_equal" select="(string(.) = 'KG')"/>
								<xsl:if test="string(((string($var145_resultof_equal) != 'false') and boolean($var124_DeclarantDetails/ns3:BusinessEntityId))) != 'false'">
									<xsl:variable name="var146_result">
										<xsl:if test="string((string($var145_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var124_DeclarantDetails/ns3:BusinessEntityId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:KGOKPO>
										<xsl:value-of select="substring($var146_result, '1', '8')"/>
									</cat_ru:KGOKPO>
								</xsl:if>
							</xsl:for-each>
						</cat_ru:KGOrganizationFeatures>
					</xsl:if>
					<xsl:for-each select="$var125_UnifiedCountryCode">
						<RUScat_ru:CountryA2Code>
							<xsl:value-of select="string(.)"/>
						</RUScat_ru:CountryA2Code>
					</xsl:for-each>
					<xsl:for-each select="$var124_DeclarantDetails/ns3:BusinessEntityTypeCode">
						<RUScat_ru:BusinessEntityTypeCode>
							<RUScat_ru:UnifiedCode>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:UnifiedCode>
							<RUScat_ru:CodeListId>
								<xsl:value-of select="string(@codeListId)"/>
							</RUScat_ru:CodeListId>
						</RUScat_ru:BusinessEntityTypeCode>
					</xsl:for-each>
					<xsl:for-each select="$var124_DeclarantDetails/ns3:BusinessEntityTypeName">
						<RUScat_ru:BusinessEntityTypeName>
							<xsl:value-of select="string(.)"/>
						</RUScat_ru:BusinessEntityTypeName>
					</xsl:for-each>
					<xsl:for-each select="$var124_DeclarantDetails/ns1:CAUniqueCustomsNumberId">
						<xsl:variable name="var147_countryCode" select="@countryCode"/>
						<RUScat_ru:UITN>
							<RUScat_ru:UITNCode>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:UITNCode>
							<xsl:if test="string(boolean($var147_countryCode)) != 'false'">
								<RUScat_ru:CountryCode>
									<xsl:value-of select="string($var147_countryCode)"/>
								</RUScat_ru:CountryCode>
							</xsl:if>
						</RUScat_ru:UITN>
					</xsl:for-each>
					<xsl:for-each select="$var124_DeclarantDetails/ns1:PersonId">
						<RUScat_ru:PersonId>
							<xsl:value-of select="string(.)"/>
						</RUScat_ru:PersonId>
					</xsl:for-each>
					<xsl:for-each select="$var124_DeclarantDetails/ns2:IdentityDocV3Details">
						<RUScat_ru:IdentityCard>
							<xsl:for-each select="ns3:IdentityDocKindCode">
								<RUScat_ru:IdentityCardCode>
									<xsl:value-of select="substring(string(.), '1', '7')"/>
								</RUScat_ru:IdentityCardCode>
							</xsl:for-each>
							<xsl:for-each select="ns3:DocKindName">
								<RUScat_ru:FullIdentityCardName>
									<xsl:value-of select="substring(string(.), '1', '250')"/>
								</RUScat_ru:FullIdentityCardName>
							</xsl:for-each>
							<xsl:for-each select="ns3:DocSeriesId">
								<RUScat_ru:IdentityCardSeries>
									<xsl:value-of select="substring(string(.), '1', '11')"/>
								</RUScat_ru:IdentityCardSeries>
							</xsl:for-each>
							<RUScat_ru:IdentityCardNumber>
								<xsl:value-of select="substring(string(ns3:DocId), '1', '25')"/>
							</RUScat_ru:IdentityCardNumber>
							<xsl:for-each select="ns3:DocCreationDate">
								<RUScat_ru:IdentityCardDate>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:IdentityCardDate>
							</xsl:for-each>
							<xsl:for-each select="ns3:DocValidityDate">
								<RUScat_ru:DocValidityDate>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:DocValidityDate>
							</xsl:for-each>
							<xsl:for-each select="ns3:AuthorityName">
								<RUScat_ru:OrganizationName>
									<xsl:value-of select="substring(string(.), '1', '150')"/>
								</RUScat_ru:OrganizationName>
							</xsl:for-each>
							<xsl:for-each select="ns3:DocKindName"/>
							<xsl:for-each select="ns3:AuthorityId">
								<RUScat_ru:AuthorityId>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:AuthorityId>
							</xsl:for-each>
							<RUScat_ru:CountryCode>
								<xsl:value-of select="string(ns3:UnifiedCountryCode)"/>
							</RUScat_ru:CountryCode>
						</RUScat_ru:IdentityCard>
					</xsl:for-each>
					<xsl:for-each select="$var124_DeclarantDetails/ns2:SubjectAddressDetails">
						<RUScat_ru:SubjectAddressDetails>
							<xsl:for-each select="ns3:AddressKindCode">
								<RUScat_ru:AddressKindCode>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:AddressKindCode>
							</xsl:for-each>
							<xsl:for-each select="ns3:PostCode">
								<RUScat_ru:PostalCode>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:PostalCode>
							</xsl:for-each>
							<xsl:for-each select="ns3:UnifiedCountryCode">
								<RUScat_ru:CountryCode>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:CountryCode>
							</xsl:for-each>
							<xsl:for-each select="ns3:RegionName">
								<RUScat_ru:Region>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:Region>
							</xsl:for-each>
							<xsl:for-each select="ns3:DistrictName">
								<RUScat_ru:District>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:District>
							</xsl:for-each>
							<xsl:for-each select="ns3:CityName">
								<RUScat_ru:Town>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:Town>
							</xsl:for-each>
							<xsl:for-each select="ns3:SettlementName">
								<RUScat_ru:City>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:City>
							</xsl:for-each>
							<xsl:for-each select="ns3:StreetName">
								<RUScat_ru:StreetHouse>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:StreetHouse>
							</xsl:for-each>
							<xsl:for-each select="ns3:BuildingNumberId">
								<RUScat_ru:House>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:House>
							</xsl:for-each>
							<xsl:for-each select="ns3:RoomNumberId">
								<RUScat_ru:Room>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:Room>
							</xsl:for-each>
							<xsl:for-each select="ns3:TerritoryCode">
								<RUScat_ru:TerritoryCode>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:TerritoryCode>
							</xsl:for-each>
							<xsl:for-each select="ns3:PostOfficeBoxId">
								<RUScat_ru:PostOfficeBoxId>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:PostOfficeBoxId>
							</xsl:for-each>
						</RUScat_ru:SubjectAddressDetails>
					</xsl:for-each>
					<xsl:if test="string(boolean($var124_DeclarantDetails/ns2:CommunicationDetails)) != 'false'">
						<RUScat_ru:CommunicationDetails>
							<xsl:call-template name="transformCommunicationDetails">
								<xsl:with-param name="parent" select="$var124_DeclarantDetails"/>
								<xsl:with-param name="nodePrefix" select="'cat_ru'"/>
								<xsl:with-param name="nodeNS" select="'urn:customs.ru:CommonAggregateTypes:5.10.0'"/>
							</xsl:call-template>
						</RUScat_ru:CommunicationDetails>
					</xsl:if>
					<xsl:for-each select="$var124_DeclarantDetails/ns0:SubjectBranchDetails">
						<xsl:variable name="var171_cur" select="."/>
						<xsl:variable name="var148_UnifiedCountryCode" select="ns3:UnifiedCountryCode"/>
						<RUScat_ru:SubjectBranch>
							<xsl:for-each select="ns3:SubjectName">
								<cat_ru:OrganizationName>
									<xsl:value-of select="substring(string(.), '1', '150')"/>
								</cat_ru:OrganizationName>
							</xsl:for-each>
							<xsl:for-each select="ns3:SubjectBriefName">
								<cat_ru:ShortName>
									<xsl:value-of select="string(.)"/>
								</cat_ru:ShortName>
							</xsl:for-each>
							<xsl:variable name="var149_result">
								<xsl:for-each select="$var148_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var171_cur/ns3:BusinessEntityId)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:when>
										<xsl:when test="string(false()) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:for-each>
							</xsl:variable>
							<xsl:variable name="var150_result">
								<xsl:for-each select="$var148_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var171_cur/ns3:TaxpayerId)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:when>
										<xsl:when test="string(false()) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:for-each>
							</xsl:variable>
							<xsl:variable name="var151_result">
								<xsl:for-each select="$var148_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var171_cur/ns3:TaxRegistrationReasonCode)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:when>
										<xsl:when test="string(false()) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:for-each>
							</xsl:variable>
							<xsl:if test="string(((boolean(string($var149_result)) or boolean(string($var150_result))) or boolean(string($var151_result)))) != 'false'">
								<cat_ru:RFOrganizationFeatures>
									<xsl:for-each select="$var148_UnifiedCountryCode">
										<xsl:variable name="var152_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var152_resultof_equal) != 'false') and boolean($var171_cur/ns3:BusinessEntityId))) != 'false'">
											<xsl:variable name="var153_result">
												<xsl:if test="string((string($var152_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var171_cur/ns3:BusinessEntityId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:OGRN>
												<xsl:value-of select="substring($var153_result, '1', '15')"/>
											</cat_ru:OGRN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var148_UnifiedCountryCode">
										<xsl:variable name="var154_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var154_resultof_equal) != 'false') and boolean($var171_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var155_result">
												<xsl:if test="string((string($var154_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var171_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:INN>
												<xsl:value-of select="substring($var155_result, '1', '12')"/>
											</cat_ru:INN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var148_UnifiedCountryCode">
										<xsl:variable name="var156_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var156_resultof_equal) != 'false') and boolean($var171_cur/ns3:TaxRegistrationReasonCode))) != 'false'">
											<xsl:variable name="var157_result">
												<xsl:if test="string((string($var156_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var171_cur/ns3:TaxRegistrationReasonCode">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KPP>
												<xsl:value-of select="substring($var157_result, '1', '9')"/>
											</cat_ru:KPP>
										</xsl:if>
									</xsl:for-each>
								</cat_ru:RFOrganizationFeatures>
							</xsl:if>
							<xsl:for-each select="$var148_UnifiedCountryCode">
								<xsl:variable name="var158_resultof_equal" select="(string(.) = 'KZ')"/>
								<xsl:if test="string(((string($var158_resultof_equal) != 'false') and boolean($var171_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var159_result">
										<xsl:if test="string((string($var158_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var171_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RKOrganizationFeatures>
										<cat_ru:BIN>
											<xsl:value-of select="substring($var159_result, '1', '12')"/>
										</cat_ru:BIN>
									</cat_ru:RKOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var148_UnifiedCountryCode">
								<xsl:variable name="var160_resultof_equal" select="(string(.) = 'BY')"/>
								<xsl:if test="string(((string($var160_resultof_equal) != 'false') and boolean($var171_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var161_result">
										<xsl:if test="string((string($var160_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var171_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RBOrganizationFeatures>
										<cat_ru:UNP>
											<xsl:value-of select="substring($var161_result, '1', '9')"/>
										</cat_ru:UNP>
									</cat_ru:RBOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var148_UnifiedCountryCode">
								<xsl:variable name="var162_resultof_equal" select="(string(.) = 'AM')"/>
								<xsl:if test="string(((string($var162_resultof_equal) != 'false') and boolean($var171_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var163_result">
										<xsl:if test="string((string($var162_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var171_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RAOrganizationFeatures>
										<cat_ru:UNN>
											<xsl:value-of select="substring($var163_result, '1', '8')"/>
										</cat_ru:UNN>
									</cat_ru:RAOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:variable name="var164_result">
								<xsl:for-each select="$var148_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'KG')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var171_cur/ns3:BusinessEntityId)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:when>
										<xsl:when test="string(false()) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:for-each>
							</xsl:variable>
							<xsl:variable name="var165_result">
								<xsl:for-each select="$var148_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'KG')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var171_cur/ns3:TaxpayerId)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:when>
										<xsl:when test="string(false()) != 'false'">
											<xsl:value-of select="'1'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="''"/>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:for-each>
							</xsl:variable>
							<xsl:if test="string((boolean(string($var164_result)) or boolean(string($var165_result)))) != 'false'">
								<cat_ru:KGOrganizationFeatures>
									<xsl:for-each select="$var148_UnifiedCountryCode">
										<xsl:variable name="var166_resultof_equal" select="(string(.) = 'KG')"/>
										<xsl:if test="string(((string($var166_resultof_equal) != 'false') and boolean($var171_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var167_result">
												<xsl:if test="string((string($var166_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var171_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KGINN>
												<xsl:value-of select="substring($var167_result, '1', '14')"/>
											</cat_ru:KGINN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var148_UnifiedCountryCode">
										<xsl:variable name="var168_resultof_equal" select="(string(.) = 'KG')"/>
										<xsl:if test="string(((string($var168_resultof_equal) != 'false') and boolean($var171_cur/ns3:BusinessEntityId))) != 'false'">
											<xsl:variable name="var169_result">
												<xsl:if test="string((string($var168_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var171_cur/ns3:BusinessEntityId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KGOKPO>
												<xsl:value-of select="substring($var169_result, '1', '8')"/>
											</cat_ru:KGOKPO>
										</xsl:if>
									</xsl:for-each>
								</cat_ru:KGOrganizationFeatures>
							</xsl:if>
							<xsl:for-each select="$var148_UnifiedCountryCode">
								<RUScat_ru:CountryA2Code>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:CountryA2Code>
							</xsl:for-each>
							<xsl:for-each select="ns3:BusinessEntityTypeCode">
								<RUScat_ru:BusinessEntityTypeCode>
									<RUScat_ru:UnifiedCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:UnifiedCode>
									<RUScat_ru:CodeListId>
										<xsl:value-of select="string(@codeListId)"/>
									</RUScat_ru:CodeListId>
								</RUScat_ru:BusinessEntityTypeCode>
							</xsl:for-each>
							<xsl:for-each select="ns3:BusinessEntityTypeName">
								<RUScat_ru:BusinessEntityTypeName>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:BusinessEntityTypeName>
							</xsl:for-each>
							<xsl:for-each select="ns1:CAUniqueCustomsNumberId">
								<xsl:variable name="var170_countryCode" select="@countryCode"/>
								<RUScat_ru:UITN>
									<RUScat_ru:UITNCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:UITNCode>
									<xsl:if test="string(boolean($var170_countryCode)) != 'false'">
										<RUScat_ru:CountryCode>
											<xsl:value-of select="string($var170_countryCode)"/>
										</RUScat_ru:CountryCode>
									</xsl:if>
								</RUScat_ru:UITN>
							</xsl:for-each>
							<xsl:for-each select="ns2:SubjectAddressDetails">
								<RUScat_ru:SubjectAddressDetails>
									<xsl:for-each select="ns3:AddressKindCode">
										<RUScat_ru:AddressKindCode>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:AddressKindCode>
									</xsl:for-each>
									<xsl:for-each select="ns3:PostCode">
										<RUScat_ru:PostalCode>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:PostalCode>
									</xsl:for-each>
									<xsl:for-each select="ns3:UnifiedCountryCode">
										<RUScat_ru:CountryCode>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:CountryCode>
									</xsl:for-each>
									<xsl:for-each select="ns3:RegionName">
										<RUScat_ru:Region>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:Region>
									</xsl:for-each>
									<xsl:for-each select="ns3:DistrictName">
										<RUScat_ru:District>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:District>
									</xsl:for-each>
									<xsl:for-each select="ns3:CityName">
										<RUScat_ru:Town>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:Town>
									</xsl:for-each>
									<xsl:for-each select="ns3:SettlementName">
										<RUScat_ru:City>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:City>
									</xsl:for-each>
									<xsl:for-each select="ns3:StreetName">
										<RUScat_ru:StreetHouse>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:StreetHouse>
									</xsl:for-each>
									<xsl:for-each select="ns3:BuildingNumberId">
										<RUScat_ru:House>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:House>
									</xsl:for-each>
									<xsl:for-each select="ns3:RoomNumberId">
										<RUScat_ru:Room>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:Room>
									</xsl:for-each>
									<xsl:for-each select="ns3:TerritoryCode">
										<RUScat_ru:TerritoryCode>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:TerritoryCode>
									</xsl:for-each>
									<xsl:for-each select="ns3:PostOfficeBoxId">
										<RUScat_ru:PostOfficeBoxId>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:PostOfficeBoxId>
									</xsl:for-each>
								</RUScat_ru:SubjectAddressDetails>
							</xsl:for-each>
							<xsl:if test="string(boolean(ns2:CommunicationDetails)) != 'false'">
								<RUScat_ru:CommunicationDetails>
									<xsl:call-template name="transformCommunicationDetails">
										<xsl:with-param name="parent" select="."/>
										<xsl:with-param name="nodePrefix" select="'cat_ru'"/>
										<xsl:with-param name="nodeNS" select="'urn:customs.ru:CommonAggregateTypes:5.10.0'"/>
									</xsl:call-template>
								</RUScat_ru:CommunicationDetails>
							</xsl:if>
						</RUScat_ru:SubjectBranch>
					</xsl:for-each>
					<xsl:for-each select="$var124_DeclarantDetails/ns0:RegisterDocumentIdDetails">
						<RUDECLcat:AEORegistryIdDetails>
							<xsl:for-each select="ns3:UnifiedCountryCode">
								<catESAD_cu:CountryA2Code>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:CountryA2Code>
							</xsl:for-each>
							<catESAD_cu:DocId>
								<xsl:value-of select="string(ns1:RegistrationNumberId)"/>
							</catESAD_cu:DocId>
							<xsl:for-each select="ns1:AEORegistryKindCode">
								<catESAD_cu:AEORegistryKindCode>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:AEORegistryKindCode>
							</xsl:for-each>
							<xsl:for-each select="ns1:ReregistrationCode">
								<catESAD_cu:ReregistrationCode>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:ReregistrationCode>
							</xsl:for-each>
							<xsl:for-each select="ns3:DocKindCode">
								<catESAD_cu:DocKindCode>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:DocKindCode>
							</xsl:for-each>
						</RUDECLcat:AEORegistryIdDetails>
					</xsl:for-each>
				</DTSout_CU:DTSoutDeclarant>
			</xsl:for-each>
			<xsl:for-each select="$var1_CustomsValueDeclaration/ns0:DeliveryTermsDetails">
				<DTSout_CU:DeliveryTerms>
					<xsl:for-each select="ns1:DeliveryTermsCode">
						<cat_ru:DeliveryTermsStringCode>
							<xsl:value-of select="string(.)"/>
						</cat_ru:DeliveryTermsStringCode>
					</xsl:for-each>
					<xsl:for-each select="ns1:DeliveryKindCode">
						<cat_ru:DeliveryTermsRBCode>
							<xsl:value-of select="string(.)"/>
						</cat_ru:DeliveryTermsRBCode>
					</xsl:for-each>
					<xsl:for-each select="ns1:PlaceName">
						<cat_ru:TransferPlace>
							<xsl:value-of select="string(.)"/>
						</cat_ru:TransferPlace>
					</xsl:for-each>
				</DTSout_CU:DeliveryTerms>
			</xsl:for-each>
			<xsl:variable name="var172_result">
				<xsl:for-each select="$var1_CustomsValueDeclaration">
					<xsl:choose>
						<xsl:when test="string(boolean(ns0:CVDOtherMethodDetails)) != 'false'">
							<xsl:value-of select="'1'"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="''"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:for-each>
			</xsl:variable>
			<xsl:variable name="var174_result">
				<xsl:choose>
					<xsl:when test="string(boolean(string($var172_result))) != 'false'">
						<xsl:variable name="var173_result">
							<xsl:for-each select="$var1_CustomsValueDeclaration">
								<xsl:choose>
									<xsl:when test="string(boolean(ns0:CVDOtherMethodDetails)) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:value-of select="boolean(string($var173_result))"/>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="false()"/>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:variable>
			<xsl:if test="string((string($var174_result) != 'false')) != 'false'">
				<DTSout_CU:ReasonApplyMethod>
					<xsl:for-each select="$var1_CustomsValueDeclaration/ns0:CVDOtherMethodDetails/ns1:MethodReasonText">
						<xsl:call-template name="splitBy">
							<xsl:with-param name="nodeName" select="'ReasonDescription'"/>
							<xsl:with-param name="nodeNS" select="'urn:customs.ru:CUESADDTSCommonAggregateTypes:5.24.0'"/>
							<xsl:with-param name="nodePrefix" select="'cat_EDTS_cu'"/>
							<xsl:with-param name="text" select="."/>
							<xsl:with-param name="chunkSize" select="'250'"/>
						</xsl:call-template>
					</xsl:for-each>
				</DTSout_CU:ReasonApplyMethod>
			</xsl:if>
			<xsl:for-each select="$var1_CustomsValueDeclaration/ns0:CVDAdditionalInformationDetails">
				<DTSout_CU:AdditionalData>
					<cat_EDTS_cu:CVDAdditionalInformationKindCode>
						<xsl:value-of select="string(ns1:CVDAdditionalInformationKindCode)"/>
					</cat_EDTS_cu:CVDAdditionalInformationKindCode>
					<xsl:for-each select="ns3:DescriptionText">
						<xsl:call-template name="splitBy">
							<xsl:with-param name="nodeName" select="'AdditionalInformation'"/>
							<xsl:with-param name="nodeNS" select="'urn:customs.ru:CUESADDTSCommonAggregateTypes:5.24.0'"/>
							<xsl:with-param name="nodePrefix" select="'cat_EDTS_cu'"/>
							<xsl:with-param name="text" select="."/>
							<xsl:with-param name="chunkSize" select="'250'"/>
						</xsl:call-template>
					</xsl:for-each>
					<xsl:for-each select="ns0:CustomsDocIdDetails">
						<cat_EDTS_cu:CustomsDocIdDetails>
							<cat_ru:CustomsCode>
								<xsl:value-of select="string(ns3:CustomsOfficeCode)"/>
							</cat_ru:CustomsCode>
							<cat_ru:RegistrationDate>
								<xsl:value-of select="string(ns3:DocCreationDate)"/>
							</cat_ru:RegistrationDate>
							<cat_ru:GTDNumber>
								<xsl:value-of select="string(ns1:CustomsDocumentId)"/>
							</cat_ru:GTDNumber>
							<xsl:for-each select="ns1:CustomsDocumentOrdinalId">
								<cat_EDTS_cu:Code>
									<xsl:value-of select="string(.)"/>
								</cat_EDTS_cu:Code>
							</xsl:for-each>
						</cat_EDTS_cu:CustomsDocIdDetails>
					</xsl:for-each>
					<xsl:for-each select="ns1:DTConsignmentItemOrdinal">
						<cat_EDTS_cu:DTConsignmentItemOrdinal>
							<xsl:value-of select="string(floor(number(string(.))))"/>
						</cat_EDTS_cu:DTConsignmentItemOrdinal>
					</xsl:for-each>
				</DTSout_CU:AdditionalData>
			</xsl:for-each>
		</DTSout_CU:DTSout_CU>
	</xsl:template>
	<xsl:template name="splitBy">
		<xsl:param name="nodeName"/>
		<xsl:param name="nodeNS"/>
		<xsl:param name="nodePrefix"/>
		<xsl:param name="text"/>
		<xsl:param name="chunkSize"/>
		<xsl:choose>
			<xsl:when test="string-length($text) &gt; number($chunkSize)">
				<xsl:element name="{$nodePrefix}:{$nodeName}" namespace="{$nodeNS}">
					<xsl:value-of select="substring($text,1,number($chunkSize))"/>
				</xsl:element>
				<xsl:variable name="restChunk" select="substring($text,number($chunkSize) + 1)"/>
				<xsl:choose>
					<xsl:when test="string-length($restChunk) &lt;= number($chunkSize)">
						<xsl:element name="{$nodePrefix}:{$nodeName}" namespace="{$nodeNS}">
							<xsl:value-of select="$restChunk"/>
						</xsl:element>
					</xsl:when>
					<xsl:otherwise>
						<xsl:call-template name="splitBy">
							<xsl:with-param name="nodeName" select="$nodeName"/>
							<xsl:with-param name="nodeNS" select="$nodeNS"/>
							<xsl:with-param name="nodePrefix" select="$nodePrefix"/>
							<xsl:with-param name="text" select="$restChunk"/>
							<xsl:with-param name="chunkSize" select="$chunkSize"/>
						</xsl:call-template>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:when>
			<xsl:otherwise>
				<xsl:element name="{$nodePrefix}:{$nodeName}" namespace="{$nodeNS}">
					<xsl:value-of select="$text"/>
				</xsl:element>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template name="transformCommunicationDetails">
		<xsl:param name="parent"/>
		<xsl:param name="nodePrefix"/>
		<xsl:param name="nodeNS"/>
		<xsl:variable name="detailsList">
			<details>
				<details code="TE" name="телефон" nodeName="Phone" single="0"/>
				<details code="FX" name="факс" nodeName="Fax" single="1"/>
				<details code="TL" name="телекс" nodeName="Telex" single="1"/>
				<details code="EM" name="e-mail" nodeName="E_mail" single="0"/>
			</details>
		</xsl:variable>
		<xsl:for-each select="$detailsList/details/*">
			<xsl:variable name="nodeDetails" select="."/>
			<xsl:variable name="code" select="$nodeDetails/@code"/>
			<xsl:variable name="name" select="$nodeDetails/@name"/>
			<xsl:variable name="nodeName" select="$nodeDetails/@nodeName"/>
			<xsl:choose>
				<xsl:when test="$nodeDetails/@single != '1'">
					<xsl:for-each select="$parent/*[local-name() = 'CommunicationDetails'][(*[local-name() = 'CommunicationChannelCode'] = $code) or (*[local-name() = 'CommunicationChannelName'] = $name)]">
						<xsl:for-each select="*[local-name() = 'CommunicationChannelId']">
							<xsl:choose>
								<xsl:when test="$nodeName = 'E_mail'">
									<xsl:call-template name="splitBy">
										<xsl:with-param name="nodeName" select="$nodeName"/>
										<xsl:with-param name="nodeNS" select="$nodeNS"/>
										<xsl:with-param name="nodePrefix" select="$nodePrefix"/>
										<xsl:with-param name="text" select="."/>
										<xsl:with-param name="chunkSize" select="50"/>
									</xsl:call-template>
								</xsl:when>
								<xsl:otherwise>
									<xsl:call-template name="splitBy">
										<xsl:with-param name="nodeName" select="$nodeName"/>
										<xsl:with-param name="nodeNS" select="$nodeNS"/>
										<xsl:with-param name="nodePrefix" select="$nodePrefix"/>
										<xsl:with-param name="text" select="."/>
										<xsl:with-param name="chunkSize" select="24"/>
									</xsl:call-template>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:for-each>
					<xsl:if test="$nodeDetails/@code = 'TE'">
						<xsl:for-each select="$parent/*[local-name() = 'CommunicationDetails'][not(*[local-name() = 'CommunicationChannelCode']) and not(*[local-name() = 'CommunicationChannelName'])]">
							<xsl:for-each select="*[local-name() = 'CommunicationChannelId']">
								<xsl:choose>
									<xsl:when test="$nodeName = 'E_mail'">
										<xsl:call-template name="splitBy">
											<xsl:with-param name="nodeName" select="$nodeName"/>
											<xsl:with-param name="nodeNS" select="$nodeNS"/>
											<xsl:with-param name="nodePrefix" select="$nodePrefix"/>
											<xsl:with-param name="text" select="."/>
											<xsl:with-param name="chunkSize" select="50"/>
										</xsl:call-template>
									</xsl:when>
									<xsl:otherwise>
										<xsl:call-template name="splitBy">
											<xsl:with-param name="nodeName" select="$nodeName"/>
											<xsl:with-param name="nodeNS" select="$nodeNS"/>
											<xsl:with-param name="nodePrefix" select="$nodePrefix"/>
											<xsl:with-param name="text" select="."/>
											<xsl:with-param name="chunkSize" select="24"/>
										</xsl:call-template>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:for-each>
					</xsl:if>
				</xsl:when>
				<xsl:otherwise>
					<xsl:if test="$parent/*[local-name() = 'CommunicationDetails'][(*[local-name() = 'CommunicationChannelCode'] = $code) or (*[local-name() = 'CommunicationChannelName'] = $name)]">
						<xsl:element name="{$nodePrefix}:{$nodeName}" namespace="{$nodeNS}">
							<xsl:value-of select="substring($parent/*[local-name() = 'CommunicationDetails'][(*[local-name() = 'CommunicationChannelCode'] = $code) or (*[local-name() = 'CommunicationChannelName'] = $name)]/*[local-name() = 'CommunicationChannelId'],1,24)"/>
						</xsl:element>
					</xsl:if>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:for-each>
	</xsl:template>
	<xsl:template name="FormatNumber">
		<xsl:param name="number"/>
		<xsl:param name="format"/>
		<xsl:value-of select="format-number($number, $format)"/>
	</xsl:template>
	<xsl:template name="Power">
		<xsl:param name="degree"/>
		<xsl:param name="number" select="1"/>
		<xsl:choose>
			<xsl:when test="$degree &gt; 0">
				<xsl:choose>
					<xsl:when test="$degree &gt; 1">
						<xsl:call-template name="Power">
							<xsl:with-param name="degree" select="$degree - 1"/>
							<xsl:with-param name="number" select="concat($number,'0')"/>
						</xsl:call-template>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="concat($number,'0')"/>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="1"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<xsl:template name="ConcatBy">
		<xsl:param name="nodeParent"/>
		<xsl:param name="nodeName"/>
		<xsl:param name="chunkSize"/>
		<xsl:variable name="ConcatStr">
			<xsl:apply-templates select="$nodeParent/*[local-name()=$nodeName]"/>
		</xsl:variable>
		<xsl:value-of select="substring($ConcatStr,1,$chunkSize)"/>
	</xsl:template>
</xsl:stylesheet>
