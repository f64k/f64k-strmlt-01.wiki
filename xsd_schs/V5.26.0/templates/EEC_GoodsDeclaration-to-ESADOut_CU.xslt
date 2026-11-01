<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" 
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
	xmlns:xs="http://www.w3.org/2001/XMLSchema" 
	xmlns:ns0="urn:EEC:M:CA:ComplexDataObjects:v1.8.1" 
	xmlns:ns1="urn:EEC:M:CA:SimpleDataObjects:v1.8.1" 
	xmlns:ns2="urn:EEC:M:ComplexDataObjects:v0.4.14" 
	xmlns:ns3="urn:EEC:M:SimpleDataObjects:v0.4.14" 
	xmlns:ns4="urn:EEC:R:055:GoodsDeclaration:v1.0.0" 
	exclude-result-prefixes="xs ns0 ns1 ns2 ns3 ns4">
	<xsl:output method="xml" encoding="UTF-8" indent="yes"/>
	<xsl:template match="/">
		<xsl:variable name="var1_GoodsDeclaration" select="ns4:GoodsDeclaration"/>
		<ESADout_CU:ESADout_CU xmlns:cat_ru="urn:customs.ru:CommonAggregateTypes:5.24.0" 
			xmlns:RUScat_ru="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" 
			xmlns:catESAD_cu="urn:customs.ru:CUESADCommonAggregateTypesCust:5.24.0" 
			xmlns:RUDECLcat="urn:customs.ru:RUDeclCommonAggregateTypesCust:5.24.0" 
			xmlns:ESADout_CU="urn:customs.ru:Information:CustomsDocuments:ESADout_CU:5.24.0">
			<xsl:attribute name="DocumentModeID">1006107E</xsl:attribute>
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
			<ESADout_CU:EECEDocHeaderAddInfo>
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
			</ESADout_CU:EECEDocHeaderAddInfo>
			<xsl:for-each select="$var1_GoodsDeclaration">
				<ESADout_CU:CustomsProcedure>
					<xsl:value-of select="string(ns1:DeclarationKindCode)"/>
				</ESADout_CU:CustomsProcedure>
			</xsl:for-each>
			<xsl:for-each select="$var1_GoodsDeclaration/ns1:CustomsProcedureCode">
				<ESADout_CU:CustomsModeCode>
					<xsl:value-of select="string(.)"/>
				</ESADout_CU:CustomsModeCode>
			</xsl:for-each>
			<!--xsl:for-each select="$var1_GoodsDeclaration/ns1:TransitFeatureCode">
				<ESADout_CU:TransitFeature>
					<xsl:value-of select="string(.)"/>
				</ESADout_CU:TransitFeature>
			</xsl:for-each-->
			<!--xsl:for-each select="$var1_GoodsDeclaration/ns1:TransitProcedureCode">
				<ESADout_CU:TransitDirectionCode>
					<xsl:value-of select="string(.)"/>
				</ESADout_CU:TransitDirectionCode>
			</xsl:for-each-->
			<xsl:for-each select="$var1_GoodsDeclaration">
				<ESADout_CU:ElectronicDocumentSign>
					<xsl:value-of select="string(ns1:EDocIndicatorCode)"/>
				</ESADout_CU:ElectronicDocumentSign>
			</xsl:for-each>
			<xsl:for-each select="$var1_GoodsDeclaration/ns1:DocUsageCode">
				<ESADout_CU:DocUsageCode>
					<xsl:value-of select="string(.)"/>
				</ESADout_CU:DocUsageCode>
			</xsl:for-each>
			<xsl:for-each select="$var1_GoodsDeclaration/ns1:DeclarationFeatureCode">
				<ESADout_CU:DeclarationKind>
					<xsl:value-of select="string(.)"/>
				</ESADout_CU:DeclarationKind>
			</xsl:for-each>
			<xsl:for-each select="$var1_GoodsDeclaration/ns1:SubsoilUserCode">
				<ESADout_CU:SubsoilSign>
					<xsl:value-of select="string(.)"/>
				</ESADout_CU:SubsoilSign>
			</xsl:for-each>
			<!--xsl:for-each select="$var1_GoodsDeclaration/ns0:SealDetails/ns1:SealDeviceId">
				<ESADout_CU:SealNumber>
					<xsl:value-of select="string(.)"/>
				</ESADout_CU:SealNumber>
			</xsl:for-each>
			<xsl:for-each select="$var1_GoodsDeclaration/ns0:SealDetails">
				<ESADout_CU:SealQuantity>
					<xsl:value-of select="string(number(substring(string(floor(number(string(ns1:SealQuantity)))), '1', '3')))"/>
				</ESADout_CU:SealQuantity>
			</xsl:for-each>
			<xsl:for-each select="$var1_GoodsDeclaration/ns0:SealDetails/ns3:SealId">
				<ESADout_CU:SealId>
					<xsl:value-of select="string(.)"/>
				</ESADout_CU:SealId>
			</xsl:for-each>
			<xsl:for-each select="$var1_GoodsDeclaration/ns0:SealDetails/ns3:DescriptionText">
				<xsl:call-template name="splitBy">
					<xsl:with-param name="nodeName" select="'SealDescriptionText'"/>
					<xsl:with-param name="nodeNS" select="'urn:customs.ru:Information:CustomsDocuments:ESADout_CU:5.21.0'"/>
					<xsl:with-param name="nodePrefix" select="'ESADout_CU'"/>
					<xsl:with-param name="text" select="."/>
					<xsl:with-param name="chunkSize" select="'500'"/>
				</xsl:call-template>
			</xsl:for-each-->
			<ESADout_CU:RecipientCountryCode>RU</ESADout_CU:RecipientCountryCode>
			<xsl:for-each select="$var1_GoodsDeclaration/ns1:PlaceName">
				<ESADout_CU:ExecutionPlace>
					<xsl:value-of select="substring(string(.), '1', '35')"/>
				</ESADout_CU:ExecutionPlace>
			</xsl:for-each>
			<!--xsl:for-each select="$var1_GoodsDeclaration/ns0:RailwayStampDetails">
				<ESADout_CU:RailwayStationCode>
					<xsl:value-of select="string(ns1:RailwayStationCode)"/>
				</ESADout_CU:RailwayStationCode>
			</xsl:for-each>
			<xsl:for-each select="$var1_GoodsDeclaration/ns0:RailwayStampDetails/ns3:EventDate">
				<ESADout_CU:RailwayStampDate>
					<xsl:value-of select="string(.)"/>
				</ESADout_CU:RailwayStampDate>
			</xsl:for-each-->
			<xsl:for-each select="$var1_GoodsDeclaration/ns1:InternalDocId">
				<ESADout_CU:RegNumberDoc>
					<xsl:value-of select="string(.)"/>
				</ESADout_CU:RegNumberDoc>
			</xsl:for-each>
			<!--xsl:for-each select="$var1_GoodsDeclaration/ns1:SecurityLabelId">
				<ESADout_CU:SecurityLabelCode>
					<xsl:value-of select="string(.)"/>
				</ESADout_CU:SecurityLabelCode>
			</xsl:for-each-->
			<xsl:for-each select="$var1_GoodsDeclaration">
				<xsl:variable name="var396_cur" select="."/>
				<xsl:variable name="var2_DeclarationGoodsShipmentDetail" select="ns0:GDGoodsShipmentDetails"/>
				<xsl:variable name="var3_CustomsValueAmount" select="$var2_DeclarationGoodsShipmentDetail/ns1:CustomsValueAmount"/>
				<xsl:variable name="var4_DeliveryTermsDetails" select="$var2_DeclarationGoodsShipmentDetail/ns0:DeliveryTermsDetails"/>
				<xsl:variable name="var5_TransactionNatureDetails" select="$var2_DeclarationGoodsShipmentDetail/ns0:TransactionNatureDetails"/>
				<xsl:variable name="var6_InvoiceValueDetails" select="$var2_DeclarationGoodsShipmentDetail/ns0:InvoiceValueDetails"/>
				<xsl:variable name="var7_TradeCountryDetails" select="$var2_DeclarationGoodsShipmentDetail/ns0:TradeCountryDetails"/>
				<xsl:variable name="var8_OriginCountryDetails" select="$var2_DeclarationGoodsShipmentDetail/ns0:OriginCountryDetails"/>
				<xsl:variable name="var9_FactPaymentDetails" select="$var2_DeclarationGoodsShipmentDetail/ns0:FactPaymentDetails"/>
				<xsl:variable name="var10_DefferedPaymentDetails" select="$var2_DeclarationGoodsShipmentDetail/ns0:DefferedPaymentDetails"/>
				<xsl:variable name="var_CAValueAmount" select="$var2_DeclarationGoodsShipmentDetail/ns1:CAValueAmount"/>
				<xsl:variable name="var3_ExchangeRate" select="$var2_DeclarationGoodsShipmentDetail/ns1:ExchangeRate"/>
				<ESADout_CU:ESADout_CUGoodsShipment>
					<xsl:for-each select="$var8_OriginCountryDetails/ns1:ShortCountryName">
						<catESAD_cu:OriginCountryName>
							<xsl:value-of select="string(.)"/>
						</catESAD_cu:OriginCountryName>
					</xsl:for-each>
					<xsl:for-each select="$var8_OriginCountryDetails">
						<catESAD_cu:OriginCountryCode>
							<xsl:value-of select="string(ns1:CACountryCode)"/>
						</catESAD_cu:OriginCountryCode>
					</xsl:for-each>
					<xsl:for-each select="$var8_OriginCountryDetails/ns3:TerritoryCode">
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
					<xsl:for-each select="$var3_CustomsValueAmount">
						<catESAD_cu:TotalCustCost>
							<xsl:value-of select="string(number(string(.)))"/>
						</catESAD_cu:TotalCustCost>
					</xsl:for-each>
					<xsl:for-each select="$var2_DeclarationGoodsShipmentDetail/ns1:TotalCustomsValueAmount">
						<catESAD_cu:TotalCustomsValueAmount>
							<xsl:value-of select="string(number(string(.)))"/>
						</catESAD_cu:TotalCustomsValueAmount>
					</xsl:for-each>
					<xsl:for-each select="$var3_CustomsValueAmount">
						<catESAD_cu:CustCostCurrencyCode>
							<xsl:value-of select="string(@currencyCode)"/>
						</catESAD_cu:CustCostCurrencyCode>
					</xsl:for-each>
					<xsl:for-each select="$var2_DeclarationGoodsShipmentDetail/ns0:ConsignorDetails">
						<xsl:variable name="var59_cur" select="."/>
						<xsl:variable name="var11_UnifiedCountryCode" select="ns3:UnifiedCountryCode"/>
						<ESADout_CU:ESADout_CUConsignor>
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
							<xsl:variable name="var12_result">
								<xsl:for-each select="$var11_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var59_cur/ns3:BusinessEntityId)) != 'false'">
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
							<xsl:variable name="var13_result">
								<xsl:for-each select="$var11_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var59_cur/ns3:TaxpayerId)) != 'false'">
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
							<xsl:variable name="var14_result">
								<xsl:for-each select="$var11_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var59_cur/ns3:TaxRegistrationReasonCode)) != 'false'">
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
							<xsl:if test="string(((boolean(string($var12_result)) or boolean(string($var13_result))) or boolean(string($var14_result)))) != 'false'">
								<cat_ru:RFOrganizationFeatures>
									<xsl:for-each select="$var11_UnifiedCountryCode">
										<xsl:variable name="var15_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var15_resultof_equal) != 'false') and boolean($var59_cur/ns3:BusinessEntityId))) != 'false'">
											<xsl:variable name="var16_result">
												<xsl:if test="string((string($var15_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var59_cur/ns3:BusinessEntityId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:OGRN>
												<xsl:value-of select="substring($var16_result, '1', '15')"/>
											</cat_ru:OGRN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var11_UnifiedCountryCode">
										<xsl:variable name="var17_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var17_resultof_equal) != 'false') and boolean($var59_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var18_result">
												<xsl:if test="string((string($var17_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var59_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:INN>
												<xsl:value-of select="substring($var18_result, '1', '12')"/>
											</cat_ru:INN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var11_UnifiedCountryCode">
										<xsl:variable name="var19_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var19_resultof_equal) != 'false') and boolean($var59_cur/ns3:TaxRegistrationReasonCode))) != 'false'">
											<xsl:variable name="var20_result">
												<xsl:if test="string((string($var19_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var59_cur/ns3:TaxRegistrationReasonCode">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KPP>
												<xsl:value-of select="substring($var20_result, '1', '9')"/>
											</cat_ru:KPP>
										</xsl:if>
									</xsl:for-each>
								</cat_ru:RFOrganizationFeatures>
							</xsl:if>
							<xsl:for-each select="$var11_UnifiedCountryCode">
								<xsl:variable name="var21_resultof_equal" select="(string(.) = 'KZ')"/>
								<xsl:if test="string(((string($var21_resultof_equal) != 'false') and boolean($var59_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var22_result">
										<xsl:if test="string((string($var21_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var59_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RKOrganizationFeatures>
										<cat_ru:BIN>
											<xsl:value-of select="substring($var22_result, '1', '12')"/>
										</cat_ru:BIN>
									</cat_ru:RKOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var11_UnifiedCountryCode">
								<xsl:variable name="var23_resultof_equal" select="(string(.) = 'BY')"/>
								<xsl:if test="string(((string($var23_resultof_equal) != 'false') and boolean($var59_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var24_result">
										<xsl:if test="string((string($var23_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var59_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RBOrganizationFeatures>
										<cat_ru:UNP>
											<xsl:value-of select="substring($var24_result, '1', '9')"/>
										</cat_ru:UNP>
									</cat_ru:RBOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var11_UnifiedCountryCode">
								<xsl:variable name="var25_resultof_equal" select="(string(.) = 'AM')"/>
								<xsl:if test="string(((string($var25_resultof_equal) != 'false') and boolean($var59_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var26_result">
										<xsl:if test="string((string($var25_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var59_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RAOrganizationFeatures>
										<cat_ru:UNN>
											<xsl:value-of select="substring($var26_result, '1', '8')"/>
										</cat_ru:UNN>
									</cat_ru:RAOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:variable name="var27_result">
								<xsl:for-each select="$var11_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'KG')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var59_cur/ns3:BusinessEntityId)) != 'false'">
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
							<xsl:variable name="var28_result">
								<xsl:for-each select="$var11_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'KG')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var59_cur/ns3:TaxpayerId)) != 'false'">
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
							<xsl:if test="string((boolean(string($var27_result)) or boolean(string($var28_result)))) != 'false'">
								<cat_ru:KGOrganizationFeatures>
									<xsl:for-each select="$var11_UnifiedCountryCode">
										<xsl:variable name="var29_resultof_equal" select="(string(.) = 'KG')"/>
										<xsl:if test="string(((string($var29_resultof_equal) != 'false') and boolean($var59_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var30_result">
												<xsl:if test="string((string($var29_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var59_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KGINN>
												<xsl:value-of select="substring($var30_result, '1', '14')"/>
											</cat_ru:KGINN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var11_UnifiedCountryCode">
										<xsl:variable name="var31_resultof_equal" select="(string(.) = 'KG')"/>
										<xsl:if test="string(((string($var31_resultof_equal) != 'false') and boolean($var59_cur/ns3:BusinessEntityId))) != 'false'">
											<xsl:variable name="var32_result">
												<xsl:if test="string((string($var31_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var59_cur/ns3:BusinessEntityId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KGOKPO>
												<xsl:value-of select="substring($var32_result, '1', '8')"/>
											</cat_ru:KGOKPO>
										</xsl:if>
									</xsl:for-each>
								</cat_ru:KGOrganizationFeatures>
							</xsl:if>
							<xsl:for-each select="$var11_UnifiedCountryCode">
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
								<xsl:variable name="var33_countryCode" select="@countryCode"/>
								<RUScat_ru:UITN>
									<RUScat_ru:UITNCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:UITNCode>
									<xsl:if test="string(boolean($var33_countryCode)) != 'false'">
										<RUScat_ru:CountryCode>
											<xsl:value-of select="string($var33_countryCode)"/>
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
							<xsl:for-each select="ns1:EqualIndicator">
								<xsl:variable name="var58_resultof_cast" select="string(.)"/>
								<RUDECLcat:EqualIndicator>
									<xsl:value-of select="string(((normalize-space($var58_resultof_cast) = 'true') or (normalize-space($var58_resultof_cast) = '1')))"/>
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
						</ESADout_CU:ESADout_CUConsignor>
					</xsl:for-each>
					<xsl:for-each select="$var2_DeclarationGoodsShipmentDetail/ns0:ConsigneeDetails">
						<xsl:variable name="var108_cur" select="."/>
						<xsl:variable name="var60_UnifiedCountryCode" select="ns3:UnifiedCountryCode"/>
						<ESADout_CU:ESADout_CUConsignee>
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
							<xsl:variable name="var61_result">
								<xsl:for-each select="$var60_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var108_cur/ns3:BusinessEntityId)) != 'false'">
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
							<xsl:variable name="var62_result">
								<xsl:for-each select="$var60_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var108_cur/ns3:TaxpayerId)) != 'false'">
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
							<xsl:variable name="var63_result">
								<xsl:for-each select="$var60_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var108_cur/ns3:TaxRegistrationReasonCode)) != 'false'">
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
							<xsl:if test="string(((boolean(string($var61_result)) or boolean(string($var62_result))) or boolean(string($var63_result)))) != 'false'">
								<cat_ru:RFOrganizationFeatures>
									<xsl:for-each select="$var60_UnifiedCountryCode">
										<xsl:variable name="var64_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var64_resultof_equal) != 'false') and boolean($var108_cur/ns3:BusinessEntityId))) != 'false'">
											<xsl:variable name="var65_result">
												<xsl:if test="string((string($var64_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var108_cur/ns3:BusinessEntityId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:OGRN>
												<xsl:value-of select="substring($var65_result, '1', '15')"/>
											</cat_ru:OGRN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var60_UnifiedCountryCode">
										<xsl:variable name="var66_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var66_resultof_equal) != 'false') and boolean($var108_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var67_result">
												<xsl:if test="string((string($var66_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var108_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:INN>
												<xsl:value-of select="substring($var67_result, '1', '12')"/>
											</cat_ru:INN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var60_UnifiedCountryCode">
										<xsl:variable name="var68_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var68_resultof_equal) != 'false') and boolean($var108_cur/ns3:TaxRegistrationReasonCode))) != 'false'">
											<xsl:variable name="var69_result">
												<xsl:if test="string((string($var68_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var108_cur/ns3:TaxRegistrationReasonCode">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KPP>
												<xsl:value-of select="substring($var69_result, '1', '9')"/>
											</cat_ru:KPP>
										</xsl:if>
									</xsl:for-each>
								</cat_ru:RFOrganizationFeatures>
							</xsl:if>
							<xsl:for-each select="$var60_UnifiedCountryCode">
								<xsl:variable name="var70_resultof_equal" select="(string(.) = 'KZ')"/>
								<xsl:if test="string(((string($var70_resultof_equal) != 'false') and boolean($var108_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var71_result">
										<xsl:if test="string((string($var70_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var108_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RKOrganizationFeatures>
										<cat_ru:BIN>
											<xsl:value-of select="substring($var71_result, '1', '12')"/>
										</cat_ru:BIN>
									</cat_ru:RKOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var60_UnifiedCountryCode">
								<xsl:variable name="var72_resultof_equal" select="(string(.) = 'BY')"/>
								<xsl:if test="string(((string($var72_resultof_equal) != 'false') and boolean($var108_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var73_result">
										<xsl:if test="string((string($var72_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var108_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RBOrganizationFeatures>
										<cat_ru:UNP>
											<xsl:value-of select="substring($var73_result, '1', '9')"/>
										</cat_ru:UNP>
									</cat_ru:RBOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var60_UnifiedCountryCode">
								<xsl:variable name="var74_resultof_equal" select="(string(.) = 'AM')"/>
								<xsl:if test="string(((string($var74_resultof_equal) != 'false') and boolean($var108_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var75_result">
										<xsl:if test="string((string($var74_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var108_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RAOrganizationFeatures>
										<cat_ru:UNN>
											<xsl:value-of select="substring($var75_result, '1', '8')"/>
										</cat_ru:UNN>
									</cat_ru:RAOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:variable name="var76_result">
								<xsl:for-each select="$var60_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'KG')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var108_cur/ns3:BusinessEntityId)) != 'false'">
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
							<xsl:variable name="var77_result">
								<xsl:for-each select="$var60_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'KG')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var108_cur/ns3:TaxpayerId)) != 'false'">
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
							<xsl:if test="string((boolean(string($var76_result)) or boolean(string($var77_result)))) != 'false'">
								<cat_ru:KGOrganizationFeatures>
									<xsl:for-each select="$var60_UnifiedCountryCode">
										<xsl:variable name="var78_resultof_equal" select="(string(.) = 'KG')"/>
										<xsl:if test="string(((string($var78_resultof_equal) != 'false') and boolean($var108_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var79_result">
												<xsl:if test="string((string($var78_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var108_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KGINN>
												<xsl:value-of select="substring($var79_result, '1', '14')"/>
											</cat_ru:KGINN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var60_UnifiedCountryCode">
										<xsl:variable name="var80_resultof_equal" select="(string(.) = 'KG')"/>
										<xsl:if test="string(((string($var80_resultof_equal) != 'false') and boolean($var108_cur/ns3:BusinessEntityId))) != 'false'">
											<xsl:variable name="var81_result">
												<xsl:if test="string((string($var80_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var108_cur/ns3:BusinessEntityId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KGOKPO>
												<xsl:value-of select="substring($var81_result, '1', '8')"/>
											</cat_ru:KGOKPO>
										</xsl:if>
									</xsl:for-each>
								</cat_ru:KGOrganizationFeatures>
							</xsl:if>
							<xsl:for-each select="$var60_UnifiedCountryCode">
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
								<xsl:variable name="var82_countryCode" select="@countryCode"/>
								<RUScat_ru:UITN>
									<RUScat_ru:UITNCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:UITNCode>
									<xsl:if test="string(boolean($var82_countryCode)) != 'false'">
										<RUScat_ru:CountryCode>
											<xsl:value-of select="string($var82_countryCode)"/>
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
								<xsl:variable name="var106_cur" select="."/>
								<xsl:variable name="var83_UnifiedCountryCode" select="ns3:UnifiedCountryCode"/>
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
									<xsl:variable name="var84_result">
										<xsl:for-each select="$var83_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'RU')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var106_cur/ns3:BusinessEntityId)) != 'false'">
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
									<xsl:variable name="var85_result">
										<xsl:for-each select="$var83_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'RU')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var106_cur/ns3:TaxpayerId)) != 'false'">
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
									<xsl:variable name="var86_result">
										<xsl:for-each select="$var83_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'RU')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var106_cur/ns3:TaxRegistrationReasonCode)) != 'false'">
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
									<xsl:if test="string(((boolean(string($var84_result)) or boolean(string($var85_result))) or boolean(string($var86_result)))) != 'false'">
										<cat_ru:RFOrganizationFeatures>
											<xsl:for-each select="$var83_UnifiedCountryCode">
												<xsl:variable name="var87_resultof_equal" select="(string(.) = 'RU')"/>
												<xsl:if test="string(((string($var87_resultof_equal) != 'false') and boolean($var106_cur/ns3:BusinessEntityId))) != 'false'">
													<xsl:variable name="var88_result">
														<xsl:if test="string((string($var87_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var106_cur/ns3:BusinessEntityId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:OGRN>
														<xsl:value-of select="substring($var88_result, '1', '15')"/>
													</cat_ru:OGRN>
												</xsl:if>
											</xsl:for-each>
											<xsl:for-each select="$var83_UnifiedCountryCode">
												<xsl:variable name="var89_resultof_equal" select="(string(.) = 'RU')"/>
												<xsl:if test="string(((string($var89_resultof_equal) != 'false') and boolean($var106_cur/ns3:TaxpayerId))) != 'false'">
													<xsl:variable name="var90_result">
														<xsl:if test="string((string($var89_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var106_cur/ns3:TaxpayerId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:INN>
														<xsl:value-of select="substring($var90_result, '1', '12')"/>
													</cat_ru:INN>
												</xsl:if>
											</xsl:for-each>
											<xsl:for-each select="$var83_UnifiedCountryCode">
												<xsl:variable name="var91_resultof_equal" select="(string(.) = 'RU')"/>
												<xsl:if test="string(((string($var91_resultof_equal) != 'false') and boolean($var106_cur/ns3:TaxRegistrationReasonCode))) != 'false'">
													<xsl:variable name="var92_result">
														<xsl:if test="string((string($var91_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var106_cur/ns3:TaxRegistrationReasonCode">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:KPP>
														<xsl:value-of select="substring($var92_result, '1', '9')"/>
													</cat_ru:KPP>
												</xsl:if>
											</xsl:for-each>
										</cat_ru:RFOrganizationFeatures>
									</xsl:if>
									<xsl:for-each select="$var83_UnifiedCountryCode">
										<xsl:variable name="var93_resultof_equal" select="(string(.) = 'KZ')"/>
										<xsl:if test="string(((string($var93_resultof_equal) != 'false') and boolean($var106_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var94_result">
												<xsl:if test="string((string($var93_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var106_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:RKOrganizationFeatures>
												<cat_ru:BIN>
													<xsl:value-of select="substring($var94_result, '1', '12')"/>
												</cat_ru:BIN>
											</cat_ru:RKOrganizationFeatures>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var83_UnifiedCountryCode">
										<xsl:variable name="var95_resultof_equal" select="(string(.) = 'BY')"/>
										<xsl:if test="string(((string($var95_resultof_equal) != 'false') and boolean($var106_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var96_result">
												<xsl:if test="string((string($var95_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var106_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:RBOrganizationFeatures>
												<cat_ru:UNP>
													<xsl:value-of select="substring($var96_result, '1', '9')"/>
												</cat_ru:UNP>
											</cat_ru:RBOrganizationFeatures>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var83_UnifiedCountryCode">
										<xsl:variable name="var97_resultof_equal" select="(string(.) = 'AM')"/>
										<xsl:if test="string(((string($var97_resultof_equal) != 'false') and boolean($var106_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var98_result">
												<xsl:if test="string((string($var97_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var106_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:RAOrganizationFeatures>
												<cat_ru:UNN>
													<xsl:value-of select="substring($var98_result, '1', '8')"/>
												</cat_ru:UNN>
											</cat_ru:RAOrganizationFeatures>
										</xsl:if>
									</xsl:for-each>
									<xsl:variable name="var99_result">
										<xsl:for-each select="$var83_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'KG')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var106_cur/ns3:BusinessEntityId)) != 'false'">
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
									<xsl:variable name="var100_result">
										<xsl:for-each select="$var83_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'KG')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var106_cur/ns3:TaxpayerId)) != 'false'">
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
									<xsl:if test="string((boolean(string($var99_result)) or boolean(string($var100_result)))) != 'false'">
										<cat_ru:KGOrganizationFeatures>
											<xsl:for-each select="$var83_UnifiedCountryCode">
												<xsl:variable name="var101_resultof_equal" select="(string(.) = 'KG')"/>
												<xsl:if test="string(((string($var101_resultof_equal) != 'false') and boolean($var106_cur/ns3:TaxpayerId))) != 'false'">
													<xsl:variable name="var102_result">
														<xsl:if test="string((string($var101_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var106_cur/ns3:TaxpayerId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:KGINN>
														<xsl:value-of select="substring($var102_result, '1', '14')"/>
													</cat_ru:KGINN>
												</xsl:if>
											</xsl:for-each>
											<xsl:for-each select="$var83_UnifiedCountryCode">
												<xsl:variable name="var103_resultof_equal" select="(string(.) = 'KG')"/>
												<xsl:if test="string(((string($var103_resultof_equal) != 'false') and boolean($var106_cur/ns3:BusinessEntityId))) != 'false'">
													<xsl:variable name="var104_result">
														<xsl:if test="string((string($var103_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var106_cur/ns3:BusinessEntityId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:KGOKPO>
														<xsl:value-of select="substring($var104_result, '1', '8')"/>
													</cat_ru:KGOKPO>
												</xsl:if>
											</xsl:for-each>
										</cat_ru:KGOrganizationFeatures>
									</xsl:if>
									<xsl:for-each select="$var83_UnifiedCountryCode">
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
										<xsl:variable name="var105_countryCode" select="@countryCode"/>
										<RUScat_ru:UITN>
											<RUScat_ru:UITNCode>
												<xsl:value-of select="string(.)"/>
											</RUScat_ru:UITNCode>
											<xsl:if test="string(boolean($var105_countryCode)) != 'false'">
												<RUScat_ru:CountryCode>
													<xsl:value-of select="string($var105_countryCode)"/>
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
								<xsl:variable name="var107_resultof_cast" select="string(.)"/>
								<RUDECLcat:EqualIndicator>
									<xsl:value-of select="string(((normalize-space($var107_resultof_cast) = 'true') or (normalize-space($var107_resultof_cast) = '1')))"/>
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
						</ESADout_CU:ESADout_CUConsignee>
					</xsl:for-each>
					<xsl:for-each select="$var2_DeclarationGoodsShipmentDetail/ns0:FinancialSettlementSubjectDetails">
						<xsl:variable name="var157_cur" select="."/>
						<xsl:variable name="var109_UnifiedCountryCode" select="ns3:UnifiedCountryCode"/>
						<ESADout_CU:ESADout_CUFinancialAdjustingResponsiblePerson>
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
							<xsl:variable name="var110_result">
								<xsl:for-each select="$var109_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var157_cur/ns3:BusinessEntityId)) != 'false'">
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
							<xsl:variable name="var111_result">
								<xsl:for-each select="$var109_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var157_cur/ns3:TaxpayerId)) != 'false'">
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
							<xsl:variable name="var112_result">
								<xsl:for-each select="$var109_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var157_cur/ns3:TaxRegistrationReasonCode)) != 'false'">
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
							<xsl:if test="string(((boolean(string($var110_result)) or boolean(string($var111_result))) or boolean(string($var112_result)))) != 'false'">
								<cat_ru:RFOrganizationFeatures>
									<xsl:for-each select="$var109_UnifiedCountryCode">
										<xsl:variable name="var113_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var113_resultof_equal) != 'false') and boolean($var157_cur/ns3:BusinessEntityId))) != 'false'">
											<xsl:variable name="var114_result">
												<xsl:if test="string((string($var113_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var157_cur/ns3:BusinessEntityId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:OGRN>
												<xsl:value-of select="substring($var114_result, '1', '15')"/>
											</cat_ru:OGRN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var109_UnifiedCountryCode">
										<xsl:variable name="var115_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var115_resultof_equal) != 'false') and boolean($var157_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var116_result">
												<xsl:if test="string((string($var115_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var157_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:INN>
												<xsl:value-of select="substring($var116_result, '1', '12')"/>
											</cat_ru:INN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var109_UnifiedCountryCode">
										<xsl:variable name="var117_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var117_resultof_equal) != 'false') and boolean($var157_cur/ns3:TaxRegistrationReasonCode))) != 'false'">
											<xsl:variable name="var118_result">
												<xsl:if test="string((string($var117_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var157_cur/ns3:TaxRegistrationReasonCode">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KPP>
												<xsl:value-of select="substring($var118_result, '1', '9')"/>
											</cat_ru:KPP>
										</xsl:if>
									</xsl:for-each>
								</cat_ru:RFOrganizationFeatures>
							</xsl:if>
							<xsl:for-each select="$var109_UnifiedCountryCode">
								<xsl:variable name="var119_resultof_equal" select="(string(.) = 'KZ')"/>
								<xsl:if test="string(((string($var119_resultof_equal) != 'false') and boolean($var157_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var120_result">
										<xsl:if test="string((string($var119_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var157_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RKOrganizationFeatures>
										<cat_ru:BIN>
											<xsl:value-of select="substring($var120_result, '1', '12')"/>
										</cat_ru:BIN>
									</cat_ru:RKOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var109_UnifiedCountryCode">
								<xsl:variable name="var121_resultof_equal" select="(string(.) = 'BY')"/>
								<xsl:if test="string(((string($var121_resultof_equal) != 'false') and boolean($var157_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var122_result">
										<xsl:if test="string((string($var121_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var157_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RBOrganizationFeatures>
										<cat_ru:UNP>
											<xsl:value-of select="substring($var122_result, '1', '9')"/>
										</cat_ru:UNP>
									</cat_ru:RBOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var109_UnifiedCountryCode">
								<xsl:variable name="var123_resultof_equal" select="(string(.) = 'AM')"/>
								<xsl:if test="string(((string($var123_resultof_equal) != 'false') and boolean($var157_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var124_result">
										<xsl:if test="string((string($var123_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var157_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RAOrganizationFeatures>
										<cat_ru:UNN>
											<xsl:value-of select="substring($var124_result, '1', '8')"/>
										</cat_ru:UNN>
									</cat_ru:RAOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:variable name="var125_result">
								<xsl:for-each select="$var109_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'KG')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var157_cur/ns3:BusinessEntityId)) != 'false'">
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
							<xsl:variable name="var126_result">
								<xsl:for-each select="$var109_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'KG')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var157_cur/ns3:TaxpayerId)) != 'false'">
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
							<xsl:if test="string((boolean(string($var125_result)) or boolean(string($var126_result)))) != 'false'">
								<cat_ru:KGOrganizationFeatures>
									<xsl:for-each select="$var109_UnifiedCountryCode">
										<xsl:variable name="var127_resultof_equal" select="(string(.) = 'KG')"/>
										<xsl:if test="string(((string($var127_resultof_equal) != 'false') and boolean($var157_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var128_result">
												<xsl:if test="string((string($var127_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var157_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KGINN>
												<xsl:value-of select="substring($var128_result, '1', '14')"/>
											</cat_ru:KGINN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var109_UnifiedCountryCode">
										<xsl:variable name="var129_resultof_equal" select="(string(.) = 'KG')"/>
										<xsl:if test="string(((string($var129_resultof_equal) != 'false') and boolean($var157_cur/ns3:BusinessEntityId))) != 'false'">
											<xsl:variable name="var130_result">
												<xsl:if test="string((string($var129_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var157_cur/ns3:BusinessEntityId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KGOKPO>
												<xsl:value-of select="substring($var130_result, '1', '8')"/>
											</cat_ru:KGOKPO>
										</xsl:if>
									</xsl:for-each>
								</cat_ru:KGOrganizationFeatures>
							</xsl:if>
							<xsl:for-each select="$var109_UnifiedCountryCode">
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
								<xsl:variable name="var131_countryCode" select="@countryCode"/>
								<RUScat_ru:UITN>
									<RUScat_ru:UITNCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:UITNCode>
									<xsl:if test="string(boolean($var131_countryCode)) != 'false'">
										<RUScat_ru:CountryCode>
											<xsl:value-of select="string($var131_countryCode)"/>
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
								<xsl:variable name="var155_cur" select="."/>
								<xsl:variable name="var132_UnifiedCountryCode" select="ns3:UnifiedCountryCode"/>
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
									<xsl:variable name="var133_result">
										<xsl:for-each select="$var132_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'RU')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var155_cur/ns3:BusinessEntityId)) != 'false'">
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
									<xsl:variable name="var134_result">
										<xsl:for-each select="$var132_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'RU')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var155_cur/ns3:TaxpayerId)) != 'false'">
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
									<xsl:variable name="var135_result">
										<xsl:for-each select="$var132_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'RU')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var155_cur/ns3:TaxRegistrationReasonCode)) != 'false'">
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
									<xsl:if test="string(((boolean(string($var133_result)) or boolean(string($var134_result))) or boolean(string($var135_result)))) != 'false'">
										<cat_ru:RFOrganizationFeatures>
											<xsl:for-each select="$var132_UnifiedCountryCode">
												<xsl:variable name="var136_resultof_equal" select="(string(.) = 'RU')"/>
												<xsl:if test="string(((string($var136_resultof_equal) != 'false') and boolean($var155_cur/ns3:BusinessEntityId))) != 'false'">
													<xsl:variable name="var137_result">
														<xsl:if test="string((string($var136_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var155_cur/ns3:BusinessEntityId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:OGRN>
														<xsl:value-of select="substring($var137_result, '1', '15')"/>
													</cat_ru:OGRN>
												</xsl:if>
											</xsl:for-each>
											<xsl:for-each select="$var132_UnifiedCountryCode">
												<xsl:variable name="var138_resultof_equal" select="(string(.) = 'RU')"/>
												<xsl:if test="string(((string($var138_resultof_equal) != 'false') and boolean($var155_cur/ns3:TaxpayerId))) != 'false'">
													<xsl:variable name="var139_result">
														<xsl:if test="string((string($var138_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var155_cur/ns3:TaxpayerId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:INN>
														<xsl:value-of select="substring($var139_result, '1', '12')"/>
													</cat_ru:INN>
												</xsl:if>
											</xsl:for-each>
											<xsl:for-each select="$var132_UnifiedCountryCode">
												<xsl:variable name="var140_resultof_equal" select="(string(.) = 'RU')"/>
												<xsl:if test="string(((string($var140_resultof_equal) != 'false') and boolean($var155_cur/ns3:TaxRegistrationReasonCode))) != 'false'">
													<xsl:variable name="var141_result">
														<xsl:if test="string((string($var140_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var155_cur/ns3:TaxRegistrationReasonCode">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:KPP>
														<xsl:value-of select="substring($var141_result, '1', '9')"/>
													</cat_ru:KPP>
												</xsl:if>
											</xsl:for-each>
										</cat_ru:RFOrganizationFeatures>
									</xsl:if>
									<xsl:for-each select="$var132_UnifiedCountryCode">
										<xsl:variable name="var142_resultof_equal" select="(string(.) = 'KZ')"/>
										<xsl:if test="string(((string($var142_resultof_equal) != 'false') and boolean($var155_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var143_result">
												<xsl:if test="string((string($var142_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var155_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:RKOrganizationFeatures>
												<cat_ru:BIN>
													<xsl:value-of select="substring($var143_result, '1', '12')"/>
												</cat_ru:BIN>
											</cat_ru:RKOrganizationFeatures>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var132_UnifiedCountryCode">
										<xsl:variable name="var144_resultof_equal" select="(string(.) = 'BY')"/>
										<xsl:if test="string(((string($var144_resultof_equal) != 'false') and boolean($var155_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var145_result">
												<xsl:if test="string((string($var144_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var155_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:RBOrganizationFeatures>
												<cat_ru:UNP>
													<xsl:value-of select="substring($var145_result, '1', '9')"/>
												</cat_ru:UNP>
											</cat_ru:RBOrganizationFeatures>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var132_UnifiedCountryCode">
										<xsl:variable name="var146_resultof_equal" select="(string(.) = 'AM')"/>
										<xsl:if test="string(((string($var146_resultof_equal) != 'false') and boolean($var155_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var147_result">
												<xsl:if test="string((string($var146_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var155_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:RAOrganizationFeatures>
												<cat_ru:UNN>
													<xsl:value-of select="substring($var147_result, '1', '8')"/>
												</cat_ru:UNN>
											</cat_ru:RAOrganizationFeatures>
										</xsl:if>
									</xsl:for-each>
									<xsl:variable name="var148_result">
										<xsl:for-each select="$var132_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'KG')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var155_cur/ns3:BusinessEntityId)) != 'false'">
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
									<xsl:variable name="var149_result">
										<xsl:for-each select="$var132_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'KG')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var155_cur/ns3:TaxpayerId)) != 'false'">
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
									<xsl:if test="string((boolean(string($var148_result)) or boolean(string($var149_result)))) != 'false'">
										<cat_ru:KGOrganizationFeatures>
											<xsl:for-each select="$var132_UnifiedCountryCode">
												<xsl:variable name="var150_resultof_equal" select="(string(.) = 'KG')"/>
												<xsl:if test="string(((string($var150_resultof_equal) != 'false') and boolean($var155_cur/ns3:TaxpayerId))) != 'false'">
													<xsl:variable name="var151_result">
														<xsl:if test="string((string($var150_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var155_cur/ns3:TaxpayerId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:KGINN>
														<xsl:value-of select="substring($var151_result, '1', '14')"/>
													</cat_ru:KGINN>
												</xsl:if>
											</xsl:for-each>
											<xsl:for-each select="$var132_UnifiedCountryCode">
												<xsl:variable name="var152_resultof_equal" select="(string(.) = 'KG')"/>
												<xsl:if test="string(((string($var152_resultof_equal) != 'false') and boolean($var155_cur/ns3:BusinessEntityId))) != 'false'">
													<xsl:variable name="var153_result">
														<xsl:if test="string((string($var152_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var155_cur/ns3:BusinessEntityId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:KGOKPO>
														<xsl:value-of select="substring($var153_result, '1', '8')"/>
													</cat_ru:KGOKPO>
												</xsl:if>
											</xsl:for-each>
										</cat_ru:KGOrganizationFeatures>
									</xsl:if>
									<xsl:for-each select="$var132_UnifiedCountryCode">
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
										<xsl:variable name="var154_countryCode" select="@countryCode"/>
										<RUScat_ru:UITN>
											<RUScat_ru:UITNCode>
												<xsl:value-of select="string(.)"/>
											</RUScat_ru:UITNCode>
											<xsl:if test="string(boolean($var154_countryCode)) != 'false'">
												<RUScat_ru:CountryCode>
													<xsl:value-of select="string($var154_countryCode)"/>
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
								<xsl:variable name="var156_resultof_cast" select="string(.)"/>
								<ESADout_CU:DeclarantEqualFlag>
									<xsl:value-of select="string(((normalize-space($var156_resultof_cast) = 'true') or (normalize-space($var156_resultof_cast) = '1')))"/>
								</ESADout_CU:DeclarantEqualFlag>
							</xsl:for-each>
						</ESADout_CU:ESADout_CUFinancialAdjustingResponsiblePerson>
					</xsl:for-each>
					<xsl:for-each select="ns0:DeclarantDetails">
						<xsl:variable name="var205_cur" select="."/>
						<xsl:variable name="var158_UnifiedCountryCode" select="ns3:UnifiedCountryCode"/>
						<ESADout_CU:ESADout_CUDeclarant>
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
							<xsl:variable name="var159_result">
								<xsl:for-each select="$var158_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var205_cur/ns3:BusinessEntityId)) != 'false'">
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
							<xsl:variable name="var160_result">
								<xsl:for-each select="$var158_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var205_cur/ns3:TaxpayerId)) != 'false'">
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
							<xsl:variable name="var161_result">
								<xsl:for-each select="$var158_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var205_cur/ns3:TaxRegistrationReasonCode)) != 'false'">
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
							<xsl:if test="string(((boolean(string($var159_result)) or boolean(string($var160_result))) or boolean(string($var161_result)))) != 'false'">
								<cat_ru:RFOrganizationFeatures>
									<xsl:for-each select="$var158_UnifiedCountryCode">
										<xsl:variable name="var162_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var162_resultof_equal) != 'false') and boolean($var205_cur/ns3:BusinessEntityId))) != 'false'">
											<xsl:variable name="var163_result">
												<xsl:if test="string((string($var162_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var205_cur/ns3:BusinessEntityId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:OGRN>
												<xsl:value-of select="substring($var163_result, '1', '15')"/>
											</cat_ru:OGRN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var158_UnifiedCountryCode">
										<xsl:variable name="var164_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var164_resultof_equal) != 'false') and boolean($var205_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var165_result">
												<xsl:if test="string((string($var164_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var205_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:INN>
												<xsl:value-of select="substring($var165_result, '1', '12')"/>
											</cat_ru:INN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var158_UnifiedCountryCode">
										<xsl:variable name="var166_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var166_resultof_equal) != 'false') and boolean($var205_cur/ns3:TaxRegistrationReasonCode))) != 'false'">
											<xsl:variable name="var167_result">
												<xsl:if test="string((string($var166_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var205_cur/ns3:TaxRegistrationReasonCode">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KPP>
												<xsl:value-of select="substring($var167_result, '1', '9')"/>
											</cat_ru:KPP>
										</xsl:if>
									</xsl:for-each>
								</cat_ru:RFOrganizationFeatures>
							</xsl:if>
							<xsl:for-each select="$var158_UnifiedCountryCode">
								<xsl:variable name="var168_resultof_equal" select="(string(.) = 'KZ')"/>
								<xsl:if test="string(((string($var168_resultof_equal) != 'false') and boolean($var205_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var169_result">
										<xsl:if test="string((string($var168_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var205_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RKOrganizationFeatures>
										<cat_ru:BIN>
											<xsl:value-of select="substring($var169_result, '1', '12')"/>
										</cat_ru:BIN>
									</cat_ru:RKOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var158_UnifiedCountryCode">
								<xsl:variable name="var170_resultof_equal" select="(string(.) = 'BY')"/>
								<xsl:if test="string(((string($var170_resultof_equal) != 'false') and boolean($var205_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var171_result">
										<xsl:if test="string((string($var170_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var205_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RBOrganizationFeatures>
										<cat_ru:UNP>
											<xsl:value-of select="substring($var171_result, '1', '9')"/>
										</cat_ru:UNP>
									</cat_ru:RBOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var158_UnifiedCountryCode">
								<xsl:variable name="var172_resultof_equal" select="(string(.) = 'AM')"/>
								<xsl:if test="string(((string($var172_resultof_equal) != 'false') and boolean($var205_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var173_result">
										<xsl:if test="string((string($var172_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var205_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RAOrganizationFeatures>
										<cat_ru:UNN>
											<xsl:value-of select="substring($var173_result, '1', '8')"/>
										</cat_ru:UNN>
									</cat_ru:RAOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:variable name="var174_result">
								<xsl:for-each select="$var158_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'KG')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var205_cur/ns3:BusinessEntityId)) != 'false'">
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
							<xsl:variable name="var175_result">
								<xsl:for-each select="$var158_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'KG')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var205_cur/ns3:TaxpayerId)) != 'false'">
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
							<xsl:if test="string((boolean(string($var174_result)) or boolean(string($var175_result)))) != 'false'">
								<cat_ru:KGOrganizationFeatures>
									<xsl:for-each select="$var158_UnifiedCountryCode">
										<xsl:variable name="var176_resultof_equal" select="(string(.) = 'KG')"/>
										<xsl:if test="string(((string($var176_resultof_equal) != 'false') and boolean($var205_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var177_result">
												<xsl:if test="string((string($var176_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var205_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KGINN>
												<xsl:value-of select="substring($var177_result, '1', '14')"/>
											</cat_ru:KGINN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var158_UnifiedCountryCode">
										<xsl:variable name="var178_resultof_equal" select="(string(.) = 'KG')"/>
										<xsl:if test="string(((string($var178_resultof_equal) != 'false') and boolean($var205_cur/ns3:BusinessEntityId))) != 'false'">
											<xsl:variable name="var179_result">
												<xsl:if test="string((string($var178_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var205_cur/ns3:BusinessEntityId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KGOKPO>
												<xsl:value-of select="substring($var179_result, '1', '8')"/>
											</cat_ru:KGOKPO>
										</xsl:if>
									</xsl:for-each>
								</cat_ru:KGOrganizationFeatures>
							</xsl:if>
							<xsl:for-each select="$var158_UnifiedCountryCode">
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
								<xsl:variable name="var180_countryCode" select="@countryCode"/>
								<RUScat_ru:UITN>
									<RUScat_ru:UITNCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:UITNCode>
									<xsl:if test="string(boolean($var180_countryCode)) != 'false'">
										<RUScat_ru:CountryCode>
											<xsl:value-of select="string($var180_countryCode)"/>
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
								<xsl:variable name="var204_cur" select="."/>
								<xsl:variable name="var181_UnifiedCountryCode" select="ns3:UnifiedCountryCode"/>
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
									<xsl:variable name="var182_result">
										<xsl:for-each select="$var181_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'RU')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var204_cur/ns3:BusinessEntityId)) != 'false'">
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
									<xsl:variable name="var183_result">
										<xsl:for-each select="$var181_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'RU')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var204_cur/ns3:TaxpayerId)) != 'false'">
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
									<xsl:variable name="var184_result">
										<xsl:for-each select="$var181_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'RU')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var204_cur/ns3:TaxRegistrationReasonCode)) != 'false'">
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
									<xsl:if test="string(((boolean(string($var182_result)) or boolean(string($var183_result))) or boolean(string($var184_result)))) != 'false'">
										<cat_ru:RFOrganizationFeatures>
											<xsl:for-each select="$var181_UnifiedCountryCode">
												<xsl:variable name="var185_resultof_equal" select="(string(.) = 'RU')"/>
												<xsl:if test="string(((string($var185_resultof_equal) != 'false') and boolean($var204_cur/ns3:BusinessEntityId))) != 'false'">
													<xsl:variable name="var186_result">
														<xsl:if test="string((string($var185_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var204_cur/ns3:BusinessEntityId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:OGRN>
														<xsl:value-of select="substring($var186_result, '1', '15')"/>
													</cat_ru:OGRN>
												</xsl:if>
											</xsl:for-each>
											<xsl:for-each select="$var181_UnifiedCountryCode">
												<xsl:variable name="var187_resultof_equal" select="(string(.) = 'RU')"/>
												<xsl:if test="string(((string($var187_resultof_equal) != 'false') and boolean($var204_cur/ns3:TaxpayerId))) != 'false'">
													<xsl:variable name="var188_result">
														<xsl:if test="string((string($var187_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var204_cur/ns3:TaxpayerId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:INN>
														<xsl:value-of select="substring($var188_result, '1', '12')"/>
													</cat_ru:INN>
												</xsl:if>
											</xsl:for-each>
											<xsl:for-each select="$var181_UnifiedCountryCode">
												<xsl:variable name="var189_resultof_equal" select="(string(.) = 'RU')"/>
												<xsl:if test="string(((string($var189_resultof_equal) != 'false') and boolean($var204_cur/ns3:TaxRegistrationReasonCode))) != 'false'">
													<xsl:variable name="var190_result">
														<xsl:if test="string((string($var189_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var204_cur/ns3:TaxRegistrationReasonCode">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:KPP>
														<xsl:value-of select="substring($var190_result, '1', '9')"/>
													</cat_ru:KPP>
												</xsl:if>
											</xsl:for-each>
										</cat_ru:RFOrganizationFeatures>
									</xsl:if>
									<xsl:for-each select="$var181_UnifiedCountryCode">
										<xsl:variable name="var191_resultof_equal" select="(string(.) = 'KZ')"/>
										<xsl:if test="string(((string($var191_resultof_equal) != 'false') and boolean($var204_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var192_result">
												<xsl:if test="string((string($var191_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var204_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:RKOrganizationFeatures>
												<cat_ru:BIN>
													<xsl:value-of select="substring($var192_result, '1', '12')"/>
												</cat_ru:BIN>
											</cat_ru:RKOrganizationFeatures>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var181_UnifiedCountryCode">
										<xsl:variable name="var193_resultof_equal" select="(string(.) = 'BY')"/>
										<xsl:if test="string(((string($var193_resultof_equal) != 'false') and boolean($var204_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var194_result">
												<xsl:if test="string((string($var193_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var204_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:RBOrganizationFeatures>
												<cat_ru:UNP>
													<xsl:value-of select="substring($var194_result, '1', '9')"/>
												</cat_ru:UNP>
											</cat_ru:RBOrganizationFeatures>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var181_UnifiedCountryCode">
										<xsl:variable name="var195_resultof_equal" select="(string(.) = 'AM')"/>
										<xsl:if test="string(((string($var195_resultof_equal) != 'false') and boolean($var204_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var196_result">
												<xsl:if test="string((string($var195_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var204_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:RAOrganizationFeatures>
												<cat_ru:UNN>
													<xsl:value-of select="substring($var196_result, '1', '8')"/>
												</cat_ru:UNN>
											</cat_ru:RAOrganizationFeatures>
										</xsl:if>
									</xsl:for-each>
									<xsl:variable name="var197_result">
										<xsl:for-each select="$var181_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'KG')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var204_cur/ns3:BusinessEntityId)) != 'false'">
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
									<xsl:variable name="var198_result">
										<xsl:for-each select="$var181_UnifiedCountryCode">
											<xsl:choose>
												<xsl:when test="string((string(.) = 'KG')) != 'false'">
													<xsl:choose>
														<xsl:when test="string(boolean($var204_cur/ns3:TaxpayerId)) != 'false'">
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
									<xsl:if test="string((boolean(string($var197_result)) or boolean(string($var198_result)))) != 'false'">
										<cat_ru:KGOrganizationFeatures>
											<xsl:for-each select="$var181_UnifiedCountryCode">
												<xsl:variable name="var199_resultof_equal" select="(string(.) = 'KG')"/>
												<xsl:if test="string(((string($var199_resultof_equal) != 'false') and boolean($var204_cur/ns3:TaxpayerId))) != 'false'">
													<xsl:variable name="var200_result">
														<xsl:if test="string((string($var199_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var204_cur/ns3:TaxpayerId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:KGINN>
														<xsl:value-of select="substring($var200_result, '1', '14')"/>
													</cat_ru:KGINN>
												</xsl:if>
											</xsl:for-each>
											<xsl:for-each select="$var181_UnifiedCountryCode">
												<xsl:variable name="var201_resultof_equal" select="(string(.) = 'KG')"/>
												<xsl:if test="string(((string($var201_resultof_equal) != 'false') and boolean($var204_cur/ns3:BusinessEntityId))) != 'false'">
													<xsl:variable name="var202_result">
														<xsl:if test="string((string($var201_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var204_cur/ns3:BusinessEntityId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:KGOKPO>
														<xsl:value-of select="substring($var202_result, '1', '8')"/>
													</cat_ru:KGOKPO>
												</xsl:if>
											</xsl:for-each>
										</cat_ru:KGOrganizationFeatures>
									</xsl:if>
									<xsl:for-each select="$var181_UnifiedCountryCode">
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
										<xsl:variable name="var203_countryCode" select="@countryCode"/>
										<RUScat_ru:UITN>
											<RUScat_ru:UITNCode>
												<xsl:value-of select="string(.)"/>
											</RUScat_ru:UITNCode>
											<xsl:if test="string(boolean($var203_countryCode)) != 'false'">
												<RUScat_ru:CountryCode>
													<xsl:value-of select="string($var203_countryCode)"/>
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
						</ESADout_CU:ESADout_CUDeclarant>
					</xsl:for-each>
					<!--xsl:for-each select="ns0:CarrierDetails">
						<xsl:variable name="var232_cur" select="."/>
						<xsl:variable name="var206_UnifiedCountryCode" select="ns3:UnifiedCountryCode"/>
						<ESADout_CU:ESADout_CUCarrier>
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
							<xsl:variable name="var207_result">
								<xsl:for-each select="$var206_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var232_cur/ns3:BusinessEntityId)) != 'false'">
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
							<xsl:variable name="var208_result">
								<xsl:for-each select="$var206_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var232_cur/ns3:TaxpayerId)) != 'false'">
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
							<xsl:variable name="var209_result">
								<xsl:for-each select="$var206_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'RU')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var232_cur/ns3:TaxRegistrationReasonCode)) != 'false'">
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
							<xsl:if test="string(((boolean(string($var207_result)) or boolean(string($var208_result))) or boolean(string($var209_result)))) != 'false'">
								<cat_ru:RFOrganizationFeatures>
									<xsl:for-each select="$var206_UnifiedCountryCode">
										<xsl:variable name="var210_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var210_resultof_equal) != 'false') and boolean($var232_cur/ns3:BusinessEntityId))) != 'false'">
											<xsl:variable name="var211_result">
												<xsl:if test="string((string($var210_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var232_cur/ns3:BusinessEntityId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:OGRN>
												<xsl:value-of select="substring($var211_result, '1', '15')"/>
											</cat_ru:OGRN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var206_UnifiedCountryCode">
										<xsl:variable name="var212_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var212_resultof_equal) != 'false') and boolean($var232_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var213_result">
												<xsl:if test="string((string($var212_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var232_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:INN>
												<xsl:value-of select="substring($var213_result, '1', '12')"/>
											</cat_ru:INN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var206_UnifiedCountryCode">
										<xsl:variable name="var214_resultof_equal" select="(string(.) = 'RU')"/>
										<xsl:if test="string(((string($var214_resultof_equal) != 'false') and boolean($var232_cur/ns3:TaxRegistrationReasonCode))) != 'false'">
											<xsl:variable name="var215_result">
												<xsl:if test="string((string($var214_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var232_cur/ns3:TaxRegistrationReasonCode">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KPP>
												<xsl:value-of select="substring($var215_result, '1', '9')"/>
											</cat_ru:KPP>
										</xsl:if>
									</xsl:for-each>
								</cat_ru:RFOrganizationFeatures>
							</xsl:if>
							<xsl:for-each select="$var206_UnifiedCountryCode">
								<xsl:variable name="var216_resultof_equal" select="(string(.) = 'KZ')"/>
								<xsl:if test="string(((string($var216_resultof_equal) != 'false') and boolean($var232_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var217_result">
										<xsl:if test="string((string($var216_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var232_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RKOrganizationFeatures>
										<cat_ru:BIN>
											<xsl:value-of select="substring($var217_result, '1', '12')"/>
										</cat_ru:BIN>
									</cat_ru:RKOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var206_UnifiedCountryCode">
								<xsl:variable name="var218_resultof_equal" select="(string(.) = 'BY')"/>
								<xsl:if test="string(((string($var218_resultof_equal) != 'false') and boolean($var232_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var219_result">
										<xsl:if test="string((string($var218_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var232_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RBOrganizationFeatures>
										<cat_ru:UNP>
											<xsl:value-of select="substring($var219_result, '1', '9')"/>
										</cat_ru:UNP>
									</cat_ru:RBOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:for-each select="$var206_UnifiedCountryCode">
								<xsl:variable name="var220_resultof_equal" select="(string(.) = 'AM')"/>
								<xsl:if test="string(((string($var220_resultof_equal) != 'false') and boolean($var232_cur/ns3:TaxpayerId))) != 'false'">
									<xsl:variable name="var221_result">
										<xsl:if test="string((string($var220_resultof_equal) != 'false')) != 'false'">
											<xsl:for-each select="$var232_cur/ns3:TaxpayerId">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:if>
									</xsl:variable>
									<cat_ru:RAOrganizationFeatures>
										<cat_ru:UNN>
											<xsl:value-of select="substring($var221_result, '1', '8')"/>
										</cat_ru:UNN>
									</cat_ru:RAOrganizationFeatures>
								</xsl:if>
							</xsl:for-each>
							<xsl:variable name="var222_result">
								<xsl:for-each select="$var206_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'KG')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var232_cur/ns3:BusinessEntityId)) != 'false'">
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
							<xsl:variable name="var223_result">
								<xsl:for-each select="$var206_UnifiedCountryCode">
									<xsl:choose>
										<xsl:when test="string((string(.) = 'KG')) != 'false'">
											<xsl:choose>
												<xsl:when test="string(boolean($var232_cur/ns3:TaxpayerId)) != 'false'">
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
							<xsl:if test="string((boolean(string($var222_result)) or boolean(string($var223_result)))) != 'false'">
								<cat_ru:KGOrganizationFeatures>
									<xsl:for-each select="$var206_UnifiedCountryCode">
										<xsl:variable name="var224_resultof_equal" select="(string(.) = 'KG')"/>
										<xsl:if test="string(((string($var224_resultof_equal) != 'false') and boolean($var232_cur/ns3:TaxpayerId))) != 'false'">
											<xsl:variable name="var225_result">
												<xsl:if test="string((string($var224_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var232_cur/ns3:TaxpayerId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KGINN>
												<xsl:value-of select="substring($var225_result, '1', '14')"/>
											</cat_ru:KGINN>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="$var206_UnifiedCountryCode">
										<xsl:variable name="var226_resultof_equal" select="(string(.) = 'KG')"/>
										<xsl:if test="string(((string($var226_resultof_equal) != 'false') and boolean($var232_cur/ns3:BusinessEntityId))) != 'false'">
											<xsl:variable name="var227_result">
												<xsl:if test="string((string($var226_resultof_equal) != 'false')) != 'false'">
													<xsl:for-each select="$var232_cur/ns3:BusinessEntityId">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</xsl:variable>
											<cat_ru:KGOKPO>
												<xsl:value-of select="substring($var227_result, '1', '8')"/>
											</cat_ru:KGOKPO>
										</xsl:if>
									</xsl:for-each>
								</cat_ru:KGOrganizationFeatures>
							</xsl:if>
							<xsl:for-each select="$var206_UnifiedCountryCode">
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
								<xsl:variable name="var228_countryCode" select="@countryCode"/>
								<RUScat_ru:UITN>
									<RUScat_ru:UITNCode>
										<xsl:value-of select="string(.)"/>
									</RUScat_ru:UITNCode>
									<xsl:if test="string(boolean($var228_countryCode)) != 'false'">
										<RUScat_ru:CountryCode>
											<xsl:value-of select="string($var228_countryCode)"/>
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
							<xsl:for-each select="ns0:CarrierRepresentativeDetails">
								<xsl:variable name="var229_FullNameDetails" select="ns2:FullNameDetails"/>
								<xsl:variable name="var230_LastName" select="$var229_FullNameDetails/ns3:LastName"/>
								<xsl:variable name="var231_FirstName" select="$var229_FullNameDetails/ns3:FirstName"/>
								<ESADout_CU:ESADout_CUDriverInformation>
									<cat_ru:PersonSurname>
										<xsl:choose>
											<xsl:when test="string(boolean($var230_LastName)) != 'false'">
												<xsl:for-each select="$var230_LastName">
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
											<xsl:when test="string(boolean($var231_FirstName)) != 'false'">
												<xsl:for-each select="$var231_FirstName">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="'не указано'"/>
											</xsl:otherwise>
										</xsl:choose>
									</cat_ru:PersonName>
									<xsl:for-each select="$var229_FullNameDetails/ns3:MiddleName">
										<cat_ru:PersonMiddleName>
											<xsl:value-of select="string(.)"/>
										</cat_ru:PersonMiddleName>
									</xsl:for-each>
									<xsl:for-each select="ns3:PositionName">
										<cat_ru:PersonPost>
											<xsl:value-of select="string(.)"/>
										</cat_ru:PersonPost>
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
									<RUScat_ru:RoleCode>
										<xsl:value-of select="string(ns1:RoleCode)"/>
									</RUScat_ru:RoleCode>
								</ESADout_CU:ESADout_CUDriverInformation>
							</xsl:for-each>
						</ESADout_CU:ESADout_CUCarrier>
					</xsl:for-each-->
					<xsl:for-each select="$var2_DeclarationGoodsShipmentDetail/ns0:GoodsLocationDetails">
						<xsl:variable name="var233_SubjectAddressDetails" select="ns2:SubjectAddressDetails"/>
						<xsl:variable name="var234_result">
							<xsl:for-each select="$var233_SubjectAddressDetails">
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
						<xsl:variable name="var235_resultof_any" select="boolean(string($var234_result))"/>
						<ESADout_CU:ESADout_CUGoodsLocation>
							<ESADout_CU:InformationTypeCode>
								<xsl:value-of select="string(ns1:GoodsLocationCode)"/>
							</ESADout_CU:InformationTypeCode>
							<ESADout_CU:CustomsOffice>
								<xsl:value-of select="string(ns3:CustomsOfficeCode)"/>
							</ESADout_CU:CustomsOffice>
							<xsl:variable name="var237_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var235_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var236_result">
											<xsl:for-each select="$var233_SubjectAddressDetails">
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
										<xsl:value-of select="boolean(string($var236_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="true()"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var237_result) != 'false')) != 'false'">
								<ESADout_CU:CustomsCountryCode>
									<xsl:choose>
										<xsl:when test="string((string((string($var235_resultof_any) != 'false')) != 'false')) != 'false'">
											<xsl:for-each select="$var233_SubjectAddressDetails/ns3:UnifiedCountryCode">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="'RU'"/>
										</xsl:otherwise>
									</xsl:choose>
								</ESADout_CU:CustomsCountryCode>
							</xsl:if>
							<!--xsl:for-each select="ns1:PlaceName">
								<ESADout_CU:LocationName>
									<xsl:value-of select="string(.)"/>
								</ESADout_CU:LocationName>
							</xsl:for-each-->
							<xsl:for-each select="ns1:CustomsControlZoneId">
								<ESADout_CU:GoodsLocationPlace>
									<catESAD_cu:NumberCustomsZone>
										<xsl:value-of select="string(.)"/>
									</catESAD_cu:NumberCustomsZone>
								</ESADout_CU:GoodsLocationPlace>
							</xsl:for-each>
							<xsl:for-each select="ns0:RegisterDocumentIdDetails">
								<ESADout_CU:RegisterDocumentIdDetails>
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
								</ESADout_CU:RegisterDocumentIdDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:GoodLocationTransportMeansDetails">
								<ESADout_CU:Transport>
									<catESAD_cu:TransporKind>
										<xsl:value-of select="substring(string(ns3:UnifiedTransportModeCode), '1', '2')"/>
									</catESAD_cu:TransporKind>
									<xsl:for-each select="ns3:TransportMeansRegId">
										<catESAD_cu:TransporIdentifier>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:TransporIdentifier>
									</xsl:for-each>
								</ESADout_CU:Transport>
							</xsl:for-each>
							<xsl:for-each select="$var233_SubjectAddressDetails">
								<ESADout_CU:Address>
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
								</ESADout_CU:Address>
							</xsl:for-each>
						</ESADout_CU:ESADout_CUGoodsLocation>
					</xsl:for-each>
					<xsl:for-each select="$var2_DeclarationGoodsShipmentDetail/ns0:DeclarationConsignmentDetails">
						<xsl:variable name="var238_CheckPointEntryDetails" select="$var396_cur/ns0:CheckPointEntryDetails"/>
						<xsl:variable name="var239_DepartureCountryDetails" select="$var2_DeclarationGoodsShipmentDetail/ns0:DepartureCountryDetails"/>
						<xsl:variable name="var240_DestinationCountryDetails" select="$var2_DeclarationGoodsShipmentDetail/ns0:DestinationCountryDetails"/>
						<ESADout_CU:ESADout_CUConsigment>
							<xsl:for-each select="ns1:ContainerIndicator">
								<xsl:variable name="var241_resultof_cast" select="string(.)"/>
								<catESAD_cu:ContainerIndicator>
									<xsl:value-of select="string(((normalize-space($var241_resultof_cast) = 'true') or (normalize-space($var241_resultof_cast) = '1')))"/>
								</catESAD_cu:ContainerIndicator>
							</xsl:for-each>
							<xsl:for-each select="$var239_DepartureCountryDetails">
								<catESAD_cu:DispatchCountryCode>
									<xsl:value-of select="string(ns1:CACountryCode)"/>
								</catESAD_cu:DispatchCountryCode>
							</xsl:for-each>
							<xsl:for-each select="$var239_DepartureCountryDetails/ns3:TerritoryCode">
								<catESAD_cu:RBDispatchCountryCode>
									<xsl:value-of select="substring(string(.), '1', '3')"/>
								</catESAD_cu:RBDispatchCountryCode>
							</xsl:for-each>
							<xsl:for-each select="$var239_DepartureCountryDetails/ns1:ShortCountryName">
								<catESAD_cu:DispatchCountryName>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:DispatchCountryName>
							</xsl:for-each>
							<xsl:for-each select="$var240_DestinationCountryDetails">
								<catESAD_cu:DestinationCountryCode>
									<xsl:value-of select="string(ns1:CACountryCode)"/>
								</catESAD_cu:DestinationCountryCode>
							</xsl:for-each>
							<xsl:for-each select="$var240_DestinationCountryDetails/ns1:ShortCountryName">
								<catESAD_cu:DestinationCountryName>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:DestinationCountryName>
							</xsl:for-each>
							<xsl:for-each select="$var240_DestinationCountryDetails/ns3:TerritoryCode">
								<catESAD_cu:RBDestinationCountryCode>
									<xsl:value-of select="substring(string(.), '1', '3')"/>
								</catESAD_cu:RBDestinationCountryCode>
							</xsl:for-each>
							<xsl:for-each select="ns0:BorderCustomsOfficeDetails">
								<xsl:variable name="var242_CustomsOfficeCode" select="ns3:CustomsOfficeCode"/>
								<catESAD_cu:BorderCustomsOffice>
									<cat_ru:Code>
										<xsl:choose>
											<xsl:when test="string(boolean($var242_CustomsOfficeCode)) != 'false'">
												<xsl:for-each select="$var242_CustomsOfficeCode">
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
										<xsl:variable name="var243_resultof_cast" select="string(.)"/>
										<xsl:variable name="var244_resultof_equal" select="($var243_resultof_cast = 'RU')"/>
										<xsl:if test="string(((string($var244_resultof_equal) != 'false') or (($var243_resultof_cast = 'KZ') or (($var243_resultof_cast = 'BY') or (($var243_resultof_cast = 'AM') or ($var243_resultof_cast = 'KG')))))) != 'false'">
											<cat_ru:CustomsCountryCode>
												<xsl:choose>
													<xsl:when test="string((string($var244_resultof_equal) != 'false')) != 'false'">
														<xsl:value-of select="'643'"/>
													</xsl:when>
													<xsl:when test="string(($var243_resultof_cast = 'KZ')) != 'false'">
														<xsl:value-of select="'398'"/>
													</xsl:when>
													<xsl:when test="string(($var243_resultof_cast = 'BY')) != 'false'">
														<xsl:value-of select="'112'"/>
													</xsl:when>
													<xsl:when test="string(($var243_resultof_cast = 'AM')) != 'false'">
														<xsl:value-of select="'051'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:if test="string(($var243_resultof_cast = 'KG')) != 'false'">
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
								<ESADout_CU:ESADout_CUDepartureArrivalTransport>
									<xsl:for-each select="ns3:UnifiedTransportModeCode">
										<cat_ru:TransportModeCode>
											<xsl:value-of select="substring(string(.), '1', '7')"/>
										</cat_ru:TransportModeCode>
									</xsl:for-each>
									<xsl:for-each select="ns1:RegistrationNationalityCode">
										<cat_ru:TransportNationalityCode>
											<xsl:value-of select="string(.)"/>
										</cat_ru:TransportNationalityCode>
									</xsl:for-each>
									<xsl:for-each select="ns1:TransportMeansQuantity">
										<ESADout_CU:TransportMeansQuantity>
											<xsl:value-of select="string(floor(number(string(.))))"/>
										</ESADout_CU:TransportMeansQuantity>
									</xsl:for-each>
									<xsl:for-each select="ns1:ConveyanceMethodCode">
										<ESADout_CU:MethodTransport>
											<xsl:value-of select="string(number(string(.)))"/>
										</ESADout_CU:MethodTransport>
									</xsl:for-each>
									<xsl:for-each select="ns1:PlaceName">
										<ESADout_CU:NameObject>
											<xsl:value-of select="string(.)"/>
										</ESADout_CU:NameObject>
									</xsl:for-each>
									<xsl:for-each select="ns0:TransportMeansRegistrationIdDetails">
										<xsl:variable name="var245_TransportMeansRegId" select="ns3:TransportMeansRegId"/>
										<xsl:variable name="var246_countryCode" select="$var245_TransportMeansRegId/@countryCode"/>
										<ESADout_CU:RUTransportMeans>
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
												<xsl:value-of select="string($var245_TransportMeansRegId)"/>
											</cat_ru:TransportIdentifier>
											<xsl:if test="string(boolean($var246_countryCode)) != 'false'">
												<cat_ru:TransportMeansNationalityCode>
													<xsl:value-of select="string($var246_countryCode)"/>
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
										</ESADout_CU:RUTransportMeans>
									</xsl:for-each>
								</ESADout_CU:ESADout_CUDepartureArrivalTransport>
							</xsl:for-each>
							<xsl:for-each select="ns0:BorderTransportDetails">
								<ESADout_CU:ESADout_CUBorderTransport>
									<xsl:for-each select="ns3:UnifiedTransportModeCode">
										<cat_ru:TransportModeCode>
											<xsl:value-of select="substring(string(.), '1', '7')"/>
										</cat_ru:TransportModeCode>
									</xsl:for-each>
									<xsl:for-each select="ns1:RegistrationNationalityCode">
										<cat_ru:TransportNationalityCode>
											<xsl:value-of select="string(.)"/>
										</cat_ru:TransportNationalityCode>
									</xsl:for-each>
									<xsl:for-each select="ns1:TransportMeansQuantity">
										<ESADout_CU:TransportMeansQuantity>
											<xsl:value-of select="string(floor(number(string(.))))"/>
										</ESADout_CU:TransportMeansQuantity>
									</xsl:for-each>
									<xsl:for-each select="ns1:ConveyanceMethodCode">
										<ESADout_CU:MethodTransport>
											<xsl:value-of select="string(number(string(.)))"/>
										</ESADout_CU:MethodTransport>
									</xsl:for-each>
									<xsl:for-each select="ns1:PlaceName">
										<ESADout_CU:NameObject>
											<xsl:value-of select="string(.)"/>
										</ESADout_CU:NameObject>
									</xsl:for-each>
									<xsl:for-each select="ns0:TransportMeansRegistrationIdDetails">
										<xsl:variable name="var247_TransportMeansRegId" select="ns3:TransportMeansRegId"/>
										<xsl:variable name="var248_countryCode" select="$var247_TransportMeansRegId/@countryCode"/>
										<ESADout_CU:RUTransportMeans>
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
												<xsl:value-of select="string($var247_TransportMeansRegId)"/>
											</cat_ru:TransportIdentifier>
											<xsl:if test="string(boolean($var248_countryCode)) != 'false'">
												<cat_ru:TransportMeansNationalityCode>
													<xsl:value-of select="string($var248_countryCode)"/>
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
										</ESADout_CU:RUTransportMeans>
									</xsl:for-each>
								</ESADout_CU:ESADout_CUBorderTransport>
							</xsl:for-each>
							<xsl:for-each select="ns0:TranshipmentDetails">
								<xsl:variable name="var249_TranshipmentTransportDetails" select="ns0:TranshipmentTransportDetails"/>
								<xsl:variable name="var250_resultof_cast" select="string(ns1:ContainerIndicator)"/>
								<ESADout_CU:ESADout_CUReloadingInfo>
									<catESAD_cu:ReloadCountryCode>
										<xsl:value-of select="string(ns1:CACountryCode)"/>
									</catESAD_cu:ReloadCountryCode>
									<xsl:for-each select="ns1:ShortCountryName">
										<catESAD_cu:ReloadCountryName>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:ReloadCountryName>
									</xsl:for-each>
									<catESAD_cu:PlaceName>
										<xsl:value-of select="string(ns1:PlaceName)"/>
									</catESAD_cu:PlaceName>
									<catESAD_cu:ContainerIndicator>
										<xsl:value-of select="string(((normalize-space($var250_resultof_cast) = 'true') or (normalize-space($var250_resultof_cast) = '1')))"/>
									</catESAD_cu:ContainerIndicator>
									<xsl:for-each select="$var249_TranshipmentTransportDetails/ns3:UnifiedTransportModeCode">
										<catESAD_cu:TransportModeCode>
											<xsl:value-of select="substring(string(.), '1', '7')"/>
										</catESAD_cu:TransportModeCode>
									</xsl:for-each>
									<xsl:for-each select="$var249_TranshipmentTransportDetails/ns1:RegistrationNationalityCode">
										<catESAD_cu:TransportNationalityCode>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:TransportNationalityCode>
									</xsl:for-each>
									<xsl:for-each select="$var249_TranshipmentTransportDetails/ns1:TransportMeansQuantity">
										<catESAD_cu:TransportMeansQuantity>
											<xsl:value-of select="string(floor(number(string(.))))"/>
										</catESAD_cu:TransportMeansQuantity>
									</xsl:for-each>
									<xsl:for-each select="$var249_TranshipmentTransportDetails/ns0:TransportMeansRegistrationIdDetails">
										<xsl:variable name="var251_TransportMeansRegId" select="ns3:TransportMeansRegId"/>
										<xsl:variable name="var252_countryCode" select="$var251_TransportMeansRegId/@countryCode"/>
										<catESAD_cu:ReloadingTransportMeans>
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
												<xsl:value-of select="string($var251_TransportMeansRegId)"/>
											</cat_ru:TransportIdentifier>
											<xsl:if test="string(boolean($var252_countryCode)) != 'false'">
												<cat_ru:TransportMeansNationalityCode>
													<xsl:value-of select="string($var252_countryCode)"/>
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
										</catESAD_cu:ReloadingTransportMeans>
									</xsl:for-each>
									<xsl:for-each select="ns2:CustomsOfficeDetails">
										<xsl:variable name="var253_UnifiedCountryCode" select="ns3:UnifiedCountryCode"/>
										<xsl:variable name="var254_CustomsOfficeCode" select="ns3:CustomsOfficeCode"/>
										<catESAD_cu:ReloadingCustomsOffice>
											<cat_ru:Code>
												<xsl:choose>
													<xsl:when test="string(boolean($var254_CustomsOfficeCode)) != 'false'">
														<xsl:for-each select="$var254_CustomsOfficeCode">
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
											<catESAD_cu:CountryCode>
												<xsl:choose>
													<xsl:when test="string(boolean($var253_UnifiedCountryCode)) != 'false'">
														<xsl:for-each select="$var253_UnifiedCountryCode">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="'не указано'"/>
													</xsl:otherwise>
												</xsl:choose>
											</catESAD_cu:CountryCode>
										</catESAD_cu:ReloadingCustomsOffice>
									</xsl:for-each>
									<catESAD_cu:ReloadContainer>
										<xsl:for-each select="ns1:ContainerId">
											<catESAD_cu:ContainerNumber>
												<xsl:value-of select="string(.)"/>
											</catESAD_cu:ContainerNumber>
										</xsl:for-each>
									</catESAD_cu:ReloadContainer>
								</ESADout_CU:ESADout_CUReloadingInfo>
							</xsl:for-each>
							<!--xsl:for-each select="$var238_CheckPointEntryDetails/ns3:EventDateTime">
								<ESADout_CU:DateExpectedArrival>
									<xsl:value-of select="substring(string(.), '1', '10')"/>
								</ESADout_CU:DateExpectedArrival>
							</xsl:for-each>
							<xsl:for-each select="$var238_CheckPointEntryDetails/ns3:EventDateTime">
								<ESADout_CU:TimeExpectedArrival>
									<xsl:value-of select="substring(string(.), number('12'), number('8'))"/>
								</ESADout_CU:TimeExpectedArrival>
							</xsl:for-each>
							<xsl:for-each select="$var238_CheckPointEntryDetails">
								<xsl:variable name="var255_BorderCustomsOfficeDetails" select="ns0:BorderCustomsOfficeDetails"/>
								<xsl:variable name="var256_CustomsOfficeCode" select="$var255_BorderCustomsOfficeDetails/ns3:CustomsOfficeCode"/>
								<ESADout_CU:PPBorderCustoms>
									<cat_ru:Code>
										<xsl:choose>
											<xsl:when test="string(boolean($var256_CustomsOfficeCode)) != 'false'">
												<xsl:for-each select="$var256_CustomsOfficeCode">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="'00'"/>
											</xsl:otherwise>
										</xsl:choose>
									</cat_ru:Code>
									<xsl:for-each select="$var255_BorderCustomsOfficeDetails/ns3:CustomsOfficeName">
										<cat_ru:OfficeName>
											<xsl:value-of select="string(.)"/>
										</cat_ru:OfficeName>
									</xsl:for-each>
									<xsl:for-each select="$var255_BorderCustomsOfficeDetails/ns3:UnifiedCountryCode">
										<xsl:variable name="var257_resultof_cast" select="string(.)"/>
										<xsl:variable name="var258_resultof_equal" select="($var257_resultof_cast = 'RU')"/>
										<xsl:if test="string(((string($var258_resultof_equal) != 'false') or (($var257_resultof_cast = 'KZ') or (($var257_resultof_cast = 'BY') or (($var257_resultof_cast = 'AM') or ($var257_resultof_cast = 'KG')))))) != 'false'">
											<cat_ru:CustomsCountryCode>
												<xsl:choose>
													<xsl:when test="string((string($var258_resultof_equal) != 'false')) != 'false'">
														<xsl:value-of select="'643'"/>
													</xsl:when>
													<xsl:when test="string(($var257_resultof_cast = 'KZ')) != 'false'">
														<xsl:value-of select="'398'"/>
													</xsl:when>
													<xsl:when test="string(($var257_resultof_cast = 'BY')) != 'false'">
														<xsl:value-of select="'112'"/>
													</xsl:when>
													<xsl:when test="string(($var257_resultof_cast = 'AM')) != 'false'">
														<xsl:value-of select="'051'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:if test="string(($var257_resultof_cast = 'KG')) != 'false'">
															<xsl:value-of select="'417'"/>
														</xsl:if>
													</xsl:otherwise>
												</xsl:choose>
											</cat_ru:CustomsCountryCode>
										</xsl:if>
									</xsl:for-each>
								</ESADout_CU:PPBorderCustoms>
							</xsl:for-each-->
							<xsl:for-each select="ns0:TransitTerminationDetails">
								<xsl:variable name="var259_SubjectAddressDetails" select="ns2:SubjectAddressDetails"/>
								<xsl:variable name="var260_RegisterDocumentIdDetails" select="ns0:RegisterDocumentIdDetails"/>
								<xsl:variable name="var261_CustomsOfficeDetails" select="ns2:CustomsOfficeDetails"/>
								<xsl:variable name="var262_CustomsOfficeCode" select="$var261_CustomsOfficeDetails/ns3:CustomsOfficeCode"/>
								<ESADout_CU:TDDeliveryPlace>
									<xsl:for-each select="ns1:CustomsControlZoneId">
										<ESADout_CU:NumberCustomsZone>
											<xsl:value-of select="string(.)"/>
										</ESADout_CU:NumberCustomsZone>
									</xsl:for-each>
									<ESADout_CU:DeliveryCustomsOffice>
										<cat_ru:Code>
											<xsl:choose>
												<xsl:when test="string(boolean($var262_CustomsOfficeCode)) != 'false'">
													<xsl:for-each select="$var262_CustomsOfficeCode">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="'не указано'"/>
												</xsl:otherwise>
											</xsl:choose>
										</cat_ru:Code>
										<xsl:for-each select="$var261_CustomsOfficeDetails/ns3:CustomsOfficeName">
											<cat_ru:OfficeName>
												<xsl:value-of select="string(.)"/>
											</cat_ru:OfficeName>
										</xsl:for-each>
										<xsl:for-each select="$var261_CustomsOfficeDetails/ns3:UnifiedCountryCode">
											<xsl:variable name="var263_resultof_cast" select="string(.)"/>
											<xsl:variable name="var264_resultof_equal" select="($var263_resultof_cast = 'RU')"/>
											<xsl:if test="string(((string($var264_resultof_equal) != 'false') or (($var263_resultof_cast = 'KZ') or (($var263_resultof_cast = 'BY') or (($var263_resultof_cast = 'AM') or ($var263_resultof_cast = 'KG')))))) != 'false'">
												<cat_ru:CustomsCountryCode>
													<xsl:choose>
														<xsl:when test="string((string($var264_resultof_equal) != 'false')) != 'false'">
															<xsl:value-of select="'643'"/>
														</xsl:when>
														<xsl:when test="string(($var263_resultof_cast = 'KZ')) != 'false'">
															<xsl:value-of select="'398'"/>
														</xsl:when>
														<xsl:when test="string(($var263_resultof_cast = 'BY')) != 'false'">
															<xsl:value-of select="'112'"/>
														</xsl:when>
														<xsl:when test="string(($var263_resultof_cast = 'AM')) != 'false'">
															<xsl:value-of select="'051'"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:if test="string(($var263_resultof_cast = 'KG')) != 'false'">
																<xsl:value-of select="'417'"/>
															</xsl:if>
														</xsl:otherwise>
													</xsl:choose>
												</cat_ru:CustomsCountryCode>
											</xsl:if>
										</xsl:for-each>
									</ESADout_CU:DeliveryCustomsOffice>
									<xsl:if test="string((boolean($var260_RegisterDocumentIdDetails) or boolean($var259_SubjectAddressDetails))) != 'false'">
										<ESADout_CU:AuthoriziedOperatorDetails>
											<xsl:for-each select="$var260_RegisterDocumentIdDetails">
												<ESADout_CU:OperatorRegistryDoc>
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
												</ESADout_CU:OperatorRegistryDoc>
											</xsl:for-each>
											<xsl:for-each select="$var259_SubjectAddressDetails">
												<ESADout_CU:OperatorAddress>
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
												</ESADout_CU:OperatorAddress>
											</xsl:for-each>
										</ESADout_CU:AuthoriziedOperatorDetails>
									</xsl:if>
								</ESADout_CU:TDDeliveryPlace>
							</xsl:for-each>
						</ESADout_CU:ESADout_CUConsigment>
					</xsl:for-each>
					<xsl:if test="string((((boolean($var7_TradeCountryDetails) or boolean($var6_InvoiceValueDetails)) or boolean($var5_TransactionNatureDetails)) or boolean($var4_DeliveryTermsDetails))) != 'false'">
						<xsl:variable name="var268_result">
							<xsl:for-each select="$var6_InvoiceValueDetails">
								<xsl:variable name="var266_result">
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
								<xsl:variable name="var267_result" select="boolean(string($var266_result))"/>
								<xsl:choose>
									<xsl:when test="string((string($var267_result) != 'false')) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var269_resultof_any" select="boolean(string($var268_result))"/>
						<ESADout_CU:ESADout_CUMainContractTerms>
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
							<xsl:for-each select="$var2_DeclarationGoodsShipmentDetail/ns1:TotalAmount">
								<catESAD_cu:TotalAmount>
									<xsl:value-of select="string(number(string(.)))"/>
								</catESAD_cu:TotalAmount>
							</xsl:for-each>
							<xsl:for-each select="$var6_InvoiceValueDetails/ns1:CAInvoiceValueAmount">
								<catESAD_cu:ContractCurrencyCode>
									<xsl:value-of select="string(@currencyCode)"/>
								</catESAD_cu:ContractCurrencyCode>
							</xsl:for-each>
							<xsl:variable name="var276_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var269_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var273_result">
											<xsl:for-each select="$var6_InvoiceValueDetails">
												<xsl:variable name="var271_result">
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
												<xsl:variable name="var272_result" select="boolean(string($var271_result))"/>
												<xsl:choose>
													<xsl:when test="string((string($var272_result) != 'false')) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var273_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="false()"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var276_result) != 'false')) != 'false'">
								<xsl:variable name="var275_result">
									<xsl:if test="string((string((string($var269_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:for-each select="$var6_InvoiceValueDetails/ns1:ExchangeRate">
											<xsl:variable name="var274_scaleNumber" select="@scaleNumber"/>
											<xsl:if test="string(boolean($var274_scaleNumber)) != 'false'">
												<xsl:call-template name="Power">
													<xsl:with-param name="degree" select="$var274_scaleNumber"/>
												</xsl:call-template>
											</xsl:if>
										</xsl:for-each>
									</xsl:if>
								</xsl:variable>
								<catESAD_cu:CurrencyQuantity>
									<xsl:value-of select="string(number($var275_result))"/>
								</catESAD_cu:CurrencyQuantity>
							</xsl:if>
							<xsl:for-each select="$var6_InvoiceValueDetails/ns1:ExchangeRate">
								<catESAD_cu:ContractCurrencyRate>
									<xsl:value-of select="string(number(substring(string(number(string(.))), '1', '11')))"/>
								</catESAD_cu:ContractCurrencyRate>
							</xsl:for-each>
							<xsl:for-each select="$var6_InvoiceValueDetails/ns1:CAInvoiceValueAmount">
								<catESAD_cu:TotalInvoiceAmount>
									<xsl:value-of select="string(number(string(.)))"/>
								</catESAD_cu:TotalInvoiceAmount>
							</xsl:for-each>
							<xsl:for-each select="$var7_TradeCountryDetails/ns1:CACountryCode">
								<catESAD_cu:TradeCountryCode>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:TradeCountryCode>
							</xsl:for-each>
							<xsl:for-each select="$var7_TradeCountryDetails/ns3:TerritoryCode">
								<catESAD_cu:RBCountryCode>
									<xsl:value-of select="substring(string(.), '1', '3')"/>
								</catESAD_cu:RBCountryCode>
							</xsl:for-each>
							<xsl:for-each select="$var5_TransactionNatureDetails/ns1:TransactionFeatureCode">
								<catESAD_cu:DealFeatureCode>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:DealFeatureCode>
							</xsl:for-each>
							<xsl:for-each select="$var5_TransactionNatureDetails/ns1:TransactionNatureCode">
								<catESAD_cu:DealNatureCode>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:DealNatureCode>
							</xsl:for-each>
							<xsl:for-each select="$var4_DeliveryTermsDetails">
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
						</ESADout_CU:ESADout_CUMainContractTerms>
					</xsl:if>
					<xsl:for-each select="$var2_DeclarationGoodsShipmentDetail/ns0:DeclarationGoodsItemDetails">
						<xsl:variable name="var277_PipelineGoodsDetails" select="ns0:PipelineGoodsDetails"/>
						<xsl:variable name="var278_PeriodDateDetails" select="ns0:PeriodDateDetails"/>
						<xsl:variable name="var279_OriginCountryDetails" select="ns0:OriginCountryDetails"/>
						<xsl:variable name="var280_ElectricPowerTransferDetails" select="ns0:ElectricPowerTransferDetails"/>
						<xsl:variable name="var_ExcRate" select="ns1:ExchangeRate"/>
						<ESADout_CU:ESADout_CUGoods>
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
							<xsl:for-each select="$var279_OriginCountryDetails">
								<catESAD_cu:OriginCountryCode>
									<xsl:value-of select="string(ns1:CACountryCode)"/>
								</catESAD_cu:OriginCountryCode>
							</xsl:for-each>
							<xsl:for-each select="$var279_OriginCountryDetails/ns1:ShortCountryName">
								<catESAD_cu:OriginCountryName>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:OriginCountryName>
							</xsl:for-each>
							<xsl:for-each select="$var279_OriginCountryDetails/ns3:TerritoryCode">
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
							<xsl:for-each select="$var278_PeriodDateDetails">
								<catESAD_cu:DeliveryTime>
									<xsl:value-of select="string(ns3:StartDate)"/>
								</catESAD_cu:DeliveryTime>
							</xsl:for-each>
							<xsl:for-each select="$var278_PeriodDateDetails">
								<catESAD_cu:DeliveryTimeEND>
									<xsl:value-of select="string(ns3:EndDate)"/>
								</catESAD_cu:DeliveryTimeEND>
							</xsl:for-each>
							<xsl:for-each select="ns1:PageOrdinal">
								<catESAD_cu:AdditionalSheetCount>
									<xsl:value-of select="string(floor(number(string(.))))"/>
								</catESAD_cu:AdditionalSheetCount>
							</xsl:for-each>
							<xsl:for-each select="$var277_PipelineGoodsDetails/ns1:OilTransferMeasure">
								<catESAD_cu:QuantityFact>
									<cat_ru:GoodsQuantity>
										<xsl:value-of select="string(number(string(.)))"/>
									</cat_ru:GoodsQuantity>
									<cat_ru:MeasureUnitQualifierName>
										<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
									</cat_ru:MeasureUnitQualifierName>
								</catESAD_cu:QuantityFact>
							</xsl:for-each>
							<xsl:for-each select="$var277_PipelineGoodsDetails/ns1:PlaceName">
								<catESAD_cu:OilField>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:OilField>
							</xsl:for-each>
							<xsl:for-each select="$var277_PipelineGoodsDetails/ns3:CommodityCode">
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
								<xsl:variable name="var281_DeliveryTermsDetails" select="ns0:DeliveryTermsDetails"/>
								<xsl:variable name="var282_ForeignTradeConsigneeDetails" select="ns0:ForeignTradeConsigneeDetails"/>
								<xsl:variable name="var283_UnifiedCountryCode" select="$var282_ForeignTradeConsigneeDetails/ns3:UnifiedCountryCode"/>
								<catESAD_cu:ForeignTradeContractDetails>
									<catESAD_cu:ForeignTradeConsignee>
										<xsl:for-each select="$var282_ForeignTradeConsigneeDetails/ns3:SubjectName">
											<cat_ru:OrganizationName>
												<xsl:value-of select="substring(string(.), '1', '150')"/>
											</cat_ru:OrganizationName>
										</xsl:for-each>
										<xsl:for-each select="$var282_ForeignTradeConsigneeDetails/ns3:SubjectBriefName">
											<cat_ru:ShortName>
												<xsl:value-of select="string(.)"/>
											</cat_ru:ShortName>
										</xsl:for-each>
										<xsl:variable name="var284_result">
											<xsl:for-each select="$var283_UnifiedCountryCode">
												<xsl:choose>
													<xsl:when test="string((string(.) = 'RU')) != 'false'">
														<xsl:choose>
															<xsl:when test="string(boolean($var282_ForeignTradeConsigneeDetails/ns3:BusinessEntityId)) != 'false'">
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
										<xsl:variable name="var285_result">
											<xsl:for-each select="$var283_UnifiedCountryCode">
												<xsl:choose>
													<xsl:when test="string((string(.) = 'RU')) != 'false'">
														<xsl:choose>
															<xsl:when test="string(boolean($var282_ForeignTradeConsigneeDetails/ns3:TaxpayerId)) != 'false'">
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
										<xsl:variable name="var286_result">
											<xsl:for-each select="$var283_UnifiedCountryCode">
												<xsl:choose>
													<xsl:when test="string((string(.) = 'RU')) != 'false'">
														<xsl:choose>
															<xsl:when test="string(boolean($var282_ForeignTradeConsigneeDetails/ns3:TaxRegistrationReasonCode)) != 'false'">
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
										<xsl:if test="string(((boolean(string($var284_result)) or boolean(string($var285_result))) or boolean(string($var286_result)))) != 'false'">
											<cat_ru:RFOrganizationFeatures>
												<xsl:for-each select="$var283_UnifiedCountryCode">
													<xsl:variable name="var287_resultof_equal" select="(string(.) = 'RU')"/>
													<xsl:if test="string(((string($var287_resultof_equal) != 'false') and boolean($var282_ForeignTradeConsigneeDetails/ns3:BusinessEntityId))) != 'false'">
														<xsl:variable name="var288_result">
															<xsl:if test="string((string($var287_resultof_equal) != 'false')) != 'false'">
																<xsl:for-each select="$var282_ForeignTradeConsigneeDetails/ns3:BusinessEntityId">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:if>
														</xsl:variable>
														<cat_ru:OGRN>
															<xsl:value-of select="substring($var288_result, '1', '15')"/>
														</cat_ru:OGRN>
													</xsl:if>
												</xsl:for-each>
												<xsl:for-each select="$var283_UnifiedCountryCode">
													<xsl:variable name="var289_resultof_equal" select="(string(.) = 'RU')"/>
													<xsl:if test="string(((string($var289_resultof_equal) != 'false') and boolean($var282_ForeignTradeConsigneeDetails/ns3:TaxpayerId))) != 'false'">
														<xsl:variable name="var290_result">
															<xsl:if test="string((string($var289_resultof_equal) != 'false')) != 'false'">
																<xsl:for-each select="$var282_ForeignTradeConsigneeDetails/ns3:TaxpayerId">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:if>
														</xsl:variable>
														<cat_ru:INN>
															<xsl:value-of select="substring($var290_result, '1', '12')"/>
														</cat_ru:INN>
													</xsl:if>
												</xsl:for-each>
												<xsl:for-each select="$var283_UnifiedCountryCode">
													<xsl:variable name="var291_resultof_equal" select="(string(.) = 'RU')"/>
													<xsl:if test="string(((string($var291_resultof_equal) != 'false') and boolean($var282_ForeignTradeConsigneeDetails/ns3:TaxRegistrationReasonCode))) != 'false'">
														<xsl:variable name="var292_result">
															<xsl:if test="string((string($var291_resultof_equal) != 'false')) != 'false'">
																<xsl:for-each select="$var282_ForeignTradeConsigneeDetails/ns3:TaxRegistrationReasonCode">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:if>
														</xsl:variable>
														<cat_ru:KPP>
															<xsl:value-of select="substring($var292_result, '1', '9')"/>
														</cat_ru:KPP>
													</xsl:if>
												</xsl:for-each>
											</cat_ru:RFOrganizationFeatures>
										</xsl:if>
										<xsl:for-each select="$var283_UnifiedCountryCode">
											<xsl:variable name="var293_resultof_equal" select="(string(.) = 'KZ')"/>
											<xsl:if test="string(((string($var293_resultof_equal) != 'false') and boolean($var282_ForeignTradeConsigneeDetails/ns3:TaxpayerId))) != 'false'">
												<xsl:variable name="var294_result">
													<xsl:if test="string((string($var293_resultof_equal) != 'false')) != 'false'">
														<xsl:for-each select="$var282_ForeignTradeConsigneeDetails/ns3:TaxpayerId">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:if>
												</xsl:variable>
												<cat_ru:RKOrganizationFeatures>
													<cat_ru:BIN>
														<xsl:value-of select="substring($var294_result, '1', '12')"/>
													</cat_ru:BIN>
												</cat_ru:RKOrganizationFeatures>
											</xsl:if>
										</xsl:for-each>
										<xsl:for-each select="$var283_UnifiedCountryCode">
											<xsl:variable name="var295_resultof_equal" select="(string(.) = 'BY')"/>
											<xsl:if test="string(((string($var295_resultof_equal) != 'false') and boolean($var282_ForeignTradeConsigneeDetails/ns3:TaxpayerId))) != 'false'">
												<xsl:variable name="var296_result">
													<xsl:if test="string((string($var295_resultof_equal) != 'false')) != 'false'">
														<xsl:for-each select="$var282_ForeignTradeConsigneeDetails/ns3:TaxpayerId">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:if>
												</xsl:variable>
												<cat_ru:RBOrganizationFeatures>
													<cat_ru:UNP>
														<xsl:value-of select="substring($var296_result, '1', '9')"/>
													</cat_ru:UNP>
												</cat_ru:RBOrganizationFeatures>
											</xsl:if>
										</xsl:for-each>
										<xsl:for-each select="$var283_UnifiedCountryCode">
											<xsl:variable name="var297_resultof_equal" select="(string(.) = 'AM')"/>
											<xsl:if test="string(((string($var297_resultof_equal) != 'false') and boolean($var282_ForeignTradeConsigneeDetails/ns3:TaxpayerId))) != 'false'">
												<xsl:variable name="var298_result">
													<xsl:if test="string((string($var297_resultof_equal) != 'false')) != 'false'">
														<xsl:for-each select="$var282_ForeignTradeConsigneeDetails/ns3:TaxpayerId">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:if>
												</xsl:variable>
												<cat_ru:RAOrganizationFeatures>
													<cat_ru:UNN>
														<xsl:value-of select="substring($var298_result, '1', '8')"/>
													</cat_ru:UNN>
												</cat_ru:RAOrganizationFeatures>
											</xsl:if>
										</xsl:for-each>
										<xsl:variable name="var299_result">
											<xsl:for-each select="$var283_UnifiedCountryCode">
												<xsl:choose>
													<xsl:when test="string((string(.) = 'KG')) != 'false'">
														<xsl:choose>
															<xsl:when test="string(boolean($var282_ForeignTradeConsigneeDetails/ns3:BusinessEntityId)) != 'false'">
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
										<xsl:variable name="var300_result">
											<xsl:for-each select="$var283_UnifiedCountryCode">
												<xsl:choose>
													<xsl:when test="string((string(.) = 'KG')) != 'false'">
														<xsl:choose>
															<xsl:when test="string(boolean($var282_ForeignTradeConsigneeDetails/ns3:TaxpayerId)) != 'false'">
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
										<xsl:if test="string((boolean(string($var299_result)) or boolean(string($var300_result)))) != 'false'">
											<cat_ru:KGOrganizationFeatures>
												<xsl:for-each select="$var283_UnifiedCountryCode">
													<xsl:variable name="var301_resultof_equal" select="(string(.) = 'KG')"/>
													<xsl:if test="string(((string($var301_resultof_equal) != 'false') and boolean($var282_ForeignTradeConsigneeDetails/ns3:TaxpayerId))) != 'false'">
														<xsl:variable name="var302_result">
															<xsl:if test="string((string($var301_resultof_equal) != 'false')) != 'false'">
																<xsl:for-each select="$var282_ForeignTradeConsigneeDetails/ns3:TaxpayerId">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:if>
														</xsl:variable>
														<cat_ru:KGINN>
															<xsl:value-of select="substring($var302_result, '1', '14')"/>
														</cat_ru:KGINN>
													</xsl:if>
												</xsl:for-each>
												<xsl:for-each select="$var283_UnifiedCountryCode">
													<xsl:variable name="var303_resultof_equal" select="(string(.) = 'KG')"/>
													<xsl:if test="string(((string($var303_resultof_equal) != 'false') and boolean($var282_ForeignTradeConsigneeDetails/ns3:BusinessEntityId))) != 'false'">
														<xsl:variable name="var304_result">
															<xsl:if test="string((string($var303_resultof_equal) != 'false')) != 'false'">
																<xsl:for-each select="$var282_ForeignTradeConsigneeDetails/ns3:BusinessEntityId">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:if>
														</xsl:variable>
														<cat_ru:KGOKPO>
															<xsl:value-of select="substring($var304_result, '1', '8')"/>
														</cat_ru:KGOKPO>
													</xsl:if>
												</xsl:for-each>
											</cat_ru:KGOrganizationFeatures>
										</xsl:if>
										<xsl:for-each select="$var283_UnifiedCountryCode">
											<catESAD_cu:CountryA2Code>
												<xsl:value-of select="string(.)"/>
											</catESAD_cu:CountryA2Code>
										</xsl:for-each>
										<xsl:for-each select="$var282_ForeignTradeConsigneeDetails/ns3:BusinessEntityTypeCode">
											<catESAD_cu:BusinessEntityTypeCode>
												<catESAD_cu:UnifiedCode>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:UnifiedCode>
												<catESAD_cu:CodeListId>
													<xsl:value-of select="string(@codeListId)"/>
												</catESAD_cu:CodeListId>
											</catESAD_cu:BusinessEntityTypeCode>
										</xsl:for-each>
										<xsl:for-each select="$var282_ForeignTradeConsigneeDetails/ns3:BusinessEntityTypeName">
											<xsl:call-template name="splitBy">
												<xsl:with-param name="nodeName" select="'BusinessEntityTypeName'"/>
												<xsl:with-param name="nodeNS" select="'urn:customs.ru:CUESADCommonAggregateTypesCust:5.24.0'"/>
												<xsl:with-param name="nodePrefix" select="'catESAD_cu'"/>
												<xsl:with-param name="text" select="."/>
												<xsl:with-param name="chunkSize" select="'150'"/>
											</xsl:call-template>
										</xsl:for-each>
										<xsl:for-each select="$var282_ForeignTradeConsigneeDetails/ns1:CAUniqueCustomsNumberId">
											<xsl:variable name="var305_countryCode" select="@countryCode"/>
											<catESAD_cu:UITN>
												<catESAD_cu:UITNCode>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:UITNCode>
												<xsl:if test="string(boolean($var305_countryCode)) != 'false'">
													<catESAD_cu:CountryCode>
														<xsl:value-of select="string($var305_countryCode)"/>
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
										<xsl:for-each select="$var281_DeliveryTermsDetails/ns1:PlaceName">
											<catESAD_cu:DeliveryPlace>
												<xsl:value-of select="substring(string(.), '1', '50')"/>
											</catESAD_cu:DeliveryPlace>
										</xsl:for-each>
										<xsl:for-each select="$var281_DeliveryTermsDetails/ns1:DeliveryTermsCode">
											<catESAD_cu:DeliveryTermsStringCode>
												<xsl:value-of select="string(.)"/>
											</catESAD_cu:DeliveryTermsStringCode>
										</xsl:for-each>
										<xsl:for-each select="$var281_DeliveryTermsDetails/ns1:DeliveryKindCode">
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
										<xsl:variable name="var306_GoodsMeasure" select="ns1:GoodsMeasure"/>
										<catESAD_cu:GoodsQuantity>
											<cat_ru:GoodsQuantity>
												<xsl:value-of select="string(number(string($var306_GoodsMeasure)))"/>
											</cat_ru:GoodsQuantity>
											<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
												<cat_ru:MeasureUnitQualifierName>
													<xsl:value-of select="substring(string(.), '1', '13')"/>
												</cat_ru:MeasureUnitQualifierName>
											</xsl:for-each>
											<cat_ru:MeasureUnitQualifierCode>
												<xsl:value-of select="substring(string($var306_GoodsMeasure/@measurementUnitCode), '1', '3')"/>
											</cat_ru:MeasureUnitQualifierCode>
										</catESAD_cu:GoodsQuantity>
									</xsl:for-each>
								</catESAD_cu:ForeignTradeContractDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:GoodsItemGroupDetails">
								<xsl:variable name="var307_GoodsDescriptionText" select="ns1:GoodsDescriptionText"/>
								<catESAD_cu:GoodsGroupDescription>
									<xsl:choose>
										<xsl:when test="string(boolean($var307_GoodsDescriptionText)) != 'false'">
											<xsl:for-each select="$var307_GoodsDescriptionText">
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
										<xsl:variable name="var308_WoodDescriptionDetails" select="ns0:WoodDescriptionDetails"/>
										<xsl:variable name="var309_CommodityDescriptionDetails" select="ns0:CommodityDescriptionDetails"/>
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
													<xsl:value-of select="substring(string(.), '1', '9')"/>
												</catESAD_cu:ManufacturerKPP>
											</xsl:for-each>
											<xsl:for-each select="$var309.1_ManufacturerDetails/ns2:SubjectAddressDetails/ns3:TerritoryCode">
												<catESAD_cu:ManufacturerOKATO>
													<xsl:value-of select="substring(string(.), '1', '11')"/>
												</catESAD_cu:ManufacturerOKATO>
											</xsl:for-each>
											<xsl:for-each select="$var309_CommodityDescriptionDetails/ns1:TradeMarkName">
												<catESAD_cu:TradeMark>
													<xsl:value-of select="substring(string(.), '1', '150')"/>
												</catESAD_cu:TradeMark>
											</xsl:for-each>
											<xsl:for-each select="$var309_CommodityDescriptionDetails/ns1:ProductionPlaceName">
												<catESAD_cu:ProductionPlaceName>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:ProductionPlaceName>
											</xsl:for-each>
											<xsl:for-each select="$var309_CommodityDescriptionDetails/ns3:ProductMarkName">
												<catESAD_cu:GoodsMark>
													<xsl:value-of select="substring(string(.), '1', '50')"/>
												</catESAD_cu:GoodsMark>
											</xsl:for-each>
											<xsl:for-each select="$var309_CommodityDescriptionDetails/ns3:ProductModelName">
												<catESAD_cu:GoodsModel>
													<xsl:value-of select="substring(string(.), '1', '50')"/>
												</catESAD_cu:GoodsModel>
											</xsl:for-each>
											<xsl:for-each select="$var309_CommodityDescriptionDetails/ns3:ProductId">
												<catESAD_cu:GoodsMarking>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:GoodsMarking>
											</xsl:for-each>
											<xsl:for-each select="$var309_CommodityDescriptionDetails/ns1:StandardName">
												<catESAD_cu:GoodsStandard>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:GoodsStandard>
											</xsl:for-each>
											<xsl:for-each select="$var309_CommodityDescriptionDetails/ns3:ProductSortName">
												<catESAD_cu:GoodsSort>
													<xsl:value-of select="string(.)"/>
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
													<xsl:for-each select="ns1:VolumeMeasure">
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
											<xsl:for-each select="$var309_CommodityDescriptionDetails/ns3:ManufactureDate">
												<catESAD_cu:DateIssue>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:DateIssue>
											</xsl:for-each>
											<xsl:for-each select="$var309_CommodityDescriptionDetails/ns3:ProductInstanceId">
												<catESAD_cu:SerialNumber>
													<xsl:value-of select="string(.)"/>
												</catESAD_cu:SerialNumber>
											</xsl:for-each>
											<xsl:for-each select="ns0:GoodsMeasureDetails">
												<xsl:variable name="var310_GoodsMeasure" select="ns1:GoodsMeasure"/>
												<catESAD_cu:GoodsGroupQuantity>
													<catESAD_cu:GoodsQuantity>
														<xsl:value-of select="string(number(string($var310_GoodsMeasure)))"/>
													</catESAD_cu:GoodsQuantity>
													<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
														<catESAD_cu:MeasureUnitQualifierName>
															<xsl:value-of select="string(.)"/>
														</catESAD_cu:MeasureUnitQualifierName>
													</xsl:for-each>
													<catESAD_cu:MeasureUnitQualifierCode>
														<xsl:value-of select="string($var310_GoodsMeasure/@measurementUnitCode)"/>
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
											<xsl:for-each select="ns1:IdentifacationMeansCustomsId">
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
								<xsl:variable name="var311_GoodsDescriptionText" select="ns1:GoodsDescriptionText"/>
								<xsl:variable name="var312_ReferenceLineId" select="ns1:ReferenceLineId"/>
								<catESAD_cu:GoodsSTZ>
									<xsl:variable name="var313_result">
										<xsl:choose>
											<xsl:when test="string(boolean($var312_ReferenceLineId)) != 'false'">
												<xsl:for-each select="$var312_ReferenceLineId">
													<xsl:value-of select="substring(string(.), '1', '5')"/>
												</xsl:for-each>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="'0'"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:variable>
									<catESAD_cu:LineNumber>
										<xsl:value-of select="string(number($var313_result))"/>
									</catESAD_cu:LineNumber>
									<xsl:choose>
										<xsl:when test="string(boolean($var311_GoodsDescriptionText)) != 'false'">
											<xsl:for-each select="$var311_GoodsDescriptionText">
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
										<xsl:variable name="var314_GoodsMeasure" select="ns1:GoodsMeasure"/>
										<catESAD_cu:SupplementaryQuantity>
											<cat_ru:GoodsQuantity>
												<xsl:value-of select="string(number(string($var314_GoodsMeasure)))"/>
											</cat_ru:GoodsQuantity>
											<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
												<cat_ru:MeasureUnitQualifierName>
													<xsl:value-of select="substring(string(.),'1', '13')"/>
												</cat_ru:MeasureUnitQualifierName>
											</xsl:for-each>
											<cat_ru:MeasureUnitQualifierCode>
												<xsl:value-of select="substring(string($var314_GoodsMeasure/@measurementUnitCode), '1', '3')"/>
											</cat_ru:MeasureUnitQualifierCode>
										</catESAD_cu:SupplementaryQuantity>
									</xsl:for-each>
									<xsl:for-each select="ns0:GoodsItemGroupDetails">
										<xsl:variable name="var315_GoodsDescriptionText" select="ns1:GoodsDescriptionText"/>
										<catESAD_cu:GoodsGroupDescription>
											<xsl:choose>
												<xsl:when test="string(boolean($var315_GoodsDescriptionText)) != 'false'">
													<xsl:for-each select="$var315_GoodsDescriptionText">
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
												<xsl:variable name="var316_CommodityDescriptionDetails" select="ns0:CommodityDescriptionDetails"/>
												<xsl:variable name="var317_WoodDescriptionDetails" select="ns0:WoodDescriptionDetails"/>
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
															<xsl:value-of select="substring(string(.), '1', '9')"/>
														</catESAD_cu:ManufacturerKPP>
													</xsl:for-each>
													<xsl:for-each select="$var309.2_ManufacturerDetails/ns2:SubjectAddressDetails/ns3:TerritoryCode">
														<catESAD_cu:ManufacturerOKATO>
															<xsl:value-of select="substring(string(.), '1', '11')"/>
														</catESAD_cu:ManufacturerOKATO>
													</xsl:for-each>
													<xsl:for-each select="$var316_CommodityDescriptionDetails/ns1:TradeMarkName">
														<catESAD_cu:TradeMark>
															<xsl:value-of select="substring(string(.), '1', '150')"/>
														</catESAD_cu:TradeMark>
													</xsl:for-each>
													<xsl:for-each select="$var316_CommodityDescriptionDetails/ns1:ProductionPlaceName">
														<catESAD_cu:ProductionPlaceName>
															<xsl:value-of select="string(.)"/>
														</catESAD_cu:ProductionPlaceName>
													</xsl:for-each>
													<xsl:for-each select="$var316_CommodityDescriptionDetails/ns3:ProductMarkName">
														<catESAD_cu:GoodsMark>
															<xsl:value-of select="substring(string(.), '1', '50')"/>
														</catESAD_cu:GoodsMark>
													</xsl:for-each>
													<xsl:for-each select="$var316_CommodityDescriptionDetails/ns3:ProductModelName">
														<catESAD_cu:GoodsModel>
															<xsl:value-of select="substring(string(.), '1', '50')"/>
														</catESAD_cu:GoodsModel>
													</xsl:for-each>
													<xsl:for-each select="$var316_CommodityDescriptionDetails/ns3:ProductId">
														<catESAD_cu:GoodsMarking>
															<xsl:value-of select="string(.)"/>
														</catESAD_cu:GoodsMarking>
													</xsl:for-each>
													<xsl:for-each select="$var316_CommodityDescriptionDetails/ns1:StandardName">
														<catESAD_cu:GoodsStandard>
															<xsl:value-of select="string(.)"/>
														</catESAD_cu:GoodsStandard>
													</xsl:for-each>
													<xsl:for-each select="$var316_CommodityDescriptionDetails/ns3:ProductSortName">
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
															<xsl:for-each select="ns1:VolumeMeasure">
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
													<xsl:for-each select="$var316_CommodityDescriptionDetails/ns3:ManufactureDate">
														<catESAD_cu:DateIssue>
															<xsl:value-of select="string(.)"/>
														</catESAD_cu:DateIssue>
													</xsl:for-each>
													<xsl:for-each select="$var316_CommodityDescriptionDetails/ns3:ProductInstanceId">
														<catESAD_cu:SerialNumber>
															<xsl:value-of select="string(.)"/>
														</catESAD_cu:SerialNumber>
													</xsl:for-each>
													<xsl:for-each select="ns0:GoodsMeasureDetails">
														<xsl:variable name="var318_GoodsMeasure" select="ns1:GoodsMeasure"/>
														<catESAD_cu:GoodsGroupQuantity>
															<catESAD_cu:GoodsQuantity>
																<xsl:value-of select="string(number(string($var318_GoodsMeasure)))"/>
															</catESAD_cu:GoodsQuantity>
															<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
																<catESAD_cu:MeasureUnitQualifierName>
																	<xsl:value-of select="string(.)"/>
																</catESAD_cu:MeasureUnitQualifierName>
															</xsl:for-each>
															<catESAD_cu:MeasureUnitQualifierCode>
																<xsl:value-of select="string($var318_GoodsMeasure/@measurementUnitCode)"/>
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
							<xsl:for-each select="ns1:GoodsMilitaryIndicator">
								<xsl:variable name="var319_resultof_cast" select="string(.)"/>
								<ESADout_CU:MilitaryProducts>
									<xsl:value-of select="string(((normalize-space($var319_resultof_cast) = 'true') or (normalize-space($var319_resultof_cast) = '1')))"/>
								</ESADout_CU:MilitaryProducts>
							</xsl:for-each>
							<xsl:for-each select="ns0:PresentedDocDetails">
								<xsl:variable name="var320_LicensedGoodsDetails" select="ns0:LicensedGoodsDetails"/>
								<xsl:variable name="var321_DocKindCode" select="ns3:DocKindCode"/>
								<xsl:variable name="var322_DocArchIdDetails" select="ns0:DocArchIdDetails"/>
								<ESADout_CU:ESADout_CUPresentedDocument>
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
											<xsl:when test="string(boolean($var321_DocKindCode)) != 'false'">
												<xsl:for-each select="$var321_DocKindCode">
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
										<xsl:variable name="var323_resultof_cast" select="string(.)"/>
										<xsl:if test="string(((normalize-space($var323_resultof_cast) = 'true') or (normalize-space($var323_resultof_cast) = '1'))) != 'false'">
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
									<xsl:if test="string((boolean($var322_DocArchIdDetails) or boolean($var320_LicensedGoodsDetails))) != 'false'">
										<catESAD_cu:RFG44PresentedDocId>
											<xsl:for-each select="$var322_DocArchIdDetails">
												<catESAD_cu:ElectronicDocumentID>
													<xsl:value-of select="string(ns1:EDocArchId)"/>
												</catESAD_cu:ElectronicDocumentID>
											</xsl:for-each>
											<xsl:for-each select="$var322_DocArchIdDetails/ns1:EArchId">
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
								</ESADout_CU:ESADout_CUPresentedDocument>
							</xsl:for-each>
							<xsl:for-each select="ns0:PrecedingDocDetails">
								<xsl:variable name="var324_PrecedingGoodsDetails" select="ns0:PrecedingGoodsDetails"/>
								<xsl:variable name="var325_CustomsDocIdDetails" select="ns0:CustomsDocIdDetails"/>
								<xsl:variable name="var4_PreliminaryInformationIdDetail" select="ns0:PreliminaryInformationIdDetails"/>
								<xsl:variable name="var5_resultof_exists" select="boolean($var4_PreliminaryInformationIdDetail)"/>
								<ESADout_CU:ESADout_CUPrecedingDocument>
									<xsl:for-each select="ns1:LineId">
										<catESAD_cu:LineNumber>
											<xsl:value-of select="string(number(substring(string(.), '1', '5')))"/>
										</catESAD_cu:LineNumber>
									</xsl:for-each>
									<xsl:for-each select="$var325_CustomsDocIdDetails">
										<catESAD_cu:PrecedingDocumentCustomsCode>
											<xsl:value-of select="string(ns3:CustomsOfficeCode)"/>
										</catESAD_cu:PrecedingDocumentCustomsCode>
									</xsl:for-each>
									<xsl:for-each select="$var325_CustomsDocIdDetails">
										<catESAD_cu:PrecedingDocumentDate>
											<xsl:value-of select="string(ns3:DocCreationDate)"/>
										</catESAD_cu:PrecedingDocumentDate>
									</xsl:for-each>
									<xsl:for-each select="$var325_CustomsDocIdDetails">
										<catESAD_cu:PrecedingDocumentNumber>
											<xsl:value-of select="string(ns1:CustomsDocumentId)"/>
										</catESAD_cu:PrecedingDocumentNumber>
									</xsl:for-each>
									<xsl:for-each select="$var325_CustomsDocIdDetails/ns1:CustomsDocumentOrdinalId">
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
									<xsl:for-each select="$var324_PrecedingGoodsDetails/ns3:CommodityCode">
										<catESAD_cu:PrcDocGoodsTNVEDCode>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:PrcDocGoodsTNVEDCode>
									</xsl:for-each>
									<xsl:for-each select="$var324_PrecedingGoodsDetails/ns3:UnifiedNetMassMeasure">
										<catESAD_cu:NetWeightQuantity>
											<xsl:value-of select="string(number(string(.)))"/>
										</catESAD_cu:NetWeightQuantity>
									</xsl:for-each>
									<xsl:for-each select="$var324_PrecedingGoodsDetails/ns1:CustomsValueAmount">
										<catESAD_cu:CustomsCost>
											<xsl:value-of select="string(number(string(.)))"/>
										</catESAD_cu:CustomsCost>
									</xsl:for-each>
									<xsl:for-each select="$var324_PrecedingGoodsDetails/ns1:PreDeclarationNetMassMeasure">
										<catESAD_cu:NetWeight>
											<xsl:value-of select="string(number(string(.)))"/>
										</catESAD_cu:NetWeight>
									</xsl:for-each>
									<xsl:for-each select="$var324_PrecedingGoodsDetails/ns0:GoodsMeasureDetails">
										<xsl:variable name="var326_GoodsMeasure" select="ns1:GoodsMeasure"/>
										<catESAD_cu:SupplementaryGoodsQuantity>
											<cat_ru:GoodsQuantity>
												<xsl:value-of select="string(number(string($var326_GoodsMeasure)))"/>
											</cat_ru:GoodsQuantity>
											<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
												<cat_ru:MeasureUnitQualifierName>
													<xsl:value-of select="substring(string(.), '1', '13')"/>
												</cat_ru:MeasureUnitQualifierName>
											</xsl:for-each>
											<cat_ru:MeasureUnitQualifierCode>
												<xsl:value-of select="substring(string($var326_GoodsMeasure/@measurementUnitCode), '1', '3')"/>
											</cat_ru:MeasureUnitQualifierCode>
										</catESAD_cu:SupplementaryGoodsQuantity>
									</xsl:for-each>
								</ESADout_CU:ESADout_CUPrecedingDocument>
							</xsl:for-each>
							<xsl:for-each select="ns0:CustomsPaymentDetails">
								<xsl:variable name="var327_EffectiveCustomsRateDetails" select="ns0:EffectiveCustomsRateDetails"/>
								<xsl:variable name="var328_CAPaymentNAmount" select="ns1:CAPaymentNAmount"/>
								<ESADout_CU:ESADout_CUCustomsPaymentCalculation>
									<catESAD_cu:PaymentModeCode>
										<xsl:value-of select="string(ns1:CustomsTaxModeCode)"/>
									</catESAD_cu:PaymentModeCode>
									<xsl:for-each select="$var328_CAPaymentNAmount">
										<catESAD_cu:PaymentAmount>
											<xsl:value-of select="string(number(string(.)))"/>
										</catESAD_cu:PaymentAmount>
									</xsl:for-each>
									<xsl:for-each select="$var328_CAPaymentNAmount">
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
									<xsl:for-each select="$var327_EffectiveCustomsRateDetails">
										<catESAD_cu:Rate>
											<xsl:value-of select="string(number(string(ns1:DutyTaxFeeRateValue)))"/>
										</catESAD_cu:Rate>
									</xsl:for-each>
									<xsl:for-each select="$var327_EffectiveCustomsRateDetails/ns1:DutyTaxFeeRateKindCode">
										<catESAD_cu:RateTypeCode>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:RateTypeCode>
									</xsl:for-each>
									<xsl:for-each select="$var327_EffectiveCustomsRateDetails/ns3:UnifiedCurrencyN3Code">
										<catESAD_cu:RateCurrencyCode>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:RateCurrencyCode>
									</xsl:for-each>
									<xsl:for-each select="$var327_EffectiveCustomsRateDetails/ns3:UnifiedMeasurementUnitCode">
										<catESAD_cu:RateTNVEDQualifierCode>
											<xsl:value-of select="substring(string(.), '1', '3')"/>
										</catESAD_cu:RateTNVEDQualifierCode>
									</xsl:for-each>
									<xsl:for-each select="$var327_EffectiveCustomsRateDetails/ns1:WeightRatioNumber">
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
									<xsl:for-each select="$var327_EffectiveCustomsRateDetails/ns3:DayQuantity">
										<catESAD_cu:NumberDays>
											<xsl:value-of select="string(number(substring(string(floor(number(string(.)))), '1', '4')))"/>
										</catESAD_cu:NumberDays>
									</xsl:for-each>
									<xsl:for-each select="$var327_EffectiveCustomsRateDetails/ns1:StageQuantity">
										<catESAD_cu:NumberStages>
											<xsl:value-of select="string(number(substring(string(floor(number(string(.)))), '1', '3')))"/>
										</catESAD_cu:NumberStages>
									</xsl:for-each>
									<xsl:for-each select="$var327_EffectiveCustomsRateDetails/ns3:MonthQuantity">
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
								</ESADout_CU:ESADout_CUCustomsPaymentCalculation>
							</xsl:for-each>
							<xsl:for-each select="ns0:GoodsItemProcessingDetails">
								<xsl:variable name="var329_ProcessingProductDetails" select="ns0:ProcessingProductDetails"/>
								<ESADout_CU:ESADout_CUCustomsConditions>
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
										<xsl:variable name="var353_cur" select="."/>
										<xsl:variable name="var330_UnifiedCountryCode" select="ns3:UnifiedCountryCode"/>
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
											<xsl:variable name="var331_result">
												<xsl:for-each select="$var330_UnifiedCountryCode">
													<xsl:choose>
														<xsl:when test="string((string(.) = 'RU')) != 'false'">
															<xsl:choose>
																<xsl:when test="string(boolean($var353_cur/ns3:BusinessEntityId)) != 'false'">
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
											<xsl:variable name="var332_result">
												<xsl:for-each select="$var330_UnifiedCountryCode">
													<xsl:choose>
														<xsl:when test="string((string(.) = 'RU')) != 'false'">
															<xsl:choose>
																<xsl:when test="string(boolean($var353_cur/ns3:TaxpayerId)) != 'false'">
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
											<xsl:variable name="var333_result">
												<xsl:for-each select="$var330_UnifiedCountryCode">
													<xsl:choose>
														<xsl:when test="string((string(.) = 'RU')) != 'false'">
															<xsl:choose>
																<xsl:when test="string(boolean($var353_cur/ns3:TaxRegistrationReasonCode)) != 'false'">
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
											<xsl:if test="string(((boolean(string($var331_result)) or boolean(string($var332_result))) or boolean(string($var333_result)))) != 'false'">
												<cat_ru:RFOrganizationFeatures>
													<xsl:for-each select="$var330_UnifiedCountryCode">
														<xsl:variable name="var334_resultof_equal" select="(string(.) = 'RU')"/>
														<xsl:if test="string(((string($var334_resultof_equal) != 'false') and boolean($var353_cur/ns3:BusinessEntityId))) != 'false'">
															<xsl:variable name="var335_result">
																<xsl:if test="string((string($var334_resultof_equal) != 'false')) != 'false'">
																	<xsl:for-each select="$var353_cur/ns3:BusinessEntityId">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:if>
															</xsl:variable>
															<cat_ru:OGRN>
																<xsl:value-of select="substring($var335_result, '1', '15')"/>
															</cat_ru:OGRN>
														</xsl:if>
													</xsl:for-each>
													<xsl:for-each select="$var330_UnifiedCountryCode">
														<xsl:variable name="var336_resultof_equal" select="(string(.) = 'RU')"/>
														<xsl:if test="string(((string($var336_resultof_equal) != 'false') and boolean($var353_cur/ns3:TaxpayerId))) != 'false'">
															<xsl:variable name="var337_result">
																<xsl:if test="string((string($var336_resultof_equal) != 'false')) != 'false'">
																	<xsl:for-each select="$var353_cur/ns3:TaxpayerId">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:if>
															</xsl:variable>
															<cat_ru:INN>
																<xsl:value-of select="substring($var337_result, '1', '12')"/>
															</cat_ru:INN>
														</xsl:if>
													</xsl:for-each>
													<xsl:for-each select="$var330_UnifiedCountryCode">
														<xsl:variable name="var338_resultof_equal" select="(string(.) = 'RU')"/>
														<xsl:if test="string(((string($var338_resultof_equal) != 'false') and boolean($var353_cur/ns3:TaxRegistrationReasonCode))) != 'false'">
															<xsl:variable name="var339_result">
																<xsl:if test="string((string($var338_resultof_equal) != 'false')) != 'false'">
																	<xsl:for-each select="$var353_cur/ns3:TaxRegistrationReasonCode">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:if>
															</xsl:variable>
															<cat_ru:KPP>
																<xsl:value-of select="substring($var339_result, '1', '9')"/>
															</cat_ru:KPP>
														</xsl:if>
													</xsl:for-each>
												</cat_ru:RFOrganizationFeatures>
											</xsl:if>
											<xsl:for-each select="$var330_UnifiedCountryCode">
												<xsl:variable name="var340_resultof_equal" select="(string(.) = 'KZ')"/>
												<xsl:if test="string(((string($var340_resultof_equal) != 'false') and boolean($var353_cur/ns3:TaxpayerId))) != 'false'">
													<xsl:variable name="var341_result">
														<xsl:if test="string((string($var340_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var353_cur/ns3:TaxpayerId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:RKOrganizationFeatures>
														<cat_ru:BIN>
															<xsl:value-of select="substring($var341_result, '1', '12')"/>
														</cat_ru:BIN>
													</cat_ru:RKOrganizationFeatures>
												</xsl:if>
											</xsl:for-each>
											<xsl:for-each select="$var330_UnifiedCountryCode">
												<xsl:variable name="var342_resultof_equal" select="(string(.) = 'BY')"/>
												<xsl:if test="string(((string($var342_resultof_equal) != 'false') and boolean($var353_cur/ns3:TaxpayerId))) != 'false'">
													<xsl:variable name="var343_result">
														<xsl:if test="string((string($var342_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var353_cur/ns3:TaxpayerId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:RBOrganizationFeatures>
														<cat_ru:UNP>
															<xsl:value-of select="substring($var343_result, '1', '9')"/>
														</cat_ru:UNP>
													</cat_ru:RBOrganizationFeatures>
												</xsl:if>
											</xsl:for-each>
											<xsl:for-each select="$var330_UnifiedCountryCode">
												<xsl:variable name="var344_resultof_equal" select="(string(.) = 'AM')"/>
												<xsl:if test="string(((string($var344_resultof_equal) != 'false') and boolean($var353_cur/ns3:TaxpayerId))) != 'false'">
													<xsl:variable name="var345_result">
														<xsl:if test="string((string($var344_resultof_equal) != 'false')) != 'false'">
															<xsl:for-each select="$var353_cur/ns3:TaxpayerId">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:variable>
													<cat_ru:RAOrganizationFeatures>
														<cat_ru:UNN>
															<xsl:value-of select="substring($var345_result, '1', '8')"/>
														</cat_ru:UNN>
													</cat_ru:RAOrganizationFeatures>
												</xsl:if>
											</xsl:for-each>
											<xsl:variable name="var346_result">
												<xsl:for-each select="$var330_UnifiedCountryCode">
													<xsl:choose>
														<xsl:when test="string((string(.) = 'KG')) != 'false'">
															<xsl:choose>
																<xsl:when test="string(boolean($var353_cur/ns3:BusinessEntityId)) != 'false'">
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
											<xsl:variable name="var347_result">
												<xsl:for-each select="$var330_UnifiedCountryCode">
													<xsl:choose>
														<xsl:when test="string((string(.) = 'KG')) != 'false'">
															<xsl:choose>
																<xsl:when test="string(boolean($var353_cur/ns3:TaxpayerId)) != 'false'">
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
											<xsl:if test="string((boolean(string($var346_result)) or boolean(string($var347_result)))) != 'false'">
												<cat_ru:KGOrganizationFeatures>
													<xsl:for-each select="$var330_UnifiedCountryCode">
														<xsl:variable name="var348_resultof_equal" select="(string(.) = 'KG')"/>
														<xsl:if test="string(((string($var348_resultof_equal) != 'false') and boolean($var353_cur/ns3:TaxpayerId))) != 'false'">
															<xsl:variable name="var349_result">
																<xsl:if test="string((string($var348_resultof_equal) != 'false')) != 'false'">
																	<xsl:for-each select="$var353_cur/ns3:TaxpayerId">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:if>
															</xsl:variable>
															<cat_ru:KGINN>
																<xsl:value-of select="substring($var349_result, '1', '14')"/>
															</cat_ru:KGINN>
														</xsl:if>
													</xsl:for-each>
													<xsl:for-each select="$var330_UnifiedCountryCode">
														<xsl:variable name="var350_resultof_equal" select="(string(.) = 'KG')"/>
														<xsl:if test="string(((string($var350_resultof_equal) != 'false') and boolean($var353_cur/ns3:BusinessEntityId))) != 'false'">
															<xsl:variable name="var351_result">
																<xsl:if test="string((string($var350_resultof_equal) != 'false')) != 'false'">
																	<xsl:for-each select="$var353_cur/ns3:BusinessEntityId">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:if>
															</xsl:variable>
															<cat_ru:KGOKPO>
																<xsl:value-of select="substring($var351_result, '1', '8')"/>
															</cat_ru:KGOKPO>
														</xsl:if>
													</xsl:for-each>
												</cat_ru:KGOrganizationFeatures>
											</xsl:if>
											<xsl:for-each select="$var330_UnifiedCountryCode">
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
												<xsl:variable name="var352_countryCode" select="@countryCode"/>
												<RUScat_ru:UITN>
													<RUScat_ru:UITNCode>
														<xsl:value-of select="string(.)"/>
													</RUScat_ru:UITNCode>
													<xsl:if test="string(boolean($var352_countryCode)) != 'false'">
														<RUScat_ru:CountryCode>
															<xsl:value-of select="string($var352_countryCode)"/>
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
									<xsl:for-each select="$var329_ProcessingProductDetails[(string(ns1:ProcessingProductKindCode) = string('1'))]">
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
												<xsl:variable name="var354_GoodsMeasure" select="ns1:GoodsMeasure"/>
												<catESAD_cu:ProcessingGoodsQuantity>
													<cat_ru:GoodsQuantity>
														<xsl:value-of select="string(number(string($var354_GoodsMeasure)))"/>
													</cat_ru:GoodsQuantity>
													<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
														<cat_ru:MeasureUnitQualifierName>
															<xsl:value-of select="substring(string(.), '1', '13')"/>
														</cat_ru:MeasureUnitQualifierName>
													</xsl:for-each>
													<cat_ru:MeasureUnitQualifierCode>
														<xsl:value-of select="substring(string($var354_GoodsMeasure/@measurementUnitCode), '1', '3')"/>
													</cat_ru:MeasureUnitQualifierCode>
												</catESAD_cu:ProcessingGoodsQuantity>
											</xsl:for-each>
										</RUDECLcat:ProcessingProduct>
									</xsl:for-each>
									<xsl:variable name="var355_result">
										<xsl:for-each select="$var329_ProcessingProductDetails">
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
									<xsl:if test="string(not(boolean(string($var355_result)))) != 'false'">
										<RUDECLcat:ProcessingProduct>
											<catESAD_cu:GoodsDescription>не указано</catESAD_cu:GoodsDescription>
										</RUDECLcat:ProcessingProduct>
									</xsl:if>
									<xsl:for-each select="$var329_ProcessingProductDetails[(string(ns1:ProcessingProductKindCode) = string('3'))]">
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
												<xsl:variable name="var356_GoodsMeasure" select="ns1:GoodsMeasure"/>
												<catESAD_cu:ProcessingGoodsQuantity>
													<cat_ru:GoodsQuantity>
														<xsl:value-of select="string(number(string($var356_GoodsMeasure)))"/>
													</cat_ru:GoodsQuantity>
													<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
														<cat_ru:MeasureUnitQualifierName>
															<xsl:value-of select="substring(string(.), '1', '13')"/>
														</cat_ru:MeasureUnitQualifierName>
													</xsl:for-each>
													<cat_ru:MeasureUnitQualifierCode>
														<xsl:value-of select="substring(string($var356_GoodsMeasure/@measurementUnitCode), '1', '3')"/>
													</cat_ru:MeasureUnitQualifierCode>
												</catESAD_cu:ProcessingGoodsQuantity>
											</xsl:for-each>
										</RUDECLcat:WasteProducts>
									</xsl:for-each>
									<xsl:for-each select="$var329_ProcessingProductDetails[(string(ns1:ProcessingProductKindCode) = string('2'))]">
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
												<xsl:variable name="var357_GoodsMeasure" select="ns1:GoodsMeasure"/>
												<catESAD_cu:ProcessingGoodsQuantity>
													<cat_ru:GoodsQuantity>
														<xsl:value-of select="string(number(string($var357_GoodsMeasure)))"/>
													</cat_ru:GoodsQuantity>
													<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
														<cat_ru:MeasureUnitQualifierName>
															<xsl:value-of select="substring(string(.), '1', '13')"/>
														</cat_ru:MeasureUnitQualifierName>
													</xsl:for-each>
													<cat_ru:MeasureUnitQualifierCode>
														<xsl:value-of select="substring(string($var357_GoodsMeasure/@measurementUnitCode), '1', '3')"/>
													</cat_ru:MeasureUnitQualifierCode>
												</catESAD_cu:ProcessingGoodsQuantity>
											</xsl:for-each>
										</RUDECLcat:Heels>
									</xsl:for-each>
								</ESADout_CU:ESADout_CUCustomsConditions>
							</xsl:for-each>
							<xsl:for-each select="ns0:GoodsMeasureDetails">
								<xsl:variable name="var358_GoodsMeasure" select="ns1:GoodsMeasure"/>
								<ESADout_CU:SupplementaryGoodsQuantity>
									<cat_ru:GoodsQuantity>
										<xsl:value-of select="string(number(string($var358_GoodsMeasure)))"/>
									</cat_ru:GoodsQuantity>
									<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
										<cat_ru:MeasureUnitQualifierName>
											<xsl:value-of select="substring(string(.), '1', '13')"/>
										</cat_ru:MeasureUnitQualifierName>
									</xsl:for-each>
									<cat_ru:MeasureUnitQualifierCode>
										<xsl:value-of select="substring(string($var358_GoodsMeasure/@measurementUnitCode),'1', '3')"/>
									</cat_ru:MeasureUnitQualifierCode>
								</ESADout_CU:SupplementaryGoodsQuantity>
							</xsl:for-each>
							<xsl:for-each select="ns0:AddGoodsMeasureDetails">
								<xsl:variable name="var359_GoodsMeasure" select="ns1:GoodsMeasure"/>
								<ESADout_CU:SupplementaryGoodsQuantity1>
									<cat_ru:GoodsQuantity>
										<xsl:value-of select="string(number(string($var359_GoodsMeasure)))"/>
									</cat_ru:GoodsQuantity>
									<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
										<cat_ru:MeasureUnitQualifierName>
											<xsl:value-of select="substring(string(.), '1', '13')"/>
										</cat_ru:MeasureUnitQualifierName>
									</xsl:for-each>
									<cat_ru:MeasureUnitQualifierCode>
										<xsl:value-of select="substring(string($var359_GoodsMeasure/@measurementUnitCode),'1', '3')"/>
									</cat_ru:MeasureUnitQualifierCode>
								</ESADout_CU:SupplementaryGoodsQuantity1>
							</xsl:for-each>
							<xsl:for-each select="ns0:CargoPackagePalletDetails">
								<ESADout_CU:ESADGoodsPackaging>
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
								</ESADout_CU:ESADGoodsPackaging>
							</xsl:for-each>
							<xsl:for-each select="ns0:QuotaDetails">
								<ESADout_CU:ESADGoodsQuota>
									<xsl:for-each select="ns0:QuotaMeasureReminderDetails">
										<xsl:variable name="var360_MeasureUnitAbbreviationCode" select="ns1:MeasureUnitAbbreviationCode"/>
										<xsl:variable name="var361_GoodsMeasure" select="ns1:GoodsMeasure"/>
										<catESAD_cu:ESADProductQuantityQuota>
											<cat_ru:GoodsQuantity>
												<xsl:value-of select="string(number(string($var361_GoodsMeasure)))"/>
											</cat_ru:GoodsQuantity>
											<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
												<cat_ru:MeasureUnitQualifierName>
													<xsl:value-of select="substring(string(.), '1', '13')"/>
												</cat_ru:MeasureUnitQualifierName>
											</xsl:for-each>
											<cat_ru:MeasureUnitQualifierCode>
												<xsl:value-of select="substring(string($var361_GoodsMeasure/@measurementUnitCode), '1', '3')"/>
											</cat_ru:MeasureUnitQualifierCode>
										</catESAD_cu:ESADProductQuantityQuota>
									</xsl:for-each>
									<xsl:for-each select="ns1:QuotaRemainderAmount">
										<catESAD_cu:ESADCurrencyQuota>
											<catESAD_cu:QuotaCurrencyQuantity>
												<xsl:value-of select="string(number(string(.)))"/>
											</catESAD_cu:QuotaCurrencyQuantity>
											<catESAD_cu:QuotaCurrencyCode>
												<xsl:value-of select="string(@currencyCode)"/>
											</catESAD_cu:QuotaCurrencyCode>
										</catESAD_cu:ESADCurrencyQuota>
									</xsl:for-each>
									<xsl:for-each select="ns0:QuotaWriteOffMeasureDetails">
										<xsl:variable name="var362_GoodsMeasure" select="ns1:GoodsMeasure"/>
										<catESAD_cu:SupplementaryGoodsQuantity>
											<cat_ru:GoodsQuantity>
												<xsl:value-of select="string(number(string($var362_GoodsMeasure)))"/>
											</cat_ru:GoodsQuantity>
											<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
												<cat_ru:MeasureUnitQualifierName>
													<xsl:value-of select="substring(string(.), '1', '13')"/>
												</cat_ru:MeasureUnitQualifierName>
											</xsl:for-each>
											<cat_ru:MeasureUnitQualifierCode>
												<xsl:value-of select="substring(string($var362_GoodsMeasure/@measurementUnitCode), '1', '3')"/>
											</cat_ru:MeasureUnitQualifierCode>
										</catESAD_cu:SupplementaryGoodsQuantity>
									</xsl:for-each>
								</ESADout_CU:ESADGoodsQuota>
							</xsl:for-each>
							<xsl:for-each select="ns0:ContainerListDetails">
								<ESADout_CU:ESADContainer>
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
								</ESADout_CU:ESADContainer>
							</xsl:for-each>
							<xsl:for-each select="ns0:CustomsProcedureDetails">
								<ESADout_CU:ESADCustomsProcedure>
									<catESAD_cu:MainCustomsModeCode>
										<xsl:value-of select="string(ns1:CustomsProcedureCode)"/>
									</catESAD_cu:MainCustomsModeCode>
									<catESAD_cu:PrecedingCustomsModeCode>
										<xsl:value-of select="string(ns1:PreviousCustomsProcedureModeCode)"/>
									</catESAD_cu:PrecedingCustomsModeCode>
									<catESAD_cu:GoodsTransferFeature>
										<xsl:value-of select="string(ns1:GoodsMoveFeatureCode)"/>
									</catESAD_cu:GoodsTransferFeature>
								</ESADout_CU:ESADCustomsProcedure>
							</xsl:for-each>
							<xsl:for-each select="ns0:ExciseStampDetails">
								<ESADout_CU:ESADExcise>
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
								</ESADout_CU:ESADExcise>
							</xsl:for-each>
							<xsl:for-each select="$var280_ElectricPowerTransferDetails/ns1:ImportElectricPowerMeasure">
								<ESADout_CU:ElectricalEnergReceived>
									<catESAD_cu:ElectricalEnergyQuantity>
										<xsl:value-of select="string(number(string(.)))"/>
									</catESAD_cu:ElectricalEnergyQuantity>
									<catESAD_cu:QualifierCode>
										<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
									</catESAD_cu:QualifierCode>
								</ESADout_CU:ElectricalEnergReceived>
							</xsl:for-each>
							<xsl:for-each select="$var280_ElectricPowerTransferDetails/ns1:ExportElectricPowerMeasure">
								<ESADout_CU:ElectricalEnergGiven>
									<catESAD_cu:ElectricalEnergyQuantity>
										<xsl:value-of select="string(number(string(.)))"/>
									</catESAD_cu:ElectricalEnergyQuantity>
									<catESAD_cu:QualifierCode>
										<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
									</catESAD_cu:QualifierCode>
								</ESADout_CU:ElectricalEnergGiven>
							</xsl:for-each>
							<xsl:for-each select="ns0:DTAutomobileDetails">
								<xsl:variable name="var363_VehicleModelDetails" select="ns0:VehicleModelDetails"/>
								<ESADout_CU:GoodsAutomobile>
									<xsl:for-each select="$var363_VehicleModelDetails/ns1:VehicleModelName">
										<catESAD_cu:Model>
											<xsl:value-of select="substring(string(.), '1', '100')"/>
										</catESAD_cu:Model>
									</xsl:for-each>
									<xsl:for-each select="$var363_VehicleModelDetails/ns3:VehicleMakeName">
										<catESAD_cu:Mark>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:Mark>
									</xsl:for-each>
									<xsl:for-each select="$var363_VehicleModelDetails/ns3:VehicleMakeCode">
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
								</ESADout_CU:GoodsAutomobile>
							</xsl:for-each>
							<xsl:for-each select="ns0:GoodsControlMeasureDetails">
								<xsl:variable name="var364_GoodsMeasure" select="ns1:GoodsMeasure"/>
								<ESADout_CU:RBSupplementaryGoodsQuantity>
									<cat_ru:GoodsQuantity>
										<xsl:value-of select="string(number(string($var364_GoodsMeasure)))"/>
									</cat_ru:GoodsQuantity>
									<xsl:for-each select="ns1:MeasureUnitAbbreviationCode">
										<cat_ru:MeasureUnitQualifierName>
											<xsl:value-of select="substring(string(.), '1', '13')"/>
										</cat_ru:MeasureUnitQualifierName>
									</xsl:for-each>
									<cat_ru:MeasureUnitQualifierCode>
										<xsl:value-of select="substring(string($var364_GoodsMeasure/@measurementUnitCode), '1', '3')"/>
									</cat_ru:MeasureUnitQualifierCode>
								</ESADout_CU:RBSupplementaryGoodsQuantity>
							</xsl:for-each>
							<xsl:for-each select="ns1:TotalGrossMassMeasure">
								<ESADout_CU:TotalGrossMassMeasure>
									<cat_ru:GoodsQuantity>
										<xsl:value-of select="string(number(string(.)))"/>
									</cat_ru:GoodsQuantity>
									<cat_ru:MeasureUnitQualifierCode>
										<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
									</cat_ru:MeasureUnitQualifierCode>
								</ESADout_CU:TotalGrossMassMeasure>
							</xsl:for-each>
							<xsl:for-each select="ns1:TotalNetMassMeasure">
								<ESADout_CU:TotalNetMassMeasure>
									<cat_ru:GoodsQuantity>
										<xsl:value-of select="string(number(string(.)))"/>
									</cat_ru:GoodsQuantity>
									<cat_ru:MeasureUnitQualifierCode>
										<xsl:value-of select="substring(string(@measurementUnitCode), '1', '3')"/>
									</cat_ru:MeasureUnitQualifierCode>
								</ESADout_CU:TotalNetMassMeasure>
							</xsl:for-each>
							<xsl:for-each select="ns0:InvestmentGoodsIdDetails">
								<ESADout_CU:InvestmentGoodsIdDetails>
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
								</ESADout_CU:InvestmentGoodsIdDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:DestinationCountryDetails">
								<ESADout_CU:DestinationCountryDetails>
									<catESAD_cu:CountryCode>
										<xsl:value-of select="string(ns1:CACountryCode)"/>
									</catESAD_cu:CountryCode>
									<catESAD_cu:CountryName>
										<xsl:value-of select="string(ns1:ShortCountryName)"/>
									</catESAD_cu:CountryName>
									<catESAD_cu:RBCountryCode>
										<xsl:value-of select="string(ns3:TerritoryCode)"/>
									</catESAD_cu:RBCountryCode>
								</ESADout_CU:DestinationCountryDetails>
							</xsl:for-each>
						</ESADout_CU:ESADout_CUGoods>
					</xsl:for-each>
					<xsl:if test="string((boolean($var9_FactPaymentDetails) or boolean($var10_DefferedPaymentDetails))) != 'false'">
						<ESADout_CU:ESADout_CUPayments>
							<xsl:for-each select="$var9_FactPaymentDetails">
								<xsl:variable name="var391_cur" select="."/>
								<xsl:variable name="var365_PaymentDocDetails" select="ns0:PaymentDocDetails"/>
								<xsl:variable name="var366_CAPaymentNAmount" select="ns1:CAPaymentNAmount"/>
								<xsl:variable name="var367_resultof_cast" select="string($var366_CAPaymentNAmount/@currencyCode)"/>
								<xsl:variable name="var368_resultof_cast" select="$var367_resultof_cast"/>
								<xsl:variable name="var369_resultof_equal" select="($var368_resultof_cast = '974')"/>
								<xsl:variable name="var370_resultof_equal" select="($var368_resultof_cast = '398')"/>
								<ESADout_CU:ESADout_CUCustomsPayment>
									<catESAD_cu:PaymentModeCode>
										<xsl:value-of select="string(ns1:CustomsTaxModeCode)"/>
									</catESAD_cu:PaymentModeCode>
									<catESAD_cu:PaymentAmount>
										<xsl:value-of select="string(number(string($var366_CAPaymentNAmount)))"/>
									</catESAD_cu:PaymentAmount>
									<catESAD_cu:PaymentCurrencyCode>
										<xsl:value-of select="$var367_resultof_cast"/>
									</catESAD_cu:PaymentCurrencyCode>
									<xsl:for-each select="ns1:ExchangeRate">
										<catESAD_cu:CurrencyRate>
											<xsl:value-of select="string(number(substring(string(number(string(.))), '1', '11')))"/>
										</catESAD_cu:CurrencyRate>
									</xsl:for-each>
									<xsl:for-each select="ns1:CustomsTaxPaymentMethodCode">
										<ESADout_CU:PaymentWayCode>
											<xsl:value-of select="string(.)"/>
										</ESADout_CU:PaymentWayCode>
									</xsl:for-each>
									<xsl:for-each select="$var365_PaymentDocDetails">
										<ESADout_CU:PaymentDocument>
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
											<xsl:for-each select="$var391_cur/ns1:PaymentDate">
												<ESADout_CU:PaymentDate>
													<xsl:value-of select="string(.)"/>
												</ESADout_CU:PaymentDate>
											</xsl:for-each>
											<xsl:for-each select="ns3:DocKindCode">
												<ESADout_CU:DocumentModeCode>
													<xsl:value-of select="string(.)"/>
												</ESADout_CU:DocumentModeCode>
											</xsl:for-each>
										</ESADout_CU:PaymentDocument>
										<xsl:for-each select="ns1:CAUniqueCustomsNumberId">
											<xsl:variable name="var30_countryCode" select="@countryCode"/>
											<ESADout_CU:UITN>
												<RUScat_ru:UITNCode>
													<xsl:value-of select="string(.)"/>
												</RUScat_ru:UITNCode>
												<xsl:if test="string(boolean($var30_countryCode)) != 'false'">
													<RUScat_ru:CountryCode>
														<xsl:value-of select="string($var30_countryCode)"/>
													</RUScat_ru:CountryCode>
												</xsl:if>
											</ESADout_CU:UITN>
										</xsl:for-each>
									</xsl:for-each>
									<xsl:variable name="var373_result">
										<xsl:choose>
											<xsl:when test="string((string($var370_resultof_equal) != 'false')) != 'false'">
												<xsl:variable name="var371_result">
													<xsl:for-each select="$var365_PaymentDocDetails">
														<xsl:choose>
															<xsl:when test="string(boolean(ns3:TaxpayerId)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var371_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="false()"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:variable>
									<xsl:variable name="var374_result">
										<xsl:choose>
											<xsl:when test="string((string($var370_resultof_equal) != 'false')) != 'false'">
												<xsl:variable name="var372_result">
													<xsl:for-each select="$var365_PaymentDocDetails">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:PersonId)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var372_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="false()"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:variable>
									<xsl:if test="string(((string($var373_result) != 'false') or (string($var374_result) != 'false'))) != 'false'">
										<ESADout_CU:RKOrganizationFeatures>
											<xsl:variable name="var377_result">
												<xsl:choose>
													<xsl:when test="string((string($var370_resultof_equal) != 'false')) != 'false'">
														<xsl:variable name="var375_result">
															<xsl:for-each select="$var365_PaymentDocDetails">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns3:TaxpayerId)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:value-of select="boolean(string($var375_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="false()"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:variable>
											<xsl:if test="string((string($var377_result) != 'false')) != 'false'">
												<xsl:variable name="var376_result">
													<xsl:if test="string((string($var370_resultof_equal) != 'false')) != 'false'">
														<xsl:for-each select="$var365_PaymentDocDetails/ns3:TaxpayerId">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:if>
												</xsl:variable>
												<cat_ru:BIN>
													<xsl:value-of select="substring($var376_result, '1', '12')"/>
												</cat_ru:BIN>
											</xsl:if>
											<xsl:variable name="var380_result">
												<xsl:choose>
													<xsl:when test="string((string($var370_resultof_equal) != 'false')) != 'false'">
														<xsl:variable name="var378_result">
															<xsl:for-each select="$var365_PaymentDocDetails">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:PersonId)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:value-of select="boolean(string($var378_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="false()"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:variable>
											<xsl:if test="string((string($var380_result) != 'false')) != 'false'">
												<xsl:variable name="var379_result">
													<xsl:if test="string((string($var370_resultof_equal) != 'false')) != 'false'">
														<xsl:for-each select="$var365_PaymentDocDetails/ns1:PersonId">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:if>
												</xsl:variable>
												<cat_ru:IIN>
													<xsl:value-of select="substring($var379_result, '1', '12')"/>
												</cat_ru:IIN>
											</xsl:if>
										</ESADout_CU:RKOrganizationFeatures>
									</xsl:if>
									<xsl:variable name="var383_result">
										<xsl:choose>
											<xsl:when test="string((string($var369_resultof_equal) != 'false')) != 'false'">
												<xsl:variable name="var381_result">
													<xsl:for-each select="$var365_PaymentDocDetails">
														<xsl:choose>
															<xsl:when test="string(boolean(ns3:TaxpayerId)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var381_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="false()"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:variable>
									<xsl:variable name="var384_result">
										<xsl:choose>
											<xsl:when test="string((string($var369_resultof_equal) != 'false')) != 'false'">
												<xsl:variable name="var382_result">
													<xsl:for-each select="$var365_PaymentDocDetails">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:PersonId)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var382_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="false()"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:variable>
									<xsl:if test="string(((string($var383_result) != 'false') or (string($var384_result) != 'false'))) != 'false'">
										<ESADout_CU:RBOrganizationFeatures>
											<xsl:variable name="var387_result">
												<xsl:choose>
													<xsl:when test="string((string($var369_resultof_equal) != 'false')) != 'false'">
														<xsl:variable name="var385_result">
															<xsl:for-each select="$var365_PaymentDocDetails">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns3:TaxpayerId)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:value-of select="boolean(string($var385_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="false()"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:variable>
											<xsl:if test="string((string($var387_result) != 'false')) != 'false'">
												<xsl:variable name="var386_result">
													<xsl:if test="string((string($var369_resultof_equal) != 'false')) != 'false'">
														<xsl:for-each select="$var365_PaymentDocDetails/ns3:TaxpayerId">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:if>
												</xsl:variable>
												<cat_ru:UNP>
													<xsl:value-of select="substring($var386_result, '1', '9')"/>
												</cat_ru:UNP>
											</xsl:if>
											<xsl:variable name="var390_result">
												<xsl:choose>
													<xsl:when test="string((string($var369_resultof_equal) != 'false')) != 'false'">
														<xsl:variable name="var388_result">
															<xsl:for-each select="$var365_PaymentDocDetails">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:PersonId)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:value-of select="boolean(string($var388_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="false()"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:variable>
											<xsl:if test="string((string($var390_result) != 'false')) != 'false'">
												<xsl:variable name="var389_result">
													<xsl:if test="string((string($var369_resultof_equal) != 'false')) != 'false'">
														<xsl:for-each select="$var365_PaymentDocDetails/ns1:PersonId">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:if>
												</xsl:variable>
												<cat_ru:RBIdentificationNumber>
													<xsl:value-of select="substring($var389_result, '1', '14')"/>
												</cat_ru:RBIdentificationNumber>
											</xsl:if>
										</ESADout_CU:RBOrganizationFeatures>
									</xsl:if>
									<xsl:for-each select="$var365_PaymentDocDetails/ns2:IdentityDocV3Details">
										<ESADout_CU:IdentityCard>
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
										</ESADout_CU:IdentityCard>
									</xsl:for-each>
								</ESADout_CU:ESADout_CUCustomsPayment>
							</xsl:for-each>
							<xsl:for-each select="$var10_DefferedPaymentDetails">
								<ESADout_CU:CUDelayPayments>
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
								</ESADout_CU:CUDelayPayments>
							</xsl:for-each>
						</ESADout_CU:ESADout_CUPayments>
					</xsl:if>
					<xsl:for-each select="$var2_DeclarationGoodsShipmentDetail/ns0:PaymentGuaranteeDetails">
						<ESADout_CU:Guarantee>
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
						</ESADout_CU:Guarantee>
					</xsl:for-each>
					<xsl:for-each select="$var2_DeclarationGoodsShipmentDetail/ns0:TransitGuaranteeDetails">
						<ESADout_CU:TDGuarantee>
							<catESAD_cu:MeasureCode>
								<xsl:value-of select="string(ns1:TransitGuaranteeMeasureCode)"/>
							</catESAD_cu:MeasureCode>
							<xsl:for-each select="ns0:GuaranteeCertificateIdDetails">
								<catESAD_cu:GuaranteeCertificateIdDetails>
									<cat_ru:CustomsCode>
										<xsl:value-of select="string(ns3:CustomsOfficeCode)"/>
									</cat_ru:CustomsCode>
									<cat_ru:RegistrationDate>
										<xsl:value-of select="string(ns3:DocCreationDate)"/>
									</cat_ru:RegistrationDate>
									<cat_ru:GTDNumber>
										<xsl:value-of select="string(ns1:CustomsDocumentId)"/>
									</cat_ru:GTDNumber>
								</catESAD_cu:GuaranteeCertificateIdDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:TransitGuaranteeDocDetails">
								<catESAD_cu:TransitGuaranteeDocDetails>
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
								</catESAD_cu:TransitGuaranteeDocDetails>
							</xsl:for-each>
							<xsl:for-each select="ns1:NationalGuaranteeCode">
								<catESAD_cu:NationalGuaranteeCode>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:NationalGuaranteeCode>
							</xsl:for-each>
							<xsl:for-each select="ns1:NonGuaranteeCountryCode">
								<catESAD_cu:NonGuaranteeCountryCode>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:NonGuaranteeCountryCode>
							</xsl:for-each>
							<xsl:for-each select="ns0:RegisterDocumentIdDetails">
								<catESAD_cu:RegisterDocumentIdDetails>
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
								</catESAD_cu:RegisterDocumentIdDetails>
							</xsl:for-each>
							<xsl:for-each select="ns3:SubjectBriefName">
								<catESAD_cu:GuaranteeName>
									<xsl:value-of select="string(.)"/>
								</catESAD_cu:GuaranteeName>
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
							<xsl:for-each select="ns1:GuaranteeAmount">
								<catESAD_cu:GuaranteeAmount>
									<xsl:value-of select="string(number(string(.)))"/>
								</catESAD_cu:GuaranteeAmount>
							</xsl:for-each>
							<xsl:for-each select="ns0:SuretyDetails">
								<xsl:variable name="var393_SuretyMainContractDetails" select="ns0:SuretyMainContractDetails"/>
								<xsl:variable name="var394_AddSuretyContractDetails" select="ns0:AddSuretyContractDetails"/>
								<xsl:variable name="var395_SuretyContractDetails" select="ns0:SuretyContractDetails"/>
								<catESAD_cu:GuaranteeTD>
									<xsl:for-each select="$var393_SuretyMainContractDetails/ns3:DocName">
										<catESAD_cu:GeneralDocName>
											<xsl:value-of select="substring(string(.), '1', '250')"/>
										</catESAD_cu:GeneralDocName>
									</xsl:for-each>
									<xsl:for-each select="$var393_SuretyMainContractDetails/ns3:DocId">
										<catESAD_cu:GeneralNumber>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:GeneralNumber>
									</xsl:for-each>
									<xsl:for-each select="$var393_SuretyMainContractDetails/ns3:DocCreationDate">
										<catESAD_cu:GeneralDate>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:GeneralDate>
									</xsl:for-each>
									<xsl:for-each select="$var393_SuretyMainContractDetails/ns3:DocKindCode">
										<catESAD_cu:GeneralKindCode>
											<xsl:value-of select="substring(string(.), '1', '5')"/>
										</catESAD_cu:GeneralKindCode>
									</xsl:for-each>
									<xsl:for-each select="$var395_SuretyContractDetails/ns3:DocName">
										<catESAD_cu:GuaranteeDocName>
											<xsl:value-of select="substring(string(.), '1', '250')"/>
										</catESAD_cu:GuaranteeDocName>
									</xsl:for-each>
									<xsl:for-each select="$var395_SuretyContractDetails/ns3:DocId">
										<catESAD_cu:GuaranteeNumber>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:GuaranteeNumber>
									</xsl:for-each>
									<xsl:for-each select="$var395_SuretyContractDetails/ns3:DocCreationDate">
										<catESAD_cu:GuaranteeDate>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:GuaranteeDate>
									</xsl:for-each>
									<xsl:for-each select="$var395_SuretyContractDetails/ns3:DocKindCode">
										<catESAD_cu:GuaranteeKindCode>
											<xsl:value-of select="substring(string(.), '1', '5')"/>
										</catESAD_cu:GuaranteeKindCode>
									</xsl:for-each>
									<xsl:for-each select="$var394_AddSuretyContractDetails/ns3:DocName">
										<catESAD_cu:AddGuaranteeDocName>
											<xsl:value-of select="substring(string(.), '1', '250')"/>
										</catESAD_cu:AddGuaranteeDocName>
									</xsl:for-each>
									<xsl:for-each select="$var394_AddSuretyContractDetails/ns3:DocId">
										<catESAD_cu:AddGuaranteeNumber>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:AddGuaranteeNumber>
									</xsl:for-each>
									<xsl:for-each select="$var394_AddSuretyContractDetails/ns3:DocCreationDate">
										<catESAD_cu:AddGuaranteeDate>
											<xsl:value-of select="string(.)"/>
										</catESAD_cu:AddGuaranteeDate>
									</xsl:for-each>
									<xsl:for-each select="$var394_AddSuretyContractDetails/ns3:DocKindCode">
										<catESAD_cu:AddGuaranteeKindCode>
											<xsl:value-of select="substring(string(.), '1', '5')"/>
										</catESAD_cu:AddGuaranteeKindCode>
									</xsl:for-each>
								</catESAD_cu:GuaranteeTD>
							</xsl:for-each>
							<xsl:for-each select="ns2:SubjectAddressDetails">
								<RUDECLcat:GuaranteeAddress>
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
								</RUDECLcat:GuaranteeAddress>
							</xsl:for-each>
						</ESADout_CU:TDGuarantee>
					</xsl:for-each>
				</ESADout_CU:ESADout_CUGoodsShipment>
			</xsl:for-each>
			<!--xsl:for-each select="$var1_GoodsDeclaration/ns0:GoodsDeclarationChangeDetails">
				<ESADout_CU:RBTechMarK>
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
					<ESADout_CU:DelcKind>
						<xsl:value-of select="string(ns1:DeclarationChangeCode)"/>
					</ESADout_CU:DelcKind>
					<xsl:for-each select="ns1:GuaranteeAmount">
						<ESADout_CU:SumPayment>
							<xsl:value-of select="string(number(string(.)))"/>
						</ESADout_CU:SumPayment>
					</xsl:for-each>
					<xsl:for-each select="ns3:DocKindCode">
						<ESADout_CU:DocumentModeCode>
							<xsl:value-of select="substring(string(.), '1', '5')"/>
						</ESADout_CU:DocumentModeCode>
					</xsl:for-each>
				</ESADout_CU:RBTechMarK>
			</xsl:for-each-->
			<xsl:for-each select="$var1_GoodsDeclaration/ns0:SignatoryPersonV2Details">
				<xsl:variable name="var397_SigningDetails" select="ns0:SigningDetails"/>
				<xsl:variable name="var398_FullNameDetails" select="$var397_SigningDetails/ns2:FullNameDetails"/>
				<ESADout_CU:FilledPerson>
					<RUDECLcat:SigningDetails>
						<xsl:for-each select="$var398_FullNameDetails/ns3:LastName">
							<cat_ru:PersonSurname>
								<xsl:value-of select="string(.)"/>
							</cat_ru:PersonSurname>
						</xsl:for-each>
						<xsl:for-each select="$var398_FullNameDetails/ns3:FirstName">
							<cat_ru:PersonName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:PersonName>
						</xsl:for-each>
						<xsl:for-each select="$var398_FullNameDetails/ns3:MiddleName">
							<cat_ru:PersonMiddleName>
								<xsl:value-of select="string(.)"/>
							</cat_ru:PersonMiddleName>
						</xsl:for-each>
						<xsl:for-each select="$var397_SigningDetails/ns3:PositionName">
							<cat_ru:PersonPost>
								<xsl:value-of select="string(.)"/>
							</cat_ru:PersonPost>
						</xsl:for-each>
						<xsl:if test="string(boolean($var397_SigningDetails/ns2:CommunicationDetails)) != 'false'">
							<RUScat_ru:CommunicationDetails>
								<xsl:call-template name="transformCommunicationDetails">
									<xsl:with-param name="parent" select="$var397_SigningDetails"/>
									<xsl:with-param name="nodePrefix" select="'cat_ru'"/>
									<xsl:with-param name="nodeNS" select="'urn:customs.ru:CommonAggregateTypes:5.10.0'"/>
								</xsl:call-template>
							</RUScat_ru:CommunicationDetails>
						</xsl:if>
						<RUScat_ru:SigningDate>
							<xsl:value-of select="concat(string($var397_SigningDetails/ns1:SigningDate), 'T00:00:00Z')"/>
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
				</ESADout_CU:FilledPerson>
			</xsl:for-each>
			<xsl:for-each select="$var1_GoodsDeclaration/ns0:SignatoryRepresentativeDetails">
				<xsl:variable name="var399_RepresentativeContractDetails" select="ns0:RepresentativeContractDetails"/>
				<xsl:variable name="var400_BrokerRegistryDocDetails" select="ns0:BrokerRegistryDocDetails"/>
				<xsl:variable name="var401_RegisterDocumentIdDetails" select="$var400_BrokerRegistryDocDetails/ns0:RegisterDocumentIdDetails"/>
				<xsl:variable name="var402_UnifiedCountryCode" select="$var401_RegisterDocumentIdDetails/ns3:UnifiedCountryCode"/>
				<ESADout_CU:CUESADCustomsRepresentative>
					<RUDECLcat:BrokerRegistryDocDetails>
						<xsl:for-each select="$var400_BrokerRegistryDocDetails/ns3:DocKindCode">
							<RUDECLcat:DocKindCode>
								<xsl:value-of select="substring(string(.), '1', '5')"/>
							</RUDECLcat:DocKindCode>
						</xsl:for-each>
						<xsl:for-each select="$var402_UnifiedCountryCode">
							<RUDECLcat:CountryA2Code>
								<xsl:value-of select="string(.)"/>
							</RUDECLcat:CountryA2Code>
						</xsl:for-each>
						<RUDECLcat:RegistrationNumberId>
							<xsl:value-of select="string($var401_RegisterDocumentIdDetails/ns1:RegistrationNumberId)"/>
						</RUDECLcat:RegistrationNumberId>
						<!--RUDECLcat:RegisterDocumentDetails>
							<xsl:for-each select="$var402_UnifiedCountryCode">
								<RUScat_ru:CountryA2Code>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:CountryA2Code>
							</xsl:for-each>
							<RUScat_ru:RegistrationNumberId>
								<xsl:value-of select="string($var401_RegisterDocumentIdDetails/ns1:RegistrationNumberId)"/>
							</RUScat_ru:RegistrationNumberId>
							<xsl:for-each select="$var401_RegisterDocumentIdDetails/ns1:ReregistrationCode">
								<RUScat_ru:ReregistrationCode>
									<xsl:value-of select="substring(string(.), '1', '1')"/>
								</RUScat_ru:ReregistrationCode>
							</xsl:for-each>
							<xsl:for-each select="$var401_RegisterDocumentIdDetails/ns1:AEORegistryKindCode">
								<RUScat_ru:AEORegistryKindCode>
									<xsl:value-of select="string(.)"/>
								</RUScat_ru:AEORegistryKindCode>
							</xsl:for-each>
						</RUDECLcat:RegisterDocumentDetails-->
					</RUDECLcat:BrokerRegistryDocDetails>
					<RUDECLcat:RepresentativeContractDetails>
						<xsl:for-each select="$var399_RepresentativeContractDetails/ns3:DocName">
							<cat_ru:PrDocumentName>
								<xsl:value-of select="substring(string(.), '1', '250')"/>
							</cat_ru:PrDocumentName>
						</xsl:for-each>
						<xsl:for-each select="$var399_RepresentativeContractDetails/ns3:DocId">
							<cat_ru:PrDocumentNumber>
								<xsl:value-of select="string(.)"/>
							</cat_ru:PrDocumentNumber>
						</xsl:for-each>
						<xsl:for-each select="$var399_RepresentativeContractDetails/ns3:DocCreationDate">
							<cat_ru:PrDocumentDate>
								<xsl:value-of select="string(.)"/>
							</cat_ru:PrDocumentDate>
						</xsl:for-each>
						<xsl:for-each select="$var399_RepresentativeContractDetails/ns3:DocStartDate">
							<RUScat_ru:DocStartDate>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:DocStartDate>
						</xsl:for-each>
						<xsl:for-each select="$var399_RepresentativeContractDetails/ns3:DocValidityDate">
							<RUScat_ru:DocValidityDate>
								<xsl:value-of select="string(.)"/>
							</RUScat_ru:DocValidityDate>
						</xsl:for-each>
						<xsl:for-each select="$var399_RepresentativeContractDetails/ns3:DocKindCode">
							<RUScat_ru:DocKindCode>
								<xsl:value-of select="substring(string(.), '1', '5')"/>
							</RUScat_ru:DocKindCode>
						</xsl:for-each>
					</RUDECLcat:RepresentativeContractDetails>
				</ESADout_CU:CUESADCustomsRepresentative>
			</xsl:for-each>
		</ESADout_CU:ESADout_CU>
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
