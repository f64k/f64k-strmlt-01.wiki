<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" 
	xmlns:ns0="urn:EEC:M:CA:ComplexDataObjects:v1.8.1" 
	xmlns:ns1="urn:EEC:M:CA:SimpleDataObjects:v1.8.1" 
	xmlns:ns2="urn:EEC:M:ComplexDataObjects:v0.4.14" 
	xmlns:ns3="urn:EEC:M:SimpleDataObjects:v0.4.14" 
	xmlns:ns4="urn:EEC:R:055:GoodsDeclaration:v1.0.0" 
	exclude-result-prefixes="xs ns0 ns1 ns2 ns3 ns4">
	<xsl:output method="xml" encoding="UTF-8" indent="yes"/>
	<xsl:template match="/">
		<xsl:variable name="var1_GoodsDeclaration" select="ns4:GoodsDeclaration"/>
		<KDTout:KDTout_CU xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" 
			xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" 
			xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.24.0" 
			xmlns:RUDECLcat="urn:customs.ru:RUDeclCommonAggregateTypesCust:5.24.0" 
			xmlns:KDTout="urn:customs.ru:Information:CustomsDocuments:KDTout_CU:5.24.0" >
			<xsl:attribute name="DocumentModeID">1006111E</xsl:attribute>
			<xsl:for-each select="$var1_GoodsDeclaration">
				<cat_ru:DocumentID>
					<xsl:value-of select="string(ns3:EDocId)"/>
				</cat_ru:DocumentID>
			</xsl:for-each>
			<xsl:for-each select="$var1_GoodsDeclaration/ns3:EDocRefId">
				<cat_ru:RefDocumentID>
					<xsl:value-of select="string(.)"/>
				</cat_ru:RefDocumentID>
			</xsl:for-each>
			<KDTout:EECEDocHeaderAddInfo>
				<xsl:for-each select="$var1_GoodsDeclaration">
					<RUScat_ru:EDocCode>
						<xsl:value-of select="string(ns3:EDocCode)"/>
					</RUScat_ru:EDocCode>
				</xsl:for-each>
				<xsl:for-each select="$var1_GoodsDeclaration">
					<RUScat_ru:EDocDateTime>
						<xsl:value-of select="string(ns3:EDocDateTime)"/>
					</RUScat_ru:EDocDateTime>
				</xsl:for-each>
			</KDTout:EECEDocHeaderAddInfo>
			<xsl:for-each select="$var1_GoodsDeclaration">
				<KDTout:KDTNumber>
					<xsl:value-of select="string(number(substring(string(floor(number(string(ns3:ObjectOrdinal)))), '1', '2')))"/>
				</KDTout:KDTNumber>
			</xsl:for-each>
			<xsl:for-each select="$var1_GoodsDeclaration">
				<KDTout:CustomsProcedure>
					<xsl:value-of select="string(ns1:DeclarationKindCode)"/>
				</KDTout:CustomsProcedure>
			</xsl:for-each>
			<xsl:for-each select="$var1_GoodsDeclaration/ns1:CustomsProcedureCode">
				<KDTout:CustomsModeCode>
					<xsl:value-of select="string(.)"/>
				</KDTout:CustomsModeCode>
			</xsl:for-each>
			<xsl:for-each select="$var1_GoodsDeclaration/ns1:DeclarationFeatureCode">
				<KDTout:DeclarationKind>
					<xsl:value-of select="string(.)"/>
				</KDTout:DeclarationKind>
			</xsl:for-each>
			<xsl:for-each select="$var1_GoodsDeclaration/ns1:SubsoilUserCode">
				<KDTout:SubsoilSign>
					<xsl:value-of select="string(.)"/>
				</KDTout:SubsoilSign>
			</xsl:for-each>
			<xsl:for-each select="$var1_GoodsDeclaration">
				<KDTout:ElectronicDocumentSign>
					<xsl:value-of select="string(ns1:EDocIndicatorCode)"/>
				</KDTout:ElectronicDocumentSign>
			</xsl:for-each>
			<xsl:for-each select="$var1_GoodsDeclaration/ns1:DocUsageCode">
				<KDTout:DocUsageCode>
					<xsl:value-of select="string(.)"/>
				</KDTout:DocUsageCode>
			</xsl:for-each>
			<xsl:for-each select="$var1_GoodsDeclaration/ns1:InternalDocId">
				<KDTout:RegNumberDoc>
					<xsl:value-of select="string(.)"/>
				</KDTout:RegNumberDoc>
			</xsl:for-each>
			<!--xsl:for-each select="$var1_GoodsDeclaration">
				<KDTout:ExecutionDate>
					<xsl:value-of select="substring(string(ns3:EDocDateTime), '1', '10')"/>
				</KDTout:ExecutionDate>
			</xsl:for-each-->
			<xsl:for-each select="$var1_GoodsDeclaration/ns1:SecurityLabelId">
				<KDTout:SecurityLabelCode>
					<xsl:value-of select="string(.)"/>
				</KDTout:SecurityLabelCode>
			</xsl:for-each>
			<xsl:for-each select="$var1_GoodsDeclaration">
				<xsl:variable name="var380_cur" select="."/>
				<xsl:variable name="var2_GDCGoodsShipmentDetails" select="ns0:GDCGoodsShipmentDetails"/>
				<xsl:variable name="var3_TransactionNatureDetails" select="$var2_GDCGoodsShipmentDetails/ns0:TransactionNatureDetails"/>
				<xsl:variable name="var4_TradeCountryDetails" select="$var2_GDCGoodsShipmentDetails/ns0:TradeCountryDetails"/>
				<xsl:variable name="var4.1_DeliveryTermsDetails" select="$var2_GDCGoodsShipmentDetails/ns0:DeliveryTermsDetails"/>
				<xsl:variable name="var5_InvoiceValueDetails" select="$var2_GDCGoodsShipmentDetails/ns0:InvoiceValueDetails"/>
				<xsl:variable name="var6_OriginCountryDetails" select="$var2_GDCGoodsShipmentDetails/ns0:OriginCountryDetails"/>
				<xsl:variable name="var7_CustomsValueAmount" select="$var2_GDCGoodsShipmentDetails/ns1:CustomsValueAmount"/>
				<xsl:variable name="var7.1_CustomsValuePreviousAmount" select="$var2_GDCGoodsShipmentDetails/ns1:CustomsValuePreviousAmount"/>
				<xsl:variable name="var9_GDCFactPaymentDetails" select="$var2_GDCGoodsShipmentDetails/ns0:GDCFactPaymentDetails"/>
				<xsl:variable name="var10_DefferedPaymentDetails" select="$var2_GDCGoodsShipmentDetails/ns0:DefferedPaymentDetails"/>
				<xsl:variable name="var_CAValueAmount" select="$var2_GDCGoodsShipmentDetails/ns1:CAValueAmount"/>
				<xsl:variable name="var3_ExchangeRate" select="$var2_GDCGoodsShipmentDetails/ns1:ExchangeRate"/>
				<KDTout:KDToutGoodsShipment>
					<xsl:for-each select="$var6_OriginCountryDetails/ns1:ShortCountryName">
						<catESAD_cu:OriginCountryName>
							<xsl:value-of select="string(.)"/>
						</catESAD_cu:OriginCountryName>
					</xsl:for-each>
					<xsl:for-each select="$var6_OriginCountryDetails">
						<catESAD_cu:OriginCountryCode>
							<xsl:value-of select="string(ns1:CACountryCode)"/>
						</catESAD_cu:OriginCountryCode>
					</xsl:for-each>
					<xsl:for-each select="$var6_OriginCountryDetails/ns3:TerritoryCode">
						<catESAD_cu:RBOriginCountryCode>
							<xsl:value-of select="substring(string(.), '1', '3')"/>
						</catESAD_cu:RBOriginCountryCode>
					</xsl:for-each>
					<xsl:for-each select="ns1:LoadingListsQuantity">
						<catESAD_cu:SpecificationNumber>
							<xsl:value-of select="string(floor(number(string(.))))"/>
						</catESAD_cu:SpecificationNumber>
					</xsl:for-each>
					<xsl:for-each select="ns1:LoadingListsPageQuantity">
						<catESAD_cu:SpecificationListNumber>
							<xsl:value-of select="string(floor(number(string(.))))"/>
						</catESAD_cu:SpecificationListNumber>
					</xsl:for-each>
					<xsl:for-each select="ns1:GoodsQuantity">
						<catESAD_cu:TotalGoodsNumber>
							<xsl:value-of select="string(number(substring(string(floor(number(string(.)))), '1', '3')))"/>
						</catESAD_cu:TotalGoodsNumber>
					</xsl:for-each>
					<xsl:for-each select="ns1:CargoQuantity">
						<catESAD_cu:TotalPackageNumber>
							<xsl:value-of select="string(floor(number(string(.))))"/>
						</catESAD_cu:TotalPackageNumber>
					</xsl:for-each>
					<xsl:for-each select="ns3:PageQuantity">
						<catESAD_cu:TotalSheetNumber>
							<xsl:value-of select="string(number(substring(string(floor(number(string(.)))), '1', '3')))"/>
						</catESAD_cu:TotalSheetNumber>
					</xsl:for-each>
					<xsl:for-each select="$var7_CustomsValueAmount">
						<catESAD_cu:TotalCustCost>
							<xsl:value-of select="string(number(string(.)))"/>
						</catESAD_cu:TotalCustCost>
					</xsl:for-each>
					<xsl:for-each select="$var2_GDCGoodsShipmentDetails/ns1:TotalCustomsValueAmount">
						<catESAD_cu:TotalCustomsValueAmount>
							<xsl:value-of select="string(number(string(.)))"/>
						</catESAD_cu:TotalCustomsValueAmount>
					</xsl:for-each>
					<xsl:for-each select="$var7_CustomsValueAmount">
						<catESAD_cu:CustCostCurrencyCode>
							<xsl:value-of select="string(@currencyCode)"/>
						</catESAD_cu:CustCostCurrencyCode>
					</xsl:for-each>
					<xsl:for-each select="ns1:GDCGoodsQuantity">
						<KDTout:KTDoutTotalGoodsNumber>
							<xsl:value-of select="string(number(substring(string(floor(number(string(.)))), '1', '3')))"/>
						</KDTout:KTDoutTotalGoodsNumber>
					</xsl:for-each>
					<xsl:for-each select="$var7.1_CustomsValuePreviousAmount">
						<KDTout:PreviousTotalCustomsAmount>
							<xsl:value-of select="string(number(string(.)))"/>
						</KDTout:PreviousTotalCustomsAmount>
					</xsl:for-each>
					<xsl:for-each select="$var2_GDCGoodsShipmentDetails/ns0:ConsignorDetails">
						<xsl:variable name="var56_cur" select="."/>
						<xsl:variable name="var8_UnifiedCountryCode" select="ns3:UnifiedCountryCode"/>
						<KDTout:KTDoutConsignor>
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
							<xsl:variable name="var9_result">
								<xsl:for-each select="$var8_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var56_cur/ns3:BusinessEntityId)) != 'false'">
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
								<xsl:for-each select="$var8_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var56_cur/ns3:TaxpayerId)) != 'false'">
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
							<xsl:variable name="var11_result">
								<xsl:for-each select="$var8_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var56_cur/ns3:TaxRegistrationReasonCode)) != 'false'">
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
							<xsl:if test="string(((boolean(string($var9_result)) or boolean(string($var10_result))) or boolean(string($var11_result)))) != 'false'">
								<cat_ru:RFOrganizationFeatures>
									<xsl:for-each select="$var8_UnifiedCountryCode">
										<xsl:variable name="var12_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var12_resultof_equal) != 'false') and boolean($var56_cur/ns3:BusinessEntityId))) != 'false'">
											<xsl:variable name="var13_result">
												<xsl:if test="string((string($var12_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var56_cur/ns3:BusinessEntityId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:OGRN>
												<xsl:value-of select="substring($var13_result, '1', '15')"/>
											</cat_ru:OGRN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var8_UnifiedCountryCode">
										<xsl:variable name="var14_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var14_resultof_equal) != 'false') and boolean($var56_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var15_result">
												<xsl:if test="string((string($var14_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var56_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:INN>
												<xsl:value-of select="substring($var15_result, '1', '12')"/>
											</cat_ru:INN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var8_UnifiedCountryCode">
										<xsl:variable name="var16_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var16_resultof_equal) != 'false') and boolean($var56_cur/ns3:TaxRegistrationReasonCode))) != 'false'">
											<xsl:variable name="var17_result">
												<xsl:if test="string((string($var16_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var56_cur/ns3:TaxRegistrationReasonCode">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KPP>
												<xsl:value-of select="substring($var17_result, '1', '9')"/>
											</cat_ru:KPP>
										</xsl:if>
									</xsl:for-each>
								</cat_ru:RFOrganizationFeatures>
							</xsl:if>
							<xsl:for-each select="$var8_UnifiedCountryCode">
								<xsl:variable name="var18_resultof_equal" select="(string(.) = 'KZ')"/>
								<xsl:if test="string(((string($var18_resultof_equal) != 'false') and boolean($var56_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var19_result">
										<xsl:if test="string((string($var18_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var56_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RKOrganizationFeatures>
										<cat_ru:BIN>
											<xsl:value-of select="substring($var19_result, '1', '12')"/>
										</cat_ru:BIN>
									</cat_ru:RKOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var8_UnifiedCountryCode">
								<xsl:variable name="var20_resultof_equal" select="(string(.) = 'BY')"/>
								<xsl:if test="string(((string($var20_resultof_equal) != 'false') and boolean($var56_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var21_result">
										<xsl:if test="string((string($var20_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var56_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RBOrganizationFeatures>
										<cat_ru:UNP>
											<xsl:value-of select="substring($var21_result, '1', '9')"/>
										</cat_ru:UNP>
									</cat_ru:RBOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var8_UnifiedCountryCode">
								<xsl:variable name="var22_resultof_equal" select="(string(.) = 'AM')"/>
								<xsl:if test="string(((string($var22_resultof_equal) != 'false') and boolean($var56_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var23_result">
										<xsl:if test="string((string($var22_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var56_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RAOrganizationFeatures>
										<cat_ru:UNN>
											<xsl:value-of select="substring($var23_result, '1', '8')"/>
										</cat_ru:UNN>
									</cat_ru:RAOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:variable name="var24_result">
								<xsl:for-each select="$var8_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'KG')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var56_cur/ns3:BusinessEntityId)) != 'false'">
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
							<xsl:variable name="var25_result">
								<xsl:for-each select="$var8_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'KG')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var56_cur/ns3:TaxpayerId)) != 'false'">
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
							<xsl:if test="string((boolean(string($var24_result)) or boolean(string($var25_result)))) != 'false'">
								<cat_ru:KGOrganizationFeatures>
									<xsl:for-each select="$var8_UnifiedCountryCode">
										<xsl:variable name="var26_resultof_equal" select="(string(.) = 'KG')"/>
										<xsl:if test="string(((string($var26_resultof_equal) != 'false') and boolean($var56_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var27_result">
												<xsl:if test="string((string($var26_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var56_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KGINN>
												<xsl:value-of select="substring($var27_result, '1', '14')"/>
											</cat_ru:KGINN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var8_UnifiedCountryCode">
										<xsl:variable name="var28_resultof_equal" select="(string(.) = 'KG')"/>
										<xsl:if test="string(((string($var28_resultof_equal) != 'false') and boolean($var56_cur/ns3:BusinessEntityId))) != 'false'">
											<xsl:variable name="var29_result">
												<xsl:if test="string((string($var28_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var56_cur/ns3:BusinessEntityId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KGOKPO>
												<xsl:value-of select="substring($var29_result, '1', '8')"/>
											</cat_ru:KGOKPO>
										</xsl:if>
									</xsl:for-each>
								</cat_ru:KGOrganizationFeatures>
							</xsl:if>
							<xsl:for-each select="$var8_UnifiedCountryCode">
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
								<xsl:variable name="var30_countryCode" select="@countryCode"/>
								<RUScat_ru:UITN>
									<RUScat_ru:UITNCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:UITNCode>
									<xsl:if test="string(boolean($var30_countryCode)) != 'false'">
										<RUScat_ru:CountryCode>
											<xsl:value-of select="string($var30_countryCode)"/>
										</RUScat_ru:CountryCode>
									</xsl:if>
								</RUScat_ru:UITN>
							</xsl:for-each>
							<xsl:for-each select="ns1:PersonId">
								<RUScat_ru:PersonId>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:PersonId>
							</xsl:for-each>
							<xsl:for-each select="ns2:IdentityDocV3Details">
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
							<xsl:for-each select="ns0:SubjectBranchDetails">
								<xsl:variable name="var54_cur" select="."/>
								<xsl:variable name="var31_UnifiedCountryCode" select="ns3:UnifiedCountryCode"/>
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
									<xsl:variable name="var32_result">
										<xsl:for-each select="$var31_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'RU')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var54_cur/ns3:BusinessEntityId)) != 'false'">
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
														<xsl:when test="string(boolean($var54_cur/ns3:TaxpayerId)) != 'false'">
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
														<xsl:when test="string(boolean($var54_cur/ns3:TaxRegistrationReasonCode)) != 'false'">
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
												<xsl:if test="string(((string($var35_resultof_equal) != 'false') and boolean($var54_cur/ns3:BusinessEntityId))) != 'false'">
													<xsl:variable name="var36_result">
														<xsl:if test="string((string($var35_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var54_cur/ns3:BusinessEntityId">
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
												<xsl:if test="string(((string($var37_resultof_equal) != 'false') and boolean($var54_cur/ns3:TaxpayerId))) != 'false'">
													<xsl:variable name="var38_result">
														<xsl:if test="string((string($var37_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var54_cur/ns3:TaxpayerId">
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
												<xsl:if test="string(((string($var39_resultof_equal) != 'false') and boolean($var54_cur/ns3:TaxRegistrationReasonCode))) != 'false'">
													<xsl:variable name="var40_result">
														<xsl:if test="string((string($var39_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var54_cur/ns3:TaxRegistrationReasonCode">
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
										<xsl:if test="string(((string($var41_resultof_equal) != 'false') and boolean($var54_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var42_result">
												<xsl:if test="string((string($var41_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var54_cur/ns3:TaxpayerId">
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
										<xsl:if test="string(((string($var43_resultof_equal) != 'false') and boolean($var54_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var44_result">
												<xsl:if test="string((string($var43_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var54_cur/ns3:TaxpayerId">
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
										<xsl:if test="string(((string($var45_resultof_equal) != 'false') and boolean($var54_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var46_result">
												<xsl:if test="string((string($var45_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var54_cur/ns3:TaxpayerId">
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
														<xsl:when test="string(boolean($var54_cur/ns3:BusinessEntityId)) != 'false'">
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
														<xsl:when test="string(boolean($var54_cur/ns3:TaxpayerId)) != 'false'">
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
												<xsl:if test="string(((string($var49_resultof_equal) != 'false') and boolean($var54_cur/ns3:TaxpayerId))) != 'false'">
													<xsl:variable name="var50_result">
														<xsl:if test="string((string($var49_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var54_cur/ns3:TaxpayerId">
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
												<xsl:if test="string(((string($var51_resultof_equal) != 'false') and boolean($var54_cur/ns3:BusinessEntityId))) != 'false'">
													<xsl:variable name="var52_result">
														<xsl:if test="string((string($var51_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var54_cur/ns3:BusinessEntityId">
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
							<xsl:for-each select="ns1:EqualIndicator">
								<xsl:variable name="var55_resultof_cast" select="string(.)"/>
								<RUDECLcat:EqualIndicator>
									<xsl:value-of select="string(((normalize-space($var55_resultof_cast) = 'true') or (normalize-space($var55_resultof_cast) = '1')))"/>
								</RUDECLcat:EqualIndicator>
							</xsl:for-each>
							<xsl:for-each select="ns1:ExchangePostOfficeCode">
								<RUDECLcat:ExchangePostOfficeCode>
									<xsl:value-of select="string(.)"/>
								</RUDECLcat:ExchangePostOfficeCode>
							</xsl:for-each>
							<xsl:for-each select="ns1:SubjectAdditionalCode">
								<RUDECLcat:SubjectAdditionalCode>
									<xsl:value-of select="string(.)"/>
								</RUDECLcat:SubjectAdditionalCode>
							</xsl:for-each>
						</KDTout:KTDoutConsignor>
					</xsl:for-each>
					<xsl:for-each select="$var2_GDCGoodsShipmentDetails/ns0:ConsigneeDetails">
						<xsl:variable name="var105_cur" select="."/>
						<xsl:variable name="var57_UnifiedCountryCode" select="ns3:UnifiedCountryCode"/>
						<KDTout:KTDoutConsignee>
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
							<xsl:variable name="var58_result">
								<xsl:for-each select="$var57_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var105_cur/ns3:BusinessEntityId)) != 'false'">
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
							<xsl:variable name="var59_result">
								<xsl:for-each select="$var57_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var105_cur/ns3:TaxpayerId)) != 'false'">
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
							<xsl:variable name="var60_result">
								<xsl:for-each select="$var57_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var105_cur/ns3:TaxRegistrationReasonCode)) != 'false'">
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
							<xsl:if test="string(((boolean(string($var58_result)) or boolean(string($var59_result))) or boolean(string($var60_result)))) != 'false'">
								<cat_ru:RFOrganizationFeatures>
									<xsl:for-each select="$var57_UnifiedCountryCode">
										<xsl:variable name="var61_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var61_resultof_equal) != 'false') and boolean($var105_cur/ns3:BusinessEntityId))) != 'false'">
											<xsl:variable name="var62_result">
												<xsl:if test="string((string($var61_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var105_cur/ns3:BusinessEntityId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:OGRN>
												<xsl:value-of select="substring($var62_result, '1', '15')"/>
											</cat_ru:OGRN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var57_UnifiedCountryCode">
										<xsl:variable name="var63_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var63_resultof_equal) != 'false') and boolean($var105_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var64_result">
												<xsl:if test="string((string($var63_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var105_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:INN>
												<xsl:value-of select="substring($var64_result, '1', '12')"/>
											</cat_ru:INN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var57_UnifiedCountryCode">
										<xsl:variable name="var65_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var65_resultof_equal) != 'false') and boolean($var105_cur/ns3:TaxRegistrationReasonCode))) != 'false'">
											<xsl:variable name="var66_result">
												<xsl:if test="string((string($var65_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var105_cur/ns3:TaxRegistrationReasonCode">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KPP>
												<xsl:value-of select="substring($var66_result, '1', '9')"/>
											</cat_ru:KPP>
										</xsl:if>
									</xsl:for-each>
								</cat_ru:RFOrganizationFeatures>
							</xsl:if>
							<xsl:for-each select="$var57_UnifiedCountryCode">
								<xsl:variable name="var67_resultof_equal" select="(string(.) = 'KZ')"/>
								<xsl:if test="string(((string($var67_resultof_equal) != 'false') and boolean($var105_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var68_result">
										<xsl:if test="string((string($var67_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var105_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RKOrganizationFeatures>
										<cat_ru:BIN>
											<xsl:value-of select="substring($var68_result, '1', '12')"/>
										</cat_ru:BIN>
									</cat_ru:RKOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var57_UnifiedCountryCode">
								<xsl:variable name="var69_resultof_equal" select="(string(.) = 'BY')"/>
								<xsl:if test="string(((string($var69_resultof_equal) != 'false') and boolean($var105_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var70_result">
										<xsl:if test="string((string($var69_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var105_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RBOrganizationFeatures>
										<cat_ru:UNP>
											<xsl:value-of select="substring($var70_result, '1', '9')"/>
										</cat_ru:UNP>
									</cat_ru:RBOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var57_UnifiedCountryCode">
								<xsl:variable name="var71_resultof_equal" select="(string(.) = 'AM')"/>
								<xsl:if test="string(((string($var71_resultof_equal) != 'false') and boolean($var105_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var72_result">
										<xsl:if test="string((string($var71_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var105_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RAOrganizationFeatures>
										<cat_ru:UNN>
											<xsl:value-of select="substring($var72_result, '1', '8')"/>
										</cat_ru:UNN>
									</cat_ru:RAOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:variable name="var73_result">
								<xsl:for-each select="$var57_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'KG')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var105_cur/ns3:BusinessEntityId)) != 'false'">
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
							<xsl:variable name="var74_result">
								<xsl:for-each select="$var57_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'KG')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var105_cur/ns3:TaxpayerId)) != 'false'">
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
							<xsl:if test="string((boolean(string($var73_result)) or boolean(string($var74_result)))) != 'false'">
								<cat_ru:KGOrganizationFeatures>
									<xsl:for-each select="$var57_UnifiedCountryCode">
										<xsl:variable name="var75_resultof_equal" select="(string(.) = 'KG')"/>
										<xsl:if test="string(((string($var75_resultof_equal) != 'false') and boolean($var105_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var76_result">
												<xsl:if test="string((string($var75_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var105_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KGINN>
												<xsl:value-of select="substring($var76_result, '1', '14')"/>
											</cat_ru:KGINN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var57_UnifiedCountryCode">
										<xsl:variable name="var77_resultof_equal" select="(string(.) = 'KG')"/>
										<xsl:if test="string(((string($var77_resultof_equal) != 'false') and boolean($var105_cur/ns3:BusinessEntityId))) != 'false'">
											<xsl:variable name="var78_result">
												<xsl:if test="string((string($var77_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var105_cur/ns3:BusinessEntityId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KGOKPO>
												<xsl:value-of select="substring($var78_result, '1', '8')"/>
											</cat_ru:KGOKPO>
										</xsl:if>
									</xsl:for-each>
								</cat_ru:KGOrganizationFeatures>
							</xsl:if>
							<xsl:for-each select="$var57_UnifiedCountryCode">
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
								<xsl:variable name="var79_countryCode" select="@countryCode"/>
								<RUScat_ru:UITN>
									<RUScat_ru:UITNCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:UITNCode>
									<xsl:if test="string(boolean($var79_countryCode)) != 'false'">
										<RUScat_ru:CountryCode>
											<xsl:value-of select="string($var79_countryCode)"/>
										</RUScat_ru:CountryCode>
									</xsl:if>
								</RUScat_ru:UITN>
							</xsl:for-each>
							<xsl:for-each select="ns1:PersonId">
								<RUScat_ru:PersonId>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:PersonId>
							</xsl:for-each>
							<xsl:for-each select="ns2:IdentityDocV3Details">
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
							<xsl:for-each select="ns0:SubjectBranchDetails">
								<xsl:variable name="var103_cur" select="."/>
								<xsl:variable name="var80_UnifiedCountryCode" select="ns3:UnifiedCountryCode"/>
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
									<xsl:variable name="var81_result">
										<xsl:for-each select="$var80_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'RU')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var103_cur/ns3:BusinessEntityId)) != 'false'">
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
									<xsl:variable name="var82_result">
										<xsl:for-each select="$var80_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'RU')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var103_cur/ns3:TaxpayerId)) != 'false'">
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
									<xsl:variable name="var83_result">
										<xsl:for-each select="$var80_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'RU')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var103_cur/ns3:TaxRegistrationReasonCode)) != 'false'">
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
									<xsl:if test="string(((boolean(string($var81_result)) or boolean(string($var82_result))) or boolean(string($var83_result)))) != 'false'">
										<cat_ru:RFOrganizationFeatures>
											<xsl:for-each select="$var80_UnifiedCountryCode">
												<xsl:variable name="var84_resultof_equal" select="(string(.) = 'RU')"/>
												<xsl:if test="string(((string($var84_resultof_equal) != 'false') and boolean($var103_cur/ns3:BusinessEntityId))) != 'false'">
													<xsl:variable name="var85_result">
														<xsl:if test="string((string($var84_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var103_cur/ns3:BusinessEntityId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:OGRN>
														<xsl:value-of select="substring($var85_result, '1', '15')"/>
													</cat_ru:OGRN>
												</xsl:if>
											</xsl:for-each>
											<xsl:for-each select="$var80_UnifiedCountryCode">
												<xsl:variable name="var86_resultof_equal" select="(string(.) = 'RU')"/>
												<xsl:if test="string(((string($var86_resultof_equal) != 'false') and boolean($var103_cur/ns3:TaxpayerId))) != 'false'">
													<xsl:variable name="var87_result">
														<xsl:if test="string((string($var86_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var103_cur/ns3:TaxpayerId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:INN>
														<xsl:value-of select="substring($var87_result, '1', '12')"/>
													</cat_ru:INN>
												</xsl:if>
											</xsl:for-each>
											<xsl:for-each select="$var80_UnifiedCountryCode">
												<xsl:variable name="var88_resultof_equal" select="(string(.) = 'RU')"/>
												<xsl:if test="string(((string($var88_resultof_equal) != 'false') and boolean($var103_cur/ns3:TaxRegistrationReasonCode))) != 'false'">
													<xsl:variable name="var89_result">
														<xsl:if test="string((string($var88_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var103_cur/ns3:TaxRegistrationReasonCode">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:KPP>
														<xsl:value-of select="substring($var89_result, '1', '9')"/>
													</cat_ru:KPP>
												</xsl:if>
											</xsl:for-each>
										</cat_ru:RFOrganizationFeatures>
									</xsl:if>
									<xsl:for-each select="$var80_UnifiedCountryCode">
										<xsl:variable name="var90_resultof_equal" select="(string(.) = 'KZ')"/>
										<xsl:if test="string(((string($var90_resultof_equal) != 'false') and boolean($var103_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var91_result">
												<xsl:if test="string((string($var90_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var103_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:RKOrganizationFeatures>
												<cat_ru:BIN>
													<xsl:value-of select="substring($var91_result, '1', '12')"/>
												</cat_ru:BIN>
											</cat_ru:RKOrganizationFeatures>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var80_UnifiedCountryCode">
										<xsl:variable name="var92_resultof_equal" select="(string(.) = 'BY')"/>
										<xsl:if test="string(((string($var92_resultof_equal) != 'false') and boolean($var103_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var93_result">
												<xsl:if test="string((string($var92_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var103_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:RBOrganizationFeatures>
												<cat_ru:UNP>
													<xsl:value-of select="substring($var93_result, '1', '9')"/>
												</cat_ru:UNP>
											</cat_ru:RBOrganizationFeatures>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var80_UnifiedCountryCode">
										<xsl:variable name="var94_resultof_equal" select="(string(.) = 'AM')"/>
										<xsl:if test="string(((string($var94_resultof_equal) != 'false') and boolean($var103_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var95_result">
												<xsl:if test="string((string($var94_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var103_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:RAOrganizationFeatures>
												<cat_ru:UNN>
													<xsl:value-of select="substring($var95_result, '1', '8')"/>
												</cat_ru:UNN>
											</cat_ru:RAOrganizationFeatures>
										</xsl:if>
									</xsl:for-each>
									<xsl:variable name="var96_result">
										<xsl:for-each select="$var80_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'KG')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var103_cur/ns3:BusinessEntityId)) != 'false'">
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
									<xsl:variable name="var97_result">
										<xsl:for-each select="$var80_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'KG')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var103_cur/ns3:TaxpayerId)) != 'false'">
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
									<xsl:if test="string((boolean(string($var96_result)) or boolean(string($var97_result)))) != 'false'">
										<cat_ru:KGOrganizationFeatures>
											<xsl:for-each select="$var80_UnifiedCountryCode">
												<xsl:variable name="var98_resultof_equal" select="(string(.) = 'KG')"/>
												<xsl:if test="string(((string($var98_resultof_equal) != 'false') and boolean($var103_cur/ns3:TaxpayerId))) != 'false'">
													<xsl:variable name="var99_result">
														<xsl:if test="string((string($var98_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var103_cur/ns3:TaxpayerId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:KGINN>
														<xsl:value-of select="substring($var99_result, '1', '14')"/>
													</cat_ru:KGINN>
												</xsl:if>
											</xsl:for-each>
											<xsl:for-each select="$var80_UnifiedCountryCode">
												<xsl:variable name="var100_resultof_equal" select="(string(.) = 'KG')"/>
												<xsl:if test="string(((string($var100_resultof_equal) != 'false') and boolean($var103_cur/ns3:BusinessEntityId))) != 'false'">
													<xsl:variable name="var101_result">
														<xsl:if test="string((string($var100_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var103_cur/ns3:BusinessEntityId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:KGOKPO>
														<xsl:value-of select="substring($var101_result, '1', '8')"/>
													</cat_ru:KGOKPO>
												</xsl:if>
											</xsl:for-each>
										</cat_ru:KGOrganizationFeatures>
									</xsl:if>
									<xsl:for-each select="$var80_UnifiedCountryCode">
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
										<xsl:variable name="var102_countryCode" select="@countryCode"/>
										<RUScat_ru:UITN>
											<RUScat_ru:UITNCode>
												<xsl:value-of select="string(.)"/>
											</RUScat_ru:UITNCode>
											<xsl:if test="string(boolean($var102_countryCode)) != 'false'">
												<RUScat_ru:CountryCode>
													<xsl:value-of select="string($var102_countryCode)"/>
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
							<xsl:for-each select="ns1:EqualIndicator">
								<xsl:variable name="var104_resultof_cast" select="string(.)"/>
								<RUDECLcat:EqualIndicator>
									<xsl:value-of select="string(((normalize-space($var104_resultof_cast) = 'true') or (normalize-space($var104_resultof_cast) = '1')))"/>
								</RUDECLcat:EqualIndicator>
							</xsl:for-each>
							<xsl:for-each select="ns1:ExchangePostOfficeCode">
								<RUDECLcat:ExchangePostOfficeCode>
									<xsl:value-of select="string(.)"/>
								</RUDECLcat:ExchangePostOfficeCode>
							</xsl:for-each>
							<xsl:for-each select="ns1:SubjectAdditionalCode">
								<RUDECLcat:SubjectAdditionalCode>
									<xsl:value-of select="string(.)"/>
								</RUDECLcat:SubjectAdditionalCode>
							</xsl:for-each>
						</KDTout:KTDoutConsignee>
					</xsl:for-each>
					<xsl:for-each select="$var2_GDCGoodsShipmentDetails/ns0:FinancialSettlementSubjectDetails">
						<xsl:variable name="var154_cur" select="."/>
						<xsl:variable name="var106_UnifiedCountryCode" select="ns3:UnifiedCountryCode"/>
						<KDTout:KTDoutFinancialAdjustingResponsiblePerson>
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
							<xsl:variable name="var107_result">
								<xsl:for-each select="$var106_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var154_cur/ns3:BusinessEntityId)) != 'false'">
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
							<xsl:variable name="var108_result">
								<xsl:for-each select="$var106_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var154_cur/ns3:TaxpayerId)) != 'false'">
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
							<xsl:variable name="var109_result">
								<xsl:for-each select="$var106_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var154_cur/ns3:TaxRegistrationReasonCode)) != 'false'">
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
							<xsl:if test="string(((boolean(string($var107_result)) or boolean(string($var108_result))) or boolean(string($var109_result)))) != 'false'">
								<cat_ru:RFOrganizationFeatures>
									<xsl:for-each select="$var106_UnifiedCountryCode">
										<xsl:variable name="var110_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var110_resultof_equal) != 'false') and boolean($var154_cur/ns3:BusinessEntityId))) != 'false'">
											<xsl:variable name="var111_result">
												<xsl:if test="string((string($var110_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var154_cur/ns3:BusinessEntityId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:OGRN>
												<xsl:value-of select="substring($var111_result, '1', '15')"/>
											</cat_ru:OGRN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var106_UnifiedCountryCode">
										<xsl:variable name="var112_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var112_resultof_equal) != 'false') and boolean($var154_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var113_result">
												<xsl:if test="string((string($var112_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var154_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:INN>
												<xsl:value-of select="substring($var113_result, '1', '12')"/>
											</cat_ru:INN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var106_UnifiedCountryCode">
										<xsl:variable name="var114_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var114_resultof_equal) != 'false') and boolean($var154_cur/ns3:TaxRegistrationReasonCode))) != 'false'">
											<xsl:variable name="var115_result">
												<xsl:if test="string((string($var114_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var154_cur/ns3:TaxRegistrationReasonCode">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KPP>
												<xsl:value-of select="substring($var115_result, '1', '9')"/>
											</cat_ru:KPP>
										</xsl:if>
									</xsl:for-each>
								</cat_ru:RFOrganizationFeatures>
							</xsl:if>
							<xsl:for-each select="$var106_UnifiedCountryCode">
								<xsl:variable name="var116_resultof_equal" select="(string(.) = 'KZ')"/>
								<xsl:if test="string(((string($var116_resultof_equal) != 'false') and boolean($var154_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var117_result">
										<xsl:if test="string((string($var116_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var154_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RKOrganizationFeatures>
										<cat_ru:BIN>
											<xsl:value-of select="substring($var117_result, '1', '12')"/>
										</cat_ru:BIN>
									</cat_ru:RKOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var106_UnifiedCountryCode">
								<xsl:variable name="var118_resultof_equal" select="(string(.) = 'BY')"/>
								<xsl:if test="string(((string($var118_resultof_equal) != 'false') and boolean($var154_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var119_result">
										<xsl:if test="string((string($var118_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var154_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RBOrganizationFeatures>
										<cat_ru:UNP>
											<xsl:value-of select="substring($var119_result, '1', '9')"/>
										</cat_ru:UNP>
									</cat_ru:RBOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var106_UnifiedCountryCode">
								<xsl:variable name="var120_resultof_equal" select="(string(.) = 'AM')"/>
								<xsl:if test="string(((string($var120_resultof_equal) != 'false') and boolean($var154_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var121_result">
										<xsl:if test="string((string($var120_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var154_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RAOrganizationFeatures>
										<cat_ru:UNN>
											<xsl:value-of select="substring($var121_result, '1', '8')"/>
										</cat_ru:UNN>
									</cat_ru:RAOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:variable name="var122_result">
								<xsl:for-each select="$var106_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'KG')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var154_cur/ns3:BusinessEntityId)) != 'false'">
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
							<xsl:variable name="var123_result">
								<xsl:for-each select="$var106_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'KG')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var154_cur/ns3:TaxpayerId)) != 'false'">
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
							<xsl:if test="string((boolean(string($var122_result)) or boolean(string($var123_result)))) != 'false'">
								<cat_ru:KGOrganizationFeatures>
									<xsl:for-each select="$var106_UnifiedCountryCode">
										<xsl:variable name="var124_resultof_equal" select="(string(.) = 'KG')"/>
										<xsl:if test="string(((string($var124_resultof_equal) != 'false') and boolean($var154_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var125_result">
												<xsl:if test="string((string($var124_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var154_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KGINN>
												<xsl:value-of select="substring($var125_result, '1', '14')"/>
											</cat_ru:KGINN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var106_UnifiedCountryCode">
										<xsl:variable name="var126_resultof_equal" select="(string(.) = 'KG')"/>
										<xsl:if test="string(((string($var126_resultof_equal) != 'false') and boolean($var154_cur/ns3:BusinessEntityId))) != 'false'">
											<xsl:variable name="var127_result">
												<xsl:if test="string((string($var126_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var154_cur/ns3:BusinessEntityId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KGOKPO>
												<xsl:value-of select="substring($var127_result, '1', '8')"/>
											</cat_ru:KGOKPO>
										</xsl:if>
									</xsl:for-each>
								</cat_ru:KGOrganizationFeatures>
							</xsl:if>
							<xsl:for-each select="$var106_UnifiedCountryCode">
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
								<xsl:variable name="var128_countryCode" select="@countryCode"/>
								<RUScat_ru:UITN>
									<RUScat_ru:UITNCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:UITNCode>
									<xsl:if test="string(boolean($var128_countryCode)) != 'false'">
										<RUScat_ru:CountryCode>
											<xsl:value-of select="string($var128_countryCode)"/>
										</RUScat_ru:CountryCode>
									</xsl:if>
								</RUScat_ru:UITN>
							</xsl:for-each>
							<xsl:for-each select="ns1:PersonId">
								<RUScat_ru:PersonId>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:PersonId>
							</xsl:for-each>
							<xsl:for-each select="ns2:IdentityDocV3Details">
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
							<xsl:for-each select="ns0:SubjectBranchDetails">
								<xsl:variable name="var152_cur" select="."/>
								<xsl:variable name="var129_UnifiedCountryCode" select="ns3:UnifiedCountryCode"/>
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
									<xsl:variable name="var130_result">
										<xsl:for-each select="$var129_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'RU')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var152_cur/ns3:BusinessEntityId)) != 'false'">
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
									<xsl:variable name="var131_result">
										<xsl:for-each select="$var129_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'RU')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var152_cur/ns3:TaxpayerId)) != 'false'">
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
									<xsl:variable name="var132_result">
										<xsl:for-each select="$var129_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'RU')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var152_cur/ns3:TaxRegistrationReasonCode)) != 'false'">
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
									<xsl:if test="string(((boolean(string($var130_result)) or boolean(string($var131_result))) or boolean(string($var132_result)))) != 'false'">
										<cat_ru:RFOrganizationFeatures>
											<xsl:for-each select="$var129_UnifiedCountryCode">
												<xsl:variable name="var133_resultof_equal" select="(string(.) = 'RU')"/>
												<xsl:if test="string(((string($var133_resultof_equal) != 'false') and boolean($var152_cur/ns3:BusinessEntityId))) != 'false'">
													<xsl:variable name="var134_result">
														<xsl:if test="string((string($var133_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var152_cur/ns3:BusinessEntityId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:OGRN>
														<xsl:value-of select="substring($var134_result, '1', '15')"/>
													</cat_ru:OGRN>
												</xsl:if>
											</xsl:for-each>
											<xsl:for-each select="$var129_UnifiedCountryCode">
												<xsl:variable name="var135_resultof_equal" select="(string(.) = 'RU')"/>
												<xsl:if test="string(((string($var135_resultof_equal) != 'false') and boolean($var152_cur/ns3:TaxpayerId))) != 'false'">
													<xsl:variable name="var136_result">
														<xsl:if test="string((string($var135_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var152_cur/ns3:TaxpayerId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:INN>
														<xsl:value-of select="substring($var136_result, '1', '12')"/>
													</cat_ru:INN>
												</xsl:if>
											</xsl:for-each>
											<xsl:for-each select="$var129_UnifiedCountryCode">
												<xsl:variable name="var137_resultof_equal" select="(string(.) = 'RU')"/>
												<xsl:if test="string(((string($var137_resultof_equal) != 'false') and boolean($var152_cur/ns3:TaxRegistrationReasonCode))) != 'false'">
													<xsl:variable name="var138_result">
														<xsl:if test="string((string($var137_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var152_cur/ns3:TaxRegistrationReasonCode">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:KPP>
														<xsl:value-of select="substring($var138_result, '1', '9')"/>
													</cat_ru:KPP>
												</xsl:if>
											</xsl:for-each>
										</cat_ru:RFOrganizationFeatures>
									</xsl:if>
									<xsl:for-each select="$var129_UnifiedCountryCode">
										<xsl:variable name="var139_resultof_equal" select="(string(.) = 'KZ')"/>
										<xsl:if test="string(((string($var139_resultof_equal) != 'false') and boolean($var152_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var140_result">
												<xsl:if test="string((string($var139_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var152_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:RKOrganizationFeatures>
												<cat_ru:BIN>
													<xsl:value-of select="substring($var140_result, '1', '12')"/>
												</cat_ru:BIN>
											</cat_ru:RKOrganizationFeatures>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var129_UnifiedCountryCode">
										<xsl:variable name="var141_resultof_equal" select="(string(.) = 'BY')"/>
										<xsl:if test="string(((string($var141_resultof_equal) != 'false') and boolean($var152_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var142_result">
												<xsl:if test="string((string($var141_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var152_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:RBOrganizationFeatures>
												<cat_ru:UNP>
													<xsl:value-of select="substring($var142_result, '1', '9')"/>
												</cat_ru:UNP>
											</cat_ru:RBOrganizationFeatures>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var129_UnifiedCountryCode">
										<xsl:variable name="var143_resultof_equal" select="(string(.) = 'AM')"/>
										<xsl:if test="string(((string($var143_resultof_equal) != 'false') and boolean($var152_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var144_result">
												<xsl:if test="string((string($var143_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var152_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:RAOrganizationFeatures>
												<cat_ru:UNN>
													<xsl:value-of select="substring($var144_result, '1', '8')"/>
												</cat_ru:UNN>
											</cat_ru:RAOrganizationFeatures>
										</xsl:if>
									</xsl:for-each>
									<xsl:variable name="var145_result">
										<xsl:for-each select="$var129_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'KG')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var152_cur/ns3:BusinessEntityId)) != 'false'">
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
									<xsl:variable name="var146_result">
										<xsl:for-each select="$var129_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'KG')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var152_cur/ns3:TaxpayerId)) != 'false'">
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
									<xsl:if test="string((boolean(string($var145_result)) or boolean(string($var146_result)))) != 'false'">
										<cat_ru:KGOrganizationFeatures>
											<xsl:for-each select="$var129_UnifiedCountryCode">
												<xsl:variable name="var147_resultof_equal" select="(string(.) = 'KG')"/>
												<xsl:if test="string(((string($var147_resultof_equal) != 'false') and boolean($var152_cur/ns3:TaxpayerId))) != 'false'">
													<xsl:variable name="var148_result">
														<xsl:if test="string((string($var147_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var152_cur/ns3:TaxpayerId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:KGINN>
														<xsl:value-of select="substring($var148_result, '1', '14')"/>
													</cat_ru:KGINN>
												</xsl:if>
											</xsl:for-each>
											<xsl:for-each select="$var129_UnifiedCountryCode">
												<xsl:variable name="var149_resultof_equal" select="(string(.) = 'KG')"/>
												<xsl:if test="string(((string($var149_resultof_equal) != 'false') and boolean($var152_cur/ns3:BusinessEntityId))) != 'false'">
													<xsl:variable name="var150_result">
														<xsl:if test="string((string($var149_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var152_cur/ns3:BusinessEntityId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:KGOKPO>
														<xsl:value-of select="substring($var150_result, '1', '8')"/>
													</cat_ru:KGOKPO>
												</xsl:if>
											</xsl:for-each>
										</cat_ru:KGOrganizationFeatures>
									</xsl:if>
									<xsl:for-each select="$var129_UnifiedCountryCode">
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
										<xsl:variable name="var151_countryCode" select="@countryCode"/>
										<RUScat_ru:UITN>
											<RUScat_ru:UITNCode>
												<xsl:value-of select="string(.)"/>
											</RUScat_ru:UITNCode>
											<xsl:if test="string(boolean($var151_countryCode)) != 'false'">
												<RUScat_ru:CountryCode>
													<xsl:value-of select="string($var151_countryCode)"/>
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
							<xsl:for-each select="ns1:EqualIndicator">
								<xsl:variable name="var153_resultof_cast" select="string(.)"/>
								<KDTout:DeclarantEqualFlag>
									<xsl:value-of select="string(((normalize-space($var153_resultof_cast) = 'true') or (normalize-space($var153_resultof_cast) = '1')))"/>
								</KDTout:DeclarantEqualFlag>
							</xsl:for-each>
						</KDTout:KTDoutFinancialAdjustingResponsiblePerson>
					</xsl:for-each>
					<xsl:for-each select="ns0:DeclarantDetails">
						<xsl:variable name="var202_cur" select="."/>
						<xsl:variable name="var155_UnifiedCountryCode" select="ns3:UnifiedCountryCode"/>
						<KDTout:KTDoutDeclarant>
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
							<xsl:variable name="var156_result">
								<xsl:for-each select="$var155_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var202_cur/ns3:BusinessEntityId)) != 'false'">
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
							<xsl:variable name="var157_result">
								<xsl:for-each select="$var155_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var202_cur/ns3:TaxpayerId)) != 'false'">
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
							<xsl:variable name="var158_result">
								<xsl:for-each select="$var155_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var202_cur/ns3:TaxRegistrationReasonCode)) != 'false'">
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
							<xsl:if test="string(((boolean(string($var156_result)) or boolean(string($var157_result))) or boolean(string($var158_result)))) != 'false'">
								<cat_ru:RFOrganizationFeatures>
									<xsl:for-each select="$var155_UnifiedCountryCode">
										<xsl:variable name="var159_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var159_resultof_equal) != 'false') and boolean($var202_cur/ns3:BusinessEntityId))) != 'false'">
											<xsl:variable name="var160_result">
												<xsl:if test="string((string($var159_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var202_cur/ns3:BusinessEntityId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:OGRN>
												<xsl:value-of select="substring($var160_result, '1', '15')"/>
											</cat_ru:OGRN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var155_UnifiedCountryCode">
										<xsl:variable name="var161_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var161_resultof_equal) != 'false') and boolean($var202_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var162_result">
												<xsl:if test="string((string($var161_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var202_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:INN>
												<xsl:value-of select="substring($var162_result, '1', '12')"/>
											</cat_ru:INN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var155_UnifiedCountryCode">
										<xsl:variable name="var163_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var163_resultof_equal) != 'false') and boolean($var202_cur/ns3:TaxRegistrationReasonCode))) != 'false'">
											<xsl:variable name="var164_result">
												<xsl:if test="string((string($var163_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var202_cur/ns3:TaxRegistrationReasonCode">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KPP>
												<xsl:value-of select="substring($var164_result, '1', '9')"/>
											</cat_ru:KPP>
										</xsl:if>
									</xsl:for-each>
								</cat_ru:RFOrganizationFeatures>
							</xsl:if>
							<xsl:for-each select="$var155_UnifiedCountryCode">
								<xsl:variable name="var165_resultof_equal" select="(string(.) = 'KZ')"/>
								<xsl:if test="string(((string($var165_resultof_equal) != 'false') and boolean($var202_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var166_result">
										<xsl:if test="string((string($var165_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var202_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RKOrganizationFeatures>
										<cat_ru:BIN>
											<xsl:value-of select="substring($var166_result, '1', '12')"/>
										</cat_ru:BIN>
									</cat_ru:RKOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var155_UnifiedCountryCode">
								<xsl:variable name="var167_resultof_equal" select="(string(.) = 'BY')"/>
								<xsl:if test="string(((string($var167_resultof_equal) != 'false') and boolean($var202_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var168_result">
										<xsl:if test="string((string($var167_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var202_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RBOrganizationFeatures>
										<cat_ru:UNP>
											<xsl:value-of select="substring($var168_result, '1', '9')"/>
										</cat_ru:UNP>
									</cat_ru:RBOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var155_UnifiedCountryCode">
								<xsl:variable name="var169_resultof_equal" select="(string(.) = 'AM')"/>
								<xsl:if test="string(((string($var169_resultof_equal) != 'false') and boolean($var202_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var170_result">
										<xsl:if test="string((string($var169_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var202_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RAOrganizationFeatures>
										<cat_ru:UNN>
											<xsl:value-of select="substring($var170_result, '1', '8')"/>
										</cat_ru:UNN>
									</cat_ru:RAOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:variable name="var171_result">
								<xsl:for-each select="$var155_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'KG')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var202_cur/ns3:BusinessEntityId)) != 'false'">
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
							<xsl:variable name="var172_result">
								<xsl:for-each select="$var155_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'KG')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var202_cur/ns3:TaxpayerId)) != 'false'">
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
							<xsl:if test="string((boolean(string($var171_result)) or boolean(string($var172_result)))) != 'false'">
								<cat_ru:KGOrganizationFeatures>
									<xsl:for-each select="$var155_UnifiedCountryCode">
										<xsl:variable name="var173_resultof_equal" select="(string(.) = 'KG')"/>
										<xsl:if test="string(((string($var173_resultof_equal) != 'false') and boolean($var202_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var174_result">
												<xsl:if test="string((string($var173_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var202_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KGINN>
												<xsl:value-of select="substring($var174_result, '1', '14')"/>
											</cat_ru:KGINN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var155_UnifiedCountryCode">
										<xsl:variable name="var175_resultof_equal" select="(string(.) = 'KG')"/>
										<xsl:if test="string(((string($var175_resultof_equal) != 'false') and boolean($var202_cur/ns3:BusinessEntityId))) != 'false'">
											<xsl:variable name="var176_result">
												<xsl:if test="string((string($var175_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var202_cur/ns3:BusinessEntityId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KGOKPO>
												<xsl:value-of select="substring($var176_result, '1', '8')"/>
											</cat_ru:KGOKPO>
										</xsl:if>
									</xsl:for-each>
								</cat_ru:KGOrganizationFeatures>
							</xsl:if>
							<xsl:for-each select="$var155_UnifiedCountryCode">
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
								<xsl:variable name="var177_countryCode" select="@countryCode"/>
								<RUScat_ru:UITN>
									<RUScat_ru:UITNCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:UITNCode>
									<xsl:if test="string(boolean($var177_countryCode)) != 'false'">
										<RUScat_ru:CountryCode>
											<xsl:value-of select="string($var177_countryCode)"/>
										</RUScat_ru:CountryCode>
									</xsl:if>
								</RUScat_ru:UITN>
							</xsl:for-each>
							<xsl:for-each select="ns1:PersonId">
								<RUScat_ru:PersonId>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:PersonId>
							</xsl:for-each>
							<xsl:for-each select="ns2:IdentityDocV3Details">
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
							<xsl:for-each select="ns0:SubjectBranchDetails">
								<xsl:variable name="var201_cur" select="."/>
								<xsl:variable name="var178_UnifiedCountryCode" select="ns3:UnifiedCountryCode"/>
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
									<xsl:variable name="var179_result">
										<xsl:for-each select="$var178_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'RU')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var201_cur/ns3:BusinessEntityId)) != 'false'">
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
									<xsl:variable name="var180_result">
										<xsl:for-each select="$var178_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'RU')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var201_cur/ns3:TaxpayerId)) != 'false'">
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
									<xsl:variable name="var181_result">
										<xsl:for-each select="$var178_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'RU')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var201_cur/ns3:TaxRegistrationReasonCode)) != 'false'">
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
									<xsl:if test="string(((boolean(string($var179_result)) or boolean(string($var180_result))) or boolean(string($var181_result)))) != 'false'">
										<cat_ru:RFOrganizationFeatures>
											<xsl:for-each select="$var178_UnifiedCountryCode">
												<xsl:variable name="var182_resultof_equal" select="(string(.) = 'RU')"/>
												<xsl:if test="string(((string($var182_resultof_equal) != 'false') and boolean($var201_cur/ns3:BusinessEntityId))) != 'false'">
													<xsl:variable name="var183_result">
														<xsl:if test="string((string($var182_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var201_cur/ns3:BusinessEntityId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:OGRN>
														<xsl:value-of select="substring($var183_result, '1', '15')"/>
													</cat_ru:OGRN>
												</xsl:if>
											</xsl:for-each>
											<xsl:for-each select="$var178_UnifiedCountryCode">
												<xsl:variable name="var184_resultof_equal" select="(string(.) = 'RU')"/>
												<xsl:if test="string(((string($var184_resultof_equal) != 'false') and boolean($var201_cur/ns3:TaxpayerId))) != 'false'">
													<xsl:variable name="var185_result">
														<xsl:if test="string((string($var184_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var201_cur/ns3:TaxpayerId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:INN>
														<xsl:value-of select="substring($var185_result, '1', '12')"/>
													</cat_ru:INN>
												</xsl:if>
											</xsl:for-each>
											<xsl:for-each select="$var178_UnifiedCountryCode">
												<xsl:variable name="var186_resultof_equal" select="(string(.) = 'RU')"/>
												<xsl:if test="string(((string($var186_resultof_equal) != 'false') and boolean($var201_cur/ns3:TaxRegistrationReasonCode))) != 'false'">
													<xsl:variable name="var187_result">
														<xsl:if test="string((string($var186_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var201_cur/ns3:TaxRegistrationReasonCode">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:KPP>
														<xsl:value-of select="substring($var187_result, '1', '9')"/>
													</cat_ru:KPP>
												</xsl:if>
											</xsl:for-each>
										</cat_ru:RFOrganizationFeatures>
									</xsl:if>
									<xsl:for-each select="$var178_UnifiedCountryCode">
										<xsl:variable name="var188_resultof_equal" select="(string(.) = 'KZ')"/>
										<xsl:if test="string(((string($var188_resultof_equal) != 'false') and boolean($var201_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var189_result">
												<xsl:if test="string((string($var188_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var201_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:RKOrganizationFeatures>
												<cat_ru:BIN>
													<xsl:value-of select="substring($var189_result, '1', '12')"/>
												</cat_ru:BIN>
											</cat_ru:RKOrganizationFeatures>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var178_UnifiedCountryCode">
										<xsl:variable name="var190_resultof_equal" select="(string(.) = 'BY')"/>
										<xsl:if test="string(((string($var190_resultof_equal) != 'false') and boolean($var201_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var191_result">
												<xsl:if test="string((string($var190_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var201_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:RBOrganizationFeatures>
												<cat_ru:UNP>
													<xsl:value-of select="substring($var191_result, '1', '9')"/>
												</cat_ru:UNP>
											</cat_ru:RBOrganizationFeatures>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var178_UnifiedCountryCode">
										<xsl:variable name="var192_resultof_equal" select="(string(.) = 'AM')"/>
										<xsl:if test="string(((string($var192_resultof_equal) != 'false') and boolean($var201_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var193_result">
												<xsl:if test="string((string($var192_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var201_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:RAOrganizationFeatures>
												<cat_ru:UNN>
													<xsl:value-of select="substring($var193_result, '1', '8')"/>
												</cat_ru:UNN>
											</cat_ru:RAOrganizationFeatures>
										</xsl:if>
									</xsl:for-each>
									<xsl:variable name="var194_result">
										<xsl:for-each select="$var178_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'KG')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var201_cur/ns3:BusinessEntityId)) != 'false'">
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
									<xsl:variable name="var195_result">
										<xsl:for-each select="$var178_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'KG')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var201_cur/ns3:TaxpayerId)) != 'false'">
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
									<xsl:if test="string((boolean(string($var194_result)) or boolean(string($var195_result)))) != 'false'">
										<cat_ru:KGOrganizationFeatures>
											<xsl:for-each select="$var178_UnifiedCountryCode">
												<xsl:variable name="var196_resultof_equal" select="(string(.) = 'KG')"/>
												<xsl:if test="string(((string($var196_resultof_equal) != 'false') and boolean($var201_cur/ns3:TaxpayerId))) != 'false'">
													<xsl:variable name="var197_result">
														<xsl:if test="string((string($var196_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var201_cur/ns3:TaxpayerId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:KGINN>
														<xsl:value-of select="substring($var197_result, '1', '14')"/>
													</cat_ru:KGINN>
												</xsl:if>
											</xsl:for-each>
											<xsl:for-each select="$var178_UnifiedCountryCode">
												<xsl:variable name="var198_resultof_equal" select="(string(.) = 'KG')"/>
												<xsl:if test="string(((string($var198_resultof_equal) != 'false') and boolean($var201_cur/ns3:BusinessEntityId))) != 'false'">
													<xsl:variable name="var199_result">
														<xsl:if test="string((string($var198_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var201_cur/ns3:BusinessEntityId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:KGOKPO>
														<xsl:value-of select="substring($var199_result, '1', '8')"/>
													</cat_ru:KGOKPO>
												</xsl:if>
											</xsl:for-each>
										</cat_ru:KGOrganizationFeatures>
									</xsl:if>
									<xsl:for-each select="$var178_UnifiedCountryCode">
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
										<xsl:variable name="var200_countryCode" select="@countryCode"/>
										<RUScat_ru:UITN>
											<RUScat_ru:UITNCode>
												<xsl:value-of select="string(.)"/>
											</RUScat_ru:UITNCode>
											<xsl:if test="string(boolean($var200_countryCode)) != 'false'">
												<RUScat_ru:CountryCode>
													<xsl:value-of select="string($var200_countryCode)"/>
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
							<xsl:for-each select="ns0:RegisterDocumentIdDetails">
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
								</RUDECLcat:AEORegistryIdDetails>
							</xsl:for-each>
						</KDTout:KTDoutDeclarant>
					</xsl:for-each>
					<xsl:for-each select="$var2_GDCGoodsShipmentDetails/ns0:GoodsLocationDetails">
						<xsl:variable name="var230_SubjectAddressDetails" select="ns2:SubjectAddressDetails"/>
						<xsl:variable name="var231_result">
							<xsl:for-each select="$var230_SubjectAddressDetails">
								<xsl:choose>
									<xsl:when test="string(boolean(ns3:UnifiedCountryCode)) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var232_resultof_any" select="boolean(string($var231_result))"/>
						<KDTout:KDTGoodsLocation>
							<KDTout:InformationTypeCode>
								<xsl:value-of select="string(ns1:GoodsLocationCode)"/>
							</KDTout:InformationTypeCode>
							<KDTout:CustomsOffice>
								<xsl:value-of select="string(ns3:CustomsOfficeCode)"/>
							</KDTout:CustomsOffice>
							<xsl:variable name="var234_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var232_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var233_result">
											<xsl:for-each select="$var230_SubjectAddressDetails">
												<xsl:choose>
													<xsl:when test="string(boolean(ns3:UnifiedCountryCode)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var233_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="true()"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var234_result) != 'false')) != 'false'">
								<KDTout:CustomsCountryCode>
									<xsl:choose>
										<xsl:when test="string((string((string($var232_resultof_any) != 'false')) != 'false')) != 'false'">
											<xsl:for-each select="$var230_SubjectAddressDetails/ns3:UnifiedCountryCode">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="'RU'"/>
										</xsl:otherwise>
									</xsl:choose>
								</KDTout:CustomsCountryCode>
							</xsl:if>
							<xsl:for-each select="ns1:PlaceName">
								<KDTout:LocationName>
									<xsl:value-of select="string(.)"/>
								</KDTout:LocationName>
							</xsl:for-each>
							<xsl:for-each select="ns1:CustomsControlZoneId">
								<KDTout:GoodsLocationPlace>
									<catESAD_cu:NumberCustomsZone>
										<xsl:value-of select="string(.)"/>
									</catESAD_cu:NumberCustomsZone>
								</KDTout:GoodsLocationPlace>
							</xsl:for-each>
							<xsl:for-each select="ns0:RegisterDocumentIdDetails">
								<KDTout:RegisterDocumentIdDetails>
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
								</KDTout:RegisterDocumentIdDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:GoodLocationTransportMeansDetails">
								<KDTout:Transport>
									<catESAD_cu:TransporKind>
										<xsl:value-of select="substring(string(ns3:UnifiedTransportModeCode), '1', '2')"/>
									</catESAD_cu:TransporKind>
									<xsl:for-each select="ns3:TransportMeansRegId">
										<catESAD_cu:TransporIdentifier>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:TransporIdentifier>
									</xsl:for-each>
								</KDTout:Transport>
							</xsl:for-each>
							<xsl:for-each select="$var230_SubjectAddressDetails">
								<KDTout:Address>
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
								</KDTout:Address>
							</xsl:for-each>
						</KDTout:KDTGoodsLocation>
					</xsl:for-each>
					<xsl:for-each select="$var2_GDCGoodsShipmentDetails/ns0:GDCConsignmentDetails">
						<xsl:variable name="var236_DepartureCountryDetails" select="$var2_GDCGoodsShipmentDetails/ns0:DepartureCountryDetails"/>
						<xsl:variable name="var237_DestinationCountryDetails" select="$var2_GDCGoodsShipmentDetails/ns0:DestinationCountryDetails"/>
						<KDTout:KTDoutConsigment>
							<xsl:for-each select="ns1:ContainerIndicator">
								<xsl:variable name="var238_resultof_cast" select="string(.)"/>
								<catESAD_cu:ContainerIndicator>
									<xsl:value-of select="string(((normalize-space($var238_resultof_cast) = 'true') or (normalize-space($var238_resultof_cast) = '1')))"/>
								</catESAD_cu:ContainerIndicator>
							</xsl:for-each>
							<xsl:for-each select="$var236_DepartureCountryDetails">
								<catESAD_cu:DispatchCountryCode>
									<xsl:value-of select="string(ns1:CACountryCode)"/>
								</catESAD_cu:DispatchCountryCode>
							</xsl:for-each>
							<xsl:for-each select="$var236_DepartureCountryDetails/ns3:TerritoryCode">
								<catESAD_cu:RBDispatchCountryCode>
									<xsl:value-of select="substring(string(.), '1', '3')"/>
								</catESAD_cu:RBDispatchCountryCode>
							</xsl:for-each>
							<xsl:for-each select="$var236_DepartureCountryDetails/ns1:ShortCountryName">
								<catESAD_cu:DispatchCountryName>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:DispatchCountryName>
							</xsl:for-each>
							<xsl:for-each select="$var237_DestinationCountryDetails">
								<catESAD_cu:DestinationCountryCode>
									<xsl:value-of select="string(ns1:CACountryCode)"/>
								</catESAD_cu:DestinationCountryCode>
							</xsl:for-each>
							<xsl:for-each select="$var237_DestinationCountryDetails/ns1:ShortCountryName">
								<catESAD_cu:DestinationCountryName>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:DestinationCountryName>
							</xsl:for-each>
							<xsl:for-each select="$var237_DestinationCountryDetails/ns3:TerritoryCode">
								<catESAD_cu:RBDestinationCountryCode>
									<xsl:value-of select="substring(string(.), '1', '3')"/>
								</catESAD_cu:RBDestinationCountryCode>
							</xsl:for-each>
							<xsl:for-each select="ns0:BorderCustomsOfficeDetails">
								<xsl:variable name="var239_CustomsOfficeCode" select="ns3:CustomsOfficeCode"/>
								<catESAD_cu:BorderCustomsOffice>
									<cat_ru:Code>
										<xsl:choose>
											<xsl:when test="string(boolean($var239_CustomsOfficeCode)) != 'false'">
												<xsl:for-each select="$var239_CustomsOfficeCode">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="'не указано'"/>
											</xsl:otherwise>
										</xsl:choose>
									</cat_ru:Code>
									<xsl:for-each select="ns3:CustomsOfficeName">
										<cat_ru:OfficeName>
											<xsl:value-of select="string(.)"/>
										</cat_ru:OfficeName>
									</xsl:for-each>
									<xsl:for-each select="ns3:UnifiedCountryCode">
										<xsl:variable name="var240_resultof_cast" select="string(.)"/>
										<xsl:variable name="var241_resultof_equal" select="($var240_resultof_cast = 'RU')"/>
										<xsl:if test="string(((string($var241_resultof_equal) != 'false') or (($var240_resultof_cast = 'KZ') or (($var240_resultof_cast = 'BY') or (($var240_resultof_cast = 'AM') or ($var240_resultof_cast = 'KG')))))) != 'false'">
											<cat_ru:CustomsCountryCode>
												<xsl:choose>
													<xsl:when test="string((string($var241_resultof_equal) != 'false')) != 'false'">
														<xsl:value-of select="'643'"/>
													</xsl:when>
													<xsl:when test="string(($var240_resultof_cast = 'KZ')) != 'false'">
														<xsl:value-of select="'398'"/>
													</xsl:when>
													<xsl:when test="string(($var240_resultof_cast = 'BY')) != 'false'">
														<xsl:value-of select="'112'"/>
													</xsl:when>
													<xsl:when test="string(($var240_resultof_cast = 'AM')) != 'false'">
														<xsl:value-of select="'051'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:if test="string(($var240_resultof_cast = 'KG')) != 'false'">
															<xsl:value-of select="'417'"/>
														</xsl:if>
													</xsl:otherwise>
												</xsl:choose>
											</cat_ru:CustomsCountryCode>
										</xsl:if>
									</xsl:for-each>
								</catESAD_cu:BorderCustomsOffice>
							</xsl:for-each>
							<xsl:for-each select="ns0:ArrivalDepartureTransportDetails">
								<KDTout:KDToutDepartureArrivalTransport>
									<xsl:for-each select="ns3:UnifiedTransportModeCode">
										<cat_ru:TransportModeCode>
											<xsl:value-of select="substring(string(.), '1', '2')"/>
										</cat_ru:TransportModeCode>
									</xsl:for-each>
									<xsl:for-each select="ns1:RegistrationNationalityCode">
										<cat_ru:TransportNationalityCode>
											<xsl:value-of select="string(.)"/>
										</cat_ru:TransportNationalityCode>
									</xsl:for-each>
									<xsl:for-each select="ns1:TransportMeansQuantity">
										<KDTout:TransportMeansQuantity>
											<xsl:value-of select="string(floor(number(string(.))))"/>
										</KDTout:TransportMeansQuantity>
									</xsl:for-each>
									<xsl:for-each select="ns1:ConveyanceMethodCode">
										<KDTout:MethodTransport>
											<xsl:value-of select="string(number(string(.)))"/>
										</KDTout:MethodTransport>
									</xsl:for-each>
									<xsl:for-each select="ns1:PlaceName">
										<KDTout:NameObject>
											<xsl:value-of select="string(.)"/>
										</KDTout:NameObject>
									</xsl:for-each>
									<xsl:for-each select="ns0:TransportMeansRegistrationIdDetails">
										<xsl:variable name="var242_TransportMeansRegId" select="ns3:TransportMeansRegId"/>
										<xsl:variable name="var243_countryCode" select="$var242_TransportMeansRegId/@countryCode"/>
										<KDTout:TransportMeans>
											<xsl:for-each select="ns3:VehicleId">
												<cat_ru:VIN>
													<xsl:value-of select="string(.)"/>
												</cat_ru:VIN>
											</xsl:for-each>
											<xsl:for-each select="ns1:TransportTypeCode">
												<cat_ru:TransportKindCode>
													<xsl:value-of select="string(.)"/>
												</cat_ru:TransportKindCode>
											</xsl:for-each>
											<xsl:for-each select="ns3:VehicleMakeCode">
												<cat_ru:TransportMarkCode>
													<xsl:value-of select="string(.)"/>
												</cat_ru:TransportMarkCode>
											</xsl:for-each>
											<cat_ru:TransportIdentifier>
												<xsl:value-of select="string($var242_TransportMeansRegId)"/>
											</cat_ru:TransportIdentifier>
											<xsl:if test="string(boolean($var243_countryCode)) != 'false'">
												<cat_ru:TransportMeansNationalityCode>
													<xsl:value-of select="string($var243_countryCode)"/>
												</cat_ru:TransportMeansNationalityCode>
											</xsl:if>
											<xsl:for-each select="ns3:DocId">
												<cat_ru:TransportRegNumber>
													<xsl:value-of select="string(.)"/>
												</cat_ru:TransportRegNumber>
											</xsl:for-each>
											<xsl:for-each select="ns1:FirstTrailerRegId">
												<catESAD_cu:FirstTrailerRegId>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:FirstTrailerRegId>
											</xsl:for-each>
											<xsl:for-each select="ns1:SecondTrailerRegId">
												<catESAD_cu:SecondTrailerRegId>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:SecondTrailerRegId>
											</xsl:for-each>
										</KDTout:TransportMeans>
									</xsl:for-each>
								</KDTout:KDToutDepartureArrivalTransport>
							</xsl:for-each>
							<xsl:for-each select="ns0:BorderTransportDetails">
								<KDTout:KDToutBorderTransport>
									<xsl:for-each select="ns3:UnifiedTransportModeCode">
										<cat_ru:TransportModeCode>
											<xsl:value-of select="substring(string(.), '1', '2')"/>
										</cat_ru:TransportModeCode>
									</xsl:for-each>
									<xsl:for-each select="ns1:RegistrationNationalityCode">
										<cat_ru:TransportNationalityCode>
											<xsl:value-of select="string(.)"/>
										</cat_ru:TransportNationalityCode>
									</xsl:for-each>
									<xsl:for-each select="ns1:TransportMeansQuantity">
										<KDTout:TransportMeansQuantity>
											<xsl:value-of select="string(floor(number(string(.))))"/>
										</KDTout:TransportMeansQuantity>
									</xsl:for-each>
									<xsl:for-each select="ns1:ConveyanceMethodCode">
										<KDTout:MethodTransport>
											<xsl:value-of select="string(number(string(.)))"/>
										</KDTout:MethodTransport>
									</xsl:for-each>
									<xsl:for-each select="ns1:PlaceName">
										<KDTout:NameObject>
											<xsl:value-of select="string(.)"/>
										</KDTout:NameObject>
									</xsl:for-each>
									<xsl:for-each select="ns0:TransportMeansRegistrationIdDetails">
										<xsl:variable name="var244_TransportMeansRegId" select="ns3:TransportMeansRegId"/>
										<xsl:variable name="var245_countryCode" select="$var244_TransportMeansRegId/@countryCode"/>
										<KDTout:TransportMeans>
											<xsl:for-each select="ns3:VehicleId">
												<cat_ru:VIN>
													<xsl:value-of select="string(.)"/>
												</cat_ru:VIN>
											</xsl:for-each>
											<xsl:for-each select="ns1:TransportTypeCode">
												<cat_ru:TransportKindCode>
													<xsl:value-of select="string(.)"/>
												</cat_ru:TransportKindCode>
											</xsl:for-each>
											<xsl:for-each select="ns3:VehicleMakeCode">
												<cat_ru:TransportMarkCode>
													<xsl:value-of select="string(.)"/>
												</cat_ru:TransportMarkCode>
											</xsl:for-each>
											<cat_ru:TransportIdentifier>
												<xsl:value-of select="string($var244_TransportMeansRegId)"/>
											</cat_ru:TransportIdentifier>
											<xsl:if test="string(boolean($var245_countryCode)) != 'false'">
												<cat_ru:TransportMeansNationalityCode>
													<xsl:value-of select="string($var245_countryCode)"/>
												</cat_ru:TransportMeansNationalityCode>
											</xsl:if>
											<xsl:for-each select="ns3:DocId">
												<cat_ru:TransportRegNumber>
													<xsl:value-of select="substring(string(.), '1', '20')"/>
												</cat_ru:TransportRegNumber>
											</xsl:for-each>
											<xsl:for-each select="ns1:FirstTrailerRegId">
												<catESAD_cu:FirstTrailerRegId>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:FirstTrailerRegId>
											</xsl:for-each>
											<xsl:for-each select="ns1:SecondTrailerRegId">
												<catESAD_cu:SecondTrailerRegId>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:SecondTrailerRegId>
											</xsl:for-each>
										</KDTout:TransportMeans>
									</xsl:for-each>
								</KDTout:KDToutBorderTransport>
							</xsl:for-each>
						</KDTout:KTDoutConsigment>
					</xsl:for-each>
					<xsl:if test="string((((boolean($var4_TradeCountryDetails) or boolean($var5_InvoiceValueDetails)) or boolean($var3_TransactionNatureDetails)) or boolean($var4.1_DeliveryTermsDetails))) != 'false'">
						<xsl:variable name="var267_result">
							<xsl:for-each select="$var5_InvoiceValueDetails">
								<xsl:variable name="var265_result">
									<xsl:for-each select="ns1:ExchangeRate">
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
								<xsl:variable name="var266_result" select="boolean(string($var265_result))"/>
								<xsl:choose>
									<xsl:when test="string((string($var266_result) != 'false')) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var268_resultof_any" select="boolean(string($var267_result))"/>
						<KDTout:KDToutMainContractTerms>
							<xsl:for-each select="$var_CAValueAmount">
								<catESAD_cu:ContractCurrencyCode>
									<xsl:value-of select="string(@currencyCode)"/>
								</catESAD_cu:ContractCurrencyCode>
							</xsl:for-each>
							<xsl:for-each select="$var3_ExchangeRate">
								<xsl:variable name="var4_scaleNumber" select="@scaleNumber"/>
								<xsl:if test="string(boolean($var4_scaleNumber)) != 'false'">
									<xsl:variable name="var5_scaleNumber" select="$var4_scaleNumber"/>
									<xsl:if test="string(boolean(number(number(string($var5_scaleNumber))))) != 'false'">
										<xsl:variable name="var6_resultof_Power">
											<xsl:call-template name="Power">
												<xsl:with-param name="degree" select="$var5_scaleNumber"/>
											</xsl:call-template>
										</xsl:variable>
										<catESAD_cu:CurrencyQuantity>
											<xsl:value-of select="string(number($var6_resultof_Power))"/>
										</catESAD_cu:CurrencyQuantity>
									</xsl:if>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var3_ExchangeRate">
								<catESAD_cu:ContractCurrencyRate>
									<xsl:value-of select="string(number(string(.)))"/>
								</catESAD_cu:ContractCurrencyRate>
							</xsl:for-each>
							<xsl:for-each select="$var_CAValueAmount">
								<catESAD_cu:TotalInvoiceAmount>
									<xsl:value-of select="string(number(string(.)))"/>
								</catESAD_cu:TotalInvoiceAmount>
							</xsl:for-each>
							<xsl:for-each select="$var2_GDCGoodsShipmentDetails/ns1:TotalAmount">
								<catESAD_cu:TotalAmount>
									<xsl:value-of select="string(number(string(.)))"/>
								</catESAD_cu:TotalAmount>
							</xsl:for-each>
							<xsl:for-each select="$var5_InvoiceValueDetails/ns1:CAInvoiceValueAmount">
								<catESAD_cu:ContractCurrencyCode>
									<xsl:value-of select="string(@currencyCode)"/>
								</catESAD_cu:ContractCurrencyCode>
							</xsl:for-each>
							<xsl:variable name="var275_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var268_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var272_result">
											<xsl:for-each select="$var5_InvoiceValueDetails">
												<xsl:variable name="var270_result">
													<xsl:for-each select="ns1:ExchangeRate">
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
												<xsl:variable name="var271_result" select="boolean(string($var270_result))"/>
												<xsl:choose>
													<xsl:when test="string((string($var271_result) != 'false')) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var272_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="false()"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var275_result) != 'false')) != 'false'">
								<xsl:variable name="var274_result">
									<xsl:if test="string((string((string($var268_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:for-each select="$var5_InvoiceValueDetails/ns1:ExchangeRate">
											<xsl:variable name="var273_scaleNumber" select="@scaleNumber"/>
											<xsl:if test="string(boolean($var273_scaleNumber)) != 'false'">
												<xsl:call-template name="Power">
													<xsl:with-param name="degree" select="$var273_scaleNumber"/>
												</xsl:call-template>
											</xsl:if>
										</xsl:for-each>
									</xsl:if>
								</xsl:variable>
								<catESAD_cu:CurrencyQuantity>
									<xsl:value-of select="string(number($var274_result))"/>
								</catESAD_cu:CurrencyQuantity>
							</xsl:if>
							<xsl:for-each select="$var5_InvoiceValueDetails/ns1:ExchangeRate">
								<catESAD_cu:ContractCurrencyRate>
									<xsl:value-of select="string(number(substring(string(number(string(.))), '1', '11')))"/>
								</catESAD_cu:ContractCurrencyRate>
							</xsl:for-each>
							<xsl:for-each select="$var5_InvoiceValueDetails/ns1:CAInvoiceValueAmount">
								<catESAD_cu:TotalInvoiceAmount>
									<xsl:value-of select="string(number(string(.)))"/>
								</catESAD_cu:TotalInvoiceAmount>
							</xsl:for-each>
							<xsl:for-each select="$var4_TradeCountryDetails/ns1:CACountryCode">
								<catESAD_cu:TradeCountryCode>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:TradeCountryCode>
							</xsl:for-each>
							<xsl:for-each select="$var4_TradeCountryDetails/ns3:TerritoryCode">
								<catESAD_cu:RBCountryCode>
									<xsl:value-of select="substring(string(.), '1', '3')"/>
								</catESAD_cu:RBCountryCode>
							</xsl:for-each>
							<xsl:for-each select="$var3_TransactionNatureDetails/ns1:TransactionFeatureCode">
								<catESAD_cu:DealFeatureCode>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:DealFeatureCode>
							</xsl:for-each>
							<xsl:for-each select="$var3_TransactionNatureDetails/ns1:TransactionNatureCode">
								<catESAD_cu:DealNatureCode>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:DealNatureCode>
							</xsl:for-each>
							<xsl:for-each select="$var4.1_DeliveryTermsDetails">
								<catESAD_cu:CUESADDeliveryTerms>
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
								</catESAD_cu:CUESADDeliveryTerms>
							</xsl:for-each>
						</KDTout:KDToutMainContractTerms>
					</xsl:if>
					<xsl:for-each select="$var2_GDCGoodsShipmentDetails/ns0:GDCGoodsItemDetails">
						<xsl:variable name="var261_OriginCountryDetails" select="ns0:OriginCountryDetails"/>
						<xsl:variable name="var262_ElectricPowerTransferDetails" select="ns0:ElectricPowerTransferDetails"/>
						<xsl:variable name="var263_PipelineGoodsDetails" select="ns0:PipelineGoodsDetails"/>
						<xsl:variable name="var264_PeriodDateDetails" select="ns0:PeriodDateDetails"/>
						<xsl:variable name="var1_GDCChangeDetails" select="ns0:GDCChangeDetails"/>
						<xsl:variable name="var2_resultof_cast" select="string($var1_GDCChangeDetails/ns1:OtherChangeCode)"/>
						<xsl:variable name="var3_resultof_cast" select="string($var1_GDCChangeDetails/ns1:CustomsPaymentChangeCode)"/>
						<xsl:variable name="var4_resultof_cast" select="string($var1_GDCChangeDetails/ns1:CountryChangeCode)"/>
						<xsl:variable name="var5_resultof_cast" select="string($var1_GDCChangeDetails/ns1:ReasonChangeCode)"/>
						<xsl:variable name="var6_resultof_cast" select="string($var1_GDCChangeDetails/ns1:QuantityChangeCode)"/>
						<xsl:variable name="var7_resultof_cast" select="string($var1_GDCChangeDetails/ns1:StageChangeCode)"/>
						<xsl:variable name="var8_resultof_cast" select="string($var1_GDCChangeDetails/ns1:CustomsCostChangeCode)"/>
						<xsl:variable name="var9_resultof_cast" select="string($var1_GDCChangeDetails/ns1:TNVEDChangeCode)"/>
						<xsl:variable name="var_ExcRate" select="ns1:ExchangeRate"/>
						<KDTout:KDToutGoods>
							<catESAD_cu:GoodsNumeric>
								<xsl:value-of select="string(floor(number(string(ns1:ConsignmentItemOrdinal))))"/>
							</catESAD_cu:GoodsNumeric>
							<xsl:for-each select="ns1:GoodsFeatureCode">
								<catESAD_cu:GoodFeatures>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:GoodFeatures>
							</xsl:for-each>
							<xsl:for-each select="ns1:GoodsDescriptionText">
								<catESAD_cu:GoodsDescription>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:GoodsDescription>
							</xsl:for-each>
							<xsl:for-each select="ns3:UnifiedGrossMassMeasure">
								<catESAD_cu:GrossWeightQuantity>
									<xsl:value-of select="string(number(string(.)))"/>
								</catESAD_cu:GrossWeightQuantity>
							</xsl:for-each>
							<xsl:for-each select="ns3:UnifiedNetMassMeasure">
								<catESAD_cu:NetWeightQuantity>
									<xsl:value-of select="string(number(string(.)))"/>
								</catESAD_cu:NetWeightQuantity>
							</xsl:for-each>
							<xsl:for-each select="ns1:CleanNetMassMeasure">
								<catESAD_cu:NetWeightQuantity2>
									<xsl:value-of select="string(number(string(.)))"/>
								</catESAD_cu:NetWeightQuantity2>
							</xsl:for-each>
							<xsl:for-each select="ns1:CAValueAmount">
								<catESAD_cu:InvoicedCost>
									<xsl:value-of select="string(number(string(.)))"/>
								</catESAD_cu:InvoicedCost>
							</xsl:for-each>
							<xsl:for-each select="$var_ExcRate">
								<catESAD_cu:InvoicedCurrencyCode>
									<xsl:value-of select="string(@currencyCode)"/>
								</catESAD_cu:InvoicedCurrencyCode>
							</xsl:for-each>
							<xsl:for-each select="$var_ExcRate">
								<xsl:variable name="var4_scaleNumber" select="@scaleNumber"/>
								<xsl:if test="string(boolean($var4_scaleNumber)) != 'false'">
									<xsl:variable name="var5_scaleNumber" select="$var4_scaleNumber"/>
									<xsl:if test="string(boolean(number(number(string($var5_scaleNumber))))) != 'false'">
										<xsl:variable name="var6_resultof_Power">
											<xsl:call-template name="Power">
												<xsl:with-param name="degree" select="$var5_scaleNumber"/>
											</xsl:call-template>
										</xsl:variable>
										<catESAD_cu:InvoicedCurrencyQuantity>
											<xsl:value-of select="string(number($var6_resultof_Power))"/>
										</catESAD_cu:InvoicedCurrencyQuantity>
									</xsl:if>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var_ExcRate">
								<catESAD_cu:InvoicedCurrencyRate>
									<xsl:value-of select="string(number(string(.)))"/>
								</catESAD_cu:InvoicedCurrencyRate>
							</xsl:for-each>
							<xsl:for-each select="ns1:CustomsValueAmount">
								<catESAD_cu:CustomsCost>
									<xsl:value-of select="string(number(string(.)))"/>
								</catESAD_cu:CustomsCost>
							</xsl:for-each>
							<xsl:for-each select="ns1:StatisticValueAmount">
								<catESAD_cu:StatisticalCost>
									<xsl:value-of select="string(number(string(.)))"/>
								</catESAD_cu:StatisticalCost>
							</xsl:for-each>
							<xsl:for-each select="ns1:TotalStatisticValueAmount">
								<catESAD_cu:TotalStatisticValueAmount>
									<xsl:value-of select="string(number(string(.)))"/>
								</catESAD_cu:TotalStatisticValueAmount>
							</xsl:for-each>
							<xsl:for-each select="ns3:CommodityCode">
								<catESAD_cu:GoodsTNVEDCode>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:GoodsTNVEDCode>
							</xsl:for-each>
							<xsl:for-each select="ns1:GoodsClassificationCode">
								<catESAD_cu:GoodsClassificationCode>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:GoodsClassificationCode>
							</xsl:for-each>
							<xsl:for-each select="ns1:GoodsProhibitionFreeCode">
								<catESAD_cu:AdditionalSign>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:AdditionalSign>
							</xsl:for-each>
							<xsl:for-each select="ns1:IPOSignCode">
								<catESAD_cu:IntellectPropertySign>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:IntellectPropertySign>
							</xsl:for-each>
							<xsl:for-each select="ns1:GoodsTraceabilityCode">
								<catESAD_cu:GoodsTraceabilityCode>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:GoodsTraceabilityCode>
							</xsl:for-each>
							<xsl:for-each select="ns1:CIMSignCode">
								<catESAD_cu:CIMSign>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:CIMSign>
							</xsl:for-each>
							<xsl:for-each select="ns1:ProhibitionCode">
								<catESAD_cu:RestrictionSign>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:RestrictionSign>
							</xsl:for-each>
							<xsl:for-each select="$var261_OriginCountryDetails">
								<catESAD_cu:OriginCountryCode>
									<xsl:value-of select="string(ns1:CACountryCode)"/>
								</catESAD_cu:OriginCountryCode>
							</xsl:for-each>
							<xsl:for-each select="$var261_OriginCountryDetails/ns1:ShortCountryName">
								<catESAD_cu:OriginCountryName>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:OriginCountryName>
							</xsl:for-each>
							<xsl:for-each select="$var261_OriginCountryDetails/ns3:TerritoryCode">
								<catESAD_cu:RBOriginCountryCode>
									<xsl:value-of select="substring(string(.), '1', '3')"/>
								</catESAD_cu:RBOriginCountryCode>
							</xsl:for-each>
							<xsl:for-each select="ns0:PrefOriginCountryDetails">
								<catESAD_cu:PrefOriginCountry>
									<catESAD_cu:CountryCode>
										<xsl:value-of select="string(ns1:CACountryCode)"/>
									</catESAD_cu:CountryCode>
									<xsl:for-each select="ns1:ShortCountryName">
										<catESAD_cu:CountryName>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:CountryName>
									</xsl:for-each>
									<xsl:for-each select="ns3:TerritoryCode">
										<catESAD_cu:RBCountryCode>
											<xsl:value-of select="substring(string(.), '1', '3')"/>
										</catESAD_cu:RBCountryCode>
									</xsl:for-each>
								</catESAD_cu:PrefOriginCountry>
							</xsl:for-each>
							<xsl:for-each select="ns1:ValuationMethodCode">
								<catESAD_cu:CustomsCostCorrectMethod>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:CustomsCostCorrectMethod>
							</xsl:for-each>
							<xsl:for-each select="ns1:CommodityAddCode">
								<catESAD_cu:GoodsAddTNVEDCode>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:GoodsAddTNVEDCode>
							</xsl:for-each>
							<xsl:for-each select="ns1:LicenseGoodsKindCode">
								<catESAD_cu:LicenseGoodsKindCode>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:LicenseGoodsKindCode>
							</xsl:for-each>
							<xsl:for-each select="$var264_PeriodDateDetails">
								<catESAD_cu:DeliveryTime>
									<xsl:value-of select="string(ns3:StartDate)"/>
								</catESAD_cu:DeliveryTime>
							</xsl:for-each>
							<xsl:for-each select="$var264_PeriodDateDetails">
								<catESAD_cu:DeliveryTimeEND>
									<xsl:value-of select="string(ns3:EndDate)"/>
								</catESAD_cu:DeliveryTimeEND>
							</xsl:for-each>
							<xsl:for-each select="ns1:PageOrdinal">
								<catESAD_cu:AdditionalSheetCount>
									<xsl:value-of select="string(floor(number(string(.))))"/>
								</catESAD_cu:AdditionalSheetCount>
							</xsl:for-each>
							<xsl:for-each select="$var263_PipelineGoodsDetails/ns1:OilTransferMeasure">
								<catESAD_cu:QuantityFact>
									<cat_ru:GoodsQuantity>
										<xsl:value-of select="string(number(string(.)))"/>
									</cat_ru:GoodsQuantity>
									<cat_ru:MeasureUnitQualifierCode>
										<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
									</cat_ru:MeasureUnitQualifierCode>
								</catESAD_cu:QuantityFact>
							</xsl:for-each>
							<xsl:for-each select="$var263_PipelineGoodsDetails/ns1:PlaceName">
								<catESAD_cu:OilField>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:OilField>
							</xsl:for-each>
							<xsl:for-each select="$var263_PipelineGoodsDetails/ns3:CommodityCode">
								<catESAD_cu:TNVEDContract>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:TNVEDContract>
							</xsl:for-each>
							<xsl:for-each select="ns0:IPObjectRegistryIdDetails">
								<catESAD_cu:IPObjectRegistryNum>
									<catESAD_cu:DocumentModeCode>
										<xsl:value-of select="string(ns1:RegistryOwnerCode)"/>
									</catESAD_cu:DocumentModeCode>
									<xsl:for-each select="ns3:UnifiedCountryCode">
										<catESAD_cu:CountryCode>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:CountryCode>
									</xsl:for-each>
									<catESAD_cu:IPORegistryNumber>
										<xsl:value-of select="string(ns1:IPObjectId)"/>
									</catESAD_cu:IPORegistryNumber>
								</catESAD_cu:IPObjectRegistryNum>
							</xsl:for-each>
							<xsl:for-each select="ns0:DeliveryTermsDetails">
								<catESAD_cu:CUESADDeliveryTerms>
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
								</catESAD_cu:CUESADDeliveryTerms>
							</xsl:for-each>
							<xsl:for-each select="ns0:ForeignTradeContractDetails">
								<xsl:variable name="var265_DeliveryTermsDetails" select="ns0:DeliveryTermsDetails"/>
								<xsl:variable name="var266_ForeignTradeConsigneeDetails" select="ns0:ForeignTradeConsigneeDetails"/>
								<xsl:variable name="var267_UnifiedCountryCode" select="$var266_ForeignTradeConsigneeDetails/ns3:UnifiedCountryCode"/>
								<catESAD_cu:ForeignTradeContractDetails>
									<catESAD_cu:ForeignTradeConsignee>
										<xsl:for-each select="$var266_ForeignTradeConsigneeDetails/ns3:SubjectName">
											<cat_ru:OrganizationName>
												<xsl:value-of select="substring(string(.), '1', '150')"/>
											</cat_ru:OrganizationName>
										</xsl:for-each>
										<xsl:for-each select="$var266_ForeignTradeConsigneeDetails/ns3:SubjectBriefName">
											<cat_ru:ShortName>
												<xsl:value-of select="string(.)"/>
											</cat_ru:ShortName>
										</xsl:for-each>
										<xsl:variable name="var268_result">
											<xsl:for-each select="$var267_UnifiedCountryCode">
												<xsl:choose>
													<xsl:when test="string((string(.) = 'RU')) != 'false'">
														<xsl:choose>
															<xsl:when test="string(boolean($var266_ForeignTradeConsigneeDetails/ns3:BusinessEntityId)) != 'false'">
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
										<xsl:variable name="var269_result">
											<xsl:for-each select="$var267_UnifiedCountryCode">
												<xsl:choose>
													<xsl:when test="string((string(.) = 'RU')) != 'false'">
														<xsl:choose>
															<xsl:when test="string(boolean($var266_ForeignTradeConsigneeDetails/ns3:TaxpayerId)) != 'false'">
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
										<xsl:variable name="var270_result">
											<xsl:for-each select="$var267_UnifiedCountryCode">
												<xsl:choose>
													<xsl:when test="string((string(.) = 'RU')) != 'false'">
														<xsl:choose>
															<xsl:when test="string(boolean($var266_ForeignTradeConsigneeDetails/ns3:TaxRegistrationReasonCode)) != 'false'">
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
										<xsl:if test="string(((boolean(string($var268_result)) or boolean(string($var269_result))) or boolean(string($var270_result)))) != 'false'">
											<cat_ru:RFOrganizationFeatures>
												<xsl:for-each select="$var267_UnifiedCountryCode">
													<xsl:variable name="var271_resultof_equal" select="(string(.) = 'RU')"/>
													<xsl:if test="string(((string($var271_resultof_equal) != 'false') and boolean($var266_ForeignTradeConsigneeDetails/ns3:BusinessEntityId))) != 'false'">
														<xsl:variable name="var272_result">
															<xsl:if test="string((string($var271_resultof_equal) != 'false')) != 'false'">
																<xsl:for-each select="$var266_ForeignTradeConsigneeDetails/ns3:BusinessEntityId">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:if>
														</xsl:variable>
														<cat_ru:OGRN>
															<xsl:value-of select="substring($var272_result, '1', '15')"/>
														</cat_ru:OGRN>
													</xsl:if>
												</xsl:for-each>
												<xsl:for-each select="$var267_UnifiedCountryCode">
													<xsl:variable name="var273_resultof_equal" select="(string(.) = 'RU')"/>
													<xsl:if test="string(((string($var273_resultof_equal) != 'false') and boolean($var266_ForeignTradeConsigneeDetails/ns3:TaxpayerId))) != 'false'">
														<xsl:variable name="var274_result">
															<xsl:if test="string((string($var273_resultof_equal) != 'false')) != 'false'">
																<xsl:for-each select="$var266_ForeignTradeConsigneeDetails/ns3:TaxpayerId">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:if>
														</xsl:variable>
														<cat_ru:INN>
															<xsl:value-of select="substring($var274_result, '1', '12')"/>
														</cat_ru:INN>
													</xsl:if>
												</xsl:for-each>
												<xsl:for-each select="$var267_UnifiedCountryCode">
													<xsl:variable name="var275_resultof_equal" select="(string(.) = 'RU')"/>
													<xsl:if test="string(((string($var275_resultof_equal) != 'false') and boolean($var266_ForeignTradeConsigneeDetails/ns3:TaxRegistrationReasonCode))) != 'false'">
														<xsl:variable name="var276_result">
															<xsl:if test="string((string($var275_resultof_equal) != 'false')) != 'false'">
																<xsl:for-each select="$var266_ForeignTradeConsigneeDetails/ns3:TaxRegistrationReasonCode">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:if>
														</xsl:variable>
														<cat_ru:KPP>
															<xsl:value-of select="substring($var276_result, '1', '9')"/>
														</cat_ru:KPP>
													</xsl:if>
												</xsl:for-each>
											</cat_ru:RFOrganizationFeatures>
										</xsl:if>
										<xsl:for-each select="$var267_UnifiedCountryCode">
											<xsl:variable name="var277_resultof_equal" select="(string(.) = 'KZ')"/>
											<xsl:if test="string(((string($var277_resultof_equal) != 'false') and boolean($var266_ForeignTradeConsigneeDetails/ns3:TaxpayerId))) != 'false'">
												<xsl:variable name="var278_result">
													<xsl:if test="string((string($var277_resultof_equal) != 'false')) != 'false'">
														<xsl:for-each select="$var266_ForeignTradeConsigneeDetails/ns3:TaxpayerId">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:if>
												</xsl:variable>
												<cat_ru:RKOrganizationFeatures>
													<cat_ru:BIN>
														<xsl:value-of select="substring($var278_result, '1', '12')"/>
													</cat_ru:BIN>
												</cat_ru:RKOrganizationFeatures>
											</xsl:if>
										</xsl:for-each>
										<xsl:for-each select="$var267_UnifiedCountryCode">
											<xsl:variable name="var279_resultof_equal" select="(string(.) = 'BY')"/>
											<xsl:if test="string(((string($var279_resultof_equal) != 'false') and boolean($var266_ForeignTradeConsigneeDetails/ns3:TaxpayerId))) != 'false'">
												<xsl:variable name="var280_result">
													<xsl:if test="string((string($var279_resultof_equal) != 'false')) != 'false'">
														<xsl:for-each select="$var266_ForeignTradeConsigneeDetails/ns3:TaxpayerId">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:if>
												</xsl:variable>
												<cat_ru:RBOrganizationFeatures>
													<cat_ru:UNP>
														<xsl:value-of select="substring($var280_result, '1', '9')"/>
													</cat_ru:UNP>
												</cat_ru:RBOrganizationFeatures>
											</xsl:if>
										</xsl:for-each>
										<xsl:for-each select="$var267_UnifiedCountryCode">
											<xsl:variable name="var281_resultof_equal" select="(string(.) = 'AM')"/>
											<xsl:if test="string(((string($var281_resultof_equal) != 'false') and boolean($var266_ForeignTradeConsigneeDetails/ns3:TaxpayerId))) != 'false'">
												<xsl:variable name="var282_result">
													<xsl:if test="string((string($var281_resultof_equal) != 'false')) != 'false'">
														<xsl:for-each select="$var266_ForeignTradeConsigneeDetails/ns3:TaxpayerId">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:if>
												</xsl:variable>
												<cat_ru:RAOrganizationFeatures>
													<cat_ru:UNN>
														<xsl:value-of select="substring($var282_result, '1', '8')"/>
													</cat_ru:UNN>
												</cat_ru:RAOrganizationFeatures>
											</xsl:if>
										</xsl:for-each>
										<xsl:variable name="var283_result">
											<xsl:for-each select="$var267_UnifiedCountryCode">
												<xsl:choose>
													<xsl:when test="string((string(.) = 'KG')) != 'false'">
														<xsl:choose>
															<xsl:when test="string(boolean($var266_ForeignTradeConsigneeDetails/ns3:BusinessEntityId)) != 'false'">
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
										<xsl:variable name="var284_result">
											<xsl:for-each select="$var267_UnifiedCountryCode">
												<xsl:choose>
													<xsl:when test="string((string(.) = 'KG')) != 'false'">
														<xsl:choose>
															<xsl:when test="string(boolean($var266_ForeignTradeConsigneeDetails/ns3:TaxpayerId)) != 'false'">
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
										<xsl:if test="string((boolean(string($var283_result)) or boolean(string($var284_result)))) != 'false'">
											<cat_ru:KGOrganizationFeatures>
												<xsl:for-each select="$var267_UnifiedCountryCode">
													<xsl:variable name="var285_resultof_equal" select="(string(.) = 'KG')"/>
													<xsl:if test="string(((string($var285_resultof_equal) != 'false') and boolean($var266_ForeignTradeConsigneeDetails/ns3:TaxpayerId))) != 'false'">
														<xsl:variable name="var286_result">
															<xsl:if test="string((string($var285_resultof_equal) != 'false')) != 'false'">
																<xsl:for-each select="$var266_ForeignTradeConsigneeDetails/ns3:TaxpayerId">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:if>
														</xsl:variable>
														<cat_ru:KGINN>
															<xsl:value-of select="substring($var286_result, '1', '14')"/>
														</cat_ru:KGINN>
													</xsl:if>
												</xsl:for-each>
												<xsl:for-each select="$var267_UnifiedCountryCode">
													<xsl:variable name="var287_resultof_equal" select="(string(.) = 'KG')"/>
													<xsl:if test="string(((string($var287_resultof_equal) != 'false') and boolean($var266_ForeignTradeConsigneeDetails/ns3:BusinessEntityId))) != 'false'">
														<xsl:variable name="var288_result">
															<xsl:if test="string((string($var287_resultof_equal) != 'false')) != 'false'">
																<xsl:for-each select="$var266_ForeignTradeConsigneeDetails/ns3:BusinessEntityId">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:if>
														</xsl:variable>
														<cat_ru:KGOKPO>
															<xsl:value-of select="substring($var288_result, '1', '8')"/>
														</cat_ru:KGOKPO>
													</xsl:if>
												</xsl:for-each>
											</cat_ru:KGOrganizationFeatures>
										</xsl:if>
										<xsl:for-each select="$var267_UnifiedCountryCode">
											<catESAD_cu:CountryA2Code>
												<xsl:value-of select="string(.)"/>
											</catESAD_cu:CountryA2Code>
										</xsl:for-each>
										<xsl:for-each select="$var266_ForeignTradeConsigneeDetails/ns3:BusinessEntityTypeCode">
											<catESAD_cu:BusinessEntityTypeCode>
												<catESAD_cu:UnifiedCode>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:UnifiedCode>
												<catESAD_cu:CodeListId>
													<xsl:value-of select="string(@codeListId)"/>
												</catESAD_cu:CodeListId>
											</catESAD_cu:BusinessEntityTypeCode>
										</xsl:for-each>
										<xsl:for-each select="$var266_ForeignTradeConsigneeDetails/ns3:BusinessEntityTypeName">
											<xsl:call-template name="splitBy">
												<xsl:with-param name="nodeName" select="'BusinessEntityTypeName'"/>
												<xsl:with-param name="nodeNS" select="'urn:customs.ru:CUESADCommonAggregateTypesCust:5.24.0'"/>
												<xsl:with-param name="nodePrefix" select="'catESAD_cu'"/>
												<xsl:with-param name="text" select="."/>
												<xsl:with-param name="chunkSize" select="'150'"/>
											</xsl:call-template>
										</xsl:for-each>
										<xsl:for-each select="$var266_ForeignTradeConsigneeDetails/ns1:CAUniqueCustomsNumberId">
											<xsl:variable name="var289_countryCode" select="@countryCode"/>
											<catESAD_cu:UITN>
												<catESAD_cu:UITNCode>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:UITNCode>
												<xsl:if test="string(boolean($var289_countryCode)) != 'false'">
													<catESAD_cu:CountryCode>
														<xsl:value-of select="string($var289_countryCode)"/>
													</catESAD_cu:CountryCode>
												</xsl:if>
											</catESAD_cu:UITN>
										</xsl:for-each>
									</catESAD_cu:ForeignTradeConsignee>
									<catESAD_cu:DealPassportNumber>
										<xsl:value-of select="string(ns1:TransactionPassportId)"/>
									</catESAD_cu:DealPassportNumber>
									<xsl:for-each select="ns0:ForeignMainContractDetails">
										<catESAD_cu:ForeignMainContractDetails>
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
												<catESAD_cu:DocKindCode>
													<xsl:value-of select="substring(string(.), '1', '5')"/>
												</catESAD_cu:DocKindCode>
											</xsl:for-each>
										</catESAD_cu:ForeignMainContractDetails>
									</xsl:for-each>
									<xsl:for-each select="ns0:ForeignAddContractDetails">
										<catESAD_cu:ForeignAddContractDetails>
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
												<catESAD_cu:DocKindCode>
													<xsl:value-of select="substring(string(.), '1', '5')"/>
												</catESAD_cu:DocKindCode>
											</xsl:for-each>
										</catESAD_cu:ForeignAddContractDetails>
									</xsl:for-each>
									<catESAD_cu:DeliveryTerms>
										<xsl:for-each select="$var265_DeliveryTermsDetails/ns1:PlaceName">
											<catESAD_cu:DeliveryPlace>
												<xsl:value-of select="substring(string(.), '1', '50')"/>
											</catESAD_cu:DeliveryPlace>
										</xsl:for-each>
										<xsl:for-each select="$var265_DeliveryTermsDetails/ns1:DeliveryTermsCode">
											<catESAD_cu:DeliveryTermsStringCode>
												<xsl:value-of select="string(.)"/>
											</catESAD_cu:DeliveryTermsStringCode>
										</xsl:for-each>
										<xsl:for-each select="$var265_DeliveryTermsDetails/ns1:DeliveryKindCode">
											<catESAD_cu:DeliveryTermsRBCode>
												<xsl:value-of select="string(.)"/>
											</catESAD_cu:DeliveryTermsRBCode>
										</xsl:for-each>
									</catESAD_cu:DeliveryTerms>
									<xsl:for-each select="ns0:OriginCountryDetails">
										<catESAD_cu:OriginCountryDetails>
											<catESAD_cu:CountryCode>
												<xsl:value-of select="string(ns1:CACountryCode)"/>
											</catESAD_cu:CountryCode>
											<xsl:for-each select="ns1:ShortCountryName">
												<catESAD_cu:CountryName>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:CountryName>
											</xsl:for-each>
											<xsl:for-each select="ns3:TerritoryCode">
												<catESAD_cu:RBCountryCode>
													<xsl:value-of select="substring(string(.), '1', '3')"/>
												</catESAD_cu:RBCountryCode>
											</xsl:for-each>
										</catESAD_cu:OriginCountryDetails>
									</xsl:for-each>
									<xsl:for-each select="ns1:CustomsValueAmount">
										<catESAD_cu:CustomsCost>
											<xsl:value-of select="string(number(string(.)))"/>
										</catESAD_cu:CustomsCost>
									</xsl:for-each>
									<xsl:for-each select="ns0:GoodsMeasureDetails">
										<xsl:variable name="var290_GoodsMeasure" select="ns1:GoodsMeasure"/>
										<catESAD_cu:GoodsQuantity>
											<cat_ru:GoodsQuantity>
												<xsl:value-of select="string(number(string($var290_GoodsMeasure)))"/>
											</cat_ru:GoodsQuantity>
											<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
												<cat_ru:MeasureUnitQualifierName>
													<xsl:value-of select="substring(string(.), '1', '13')"/>
												</cat_ru:MeasureUnitQualifierName>
											</xsl:for-each>
											<cat_ru:MeasureUnitQualifierCode>
												<xsl:value-of select="substring(string($var290_GoodsMeasure/@measurementUnitCode), '1', '3')"/>
											</cat_ru:MeasureUnitQualifierCode>
										</catESAD_cu:GoodsQuantity>
									</xsl:for-each>
								</catESAD_cu:ForeignTradeContractDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:GoodsItemGroupDetails">
								<xsl:variable name="var291_GoodsDescriptionText" select="ns1:GoodsDescriptionText"/>
								<catESAD_cu:GoodsGroupDescription>
									<catESAD_cu:GoodsDescription>
										<xsl:choose>
											<xsl:when test="string(boolean($var291_GoodsDescriptionText)) != 'false'">
												<xsl:variable name="var292_result">
													<xsl:for-each select="$var291_GoodsDescriptionText">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="$var292_result"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="':'"/>
											</xsl:otherwise>
										</xsl:choose>
									</catESAD_cu:GoodsDescription>
									<xsl:for-each select="ns3:CommodityCode">
										<catESAD_cu:RKTNVED>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:RKTNVED>
									</xsl:for-each>
									<xsl:for-each select="ns3:ObjectOrdinal">
										<catESAD_cu:ObjectOrdinal>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:ObjectOrdinal>
									</xsl:for-each>
									<xsl:for-each select="ns0:CommodityGroupItemDetails">
										<xsl:variable name="var293_CommodityDescriptionDetails" select="ns0:CommodityDescriptionDetails"/>
										<xsl:variable name="var294_WoodDescriptionDetails" select="ns0:WoodDescriptionDetails"/>
										<xsl:variable name="var309.1_ManufacturerDetails" select="ns0:ManufacturerDetails"/>
										<catESAD_cu:GoodsGroupInformation>
											<xsl:choose>
												<xsl:when test="$var309.1_ManufacturerDetails/ns3:SubjectName">
													<xsl:for-each select="$var309.1_ManufacturerDetails/ns3:SubjectName">
														<catESAD_cu:Manufacturer>
															<xsl:value-of select="substring(string(.), '1', '150')"/>
														</catESAD_cu:Manufacturer>
													</xsl:for-each>
												</xsl:when>
												<xsl:when test="not($var309.1_ManufacturerDetails/ns3:SubjectName)">
													<xsl:for-each select="$var309.1_ManufacturerDetails/ns3:SubjectBriefName">
														<catESAD_cu:Manufacturer>
															<xsl:value-of select="substring(string(.), '1', '150')"/>
														</catESAD_cu:Manufacturer>
													</xsl:for-each>
												</xsl:when>
											</xsl:choose>
											<xsl:for-each select="$var309.1_ManufacturerDetails/ns3:TaxpayerId">
												<catESAD_cu:ManufacturerINN>
													<xsl:value-of select="substring(string(.), '1', '12')"/>
												</catESAD_cu:ManufacturerINN>
											</xsl:for-each>
											<xsl:for-each select="$var309.1_ManufacturerDetails/ns3:TaxRegistrationReasonCode">
												<catESAD_cu:ManufacturerKPP>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:ManufacturerKPP>
											</xsl:for-each>
											<xsl:for-each select="$var309.1_ManufacturerDetails/ns2:SubjectAddressDetails/ns3:TerritoryCode">
												<catESAD_cu:ManufacturerOKATO>
													<xsl:value-of select="substring(string(.), '1', '11')"/>
												</catESAD_cu:ManufacturerOKATO>
											</xsl:for-each>
											<xsl:for-each select="$var293_CommodityDescriptionDetails/ns1:TradeMarkName">
												<catESAD_cu:TradeMark>
													<xsl:value-of select="substring(string(.), '1', '150')"/>
												</catESAD_cu:TradeMark>
											</xsl:for-each>
											<xsl:for-each select="$var293_CommodityDescriptionDetails/ns1:ProductionPlaceName">
												<catESAD_cu:ProductionPlaceName>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:ProductionPlaceName>
											</xsl:for-each>
											<xsl:for-each select="$var293_CommodityDescriptionDetails/ns3:ProductMarkName">
												<catESAD_cu:GoodsMark>
													<xsl:value-of select="substring(string(.), '1', '50')"/>
												</catESAD_cu:GoodsMark>
											</xsl:for-each>
											<xsl:for-each select="$var293_CommodityDescriptionDetails/ns3:ProductModelName">
												<catESAD_cu:GoodsModel>
													<xsl:value-of select="substring(string(.), '1', '50')"/>
												</catESAD_cu:GoodsModel>
											</xsl:for-each>
											<xsl:for-each select="$var293_CommodityDescriptionDetails/ns3:ProductId">
												<catESAD_cu:GoodsMarking>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:GoodsMarking>
											</xsl:for-each>
											<xsl:for-each select="$var293_CommodityDescriptionDetails/ns1:StandardName">
												<catESAD_cu:GoodsStandard>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:GoodsStandard>
											</xsl:for-each>
											<xsl:for-each select="$var293_CommodityDescriptionDetails/ns3:ProductSortName">
												<catESAD_cu:GoodsSort>
													<xsl:value-of select="substring(string(.), '1', '50')"/>
												</catESAD_cu:GoodsSort>
											</xsl:for-each>
											<xsl:for-each select="ns0:WoodDescriptionDetails">
												<catESAD_cu:WoodDescriptionDetails>
													<xsl:for-each select="ns1:WoodSortimentName">
														<catESAD_cu:WoodSortiment>
															<xsl:value-of select="substring(string(.), '1', '30')"/>
														</catESAD_cu:WoodSortiment>
													</xsl:for-each>
													<xsl:for-each select="ns1:WoodKindName">
														<catESAD_cu:WoodKind>
															<xsl:value-of select="string(.)"/>
														</catESAD_cu:WoodKind>
													</xsl:for-each>
													<xsl:for-each select="ns3:ProductSortName">
														<catESAD_cu:ProductSortName>
															<xsl:value-of select="string(.)"/>
														</catESAD_cu:ProductSortName>
													</xsl:for-each>
													<xsl:for-each select="ns0:AllowanceDetails">
														<catESAD_cu:AllowanceDetails>
															<xsl:for-each select="ns3:UnifiedLengthMeasure">
																<catESAD_cu:LengthMeasure>
																	<catESAD_cu:MeasuredAmount>
																		<xsl:value-of select="string(number(string(.)))"/>
																	</catESAD_cu:MeasuredAmount>
																	<catESAD_cu:MeasureUnitQualifierCode>
																		<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
																	</catESAD_cu:MeasureUnitQualifierCode>
																</catESAD_cu:LengthMeasure>
															</xsl:for-each>
															<xsl:for-each select="ns3:UnifiedWidthMeasure">
																<catESAD_cu:WidthMeasure>
																	<catESAD_cu:MeasuredAmount>
																		<xsl:value-of select="string(number(string(.)))"/>
																	</catESAD_cu:MeasuredAmount>
																	<catESAD_cu:MeasureUnitQualifierCode>
																		<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
																	</catESAD_cu:MeasureUnitQualifierCode>
																</catESAD_cu:WidthMeasure>
															</xsl:for-each>
															<xsl:for-each select="ns3:UnifiedHeightMeasure">
																<catESAD_cu:HeightMeasure>
																	<catESAD_cu:MeasuredAmount>
																		<xsl:value-of select="string(number(string(.)))"/>
																	</catESAD_cu:MeasuredAmount>
																	<catESAD_cu:MeasureUnitQualifierCode>
																		<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
																	</catESAD_cu:MeasureUnitQualifierCode>
																</catESAD_cu:HeightMeasure>
															</xsl:for-each>
														</catESAD_cu:AllowanceDetails>
													</xsl:for-each>
													<xsl:for-each select="ns0:DeviationDetails">
														<catESAD_cu:DeviationDetails>
															<xsl:for-each select="ns3:UnifiedLengthMeasure">
																<catESAD_cu:LengthMeasure>
																	<catESAD_cu:MeasuredAmount>
																		<xsl:value-of select="string(number(string(.)))"/>
																	</catESAD_cu:MeasuredAmount>
																	<catESAD_cu:MeasureUnitQualifierCode>
																		<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
																	</catESAD_cu:MeasureUnitQualifierCode>
																</catESAD_cu:LengthMeasure>
															</xsl:for-each>
															<xsl:for-each select="ns3:UnifiedWidthMeasure">
																<catESAD_cu:WidthMeasure>
																	<catESAD_cu:MeasuredAmount>
																		<xsl:value-of select="string(number(string(.)))"/>
																	</catESAD_cu:MeasuredAmount>
																	<catESAD_cu:MeasureUnitQualifierCode>
																		<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
																	</catESAD_cu:MeasureUnitQualifierCode>
																</catESAD_cu:WidthMeasure>
															</xsl:for-each>
															<xsl:for-each select="ns3:UnifiedHeightMeasure">
																<catESAD_cu:HeightMeasure>
																	<catESAD_cu:MeasuredAmount>
																		<xsl:value-of select="string(number(string(.)))"/>
																	</catESAD_cu:MeasuredAmount>
																	<catESAD_cu:MeasureUnitQualifierCode>
																		<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
																	</catESAD_cu:MeasureUnitQualifierCode>
																</catESAD_cu:HeightMeasure>
															</xsl:for-each>
														</catESAD_cu:DeviationDetails>
													</xsl:for-each>
													<xsl:for-each select="ns0:DiameterRangeDetails">
														<catESAD_cu:DiameterRangeDetails>
															<xsl:for-each select="ns1:MinRangeMeasure">
																<catESAD_cu:MinRangeMeasure>
																	<cat_ru:GoodsQuantity>
																		<xsl:value-of select="string(number(string(.)))"/>
																	</cat_ru:GoodsQuantity>
																	<cat_ru:MeasureUnitQualifierCode>
																		<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
																	</cat_ru:MeasureUnitQualifierCode>
																</catESAD_cu:MinRangeMeasure>
															</xsl:for-each>
															<xsl:for-each select="ns1:MaxRangeMeasure">
																<catESAD_cu:MaxRangeMeasure>
																	<cat_ru:GoodsQuantity>
																		<xsl:value-of select="string(number(string(.)))"/>
																	</cat_ru:GoodsQuantity>
																	<cat_ru:MeasureUnitQualifierCode>
																		<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
																	</cat_ru:MeasureUnitQualifierCode>
																</catESAD_cu:MaxRangeMeasure>
															</xsl:for-each>
														</catESAD_cu:DiameterRangeDetails>
													</xsl:for-each>
													<xsl:for-each select="ns1:ContractVolumeMeasure">
														<catESAD_cu:ContractVolumeMeasure>
															<cat_ru:GoodsQuantity>
																<xsl:value-of select="string(number(string(.)))"/>
															</cat_ru:GoodsQuantity>
															<cat_ru:MeasureUnitQualifierCode>
																<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
															</cat_ru:MeasureUnitQualifierCode>
														</catESAD_cu:ContractVolumeMeasure>
													</xsl:for-each>
													<xsl:for-each select="ns1:FactVolumeMeasure">
														<catESAD_cu:FactVolumeMeasure>
															<cat_ru:GoodsQuantity>
																<xsl:value-of select="string(number(string(.)))"/>
															</cat_ru:GoodsQuantity>
															<cat_ru:MeasureUnitQualifierCode>
																<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
															</cat_ru:MeasureUnitQualifierCode>
														</catESAD_cu:FactVolumeMeasure>
													</xsl:for-each>
												</catESAD_cu:WoodDescriptionDetails>
											</xsl:for-each>
											<xsl:for-each select="ns2:UnifiedOverallDimensionDetails">
												<catESAD_cu:Dimensions>
													<xsl:for-each select="ns3:UnifiedLengthMeasure">
														<catESAD_cu:LengthMeasure>
															<catESAD_cu:MeasuredAmount>
																<xsl:value-of select="string(number(string(.)))"/>
															</catESAD_cu:MeasuredAmount>
															<catESAD_cu:MeasureUnitQualifierCode>
																<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
															</catESAD_cu:MeasureUnitQualifierCode>
														</catESAD_cu:LengthMeasure>
													</xsl:for-each>
													<xsl:for-each select="ns3:UnifiedWidthMeasure">
														<catESAD_cu:WidthMeasure>
															<catESAD_cu:MeasuredAmount>
																<xsl:value-of select="string(number(string(.)))"/>
															</catESAD_cu:MeasuredAmount>
															<catESAD_cu:MeasureUnitQualifierCode>
																<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
															</catESAD_cu:MeasureUnitQualifierCode>
														</catESAD_cu:WidthMeasure>
													</xsl:for-each>
													<xsl:for-each select="ns3:UnifiedHeightMeasure">
														<catESAD_cu:HeightMeasure>
															<catESAD_cu:MeasuredAmount>
																<xsl:value-of select="string(number(string(.)))"/>
															</catESAD_cu:MeasuredAmount>
															<catESAD_cu:MeasureUnitQualifierCode>
																<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
															</catESAD_cu:MeasureUnitQualifierCode>
														</catESAD_cu:HeightMeasure>
													</xsl:for-each>
												</catESAD_cu:Dimensions>
											</xsl:for-each>
											<xsl:for-each select="$var293_CommodityDescriptionDetails/ns3:ManufactureDate">
												<catESAD_cu:DateIssue>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:DateIssue>
											</xsl:for-each>
											<xsl:for-each select="$var293_CommodityDescriptionDetails/ns3:ProductInstanceId">
												<catESAD_cu:SerialNumber>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:SerialNumber>
											</xsl:for-each>
											<xsl:for-each select="ns0:GoodsMeasureDetails">
												<xsl:variable name="var295_GoodsMeasure" select="ns1:GoodsMeasure"/>
												<catESAD_cu:GoodsGroupQuantity>
													<catESAD_cu:GoodsQuantity>
														<xsl:value-of select="string(number(string($var295_GoodsMeasure)))"/>
													</catESAD_cu:GoodsQuantity>
													<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
														<catESAD_cu:MeasureUnitQualifierName>
															<xsl:value-of select="string(.)"/>
														</catESAD_cu:MeasureUnitQualifierName>
													</xsl:for-each>
													<catESAD_cu:MeasureUnitQualifierCode>
														<xsl:value-of select="string($var295_GoodsMeasure/@measurementUnitCode)"/>
													</catESAD_cu:MeasureUnitQualifierCode>
												</catESAD_cu:GoodsGroupQuantity>
											</xsl:for-each>
											<xsl:for-each select="ns1:LineId">
												<catESAD_cu:RecordId>
													<xsl:value-of select="substring(string(.), number('1'), number('36'))"/>
												</catESAD_cu:RecordId>
											</xsl:for-each>
										</catESAD_cu:GoodsGroupInformation>
									</xsl:for-each>
								</catESAD_cu:GoodsGroupDescription>
							</xsl:for-each>
							<xsl:for-each select="ns0:PreferenceDetails">
								<catESAD_cu:Preferencii>
									<catESAD_cu:CustomsTax>
										<xsl:value-of select="string(ns1:CustomsClearanceChargesPrefCode)"/>
									</catESAD_cu:CustomsTax>
									<catESAD_cu:CustomsDuty>
										<xsl:value-of select="string(ns1:CustomsDutyPrefCode)"/>
									</catESAD_cu:CustomsDuty>
									<catESAD_cu:Excise>
										<xsl:value-of select="substring(string(ns1:ExcisePrefCode), '1', '1')"/>
									</catESAD_cu:Excise>
									<catESAD_cu:Rate>
										<xsl:value-of select="string(ns1:VATPrefCode)"/>
									</catESAD_cu:Rate>
								</catESAD_cu:Preferencii>
							</xsl:for-each>
							<xsl:for-each select="ns0:CIMDetails">
								<catESAD_cu:CIMIdDetails>
									<xsl:for-each select="ns1:CIMMarkingCode">
										<catESAD_cu:CIMMarkingFlag>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:CIMMarkingFlag>
									</xsl:for-each>
									<xsl:for-each select="ns1:CIMQuantity">
										<catESAD_cu:CIMQuantity>
											<xsl:value-of select="string(floor(number(string(.))))"/>
										</catESAD_cu:CIMQuantity>
									</xsl:for-each>
									<xsl:for-each select="ns0:CIMListDetails">
										<catESAD_cu:CIMList>
											<xsl:for-each select="ns1:VisualIdentifierCIMId">
												<catESAD_cu:CIMID>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:CIMID>
											</xsl:for-each>
										</catESAD_cu:CIMList>
									</xsl:for-each>
									<xsl:for-each select="ns0:CIMRangeDetails">
										<catESAD_cu:CIMRange>
											<catESAD_cu:FirstCIMID>
												<xsl:value-of select="string(ns1:FirstVisualIdentifierCIMId)"/>
											</catESAD_cu:FirstCIMID>
											<catESAD_cu:LastCIMID>
												<xsl:value-of select="string(ns1:LastVisualIdentifierCIMId)"/>
											</catESAD_cu:LastCIMID>
										</catESAD_cu:CIMRange>
									</xsl:for-each>
								</catESAD_cu:CIMIdDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:DTIdentificationMeansDetails">
								<catESAD_cu:DTIdentificationMeansDetails>
									<catESAD_cu:CIMQuantity>
										<xsl:value-of select="string(floor(number(string(ns1:CIMQuantity))))"/>
									</catESAD_cu:CIMQuantity>
									<xsl:for-each select="ns0:IdentificationMeansDetails">
										<catESAD_cu:IdentificationMeansDetails>
											<xsl:for-each select="ns1:AggregationKindCode">
												<catESAD_cu:AggregationKindCode>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:AggregationKindCode>
											</xsl:for-each>
											<xsl:for-each select="ns0:IdentificationMeansListDetails">
												<catESAD_cu:IdentificationMeansListDetails>
													<xsl:for-each select="ns0:IdentificationMeansItemDetails">
														<catESAD_cu:IdentificationMeansItemDetails>
															<xsl:for-each select="ns1:IdentificationMeansKindCode">
																<catESAD_cu:IdentificationMeansKindCode>
																	<xsl:value-of select="string(.)"/>
																</catESAD_cu:IdentificationMeansKindCode>
															</xsl:for-each>
															<xsl:for-each select="ns0:IdentificationMeansDataUnitDetails">
																<catESAD_cu:IdentificationMeansDataUnitDetails>
																	<xsl:for-each select="ns1:AIId">
																		<catESAD_cu:AIId>
																			<xsl:value-of select="string(.)"/>
																		</catESAD_cu:AIId>
																	</xsl:for-each>
																	<catESAD_cu:IdentifacationMeansUnitCharacterValueId>
																		<xsl:value-of select="string(ns1:IdentifacationMeansUnitCharacterValueId)"/>
																	</catESAD_cu:IdentifacationMeansUnitCharacterValueId>
																</catESAD_cu:IdentificationMeansDataUnitDetails>
															</xsl:for-each>
														</catESAD_cu:IdentificationMeansItemDetails>
													</xsl:for-each>
												</catESAD_cu:IdentificationMeansListDetails>
											</xsl:for-each>
											<xsl:for-each select="ns0:IdentificationMeansRangeDetails">
												<xsl:variable name="var2_LastIdentificationMeansItemDet" select="ns0:LastIdentificationMeansItemDetails"/>
												<xsl:variable name="var3_FirstIdentificationMeansItemDe" select="ns0:FirstIdentificationMeansItemDetails"/>
												<catESAD_cu:IdentificationMeansRangeDetails>
													<catESAD_cu:FirstIdentificationMeansItemDetails>
														<xsl:for-each select="$var3_FirstIdentificationMeansItemDe/ns1:IdentificationMeansKindCode">
															<catESAD_cu:IdentificationMeansKindCode>
																<xsl:value-of select="string(.)"/>
															</catESAD_cu:IdentificationMeansKindCode>
														</xsl:for-each>
														<xsl:for-each select="$var3_FirstIdentificationMeansItemDe/ns0:IdentificationMeansDataUnitDetails">
															<catESAD_cu:IdentificationMeansDataUnitDetails>
																<xsl:for-each select="ns1:AIId">
																	<catESAD_cu:AIId>
																		<xsl:value-of select="string(.)"/>
																	</catESAD_cu:AIId>
																</xsl:for-each>
																<catESAD_cu:IdentifacationMeansUnitCharacterValueId>
																	<xsl:value-of select="string(ns1:IdentifacationMeansUnitCharacterValueId)"/>
																</catESAD_cu:IdentifacationMeansUnitCharacterValueId>
															</catESAD_cu:IdentificationMeansDataUnitDetails>
														</xsl:for-each>
													</catESAD_cu:FirstIdentificationMeansItemDetails>
													<catESAD_cu:LastIdentificationMeansItemDetails>
														<xsl:for-each select="$var2_LastIdentificationMeansItemDet/ns1:IdentificationMeansKindCode">
															<catESAD_cu:IdentificationMeansKindCode>
																<xsl:value-of select="string(.)"/>
															</catESAD_cu:IdentificationMeansKindCode>
														</xsl:for-each>
														<xsl:for-each select="$var2_LastIdentificationMeansItemDet/ns0:IdentificationMeansDataUnitDetails">
															<catESAD_cu:IdentificationMeansDataUnitDetails>
																<xsl:for-each select="ns1:AIId">
																	<catESAD_cu:AIId>
																		<xsl:value-of select="string(.)"/>
																	</catESAD_cu:AIId>
																</xsl:for-each>
																<catESAD_cu:IdentifacationMeansUnitCharacterValueId>
																	<xsl:value-of select="string(ns1:IdentifacationMeansUnitCharacterValueId)"/>
																</catESAD_cu:IdentifacationMeansUnitCharacterValueId>
															</catESAD_cu:IdentificationMeansDataUnitDetails>
														</xsl:for-each>
													</catESAD_cu:LastIdentificationMeansItemDetails>
												</catESAD_cu:IdentificationMeansRangeDetails>
											</xsl:for-each>
											<xsl:for-each select="ns1:IdentifacationMeansCustomsId[1]">
												<catESAD_cu:IdentifacationMeansCustomsId>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:IdentifacationMeansCustomsId>
											</xsl:for-each>
										</catESAD_cu:IdentificationMeansDetails>
									</xsl:for-each>
								</catESAD_cu:DTIdentificationMeansDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:GoodsTraceabilityMeasureDetails">
								<xsl:variable name="var303_GoodsMeasure" select="ns1:GoodsMeasure"/>
								<catESAD_cu:GoodsTraceabilityMeasureDetails>
									<catESAD_cu:GoodsQuantity>
										<xsl:value-of select="string(number(string($var303_GoodsMeasure)))"/>
									</catESAD_cu:GoodsQuantity>
									<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
										<catESAD_cu:MeasureUnitQualifierName>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:MeasureUnitQualifierName>
									</xsl:for-each>
									<catESAD_cu:MeasureUnitQualifierCode>
										<xsl:value-of select="string($var303_GoodsMeasure/@measurementUnitCode)"/>
									</catESAD_cu:MeasureUnitQualifierCode>
								</catESAD_cu:GoodsTraceabilityMeasureDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:WarehousingGoodsItemDetails">
								<xsl:variable name="var296_GoodsDescriptionText" select="ns1:GoodsDescriptionText"/>
								<xsl:variable name="var297_ReferenceLineId" select="ns1:ReferenceLineId"/>
								<catESAD_cu:GoodsSTZ>
									<xsl:variable name="var298_result">
										<xsl:choose>
											<xsl:when test="string(boolean($var297_ReferenceLineId)) != 'false'">
												<xsl:for-each select="$var297_ReferenceLineId">
													<xsl:value-of select="substring(string(.), '1', '5')"/>
												</xsl:for-each>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="'0'"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:variable>
									<catESAD_cu:LineNumber>
										<xsl:value-of select="string(number($var298_result))"/>
									</catESAD_cu:LineNumber>
									<xsl:choose>
										<xsl:when test="string(boolean($var296_GoodsDescriptionText)) != 'false'">
											<xsl:for-each select="$var296_GoodsDescriptionText">
												<catESAD_cu:GoodsDescription>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:GoodsDescription>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<catESAD_cu:GoodsDescription>не указано</catESAD_cu:GoodsDescription>
										</xsl:otherwise>
									</xsl:choose>
									<xsl:for-each select="ns0:GoodsMeasureDetails">
										<xsl:variable name="var299_GoodsMeasure" select="ns1:GoodsMeasure"/>
										<catESAD_cu:SupplementaryQuantity>
											<cat_ru:GoodsQuantity>
												<xsl:value-of select="string(number(string($var299_GoodsMeasure)))"/>
											</cat_ru:GoodsQuantity>
											<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
												<cat_ru:MeasureUnitQualifierName>
													<xsl:value-of select="substring(string(.),'1', '13')"/>
												</cat_ru:MeasureUnitQualifierName>
											</xsl:for-each>
											<cat_ru:MeasureUnitQualifierCode>
												<xsl:value-of select="substring(string($var299_GoodsMeasure/@measurementUnitCode), '1', '3')"/>
											</cat_ru:MeasureUnitQualifierCode>
										</catESAD_cu:SupplementaryQuantity>
									</xsl:for-each>
									<xsl:for-each select="ns0:GoodsItemGroupDetails">
										<xsl:variable name="var300_GoodsDescriptionText" select="ns1:GoodsDescriptionText"/>
										<catESAD_cu:GoodsGroupDescription>
											<xsl:choose>
												<xsl:when test="string(boolean($var300_GoodsDescriptionText)) != 'false'">
													<xsl:for-each select="$var300_GoodsDescriptionText">
														<catESAD_cu:GoodsDescription>
															<xsl:value-of select="string(.)"/>
														</catESAD_cu:GoodsDescription>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<catESAD_cu:GoodsDescription>:</catESAD_cu:GoodsDescription>
												</xsl:otherwise>
											</xsl:choose>
											<xsl:for-each select="ns3:CommodityCode">
												<catESAD_cu:RKTNVED>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:RKTNVED>
											</xsl:for-each>
											<xsl:for-each select="ns3:ObjectOrdinal">
												<catESAD_cu:ObjectOrdinal>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:ObjectOrdinal>
											</xsl:for-each>
											<xsl:for-each select="ns0:CommodityGroupItemDetails">
												<xsl:variable name="var301_CommodityDescriptionDetails" select="ns0:CommodityDescriptionDetails"/>
												<xsl:variable name="var302_WoodDescriptionDetails" select="ns0:WoodDescriptionDetails"/>
												<xsl:variable name="var309.2_ManufacturerDetails" select="ns0:ManufacturerDetails"/>
												<catESAD_cu:GoodsGroupInformation>
													<xsl:choose>
														<xsl:when test="$var309.2_ManufacturerDetails/ns3:SubjectName">
															<xsl:for-each select="$var309.2_ManufacturerDetails/ns3:SubjectName">
																<catESAD_cu:Manufacturer>
																	<xsl:value-of select="substring(string(.), '1', '150')"/>
																</catESAD_cu:Manufacturer>
															</xsl:for-each>
														</xsl:when>
														<xsl:when test="not($var309.2_ManufacturerDetails/ns3:SubjectName)">
															<xsl:for-each select="$var309.2_ManufacturerDetails/ns3:SubjectBriefName">
																<catESAD_cu:Manufacturer>
																	<xsl:value-of select="substring(string(.), '1', '150')"/>
																</catESAD_cu:Manufacturer>
															</xsl:for-each>
														</xsl:when>
													</xsl:choose>
													<xsl:for-each select="$var309.2_ManufacturerDetails/ns3:TaxpayerId">
														<catESAD_cu:ManufacturerINN>
															<xsl:value-of select="substring(string(.), '1', '12')"/>
														</catESAD_cu:ManufacturerINN>
													</xsl:for-each>
													<xsl:for-each select="$var309.2_ManufacturerDetails/ns3:TaxRegistrationReasonCode">
														<catESAD_cu:ManufacturerKPP>
															<xsl:value-of select="string(.)"/>
														</catESAD_cu:ManufacturerKPP>
													</xsl:for-each>
													<xsl:for-each select="$var309.2_ManufacturerDetails/ns2:SubjectAddressDetails/ns3:TerritoryCode">
														<catESAD_cu:ManufacturerOKATO>
															<xsl:value-of select="substring(string(.), '1', '11')"/>
														</catESAD_cu:ManufacturerOKATO>
													</xsl:for-each>
													<xsl:for-each select="$var301_CommodityDescriptionDetails/ns1:TradeMarkName">
														<catESAD_cu:TradeMark>
															<xsl:value-of select="substring(string(.), '1', '150')"/>
														</catESAD_cu:TradeMark>
													</xsl:for-each>
													<xsl:for-each select="$var301_CommodityDescriptionDetails/ns1:ProductionPlaceName">
														<catESAD_cu:ProductionPlaceName>
															<xsl:value-of select="string(.)"/>
														</catESAD_cu:ProductionPlaceName>
													</xsl:for-each>
													<xsl:for-each select="$var301_CommodityDescriptionDetails/ns3:ProductMarkName">
														<catESAD_cu:GoodsMark>
															<xsl:value-of select="substring(string(.), '1', '50')"/>
														</catESAD_cu:GoodsMark>
													</xsl:for-each>
													<xsl:for-each select="$var301_CommodityDescriptionDetails/ns3:ProductModelName">
														<catESAD_cu:GoodsModel>
															<xsl:value-of select="substring(string(.), '1', '50')"/>
														</catESAD_cu:GoodsModel>
													</xsl:for-each>
													<xsl:for-each select="$var301_CommodityDescriptionDetails/ns3:ProductId">
														<catESAD_cu:GoodsMarking>
															<xsl:value-of select="string(.)"/>
														</catESAD_cu:GoodsMarking>
													</xsl:for-each>
													<xsl:for-each select="$var301_CommodityDescriptionDetails/ns1:StandardName">
														<catESAD_cu:GoodsStandard>
															<xsl:value-of select="string(.)"/>
														</catESAD_cu:GoodsStandard>
													</xsl:for-each>
													<xsl:for-each select="$var301_CommodityDescriptionDetails/ns3:ProductSortName">
														<catESAD_cu:GoodsSort>
															<xsl:value-of select="substring(string(.), '1', '50')"/>
														</catESAD_cu:GoodsSort>
													</xsl:for-each>
													<xsl:for-each select="ns0:WoodDescriptionDetails">
														<catESAD_cu:WoodDescriptionDetails>
															<xsl:for-each select="ns1:WoodSortimentName">
																<catESAD_cu:WoodSortiment>
																	<xsl:value-of select="substring(string(.), '1', '30')"/>
																</catESAD_cu:WoodSortiment>
															</xsl:for-each>
															<xsl:for-each select="ns1:WoodKindName">
																<catESAD_cu:WoodKind>
																	<xsl:value-of select="string(.)"/>
																</catESAD_cu:WoodKind>
															</xsl:for-each>
															<xsl:for-each select="ns3:ProductSortName">
																<catESAD_cu:ProductSortName>
																	<xsl:value-of select="string(.)"/>
																</catESAD_cu:ProductSortName>
															</xsl:for-each>
															<xsl:for-each select="ns0:AllowanceDetails">
																<catESAD_cu:AllowanceDetails>
																	<xsl:for-each select="ns3:UnifiedLengthMeasure">
																		<catESAD_cu:LengthMeasure>
																			<catESAD_cu:MeasuredAmount>
																				<xsl:value-of select="string(number(string(.)))"/>
																			</catESAD_cu:MeasuredAmount>
																			<catESAD_cu:MeasureUnitQualifierCode>
																				<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
																			</catESAD_cu:MeasureUnitQualifierCode>
																		</catESAD_cu:LengthMeasure>
																	</xsl:for-each>
																	<xsl:for-each select="ns3:UnifiedWidthMeasure">
																		<catESAD_cu:WidthMeasure>
																			<catESAD_cu:MeasuredAmount>
																				<xsl:value-of select="string(number(string(.)))"/>
																			</catESAD_cu:MeasuredAmount>
																			<catESAD_cu:MeasureUnitQualifierCode>
																				<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
																			</catESAD_cu:MeasureUnitQualifierCode>
																		</catESAD_cu:WidthMeasure>
																	</xsl:for-each>
																	<xsl:for-each select="ns3:UnifiedHeightMeasure">
																		<catESAD_cu:HeightMeasure>
																			<catESAD_cu:MeasuredAmount>
																				<xsl:value-of select="string(number(string(.)))"/>
																			</catESAD_cu:MeasuredAmount>
																			<catESAD_cu:MeasureUnitQualifierCode>
																				<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
																			</catESAD_cu:MeasureUnitQualifierCode>
																		</catESAD_cu:HeightMeasure>
																	</xsl:for-each>
																</catESAD_cu:AllowanceDetails>
															</xsl:for-each>
															<xsl:for-each select="ns0:DeviationDetails">
																<catESAD_cu:DeviationDetails>
																	<xsl:for-each select="ns3:UnifiedLengthMeasure">
																		<catESAD_cu:LengthMeasure>
																			<catESAD_cu:MeasuredAmount>
																				<xsl:value-of select="string(number(string(.)))"/>
																			</catESAD_cu:MeasuredAmount>
																			<catESAD_cu:MeasureUnitQualifierCode>
																				<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
																			</catESAD_cu:MeasureUnitQualifierCode>
																		</catESAD_cu:LengthMeasure>
																	</xsl:for-each>
																	<xsl:for-each select="ns3:UnifiedWidthMeasure">
																		<catESAD_cu:WidthMeasure>
																			<catESAD_cu:MeasuredAmount>
																				<xsl:value-of select="string(number(string(.)))"/>
																			</catESAD_cu:MeasuredAmount>
																			<catESAD_cu:MeasureUnitQualifierCode>
																				<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
																			</catESAD_cu:MeasureUnitQualifierCode>
																		</catESAD_cu:WidthMeasure>
																	</xsl:for-each>
																	<xsl:for-each select="ns3:UnifiedHeightMeasure">
																		<catESAD_cu:HeightMeasure>
																			<catESAD_cu:MeasuredAmount>
																				<xsl:value-of select="string(number(string(.)))"/>
																			</catESAD_cu:MeasuredAmount>
																			<catESAD_cu:MeasureUnitQualifierCode>
																				<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
																			</catESAD_cu:MeasureUnitQualifierCode>
																		</catESAD_cu:HeightMeasure>
																	</xsl:for-each>
																</catESAD_cu:DeviationDetails>
															</xsl:for-each>
															<xsl:for-each select="ns0:DiameterRangeDetails">
																<catESAD_cu:DiameterRangeDetails>
																	<xsl:for-each select="ns1:MinRangeMeasure">
																		<catESAD_cu:MinRangeMeasure>
																			<cat_ru:GoodsQuantity>
																				<xsl:value-of select="string(number(string(.)))"/>
																			</cat_ru:GoodsQuantity>
																			<cat_ru:MeasureUnitQualifierCode>
																				<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
																			</cat_ru:MeasureUnitQualifierCode>
																		</catESAD_cu:MinRangeMeasure>
																	</xsl:for-each>
																	<xsl:for-each select="ns1:MaxRangeMeasure">
																		<catESAD_cu:MaxRangeMeasure>
																			<cat_ru:GoodsQuantity>
																				<xsl:value-of select="string(number(string(.)))"/>
																			</cat_ru:GoodsQuantity>
																			<cat_ru:MeasureUnitQualifierCode>
																				<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
																			</cat_ru:MeasureUnitQualifierCode>
																		</catESAD_cu:MaxRangeMeasure>
																	</xsl:for-each>
																</catESAD_cu:DiameterRangeDetails>
															</xsl:for-each>
															<xsl:for-each select="ns1:ContractVolumeMeasure">
																<catESAD_cu:ContractVolumeMeasure>
																	<cat_ru:GoodsQuantity>
																		<xsl:value-of select="string(number(string(.)))"/>
																	</cat_ru:GoodsQuantity>
																	<cat_ru:MeasureUnitQualifierCode>
																		<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
																	</cat_ru:MeasureUnitQualifierCode>
																</catESAD_cu:ContractVolumeMeasure>
															</xsl:for-each>
															<xsl:for-each select="ns1:FactVolumeMeasure">
																<catESAD_cu:FactVolumeMeasure>
																	<cat_ru:GoodsQuantity>
																		<xsl:value-of select="string(number(string(.)))"/>
																	</cat_ru:GoodsQuantity>
																	<cat_ru:MeasureUnitQualifierCode>
																		<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
																	</cat_ru:MeasureUnitQualifierCode>
																</catESAD_cu:FactVolumeMeasure>
															</xsl:for-each>
														</catESAD_cu:WoodDescriptionDetails>
													</xsl:for-each>
													<xsl:for-each select="ns2:UnifiedOverallDimensionDetails">
														<catESAD_cu:Dimensions>
															<xsl:for-each select="ns3:UnifiedLengthMeasure">
																<catESAD_cu:LengthMeasure>
																	<catESAD_cu:MeasuredAmount>
																		<xsl:value-of select="string(number(string(.)))"/>
																	</catESAD_cu:MeasuredAmount>
																	<catESAD_cu:MeasureUnitQualifierCode>
																		<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
																	</catESAD_cu:MeasureUnitQualifierCode>
																</catESAD_cu:LengthMeasure>
															</xsl:for-each>
															<xsl:for-each select="ns3:UnifiedWidthMeasure">
																<catESAD_cu:WidthMeasure>
																	<catESAD_cu:MeasuredAmount>
																		<xsl:value-of select="string(number(string(.)))"/>
																	</catESAD_cu:MeasuredAmount>
																	<catESAD_cu:MeasureUnitQualifierCode>
																		<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
																	</catESAD_cu:MeasureUnitQualifierCode>
																</catESAD_cu:WidthMeasure>
															</xsl:for-each>
															<xsl:for-each select="ns3:UnifiedHeightMeasure">
																<catESAD_cu:HeightMeasure>
																	<catESAD_cu:MeasuredAmount>
																		<xsl:value-of select="string(number(string(.)))"/>
																	</catESAD_cu:MeasuredAmount>
																	<catESAD_cu:MeasureUnitQualifierCode>
																		<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
																	</catESAD_cu:MeasureUnitQualifierCode>
																</catESAD_cu:HeightMeasure>
															</xsl:for-each>
														</catESAD_cu:Dimensions>
													</xsl:for-each>
													<xsl:for-each select="$var301_CommodityDescriptionDetails/ns3:ManufactureDate">
														<catESAD_cu:DateIssue>
															<xsl:value-of select="string(.)"/>
														</catESAD_cu:DateIssue>
													</xsl:for-each>
													<xsl:for-each select="$var301_CommodityDescriptionDetails/ns3:ProductInstanceId">
														<catESAD_cu:SerialNumber>
															<xsl:value-of select="string(.)"/>
														</catESAD_cu:SerialNumber>
													</xsl:for-each>
													<xsl:for-each select="ns0:GoodsMeasureDetails">
														<xsl:variable name="var303_GoodsMeasure" select="ns1:GoodsMeasure"/>
														<catESAD_cu:GoodsGroupQuantity>
															<catESAD_cu:GoodsQuantity>
																<xsl:value-of select="string(number(string($var303_GoodsMeasure)))"/>
															</catESAD_cu:GoodsQuantity>
															<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
																<catESAD_cu:MeasureUnitQualifierName>
																	<xsl:value-of select="string(.)"/>
																</catESAD_cu:MeasureUnitQualifierName>
															</xsl:for-each>
															<catESAD_cu:MeasureUnitQualifierCode>
																<xsl:value-of select="string($var303_GoodsMeasure/@measurementUnitCode)"/>
															</catESAD_cu:MeasureUnitQualifierCode>
														</catESAD_cu:GoodsGroupQuantity>
													</xsl:for-each>
													<xsl:for-each select="ns1:LineId">
														<catESAD_cu:RecordId>
															<xsl:value-of select="substring(string(.), number('1'), number('36'))"/>
														</catESAD_cu:RecordId>
													</xsl:for-each>
												</catESAD_cu:GoodsGroupInformation>
											</xsl:for-each>
										</catESAD_cu:GoodsGroupDescription>
									</xsl:for-each>
								</catESAD_cu:GoodsSTZ>
							</xsl:for-each>
							<xsl:for-each select="ns1:CustomsValuePreviousAmount">
								<KDTout:PreviousCustomsCost>
									<xsl:value-of select="string(.)"/>
								</KDTout:PreviousCustomsCost>
							</xsl:for-each>
							<xsl:for-each select="ns1:GDCConsignmentItemOrdinal">
								<KDTout:KDTGoodsNumeric>
									<xsl:value-of select="string(.)"/>
								</KDTout:KDTGoodsNumeric>
							</xsl:for-each>
							<xsl:for-each select="ns0:PresentedDocDetails">
								<xsl:variable name="var305_DocArchIdDetails" select="ns0:DocArchIdDetails"/>
								<xsl:variable name="var306_DocKindCode" select="ns3:DocKindCode"/>
								<xsl:variable name="var320_LicensedGoodsDetails" select="ns0:LicensedGoodsDetails"/>
								<KDTout:KDToutPresentedDocument>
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
									<xsl:for-each select="ns3:CustomsOfficeCode">
										<catESAD_cu:CustomsCode>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:CustomsCode>
									</xsl:for-each>
									<catESAD_cu:PresentedDocumentModeCode>
										<xsl:choose>
											<xsl:when test="string(boolean($var306_DocKindCode)) != 'false'">
												<xsl:for-each select="$var306_DocKindCode">
													<xsl:value-of select="substring(string(.), '1', '5')"/>
												</xsl:for-each>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="'00000'"/>
											</xsl:otherwise>
										</xsl:choose>
									</catESAD_cu:PresentedDocumentModeCode>
									<xsl:for-each select="ns3:DocStartDate">
										<catESAD_cu:DocumentBeginActionsDate>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:DocumentBeginActionsDate>
									</xsl:for-each>
									<xsl:for-each select="ns3:DocValidityDate">
										<catESAD_cu:DocumentEndActionsDate>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:DocumentEndActionsDate>
									</xsl:for-each>
									<xsl:for-each select="ns1:TemporaryImportKindCode">
										<catESAD_cu:TemporaryImportCode>
											<xsl:value-of select="string(number(string(.)))"/>
										</catESAD_cu:TemporaryImportCode>
									</xsl:for-each>
									<xsl:for-each select="ns3:EventDate">
										<catESAD_cu:TemporaryStorageImportDate>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:TemporaryStorageImportDate>
									</xsl:for-each>
									<xsl:for-each select="ns1:CustomsTaxModeCode">
										<catESAD_cu:CustomsPaymentModeCodeType>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:CustomsPaymentModeCodeType>
									</xsl:for-each>
									<xsl:for-each select="ns1:SupplyStatusIndicator">
										<xsl:variable name="var307_resultof_cast" select="string(.)"/>
										<xsl:if test="string(((normalize-space($var307_resultof_cast) = 'true') or (normalize-space($var307_resultof_cast) = '1'))) != 'false'">
											<catESAD_cu:SupplyStatus>11</catESAD_cu:SupplyStatus>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="ns3:UnifiedCountryCode">
										<catESAD_cu:CountryCode>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:CountryCode>
									</xsl:for-each>
									<xsl:for-each select="ns1:DocumentQuantity">
										<catESAD_cu:TotalDocuments>
											<xsl:value-of select="string(number(substring(string(floor(number(string(.)))), '1', '3')))"/>
										</catESAD_cu:TotalDocuments>
									</xsl:for-each>
									<xsl:for-each select="ns1:DocAddInfoCode">
										<catESAD_cu:PreferenciiDocID>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:PreferenciiDocID>
									</xsl:for-each>
									<xsl:for-each select="ns1:CAValueAmount">
										<catESAD_cu:ProcessingGoodsCostInfo>
											<catESAD_cu:ProcessingGoodsCost>
												<xsl:value-of select="string(number(string(.)))"/>
											</catESAD_cu:ProcessingGoodsCost>
											<catESAD_cu:ProcessingGoodsCostCurrencyCode>
												<xsl:value-of select="string(@currencyCode)"/>
											</catESAD_cu:ProcessingGoodsCostCurrencyCode>
										</catESAD_cu:ProcessingGoodsCostInfo>
									</xsl:for-each>
									<xsl:for-each select="ns1:LineId">
										<catESAD_cu:RecordID>
											<xsl:value-of select="substring(string(.), '1', '36')"/>
										</catESAD_cu:RecordID>
									</xsl:for-each>
									<xsl:for-each select="ns3:AuthorityId">
										<catESAD_cu:ExecutiveBodyID>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:ExecutiveBodyID>
									</xsl:for-each>
									<xsl:for-each select="ns3:AuthorityName">
										<xsl:call-template name="splitBy">
											<xsl:with-param name="nodeName" select="'ExecutiveName'"/>
											<xsl:with-param name="nodeNS" select="'urn:customs.ru:CUESADCommonAggregateTypesCust:5.24.0'"/>
											<xsl:with-param name="nodePrefix" select="'catESAD_cu'"/>
											<xsl:with-param name="text" select="."/>
											<xsl:with-param name="chunkSize" select="'150'"/>
										</xsl:call-template>
									</xsl:for-each>
									<xsl:for-each select="$var320_LicensedGoodsDetails">
										<catESAD_cu:LicenseGoods>
											<xsl:for-each select="ns1:LicenseAnnexOrdinal">
												<catESAD_cu:AppNumber>
													<xsl:value-of select="string(floor(number(string(.))))"/>
												</catESAD_cu:AppNumber>
											</xsl:for-each>
											<catESAD_cu:GoodsNumericLic>
												<xsl:value-of select="string(floor(number(string(ns1:ConsignmentItemOrdinal))))"/>
											</catESAD_cu:GoodsNumericLic>
										</catESAD_cu:LicenseGoods>
									</xsl:for-each>
									<xsl:if test="string((boolean($var305_DocArchIdDetails) or boolean($var320_LicensedGoodsDetails))) != 'false'">
										<catESAD_cu:RFG44PresentedDocId>
											<xsl:for-each select="$var305_DocArchIdDetails">
												<catESAD_cu:ElectronicDocumentID>
													<xsl:value-of select="string(ns1:EDocArchId)"/>
												</catESAD_cu:ElectronicDocumentID>
											</xsl:for-each>
											<xsl:for-each select="$var305_DocArchIdDetails/ns1:EArchId">
												<catESAD_cu:ElectronicArchID>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:ElectronicArchID>
											</xsl:for-each>
											<xsl:for-each select="ns1:EDocCode">
												<catESAD_cu:DocumentModeID>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:DocumentModeID>
											</xsl:for-each>
										</catESAD_cu:RFG44PresentedDocId>
									</xsl:if>
									<xsl:for-each select="ns1:TIRPageOrdinal">
										<RUDECLcat:TIRPageNumber>
											<xsl:value-of select="string(number(substring(string(floor(number(string(.)))), '1', '2')))"/>
										</RUDECLcat:TIRPageNumber>
									</xsl:for-each>
									<xsl:for-each select="ns1:TIRHolderId">
										<RUDECLcat:TIRHolderID>
											<xsl:value-of select="string(.)"/>
										</RUDECLcat:TIRHolderID>
									</xsl:for-each>
									<xsl:for-each select="ns0:InformationSourceDetails">
										<RUDECLcat:InformationSourceDetails>
											<xsl:for-each select="ns1:InformationSourceName">
												<RUDECLcat:InformationSourceName>
													<xsl:value-of select="string(.)"/>
												</RUDECLcat:InformationSourceName>
											</xsl:for-each>
											<RUDECLcat:DetailsResourceId>
												<xsl:value-of select="string(ns3:DetailsResourceId)"/>
											</RUDECLcat:DetailsResourceId>
											<xsl:for-each select="ns3:EventDate">
												<RUDECLcat:EventDate>
													<xsl:value-of select="string(.)"/>
												</RUDECLcat:EventDate>
											</xsl:for-each>
										</RUDECLcat:InformationSourceDetails>
									</xsl:for-each>
									<xsl:for-each select="ns0:DocumentPresentingDetails">
										<RUDECLcat:DocumentPresentingDetails>
											<xsl:for-each select="ns1:DocPresentKindCode">
												<RUDECLcat:DocPresentKindCode>
													<xsl:value-of select="string(.)"/>
												</RUDECLcat:DocPresentKindCode>
											</xsl:for-each>
											<xsl:for-each select="ns3:DocKindCode">
												<RUDECLcat:PresentedDocumentModeCode>
													<xsl:value-of select="substring(string(.), '1', '5')"/>
												</RUDECLcat:PresentedDocumentModeCode>
											</xsl:for-each>
											<xsl:for-each select="ns1:DocPresentDate">
												<RUDECLcat:DocPresentDate>
													<xsl:value-of select="string(.)"/>
												</RUDECLcat:DocPresentDate>
											</xsl:for-each>
											<xsl:for-each select="ns0:CustomsDocIdDetails">
												<RUDECLcat:CustomsDocIdDetails>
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
														<RUDECLcat:Code>
															<xsl:value-of select="string(.)"/>
														</RUDECLcat:Code>
													</xsl:for-each>
												</RUDECLcat:CustomsDocIdDetails>
											</xsl:for-each>
											<xsl:for-each select="ns0:DTMDocDetails">
												<RUDECLcat:DTMDocDetails>
													<cat_ru:CustomsCode>
														<xsl:value-of select="string(ns3:CustomsOfficeCode)"/>
													</cat_ru:CustomsCode>
													<cat_ru:RegistrationDate>
														<xsl:value-of select="string(ns3:DocCreationDate)"/>
													</cat_ru:RegistrationDate>
													<cat_ru:GTDNumber>
														<xsl:value-of select="string(ns1:CustomsDocumentId)"/>
													</cat_ru:GTDNumber>
													<RUDECLcat:TransportModeCode>
														<xsl:value-of select="substring(string(ns3:UnifiedTransportModeCode), '1', '2')"/>
													</RUDECLcat:TransportModeCode>
												</RUDECLcat:DTMDocDetails>
											</xsl:for-each>
											<xsl:for-each select="ns0:TIRIdDetails">
												<RUDECLcat:TIRIdDetails>
													<RUDECLcat:TIRSeries>
														<xsl:value-of select="string(ns1:TIRSeriesId)"/>
													</RUDECLcat:TIRSeries>
													<RUDECLcat:TIRID>
														<xsl:value-of select="string(ns1:TIRId)"/>
													</RUDECLcat:TIRID>
												</RUDECLcat:TIRIdDetails>
											</xsl:for-each>
											<xsl:for-each select="ns1:PrecedingDocId">
												<RUDECLcat:OtherPrecedingDocId>
													<xsl:value-of select="string(.)"/>
												</RUDECLcat:OtherPrecedingDocId>
											</xsl:for-each>
											<xsl:for-each select="ns3:DocCreationDate">
												<RUDECLcat:OtherPrecedingDocDate>
													<xsl:value-of select="string(.)"/>
												</RUDECLcat:OtherPrecedingDocDate>
											</xsl:for-each>
										</RUDECLcat:DocumentPresentingDetails>
									</xsl:for-each>
								</KDTout:KDToutPresentedDocument>
							</xsl:for-each>
							<xsl:for-each select="ns0:PrecedingDocDetails">
								<xsl:variable name="var308_PrecedingGoodsDetails" select="ns0:PrecedingGoodsDetails"/>
								<xsl:variable name="var309_CustomsDocIdDetails" select="ns0:CustomsDocIdDetails"/>
								<xsl:variable name="var4_PreliminaryInformationIdDetail" select="ns0:PreliminaryInformationIdDetails"/>
								<xsl:variable name="var5_resultof_exists" select="boolean($var4_PreliminaryInformationIdDetail)"/>
								<KDTout:KDToutPrecedingDocument>
									<xsl:for-each select="ns1:LineId">
										<catESAD_cu:LineNumber>
											<xsl:value-of select="string(number(substring(string(.), '1', '5')))"/>
										</catESAD_cu:LineNumber>
									</xsl:for-each>
									<xsl:for-each select="$var309_CustomsDocIdDetails">
										<catESAD_cu:PrecedingDocumentCustomsCode>
											<xsl:value-of select="string(ns3:CustomsOfficeCode)"/>
										</catESAD_cu:PrecedingDocumentCustomsCode>
									</xsl:for-each>
									<xsl:for-each select="$var309_CustomsDocIdDetails">
										<catESAD_cu:PrecedingDocumentDate>
											<xsl:value-of select="string(ns3:DocCreationDate)"/>
										</catESAD_cu:PrecedingDocumentDate>
									</xsl:for-each>
									<xsl:for-each select="$var309_CustomsDocIdDetails">
										<catESAD_cu:PrecedingDocumentNumber>
											<xsl:value-of select="string(ns1:CustomsDocumentId)"/>
										</catESAD_cu:PrecedingDocumentNumber>
									</xsl:for-each>
									<xsl:for-each select="$var309_CustomsDocIdDetails/ns1:CustomsDocumentOrdinalId">
										<catESAD_cu:PrecedingDocumentOrdinalId>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:PrecedingDocumentOrdinalId>
									</xsl:for-each>
									<xsl:for-each select="ns0:DTMDocDetails">
										<catESAD_cu:DTMDocDetails>
											<cat_ru:CustomsCode>
												<xsl:value-of select="string(ns3:CustomsOfficeCode)"/>
											</cat_ru:CustomsCode>
											<cat_ru:RegistrationDate>
												<xsl:value-of select="string(ns3:DocCreationDate)"/>
											</cat_ru:RegistrationDate>
											<cat_ru:GTDNumber>
												<xsl:value-of select="string(ns1:CustomsDocumentId)"/>
											</cat_ru:GTDNumber>
											<catESAD_cu:TransportModeCode>
												<xsl:value-of select="substring(string(ns3:UnifiedTransportModeCode), '1', '2')"/>
											</catESAD_cu:TransportModeCode>
										</catESAD_cu:DTMDocDetails>
									</xsl:for-each>
									<xsl:for-each select="ns0:PreliminaryInformationIdDetails">
										<catESAD_cu:PIDocumentNumber>
											<catESAD_cu:CountryCode>
												<xsl:value-of select="string(ns3:UnifiedCountryCode)"/>
											</catESAD_cu:CountryCode>
											<catESAD_cu:Date>
												<xsl:value-of select="string(ns3:EventDate)"/>
											</catESAD_cu:Date>
											<catESAD_cu:PINumber>
												<xsl:value-of select="string(ns1:PreliminaryInformationSeqId)"/>
											</catESAD_cu:PINumber>
										</catESAD_cu:PIDocumentNumber>
									</xsl:for-each>
									<xsl:for-each select="ns0:TIRIdDetails">
										<catESAD_cu:TIRIdDetails>
											<catESAD_cu:TIRSeries>
												<xsl:value-of select="string(ns1:TIRSeriesId)"/>
											</catESAD_cu:TIRSeries>
											<catESAD_cu:TIRID>
												<xsl:value-of select="string(ns1:TIRId)"/>
											</catESAD_cu:TIRID>
										</catESAD_cu:TIRIdDetails>
									</xsl:for-each>
									<xsl:for-each select="ns3:DocId">
										<catESAD_cu:OtherPrDocumentNumber>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:OtherPrDocumentNumber>
									</xsl:for-each>
									<xsl:for-each select="ns3:DocCreationDate">
										<catESAD_cu:OtherPrDocumentDate>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:OtherPrDocumentDate>
									</xsl:for-each>
									<xsl:for-each select="ns1:ConsignmentItemOrdinal">
										<catESAD_cu:PrecedingDocumentGoodsNumeric>
											<xsl:value-of select="string(floor(number(string(.))))"/>
										</catESAD_cu:PrecedingDocumentGoodsNumeric>
									</xsl:for-each>
									<xsl:for-each select="ns3:DocName">
										<catESAD_cu:PrecedingDocumentName>
											<xsl:value-of select="substring(string(.), '1', '250')"/>
										</catESAD_cu:PrecedingDocumentName>
									</xsl:for-each>
									<xsl:for-each select="ns3:DocKindCode">
										<catESAD_cu:PrecedingDocumentModeCode>
											<xsl:value-of select="substring(string(.), '1', '5')"/>
										</catESAD_cu:PrecedingDocumentModeCode>
									</xsl:for-each>
									<xsl:for-each select="$var308_PrecedingGoodsDetails/ns3:CommodityCode">
										<catESAD_cu:PrcDocGoodsTNVEDCode>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:PrcDocGoodsTNVEDCode>
									</xsl:for-each>
									<xsl:for-each select="$var308_PrecedingGoodsDetails/ns3:UnifiedNetMassMeasure">
										<catESAD_cu:NetWeightQuantity>
											<xsl:value-of select="string(number(string(.)))"/>
										</catESAD_cu:NetWeightQuantity>
									</xsl:for-each>
									<xsl:for-each select="$var308_PrecedingGoodsDetails/ns1:CustomsValueAmount">
										<catESAD_cu:CustomsCost>
											<xsl:value-of select="string(number(string(.)))"/>
										</catESAD_cu:CustomsCost>
									</xsl:for-each>
									<xsl:for-each select="$var308_PrecedingGoodsDetails/ns1:PreDeclarationNetMassMeasure">
										<catESAD_cu:NetWeight>
											<xsl:value-of select="string(number(string(.)))"/>
										</catESAD_cu:NetWeight>
									</xsl:for-each>
									<xsl:for-each select="$var308_PrecedingGoodsDetails/ns0:GoodsMeasureDetails">
										<xsl:variable name="var310_GoodsMeasure" select="ns1:GoodsMeasure"/>
										<catESAD_cu:SupplementaryGoodsQuantity>
											<cat_ru:GoodsQuantity>
												<xsl:value-of select="string(number(string($var310_GoodsMeasure)))"/>
											</cat_ru:GoodsQuantity>
											<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
												<cat_ru:MeasureUnitQualifierName>
													<xsl:value-of select="substring(string(.), '1', '13')"/>
												</cat_ru:MeasureUnitQualifierName>
											</xsl:for-each>
											<cat_ru:MeasureUnitQualifierCode>
												<xsl:value-of select="substring(string($var310_GoodsMeasure/@measurementUnitCode), '1', '3')"/>
											</cat_ru:MeasureUnitQualifierCode>
										</catESAD_cu:SupplementaryGoodsQuantity>
									</xsl:for-each>
								</KDTout:KDToutPrecedingDocument>
							</xsl:for-each>
							<xsl:for-each select="ns0:CustomsPaymentDetails">
								<xsl:variable name="var311_CAPaymentNAmount" select="ns1:CAPaymentNAmount"/>
								<xsl:variable name="var312_EffectiveCustomsRateDetails" select="ns0:EffectiveCustomsRateDetails"/>
								<KDTout:KDToutCustomsPaymentCalculation>
									<catESAD_cu:PaymentModeCode>
										<xsl:value-of select="string(ns1:CustomsTaxModeCode)"/>
									</catESAD_cu:PaymentModeCode>
									<xsl:for-each select="$var311_CAPaymentNAmount">
										<catESAD_cu:PaymentAmount>
											<xsl:value-of select="string(number(string(.)))"/>
										</catESAD_cu:PaymentAmount>
									</xsl:for-each>
									<xsl:for-each select="$var311_CAPaymentNAmount">
										<catESAD_cu:PaymentCurrencyCode>
											<xsl:value-of select="string(@currencyCode)"/>
										</catESAD_cu:PaymentCurrencyCode>
									</xsl:for-each>
									<xsl:for-each select="ns1:TaxBaseMeasure">
										<catESAD_cu:TaxBase>
											<xsl:value-of select="string(number(string(.)))"/>
										</catESAD_cu:TaxBase>
									</xsl:for-each>
									<xsl:for-each select="ns3:UnifiedCurrencyN3Code">
										<catESAD_cu:TaxBaseCurrencyCode>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:TaxBaseCurrencyCode>
									</xsl:for-each>
									<xsl:for-each select="ns3:UnifiedMeasurementUnitCode">
										<catESAD_cu:TaxBaseTNVEDQualifierCode>
											<xsl:value-of select="substring(string(.), '1', '3')"/>
										</catESAD_cu:TaxBaseTNVEDQualifierCode>
									</xsl:for-each>
									<xsl:for-each select="$var312_EffectiveCustomsRateDetails">
										<catESAD_cu:Rate>
											<xsl:value-of select="string(number(string(ns1:DutyTaxFeeRateValue)))"/>
										</catESAD_cu:Rate>
									</xsl:for-each>
									<xsl:for-each select="$var312_EffectiveCustomsRateDetails/ns1:DutyTaxFeeRateKindCode">
										<catESAD_cu:RateTypeCode>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:RateTypeCode>
									</xsl:for-each>
									<xsl:for-each select="$var312_EffectiveCustomsRateDetails/ns3:UnifiedCurrencyN3Code">
										<catESAD_cu:RateCurrencyCode>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:RateCurrencyCode>
									</xsl:for-each>
									<xsl:for-each select="$var312_EffectiveCustomsRateDetails/ns3:UnifiedMeasurementUnitCode">
										<catESAD_cu:RateTNVEDQualifierCode>
											<xsl:value-of select="substring(string(.), '1', '3')"/>
										</catESAD_cu:RateTNVEDQualifierCode>
									</xsl:for-each>
									<xsl:for-each select="$var312_EffectiveCustomsRateDetails/ns1:WeightRatioNumber">
										<catESAD_cu:WeightingFactor>
											<xsl:value-of select="string(number(string(.)))"/>
										</catESAD_cu:WeightingFactor>
									</xsl:for-each>
									<xsl:for-each select="ns1:DutyTaxFeeRateDate">
										<catESAD_cu:RateUseDate>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:RateUseDate>
									</xsl:for-each>
									<xsl:for-each select="ns1:CustomsTaxPaymentFeatureCode">
										<catESAD_cu:PaymentCode>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:PaymentCode>
									</xsl:for-each>
									<xsl:for-each select="$var312_EffectiveCustomsRateDetails/ns3:DayQuantity">
										<catESAD_cu:NumberDays>
											<xsl:value-of select="string(number(substring(string(floor(number(string(.)))), '1', '4')))"/>
										</catESAD_cu:NumberDays>
									</xsl:for-each>
									<xsl:for-each select="$var312_EffectiveCustomsRateDetails/ns1:StageQuantity">
										<catESAD_cu:NumberStages>
											<xsl:value-of select="string(number(substring(string(floor(number(string(.)))), '1', '3')))"/>
										</catESAD_cu:NumberStages>
									</xsl:for-each>
									<xsl:for-each select="$var312_EffectiveCustomsRateDetails/ns3:MonthQuantity">
										<catESAD_cu:NumberMonths>
											<xsl:value-of select="string(number(substring(string(floor(number(string(.)))), '1', '3')))"/>
										</catESAD_cu:NumberMonths>
									</xsl:for-each>
									<xsl:for-each select="ns1:ReferenceLineId">
										<catESAD_cu:LineNumber>
											<xsl:value-of select="string(number(substring(string(.), '1', '5')))"/>
										</catESAD_cu:LineNumber>
									</xsl:for-each>
									<xsl:for-each select="ns3:CommodityCode">
										<catESAD_cu:NumberGroup>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:NumberGroup>
									</xsl:for-each>
									<xsl:for-each select="ns1:ReferenceConsignmentItemOrdinal">
										<catESAD_cu:PrecedingDocumentGoodsNumeric>
											<xsl:value-of select="string(floor(number(string(.))))"/>
										</catESAD_cu:PrecedingDocumentGoodsNumeric>
									</xsl:for-each>
								</KDTout:KDToutCustomsPaymentCalculation>
							</xsl:for-each>
							<xsl:for-each select="ns0:ExciseStampDetails">
								<KDTout:ESADExcise>
									<catESAD_cu:ExciseQuantity>
										<xsl:value-of select="string(floor(number(string(ns1:ExciseStampQuantity))))"/>
									</catESAD_cu:ExciseQuantity>
									<xsl:for-each select="ns1:ExciseStampSeriesId">
										<catESAD_cu:ExciseSerieses>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:ExciseSerieses>
									</xsl:for-each>
									<xsl:for-each select="ns0:ExciseStampIdListDetails">
										<catESAD_cu:ExciseList>
											<xsl:for-each select="ns1:ExciseStampId">
												<catESAD_cu:ExciseNumber>
													<xsl:value-of select="string(number(substring(string(.), '1', '8')))"/>
												</catESAD_cu:ExciseNumber>
											</xsl:for-each>
										</catESAD_cu:ExciseList>
									</xsl:for-each>
									<xsl:for-each select="ns0:ExciseStampRangeDetails">
										<catESAD_cu:ExciseRange>
											<catESAD_cu:ExciseFirstNumber>
												<xsl:value-of select="string(number(substring(string(ns1:ExciseFirstStampId), '1', '8')))"/>
											</catESAD_cu:ExciseFirstNumber>
											<catESAD_cu:ExciseLastNumber>
												<xsl:value-of select="string(number(substring(string(ns1:ExciseLastStampId), '1', '8')))"/>
											</catESAD_cu:ExciseLastNumber>
										</catESAD_cu:ExciseRange>
									</xsl:for-each>
								</KDTout:ESADExcise>
							</xsl:for-each>
							<xsl:for-each select="$var262_ElectricPowerTransferDetails/ns1:ImportElectricPowerMeasure">
								<KDTout:ElectricalEnergReceived>
									<catESAD_cu:ElectricalEnergyQuantity>
										<xsl:value-of select="string(number(string(.)))"/>
									</catESAD_cu:ElectricalEnergyQuantity>
									<catESAD_cu:QualifierCode>
										<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
									</catESAD_cu:QualifierCode>
								</KDTout:ElectricalEnergReceived>
							</xsl:for-each>
							<xsl:for-each select="$var262_ElectricPowerTransferDetails/ns1:ExportElectricPowerMeasure">
								<KDTout:ElectricalEnergGiven>
									<catESAD_cu:ElectricalEnergyQuantity>
										<xsl:value-of select="string(number(string(.)))"/>
									</catESAD_cu:ElectricalEnergyQuantity>
									<catESAD_cu:QualifierCode>
										<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
									</catESAD_cu:QualifierCode>
								</KDTout:ElectricalEnergGiven>
							</xsl:for-each>
							<xsl:for-each select="ns0:DTAutomobileDetails">
								<xsl:variable name="var347_VehicleModelDetails" select="ns0:VehicleModelDetails"/>
								<KDTout:GoodsAutomobile>
									<xsl:for-each select="$var347_VehicleModelDetails/ns1:VehicleModelName">
										<catESAD_cu:Model>
											<xsl:value-of select="substring(string(.), '1', '100')"/>
										</catESAD_cu:Model>
									</xsl:for-each>
									<xsl:for-each select="$var347_VehicleModelDetails/ns3:VehicleMakeName">
										<catESAD_cu:Mark>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:Mark>
									</xsl:for-each>
									<xsl:for-each select="$var347_VehicleModelDetails/ns3:VehicleMakeCode">
										<catESAD_cu:MarkCode>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:MarkCode>
									</xsl:for-each>
									<xsl:for-each select="ns3:ManufactureDate">
										<catESAD_cu:OfftakeYear>
											<xsl:value-of select="substring(string(.), '1', '4')"/>
										</catESAD_cu:OfftakeYear>
									</xsl:for-each>
									<xsl:for-each select="ns1:EngineVolumeMeasure">
										<catESAD_cu:EngineVolumeQuanity>
											<catESAD_cu:MeasuredAmount>
												<xsl:value-of select="string(number(string(.)))"/>
											</catESAD_cu:MeasuredAmount>
											<catESAD_cu:MeasureUnitQualifierCode>
												<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
											</catESAD_cu:MeasureUnitQualifierCode>
										</catESAD_cu:EngineVolumeQuanity>
									</xsl:for-each>
									<xsl:for-each select="ns3:VehicleId">
										<catESAD_cu:VINID>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:VINID>
									</xsl:for-each>
									<xsl:for-each select="ns3:VehicleBodyId">
										<catESAD_cu:BodyID>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:BodyID>
									</xsl:for-each>
									<xsl:for-each select="ns3:EngineId">
										<catESAD_cu:EngineID>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:EngineID>
									</xsl:for-each>
									<xsl:for-each select="ns3:VehicleChassisId">
										<catESAD_cu:ChassisID>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:ChassisID>
									</xsl:for-each>
									<xsl:for-each select="ns1:EmergencyDeviceId">
										<catESAD_cu:EmergencyDeviceID>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:EmergencyDeviceID>
									</xsl:for-each>
									<xsl:for-each select="ns1:CAValueAmount">
										<catESAD_cu:CarCostInfo>
											<catESAD_cu:CarCost>
												<xsl:value-of select="string(number(string(.)))"/>
											</catESAD_cu:CarCost>
											<catESAD_cu:CarCostCurrencyCode>
												<xsl:value-of select="string(@currencyCode)"/>
											</catESAD_cu:CarCostCurrencyCode>
										</catESAD_cu:CarCostInfo>
									</xsl:for-each>
									<xsl:for-each select="ns3:EngineMaxPowerMeasure">
										<catESAD_cu:EngineMaxPowerMeasure>
											<catESAD_cu:MeasuredAmount>
												<xsl:value-of select="string(number(string(.)))"/>
											</catESAD_cu:MeasuredAmount>
											<catESAD_cu:MeasureUnitQualifierCode>
												<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
											</catESAD_cu:MeasureUnitQualifierCode>
										</catESAD_cu:EngineMaxPowerMeasure>
									</xsl:for-each>
									<xsl:for-each select="ns1:VehicleMileageMeasure">
										<catESAD_cu:PassedKilometerQuantity>
											<catESAD_cu:MeasuredAmount>
												<xsl:value-of select="string(number(string(.)))"/>
											</catESAD_cu:MeasuredAmount>
											<catESAD_cu:MeasureUnitQualifierCode>
												<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
											</catESAD_cu:MeasureUnitQualifierCode>
										</catESAD_cu:PassedKilometerQuantity>
									</xsl:for-each>
								</KDTout:GoodsAutomobile>
							</xsl:for-each>
							<xsl:for-each select="ns0:CustomsProcedureDetails">
								<KDTout:CustomsProcedure>
									<catESAD_cu:MainCustomsModeCode>
										<xsl:value-of select="string(ns1:CustomsProcedureCode)"/>
									</catESAD_cu:MainCustomsModeCode>
									<catESAD_cu:PrecedingCustomsModeCode>
										<xsl:value-of select="string(ns1:PreviousCustomsProcedureModeCode)"/>
									</catESAD_cu:PrecedingCustomsModeCode>
									<catESAD_cu:GoodsTransferFeature>
										<xsl:value-of select="string(ns1:GoodsMoveFeatureCode)"/>
									</catESAD_cu:GoodsTransferFeature>
								</KDTout:CustomsProcedure>
							</xsl:for-each>
							<xsl:for-each select="ns0:AddGoodsMeasureDetails">
								<xsl:variable name="var342_GoodsMeasure" select="ns1:GoodsMeasure"/>
								<KDTout:SupplementaryGoodsQuantity1>
									<cat_ru:GoodsQuantity>
										<xsl:value-of select="string(number(string($var342_GoodsMeasure)))"/>
									</cat_ru:GoodsQuantity>
									<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
										<cat_ru:MeasureUnitQualifierName>
											<xsl:value-of select="substring(string(.), '1', '13')"/>
										</cat_ru:MeasureUnitQualifierName>
									</xsl:for-each>
									<cat_ru:MeasureUnitQualifierCode>
										<xsl:value-of select="substring(string($var342_GoodsMeasure/@measurementUnitCode),'1', '3')"/>
									</cat_ru:MeasureUnitQualifierCode>
								</KDTout:SupplementaryGoodsQuantity1>
							</xsl:for-each>
							<xsl:for-each select="ns0:GoodsMeasureDetails">
								<xsl:variable name="var341_GoodsMeasure" select="ns1:GoodsMeasure"/>
								<KDTout:SupplementaryGoodsQuantity>
									<cat_ru:GoodsQuantity>
										<xsl:value-of select="string(number(string($var341_GoodsMeasure)))"/>
									</cat_ru:GoodsQuantity>
									<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
										<cat_ru:MeasureUnitQualifierName>
											<xsl:value-of select="substring(string(.), '1', '13')"/>
										</cat_ru:MeasureUnitQualifierName>
									</xsl:for-each>
									<cat_ru:MeasureUnitQualifierCode>
										<xsl:value-of select="substring(string($var341_GoodsMeasure/@measurementUnitCode),'1', '3')"/>
									</cat_ru:MeasureUnitQualifierCode>
								</KDTout:SupplementaryGoodsQuantity>
							</xsl:for-each>
							<xsl:for-each select="ns0:ContainerListDetails">
								<KDTout:ESADContainer>
									<xsl:for-each select="ns1:ContainerQuantity">
										<catESAD_cu:ContainerQuantity>
											<xsl:value-of select="string(floor(number(string(.))))"/>
										</catESAD_cu:ContainerQuantity>
									</xsl:for-each>
									<xsl:for-each select="ns3:PackageKindCode">
										<catESAD_cu:ContainerKind>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:ContainerKind>
									</xsl:for-each>
									<xsl:for-each select="ns0:ContainerDetails">
										<catESAD_cu:ContainerNumber>
											<catESAD_cu:ContainerIdentificaror>
												<xsl:value-of select="string(ns1:ContainerId)"/>
											</catESAD_cu:ContainerIdentificaror>
											<xsl:for-each select="ns1:FullItemCode">
												<catESAD_cu:FullIndicator>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:FullIndicator>
											</xsl:for-each>
										</catESAD_cu:ContainerNumber>
									</xsl:for-each>
								</KDTout:ESADContainer>
							</xsl:for-each>
							<xsl:for-each select="ns0:CargoPackagePalletDetails">
								<KDTout:ESADGoodsPackaging>
									<xsl:for-each select="ns1:CargoQuantity">
										<catESAD_cu:PakageQuantity>
											<xsl:value-of select="string(floor(number(string(.))))"/>
										</catESAD_cu:PakageQuantity>
									</xsl:for-each>
									<xsl:for-each select="ns1:PackageAvailabilityCode">
										<catESAD_cu:PakageTypeCode>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:PakageTypeCode>
									</xsl:for-each>
									<xsl:for-each select="ns1:CargoPartQuantity">
										<catESAD_cu:PakagePartQuantity>
											<xsl:value-of select="string(floor(number(string(.))))"/>
										</catESAD_cu:PakagePartQuantity>
									</xsl:for-each>
									<xsl:for-each select="ns0:PackagePalletDetails">
										<catESAD_cu:PackagePalleteInformation>
											<catESAD_cu:InfoKindCode>
												<xsl:value-of select="string(ns1:CargoPackageInfoKindCode)"/>
											</catESAD_cu:InfoKindCode>
											<catESAD_cu:PalleteCode>
												<xsl:value-of select="string(ns3:PackageKindCode)"/>
											</catESAD_cu:PalleteCode>
											<xsl:for-each select="ns3:PackageQuantity">
												<catESAD_cu:PalleteQuantity>
													<xsl:value-of select="string(floor(number(string(.))))"/>
												</catESAD_cu:PalleteQuantity>
											</xsl:for-each>
											<xsl:for-each select="ns1:CargoDescriptionText">
												<catESAD_cu:CargoDescriptionText>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:CargoDescriptionText>
											</xsl:for-each>
										</catESAD_cu:PackagePalleteInformation>
									</xsl:for-each>
								</KDTout:ESADGoodsPackaging>
							</xsl:for-each>
							<xsl:for-each select="ns0:QuotaDetails">
								<xsl:variable name="var343_QuotaRemainderAmount" select="ns1:QuotaRemainderAmount"/>
								<KDTout:ESADGoodsQuota>
									<xsl:for-each select="ns0:QuotaMeasureReminderDetails">
										<xsl:variable name="var344_MeasureUnitAbbreviationCode" select="ns1:MeasureUnitAbbreviationCode"/>
										<xsl:variable name="var345_GoodsMeasure" select="ns1:GoodsMeasure"/>
										<catESAD_cu:ESADProductQuantityQuota>
											<cat_ru:GoodsQuantity>
												<xsl:value-of select="string(number(string($var345_GoodsMeasure)))"/>
											</cat_ru:GoodsQuantity>
											<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
												<cat_ru:MeasureUnitQualifierName>
													<xsl:value-of select="substring(string(.), '1', '13')"/>
												</cat_ru:MeasureUnitQualifierName>
											</xsl:for-each>
											<cat_ru:MeasureUnitQualifierCode>
												<xsl:value-of select="substring(string($var345_GoodsMeasure/@measurementUnitCode), '1', '3')"/>
											</cat_ru:MeasureUnitQualifierCode>
										</catESAD_cu:ESADProductQuantityQuota>
									</xsl:for-each>
									<catESAD_cu:ESADCurrencyQuota>
										<xsl:for-each select="$var343_QuotaRemainderAmount">
											<catESAD_cu:QuotaCurrencyQuantity>
												<xsl:value-of select="string(number(string(.)))"/>
											</catESAD_cu:QuotaCurrencyQuantity>
										</xsl:for-each>
										<xsl:for-each select="$var343_QuotaRemainderAmount">
											<catESAD_cu:QuotaCurrencyCode>
												<xsl:value-of select="string(@currencyCode)"/>
											</catESAD_cu:QuotaCurrencyCode>
										</xsl:for-each>
									</catESAD_cu:ESADCurrencyQuota>
									<xsl:for-each select="ns0:QuotaWriteOffMeasureDetails">
										<xsl:variable name="var346_GoodsMeasure" select="ns1:GoodsMeasure"/>
										<catESAD_cu:SupplementaryGoodsQuantity>
											<cat_ru:GoodsQuantity>
												<xsl:value-of select="string(number(string($var346_GoodsMeasure)))"/>
											</cat_ru:GoodsQuantity>
											<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
												<cat_ru:MeasureUnitQualifierName>
													<xsl:value-of select="substring(string(.), '1', '13')"/>
												</cat_ru:MeasureUnitQualifierName>
											</xsl:for-each>
											<cat_ru:MeasureUnitQualifierCode>
												<xsl:value-of select="substring(string($var346_GoodsMeasure/@measurementUnitCode), '1', '3')"/>
											</cat_ru:MeasureUnitQualifierCode>
										</catESAD_cu:SupplementaryGoodsQuantity>
									</xsl:for-each>
								</KDTout:ESADGoodsQuota>
							</xsl:for-each>
							<xsl:for-each select="ns0:GoodsItemProcessingDetails">
								<xsl:variable name="var313_ProcessingProductDetails" select="ns0:ProcessingProductDetails"/>
								<KDTout:KDToutCustomsConditions>
									<xsl:for-each select="ns1:RateOfYieldText">
										<xsl:call-template name="splitBy">
											<xsl:with-param name="nodeName" select="'RateOutputGoods'"/>
											<xsl:with-param name="nodeNS" select="'urn:customs.ru:RUDeclCommonAggregateTypesCust:5.24.0'"/>
											<xsl:with-param name="nodePrefix" select="'RUDECLcat'"/>
											<xsl:with-param name="text" select="."/>
											<xsl:with-param name="chunkSize" select="'250'"/>
										</xsl:call-template>
									</xsl:for-each>
									<xsl:for-each select="ns0:ProcessingDocumentDetails">
										<RUDECLcat:ProcessingDoc>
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
												<catESAD_cu:DocStartDate>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:DocStartDate>
											</xsl:for-each>
											<xsl:for-each select="ns3:DocValidityDate">
												<catESAD_cu:DocValidityDate>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:DocValidityDate>
											</xsl:for-each>
											<xsl:for-each select="ns3:DocKindCode">
												<catESAD_cu:DocKindCode>
													<xsl:value-of select="substring(string(.), '1', '5')"/>
												</catESAD_cu:DocKindCode>
											</xsl:for-each>
										</RUDECLcat:ProcessingDoc>
									</xsl:for-each>
									<xsl:for-each select="ns1:GoodsIdentificationMethodText">
										<xsl:call-template name="splitBy">
											<xsl:with-param name="nodeName" select="'GoodsIdentificationMethod'"/>
											<xsl:with-param name="nodeNS" select="'urn:customs.ru:RUDeclCommonAggregateTypesCust:5.24.0'"/>
											<xsl:with-param name="nodePrefix" select="'RUDECLcat'"/>
											<xsl:with-param name="text" select="."/>
											<xsl:with-param name="chunkSize" select="'250'"/>
										</xsl:call-template>
									</xsl:for-each>
									<xsl:for-each select="ns0:ProcessingPlaceDetails">
										<RUDECLcat:ProcessingPlaceDetails>
											<xsl:for-each select="ns1:PlaceName">
												<RUDECLcat:PlaceName>
													<xsl:value-of select="string(.)"/>
												</RUDECLcat:PlaceName>
											</xsl:for-each>
											<xsl:for-each select="ns2:SubjectAddressDetails">
												<RUDECLcat:AddressDetails>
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
												</RUDECLcat:AddressDetails>
											</xsl:for-each>
										</RUDECLcat:ProcessingPlaceDetails>
									</xsl:for-each>
									<xsl:for-each select="ns1:GoodsSubstituteText">
										<xsl:call-template name="splitBy">
											<xsl:with-param name="nodeName" select="'Substitute'"/>
											<xsl:with-param name="nodeNS" select="'urn:customs.ru:RUDeclCommonAggregateTypesCust:5.24.0'"/>
											<xsl:with-param name="nodePrefix" select="'RUDECLcat'"/>
											<xsl:with-param name="text" select="."/>
											<xsl:with-param name="chunkSize" select="'250'"/>
										</xsl:call-template>
									</xsl:for-each>
									<xsl:for-each select="ns0:ProcessingSubjectDetails">
										<xsl:variable name="var337_cur" select="."/>
										<xsl:variable name="var314_UnifiedCountryCode" select="ns3:UnifiedCountryCode"/>
										<RUDECLcat:Organization>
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
											<xsl:variable name="var315_result">
												<xsl:for-each select="$var314_UnifiedCountryCode">
													<xsl:choose>
														<xsl:when test="string((string(.) = 'RU')) != 'false'">
															<xsl:choose>
																<xsl:when test="string(boolean($var337_cur/ns3:BusinessEntityId)) != 'false'">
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
											<xsl:variable name="var316_result">
												<xsl:for-each select="$var314_UnifiedCountryCode">
													<xsl:choose>
														<xsl:when test="string((string(.) = 'RU')) != 'false'">
															<xsl:choose>
																<xsl:when test="string(boolean($var337_cur/ns3:TaxpayerId)) != 'false'">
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
											<xsl:variable name="var317_result">
												<xsl:for-each select="$var314_UnifiedCountryCode">
													<xsl:choose>
														<xsl:when test="string((string(.) = 'RU')) != 'false'">
															<xsl:choose>
																<xsl:when test="string(boolean($var337_cur/ns3:TaxRegistrationReasonCode)) != 'false'">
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
											<xsl:if test="string(((boolean(string($var315_result)) or boolean(string($var316_result))) or boolean(string($var317_result)))) != 'false'">
												<cat_ru:RFOrganizationFeatures>
													<xsl:for-each select="$var314_UnifiedCountryCode">
														<xsl:variable name="var318_resultof_equal" select="(string(.) = 'RU')"/>
														<xsl:if test="string(((string($var318_resultof_equal) != 'false') and boolean($var337_cur/ns3:BusinessEntityId))) != 'false'">
															<xsl:variable name="var319_result">
																<xsl:if test="string((string($var318_resultof_equal) != 'false')) != 'false'">
																	<xsl:for-each select="$var337_cur/ns3:BusinessEntityId">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:if>
															</xsl:variable>
															<cat_ru:OGRN>
																<xsl:value-of select="substring($var319_result, '1', '15')"/>
															</cat_ru:OGRN>
														</xsl:if>
													</xsl:for-each>
													<xsl:for-each select="$var314_UnifiedCountryCode">
														<xsl:variable name="var320_resultof_equal" select="(string(.) = 'RU')"/>
														<xsl:if test="string(((string($var320_resultof_equal) != 'false') and boolean($var337_cur/ns3:TaxpayerId))) != 'false'">
															<xsl:variable name="var321_result">
																<xsl:if test="string((string($var320_resultof_equal) != 'false')) != 'false'">
																	<xsl:for-each select="$var337_cur/ns3:TaxpayerId">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:if>
															</xsl:variable>
															<cat_ru:INN>
																<xsl:value-of select="substring($var321_result, '1', '12')"/>
															</cat_ru:INN>
														</xsl:if>
													</xsl:for-each>
													<xsl:for-each select="$var314_UnifiedCountryCode">
														<xsl:variable name="var322_resultof_equal" select="(string(.) = 'RU')"/>
														<xsl:if test="string(((string($var322_resultof_equal) != 'false') and boolean($var337_cur/ns3:TaxRegistrationReasonCode))) != 'false'">
															<xsl:variable name="var323_result">
																<xsl:if test="string((string($var322_resultof_equal) != 'false')) != 'false'">
																	<xsl:for-each select="$var337_cur/ns3:TaxRegistrationReasonCode">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:if>
															</xsl:variable>
															<cat_ru:KPP>
																<xsl:value-of select="substring($var323_result, '1', '9')"/>
															</cat_ru:KPP>
														</xsl:if>
													</xsl:for-each>
												</cat_ru:RFOrganizationFeatures>
											</xsl:if>
											<xsl:for-each select="$var314_UnifiedCountryCode">
												<xsl:variable name="var324_resultof_equal" select="(string(.) = 'KZ')"/>
												<xsl:if test="string(((string($var324_resultof_equal) != 'false') and boolean($var337_cur/ns3:TaxpayerId))) != 'false'">
													<xsl:variable name="var325_result">
														<xsl:if test="string((string($var324_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var337_cur/ns3:TaxpayerId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:RKOrganizationFeatures>
														<cat_ru:BIN>
															<xsl:value-of select="substring($var325_result, '1', '12')"/>
														</cat_ru:BIN>
													</cat_ru:RKOrganizationFeatures>
												</xsl:if>
											</xsl:for-each>
											<xsl:for-each select="$var314_UnifiedCountryCode">
												<xsl:variable name="var326_resultof_equal" select="(string(.) = 'BY')"/>
												<xsl:if test="string(((string($var326_resultof_equal) != 'false') and boolean($var337_cur/ns3:TaxpayerId))) != 'false'">
													<xsl:variable name="var327_result">
														<xsl:if test="string((string($var326_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var337_cur/ns3:TaxpayerId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:RBOrganizationFeatures>
														<cat_ru:UNP>
															<xsl:value-of select="substring($var327_result, '1', '9')"/>
														</cat_ru:UNP>
													</cat_ru:RBOrganizationFeatures>
												</xsl:if>
											</xsl:for-each>
											<xsl:for-each select="$var314_UnifiedCountryCode">
												<xsl:variable name="var328_resultof_equal" select="(string(.) = 'AM')"/>
												<xsl:if test="string(((string($var328_resultof_equal) != 'false') and boolean($var337_cur/ns3:TaxpayerId))) != 'false'">
													<xsl:variable name="var329_result">
														<xsl:if test="string((string($var328_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var337_cur/ns3:TaxpayerId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:RAOrganizationFeatures>
														<cat_ru:UNN>
															<xsl:value-of select="substring($var329_result, '1', '8')"/>
														</cat_ru:UNN>
													</cat_ru:RAOrganizationFeatures>
												</xsl:if>
											</xsl:for-each>
											<xsl:variable name="var330_result">
												<xsl:for-each select="$var314_UnifiedCountryCode">
													<xsl:choose>
														<xsl:when test="string((string(.) = 'KG')) != 'false'">
															<xsl:choose>
																<xsl:when test="string(boolean($var337_cur/ns3:BusinessEntityId)) != 'false'">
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
											<xsl:variable name="var331_result">
												<xsl:for-each select="$var314_UnifiedCountryCode">
													<xsl:choose>
														<xsl:when test="string((string(.) = 'KG')) != 'false'">
															<xsl:choose>
																<xsl:when test="string(boolean($var337_cur/ns3:TaxpayerId)) != 'false'">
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
											<xsl:if test="string((boolean(string($var330_result)) or boolean(string($var331_result)))) != 'false'">
												<cat_ru:KGOrganizationFeatures>
													<xsl:for-each select="$var314_UnifiedCountryCode">
														<xsl:variable name="var332_resultof_equal" select="(string(.) = 'KG')"/>
														<xsl:if test="string(((string($var332_resultof_equal) != 'false') and boolean($var337_cur/ns3:TaxpayerId))) != 'false'">
															<xsl:variable name="var333_result">
																<xsl:if test="string((string($var332_resultof_equal) != 'false')) != 'false'">
																	<xsl:for-each select="$var337_cur/ns3:TaxpayerId">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:if>
															</xsl:variable>
															<cat_ru:KGINN>
																<xsl:value-of select="substring($var333_result, '1', '14')"/>
															</cat_ru:KGINN>
														</xsl:if>
													</xsl:for-each>
													<xsl:for-each select="$var314_UnifiedCountryCode">
														<xsl:variable name="var334_resultof_equal" select="(string(.) = 'KG')"/>
														<xsl:if test="string(((string($var334_resultof_equal) != 'false') and boolean($var337_cur/ns3:BusinessEntityId))) != 'false'">
															<xsl:variable name="var335_result">
																<xsl:if test="string((string($var334_resultof_equal) != 'false')) != 'false'">
																	<xsl:for-each select="$var337_cur/ns3:BusinessEntityId">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:if>
															</xsl:variable>
															<cat_ru:KGOKPO>
																<xsl:value-of select="substring($var335_result, '1', '8')"/>
															</cat_ru:KGOKPO>
														</xsl:if>
													</xsl:for-each>
												</cat_ru:KGOrganizationFeatures>
											</xsl:if>
											<xsl:for-each select="$var314_UnifiedCountryCode">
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
												<xsl:variable name="var336_countryCode" select="@countryCode"/>
												<RUScat_ru:UITN>
													<RUScat_ru:UITNCode>
														<xsl:value-of select="string(.)"/>
													</RUScat_ru:UITNCode>
													<xsl:if test="string(boolean($var336_countryCode)) != 'false'">
														<RUScat_ru:CountryCode>
															<xsl:value-of select="string($var336_countryCode)"/>
														</RUScat_ru:CountryCode>
													</xsl:if>
												</RUScat_ru:UITN>
											</xsl:for-each>
											<xsl:for-each select="ns1:PersonId">
												<RUScat_ru:PersonId>
													<xsl:value-of select="string(.)"/>
												</RUScat_ru:PersonId>
											</xsl:for-each>
											<xsl:for-each select="ns2:IdentityDocV3Details">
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
										</RUDECLcat:Organization>
									</xsl:for-each>
									<xsl:for-each select="$var313_ProcessingProductDetails[(string(ns1:ProcessingProductKindCode) = string('1'))]">
										<RUDECLcat:ProcessingProduct>
											<xsl:for-each select="ns3:CommodityCode">
												<catESAD_cu:GoodsTNVEDCode>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:GoodsTNVEDCode>
											</xsl:for-each>
											<xsl:for-each select="ns1:GoodsDescriptionText">
												<catESAD_cu:GoodsDescription>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:GoodsDescription>
											</xsl:for-each>
											<xsl:for-each select="ns0:GoodsMeasureDetails">
												<xsl:variable name="var338_GoodsMeasure" select="ns1:GoodsMeasure"/>
												<catESAD_cu:ProcessingGoodsQuantity>
													<cat_ru:GoodsQuantity>
														<xsl:value-of select="string(number(string($var338_GoodsMeasure)))"/>
													</cat_ru:GoodsQuantity>
													<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
														<cat_ru:MeasureUnitQualifierName>
															<xsl:value-of select="substring(string(.), '1', '13')"/>
														</cat_ru:MeasureUnitQualifierName>
													</xsl:for-each>
													<cat_ru:MeasureUnitQualifierCode>
														<xsl:value-of select="substring(string($var338_GoodsMeasure/@measurementUnitCode), '1', '3')"/>
													</cat_ru:MeasureUnitQualifierCode>
												</catESAD_cu:ProcessingGoodsQuantity>
											</xsl:for-each>
										</RUDECLcat:ProcessingProduct>
									</xsl:for-each>
									<xsl:variable name="var340.1_result">
										<xsl:for-each select="$var313_ProcessingProductDetails">
											<xsl:choose>
												<xsl:when test="string((string(ns1:ProcessingProductKindCode) = string('1'))) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:for-each>
									</xsl:variable>
									<xsl:if test="string(not(boolean(string($var340.1_result)))) != 'false'">
										<RUDECLcat:ProcessingProduct>
											<catESAD_cu:GoodsDescription>не указано</catESAD_cu:GoodsDescription>
										</RUDECLcat:ProcessingProduct>
									</xsl:if>
									<xsl:for-each select="$var313_ProcessingProductDetails[(string(ns1:ProcessingProductKindCode) = string('3'))]">
										<RUDECLcat:WasteProducts>
											<xsl:for-each select="ns3:CommodityCode">
												<catESAD_cu:GoodsTNVEDCode>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:GoodsTNVEDCode>
											</xsl:for-each>
											<xsl:for-each select="ns1:GoodsDescriptionText">
												<catESAD_cu:GoodsDescription>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:GoodsDescription>
											</xsl:for-each>
											<xsl:for-each select="ns0:GoodsMeasureDetails">
												<xsl:variable name="var339_GoodsMeasure" select="ns1:GoodsMeasure"/>
												<catESAD_cu:ProcessingGoodsQuantity>
													<cat_ru:GoodsQuantity>
														<xsl:value-of select="string(number(string($var339_GoodsMeasure)))"/>
													</cat_ru:GoodsQuantity>
													<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
														<cat_ru:MeasureUnitQualifierName>
															<xsl:value-of select="substring(string(.), '1', '13')"/>
														</cat_ru:MeasureUnitQualifierName>
													</xsl:for-each>
													<cat_ru:MeasureUnitQualifierCode>
														<xsl:value-of select="substring(string($var339_GoodsMeasure/@measurementUnitCode), '1', '3')"/>
													</cat_ru:MeasureUnitQualifierCode>
												</catESAD_cu:ProcessingGoodsQuantity>
											</xsl:for-each>
										</RUDECLcat:WasteProducts>
									</xsl:for-each>
									<xsl:for-each select="$var313_ProcessingProductDetails[(string(ns1:ProcessingProductKindCode) = string('2'))]">
										<RUDECLcat:Heels>
											<xsl:for-each select="ns3:CommodityCode">
												<catESAD_cu:GoodsTNVEDCode>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:GoodsTNVEDCode>
											</xsl:for-each>
											<xsl:for-each select="ns1:GoodsDescriptionText">
												<catESAD_cu:GoodsDescription>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:GoodsDescription>
											</xsl:for-each>
											<xsl:for-each select="ns0:GoodsMeasureDetails">
												<xsl:variable name="var340_GoodsMeasure" select="ns1:GoodsMeasure"/>
												<catESAD_cu:ProcessingGoodsQuantity>
													<cat_ru:GoodsQuantity>
														<xsl:value-of select="string(number(string($var340_GoodsMeasure)))"/>
													</cat_ru:GoodsQuantity>
													<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
														<cat_ru:MeasureUnitQualifierName>
															<xsl:value-of select="substring(string(.), '1', '13')"/>
														</cat_ru:MeasureUnitQualifierName>
													</xsl:for-each>
													<cat_ru:MeasureUnitQualifierCode>
														<xsl:value-of select="substring(string($var340_GoodsMeasure/@measurementUnitCode), '1', '3')"/>
													</cat_ru:MeasureUnitQualifierCode>
												</catESAD_cu:ProcessingGoodsQuantity>
											</xsl:for-each>
										</RUDECLcat:Heels>
									</xsl:for-each>
								</KDTout:KDToutCustomsConditions>
							</xsl:for-each>
							<xsl:for-each select="ns0:GoodsControlMeasureDetails">
								<xsl:variable name="var348_GoodsMeasure" select="ns1:GoodsMeasure"/>
								<KDTout:RBSupplementaryGoodsQuantity>
									<cat_ru:GoodsQuantity>
										<xsl:value-of select="string(number(string($var348_GoodsMeasure)))"/>
									</cat_ru:GoodsQuantity>
									<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
										<cat_ru:MeasureUnitQualifierName>
											<xsl:value-of select="substring(string(.), '1', '13')"/>
										</cat_ru:MeasureUnitQualifierName>
									</xsl:for-each>
									<cat_ru:MeasureUnitQualifierCode>
										<xsl:value-of select="substring(string($var348_GoodsMeasure/@measurementUnitCode), '1', '3')"/>
									</cat_ru:MeasureUnitQualifierCode>
								</KDTout:RBSupplementaryGoodsQuantity>
							</xsl:for-each>
							<xsl:for-each select="ns1:TotalGrossMassMeasure">
								<KDTout:TotalGrossMassMeasure>
									<cat_ru:GoodsQuantity>
										<xsl:value-of select="string(number(string(.)))"/>
									</cat_ru:GoodsQuantity>
									<cat_ru:MeasureUnitQualifierCode>
										<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
									</cat_ru:MeasureUnitQualifierCode>
								</KDTout:TotalGrossMassMeasure>
							</xsl:for-each>
							<xsl:for-each select="ns1:TotalNetMassMeasure">
								<KDTout:TotalNetMassMeasure>
									<cat_ru:GoodsQuantity>
										<xsl:value-of select="string(number(string(.)))"/>
									</cat_ru:GoodsQuantity>
									<cat_ru:MeasureUnitQualifierCode>
										<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
									</cat_ru:MeasureUnitQualifierCode>
								</KDTout:TotalNetMassMeasure>
							</xsl:for-each>
							<xsl:for-each select="ns0:InvestmentGoodsIdDetails">
								<KDTout:InvestmentGoodsIdDetails>
									<catESAD_cu:CountryCode>
										<xsl:value-of select="string(ns3:UnifiedCountryCode)"/>
									</catESAD_cu:CountryCode>
									<catESAD_cu:InvestmentProjectSeqId>
										<xsl:value-of select="string(ns1:InvestmentProjectSeqId)"/>
									</catESAD_cu:InvestmentProjectSeqId>
									<catESAD_cu:InvestmentProjectYear>
										<xsl:value-of select="string(ns1:InvestmentProjectYear)"/>
									</catESAD_cu:InvestmentProjectYear>
									<catESAD_cu:InvestmentGoodsListKindCode>
										<xsl:value-of select="string(ns1:InvestmentGoodsListKindCode)"/>
									</catESAD_cu:InvestmentGoodsListKindCode>
									<catESAD_cu:InvestmentProjectGoodsSeqId>
										<xsl:value-of select="string(ns1:InvestmentProjectGoodsSeqId)"/>
									</catESAD_cu:InvestmentProjectGoodsSeqId>
								</KDTout:InvestmentGoodsIdDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:DestinationCountryDetails">
								<KDTout:DestinationCountryDetails>
									<catESAD_cu:CountryCode>
										<xsl:value-of select="string(ns1:CACountryCode)"/>
									</catESAD_cu:CountryCode>
									<catESAD_cu:CountryName>
										<xsl:value-of select="string(ns1:ShortCountryName)"/>
									</catESAD_cu:CountryName>
									<catESAD_cu:RBCountryCode>
										<xsl:value-of select="string(ns3:TerritoryCode)"/>
									</catESAD_cu:RBCountryCode>
								</KDTout:DestinationCountryDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:GDCChangeDetails">
								<KDTout:ChangeCode>
									<KDTout:PhaseChanges>
										<xsl:value-of select="string(ns1:StageChangeCode)"/>
									</KDTout:PhaseChanges>
									<KDTout:BasisCompilation>
										<xsl:value-of select="string(ns1:ReasonChangeCode)"/>
									</KDTout:BasisCompilation>
									<KDTout:QuantityChanges>
										<xsl:value-of select="string(ns1:QuantityChangeCode)"/>
									</KDTout:QuantityChanges>
									<KDTout:CountryChanges>
										<xsl:value-of select="string(ns1:CountryChangeCode)"/>
									</KDTout:CountryChanges>
									<KDTout:TNVEDChanges>
										<xsl:value-of select="string(ns1:TNVEDChangeCode)"/>
									</KDTout:TNVEDChanges>
									<KDTout:CustCostChanges>
										<xsl:value-of select="string(ns1:CustomsCostChangeCode)"/>
									</KDTout:CustCostChanges>
									<KDTout:CustomsPaymentChanges>
										<xsl:value-of select="string(ns1:CustomsPaymentChangeCode)"/>
									</KDTout:CustomsPaymentChanges>
									<KDTout:OtherChanges>
										<xsl:value-of select="string(ns1:OtherChangeCode)"/>
									</KDTout:OtherChanges>
								</KDTout:ChangeCode>
							</xsl:for-each>
						</KDTout:KDToutGoods>
					</xsl:for-each>
					<xsl:if test="string((boolean($var9_GDCFactPaymentDetails) or boolean($var10_DefferedPaymentDetails))) != 'false'">
						<KDTout:KDToutPayments>
							<xsl:for-each select="$var9_GDCFactPaymentDetails">
								<xsl:variable name="var4_PreviousCAPaymentNAmount" select="ns1:PreviousCAPaymentNAmount"/>
								<xsl:variable name="var5_CAPaymentNAmount" select="ns1:CAPaymentNAmount"/>
								<KDTout:KDToutCustomsPayment>
									<catESAD_cu:PaymentModeCode>
										<xsl:value-of select="string(ns1:CustomsTaxModeCode)"/>
									</catESAD_cu:PaymentModeCode>
									<catESAD_cu:PaymentAmount>
										<xsl:value-of select="string(number(string($var5_CAPaymentNAmount)))"/>
									</catESAD_cu:PaymentAmount>
									<catESAD_cu:PaymentCurrencyCode>
										<xsl:value-of select="string($var5_CAPaymentNAmount/@currencyCode)"/>
									</catESAD_cu:PaymentCurrencyCode>
									<xsl:for-each select="ns1:ExchangeRate">
										<catESAD_cu:CurrencyRate>
											<xsl:value-of select="string(number(substring(string(number(string(.))), '1', '11')))"/>
										</catESAD_cu:CurrencyRate>
									</xsl:for-each>
									<xsl:for-each select="$var4_PreviousCAPaymentNAmount">
										<KDTout:PaymentPrevious>
											<xsl:value-of select="string(number(string(.)))"/>
										</KDTout:PaymentPrevious>
									</xsl:for-each>
									<xsl:for-each select="$var4_PreviousCAPaymentNAmount">
										<KDTout:RateCurrencyCodePrevious>
											<xsl:value-of select="string(@currencyCode)"/>
										</KDTout:RateCurrencyCodePrevious>
									</xsl:for-each>
									<xsl:for-each select="ns1:DifferenceCAPaymentNAmount">
										<KDTout:ChangeAmount>
											<xsl:value-of select="string(number(string(.)))"/>
										</KDTout:ChangeAmount>
									</xsl:for-each>
									<xsl:for-each select="ns0:GDCPaymentDocDetails">
										<xsl:variable name="var6_CAPaymentNAmount" select="ns1:CAPaymentNAmount"/>
										<xsl:variable name="var7_resultof_cast" select="string($var6_CAPaymentNAmount/@currencyCode)"/>
										<xsl:variable name="var8_resultof_cast" select="$var7_resultof_cast"/>
										<xsl:variable name="var9_resultof_equal" select="($var8_resultof_cast = '974')"/>
										<xsl:variable name="var10_resultof_equal" select="($var8_resultof_cast = '398')"/>
										<xsl:variable name="var12_val">
											<xsl:choose>
												<xsl:when test="string((string($var9_resultof_equal) != 'false')) != 'false'">
													<xsl:variable name="var11_PersonId" select="ns1:PersonId"/>
													<xsl:value-of select="boolean($var11_PersonId)"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="false()"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:variable>
										<xsl:variable name="var14_val">
											<xsl:choose>
												<xsl:when test="string((string($var9_resultof_equal) != 'false')) != 'false'">
													<xsl:variable name="var13_TaxpayerId" select="ns3:TaxpayerId"/>
													<xsl:value-of select="boolean($var13_TaxpayerId)"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="false()"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:variable>
										<xsl:variable name="var16_val">
											<xsl:choose>
												<xsl:when test="string((string($var10_resultof_equal) != 'false')) != 'false'">
													<xsl:variable name="var15_PersonId" select="ns1:PersonId"/>
													<xsl:value-of select="boolean($var15_PersonId)"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="false()"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:variable>
										<xsl:variable name="var18_val">
											<xsl:choose>
												<xsl:when test="string((string($var10_resultof_equal) != 'false')) != 'false'">
													<xsl:variable name="var17_TaxpayerId" select="ns3:TaxpayerId"/>
													<xsl:value-of select="boolean($var17_TaxpayerId)"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="false()"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:variable>
										<KDTout:PaymentDocument>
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
											<xsl:for-each select="ns1:PaymentDate">
												<KDTout:PaymentDate>
													<xsl:value-of select="string(.)"/>
												</KDTout:PaymentDate>
											</xsl:for-each>
											<KDTout:PaymentWayCode>
												<xsl:value-of select="string(ns1:CustomsTaxPaymentMethodCode)"/>
											</KDTout:PaymentWayCode>
											<KDTout:DocPaymentAmount>
												<xsl:value-of select="string(number(string($var6_CAPaymentNAmount)))"/>
											</KDTout:DocPaymentAmount>
											<KDTout:PaymentDocCurrencyCode>
												<xsl:value-of select="$var7_resultof_cast"/>
											</KDTout:PaymentDocCurrencyCode>
											<xsl:if test="string(((string((string($var18_val) != 'false')) != 'false') or (string((string($var16_val) != 'false')) != 'false'))) != 'false'">
												<KDTout:RKOrganizationFeatures>
													<xsl:if test="string((string((string($var18_val) != 'false')) != 'false')) != 'false'">
														<xsl:variable name="var19_result">
															<xsl:if test="string((string($var10_resultof_equal) != 'false')) != 'false'">
																<xsl:for-each select="ns3:TaxpayerId">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:if>
														</xsl:variable>
														<cat_ru:BIN>
															<xsl:value-of select="substring($var19_result, '1', '12')"/>
														</cat_ru:BIN>
													</xsl:if>
													<xsl:if test="string((string((string($var16_val) != 'false')) != 'false')) != 'false'">
														<xsl:variable name="var20_result">
															<xsl:if test="string((string($var10_resultof_equal) != 'false')) != 'false'">
																<xsl:for-each select="ns1:PersonId">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:if>
														</xsl:variable>
														<cat_ru:IIN>
															<xsl:value-of select="substring($var20_result, '1', '12')"/>
														</cat_ru:IIN>
													</xsl:if>
												</KDTout:RKOrganizationFeatures>
											</xsl:if>
											<xsl:if test="string(((string((string($var14_val) != 'false')) != 'false') or (string((string($var12_val) != 'false')) != 'false'))) != 'false'">
												<KDTout:RBOrganizationFeatures>
													<xsl:if test="string((string((string($var14_val) != 'false')) != 'false')) != 'false'">
														<xsl:variable name="var21_result">
															<xsl:if test="string((string($var9_resultof_equal) != 'false')) != 'false'">
																<xsl:for-each select="ns3:TaxpayerId">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:if>
														</xsl:variable>
														<cat_ru:UNP>
															<xsl:value-of select="substring($var21_result, '1', '9')"/>
														</cat_ru:UNP>
													</xsl:if>
													<xsl:if test="string((string((string($var12_val) != 'false')) != 'false')) != 'false'">
														<xsl:variable name="var22_result">
															<xsl:if test="string((string($var9_resultof_equal) != 'false')) != 'false'">
																<xsl:for-each select="ns1:PersonId">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:if>
														</xsl:variable>
														<cat_ru:RBIdentificationNumber>
															<xsl:value-of select="substring($var22_result, '1', '14')"/>
														</cat_ru:RBIdentificationNumber>
													</xsl:if>
												</KDTout:RBOrganizationFeatures>
											</xsl:if>
											<xsl:for-each select="ns1:CAUniqueCustomsNumberId">
												<xsl:variable name="var30_countryCode" select="@countryCode"/>
												<KDTout:UITN>
													<RUScat_ru:UITNCode>
														<xsl:value-of select="string(.)"/>
													</RUScat_ru:UITNCode>
													<xsl:if test="string(boolean($var30_countryCode)) != 'false'">
														<RUScat_ru:CountryCode>
															<xsl:value-of select="string($var30_countryCode)"/>
														</RUScat_ru:CountryCode>
													</xsl:if>
												</KDTout:UITN>
											</xsl:for-each>
											<xsl:for-each select="ns2:IdentityDocV3Details">
												<KDTout:IdentityCard>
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
													<xsl:for-each select="ns1:EDocCode">
														<RUDECLcat:EDocCode>
															<xsl:value-of select="string(.)"/>
														</RUDECLcat:EDocCode>
													</xsl:for-each>
													<xsl:for-each select="ns0:DocArchIdDetails">
														<RUDECLcat:DocArchIdDetails>
															<catESAD_cu:ElectronicDocumentID>
																<xsl:value-of select="string(ns1:EDocArchId)"/>
															</catESAD_cu:ElectronicDocumentID>
															<xsl:for-each select="ns1:EArchId">
																<catESAD_cu:ElectronicArchID>
																	<xsl:value-of select="string(.)"/>
																</catESAD_cu:ElectronicArchID>
															</xsl:for-each>
														</RUDECLcat:DocArchIdDetails>
													</xsl:for-each>
													<xsl:for-each select="ns0:DocumentPresentingDetails">
														<RUDECLcat:DocumentPresentingDetails>
															<xsl:for-each select="ns1:DocPresentKindCode">
																<RUDECLcat:DocPresentKindCode>
																	<xsl:value-of select="string(.)"/>
																</RUDECLcat:DocPresentKindCode>
															</xsl:for-each>
															<xsl:for-each select="ns3:DocKindCode">
																<RUDECLcat:PresentedDocumentModeCode>
																	<xsl:value-of select="substring(string(.), '1', '5')"/>
																</RUDECLcat:PresentedDocumentModeCode>
															</xsl:for-each>
															<xsl:for-each select="ns1:DocPresentDate">
																<RUDECLcat:DocPresentDate>
																	<xsl:value-of select="string(.)"/>
																</RUDECLcat:DocPresentDate>
															</xsl:for-each>
															<xsl:for-each select="ns0:CustomsDocIdDetails">
																<RUDECLcat:CustomsDocIdDetails>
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
																		<RUDECLcat:Code>
																			<xsl:value-of select="string(.)"/>
																		</RUDECLcat:Code>
																	</xsl:for-each>
																</RUDECLcat:CustomsDocIdDetails>
															</xsl:for-each>
															<xsl:for-each select="ns0:DTMDocDetails">
																<RUDECLcat:DTMDocDetails>
																	<cat_ru:CustomsCode>
																		<xsl:value-of select="string(ns3:CustomsOfficeCode)"/>
																	</cat_ru:CustomsCode>
																	<cat_ru:RegistrationDate>
																		<xsl:value-of select="string(ns3:DocCreationDate)"/>
																	</cat_ru:RegistrationDate>
																	<cat_ru:GTDNumber>
																		<xsl:value-of select="string(ns1:CustomsDocumentId)"/>
																	</cat_ru:GTDNumber>
																	<RUDECLcat:TransportModeCode>
																		<xsl:value-of select="substring(string(ns3:UnifiedTransportModeCode), '1', '2')"/>
																	</RUDECLcat:TransportModeCode>
																</RUDECLcat:DTMDocDetails>
															</xsl:for-each>
															<xsl:for-each select="ns0:TIRIdDetails">
																<RUDECLcat:TIRIdDetails>
																	<RUDECLcat:TIRSeries>
																		<xsl:value-of select="string(ns1:TIRSeriesId)"/>
																	</RUDECLcat:TIRSeries>
																	<RUDECLcat:TIRID>
																		<xsl:value-of select="string(ns1:TIRId)"/>
																	</RUDECLcat:TIRID>
																</RUDECLcat:TIRIdDetails>
															</xsl:for-each>
															<xsl:for-each select="ns1:PrecedingDocId">
																<RUDECLcat:OtherPrecedingDocId>
																	<xsl:value-of select="string(.)"/>
																</RUDECLcat:OtherPrecedingDocId>
															</xsl:for-each>
															<xsl:for-each select="ns3:DocCreationDate">
																<RUDECLcat:OtherPrecedingDocDate>
																	<xsl:value-of select="string(.)"/>
																</RUDECLcat:OtherPrecedingDocDate>
															</xsl:for-each>
														</RUDECLcat:DocumentPresentingDetails>
													</xsl:for-each>
												</KDTout:IdentityCard>
											</xsl:for-each>
										</KDTout:PaymentDocument>
									</xsl:for-each>
								</KDTout:KDToutCustomsPayment>
							</xsl:for-each>
							<xsl:for-each select="$var10_DefferedPaymentDetails">
								<KDTout:CUDelayPayments>
									<catESAD_cu:PaymentModeCode>
										<xsl:value-of select="string(ns1:CustomsTaxModeCode)"/>
									</catESAD_cu:PaymentModeCode>
									<xsl:for-each select="ns3:EndDate">
										<catESAD_cu:EndDate>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:EndDate>
									</xsl:for-each>
									<xsl:for-each select="ns0:PaymentSheduleDetails">
										<catESAD_cu:PaymentSheduleDetails>
											<catESAD_cu:ObjectOrdinal>
												<xsl:value-of select="string(floor(number(string(ns3:ObjectOrdinal))))"/>
											</catESAD_cu:ObjectOrdinal>
											<catESAD_cu:EndDate>
												<xsl:value-of select="string(ns3:EndDate)"/>
											</catESAD_cu:EndDate>
										</catESAD_cu:PaymentSheduleDetails>
									</xsl:for-each>
								</KDTout:CUDelayPayments>
							</xsl:for-each>
						</KDTout:KDToutPayments>
					</xsl:if>
					<xsl:for-each select="$var2_GDCGoodsShipmentDetails/ns0:PaymentGuaranteeDetails">
						<KDTout:Guarantee>
							<catESAD_cu:PaymentWayCode>
								<xsl:value-of select="string(ns1:PaymentGuaranteeMethodCode)"/>
							</catESAD_cu:PaymentWayCode>
							<catESAD_cu:Amount>
								<xsl:value-of select="string(number(string(ns1:GuaranteeAmount)))"/>
							</catESAD_cu:Amount>
							<xsl:for-each select="ns0:GuaranteeDocDetails">
								<catESAD_cu:GuaranteeDocDetails>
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
										<catESAD_cu:DocStartDate>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:DocStartDate>
									</xsl:for-each>
									<xsl:for-each select="ns3:DocValidityDate">
										<catESAD_cu:DocValidityDate>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:DocValidityDate>
									</xsl:for-each>
									<xsl:for-each select="ns3:DocKindCode">
										<catESAD_cu:DocKindCode>
											<xsl:value-of select="substring(string(.), '1', '5')"/>
										</catESAD_cu:DocKindCode>
									</xsl:for-each>
								</catESAD_cu:GuaranteeDocDetails>
							</xsl:for-each>
							<xsl:for-each select="ns3:TaxpayerId">
								<catESAD_cu:UNP>
									<xsl:value-of select="substring(string(.), '1', '9')"/>
								</catESAD_cu:UNP>
							</xsl:for-each>
							<xsl:for-each select="ns3:BankId">
								<catESAD_cu:BIC>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:BIC>
							</xsl:for-each>
						</KDTout:Guarantee>
					</xsl:for-each>
				</KDTout:KDToutGoodsShipment>
			</xsl:for-each>
			<xsl:for-each select="$var1_GoodsDeclaration">
				<xsl:variable name="var3_CustomsDeclarationIdDetails" select="ns0:CustomsDeclarationIdDetails"/>
				<KDTout:GtdRegistryNumber>
					<cat_ru:CustomsCode>
						<xsl:value-of select="string($var3_CustomsDeclarationIdDetails/ns3:CustomsOfficeCode)"/>
					</cat_ru:CustomsCode>
					<cat_ru:RegistrationDate>
						<xsl:value-of select="string($var3_CustomsDeclarationIdDetails/ns3:DocCreationDate)"/>
					</cat_ru:RegistrationDate>
					<cat_ru:GTDNumber>
						<xsl:value-of select="string($var3_CustomsDeclarationIdDetails/ns1:CustomsDocumentId)"/>
					</cat_ru:GTDNumber>
				</KDTout:GtdRegistryNumber>
			</xsl:for-each>
			<xsl:for-each select="$var1_GoodsDeclaration/ns0:SignatoryPersonV2Details">
				<xsl:variable name="var381_SigningDetails" select="ns0:SigningDetails"/>
				<xsl:variable name="var382_FullNameDetails" select="$var381_SigningDetails/ns2:FullNameDetails"/>
				<KDTout:FilledPerson>
					<RUDECLcat:SigningDetails>
						<xsl:for-each select="$var382_FullNameDetails/ns3:LastName">
							<cat_ru:PersonSurname>
								<xsl:value-of select="string(.)"/>
							</cat_ru:PersonSurname>
						</xsl:for-each>
						<xsl:for-each select="$var382_FullNameDetails/ns3:FirstName">
							<cat_ru:PersonName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:PersonName>
						</xsl:for-each>
						<xsl:for-each select="$var382_FullNameDetails/ns3:MiddleName">
							<cat_ru:PersonMiddleName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:PersonMiddleName>
						</xsl:for-each>
						<xsl:for-each select="$var381_SigningDetails/ns3:PositionName">
							<cat_ru:PersonPost>
								<xsl:value-of select="string(.)"/>
							</cat_ru:PersonPost>
						</xsl:for-each>
						<xsl:if test="string(boolean($var381_SigningDetails/ns2:CommunicationDetails)) != 'false'">
							<RUScat_ru:CommunicationDetails>
								<xsl:call-template name="transformCommunicationDetails">
									<xsl:with-param name="parent" select="$var381_SigningDetails"/>
									<xsl:with-param name="nodePrefix" select="'cat_ru'"/>
									<xsl:with-param name="nodeNS" select="'urn:customs.ru:CommonAggregateTypes:5.10.0'"/>
								</xsl:call-template>
							</RUScat_ru:CommunicationDetails>
						</xsl:if>
						<RUScat_ru:SigningDate>
							<xsl:value-of select="concat(string($var381_SigningDetails/ns1:SigningDate), 'T00:00:00Z')"/>
						</RUScat_ru:SigningDate>
					</RUDECLcat:SigningDetails>
					<xsl:for-each select="ns2:IdentityDocV3Details">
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
							<xsl:for-each select="ns3:AuthorityId">
								<RUScat_ru:AuthorityId>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:AuthorityId>
							</xsl:for-each>
							<RUScat_ru:CountryCode>
								<xsl:value-of select="string(ns3:UnifiedCountryCode)"/>
							</RUScat_ru:CountryCode>
							<xsl:for-each select="ns1:EDocCode">
								<RUDECLcat:EDocCode>
									<xsl:value-of select="string(.)"/>
								</RUDECLcat:EDocCode>
							</xsl:for-each>
							<xsl:for-each select="ns0:DocArchIdDetails">
								<RUDECLcat:DocArchIdDetails>
									<catESAD_cu:ElectronicDocumentID>
										<xsl:value-of select="string(ns1:EDocArchId)"/>
									</catESAD_cu:ElectronicDocumentID>
									<xsl:for-each select="ns1:EArchId">
										<catESAD_cu:ElectronicArchID>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:ElectronicArchID>
									</xsl:for-each>
								</RUDECLcat:DocArchIdDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:DocumentPresentingDetails">
								<RUDECLcat:DocumentPresentingDetails>
									<xsl:for-each select="ns1:DocPresentKindCode">
										<RUDECLcat:DocPresentKindCode>
											<xsl:value-of select="string(.)"/>
										</RUDECLcat:DocPresentKindCode>
									</xsl:for-each>
									<xsl:for-each select="ns3:DocKindCode">
										<RUDECLcat:PresentedDocumentModeCode>
											<xsl:value-of select="substring(string(.), '1', '5')"/>
										</RUDECLcat:PresentedDocumentModeCode>
									</xsl:for-each>
									<xsl:for-each select="ns1:DocPresentDate">
										<RUDECLcat:DocPresentDate>
											<xsl:value-of select="string(.)"/>
										</RUDECLcat:DocPresentDate>
									</xsl:for-each>
									<xsl:for-each select="ns0:CustomsDocIdDetails">
										<RUDECLcat:CustomsDocIdDetails>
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
												<RUDECLcat:Code>
													<xsl:value-of select="string(.)"/>
												</RUDECLcat:Code>
											</xsl:for-each>
										</RUDECLcat:CustomsDocIdDetails>
									</xsl:for-each>
									<xsl:for-each select="ns0:DTMDocDetails">
										<RUDECLcat:DTMDocDetails>
											<cat_ru:CustomsCode>
												<xsl:value-of select="string(ns3:CustomsOfficeCode)"/>
											</cat_ru:CustomsCode>
											<cat_ru:RegistrationDate>
												<xsl:value-of select="string(ns3:DocCreationDate)"/>
											</cat_ru:RegistrationDate>
											<cat_ru:GTDNumber>
												<xsl:value-of select="string(ns1:CustomsDocumentId)"/>
											</cat_ru:GTDNumber>
											<RUDECLcat:TransportModeCode>
												<xsl:value-of select="substring(string(ns3:UnifiedTransportModeCode), '1', '2')"/>
											</RUDECLcat:TransportModeCode>
										</RUDECLcat:DTMDocDetails>
									</xsl:for-each>
									<xsl:for-each select="ns0:TIRIdDetails">
										<RUDECLcat:TIRIdDetails>
											<RUDECLcat:TIRSeries>
												<xsl:value-of select="string(ns1:TIRSeriesId)"/>
											</RUDECLcat:TIRSeries>
											<RUDECLcat:TIRID>
												<xsl:value-of select="string(ns1:TIRId)"/>
											</RUDECLcat:TIRID>
										</RUDECLcat:TIRIdDetails>
									</xsl:for-each>
									<xsl:for-each select="ns1:PrecedingDocId">
										<RUDECLcat:OtherPrecedingDocId>
											<xsl:value-of select="string(.)"/>
										</RUDECLcat:OtherPrecedingDocId>
									</xsl:for-each>
									<xsl:for-each select="ns3:DocCreationDate">
										<RUDECLcat:OtherPrecedingDocDate>
											<xsl:value-of select="string(.)"/>
										</RUDECLcat:OtherPrecedingDocDate>
									</xsl:for-each>
								</RUDECLcat:DocumentPresentingDetails>
							</xsl:for-each>
						</RUDECLcat:SignatoryPersonIdentityDetails>
					</xsl:for-each>
					<xsl:for-each select="ns1:QualificationCertificateId">
						<RUDECLcat:QualificationCertificate>
							<xsl:value-of select="string(.)"/>
						</RUDECLcat:QualificationCertificate>
					</xsl:for-each>
					<xsl:for-each select="ns0:PowerOfAttorneyDetails">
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
				</KDTout:FilledPerson>
			</xsl:for-each>
			<xsl:for-each select="$var1_GoodsDeclaration/ns0:SignatoryRepresentativeDetails">
				<xsl:variable name="var383_BrokerRegistryDocDetails" select="ns0:RegisterDocumentIdDetails"/>
				<xsl:variable name="var384_RepresentativeContractDetails" select="ns0:RepresentativeContractDetails"/>
				<xsl:variable name="var385_DocKindCode" select="$var383_BrokerRegistryDocDetails/ns3:DocKindCode"/>
				<xsl:variable name="var386_RegisterDocumentIdDetails" select="$var383_BrokerRegistryDocDetails/ns0:RegisterDocumentIdDetails"/>
				<xsl:variable name="var387_UnifiedCountryCode" select="$var383_BrokerRegistryDocDetails/ns3:UnifiedCountryCode"/>
				<KDTout:CustomsRepresentative>
					<RUDECLcat:BrokerRegistryDocDetails>
						<xsl:for-each select="$var385_DocKindCode">
							<RUDECLcat:DocKindCode>
								<xsl:value-of select="substring(string(.), '1', '5')"/>
							</RUDECLcat:DocKindCode>
						</xsl:for-each>
						<xsl:for-each select="$var387_UnifiedCountryCode">
							<RUDECLcat:CountryA2Code>
								<xsl:value-of select="string(.)"/>
							</RUDECLcat:CountryA2Code>
						</xsl:for-each>
						<RUDECLcat:RegistrationNumberId>
							<xsl:value-of select="string($var386_RegisterDocumentIdDetails/ns1:RegistrationNumberId)"/>
						</RUDECLcat:RegistrationNumberId>
						<!--xsl:for-each select="$var385_DocKindCode">
							<RUDECLcat:RegisterDocumentDetails>
								<xsl:for-each select="$var387_UnifiedCountryCode">
									<RUScat_ru:CountryA2Code>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:CountryA2Code>
								</xsl:for-each>
								<RUScat_ru:RegistrationNumberId>
									<xsl:value-of select="string($var386_RegisterDocumentIdDetails/ns1:RegistrationNumberId)"/>
								</RUScat_ru:RegistrationNumberId>
								<xsl:for-each select="$var386_RegisterDocumentIdDetails/ns1:ReregistrationCode">
									<RUScat_ru:ReregistrationCode>
										<xsl:value-of select="substring(string(.), '1', '1')"/>
									</RUScat_ru:ReregistrationCode>
								</xsl:for-each>
								<xsl:for-each select="$var386_RegisterDocumentIdDetails/ns1:AEORegistryKindCode">
									<RUScat_ru:AEORegistryKindCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AEORegistryKindCode>
								</xsl:for-each>
							</RUDECLcat:RegisterDocumentDetails>
						</xsl:for-each-->
					</RUDECLcat:BrokerRegistryDocDetails>
					<RUDECLcat:RepresentativeContractDetails>
						<xsl:for-each select="$var384_RepresentativeContractDetails/ns3:DocName">
							<cat_ru:PrDocumentName>
								<xsl:value-of select="substring(string(.), '1', '250')"/>
							</cat_ru:PrDocumentName>
						</xsl:for-each>
						<xsl:for-each select="$var384_RepresentativeContractDetails/ns3:DocId">
							<cat_ru:PrDocumentNumber>
								<xsl:value-of select="string(.)"/>
							</cat_ru:PrDocumentNumber>
						</xsl:for-each>
						<xsl:for-each select="$var384_RepresentativeContractDetails/ns3:DocCreationDate">
							<cat_ru:PrDocumentDate>
								<xsl:value-of select="string(.)"/>
							</cat_ru:PrDocumentDate>
						</xsl:for-each>
						<xsl:for-each select="$var384_RepresentativeContractDetails/ns3:DocStartDate">
							<RUScat_ru:DocStartDate>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:DocStartDate>
						</xsl:for-each>
						<xsl:for-each select="$var384_RepresentativeContractDetails/ns3:DocValidityDate">
							<RUScat_ru:DocValidityDate>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:DocValidityDate>
						</xsl:for-each>
						<xsl:for-each select="$var384_RepresentativeContractDetails/ns3:DocKindCode">
							<RUScat_ru:DocKindCode>
								<xsl:value-of select="substring(string(.), '1', '5')"/>
							</RUScat_ru:DocKindCode>
						</xsl:for-each>
					</RUDECLcat:RepresentativeContractDetails>
				</KDTout:CustomsRepresentative>
			</xsl:for-each>
			<KDTout:KDTFilledInfo>
				<xsl:for-each select="$var1_GoodsDeclaration/ns1:GDCSecurityLabelId">
					<KDTout:SecurityLabelCode>
						<xsl:value-of select="string(.)"/>
					</KDTout:SecurityLabelCode>
				</xsl:for-each>
				<xsl:for-each select="$var1_GoodsDeclaration">
					<xsl:variable name="var6_GDCSignatoryPersonDetails" select="ns0:GDCSignatoryPersonDetails"/>
					<xsl:variable name="var7_SigningDetails" select="$var6_GDCSignatoryPersonDetails/ns0:SigningDetails"/>
					<xsl:variable name="var8_FullNameDetails" select="$var7_SigningDetails/ns2:FullNameDetails"/>
					<KDTout:FilledPerson>
						<RUDECLcat:SigningDetails>
							<xsl:for-each select="$var8_FullNameDetails/ns3:LastName">
								<cat_ru:PersonSurname>
									<xsl:value-of select="string(.)"/>
								</cat_ru:PersonSurname>
							</xsl:for-each>
							<xsl:for-each select="$var8_FullNameDetails/ns3:FirstName">
								<cat_ru:PersonName>
									<xsl:value-of select="string(.)"/>
								</cat_ru:PersonName>
							</xsl:for-each>
							<xsl:for-each select="$var8_FullNameDetails/ns3:MiddleName">
								<cat_ru:PersonMiddleName>
									<xsl:value-of select="string(.)"/>
								</cat_ru:PersonMiddleName>
							</xsl:for-each>
							<xsl:for-each select="$var7_SigningDetails/ns3:PositionName">
								<cat_ru:PersonPost>
									<xsl:value-of select="string(.)"/>
								</cat_ru:PersonPost>
							</xsl:for-each>
							<xsl:if test="string(boolean($var7_SigningDetails/ns2:CommunicationDetails)) != 'false'">
								<RUScat_ru:CommunicationDetails>
									<xsl:call-template name="transformCommunicationDetails">
										<xsl:with-param name="parent" select="$var7_SigningDetails"/>
										<xsl:with-param name="nodePrefix" select="'cat_ru'"/>
										<xsl:with-param name="nodeNS" select="'urn:customs.ru:CommonAggregateTypes:5.10.0'"/>
									</xsl:call-template>
								</RUScat_ru:CommunicationDetails>
							</xsl:if>
							<RUScat_ru:SigningDate>
								<xsl:value-of select="concat(string($var7_SigningDetails/ns1:SigningDate), 'T00:00:00Z')"/>
							</RUScat_ru:SigningDate>
						</RUDECLcat:SigningDetails>
						<xsl:for-each select="$var6_GDCSignatoryPersonDetails/ns2:IdentityDocV3Details">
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
								<xsl:for-each select="ns3:AuthorityId">
									<RUScat_ru:AuthorityId>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:AuthorityId>
								</xsl:for-each>
								<RUScat_ru:CountryCode>
									<xsl:value-of select="string(ns3:UnifiedCountryCode)"/>
								</RUScat_ru:CountryCode>
								<xsl:for-each select="ns1:EDocCode">
									<RUDECLcat:EDocCode>
										<xsl:value-of select="string(.)"/>
									</RUDECLcat:EDocCode>
								</xsl:for-each>
								<xsl:for-each select="ns0:DocArchIdDetails">
									<RUDECLcat:DocArchIdDetails>
										<catESAD_cu:ElectronicDocumentID>
											<xsl:value-of select="string(ns1:EDocArchId)"/>
										</catESAD_cu:ElectronicDocumentID>
										<xsl:for-each select="ns1:EArchId">
											<catESAD_cu:ElectronicArchID>
												<xsl:value-of select="string(.)"/>
											</catESAD_cu:ElectronicArchID>
										</xsl:for-each>
									</RUDECLcat:DocArchIdDetails>
								</xsl:for-each>
								<xsl:for-each select="ns0:DocumentPresentingDetails">
									<RUDECLcat:DocumentPresentingDetails>
										<xsl:for-each select="ns1:DocPresentKindCode">
											<RUDECLcat:DocPresentKindCode>
												<xsl:value-of select="string(.)"/>
											</RUDECLcat:DocPresentKindCode>
										</xsl:for-each>
										<xsl:for-each select="ns3:DocKindCode">
											<RUDECLcat:PresentedDocumentModeCode>
												<xsl:value-of select="substring(string(.), '1', '5')"/>
											</RUDECLcat:PresentedDocumentModeCode>
										</xsl:for-each>
										<xsl:for-each select="ns1:DocPresentDate">
											<RUDECLcat:DocPresentDate>
												<xsl:value-of select="string(.)"/>
											</RUDECLcat:DocPresentDate>
										</xsl:for-each>
										<xsl:for-each select="ns0:CustomsDocIdDetails">
											<RUDECLcat:CustomsDocIdDetails>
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
													<RUDECLcat:Code>
														<xsl:value-of select="string(.)"/>
													</RUDECLcat:Code>
												</xsl:for-each>
											</RUDECLcat:CustomsDocIdDetails>
										</xsl:for-each>
										<xsl:for-each select="ns0:DTMDocDetails">
											<RUDECLcat:DTMDocDetails>
												<cat_ru:CustomsCode>
													<xsl:value-of select="string(ns3:CustomsOfficeCode)"/>
												</cat_ru:CustomsCode>
												<cat_ru:RegistrationDate>
													<xsl:value-of select="string(ns3:DocCreationDate)"/>
												</cat_ru:RegistrationDate>
												<cat_ru:GTDNumber>
													<xsl:value-of select="string(ns1:CustomsDocumentId)"/>
												</cat_ru:GTDNumber>
												<RUDECLcat:TransportModeCode>
													<xsl:value-of select="substring(string(ns3:UnifiedTransportModeCode), '1', '2')"/>
												</RUDECLcat:TransportModeCode>
											</RUDECLcat:DTMDocDetails>
										</xsl:for-each>
										<xsl:for-each select="ns0:TIRIdDetails">
											<RUDECLcat:TIRIdDetails>
												<RUDECLcat:TIRSeries>
													<xsl:value-of select="string(ns1:TIRSeriesId)"/>
												</RUDECLcat:TIRSeries>
												<RUDECLcat:TIRID>
													<xsl:value-of select="string(ns1:TIRId)"/>
												</RUDECLcat:TIRID>
											</RUDECLcat:TIRIdDetails>
										</xsl:for-each>
										<xsl:for-each select="ns1:PrecedingDocId">
											<RUDECLcat:OtherPrecedingDocId>
												<xsl:value-of select="string(.)"/>
											</RUDECLcat:OtherPrecedingDocId>
										</xsl:for-each>
										<xsl:for-each select="ns3:DocCreationDate">
											<RUDECLcat:OtherPrecedingDocDate>
												<xsl:value-of select="string(.)"/>
											</RUDECLcat:OtherPrecedingDocDate>
										</xsl:for-each>
									</RUDECLcat:DocumentPresentingDetails>
								</xsl:for-each>
							</RUDECLcat:SignatoryPersonIdentityDetails>
						</xsl:for-each>
						<xsl:for-each select="$var6_GDCSignatoryPersonDetails/ns1:QualificationCertificateId">
							<RUDECLcat:QualificationCertificate>
								<xsl:value-of select="string(.)"/>
							</RUDECLcat:QualificationCertificate>
						</xsl:for-each>
						<xsl:for-each select="$var6_GDCSignatoryPersonDetails/ns0:PowerOfAttorneyDetails">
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
					</KDTout:FilledPerson>
				</xsl:for-each>
				<xsl:for-each select="$var1_GoodsDeclaration/ns0:GDCSignatoryRepresentativeDetails">
					<xsl:variable name="var383.1_BrokerRegistryDocDetails" select="ns0:BrokerRegistryDocDetails"/>
					<xsl:variable name="var384.1_RepresentativeContractDetails" select="ns0:RepresentativeContractDetails"/>
					<xsl:variable name="var385.1_DocKindCode" select="$var383.1_BrokerRegistryDocDetails/ns3:DocKindCode"/>
					<xsl:variable name="var386.1_RegisterDocumentIdDetails" select="$var383.1_BrokerRegistryDocDetails/ns0:RegisterDocumentIdDetails"/>
					<xsl:variable name="var387.1_UnifiedCountryCode" select="$var386.1_RegisterDocumentIdDetails/ns3:UnifiedCountryCode"/>
					<KDTout:CustomsRepresentative>
						<RUDECLcat:BrokerRegistryDocDetails>
							<xsl:for-each select="$var385.1_DocKindCode">
								<RUDECLcat:DocKindCode>
									<xsl:value-of select="substring(string(.), '1', '5')"/>
								</RUDECLcat:DocKindCode>
							</xsl:for-each>
							<xsl:for-each select="$var387.1_UnifiedCountryCode">
								<RUDECLcat:CountryA2Code>
									<xsl:value-of select="string(.)"/>
								</RUDECLcat:CountryA2Code>
							</xsl:for-each>
							<RUDECLcat:RegistrationNumberId>
								<xsl:value-of select="string($var386.1_RegisterDocumentIdDetails/ns1:RegistrationNumberId)"/>
							</RUDECLcat:RegistrationNumberId>
							<!--xsl:for-each select="$var385.1_DocKindCode">
								<RUDECLcat:RegisterDocumentDetails>
									<xsl:for-each select="$var387.1_UnifiedCountryCode">
										<RUScat_ru:CountryA2Code>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:CountryA2Code>
									</xsl:for-each>
									<RUScat_ru:RegistrationNumberId>
										<xsl:value-of select="string($var386.1_RegisterDocumentIdDetails/ns1:RegistrationNumberId)"/>
									</RUScat_ru:RegistrationNumberId>
									<xsl:for-each select="$var386.1_RegisterDocumentIdDetails/ns1:ReregistrationCode">
										<RUScat_ru:ReregistrationCode>
											<xsl:value-of select="substring(string(.), '1', '1')"/>
										</RUScat_ru:ReregistrationCode>
									</xsl:for-each>
									<xsl:for-each select="$var386.1_RegisterDocumentIdDetails/ns1:AEORegistryKindCode">
										<RUScat_ru:AEORegistryKindCode>
											<xsl:value-of select="string(.)"/>
										</RUScat_ru:AEORegistryKindCode>
									</xsl:for-each>
								</RUDECLcat:RegisterDocumentDetails>
							</xsl:for-each-->
						</RUDECLcat:BrokerRegistryDocDetails>
						<RUDECLcat:RepresentativeContractDetails>
							<xsl:for-each select="$var384.1_RepresentativeContractDetails/ns3:DocName">
								<cat_ru:PrDocumentName>
									<xsl:value-of select="substring(string(.), '1', '250')"/>
								</cat_ru:PrDocumentName>
							</xsl:for-each>
							<xsl:for-each select="$var384.1_RepresentativeContractDetails/ns3:DocId">
								<cat_ru:PrDocumentNumber>
									<xsl:value-of select="string(.)"/>
								</cat_ru:PrDocumentNumber>
							</xsl:for-each>
							<xsl:for-each select="$var384.1_RepresentativeContractDetails/ns3:DocCreationDate">
								<cat_ru:PrDocumentDate>
									<xsl:value-of select="string(.)"/>
								</cat_ru:PrDocumentDate>
							</xsl:for-each>
							<xsl:for-each select="$var384.1_RepresentativeContractDetails/ns3:DocStartDate">
								<RUScat_ru:DocStartDate>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:DocStartDate>
							</xsl:for-each>
							<xsl:for-each select="$var384.1_RepresentativeContractDetails/ns3:DocValidityDate">
								<RUScat_ru:DocValidityDate>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:DocValidityDate>
							</xsl:for-each>
							<xsl:for-each select="$var384.1_RepresentativeContractDetails/ns3:DocKindCode">
								<RUScat_ru:DocKindCode>
									<xsl:value-of select="substring(string(.), '1', '5')"/>
								</RUScat_ru:DocKindCode>
							</xsl:for-each>
						</RUDECLcat:RepresentativeContractDetails>
					</KDTout:CustomsRepresentative>
				</xsl:for-each>
			</KDTout:KDTFilledInfo>
			<xsl:for-each select="$var1_GoodsDeclaration/ns0:GDCChangeDetails">
				<KDTout:ChangeCode>
					<KDTout:PhaseChanges>
						<xsl:value-of select="string(ns1:StageChangeCode)"/>
					</KDTout:PhaseChanges>
					<KDTout:BasisCompilation>
						<xsl:value-of select="string(ns1:ReasonChangeCode)"/>
					</KDTout:BasisCompilation>
					<KDTout:QuantityChanges>
						<xsl:value-of select="string(ns1:QuantityChangeCode)"/>
					</KDTout:QuantityChanges>
					<KDTout:CountryChanges>
						<xsl:value-of select="string(ns1:CountryChangeCode)"/>
					</KDTout:CountryChanges>
					<KDTout:TNVEDChanges>
						<xsl:value-of select="string(ns1:TNVEDChangeCode)"/>
					</KDTout:TNVEDChanges>
					<KDTout:CustCostChanges>
						<xsl:value-of select="string(ns1:CustomsCostChangeCode)"/>
					</KDTout:CustCostChanges>
					<KDTout:CustomsPaymentChanges>
						<xsl:value-of select="string(ns1:CustomsPaymentChangeCode)"/>
					</KDTout:CustomsPaymentChanges>
					<KDTout:OtherChanges>
						<xsl:value-of select="string(ns1:OtherChangeCode)"/>
					</KDTout:OtherChanges>
				</KDTout:ChangeCode>
			</xsl:for-each>
		</KDTout:KDTout_CU>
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
