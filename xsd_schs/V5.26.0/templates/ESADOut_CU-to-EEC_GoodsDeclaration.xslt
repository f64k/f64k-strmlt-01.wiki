<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" 
	xmlns:ns0="urn:customs.ru:CUESADCommonAggregateTypesCust:5.24.0" 
	xmlns:ns1="urn:customs.ru:CommonAggregateTypes:5.24.0" 
	xmlns:ns2="urn:customs.ru:Information:CustomsDocuments:ESADout_CU:5.24.0" 
	xmlns:ns3="urn:customs.ru:RUDeclCommonAggregateTypesCust:5.24.0" 
	xmlns:ns4="urn:customs.ru:RUSCommonAggregateTypes:5.24.0" 
	exclude-result-prefixes="xs ns0 ns1 ns2 ns3 ns4">
	<xsl:output method="xml" encoding="UTF-8" indent="yes"/>
	<xsl:template match="/">
		<xsl:variable name="var1_ESADoutCU" select="ns2:ESADout_CU"/>
		<gd:GoodsDeclaration 
			xmlns:csdo="urn:EEC:M:SimpleDataObjects:v0.4.14" 
			xmlns:ccdo="urn:EEC:M:ComplexDataObjects:v0.4.14" 
			xmlns:casdo="urn:EEC:M:CA:SimpleDataObjects:v1.8.1" 
			xmlns:gd="urn:EEC:R:055:GoodsDeclaration:v1.0.0" 
			xmlns:cacdo="urn:EEC:M:CA:ComplexDataObjects:v1.8.1" >
			<xsl:for-each select="$var1_ESADoutCU">
				<csdo:EDocCode>
					<xsl:value-of select="string(ns2:EECEDocHeaderAddInfo/ns4:EDocCode)"/>
				</csdo:EDocCode>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU">
				<csdo:EDocId>
					<xsl:value-of select="string(ns1:DocumentID)"/>
				</csdo:EDocId>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU/ns1:RefDocumentID">
				<csdo:EDocRefId>
					<xsl:value-of select="string(.)"/>
				</csdo:EDocRefId>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU">
				<csdo:EDocDateTime>
					<xsl:value-of select="string(ns2:EECEDocHeaderAddInfo/ns4:EDocDateTime)"/>
				</csdo:EDocDateTime>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU">
				<casdo:DeclarationKindCode>
					<xsl:value-of select="string(ns2:CustomsProcedure)"/>
				</casdo:DeclarationKindCode>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU/ns2:CustomsModeCode">
				<casdo:CustomsProcedureCode>
					<xsl:attribute name="codeListId">2002</xsl:attribute>
					<xsl:value-of select="string(.)"/>
				</casdo:CustomsProcedureCode>
			</xsl:for-each>
			<!--xsl:for-each select="$var1_ESADoutCU/ns2:TransitDirectionCode">
				<casdo:TransitProcedureCode>
					<xsl:value-of select="string(.)"/>
				</casdo:TransitProcedureCode>
			</xsl:for-each-->
			<!--xsl:for-each select="$var1_ESADoutCU/ns2:TransitFeature">
				<casdo:TransitFeatureCode>
					<xsl:value-of select="string(.)"/>
				</casdo:TransitFeatureCode>
			</xsl:for-each-->
			<xsl:for-each select="$var1_ESADoutCU/ns2:DeclarationKind">
				<casdo:DeclarationFeatureCode>
					<xsl:attribute name="codeListId">2007</xsl:attribute>
					<xsl:value-of select="string(.)"/>
				</casdo:DeclarationFeatureCode>
			</xsl:for-each>
			<casdo:EDocIndicatorCode>ЭД</casdo:EDocIndicatorCode>
			<xsl:for-each select="$var1_ESADoutCU/ns2:DocUsageCode">
				<casdo:DocUsageCode>
					<xsl:value-of select="string(.)"/>
				</casdo:DocUsageCode>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU/ns2:ESADout_CUGoodsShipment/ns0:TotalSheetNumber">
				<csdo:PageQuantity>
					<xsl:value-of select="string(number(string(.)))"/>
				</csdo:PageQuantity>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU/ns2:ESADout_CUGoodsShipment/ns0:SpecificationNumber">
				<casdo:LoadingListsQuantity>
					<xsl:value-of select="string(floor(number(string(.))))"/>
				</casdo:LoadingListsQuantity>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU/ns2:ESADout_CUGoodsShipment/ns0:SpecificationListNumber">
				<casdo:LoadingListsPageQuantity>
					<xsl:value-of select="string(floor(number(string(.))))"/>
				</casdo:LoadingListsPageQuantity>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU">
				<casdo:GoodsQuantity>
					<xsl:value-of select="string(number(string(ns2:ESADout_CUGoodsShipment/ns0:TotalGoodsNumber)))"/>
				</casdo:GoodsQuantity>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU/ns2:ESADout_CUGoodsShipment/ns0:TotalPackageNumber">
				<casdo:CargoQuantity>
					<xsl:value-of select="string(floor(number(string(.))))"/>
				</casdo:CargoQuantity>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU/ns2:ESADout_CUGoodsShipment/ns2:ESADout_CUDeclarant">
				<xsl:variable name="var2_CommunicationDetails" select="ns4:CommunicationDetails"/>
				<xsl:variable name="var3_RFOrganizationFeatures" select="ns1:RFOrganizationFeatures"/>
				<xsl:variable name="var4_result">
					<xsl:for-each select="$var3_RFOrganizationFeatures">
						<xsl:choose>
							<xsl:when test="string(boolean(ns1:INN)) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:variable name="var5_resultof_any" select="boolean(string($var4_result))"/>
				<xsl:variable name="var6_result">
					<xsl:for-each select="$var3_RFOrganizationFeatures">
						<xsl:choose>
							<xsl:when test="string(boolean(ns1:OGRN)) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:variable name="var7_resultof_any" select="boolean(string($var6_result))"/>
				<xsl:variable name="var8_result">
					<xsl:for-each select="$var3_RFOrganizationFeatures">
						<xsl:choose>
							<xsl:when test="string(boolean(ns1:KPP)) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:variable name="var9_resultof_any" select="boolean(string($var8_result))"/>
				<cacdo:DeclarantDetails>
					<xsl:for-each select="ns4:CountryA2Code">
						<csdo:UnifiedCountryCode>
							<xsl:attribute name="codeListId">2021</xsl:attribute>
							<xsl:value-of select="string(.)"/>
						</csdo:UnifiedCountryCode>
					</xsl:for-each>
					<xsl:for-each select="ns1:OrganizationName">
						<csdo:SubjectName>
							<xsl:value-of select="string(.)"/>
						</csdo:SubjectName>
					</xsl:for-each>
					<xsl:for-each select="ns1:ShortName">
						<csdo:SubjectBriefName>
							<xsl:value-of select="string(.)"/>
						</csdo:SubjectBriefName>
					</xsl:for-each>
					<xsl:for-each select="ns4:BusinessEntityTypeCode">
						<xsl:variable name="var10_CodeListId" select="ns4:CodeListId"/>
						<csdo:BusinessEntityTypeCode>
							<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var10_CodeListId)) != 'false'"><xsl:for-each select="$var10_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
							<xsl:value-of select="string(ns4:UnifiedCode)"/>
						</csdo:BusinessEntityTypeCode>
					</xsl:for-each>
					<xsl:for-each select="ns4:BusinessEntityTypeName">
						<csdo:BusinessEntityTypeName>
							<xsl:value-of select="string(.)"/>
						</csdo:BusinessEntityTypeName>
					</xsl:for-each>
					<xsl:variable name="var20_result">
						<xsl:choose>
							<xsl:when test="string((string((string($var7_resultof_any) != 'false')) != 'false')) != 'false'">
								<xsl:variable name="var11_result">
									<xsl:for-each select="$var3_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns1:OGRN)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:value-of select="boolean(string($var11_result))"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:variable name="var12_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
								<xsl:variable name="var13_result">
									<xsl:for-each select="$var12_KGOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:choose>
									<xsl:when test="string(boolean(string($var13_result))) != 'false'">
										<xsl:variable name="var14_result">
											<xsl:for-each select="$var12_KGOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var14_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="false()"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:variable>
					<xsl:if test="string((string($var20_result) != 'false')) != 'false'">
						<xsl:variable name="var17_val">
							<xsl:choose>
								<xsl:when test="string((string((string($var7_resultof_any) != 'false')) != 'false')) != 'false'">
									<xsl:for-each select="$var3_RFOrganizationFeatures/ns1:OGRN">
										<xsl:value-of select="string(.)"/>
									</xsl:for-each>
								</xsl:when>
								<xsl:otherwise>
									<xsl:variable name="var15_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
									<xsl:variable name="var16_result">
										<xsl:for-each select="$var15_KGOrganizationFeatures">
											<xsl:choose>
												<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:for-each>
									</xsl:variable>
									<xsl:if test="string(boolean(string($var16_result))) != 'false'">
										<xsl:for-each select="$var15_KGOrganizationFeatures/ns1:KGOKPO">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:if>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:variable>
						<xsl:variable name="var18_" select="string(string-length(string($var17_val)))"/>
						<xsl:variable name="var19_resultof_equal" select="($var18_ = '13')"/>
						<csdo:BusinessEntityId>
							<xsl:if test="string(((string($var19_resultof_equal) != 'false') or (($var18_ = '15') or ($var18_ = '8')))) != 'false'">
								<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var19_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var18_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var18_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
							</xsl:if>
							<xsl:value-of select="string($var17_val)"/>
						</csdo:BusinessEntityId>
					</xsl:if>
					<xsl:for-each select="ns4:UITN">
						<xsl:variable name="UITN_Country_CountryCode" select="ns4:CountryCode"/>
						<casdo:CAUniqueCustomsNumberId>
							<xsl:for-each select="$UITN_Country_CountryCode">
								<xsl:attribute name="countryCode"><xsl:value-of select="string(.)"/></xsl:attribute>
							</xsl:for-each>
							<xsl:if test="string(boolean($UITN_Country_CountryCode)) != 'false'">
								<xsl:attribute name="countryCodeListId">2021</xsl:attribute>
							</xsl:if>
							<xsl:value-of select="string(ns4:UITNCode)"/>
						</casdo:CAUniqueCustomsNumberId>
					</xsl:for-each>
					<xsl:variable name="var42_result">
						<xsl:choose>
							<xsl:when test="string((string((string($var5_resultof_any) != 'false')) != 'false')) != 'false'">
								<xsl:variable name="var21_result">
									<xsl:for-each select="$var3_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns1:INN)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:value-of select="boolean(string($var21_result))"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:variable name="var22_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
								<xsl:variable name="var23_result">
									<xsl:for-each select="$var22_RKOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:choose>
									<xsl:when test="string(boolean(string($var23_result))) != 'false'">
										<xsl:variable name="var24_result">
											<xsl:for-each select="$var22_RKOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:BIN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var24_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var25_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
										<xsl:variable name="var26_result">
											<xsl:for-each select="$var25_RBOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:choose>
											<xsl:when test="string(boolean(string($var26_result))) != 'false'">
												<xsl:variable name="var27_result">
													<xsl:for-each select="$var25_RBOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var27_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var28_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
												<xsl:variable name="var29_result">
													<xsl:for-each select="$var28_RAOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:choose>
													<xsl:when test="string(boolean(string($var29_result))) != 'false'">
														<xsl:variable name="var30_result">
															<xsl:for-each select="$var28_RAOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:value-of select="boolean(string($var30_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var31_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
														<xsl:variable name="var32_result">
															<xsl:for-each select="$var31_KGOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:choose>
															<xsl:when test="string(boolean(string($var32_result))) != 'false'">
																<xsl:variable name="var33_result">
																	<xsl:for-each select="$var31_KGOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:value-of select="boolean(string($var33_result))"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="false()"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:variable>
					<xsl:if test="string((string($var42_result) != 'false')) != 'false'">
						<csdo:TaxpayerId>
							<xsl:choose>
								<xsl:when test="string((string((string($var5_resultof_any) != 'false')) != 'false')) != 'false'">
									<xsl:for-each select="$var3_RFOrganizationFeatures/ns1:INN">
										<xsl:value-of select="string(.)"/>
									</xsl:for-each>
								</xsl:when>
								<xsl:otherwise>
									<xsl:variable name="var34_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
									<xsl:variable name="var35_result">
										<xsl:for-each select="$var34_RKOrganizationFeatures">
											<xsl:choose>
												<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:for-each>
									</xsl:variable>
									<xsl:choose>
										<xsl:when test="string(boolean(string($var35_result))) != 'false'">
											<xsl:for-each select="$var34_RKOrganizationFeatures/ns1:BIN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var36_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
											<xsl:variable name="var37_result">
												<xsl:for-each select="$var36_RBOrganizationFeatures">
													<xsl:choose>
														<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
															<xsl:value-of select="'1'"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="''"/>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:for-each>
											</xsl:variable>
											<xsl:choose>
												<xsl:when test="string(boolean(string($var37_result))) != 'false'">
													<xsl:for-each select="$var36_RBOrganizationFeatures/ns1:UNP">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var38_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
													<xsl:variable name="var39_result">
														<xsl:for-each select="$var38_RAOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:choose>
														<xsl:when test="string(boolean(string($var39_result))) != 'false'">
															<xsl:for-each select="$var38_RAOrganizationFeatures/ns1:UNN">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var40_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
															<xsl:variable name="var41_result">
																<xsl:for-each select="$var40_KGOrganizationFeatures">
																	<xsl:choose>
																		<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																			<xsl:value-of select="'1'"/>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:value-of select="''"/>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:for-each>
															</xsl:variable>
															<xsl:if test="string(boolean(string($var41_result))) != 'false'">
																<xsl:for-each select="$var40_KGOrganizationFeatures/ns1:KGINN">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:if>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:otherwise>
							</xsl:choose>
						</csdo:TaxpayerId>
					</xsl:if>
					<xsl:variable name="var44_result">
						<xsl:choose>
							<xsl:when test="string((string((string($var9_resultof_any) != 'false')) != 'false')) != 'false'">
								<xsl:variable name="var43_result">
									<xsl:for-each select="$var3_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns1:KPP)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:value-of select="boolean(string($var43_result))"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="false()"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:variable>
					<xsl:if test="string((string($var44_result) != 'false')) != 'false'">
						<csdo:TaxRegistrationReasonCode>
							<xsl:if test="string((string((string($var9_resultof_any) != 'false')) != 'false')) != 'false'">
								<xsl:for-each select="$var3_RFOrganizationFeatures/ns1:KPP">
									<xsl:value-of select="string(.)"/>
								</xsl:for-each>
							</xsl:if>
						</csdo:TaxRegistrationReasonCode>
					</xsl:if>
					<xsl:for-each select="ns4:PersonId">
						<casdo:PersonId>
							<xsl:value-of select="string(.)"/>
						</casdo:PersonId>
					</xsl:for-each>
					<xsl:for-each select="ns4:IdentityCard">
						<xsl:variable name="var45_CountryCode" select="ns4:CountryCode"/>
						<xsl:variable name="var46_IdentityCardName" select="ns4:IdentityCardName"/>
						<xsl:variable name="var47_resultof_exists" select="boolean($var46_IdentityCardName)"/>
						<ccdo:IdentityDocV3Details>
							<csdo:UnifiedCountryCode>
								<xsl:attribute name="codeListId">2021</xsl:attribute>
								<xsl:choose>
									<xsl:when test="string(boolean($var45_CountryCode)) != 'false'">
										<xsl:for-each select="$var45_CountryCode">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="'RU'"/>
									</xsl:otherwise>
								</xsl:choose>
							</csdo:UnifiedCountryCode>
							<xsl:for-each select="ns4:IdentityCardCode">
								<xsl:variable name="var_lenght_code_identify" select="string(.)"/>
								<csdo:IdentityDocKindCode>
									<xsl:if test="string((string(string-length($var_lenght_code_identify)) = '7')) != 'false'"/>
									<xsl:value-of select="$var_lenght_code_identify"/>
								</csdo:IdentityDocKindCode>
							</xsl:for-each>
							<xsl:if test="string(((string($var47_resultof_exists) != 'false') or boolean(ns4:FullIdentityCardName))) != 'false'">
								<csdo:DocKindName>
									<xsl:choose>
										<xsl:when test="string((string($var47_resultof_exists) != 'false')) != 'false'">
											<xsl:for-each select="$var46_IdentityCardName">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var48_FullIdentityCardName" select="ns4:FullIdentityCardName"/>
											<xsl:if test="string(boolean($var48_FullIdentityCardName)) != 'false'">
												<xsl:for-each select="$var48_FullIdentityCardName">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:if>
										</xsl:otherwise>
									</xsl:choose>
								</csdo:DocKindName>
							</xsl:if>
							<xsl:for-each select="ns4:IdentityCardSeries">
								<csdo:DocSeriesId>
									<xsl:value-of select="string(.)"/>
								</csdo:DocSeriesId>
							</xsl:for-each>
							<xsl:for-each select="ns4:IdentityCardNumber">
								<csdo:DocId>
									<xsl:value-of select="string(.)"/>
								</csdo:DocId>
							</xsl:for-each>
							<xsl:for-each select="ns4:IdentityCardDate">
								<csdo:DocCreationDate>
									<xsl:value-of select="string(.)"/>
								</csdo:DocCreationDate>
							</xsl:for-each>
							<xsl:for-each select="ns4:DocValidityDate">
								<csdo:DocValidityDate>
									<xsl:value-of select="string(.)"/>
								</csdo:DocValidityDate>
							</xsl:for-each>
							<xsl:for-each select="ns4:AuthorityId">
								<csdo:AuthorityId>
									<xsl:value-of select="string(.)"/>
								</csdo:AuthorityId>
							</xsl:for-each>
							<xsl:for-each select="ns4:OrganizationName">
								<csdo:AuthorityName>
									<xsl:value-of select="string(.)"/>
								</csdo:AuthorityName>
							</xsl:for-each>
						</ccdo:IdentityDocV3Details>
					</xsl:for-each>
					<xsl:for-each select="ns4:SubjectAddressDetails">
						<ccdo:SubjectAddressDetails>
							<xsl:for-each select="ns4:AddressKindCode">
								<csdo:AddressKindCode>
									<xsl:value-of select="string(.)"/>
								</csdo:AddressKindCode>
							</xsl:for-each>
							<xsl:for-each select="ns4:CountryCode">
								<csdo:UnifiedCountryCode>
									<xsl:attribute name="codeListId">2021</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</csdo:UnifiedCountryCode>
							</xsl:for-each>
							<xsl:for-each select="ns4:TerritoryCode">
								<csdo:TerritoryCode>
									<xsl:value-of select="string(.)"/>
								</csdo:TerritoryCode>
							</xsl:for-each>
							<xsl:for-each select="ns4:Region">
								<csdo:RegionName>
									<xsl:value-of select="string(.)"/>
								</csdo:RegionName>
							</xsl:for-each>
							<xsl:for-each select="ns4:District">
								<csdo:DistrictName>
									<xsl:value-of select="string(.)"/>
								</csdo:DistrictName>
							</xsl:for-each>
							<xsl:for-each select="ns4:Town">
								<csdo:CityName>
									<xsl:value-of select="string(.)"/>
								</csdo:CityName>
							</xsl:for-each>
							<xsl:for-each select="ns4:City">
								<csdo:SettlementName>
									<xsl:value-of select="string(.)"/>
								</csdo:SettlementName>
							</xsl:for-each>
							<xsl:for-each select="ns4:StreetHouse">
								<csdo:StreetName>
									<xsl:value-of select="string(.)"/>
								</csdo:StreetName>
							</xsl:for-each>
							<xsl:for-each select="ns4:House">
								<csdo:BuildingNumberId>
									<xsl:value-of select="string(.)"/>
								</csdo:BuildingNumberId>
							</xsl:for-each>
							<xsl:for-each select="ns4:Room">
								<csdo:RoomNumberId>
									<xsl:value-of select="string(.)"/>
								</csdo:RoomNumberId>
							</xsl:for-each>
							<xsl:for-each select="ns4:PostalCode">
								<xsl:variable name="var49_resultof_cast" select="string(.)"/>
								<csdo:PostCode>
									<xsl:choose>
										<xsl:when test="string(($var49_resultof_cast = '.')) != 'false'">
											<xsl:value-of select="'000'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="$var49_resultof_cast"/>
										</xsl:otherwise>
									</xsl:choose>
								</csdo:PostCode>
							</xsl:for-each>
							<xsl:for-each select="ns4:PostOfficeBoxId">
								<csdo:PostOfficeBoxId>
									<xsl:value-of select="string(.)"/>
								</csdo:PostOfficeBoxId>
							</xsl:for-each>
						</ccdo:SubjectAddressDetails>
					</xsl:for-each>
					<xsl:for-each select="$var2_CommunicationDetails/ns1:Phone">
						<ccdo:CommunicationDetails>
							<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
							<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
							<csdo:CommunicationChannelId>
								<xsl:value-of select="string(.)"/>
							</csdo:CommunicationChannelId>
						</ccdo:CommunicationDetails>
					</xsl:for-each>
					<xsl:for-each select="$var2_CommunicationDetails/ns1:Fax">
						<ccdo:CommunicationDetails>
							<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
							<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
							<csdo:CommunicationChannelId>
								<xsl:value-of select="string(.)"/>
							</csdo:CommunicationChannelId>
						</ccdo:CommunicationDetails>
					</xsl:for-each>
					<xsl:for-each select="$var2_CommunicationDetails/ns1:Telex">
						<ccdo:CommunicationDetails>
							<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
							<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
							<csdo:CommunicationChannelId>
								<xsl:value-of select="string(.)"/>
							</csdo:CommunicationChannelId>
						</ccdo:CommunicationDetails>
					</xsl:for-each>
					<xsl:for-each select="$var2_CommunicationDetails/ns1:E_mail">
						<ccdo:CommunicationDetails>
							<csdo:CommunicationChannelCode>EM</csdo:CommunicationChannelCode>
							<csdo:CommunicationChannelName>e-mail</csdo:CommunicationChannelName>
							<csdo:CommunicationChannelId>
								<xsl:value-of select="string(.)"/>
							</csdo:CommunicationChannelId>
						</ccdo:CommunicationDetails>
					</xsl:for-each>
					<xsl:for-each select="ns4:SubjectBranch">
						<xsl:variable name="var50_CommunicationDetails" select="ns4:CommunicationDetails"/>
						<xsl:variable name="var51_RFOrganizationFeatures" select="ns1:RFOrganizationFeatures"/>
						<xsl:variable name="var52_result">
							<xsl:for-each select="$var51_RFOrganizationFeatures">
								<xsl:choose>
									<xsl:when test="string(boolean(ns1:KPP)) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var53_resultof_any" select="boolean(string($var52_result))"/>
						<xsl:variable name="var54_result">
							<xsl:for-each select="$var51_RFOrganizationFeatures">
								<xsl:choose>
									<xsl:when test="string(boolean(ns1:OGRN)) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var55_resultof_any" select="boolean(string($var54_result))"/>
						<xsl:variable name="var56_result">
							<xsl:for-each select="$var51_RFOrganizationFeatures">
								<xsl:choose>
									<xsl:when test="string(boolean(ns1:INN)) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var57_resultof_any" select="boolean(string($var56_result))"/>
						<cacdo:SubjectBranchDetails>
							<xsl:for-each select="ns4:CountryA2Code">
								<csdo:UnifiedCountryCode>
									<xsl:attribute name="codeListId">2021</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</csdo:UnifiedCountryCode>
							</xsl:for-each>
							<xsl:for-each select="ns4:OrganizationName">
								<csdo:SubjectName>
									<xsl:value-of select="string(.)"/>
								</csdo:SubjectName>
							</xsl:for-each>
							<xsl:for-each select="ns1:ShortName">
								<csdo:SubjectBriefName>
									<xsl:value-of select="string(.)"/>
								</csdo:SubjectBriefName>
							</xsl:for-each>
							<xsl:for-each select="ns4:BusinessEntityTypeCode">
								<xsl:variable name="var58_CodeListId" select="ns4:CodeListId"/>
								<csdo:BusinessEntityTypeCode>
									<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var58_CodeListId)) != 'false'"><xsl:for-each select="$var58_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
									<xsl:value-of select="string(ns4:UnifiedCode)"/>
								</csdo:BusinessEntityTypeCode>
							</xsl:for-each>
							<xsl:for-each select="ns4:BusinessEntityTypeName">
								<csdo:BusinessEntityTypeName>
									<xsl:value-of select="string(.)"/>
								</csdo:BusinessEntityTypeName>
							</xsl:for-each>
							<xsl:variable name="var68_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var55_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var59_result">
											<xsl:for-each select="$var51_RFOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:OGRN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var59_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var60_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
										<xsl:variable name="var61_result">
											<xsl:for-each select="$var60_KGOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:choose>
											<xsl:when test="string(boolean(string($var61_result))) != 'false'">
												<xsl:variable name="var62_result">
													<xsl:for-each select="$var60_KGOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var62_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="false()"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var68_result) != 'false')) != 'false'">
								<xsl:variable name="var65_val">
									<xsl:choose>
										<xsl:when test="string((string((string($var55_resultof_any) != 'false')) != 'false')) != 'false'">
											<xsl:for-each select="$var51_RFOrganizationFeatures/ns1:OGRN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var63_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
											<xsl:variable name="var64_result">
												<xsl:for-each select="$var63_KGOrganizationFeatures">
													<xsl:choose>
														<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
															<xsl:value-of select="'1'"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="''"/>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:for-each>
											</xsl:variable>
											<xsl:if test="string(boolean(string($var64_result))) != 'false'">
												<xsl:for-each select="$var63_KGOrganizationFeatures/ns1:KGOKPO">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:if>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:variable>
								<xsl:variable name="var66_" select="string(string-length(string($var65_val)))"/>
								<xsl:variable name="var67_resultof_equal" select="($var66_ = '13')"/>
								<csdo:BusinessEntityId>
									<xsl:if test="string(((string($var67_resultof_equal) != 'false') or (($var66_ = '15') or ($var66_ = '8')))) != 'false'">
										<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var67_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var66_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var66_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
									</xsl:if>
									<xsl:value-of select="string($var65_val)"/>
								</csdo:BusinessEntityId>
							</xsl:if>
							<xsl:for-each select="ns4:UITN">
								<xsl:variable name="UITN_Country_CountryCode" select="ns4:CountryCode"/>
								<casdo:CAUniqueCustomsNumberId>
									<xsl:for-each select="$UITN_Country_CountryCode">
										<xsl:attribute name="countryCode"><xsl:value-of select="string(.)"/></xsl:attribute>
									</xsl:for-each>
									<xsl:if test="string(boolean($UITN_Country_CountryCode)) != 'false'">
										<xsl:attribute name="countryCodeListId">2021</xsl:attribute>
									</xsl:if>
									<xsl:value-of select="string(ns4:UITNCode)"/>
								</casdo:CAUniqueCustomsNumberId>
							</xsl:for-each>
							<xsl:variable name="var90_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var57_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var69_result">
											<xsl:for-each select="$var51_RFOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:INN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var69_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var70_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
										<xsl:variable name="var71_result">
											<xsl:for-each select="$var70_RKOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:choose>
											<xsl:when test="string(boolean(string($var71_result))) != 'false'">
												<xsl:variable name="var72_result">
													<xsl:for-each select="$var70_RKOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:BIN)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var72_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var73_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
												<xsl:variable name="var74_result">
													<xsl:for-each select="$var73_RBOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:choose>
													<xsl:when test="string(boolean(string($var74_result))) != 'false'">
														<xsl:variable name="var75_result">
															<xsl:for-each select="$var73_RBOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:value-of select="boolean(string($var75_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var76_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
														<xsl:variable name="var77_result">
															<xsl:for-each select="$var76_RAOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:choose>
															<xsl:when test="string(boolean(string($var77_result))) != 'false'">
																<xsl:variable name="var78_result">
																	<xsl:for-each select="$var76_RAOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:value-of select="boolean(string($var78_result))"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:variable name="var79_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																<xsl:variable name="var80_result">
																	<xsl:for-each select="$var79_KGOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:choose>
																	<xsl:when test="string(boolean(string($var80_result))) != 'false'">
																		<xsl:variable name="var81_result">
																			<xsl:for-each select="$var79_KGOrganizationFeatures">
																				<xsl:choose>
																					<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																						<xsl:value-of select="'1'"/>
																					</xsl:when>
																					<xsl:otherwise>
																						<xsl:value-of select="''"/>
																					</xsl:otherwise>
																				</xsl:choose>
																			</xsl:for-each>
																		</xsl:variable>
																		<xsl:value-of select="boolean(string($var81_result))"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="false()"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var90_result) != 'false')) != 'false'">
								<csdo:TaxpayerId>
									<xsl:choose>
										<xsl:when test="string((string((string($var57_resultof_any) != 'false')) != 'false')) != 'false'">
											<xsl:for-each select="$var51_RFOrganizationFeatures/ns1:INN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var82_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
											<xsl:variable name="var83_result">
												<xsl:for-each select="$var82_RKOrganizationFeatures">
													<xsl:choose>
														<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
															<xsl:value-of select="'1'"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="''"/>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:for-each>
											</xsl:variable>
											<xsl:choose>
												<xsl:when test="string(boolean(string($var83_result))) != 'false'">
													<xsl:for-each select="$var82_RKOrganizationFeatures/ns1:BIN">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var84_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
													<xsl:variable name="var85_result">
														<xsl:for-each select="$var84_RBOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:choose>
														<xsl:when test="string(boolean(string($var85_result))) != 'false'">
															<xsl:for-each select="$var84_RBOrganizationFeatures/ns1:UNP">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var86_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
															<xsl:variable name="var87_result">
																<xsl:for-each select="$var86_RAOrganizationFeatures">
																	<xsl:choose>
																		<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																			<xsl:value-of select="'1'"/>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:value-of select="''"/>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:for-each>
															</xsl:variable>
															<xsl:choose>
																<xsl:when test="string(boolean(string($var87_result))) != 'false'">
																	<xsl:for-each select="$var86_RAOrganizationFeatures/ns1:UNN">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:variable name="var88_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																	<xsl:variable name="var89_result">
																		<xsl:for-each select="$var88_KGOrganizationFeatures">
																			<xsl:choose>
																				<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																					<xsl:value-of select="'1'"/>
																				</xsl:when>
																				<xsl:otherwise>
																					<xsl:value-of select="''"/>
																				</xsl:otherwise>
																			</xsl:choose>
																		</xsl:for-each>
																	</xsl:variable>
																	<xsl:if test="string(boolean(string($var89_result))) != 'false'">
																		<xsl:for-each select="$var88_KGOrganizationFeatures/ns1:KGINN">
																			<xsl:value-of select="string(.)"/>
																		</xsl:for-each>
																	</xsl:if>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:otherwise>
									</xsl:choose>
								</csdo:TaxpayerId>
							</xsl:if>
							<xsl:variable name="var92_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var53_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var91_result">
											<xsl:for-each select="$var51_RFOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:KPP)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var91_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="false()"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var92_result) != 'false')) != 'false'">
								<csdo:TaxRegistrationReasonCode>
									<xsl:if test="string((string((string($var53_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:for-each select="$var51_RFOrganizationFeatures/ns1:KPP">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:if>
								</csdo:TaxRegistrationReasonCode>
							</xsl:if>
							<xsl:for-each select="ns4:SubjectAddressDetails">
								<ccdo:SubjectAddressDetails>
									<xsl:for-each select="ns4:AddressKindCode">
										<csdo:AddressKindCode>
											<xsl:value-of select="string(.)"/>
										</csdo:AddressKindCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:CountryCode">
										<csdo:UnifiedCountryCode>
											<xsl:attribute name="codeListId">2021</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</csdo:UnifiedCountryCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:TerritoryCode">
										<csdo:TerritoryCode>
											<xsl:value-of select="string(.)"/>
										</csdo:TerritoryCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:Region">
										<csdo:RegionName>
											<xsl:value-of select="string(.)"/>
										</csdo:RegionName>
									</xsl:for-each>
									<xsl:for-each select="ns4:District">
										<csdo:DistrictName>
											<xsl:value-of select="string(.)"/>
										</csdo:DistrictName>
									</xsl:for-each>
									<xsl:for-each select="ns4:Town">
										<csdo:CityName>
											<xsl:value-of select="string(.)"/>
										</csdo:CityName>
									</xsl:for-each>
									<xsl:for-each select="ns4:City">
										<csdo:SettlementName>
											<xsl:value-of select="string(.)"/>
										</csdo:SettlementName>
									</xsl:for-each>
									<xsl:for-each select="ns4:StreetHouse">
										<csdo:StreetName>
											<xsl:value-of select="string(.)"/>
										</csdo:StreetName>
									</xsl:for-each>
									<xsl:for-each select="ns4:House">
										<csdo:BuildingNumberId>
											<xsl:value-of select="string(.)"/>
										</csdo:BuildingNumberId>
									</xsl:for-each>
									<xsl:for-each select="ns4:Room">
										<csdo:RoomNumberId>
											<xsl:value-of select="string(.)"/>
										</csdo:RoomNumberId>
									</xsl:for-each>
									<xsl:for-each select="ns4:PostalCode">
										<xsl:variable name="var93_resultof_cast" select="string(.)"/>
										<csdo:PostCode>
											<xsl:choose>
												<xsl:when test="string(($var93_resultof_cast = '.')) != 'false'">
													<xsl:value-of select="'000'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="$var93_resultof_cast"/>
												</xsl:otherwise>
											</xsl:choose>
										</csdo:PostCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:PostOfficeBoxId">
										<csdo:PostOfficeBoxId>
											<xsl:value-of select="string(.)"/>
										</csdo:PostOfficeBoxId>
									</xsl:for-each>
								</ccdo:SubjectAddressDetails>
							</xsl:for-each>
							<xsl:for-each select="$var50_CommunicationDetails/ns1:Phone">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var50_CommunicationDetails/ns1:Fax">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var50_CommunicationDetails/ns1:Telex">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var50_CommunicationDetails/ns1:E_mail">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>EM</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>e-mail</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
						</cacdo:SubjectBranchDetails>
					</xsl:for-each>
					<xsl:for-each select="ns3:AEORegistryIdDetails">
						<cacdo:RegisterDocumentIdDetails>
							<xsl:for-each select="ns0:CountryA2Code">
								<csdo:UnifiedCountryCode>
									<xsl:attribute name="codeListId">2021</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</csdo:UnifiedCountryCode>
							</xsl:for-each>
							<casdo:RegistrationNumberId>
								<xsl:value-of select="substring(string(ns0:DocId), '1', '25')"/>
							</casdo:RegistrationNumberId>
							<xsl:for-each select="ns0:ReregistrationCode">
								<casdo:ReregistrationCode>
									<xsl:value-of select="string(.)"/>
								</casdo:ReregistrationCode>
							</xsl:for-each>
							<xsl:for-each select="ns0:AEORegistryKindCode">
								<casdo:AEORegistryKindCode>
									<xsl:value-of select="string(.)"/>
								</casdo:AEORegistryKindCode>
							</xsl:for-each>
						</cacdo:RegisterDocumentIdDetails>
					</xsl:for-each>
				</cacdo:DeclarantDetails>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU">
				<xsl:variable name="var94_ESADoutCUGoodsShipment" select="ns2:ESADout_CUGoodsShipment"/>
				<xsl:variable name="var95_RBOriginCountryCode" select="$var94_ESADoutCUGoodsShipment/ns0:RBOriginCountryCode"/>
				<xsl:variable name="var96_OriginCountryName" select="$var94_ESADoutCUGoodsShipment/ns0:OriginCountryName"/>
				<xsl:variable name="var97_OriginCountryCode" select="$var94_ESADoutCUGoodsShipment/ns0:OriginCountryCode"/>
				<xsl:variable name="var98_ESADoutCUPayments" select="$var94_ESADoutCUGoodsShipment/ns2:ESADout_CUPayments"/>
				<xsl:variable name="var99_ESADoutCUConsigment" select="$var94_ESADoutCUGoodsShipment/ns2:ESADout_CUConsigment"/>
				<xsl:variable name="var100_ESADoutCUMainContractTerms" select="$var94_ESADoutCUGoodsShipment/ns2:ESADout_CUMainContractTerms"/>
				<xsl:variable name="var101_resultof_exists" select="boolean($var95_RBOriginCountryCode)"/>
				<xsl:variable name="var102_resultof_exists" select="boolean($var97_OriginCountryCode)"/>
				<xsl:variable name="var103_resultof_exists" select="boolean($var96_OriginCountryName)"/>
				<cacdo:GDGoodsShipmentDetails>
					<xsl:variable name="var104_result">
						<xsl:for-each select="$var99_ESADoutCUConsigment">
							<xsl:choose>
								<xsl:when test="string(boolean(ns0:RBDispatchCountryCode)) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:variable name="var105_result">
						<xsl:for-each select="$var99_ESADoutCUConsigment">
							<xsl:choose>
								<xsl:when test="string(boolean(ns0:DispatchCountryCode)) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:if test="string((boolean(string($var104_result)) or boolean(string($var105_result)))) != 'false'">
						<cacdo:DepartureCountryDetails>
							<casdo:CACountryCode>
								<xsl:attribute name="codeListId">2021</xsl:attribute>
								<xsl:variable name="var106_result">
									<xsl:for-each select="$var99_ESADoutCUConsigment">
										<xsl:choose>
											<xsl:when test="string(boolean(ns0:DispatchCountryCode)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:choose>
									<xsl:when test="string(boolean(string($var106_result))) != 'false'">
										<xsl:for-each select="$var99_ESADoutCUConsigment/ns0:DispatchCountryCode">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="'00'"/>
									</xsl:otherwise>
								</xsl:choose>
							</casdo:CACountryCode>
							<xsl:for-each select="$var99_ESADoutCUConsigment/ns0:DispatchCountryName">
								<casdo:ShortCountryName>
									<xsl:value-of select="string(.)"/>
								</casdo:ShortCountryName>
							</xsl:for-each>
							<xsl:for-each select="$var99_ESADoutCUConsigment/ns0:RBDispatchCountryCode">
								<csdo:TerritoryCode>
									<xsl:value-of select="string(.)"/>
								</csdo:TerritoryCode>
							</xsl:for-each>
						</cacdo:DepartureCountryDetails>
					</xsl:if>
					<xsl:variable name="var107_result">
						<xsl:for-each select="$var99_ESADoutCUConsigment">
							<xsl:choose>
								<xsl:when test="string(boolean(ns0:RBDestinationCountryCode)) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:variable name="var108_result">
						<xsl:for-each select="$var99_ESADoutCUConsigment">
							<xsl:choose>
								<xsl:when test="string(boolean(ns0:DestinationCountryCode)) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:if test="string((boolean(string($var107_result)) or boolean(string($var108_result)))) != 'false'">
						<cacdo:DestinationCountryDetails>
							<casdo:CACountryCode>
								<xsl:attribute name="codeListId">2021</xsl:attribute>
								<xsl:variable name="var109_result">
									<xsl:for-each select="$var99_ESADoutCUConsigment">
										<xsl:choose>
											<xsl:when test="string(boolean(ns0:DestinationCountryCode)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:choose>
									<xsl:when test="string(boolean(string($var109_result))) != 'false'">
										<xsl:for-each select="$var99_ESADoutCUConsigment/ns0:DestinationCountryCode">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="'00'"/>
									</xsl:otherwise>
								</xsl:choose>
							</casdo:CACountryCode>
							<xsl:for-each select="$var99_ESADoutCUConsigment/ns0:DestinationCountryName">
								<casdo:ShortCountryName>
									<xsl:value-of select="string(.)"/>
								</casdo:ShortCountryName>
							</xsl:for-each>
							<xsl:for-each select="$var99_ESADoutCUConsigment/ns0:RBDestinationCountryCode">
								<csdo:TerritoryCode>
									<xsl:value-of select="string(.)"/>
								</csdo:TerritoryCode>
							</xsl:for-each>
						</cacdo:DestinationCountryDetails>
					</xsl:if>
					<xsl:variable name="var110_result">
						<xsl:for-each select="$var100_ESADoutCUMainContractTerms">
							<xsl:choose>
								<xsl:when test="string(boolean(ns0:TradeCountryCode)) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:variable name="var111_result">
						<xsl:for-each select="$var100_ESADoutCUMainContractTerms">
							<xsl:choose>
								<xsl:when test="string(boolean(ns0:RBCountryCode)) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:if test="string((boolean(string($var110_result)) or boolean(string($var111_result)))) != 'false'">
						<cacdo:TradeCountryDetails>
							<xsl:for-each select="$var100_ESADoutCUMainContractTerms/ns0:TradeCountryCode">
								<casdo:CACountryCode>
									<xsl:attribute name="codeListId">2021</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</casdo:CACountryCode>
							</xsl:for-each>
							<xsl:for-each select="$var100_ESADoutCUMainContractTerms/ns0:RBCountryCode">
								<csdo:TerritoryCode>
									<xsl:value-of select="string(.)"/>
								</csdo:TerritoryCode>
							</xsl:for-each>
						</cacdo:TradeCountryDetails>
					</xsl:if>
					<xsl:for-each select="$var100_ESADoutCUMainContractTerms/ns0:CUESADDeliveryTerms">
						<xsl:variable name="var112_DeliveryPlace" select="ns1:DeliveryPlace"/>
						<xsl:variable name="var113_resultof_exists" select="boolean($var112_DeliveryPlace)"/>
						<cacdo:DeliveryTermsDetails>
							<xsl:for-each select="ns1:DeliveryTermsStringCode">
								<casdo:DeliveryTermsCode>
									<xsl:attribute name="codeListId">2014</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</casdo:DeliveryTermsCode>
							</xsl:for-each>
							<xsl:if test="string(((string($var113_resultof_exists) != 'false') or boolean(ns1:TransferPlace))) != 'false'">
								<xsl:variable name="var115_result">
									<xsl:choose>
										<xsl:when test="string((string($var113_resultof_exists) != 'false')) != 'false'">
											<xsl:for-each select="$var112_DeliveryPlace">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var114_TransferPlace" select="ns1:TransferPlace"/>
											<xsl:if test="string(boolean($var114_TransferPlace)) != 'false'">
												<xsl:for-each select="$var114_TransferPlace">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:if>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:variable>
								<casdo:PlaceName>
									<xsl:value-of select="substring($var115_result, '1', '120')"/>
								</casdo:PlaceName>
							</xsl:if>
							<xsl:for-each select="ns1:DeliveryTermsRBCode">
								<casdo:DeliveryKindCode>
									<xsl:value-of select="string(.)"/>
								</casdo:DeliveryKindCode>
							</xsl:for-each>
						</cacdo:DeliveryTermsDetails>
					</xsl:for-each>
					<xsl:for-each select="$var100_ESADoutCUMainContractTerms">
						<xsl:variable name="var116_cur" select="."/>
						<xsl:for-each select="ns0:TotalInvoiceAmount">
							<xsl:variable name="var3_ContractCurrencyCode" select="$var116_cur/ns0:ContractCurrencyCode"/>
							<casdo:CAValueAmount>
								<xsl:attribute name="currencyCode"><xsl:choose><xsl:when test="string(boolean($var3_ContractCurrencyCode)) != 'false'"><xsl:for-each select="$var3_ContractCurrencyCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'RUB'"/></xsl:otherwise></xsl:choose></xsl:attribute>
								<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
								<xsl:value-of select="string(number(string(.)))"/>
							</casdo:CAValueAmount>
						</xsl:for-each>
					</xsl:for-each>
					<xsl:for-each select="$var100_ESADoutCUMainContractTerms">
						<xsl:variable name="var117_cur" select="."/>
						<xsl:for-each select="ns0:TotalAmount">
							<xsl:variable name="var5_ContractCurrencyCode" select="$var117_cur/ns0:ContractCurrencyCode"/>
							<casdo:TotalAmount>
								<xsl:attribute name="currencyCode"><xsl:choose><xsl:when test="string(boolean($var5_ContractCurrencyCode)) != 'false'"><xsl:for-each select="$var5_ContractCurrencyCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'RUB'"/></xsl:otherwise></xsl:choose></xsl:attribute>
								<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
								<xsl:value-of select="string(number(string(.)))"/>
							</casdo:TotalAmount>
						</xsl:for-each>
					</xsl:for-each>
					<xsl:for-each select="$var100_ESADoutCUMainContractTerms">
						<xsl:variable name="var118_cur" select="."/>
						<xsl:for-each select="ns0:ContractCurrencyRate">
							<xsl:variable name="var7_ContractCurrencyCode" select="$var118_cur/ns0:ContractCurrencyCode"/>
							<casdo:ExchangeRate>
								<xsl:attribute name="currencyCode"><xsl:choose><xsl:when test="string(boolean($var7_ContractCurrencyCode)) != 'false'"><xsl:for-each select="$var7_ContractCurrencyCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'RUB'"/></xsl:otherwise></xsl:choose></xsl:attribute>
								<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
								<xsl:for-each select="$var118_cur/ns0:CurrencyQuantity">
									<xsl:attribute name="scaleNumber"><xsl:value-of select="string((string-length(string(number(string(.)))) - number('1')))"/></xsl:attribute>
								</xsl:for-each>
								<xsl:value-of select="string(number(string(.)))"/>
							</casdo:ExchangeRate>
						</xsl:for-each>
					</xsl:for-each>
					<xsl:for-each select="$var94_ESADoutCUGoodsShipment/ns2:ESADout_CUConsignor">
						<xsl:variable name="var124_RFOrganizationFeatures" select="ns1:RFOrganizationFeatures"/>
						<xsl:variable name="var125_CommunicationDetails" select="ns4:CommunicationDetails"/>
						<xsl:variable name="var126_result">
							<xsl:for-each select="$var124_RFOrganizationFeatures">
								<xsl:choose>
									<xsl:when test="string(boolean(ns1:OGRN)) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var127_resultof_any" select="boolean(string($var126_result))"/>
						<xsl:variable name="var128_result">
							<xsl:for-each select="$var124_RFOrganizationFeatures">
								<xsl:choose>
									<xsl:when test="string(boolean(ns1:KPP)) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var129_resultof_any" select="boolean(string($var128_result))"/>
						<xsl:variable name="var130_result">
							<xsl:for-each select="$var124_RFOrganizationFeatures">
								<xsl:choose>
									<xsl:when test="string(boolean(ns1:INN)) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var131_resultof_any" select="boolean(string($var130_result))"/>
						<cacdo:ConsignorDetails>
							<xsl:for-each select="ns4:CountryA2Code">
								<csdo:UnifiedCountryCode>
									<xsl:attribute name="codeListId">2021</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</csdo:UnifiedCountryCode>
							</xsl:for-each>
							<xsl:for-each select="ns1:OrganizationName">
								<csdo:SubjectName>
									<xsl:value-of select="string(.)"/>
								</csdo:SubjectName>
							</xsl:for-each>
							<xsl:for-each select="ns1:ShortName">
								<csdo:SubjectBriefName>
									<xsl:value-of select="string(.)"/>
								</csdo:SubjectBriefName>
							</xsl:for-each>
							<xsl:for-each select="ns4:BusinessEntityTypeCode">
								<xsl:variable name="var132_CodeListId" select="ns4:CodeListId"/>
								<csdo:BusinessEntityTypeCode>
									<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var132_CodeListId)) != 'false'"><xsl:for-each select="$var132_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
									<xsl:value-of select="string(ns4:UnifiedCode)"/>
								</csdo:BusinessEntityTypeCode>
							</xsl:for-each>
							<xsl:for-each select="ns4:BusinessEntityTypeName">
								<csdo:BusinessEntityTypeName>
									<xsl:value-of select="string(.)"/>
								</csdo:BusinessEntityTypeName>
							</xsl:for-each>
							<xsl:variable name="var142_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var127_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var133_result">
											<xsl:for-each select="$var124_RFOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:OGRN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var133_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var134_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
										<xsl:variable name="var135_result">
											<xsl:for-each select="$var134_KGOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:choose>
											<xsl:when test="string(boolean(string($var135_result))) != 'false'">
												<xsl:variable name="var136_result">
													<xsl:for-each select="$var134_KGOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var136_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="false()"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var142_result) != 'false')) != 'false'">
								<xsl:variable name="var139_val">
									<xsl:choose>
										<xsl:when test="string((string((string($var127_resultof_any) != 'false')) != 'false')) != 'false'">
											<xsl:for-each select="$var124_RFOrganizationFeatures/ns1:OGRN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var137_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
											<xsl:variable name="var138_result">
												<xsl:for-each select="$var137_KGOrganizationFeatures">
													<xsl:choose>
														<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
															<xsl:value-of select="'1'"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="''"/>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:for-each>
											</xsl:variable>
											<xsl:if test="string(boolean(string($var138_result))) != 'false'">
												<xsl:for-each select="$var137_KGOrganizationFeatures/ns1:KGOKPO">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:if>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:variable>
								<xsl:variable name="var140_" select="string(string-length(string($var139_val)))"/>
								<xsl:variable name="var141_resultof_equal" select="($var140_ = '13')"/>
								<csdo:BusinessEntityId>
									<xsl:if test="string(((string($var141_resultof_equal) != 'false') or (($var140_ = '15') or ($var140_ = '8')))) != 'false'">
										<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var141_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var140_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var140_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
									</xsl:if>
									<xsl:value-of select="string($var139_val)"/>
								</csdo:BusinessEntityId>
							</xsl:if>
							<xsl:for-each select="ns4:UITN">
								<xsl:variable name="UITN_Country_CountryCode" select="ns4:CountryCode"/>
								<casdo:CAUniqueCustomsNumberId>
									<xsl:for-each select="$UITN_Country_CountryCode">
										<xsl:attribute name="countryCode"><xsl:value-of select="string(.)"/></xsl:attribute>
									</xsl:for-each>
									<xsl:if test="string(boolean($UITN_Country_CountryCode)) != 'false'">
										<xsl:attribute name="countryCodeListId">2021</xsl:attribute>
									</xsl:if>
									<xsl:value-of select="string(ns4:UITNCode)"/>
								</casdo:CAUniqueCustomsNumberId>
							</xsl:for-each>
							<xsl:variable name="var164_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var131_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var143_result">
											<xsl:for-each select="$var124_RFOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:INN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var143_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var144_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
										<xsl:variable name="var145_result">
											<xsl:for-each select="$var144_RKOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:choose>
											<xsl:when test="string(boolean(string($var145_result))) != 'false'">
												<xsl:variable name="var146_result">
													<xsl:for-each select="$var144_RKOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:BIN)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var146_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var147_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
												<xsl:variable name="var148_result">
													<xsl:for-each select="$var147_RBOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:choose>
													<xsl:when test="string(boolean(string($var148_result))) != 'false'">
														<xsl:variable name="var149_result">
															<xsl:for-each select="$var147_RBOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:value-of select="boolean(string($var149_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var150_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
														<xsl:variable name="var151_result">
															<xsl:for-each select="$var150_RAOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:choose>
															<xsl:when test="string(boolean(string($var151_result))) != 'false'">
																<xsl:variable name="var152_result">
																	<xsl:for-each select="$var150_RAOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:value-of select="boolean(string($var152_result))"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:variable name="var153_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																<xsl:variable name="var154_result">
																	<xsl:for-each select="$var153_KGOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:choose>
																	<xsl:when test="string(boolean(string($var154_result))) != 'false'">
																		<xsl:variable name="var155_result">
																			<xsl:for-each select="$var153_KGOrganizationFeatures">
																				<xsl:choose>
																					<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																						<xsl:value-of select="'1'"/>
																					</xsl:when>
																					<xsl:otherwise>
																						<xsl:value-of select="''"/>
																					</xsl:otherwise>
																				</xsl:choose>
																			</xsl:for-each>
																		</xsl:variable>
																		<xsl:value-of select="boolean(string($var155_result))"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="false()"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var164_result) != 'false')) != 'false'">
								<csdo:TaxpayerId>
									<xsl:choose>
										<xsl:when test="string((string((string($var131_resultof_any) != 'false')) != 'false')) != 'false'">
											<xsl:for-each select="$var124_RFOrganizationFeatures/ns1:INN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var156_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
											<xsl:variable name="var157_result">
												<xsl:for-each select="$var156_RKOrganizationFeatures">
													<xsl:choose>
														<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
															<xsl:value-of select="'1'"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="''"/>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:for-each>
											</xsl:variable>
											<xsl:choose>
												<xsl:when test="string(boolean(string($var157_result))) != 'false'">
													<xsl:for-each select="$var156_RKOrganizationFeatures/ns1:BIN">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var158_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
													<xsl:variable name="var159_result">
														<xsl:for-each select="$var158_RBOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:choose>
														<xsl:when test="string(boolean(string($var159_result))) != 'false'">
															<xsl:for-each select="$var158_RBOrganizationFeatures/ns1:UNP">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var160_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
															<xsl:variable name="var161_result">
																<xsl:for-each select="$var160_RAOrganizationFeatures">
																	<xsl:choose>
																		<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																			<xsl:value-of select="'1'"/>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:value-of select="''"/>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:for-each>
															</xsl:variable>
															<xsl:choose>
																<xsl:when test="string(boolean(string($var161_result))) != 'false'">
																	<xsl:for-each select="$var160_RAOrganizationFeatures/ns1:UNN">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:variable name="var162_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																	<xsl:variable name="var163_result">
																		<xsl:for-each select="$var162_KGOrganizationFeatures">
																			<xsl:choose>
																				<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																					<xsl:value-of select="'1'"/>
																				</xsl:when>
																				<xsl:otherwise>
																					<xsl:value-of select="''"/>
																				</xsl:otherwise>
																			</xsl:choose>
																		</xsl:for-each>
																	</xsl:variable>
																	<xsl:if test="string(boolean(string($var163_result))) != 'false'">
																		<xsl:for-each select="$var162_KGOrganizationFeatures/ns1:KGINN">
																			<xsl:value-of select="string(.)"/>
																		</xsl:for-each>
																	</xsl:if>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:otherwise>
									</xsl:choose>
								</csdo:TaxpayerId>
							</xsl:if>
							<xsl:variable name="var166_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var129_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var165_result">
											<xsl:for-each select="$var124_RFOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:KPP)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var165_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="false()"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var166_result) != 'false')) != 'false'">
								<csdo:TaxRegistrationReasonCode>
									<xsl:if test="string((string((string($var129_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:for-each select="$var124_RFOrganizationFeatures/ns1:KPP">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:if>
								</csdo:TaxRegistrationReasonCode>
							</xsl:if>
							<xsl:for-each select="ns4:PersonId">
								<casdo:PersonId>
									<xsl:value-of select="string(.)"/>
								</casdo:PersonId>
							</xsl:for-each>
							<xsl:for-each select="ns4:IdentityCard">
								<xsl:variable name="var167_CountryCode" select="ns4:CountryCode"/>
								<xsl:variable name="var168_IdentityCardName" select="ns4:IdentityCardName"/>
								<xsl:variable name="var169_IdentityCardNumber" select="ns4:IdentityCardNumber"/>
								<xsl:variable name="var170_resultof_exists" select="boolean($var168_IdentityCardName)"/>
								<ccdo:IdentityDocV3Details>
									<csdo:UnifiedCountryCode>
										<xsl:attribute name="codeListId">2021</xsl:attribute>
										<xsl:choose>
											<xsl:when test="string(boolean($var167_CountryCode)) != 'false'">
												<xsl:for-each select="$var167_CountryCode">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="'AA'"/>
											</xsl:otherwise>
										</xsl:choose>
									</csdo:UnifiedCountryCode>
									<xsl:for-each select="ns4:IdentityCardCode">
										<xsl:variable name="var_lenght_code_identify" select="string(.)"/>
										<csdo:IdentityDocKindCode>
											<xsl:if test="string((string(string-length($var_lenght_code_identify)) = '7')) != 'false'"/>
											<xsl:value-of select="$var_lenght_code_identify"/>
										</csdo:IdentityDocKindCode>
									</xsl:for-each>
									<xsl:if test="string(((string($var170_resultof_exists) != 'false') or boolean(ns4:FullIdentityCardName))) != 'false'">
										<csdo:DocKindName>
											<xsl:choose>
												<xsl:when test="string((string($var170_resultof_exists) != 'false')) != 'false'">
													<xsl:for-each select="$var168_IdentityCardName">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var171_FullIdentityCardName" select="ns4:FullIdentityCardName"/>
													<xsl:if test="string(boolean($var171_FullIdentityCardName)) != 'false'">
														<xsl:for-each select="$var171_FullIdentityCardName">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:if>
												</xsl:otherwise>
											</xsl:choose>
										</csdo:DocKindName>
									</xsl:if>
									<xsl:for-each select="ns4:IdentityCardSeries">
										<csdo:DocSeriesId>
											<xsl:value-of select="string(.)"/>
										</csdo:DocSeriesId>
									</xsl:for-each>
									<csdo:DocId>
										<xsl:choose>
											<xsl:when test="string(boolean($var169_IdentityCardNumber)) != 'false'">
												<xsl:for-each select="$var169_IdentityCardNumber">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="'не указано'"/>
											</xsl:otherwise>
										</xsl:choose>
									</csdo:DocId>
									<xsl:for-each select="ns4:IdentityCardDate">
										<csdo:DocCreationDate>
											<xsl:value-of select="string(.)"/>
										</csdo:DocCreationDate>
									</xsl:for-each>
									<xsl:for-each select="ns4:DocValidityDate">
										<csdo:DocValidityDate>
											<xsl:value-of select="string(.)"/>
										</csdo:DocValidityDate>
									</xsl:for-each>
									<xsl:for-each select="ns4:AuthorityId">
										<csdo:AuthorityId>
											<xsl:value-of select="string(.)"/>
										</csdo:AuthorityId>
									</xsl:for-each>
									<xsl:for-each select="ns4:OrganizationName">
										<csdo:AuthorityName>
											<xsl:value-of select="string(.)"/>
										</csdo:AuthorityName>
									</xsl:for-each>
								</ccdo:IdentityDocV3Details>
							</xsl:for-each>
							<xsl:for-each select="ns4:SubjectAddressDetails">
								<ccdo:SubjectAddressDetails>
									<xsl:for-each select="ns4:AddressKindCode">
										<csdo:AddressKindCode>
											<xsl:value-of select="string(.)"/>
										</csdo:AddressKindCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:CountryCode">
										<csdo:UnifiedCountryCode>
											<xsl:attribute name="codeListId">2021</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</csdo:UnifiedCountryCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:TerritoryCode">
										<csdo:TerritoryCode>
											<xsl:value-of select="string(.)"/>
										</csdo:TerritoryCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:Region">
										<csdo:RegionName>
											<xsl:value-of select="string(.)"/>
										</csdo:RegionName>
									</xsl:for-each>
									<xsl:for-each select="ns4:District">
										<csdo:DistrictName>
											<xsl:value-of select="string(.)"/>
										</csdo:DistrictName>
									</xsl:for-each>
									<xsl:for-each select="ns4:Town">
										<csdo:CityName>
											<xsl:value-of select="string(.)"/>
										</csdo:CityName>
									</xsl:for-each>
									<xsl:for-each select="ns4:City">
										<csdo:SettlementName>
											<xsl:value-of select="string(.)"/>
										</csdo:SettlementName>
									</xsl:for-each>
									<xsl:for-each select="ns4:StreetHouse">
										<csdo:StreetName>
											<xsl:value-of select="string(.)"/>
										</csdo:StreetName>
									</xsl:for-each>
									<xsl:for-each select="ns4:House">
										<csdo:BuildingNumberId>
											<xsl:value-of select="string(.)"/>
										</csdo:BuildingNumberId>
									</xsl:for-each>
									<xsl:for-each select="ns4:Room">
										<csdo:RoomNumberId>
											<xsl:value-of select="string(.)"/>
										</csdo:RoomNumberId>
									</xsl:for-each>
									<xsl:for-each select="ns4:PostalCode">
										<xsl:variable name="var172_resultof_cast" select="string(.)"/>
										<csdo:PostCode>
											<xsl:choose>
												<xsl:when test="string(($var172_resultof_cast = '.')) != 'false'">
													<xsl:value-of select="'000'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="$var172_resultof_cast"/>
												</xsl:otherwise>
											</xsl:choose>
										</csdo:PostCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:PostOfficeBoxId">
										<csdo:PostOfficeBoxId>
											<xsl:value-of select="string(.)"/>
										</csdo:PostOfficeBoxId>
									</xsl:for-each>
								</ccdo:SubjectAddressDetails>
							</xsl:for-each>
							<xsl:for-each select="$var125_CommunicationDetails/ns1:Phone">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var125_CommunicationDetails/ns1:Fax">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var125_CommunicationDetails/ns1:Telex">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var125_CommunicationDetails/ns1:E_mail">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>EM</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>e-mail</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="ns4:SubjectBranch">
								<xsl:variable name="var173_RFOrganizationFeatures" select="ns1:RFOrganizationFeatures"/>
								<xsl:variable name="var174_CommunicationDetails" select="ns4:CommunicationDetails"/>
								<xsl:variable name="var175_result">
									<xsl:for-each select="$var173_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns1:INN)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:variable name="var176_resultof_any" select="boolean(string($var175_result))"/>
								<xsl:variable name="var177_result">
									<xsl:for-each select="$var173_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns1:OGRN)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:variable name="var178_resultof_any" select="boolean(string($var177_result))"/>
								<xsl:variable name="var179_result">
									<xsl:for-each select="$var173_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns1:KPP)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:variable name="var180_resultof_any" select="boolean(string($var179_result))"/>
								<cacdo:SubjectBranchDetails>
									<xsl:for-each select="ns4:CountryA2Code">
										<csdo:UnifiedCountryCode>
											<xsl:attribute name="codeListId">2021</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</csdo:UnifiedCountryCode>
									</xsl:for-each>
									<xsl:for-each select="ns1:OrganizationName">
										<csdo:SubjectName>
											<xsl:value-of select="string(.)"/>
										</csdo:SubjectName>
									</xsl:for-each>
									<xsl:for-each select="ns1:ShortName">
										<csdo:SubjectBriefName>
											<xsl:value-of select="string(.)"/>
										</csdo:SubjectBriefName>
									</xsl:for-each>
									<xsl:for-each select="ns4:BusinessEntityTypeCode">
										<xsl:variable name="var181_CodeListId" select="ns4:CodeListId"/>
										<csdo:BusinessEntityTypeCode>
											<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var181_CodeListId)) != 'false'"><xsl:for-each select="$var181_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
											<xsl:value-of select="string(ns4:UnifiedCode)"/>
										</csdo:BusinessEntityTypeCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:BusinessEntityTypeName">
										<csdo:BusinessEntityTypeName>
											<xsl:value-of select="string(.)"/>
										</csdo:BusinessEntityTypeName>
									</xsl:for-each>
									<xsl:variable name="var191_result">
										<xsl:choose>
											<xsl:when test="string((string((string($var178_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:variable name="var182_result">
													<xsl:for-each select="$var173_RFOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:OGRN)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var182_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var183_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
												<xsl:variable name="var184_result">
													<xsl:for-each select="$var183_KGOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:choose>
													<xsl:when test="string(boolean(string($var184_result))) != 'false'">
														<xsl:variable name="var185_result">
															<xsl:for-each select="$var183_KGOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:value-of select="boolean(string($var185_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="false()"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:variable>
									<xsl:if test="string((string($var191_result) != 'false')) != 'false'">
										<xsl:variable name="var188_val">
											<xsl:choose>
												<xsl:when test="string((string((string($var178_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:for-each select="$var173_RFOrganizationFeatures/ns1:OGRN">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var186_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
													<xsl:variable name="var187_result">
														<xsl:for-each select="$var186_KGOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:if test="string(boolean(string($var187_result))) != 'false'">
														<xsl:for-each select="$var186_KGOrganizationFeatures/ns1:KGOKPO">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:if>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:variable>
										<xsl:variable name="var189_" select="string(string-length(string($var188_val)))"/>
										<xsl:variable name="var190_resultof_equal" select="($var189_ = '13')"/>
										<csdo:BusinessEntityId>
											<xsl:if test="string(((string($var190_resultof_equal) != 'false') or (($var189_ = '15') or ($var189_ = '8')))) != 'false'">
												<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var190_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var189_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var189_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
											</xsl:if>
											<xsl:value-of select="string($var188_val)"/>
										</csdo:BusinessEntityId>
									</xsl:if>
									<xsl:for-each select="ns4:UITN">
										<xsl:variable name="UITN_Country_CountryCode" select="ns4:CountryCode"/>
										<casdo:CAUniqueCustomsNumberId>
											<xsl:for-each select="$UITN_Country_CountryCode">
												<xsl:attribute name="countryCode"><xsl:value-of select="string(.)"/></xsl:attribute>
											</xsl:for-each>
											<xsl:if test="string(boolean($UITN_Country_CountryCode)) != 'false'">
												<xsl:attribute name="countryCodeListId">2021</xsl:attribute>
											</xsl:if>
											<xsl:value-of select="string(ns4:UITNCode)"/>
										</casdo:CAUniqueCustomsNumberId>
									</xsl:for-each>
									<xsl:variable name="var213_result">
										<xsl:choose>
											<xsl:when test="string((string((string($var176_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:variable name="var192_result">
													<xsl:for-each select="$var173_RFOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:INN)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var192_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var193_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
												<xsl:variable name="var194_result">
													<xsl:for-each select="$var193_RKOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:choose>
													<xsl:when test="string(boolean(string($var194_result))) != 'false'">
														<xsl:variable name="var195_result">
															<xsl:for-each select="$var193_RKOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:BIN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:value-of select="boolean(string($var195_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var196_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
														<xsl:variable name="var197_result">
															<xsl:for-each select="$var196_RBOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:choose>
															<xsl:when test="string(boolean(string($var197_result))) != 'false'">
																<xsl:variable name="var198_result">
																	<xsl:for-each select="$var196_RBOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:value-of select="boolean(string($var198_result))"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:variable name="var199_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
																<xsl:variable name="var200_result">
																	<xsl:for-each select="$var199_RAOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:choose>
																	<xsl:when test="string(boolean(string($var200_result))) != 'false'">
																		<xsl:variable name="var201_result">
																			<xsl:for-each select="$var199_RAOrganizationFeatures">
																				<xsl:choose>
																					<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																						<xsl:value-of select="'1'"/>
																					</xsl:when>
																					<xsl:otherwise>
																						<xsl:value-of select="''"/>
																					</xsl:otherwise>
																				</xsl:choose>
																			</xsl:for-each>
																		</xsl:variable>
																		<xsl:value-of select="boolean(string($var201_result))"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:variable name="var202_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																		<xsl:variable name="var203_result">
																			<xsl:for-each select="$var202_KGOrganizationFeatures">
																				<xsl:choose>
																					<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																						<xsl:value-of select="'1'"/>
																					</xsl:when>
																					<xsl:otherwise>
																						<xsl:value-of select="''"/>
																					</xsl:otherwise>
																				</xsl:choose>
																			</xsl:for-each>
																		</xsl:variable>
																		<xsl:choose>
																			<xsl:when test="string(boolean(string($var203_result))) != 'false'">
																				<xsl:variable name="var204_result">
																					<xsl:for-each select="$var202_KGOrganizationFeatures">
																						<xsl:choose>
																							<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																								<xsl:value-of select="'1'"/>
																							</xsl:when>
																							<xsl:otherwise>
																								<xsl:value-of select="''"/>
																							</xsl:otherwise>
																						</xsl:choose>
																					</xsl:for-each>
																				</xsl:variable>
																				<xsl:value-of select="boolean(string($var204_result))"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="false()"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:variable>
									<xsl:if test="string((string($var213_result) != 'false')) != 'false'">
										<csdo:TaxpayerId>
											<xsl:choose>
												<xsl:when test="string((string((string($var176_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:for-each select="$var173_RFOrganizationFeatures/ns1:INN">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var205_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
													<xsl:variable name="var206_result">
														<xsl:for-each select="$var205_RKOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:choose>
														<xsl:when test="string(boolean(string($var206_result))) != 'false'">
															<xsl:for-each select="$var205_RKOrganizationFeatures/ns1:BIN">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var207_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
															<xsl:variable name="var208_result">
																<xsl:for-each select="$var207_RBOrganizationFeatures">
																	<xsl:choose>
																		<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																			<xsl:value-of select="'1'"/>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:value-of select="''"/>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:for-each>
															</xsl:variable>
															<xsl:choose>
																<xsl:when test="string(boolean(string($var208_result))) != 'false'">
																	<xsl:for-each select="$var207_RBOrganizationFeatures/ns1:UNP">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:variable name="var209_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
																	<xsl:variable name="var210_result">
																		<xsl:for-each select="$var209_RAOrganizationFeatures">
																			<xsl:choose>
																				<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																					<xsl:value-of select="'1'"/>
																				</xsl:when>
																				<xsl:otherwise>
																					<xsl:value-of select="''"/>
																				</xsl:otherwise>
																			</xsl:choose>
																		</xsl:for-each>
																	</xsl:variable>
																	<xsl:choose>
																		<xsl:when test="string(boolean(string($var210_result))) != 'false'">
																			<xsl:for-each select="$var209_RAOrganizationFeatures/ns1:UNN">
																				<xsl:value-of select="string(.)"/>
																			</xsl:for-each>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:variable name="var211_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																			<xsl:variable name="var212_result">
																				<xsl:for-each select="$var211_KGOrganizationFeatures">
																					<xsl:choose>
																						<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																							<xsl:value-of select="'1'"/>
																						</xsl:when>
																						<xsl:otherwise>
																							<xsl:value-of select="''"/>
																						</xsl:otherwise>
																					</xsl:choose>
																				</xsl:for-each>
																			</xsl:variable>
																			<xsl:if test="string(boolean(string($var212_result))) != 'false'">
																				<xsl:for-each select="$var211_KGOrganizationFeatures/ns1:KGINN">
																					<xsl:value-of select="string(.)"/>
																				</xsl:for-each>
																			</xsl:if>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:otherwise>
											</xsl:choose>
										</csdo:TaxpayerId>
									</xsl:if>
									<xsl:variable name="var215_result">
										<xsl:choose>
											<xsl:when test="string((string((string($var180_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:variable name="var214_result">
													<xsl:for-each select="$var173_RFOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:KPP)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var214_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="false()"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:variable>
									<xsl:if test="string((string($var215_result) != 'false')) != 'false'">
										<csdo:TaxRegistrationReasonCode>
											<xsl:if test="string((string((string($var180_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:for-each select="$var173_RFOrganizationFeatures/ns1:KPP">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:if>
										</csdo:TaxRegistrationReasonCode>
									</xsl:if>
									<xsl:for-each select="ns4:SubjectAddressDetails">
										<ccdo:SubjectAddressDetails>
											<xsl:for-each select="ns4:AddressKindCode">
												<csdo:AddressKindCode>
													<xsl:value-of select="string(.)"/>
												</csdo:AddressKindCode>
											</xsl:for-each>
											<xsl:for-each select="ns4:CountryCode">
												<csdo:UnifiedCountryCode>
													<xsl:attribute name="codeListId">2021</xsl:attribute>
													<xsl:value-of select="string(.)"/>
												</csdo:UnifiedCountryCode>
											</xsl:for-each>
											<xsl:for-each select="ns4:TerritoryCode">
												<csdo:TerritoryCode>
													<xsl:value-of select="string(.)"/>
												</csdo:TerritoryCode>
											</xsl:for-each>
											<xsl:for-each select="ns4:Region">
												<csdo:RegionName>
													<xsl:value-of select="string(.)"/>
												</csdo:RegionName>
											</xsl:for-each>
											<xsl:for-each select="ns4:District">
												<csdo:DistrictName>
													<xsl:value-of select="string(.)"/>
												</csdo:DistrictName>
											</xsl:for-each>
											<xsl:for-each select="ns4:Town">
												<csdo:CityName>
													<xsl:value-of select="string(.)"/>
												</csdo:CityName>
											</xsl:for-each>
											<xsl:for-each select="ns4:City">
												<csdo:SettlementName>
													<xsl:value-of select="string(.)"/>
												</csdo:SettlementName>
											</xsl:for-each>
											<xsl:for-each select="ns4:StreetHouse">
												<csdo:StreetName>
													<xsl:value-of select="string(.)"/>
												</csdo:StreetName>
											</xsl:for-each>
											<xsl:for-each select="ns4:House">
												<csdo:BuildingNumberId>
													<xsl:value-of select="string(.)"/>
												</csdo:BuildingNumberId>
											</xsl:for-each>
											<xsl:for-each select="ns4:Room">
												<csdo:RoomNumberId>
													<xsl:value-of select="string(.)"/>
												</csdo:RoomNumberId>
											</xsl:for-each>
											<xsl:for-each select="ns4:PostalCode">
												<xsl:variable name="var216_resultof_cast" select="string(.)"/>
												<csdo:PostCode>
													<xsl:choose>
														<xsl:when test="string(($var216_resultof_cast = '.')) != 'false'">
															<xsl:value-of select="'000'"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="$var216_resultof_cast"/>
														</xsl:otherwise>
													</xsl:choose>
												</csdo:PostCode>
											</xsl:for-each>
											<xsl:for-each select="ns4:PostOfficeBoxId">
												<csdo:PostOfficeBoxId>
													<xsl:value-of select="string(.)"/>
												</csdo:PostOfficeBoxId>
											</xsl:for-each>
										</ccdo:SubjectAddressDetails>
									</xsl:for-each>
									<xsl:for-each select="$var174_CommunicationDetails/ns1:Phone">
										<ccdo:CommunicationDetails>
											<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
											<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
											<csdo:CommunicationChannelId>
												<xsl:value-of select="string(.)"/>
											</csdo:CommunicationChannelId>
										</ccdo:CommunicationDetails>
									</xsl:for-each>
									<xsl:for-each select="$var174_CommunicationDetails/ns1:Fax">
										<ccdo:CommunicationDetails>
											<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
											<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
											<csdo:CommunicationChannelId>
												<xsl:value-of select="string(.)"/>
											</csdo:CommunicationChannelId>
										</ccdo:CommunicationDetails>
									</xsl:for-each>
									<xsl:for-each select="$var174_CommunicationDetails/ns1:Telex">
										<ccdo:CommunicationDetails>
											<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
											<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
											<csdo:CommunicationChannelId>
												<xsl:value-of select="string(.)"/>
											</csdo:CommunicationChannelId>
										</ccdo:CommunicationDetails>
									</xsl:for-each>
									<xsl:for-each select="$var174_CommunicationDetails/ns1:E_mail">
										<ccdo:CommunicationDetails>
											<csdo:CommunicationChannelCode>EM</csdo:CommunicationChannelCode>
											<csdo:CommunicationChannelName>e-mail</csdo:CommunicationChannelName>
											<csdo:CommunicationChannelId>
												<xsl:value-of select="string(.)"/>
											</csdo:CommunicationChannelId>
										</ccdo:CommunicationDetails>
									</xsl:for-each>
								</cacdo:SubjectBranchDetails>
							</xsl:for-each>
							<xsl:for-each select="ns3:EqualIndicator">
								<xsl:variable name="var217_resultof_cast" select="string(.)"/>
								<casdo:EqualIndicator>
									<xsl:value-of select="string(((normalize-space($var217_resultof_cast) = 'true') or (normalize-space($var217_resultof_cast) = '1')))"/>
								</casdo:EqualIndicator>
							</xsl:for-each>
							<xsl:for-each select="ns3:ExchangePostOfficeCode">
								<casdo:ExchangePostOfficeCode>
									<xsl:value-of select="string(.)"/>
								</casdo:ExchangePostOfficeCode>
							</xsl:for-each>
							<xsl:for-each select="ns3:SubjectAdditionalCode">
								<casdo:SubjectAdditionalCode>
									<xsl:value-of select="string(.)"/>
								</casdo:SubjectAdditionalCode>
							</xsl:for-each>
						</cacdo:ConsignorDetails>
					</xsl:for-each>
					<xsl:for-each select="$var94_ESADoutCUGoodsShipment/ns2:ESADout_CUConsignee">
						<xsl:variable name="var218_CommunicationDetails" select="ns4:CommunicationDetails"/>
						<xsl:variable name="var219_RFOrganizationFeatures" select="ns1:RFOrganizationFeatures"/>
						<xsl:variable name="var220_result">
							<xsl:for-each select="$var219_RFOrganizationFeatures">
								<xsl:choose>
									<xsl:when test="string(boolean(ns1:OGRN)) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var221_resultof_any" select="boolean(string($var220_result))"/>
						<xsl:variable name="var222_result">
							<xsl:for-each select="$var219_RFOrganizationFeatures">
								<xsl:choose>
									<xsl:when test="string(boolean(ns1:KPP)) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var223_resultof_any" select="boolean(string($var222_result))"/>
						<xsl:variable name="var224_result">
							<xsl:for-each select="$var219_RFOrganizationFeatures">
								<xsl:choose>
									<xsl:when test="string(boolean(ns1:INN)) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var225_resultof_any" select="boolean(string($var224_result))"/>
						<cacdo:ConsigneeDetails>
							<xsl:for-each select="ns4:CountryA2Code">
								<csdo:UnifiedCountryCode>
									<xsl:attribute name="codeListId">2021</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</csdo:UnifiedCountryCode>
							</xsl:for-each>
							<xsl:for-each select="ns1:OrganizationName">
								<csdo:SubjectName>
									<xsl:value-of select="string(.)"/>
								</csdo:SubjectName>
							</xsl:for-each>
							<xsl:for-each select="ns1:ShortName">
								<csdo:SubjectBriefName>
									<xsl:value-of select="string(.)"/>
								</csdo:SubjectBriefName>
							</xsl:for-each>
							<xsl:for-each select="ns4:BusinessEntityTypeCode">
								<xsl:variable name="var226_CodeListId" select="ns4:CodeListId"/>
								<csdo:BusinessEntityTypeCode>
									<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var226_CodeListId)) != 'false'"><xsl:for-each select="$var226_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
									<xsl:value-of select="string(ns4:UnifiedCode)"/>
								</csdo:BusinessEntityTypeCode>
							</xsl:for-each>
							<xsl:for-each select="ns4:BusinessEntityTypeName">
								<csdo:BusinessEntityTypeName>
									<xsl:value-of select="string(.)"/>
								</csdo:BusinessEntityTypeName>
							</xsl:for-each>
							<xsl:variable name="var236_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var221_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var227_result">
											<xsl:for-each select="$var219_RFOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:OGRN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var227_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var228_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
										<xsl:variable name="var229_result">
											<xsl:for-each select="$var228_KGOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:choose>
											<xsl:when test="string(boolean(string($var229_result))) != 'false'">
												<xsl:variable name="var230_result">
													<xsl:for-each select="$var228_KGOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var230_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="false()"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var236_result) != 'false')) != 'false'">
								<xsl:variable name="var233_val">
									<xsl:choose>
										<xsl:when test="string((string((string($var221_resultof_any) != 'false')) != 'false')) != 'false'">
											<xsl:for-each select="$var219_RFOrganizationFeatures/ns1:OGRN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var231_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
											<xsl:variable name="var232_result">
												<xsl:for-each select="$var231_KGOrganizationFeatures">
													<xsl:choose>
														<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
															<xsl:value-of select="'1'"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="''"/>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:for-each>
											</xsl:variable>
											<xsl:if test="string(boolean(string($var232_result))) != 'false'">
												<xsl:for-each select="$var231_KGOrganizationFeatures/ns1:KGOKPO">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:if>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:variable>
								<xsl:variable name="var234_" select="string(string-length(string($var233_val)))"/>
								<xsl:variable name="var235_resultof_equal" select="($var234_ = '13')"/>
								<csdo:BusinessEntityId>
									<xsl:if test="string(((string($var235_resultof_equal) != 'false') or (($var234_ = '15') or ($var234_ = '8')))) != 'false'">
										<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var235_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var234_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var234_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
									</xsl:if>
									<xsl:value-of select="string($var233_val)"/>
								</csdo:BusinessEntityId>
							</xsl:if>
							<xsl:for-each select="ns4:UITN">
								<xsl:variable name="UITN_Country_CountryCode" select="ns4:CountryCode"/>
								<casdo:CAUniqueCustomsNumberId>
									<xsl:for-each select="$UITN_Country_CountryCode">
										<xsl:attribute name="countryCode"><xsl:value-of select="string(.)"/></xsl:attribute>
									</xsl:for-each>
									<xsl:if test="string(boolean($UITN_Country_CountryCode)) != 'false'">
										<xsl:attribute name="countryCodeListId">2021</xsl:attribute>
									</xsl:if>
									<xsl:value-of select="string(ns4:UITNCode)"/>
								</casdo:CAUniqueCustomsNumberId>
							</xsl:for-each>
							<xsl:variable name="var258_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var225_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var237_result">
											<xsl:for-each select="$var219_RFOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:INN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var237_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var238_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
										<xsl:variable name="var239_result">
											<xsl:for-each select="$var238_RKOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:choose>
											<xsl:when test="string(boolean(string($var239_result))) != 'false'">
												<xsl:variable name="var240_result">
													<xsl:for-each select="$var238_RKOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:BIN)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var240_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var241_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
												<xsl:variable name="var242_result">
													<xsl:for-each select="$var241_RBOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:choose>
													<xsl:when test="string(boolean(string($var242_result))) != 'false'">
														<xsl:variable name="var243_result">
															<xsl:for-each select="$var241_RBOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:value-of select="boolean(string($var243_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var244_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
														<xsl:variable name="var245_result">
															<xsl:for-each select="$var244_RAOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:choose>
															<xsl:when test="string(boolean(string($var245_result))) != 'false'">
																<xsl:variable name="var246_result">
																	<xsl:for-each select="$var244_RAOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:value-of select="boolean(string($var246_result))"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:variable name="var247_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																<xsl:variable name="var248_result">
																	<xsl:for-each select="$var247_KGOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:choose>
																	<xsl:when test="string(boolean(string($var248_result))) != 'false'">
																		<xsl:variable name="var249_result">
																			<xsl:for-each select="$var247_KGOrganizationFeatures">
																				<xsl:choose>
																					<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																						<xsl:value-of select="'1'"/>
																					</xsl:when>
																					<xsl:otherwise>
																						<xsl:value-of select="''"/>
																					</xsl:otherwise>
																				</xsl:choose>
																			</xsl:for-each>
																		</xsl:variable>
																		<xsl:value-of select="boolean(string($var249_result))"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="false()"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var258_result) != 'false')) != 'false'">
								<csdo:TaxpayerId>
									<xsl:choose>
										<xsl:when test="string((string((string($var225_resultof_any) != 'false')) != 'false')) != 'false'">
											<xsl:for-each select="$var219_RFOrganizationFeatures/ns1:INN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var250_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
											<xsl:variable name="var251_result">
												<xsl:for-each select="$var250_RKOrganizationFeatures">
													<xsl:choose>
														<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
															<xsl:value-of select="'1'"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="''"/>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:for-each>
											</xsl:variable>
											<xsl:choose>
												<xsl:when test="string(boolean(string($var251_result))) != 'false'">
													<xsl:for-each select="$var250_RKOrganizationFeatures/ns1:BIN">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var252_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
													<xsl:variable name="var253_result">
														<xsl:for-each select="$var252_RBOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:choose>
														<xsl:when test="string(boolean(string($var253_result))) != 'false'">
															<xsl:for-each select="$var252_RBOrganizationFeatures/ns1:UNP">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var254_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
															<xsl:variable name="var255_result">
																<xsl:for-each select="$var254_RAOrganizationFeatures">
																	<xsl:choose>
																		<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																			<xsl:value-of select="'1'"/>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:value-of select="''"/>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:for-each>
															</xsl:variable>
															<xsl:choose>
																<xsl:when test="string(boolean(string($var255_result))) != 'false'">
																	<xsl:for-each select="$var254_RAOrganizationFeatures/ns1:UNN">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:variable name="var256_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																	<xsl:variable name="var257_result">
																		<xsl:for-each select="$var256_KGOrganizationFeatures">
																			<xsl:choose>
																				<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																					<xsl:value-of select="'1'"/>
																				</xsl:when>
																				<xsl:otherwise>
																					<xsl:value-of select="''"/>
																				</xsl:otherwise>
																			</xsl:choose>
																		</xsl:for-each>
																	</xsl:variable>
																	<xsl:if test="string(boolean(string($var257_result))) != 'false'">
																		<xsl:for-each select="$var256_KGOrganizationFeatures/ns1:KGINN">
																			<xsl:value-of select="string(.)"/>
																		</xsl:for-each>
																	</xsl:if>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:otherwise>
									</xsl:choose>
								</csdo:TaxpayerId>
							</xsl:if>
							<xsl:variable name="var260_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var223_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var259_result">
											<xsl:for-each select="$var219_RFOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:KPP)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var259_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="false()"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var260_result) != 'false')) != 'false'">
								<csdo:TaxRegistrationReasonCode>
									<xsl:if test="string((string((string($var223_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:for-each select="$var219_RFOrganizationFeatures/ns1:KPP">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:if>
								</csdo:TaxRegistrationReasonCode>
							</xsl:if>
							<xsl:for-each select="ns4:PersonId">
								<casdo:PersonId>
									<xsl:value-of select="string(.)"/>
								</casdo:PersonId>
							</xsl:for-each>
							<xsl:for-each select="ns4:IdentityCard">
								<xsl:variable name="var261_CountryCode" select="ns4:CountryCode"/>
								<xsl:variable name="var262_IdentityCardName" select="ns4:IdentityCardName"/>
								<xsl:variable name="var263_IdentityCardNumber" select="ns4:IdentityCardNumber"/>
								<xsl:variable name="var264_resultof_exists" select="boolean($var262_IdentityCardName)"/>
								<ccdo:IdentityDocV3Details>
									<csdo:UnifiedCountryCode>
										<xsl:attribute name="codeListId">2021</xsl:attribute>
										<xsl:choose>
											<xsl:when test="string(boolean($var261_CountryCode)) != 'false'">
												<xsl:for-each select="$var261_CountryCode">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="'AA'"/>
											</xsl:otherwise>
										</xsl:choose>
									</csdo:UnifiedCountryCode>
									<xsl:for-each select="ns4:IdentityCardCode">
										<xsl:variable name="var_lenght_code_identify" select="string(.)"/>
										<csdo:IdentityDocKindCode>
											<xsl:if test="string((string(string-length($var_lenght_code_identify)) = '7')) != 'false'"/>
											<xsl:value-of select="$var_lenght_code_identify"/>
										</csdo:IdentityDocKindCode>
									</xsl:for-each>
									<xsl:if test="string(((string($var264_resultof_exists) != 'false') or boolean(ns4:FullIdentityCardName))) != 'false'">
										<csdo:DocKindName>
											<xsl:choose>
												<xsl:when test="string((string($var264_resultof_exists) != 'false')) != 'false'">
													<xsl:for-each select="$var262_IdentityCardName">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var265_FullIdentityCardName" select="ns4:FullIdentityCardName"/>
													<xsl:if test="string(boolean($var265_FullIdentityCardName)) != 'false'">
														<xsl:for-each select="$var265_FullIdentityCardName">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:if>
												</xsl:otherwise>
											</xsl:choose>
										</csdo:DocKindName>
									</xsl:if>
									<xsl:for-each select="ns4:IdentityCardSeries">
										<csdo:DocSeriesId>
											<xsl:value-of select="string(.)"/>
										</csdo:DocSeriesId>
									</xsl:for-each>
									<csdo:DocId>
										<xsl:choose>
											<xsl:when test="string(boolean($var263_IdentityCardNumber)) != 'false'">
												<xsl:for-each select="$var263_IdentityCardNumber">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="'не указано'"/>
											</xsl:otherwise>
										</xsl:choose>
									</csdo:DocId>
									<xsl:for-each select="ns4:IdentityCardDate">
										<csdo:DocCreationDate>
											<xsl:value-of select="string(.)"/>
										</csdo:DocCreationDate>
									</xsl:for-each>
									<xsl:for-each select="ns4:DocValidityDate">
										<csdo:DocValidityDate>
											<xsl:value-of select="string(.)"/>
										</csdo:DocValidityDate>
									</xsl:for-each>
									<xsl:for-each select="ns4:AuthorityId">
										<csdo:AuthorityId>
											<xsl:value-of select="string(.)"/>
										</csdo:AuthorityId>
									</xsl:for-each>
									<xsl:for-each select="ns4:OrganizationName">
										<csdo:AuthorityName>
											<xsl:value-of select="string(.)"/>
										</csdo:AuthorityName>
									</xsl:for-each>
								</ccdo:IdentityDocV3Details>
							</xsl:for-each>
							<xsl:for-each select="ns4:SubjectAddressDetails">
								<ccdo:SubjectAddressDetails>
									<xsl:for-each select="ns4:AddressKindCode">
										<csdo:AddressKindCode>
											<xsl:value-of select="string(.)"/>
										</csdo:AddressKindCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:CountryCode">
										<csdo:UnifiedCountryCode>
											<xsl:attribute name="codeListId">2021</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</csdo:UnifiedCountryCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:TerritoryCode">
										<csdo:TerritoryCode>
											<xsl:value-of select="string(.)"/>
										</csdo:TerritoryCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:Region">
										<csdo:RegionName>
											<xsl:value-of select="string(.)"/>
										</csdo:RegionName>
									</xsl:for-each>
									<xsl:for-each select="ns4:District">
										<csdo:DistrictName>
											<xsl:value-of select="string(.)"/>
										</csdo:DistrictName>
									</xsl:for-each>
									<xsl:for-each select="ns4:Town">
										<csdo:CityName>
											<xsl:value-of select="string(.)"/>
										</csdo:CityName>
									</xsl:for-each>
									<xsl:for-each select="ns4:City">
										<csdo:SettlementName>
											<xsl:value-of select="string(.)"/>
										</csdo:SettlementName>
									</xsl:for-each>
									<xsl:for-each select="ns4:StreetHouse">
										<csdo:StreetName>
											<xsl:value-of select="string(.)"/>
										</csdo:StreetName>
									</xsl:for-each>
									<xsl:for-each select="ns4:House">
										<csdo:BuildingNumberId>
											<xsl:value-of select="string(.)"/>
										</csdo:BuildingNumberId>
									</xsl:for-each>
									<xsl:for-each select="ns4:Room">
										<csdo:RoomNumberId>
											<xsl:value-of select="string(.)"/>
										</csdo:RoomNumberId>
									</xsl:for-each>
									<xsl:for-each select="ns4:PostalCode">
										<xsl:variable name="var266_resultof_cast" select="string(.)"/>
										<csdo:PostCode>
											<xsl:choose>
												<xsl:when test="string(($var266_resultof_cast = '.')) != 'false'">
													<xsl:value-of select="'000'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="$var266_resultof_cast"/>
												</xsl:otherwise>
											</xsl:choose>
										</csdo:PostCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:PostOfficeBoxId">
										<csdo:PostOfficeBoxId>
											<xsl:value-of select="string(.)"/>
										</csdo:PostOfficeBoxId>
									</xsl:for-each>
								</ccdo:SubjectAddressDetails>
							</xsl:for-each>
							<xsl:for-each select="$var218_CommunicationDetails/ns1:Phone">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var218_CommunicationDetails/ns1:Fax">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var218_CommunicationDetails/ns1:Telex">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var218_CommunicationDetails/ns1:E_mail">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>EM</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>e-mail</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="ns4:SubjectBranch">
								<xsl:variable name="var267_CommunicationDetails" select="ns4:CommunicationDetails"/>
								<xsl:variable name="var268_RFOrganizationFeatures" select="ns1:RFOrganizationFeatures"/>
								<xsl:variable name="var269_result">
									<xsl:for-each select="$var268_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns1:KPP)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:variable name="var270_resultof_any" select="boolean(string($var269_result))"/>
								<xsl:variable name="var271_result">
									<xsl:for-each select="$var268_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns1:INN)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:variable name="var272_resultof_any" select="boolean(string($var271_result))"/>
								<xsl:variable name="var273_result">
									<xsl:for-each select="$var268_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns1:OGRN)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:variable name="var274_resultof_any" select="boolean(string($var273_result))"/>
								<cacdo:SubjectBranchDetails>
									<xsl:for-each select="ns4:CountryA2Code">
										<csdo:UnifiedCountryCode>
											<xsl:attribute name="codeListId">2021</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</csdo:UnifiedCountryCode>
									</xsl:for-each>
									<xsl:for-each select="ns1:OrganizationName">
										<csdo:SubjectName>
											<xsl:value-of select="string(.)"/>
										</csdo:SubjectName>
									</xsl:for-each>
									<xsl:for-each select="ns1:ShortName">
										<csdo:SubjectBriefName>
											<xsl:value-of select="string(.)"/>
										</csdo:SubjectBriefName>
									</xsl:for-each>
									<xsl:for-each select="ns4:BusinessEntityTypeCode">
										<xsl:variable name="var275_CodeListId" select="ns4:CodeListId"/>
										<csdo:BusinessEntityTypeCode>
											<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var275_CodeListId)) != 'false'"><xsl:for-each select="$var275_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
											<xsl:value-of select="string(ns4:UnifiedCode)"/>
										</csdo:BusinessEntityTypeCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:BusinessEntityTypeName">
										<csdo:BusinessEntityTypeName>
											<xsl:value-of select="string(.)"/>
										</csdo:BusinessEntityTypeName>
									</xsl:for-each>
									<xsl:variable name="var285_result">
										<xsl:choose>
											<xsl:when test="string((string((string($var274_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:variable name="var276_result">
													<xsl:for-each select="$var268_RFOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:OGRN)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var276_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var277_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
												<xsl:variable name="var278_result">
													<xsl:for-each select="$var277_KGOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:choose>
													<xsl:when test="string(boolean(string($var278_result))) != 'false'">
														<xsl:variable name="var279_result">
															<xsl:for-each select="$var277_KGOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:value-of select="boolean(string($var279_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="false()"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:variable>
									<xsl:if test="string((string($var285_result) != 'false')) != 'false'">
										<xsl:variable name="var282_val">
											<xsl:choose>
												<xsl:when test="string((string((string($var274_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:for-each select="$var268_RFOrganizationFeatures/ns1:OGRN">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var280_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
													<xsl:variable name="var281_result">
														<xsl:for-each select="$var280_KGOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:if test="string(boolean(string($var281_result))) != 'false'">
														<xsl:for-each select="$var280_KGOrganizationFeatures/ns1:KGOKPO">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:if>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:variable>
										<xsl:variable name="var283_" select="string(string-length(string($var282_val)))"/>
										<xsl:variable name="var284_resultof_equal" select="($var283_ = '13')"/>
										<csdo:BusinessEntityId>
											<xsl:if test="string(((string($var284_resultof_equal) != 'false') or (($var283_ = '15') or ($var283_ = '8')))) != 'false'">
												<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var284_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var283_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var283_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
											</xsl:if>
											<xsl:value-of select="string($var282_val)"/>
										</csdo:BusinessEntityId>
									</xsl:if>
									<xsl:for-each select="ns4:UITN">
										<xsl:variable name="UITN_Country_CountryCode" select="ns4:CountryCode"/>
										<casdo:CAUniqueCustomsNumberId>
											<xsl:for-each select="$UITN_Country_CountryCode">
												<xsl:attribute name="countryCode"><xsl:value-of select="string(.)"/></xsl:attribute>
											</xsl:for-each>
											<xsl:if test="string(boolean($UITN_Country_CountryCode)) != 'false'">
												<xsl:attribute name="countryCodeListId">2021</xsl:attribute>
											</xsl:if>
											<xsl:value-of select="string(ns4:UITNCode)"/>
										</casdo:CAUniqueCustomsNumberId>
									</xsl:for-each>
									<xsl:variable name="var307_result">
										<xsl:choose>
											<xsl:when test="string((string((string($var272_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:variable name="var286_result">
													<xsl:for-each select="$var268_RFOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:INN)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var286_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var287_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
												<xsl:variable name="var288_result">
													<xsl:for-each select="$var287_RKOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:choose>
													<xsl:when test="string(boolean(string($var288_result))) != 'false'">
														<xsl:variable name="var289_result">
															<xsl:for-each select="$var287_RKOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:BIN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:value-of select="boolean(string($var289_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var290_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
														<xsl:variable name="var291_result">
															<xsl:for-each select="$var290_RBOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:choose>
															<xsl:when test="string(boolean(string($var291_result))) != 'false'">
																<xsl:variable name="var292_result">
																	<xsl:for-each select="$var290_RBOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:value-of select="boolean(string($var292_result))"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:variable name="var293_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
																<xsl:variable name="var294_result">
																	<xsl:for-each select="$var293_RAOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:choose>
																	<xsl:when test="string(boolean(string($var294_result))) != 'false'">
																		<xsl:variable name="var295_result">
																			<xsl:for-each select="$var293_RAOrganizationFeatures">
																				<xsl:choose>
																					<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																						<xsl:value-of select="'1'"/>
																					</xsl:when>
																					<xsl:otherwise>
																						<xsl:value-of select="''"/>
																					</xsl:otherwise>
																				</xsl:choose>
																			</xsl:for-each>
																		</xsl:variable>
																		<xsl:value-of select="boolean(string($var295_result))"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:variable name="var296_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																		<xsl:variable name="var297_result">
																			<xsl:for-each select="$var296_KGOrganizationFeatures">
																				<xsl:choose>
																					<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																						<xsl:value-of select="'1'"/>
																					</xsl:when>
																					<xsl:otherwise>
																						<xsl:value-of select="''"/>
																					</xsl:otherwise>
																				</xsl:choose>
																			</xsl:for-each>
																		</xsl:variable>
																		<xsl:choose>
																			<xsl:when test="string(boolean(string($var297_result))) != 'false'">
																				<xsl:variable name="var298_result">
																					<xsl:for-each select="$var296_KGOrganizationFeatures">
																						<xsl:choose>
																							<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																								<xsl:value-of select="'1'"/>
																							</xsl:when>
																							<xsl:otherwise>
																								<xsl:value-of select="''"/>
																							</xsl:otherwise>
																						</xsl:choose>
																					</xsl:for-each>
																				</xsl:variable>
																				<xsl:value-of select="boolean(string($var298_result))"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="false()"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:variable>
									<xsl:if test="string((string($var307_result) != 'false')) != 'false'">
										<csdo:TaxpayerId>
											<xsl:choose>
												<xsl:when test="string((string((string($var272_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:for-each select="$var268_RFOrganizationFeatures/ns1:INN">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var299_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
													<xsl:variable name="var300_result">
														<xsl:for-each select="$var299_RKOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:choose>
														<xsl:when test="string(boolean(string($var300_result))) != 'false'">
															<xsl:for-each select="$var299_RKOrganizationFeatures/ns1:BIN">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var301_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
															<xsl:variable name="var302_result">
																<xsl:for-each select="$var301_RBOrganizationFeatures">
																	<xsl:choose>
																		<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																			<xsl:value-of select="'1'"/>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:value-of select="''"/>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:for-each>
															</xsl:variable>
															<xsl:choose>
																<xsl:when test="string(boolean(string($var302_result))) != 'false'">
																	<xsl:for-each select="$var301_RBOrganizationFeatures/ns1:UNP">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:variable name="var303_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
																	<xsl:variable name="var304_result">
																		<xsl:for-each select="$var303_RAOrganizationFeatures">
																			<xsl:choose>
																				<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																					<xsl:value-of select="'1'"/>
																				</xsl:when>
																				<xsl:otherwise>
																					<xsl:value-of select="''"/>
																				</xsl:otherwise>
																			</xsl:choose>
																		</xsl:for-each>
																	</xsl:variable>
																	<xsl:choose>
																		<xsl:when test="string(boolean(string($var304_result))) != 'false'">
																			<xsl:for-each select="$var303_RAOrganizationFeatures/ns1:UNN">
																				<xsl:value-of select="string(.)"/>
																			</xsl:for-each>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:variable name="var305_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																			<xsl:variable name="var306_result">
																				<xsl:for-each select="$var305_KGOrganizationFeatures">
																					<xsl:choose>
																						<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																							<xsl:value-of select="'1'"/>
																						</xsl:when>
																						<xsl:otherwise>
																							<xsl:value-of select="''"/>
																						</xsl:otherwise>
																					</xsl:choose>
																				</xsl:for-each>
																			</xsl:variable>
																			<xsl:if test="string(boolean(string($var306_result))) != 'false'">
																				<xsl:for-each select="$var305_KGOrganizationFeatures/ns1:KGINN">
																					<xsl:value-of select="string(.)"/>
																				</xsl:for-each>
																			</xsl:if>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:otherwise>
											</xsl:choose>
										</csdo:TaxpayerId>
									</xsl:if>
									<xsl:variable name="var309_result">
										<xsl:choose>
											<xsl:when test="string((string((string($var270_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:variable name="var308_result">
													<xsl:for-each select="$var268_RFOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:KPP)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var308_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="false()"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:variable>
									<xsl:if test="string((string($var309_result) != 'false')) != 'false'">
										<csdo:TaxRegistrationReasonCode>
											<xsl:if test="string((string((string($var270_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:for-each select="$var268_RFOrganizationFeatures/ns1:KPP">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:if>
										</csdo:TaxRegistrationReasonCode>
									</xsl:if>
									<xsl:for-each select="ns4:SubjectAddressDetails">
										<ccdo:SubjectAddressDetails>
											<xsl:for-each select="ns4:AddressKindCode">
												<csdo:AddressKindCode>
													<xsl:value-of select="string(.)"/>
												</csdo:AddressKindCode>
											</xsl:for-each>
											<xsl:for-each select="ns4:CountryCode">
												<csdo:UnifiedCountryCode>
													<xsl:attribute name="codeListId">2021</xsl:attribute>
													<xsl:value-of select="string(.)"/>
												</csdo:UnifiedCountryCode>
											</xsl:for-each>
											<xsl:for-each select="ns4:TerritoryCode">
												<csdo:TerritoryCode>
													<xsl:value-of select="string(.)"/>
												</csdo:TerritoryCode>
											</xsl:for-each>
											<xsl:for-each select="ns4:Region">
												<csdo:RegionName>
													<xsl:value-of select="string(.)"/>
												</csdo:RegionName>
											</xsl:for-each>
											<xsl:for-each select="ns4:District">
												<csdo:DistrictName>
													<xsl:value-of select="string(.)"/>
												</csdo:DistrictName>
											</xsl:for-each>
											<xsl:for-each select="ns4:Town">
												<csdo:CityName>
													<xsl:value-of select="string(.)"/>
												</csdo:CityName>
											</xsl:for-each>
											<xsl:for-each select="ns4:City">
												<csdo:SettlementName>
													<xsl:value-of select="string(.)"/>
												</csdo:SettlementName>
											</xsl:for-each>
											<xsl:for-each select="ns4:StreetHouse">
												<csdo:StreetName>
													<xsl:value-of select="string(.)"/>
												</csdo:StreetName>
											</xsl:for-each>
											<xsl:for-each select="ns4:House">
												<csdo:BuildingNumberId>
													<xsl:value-of select="string(.)"/>
												</csdo:BuildingNumberId>
											</xsl:for-each>
											<xsl:for-each select="ns4:Room">
												<csdo:RoomNumberId>
													<xsl:value-of select="string(.)"/>
												</csdo:RoomNumberId>
											</xsl:for-each>
											<xsl:for-each select="ns4:PostalCode">
												<xsl:variable name="var310_resultof_cast" select="string(.)"/>
												<csdo:PostCode>
													<xsl:choose>
														<xsl:when test="string(($var310_resultof_cast = '.')) != 'false'">
															<xsl:value-of select="'000'"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="$var310_resultof_cast"/>
														</xsl:otherwise>
													</xsl:choose>
												</csdo:PostCode>
											</xsl:for-each>
											<xsl:for-each select="ns4:PostOfficeBoxId">
												<csdo:PostOfficeBoxId>
													<xsl:value-of select="string(.)"/>
												</csdo:PostOfficeBoxId>
											</xsl:for-each>
										</ccdo:SubjectAddressDetails>
									</xsl:for-each>
									<xsl:for-each select="$var267_CommunicationDetails/ns1:Phone">
										<ccdo:CommunicationDetails>
											<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
											<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
											<csdo:CommunicationChannelId>
												<xsl:value-of select="string(.)"/>
											</csdo:CommunicationChannelId>
										</ccdo:CommunicationDetails>
									</xsl:for-each>
									<xsl:for-each select="$var267_CommunicationDetails/ns1:Fax">
										<ccdo:CommunicationDetails>
											<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
											<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
											<csdo:CommunicationChannelId>
												<xsl:value-of select="string(.)"/>
											</csdo:CommunicationChannelId>
										</ccdo:CommunicationDetails>
									</xsl:for-each>
									<xsl:for-each select="$var267_CommunicationDetails/ns1:Telex">
										<ccdo:CommunicationDetails>
											<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
											<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
											<csdo:CommunicationChannelId>
												<xsl:value-of select="string(.)"/>
											</csdo:CommunicationChannelId>
										</ccdo:CommunicationDetails>
									</xsl:for-each>
									<xsl:for-each select="$var267_CommunicationDetails/ns1:E_mail">
										<ccdo:CommunicationDetails>
											<csdo:CommunicationChannelCode>EM</csdo:CommunicationChannelCode>
											<csdo:CommunicationChannelName>e-mail</csdo:CommunicationChannelName>
											<csdo:CommunicationChannelId>
												<xsl:value-of select="string(.)"/>
											</csdo:CommunicationChannelId>
										</ccdo:CommunicationDetails>
									</xsl:for-each>
								</cacdo:SubjectBranchDetails>
							</xsl:for-each>
							<xsl:for-each select="ns3:EqualIndicator">
								<xsl:variable name="var311_resultof_cast" select="string(.)"/>
								<casdo:EqualIndicator>
									<xsl:value-of select="string(((normalize-space($var311_resultof_cast) = 'true') or (normalize-space($var311_resultof_cast) = '1')))"/>
								</casdo:EqualIndicator>
							</xsl:for-each>
							<xsl:for-each select="ns3:ExchangePostOfficeCode">
								<casdo:ExchangePostOfficeCode>
									<xsl:value-of select="string(.)"/>
								</casdo:ExchangePostOfficeCode>
							</xsl:for-each>
							<xsl:for-each select="ns3:SubjectAdditionalCode">
								<casdo:SubjectAdditionalCode>
									<xsl:value-of select="string(.)"/>
								</casdo:SubjectAdditionalCode>
							</xsl:for-each>
						</cacdo:ConsigneeDetails>
					</xsl:for-each>
					<xsl:for-each select="$var94_ESADoutCUGoodsShipment/ns2:ESADout_CUFinancialAdjustingResponsiblePerson">
						<xsl:variable name="var312_CommunicationDetails" select="ns4:CommunicationDetails"/>
						<xsl:variable name="var313_RFOrganizationFeatures" select="ns1:RFOrganizationFeatures"/>
						<xsl:variable name="var314_result">
							<xsl:for-each select="$var313_RFOrganizationFeatures">
								<xsl:choose>
									<xsl:when test="string(boolean(ns1:OGRN)) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var315_resultof_any" select="boolean(string($var314_result))"/>
						<xsl:variable name="var316_result">
							<xsl:for-each select="$var313_RFOrganizationFeatures">
								<xsl:choose>
									<xsl:when test="string(boolean(ns1:KPP)) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var317_resultof_any" select="boolean(string($var316_result))"/>
						<xsl:variable name="var318_result">
							<xsl:for-each select="$var313_RFOrganizationFeatures">
								<xsl:choose>
									<xsl:when test="string(boolean(ns1:INN)) != 'false'">
										<xsl:value-of select="'1'"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="''"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:for-each>
						</xsl:variable>
						<xsl:variable name="var319_resultof_any" select="boolean(string($var318_result))"/>
						<cacdo:FinancialSettlementSubjectDetails>
							<xsl:for-each select="ns4:CountryA2Code">
								<csdo:UnifiedCountryCode>
									<xsl:attribute name="codeListId">2021</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</csdo:UnifiedCountryCode>
							</xsl:for-each>
							<xsl:for-each select="ns1:OrganizationName">
								<csdo:SubjectName>
									<xsl:value-of select="string(.)"/>
								</csdo:SubjectName>
							</xsl:for-each>
							<xsl:for-each select="ns1:ShortName">
								<csdo:SubjectBriefName>
									<xsl:value-of select="string(.)"/>
								</csdo:SubjectBriefName>
							</xsl:for-each>
							<xsl:for-each select="ns4:BusinessEntityTypeCode">
								<xsl:variable name="var320_CodeListId" select="ns4:CodeListId"/>
								<csdo:BusinessEntityTypeCode>
									<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var320_CodeListId)) != 'false'"><xsl:for-each select="$var320_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
									<xsl:value-of select="string(ns4:UnifiedCode)"/>
								</csdo:BusinessEntityTypeCode>
							</xsl:for-each>
							<xsl:for-each select="ns4:BusinessEntityTypeName">
								<csdo:BusinessEntityTypeName>
									<xsl:value-of select="string(.)"/>
								</csdo:BusinessEntityTypeName>
							</xsl:for-each>
							<xsl:variable name="var330_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var315_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var321_result">
											<xsl:for-each select="$var313_RFOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:OGRN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var321_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var322_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
										<xsl:variable name="var323_result">
											<xsl:for-each select="$var322_KGOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:choose>
											<xsl:when test="string(boolean(string($var323_result))) != 'false'">
												<xsl:variable name="var324_result">
													<xsl:for-each select="$var322_KGOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var324_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="false()"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var330_result) != 'false')) != 'false'">
								<xsl:variable name="var327_val">
									<xsl:choose>
										<xsl:when test="string((string((string($var315_resultof_any) != 'false')) != 'false')) != 'false'">
											<xsl:for-each select="$var313_RFOrganizationFeatures/ns1:OGRN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var325_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
											<xsl:variable name="var326_result">
												<xsl:for-each select="$var325_KGOrganizationFeatures">
													<xsl:choose>
														<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
															<xsl:value-of select="'1'"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="''"/>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:for-each>
											</xsl:variable>
											<xsl:if test="string(boolean(string($var326_result))) != 'false'">
												<xsl:for-each select="$var325_KGOrganizationFeatures/ns1:KGOKPO">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:if>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:variable>
								<xsl:variable name="var328_" select="string(string-length(string($var327_val)))"/>
								<xsl:variable name="var329_resultof_equal" select="($var328_ = '13')"/>
								<csdo:BusinessEntityId>
									<xsl:if test="string(((string($var329_resultof_equal) != 'false') or (($var328_ = '15') or ($var328_ = '8')))) != 'false'">
										<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var329_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var328_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var328_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
									</xsl:if>
									<xsl:value-of select="string($var327_val)"/>
								</csdo:BusinessEntityId>
							</xsl:if>
							<xsl:for-each select="ns4:UITN">
								<xsl:variable name="UITN_Country_CountryCode" select="ns4:CountryCode"/>
								<casdo:CAUniqueCustomsNumberId>
									<xsl:for-each select="$UITN_Country_CountryCode">
										<xsl:attribute name="countryCode"><xsl:value-of select="string(.)"/></xsl:attribute>
									</xsl:for-each>
									<xsl:if test="string(boolean($UITN_Country_CountryCode)) != 'false'">
										<xsl:attribute name="countryCodeListId">2021</xsl:attribute>
									</xsl:if>
									<xsl:value-of select="string(ns4:UITNCode)"/>
								</casdo:CAUniqueCustomsNumberId>
							</xsl:for-each>
							<xsl:variable name="var352_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var319_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var331_result">
											<xsl:for-each select="$var313_RFOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:INN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var331_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var332_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
										<xsl:variable name="var333_result">
											<xsl:for-each select="$var332_RKOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:choose>
											<xsl:when test="string(boolean(string($var333_result))) != 'false'">
												<xsl:variable name="var334_result">
													<xsl:for-each select="$var332_RKOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:BIN)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var334_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var335_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
												<xsl:variable name="var336_result">
													<xsl:for-each select="$var335_RBOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:choose>
													<xsl:when test="string(boolean(string($var336_result))) != 'false'">
														<xsl:variable name="var337_result">
															<xsl:for-each select="$var335_RBOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:value-of select="boolean(string($var337_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var338_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
														<xsl:variable name="var339_result">
															<xsl:for-each select="$var338_RAOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:choose>
															<xsl:when test="string(boolean(string($var339_result))) != 'false'">
																<xsl:variable name="var340_result">
																	<xsl:for-each select="$var338_RAOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:value-of select="boolean(string($var340_result))"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:variable name="var341_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																<xsl:variable name="var342_result">
																	<xsl:for-each select="$var341_KGOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:choose>
																	<xsl:when test="string(boolean(string($var342_result))) != 'false'">
																		<xsl:variable name="var343_result">
																			<xsl:for-each select="$var341_KGOrganizationFeatures">
																				<xsl:choose>
																					<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																						<xsl:value-of select="'1'"/>
																					</xsl:when>
																					<xsl:otherwise>
																						<xsl:value-of select="''"/>
																					</xsl:otherwise>
																				</xsl:choose>
																			</xsl:for-each>
																		</xsl:variable>
																		<xsl:value-of select="boolean(string($var343_result))"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="false()"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var352_result) != 'false')) != 'false'">
								<csdo:TaxpayerId>
									<xsl:choose>
										<xsl:when test="string((string((string($var319_resultof_any) != 'false')) != 'false')) != 'false'">
											<xsl:for-each select="$var313_RFOrganizationFeatures/ns1:INN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var344_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
											<xsl:variable name="var345_result">
												<xsl:for-each select="$var344_RKOrganizationFeatures">
													<xsl:choose>
														<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
															<xsl:value-of select="'1'"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="''"/>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:for-each>
											</xsl:variable>
											<xsl:choose>
												<xsl:when test="string(boolean(string($var345_result))) != 'false'">
													<xsl:for-each select="$var344_RKOrganizationFeatures/ns1:BIN">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var346_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
													<xsl:variable name="var347_result">
														<xsl:for-each select="$var346_RBOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:choose>
														<xsl:when test="string(boolean(string($var347_result))) != 'false'">
															<xsl:for-each select="$var346_RBOrganizationFeatures/ns1:UNP">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var348_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
															<xsl:variable name="var349_result">
																<xsl:for-each select="$var348_RAOrganizationFeatures">
																	<xsl:choose>
																		<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																			<xsl:value-of select="'1'"/>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:value-of select="''"/>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:for-each>
															</xsl:variable>
															<xsl:choose>
																<xsl:when test="string(boolean(string($var349_result))) != 'false'">
																	<xsl:for-each select="$var348_RAOrganizationFeatures/ns1:UNN">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:variable name="var350_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																	<xsl:variable name="var351_result">
																		<xsl:for-each select="$var350_KGOrganizationFeatures">
																			<xsl:choose>
																				<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																					<xsl:value-of select="'1'"/>
																				</xsl:when>
																				<xsl:otherwise>
																					<xsl:value-of select="''"/>
																				</xsl:otherwise>
																			</xsl:choose>
																		</xsl:for-each>
																	</xsl:variable>
																	<xsl:if test="string(boolean(string($var351_result))) != 'false'">
																		<xsl:for-each select="$var350_KGOrganizationFeatures/ns1:KGINN">
																			<xsl:value-of select="string(.)"/>
																		</xsl:for-each>
																	</xsl:if>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:otherwise>
									</xsl:choose>
								</csdo:TaxpayerId>
							</xsl:if>
							<xsl:variable name="var354_result">
								<xsl:choose>
									<xsl:when test="string((string((string($var317_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:variable name="var353_result">
											<xsl:for-each select="$var313_RFOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:KPP)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var353_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="false()"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:variable>
							<xsl:if test="string((string($var354_result) != 'false')) != 'false'">
								<csdo:TaxRegistrationReasonCode>
									<xsl:if test="string((string((string($var317_resultof_any) != 'false')) != 'false')) != 'false'">
										<xsl:for-each select="$var313_RFOrganizationFeatures/ns1:KPP">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:if>
								</csdo:TaxRegistrationReasonCode>
							</xsl:if>
							<xsl:for-each select="ns4:PersonId">
								<casdo:PersonId>
									<xsl:value-of select="string(.)"/>
								</casdo:PersonId>
							</xsl:for-each>
							<xsl:for-each select="ns4:IdentityCard">
								<xsl:variable name="var355_CountryCode" select="ns4:CountryCode"/>
								<xsl:variable name="var356_IdentityCardName" select="ns4:IdentityCardName"/>
								<xsl:variable name="var357_resultof_exists" select="boolean($var356_IdentityCardName)"/>
								<ccdo:IdentityDocV3Details>
									<csdo:UnifiedCountryCode>
										<xsl:attribute name="codeListId">2021</xsl:attribute>
										<xsl:choose>
											<xsl:when test="string(boolean($var355_CountryCode)) != 'false'">
												<xsl:for-each select="$var355_CountryCode">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="'AA'"/>
											</xsl:otherwise>
										</xsl:choose>
									</csdo:UnifiedCountryCode>
									<xsl:for-each select="ns4:IdentityCardCode">
										<xsl:variable name="var_lenght_code_identify" select="string(.)"/>
										<csdo:IdentityDocKindCode>
											<xsl:if test="string((string(string-length($var_lenght_code_identify)) = '7')) != 'false'"/>
											<xsl:value-of select="$var_lenght_code_identify"/>
										</csdo:IdentityDocKindCode>
									</xsl:for-each>
									<xsl:if test="string(((string($var357_resultof_exists) != 'false') or boolean(ns4:FullIdentityCardName))) != 'false'">
										<csdo:DocKindName>
											<xsl:choose>
												<xsl:when test="string((string($var357_resultof_exists) != 'false')) != 'false'">
													<xsl:for-each select="$var356_IdentityCardName">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var358_FullIdentityCardName" select="ns4:FullIdentityCardName"/>
													<xsl:if test="string(boolean($var358_FullIdentityCardName)) != 'false'">
														<xsl:for-each select="$var358_FullIdentityCardName">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:if>
												</xsl:otherwise>
											</xsl:choose>
										</csdo:DocKindName>
									</xsl:if>
									<xsl:for-each select="ns4:IdentityCardSeries">
										<csdo:DocSeriesId>
											<xsl:value-of select="string(.)"/>
										</csdo:DocSeriesId>
									</xsl:for-each>
									<xsl:for-each select="ns4:IdentityCardNumber">
										<csdo:DocId>
											<xsl:value-of select="string(.)"/>
										</csdo:DocId>
									</xsl:for-each>
									<xsl:for-each select="ns4:IdentityCardDate">
										<csdo:DocCreationDate>
											<xsl:value-of select="string(.)"/>
										</csdo:DocCreationDate>
									</xsl:for-each>
									<xsl:for-each select="ns4:DocValidityDate">
										<csdo:DocValidityDate>
											<xsl:value-of select="string(.)"/>
										</csdo:DocValidityDate>
									</xsl:for-each>
									<xsl:for-each select="ns4:AuthorityId">
										<csdo:AuthorityId>
											<xsl:value-of select="string(.)"/>
										</csdo:AuthorityId>
									</xsl:for-each>
									<xsl:for-each select="ns4:OrganizationName">
										<csdo:AuthorityName>
											<xsl:value-of select="string(.)"/>
										</csdo:AuthorityName>
									</xsl:for-each>
								</ccdo:IdentityDocV3Details>
							</xsl:for-each>
							<xsl:for-each select="ns4:SubjectAddressDetails">
								<ccdo:SubjectAddressDetails>
									<xsl:for-each select="ns4:AddressKindCode">
										<csdo:AddressKindCode>
											<xsl:value-of select="string(.)"/>
										</csdo:AddressKindCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:CountryCode">
										<csdo:UnifiedCountryCode>
											<xsl:attribute name="codeListId">2021</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</csdo:UnifiedCountryCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:TerritoryCode">
										<csdo:TerritoryCode>
											<xsl:value-of select="string(.)"/>
										</csdo:TerritoryCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:Region">
										<csdo:RegionName>
											<xsl:value-of select="string(.)"/>
										</csdo:RegionName>
									</xsl:for-each>
									<xsl:for-each select="ns4:District">
										<csdo:DistrictName>
											<xsl:value-of select="string(.)"/>
										</csdo:DistrictName>
									</xsl:for-each>
									<xsl:for-each select="ns4:Town">
										<csdo:CityName>
											<xsl:value-of select="string(.)"/>
										</csdo:CityName>
									</xsl:for-each>
									<xsl:for-each select="ns4:City">
										<csdo:SettlementName>
											<xsl:value-of select="string(.)"/>
										</csdo:SettlementName>
									</xsl:for-each>
									<xsl:for-each select="ns4:StreetHouse">
										<csdo:StreetName>
											<xsl:value-of select="string(.)"/>
										</csdo:StreetName>
									</xsl:for-each>
									<xsl:for-each select="ns4:House">
										<csdo:BuildingNumberId>
											<xsl:value-of select="string(.)"/>
										</csdo:BuildingNumberId>
									</xsl:for-each>
									<xsl:for-each select="ns4:Room">
										<csdo:RoomNumberId>
											<xsl:value-of select="string(.)"/>
										</csdo:RoomNumberId>
									</xsl:for-each>
									<xsl:for-each select="ns4:PostalCode">
										<xsl:variable name="var359_resultof_cast" select="string(.)"/>
										<csdo:PostCode>
											<xsl:choose>
												<xsl:when test="string(($var359_resultof_cast = '.')) != 'false'">
													<xsl:value-of select="'000'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="$var359_resultof_cast"/>
												</xsl:otherwise>
											</xsl:choose>
										</csdo:PostCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:PostOfficeBoxId">
										<csdo:PostOfficeBoxId>
											<xsl:value-of select="string(.)"/>
										</csdo:PostOfficeBoxId>
									</xsl:for-each>
								</ccdo:SubjectAddressDetails>
							</xsl:for-each>
							<xsl:for-each select="$var312_CommunicationDetails/ns1:Phone">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var312_CommunicationDetails/ns1:Fax">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var312_CommunicationDetails/ns1:Telex">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var312_CommunicationDetails/ns1:E_mail">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>EM</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>e-mail</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="ns4:SubjectBranch">
								<xsl:variable name="var360_CommunicationDetails" select="ns4:CommunicationDetails"/>
								<xsl:variable name="var361_RFOrganizationFeatures" select="ns1:RFOrganizationFeatures"/>
								<xsl:variable name="var362_result">
									<xsl:for-each select="$var361_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns1:OGRN)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:variable name="var363_resultof_any" select="boolean(string($var362_result))"/>
								<xsl:variable name="var364_result">
									<xsl:for-each select="$var361_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns1:KPP)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:variable name="var365_resultof_any" select="boolean(string($var364_result))"/>
								<xsl:variable name="var366_result">
									<xsl:for-each select="$var361_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns1:INN)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:variable name="var367_resultof_any" select="boolean(string($var366_result))"/>
								<cacdo:SubjectBranchDetails>
									<xsl:for-each select="ns4:CountryA2Code">
										<csdo:UnifiedCountryCode>
											<xsl:attribute name="codeListId">2021</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</csdo:UnifiedCountryCode>
									</xsl:for-each>
									<xsl:for-each select="ns1:OrganizationName">
										<csdo:SubjectName>
											<xsl:value-of select="string(.)"/>
										</csdo:SubjectName>
									</xsl:for-each>
									<xsl:for-each select="ns1:ShortName">
										<csdo:SubjectBriefName>
											<xsl:value-of select="string(.)"/>
										</csdo:SubjectBriefName>
									</xsl:for-each>
									<xsl:for-each select="ns4:BusinessEntityTypeCode">
										<xsl:variable name="var368_CodeListId" select="ns4:CodeListId"/>
										<csdo:BusinessEntityTypeCode>
											<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var368_CodeListId)) != 'false'"><xsl:for-each select="$var368_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
											<xsl:value-of select="string(ns4:UnifiedCode)"/>
										</csdo:BusinessEntityTypeCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:BusinessEntityTypeName">
										<csdo:BusinessEntityTypeName>
											<xsl:value-of select="string(.)"/>
										</csdo:BusinessEntityTypeName>
									</xsl:for-each>
									<xsl:variable name="var378_result">
										<xsl:choose>
											<xsl:when test="string((string((string($var363_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:variable name="var369_result">
													<xsl:for-each select="$var361_RFOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:OGRN)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var369_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var370_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
												<xsl:variable name="var371_result">
													<xsl:for-each select="$var370_KGOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:choose>
													<xsl:when test="string(boolean(string($var371_result))) != 'false'">
														<xsl:variable name="var372_result">
															<xsl:for-each select="$var370_KGOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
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
											</xsl:otherwise>
										</xsl:choose>
									</xsl:variable>
									<xsl:if test="string((string($var378_result) != 'false')) != 'false'">
										<xsl:variable name="var375_val">
											<xsl:choose>
												<xsl:when test="string((string((string($var363_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:for-each select="$var361_RFOrganizationFeatures/ns1:OGRN">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var373_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
													<xsl:variable name="var374_result">
														<xsl:for-each select="$var373_KGOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:if test="string(boolean(string($var374_result))) != 'false'">
														<xsl:for-each select="$var373_KGOrganizationFeatures/ns1:KGOKPO">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:if>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:variable>
										<xsl:variable name="var376_" select="string(string-length(string($var375_val)))"/>
										<xsl:variable name="var377_resultof_equal" select="($var376_ = '13')"/>
										<csdo:BusinessEntityId>
											<xsl:if test="string(((string($var377_resultof_equal) != 'false') or (($var376_ = '15') or ($var376_ = '8')))) != 'false'">
												<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var377_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var376_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var376_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
											</xsl:if>
											<xsl:value-of select="string($var375_val)"/>
										</csdo:BusinessEntityId>
									</xsl:if>
									<xsl:for-each select="ns4:UITN">
										<xsl:variable name="UITN_Country_CountryCode" select="ns4:CountryCode"/>
										<casdo:CAUniqueCustomsNumberId>
											<xsl:for-each select="$UITN_Country_CountryCode">
												<xsl:attribute name="countryCode"><xsl:value-of select="string(.)"/></xsl:attribute>
											</xsl:for-each>
											<xsl:if test="string(boolean($UITN_Country_CountryCode)) != 'false'">
												<xsl:attribute name="countryCodeListId">2021</xsl:attribute>
											</xsl:if>
											<xsl:value-of select="string(ns4:UITNCode)"/>
										</casdo:CAUniqueCustomsNumberId>
									</xsl:for-each>
									<xsl:variable name="var400_result">
										<xsl:choose>
											<xsl:when test="string((string((string($var367_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:variable name="var379_result">
													<xsl:for-each select="$var361_RFOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:INN)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var379_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var380_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
												<xsl:variable name="var381_result">
													<xsl:for-each select="$var380_RKOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:choose>
													<xsl:when test="string(boolean(string($var381_result))) != 'false'">
														<xsl:variable name="var382_result">
															<xsl:for-each select="$var380_RKOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:BIN)) != 'false'">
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
														<xsl:variable name="var383_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
														<xsl:variable name="var384_result">
															<xsl:for-each select="$var383_RBOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:choose>
															<xsl:when test="string(boolean(string($var384_result))) != 'false'">
																<xsl:variable name="var385_result">
																	<xsl:for-each select="$var383_RBOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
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
																<xsl:variable name="var386_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
																<xsl:variable name="var387_result">
																	<xsl:for-each select="$var386_RAOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:choose>
																	<xsl:when test="string(boolean(string($var387_result))) != 'false'">
																		<xsl:variable name="var388_result">
																			<xsl:for-each select="$var386_RAOrganizationFeatures">
																				<xsl:choose>
																					<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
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
																		<xsl:variable name="var389_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																		<xsl:variable name="var390_result">
																			<xsl:for-each select="$var389_KGOrganizationFeatures">
																				<xsl:choose>
																					<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																						<xsl:value-of select="'1'"/>
																					</xsl:when>
																					<xsl:otherwise>
																						<xsl:value-of select="''"/>
																					</xsl:otherwise>
																				</xsl:choose>
																			</xsl:for-each>
																		</xsl:variable>
																		<xsl:choose>
																			<xsl:when test="string(boolean(string($var390_result))) != 'false'">
																				<xsl:variable name="var391_result">
																					<xsl:for-each select="$var389_KGOrganizationFeatures">
																						<xsl:choose>
																							<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																								<xsl:value-of select="'1'"/>
																							</xsl:when>
																							<xsl:otherwise>
																								<xsl:value-of select="''"/>
																							</xsl:otherwise>
																						</xsl:choose>
																					</xsl:for-each>
																				</xsl:variable>
																				<xsl:value-of select="boolean(string($var391_result))"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="false()"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:variable>
									<xsl:if test="string((string($var400_result) != 'false')) != 'false'">
										<csdo:TaxpayerId>
											<xsl:choose>
												<xsl:when test="string((string((string($var367_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:for-each select="$var361_RFOrganizationFeatures/ns1:INN">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var392_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
													<xsl:variable name="var393_result">
														<xsl:for-each select="$var392_RKOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:choose>
														<xsl:when test="string(boolean(string($var393_result))) != 'false'">
															<xsl:for-each select="$var392_RKOrganizationFeatures/ns1:BIN">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var394_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
															<xsl:variable name="var395_result">
																<xsl:for-each select="$var394_RBOrganizationFeatures">
																	<xsl:choose>
																		<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																			<xsl:value-of select="'1'"/>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:value-of select="''"/>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:for-each>
															</xsl:variable>
															<xsl:choose>
																<xsl:when test="string(boolean(string($var395_result))) != 'false'">
																	<xsl:for-each select="$var394_RBOrganizationFeatures/ns1:UNP">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:variable name="var396_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
																	<xsl:variable name="var397_result">
																		<xsl:for-each select="$var396_RAOrganizationFeatures">
																			<xsl:choose>
																				<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																					<xsl:value-of select="'1'"/>
																				</xsl:when>
																				<xsl:otherwise>
																					<xsl:value-of select="''"/>
																				</xsl:otherwise>
																			</xsl:choose>
																		</xsl:for-each>
																	</xsl:variable>
																	<xsl:choose>
																		<xsl:when test="string(boolean(string($var397_result))) != 'false'">
																			<xsl:for-each select="$var396_RAOrganizationFeatures/ns1:UNN">
																				<xsl:value-of select="string(.)"/>
																			</xsl:for-each>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:variable name="var398_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																			<xsl:variable name="var399_result">
																				<xsl:for-each select="$var398_KGOrganizationFeatures">
																					<xsl:choose>
																						<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																							<xsl:value-of select="'1'"/>
																						</xsl:when>
																						<xsl:otherwise>
																							<xsl:value-of select="''"/>
																						</xsl:otherwise>
																					</xsl:choose>
																				</xsl:for-each>
																			</xsl:variable>
																			<xsl:if test="string(boolean(string($var399_result))) != 'false'">
																				<xsl:for-each select="$var398_KGOrganizationFeatures/ns1:KGINN">
																					<xsl:value-of select="string(.)"/>
																				</xsl:for-each>
																			</xsl:if>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:otherwise>
											</xsl:choose>
										</csdo:TaxpayerId>
									</xsl:if>
									<xsl:variable name="var402_result">
										<xsl:choose>
											<xsl:when test="string((string((string($var365_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:variable name="var401_result">
													<xsl:for-each select="$var361_RFOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:KPP)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var401_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="false()"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:variable>
									<xsl:if test="string((string($var402_result) != 'false')) != 'false'">
										<csdo:TaxRegistrationReasonCode>
											<xsl:if test="string((string((string($var365_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:for-each select="$var361_RFOrganizationFeatures/ns1:KPP">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:if>
										</csdo:TaxRegistrationReasonCode>
									</xsl:if>
									<xsl:for-each select="ns4:SubjectAddressDetails">
										<ccdo:SubjectAddressDetails>
											<xsl:for-each select="ns4:AddressKindCode">
												<csdo:AddressKindCode>
													<xsl:value-of select="string(.)"/>
												</csdo:AddressKindCode>
											</xsl:for-each>
											<xsl:for-each select="ns4:CountryCode">
												<csdo:UnifiedCountryCode>
													<xsl:attribute name="codeListId">2021</xsl:attribute>
													<xsl:value-of select="string(.)"/>
												</csdo:UnifiedCountryCode>
											</xsl:for-each>
											<xsl:for-each select="ns4:TerritoryCode">
												<csdo:TerritoryCode>
													<xsl:value-of select="string(.)"/>
												</csdo:TerritoryCode>
											</xsl:for-each>
											<xsl:for-each select="ns4:Region">
												<csdo:RegionName>
													<xsl:value-of select="string(.)"/>
												</csdo:RegionName>
											</xsl:for-each>
											<xsl:for-each select="ns4:District">
												<csdo:DistrictName>
													<xsl:value-of select="string(.)"/>
												</csdo:DistrictName>
											</xsl:for-each>
											<xsl:for-each select="ns4:Town">
												<csdo:CityName>
													<xsl:value-of select="string(.)"/>
												</csdo:CityName>
											</xsl:for-each>
											<xsl:for-each select="ns4:City">
												<csdo:SettlementName>
													<xsl:value-of select="string(.)"/>
												</csdo:SettlementName>
											</xsl:for-each>
											<xsl:for-each select="ns4:StreetHouse">
												<csdo:StreetName>
													<xsl:value-of select="string(.)"/>
												</csdo:StreetName>
											</xsl:for-each>
											<xsl:for-each select="ns4:House">
												<csdo:BuildingNumberId>
													<xsl:value-of select="string(.)"/>
												</csdo:BuildingNumberId>
											</xsl:for-each>
											<xsl:for-each select="ns4:Room">
												<csdo:RoomNumberId>
													<xsl:value-of select="string(.)"/>
												</csdo:RoomNumberId>
											</xsl:for-each>
											<xsl:for-each select="ns4:PostalCode">
												<xsl:variable name="var403_resultof_cast" select="string(.)"/>
												<csdo:PostCode>
													<xsl:choose>
														<xsl:when test="string(($var403_resultof_cast = '.')) != 'false'">
															<xsl:value-of select="'000'"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="$var403_resultof_cast"/>
														</xsl:otherwise>
													</xsl:choose>
												</csdo:PostCode>
											</xsl:for-each>
											<xsl:for-each select="ns4:PostOfficeBoxId">
												<csdo:PostOfficeBoxId>
													<xsl:value-of select="string(.)"/>
												</csdo:PostOfficeBoxId>
											</xsl:for-each>
										</ccdo:SubjectAddressDetails>
									</xsl:for-each>
									<xsl:for-each select="$var360_CommunicationDetails/ns1:Phone">
										<ccdo:CommunicationDetails>
											<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
											<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
											<csdo:CommunicationChannelId>
												<xsl:value-of select="string(.)"/>
											</csdo:CommunicationChannelId>
										</ccdo:CommunicationDetails>
									</xsl:for-each>
									<xsl:for-each select="$var360_CommunicationDetails/ns1:Fax">
										<ccdo:CommunicationDetails>
											<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
											<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
											<csdo:CommunicationChannelId>
												<xsl:value-of select="string(.)"/>
											</csdo:CommunicationChannelId>
										</ccdo:CommunicationDetails>
									</xsl:for-each>
									<xsl:for-each select="$var360_CommunicationDetails/ns1:Telex">
										<ccdo:CommunicationDetails>
											<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
											<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
											<csdo:CommunicationChannelId>
												<xsl:value-of select="string(.)"/>
											</csdo:CommunicationChannelId>
										</ccdo:CommunicationDetails>
									</xsl:for-each>
									<xsl:for-each select="$var360_CommunicationDetails/ns1:E_mail">
										<ccdo:CommunicationDetails>
											<csdo:CommunicationChannelCode>EM</csdo:CommunicationChannelCode>
											<csdo:CommunicationChannelName>e-mail</csdo:CommunicationChannelName>
											<csdo:CommunicationChannelId>
												<xsl:value-of select="string(.)"/>
											</csdo:CommunicationChannelId>
										</ccdo:CommunicationDetails>
									</xsl:for-each>
								</cacdo:SubjectBranchDetails>
							</xsl:for-each>
							<xsl:for-each select="ns2:DeclarantEqualFlag">
								<xsl:variable name="var404_resultof_cast" select="string(.)"/>
								<casdo:EqualIndicator>
									<xsl:value-of select="string(((normalize-space($var404_resultof_cast) = 'true') or (normalize-space($var404_resultof_cast) = '1')))"/>
								</casdo:EqualIndicator>
							</xsl:for-each>
						</cacdo:FinancialSettlementSubjectDetails>
					</xsl:for-each>
					<xsl:for-each select="$var94_ESADoutCUGoodsShipment/ns0:TotalCustCost">
						<xsl:variable name="var405_CustCostCurrencyCode" select="$var94_ESADoutCUGoodsShipment/ns0:CustCostCurrencyCode"/>
						<casdo:CustomsValueAmount>
							<xsl:attribute name="currencyCode"><xsl:choose><xsl:when test="string(boolean($var405_CustCostCurrencyCode)) != 'false'"><xsl:for-each select="$var405_CustCostCurrencyCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'RUB'"/></xsl:otherwise></xsl:choose></xsl:attribute>
							<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
							<xsl:value-of select="string(number(string(.)))"/>
						</casdo:CustomsValueAmount>
					</xsl:for-each>
					<xsl:for-each select="$var94_ESADoutCUGoodsShipment/ns0:TotalCustomsValueAmount">
						<xsl:variable name="var10_CustCostCurrencyCode" select="$var94_ESADoutCUGoodsShipment/ns0:CustCostCurrencyCode"/>
						<casdo:TotalCustomsValueAmount>
							<xsl:attribute name="currencyCode"><xsl:choose><xsl:when test="string(boolean($var10_CustCostCurrencyCode)) != 'false'"><xsl:for-each select="$var10_CustCostCurrencyCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'RUB'"/></xsl:otherwise></xsl:choose></xsl:attribute>
							<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
							<xsl:value-of select="string(number(string(.)))"/>
						</casdo:TotalCustomsValueAmount>
					</xsl:for-each>
					<xsl:if test="string((((string($var102_resultof_exists) != 'false') or (string($var103_resultof_exists) != 'false')) or (string($var101_resultof_exists) != 'false'))) != 'false'">
						<cacdo:OriginCountryDetails>
							<casdo:CACountryCode>
								<xsl:attribute name="codeListId">2021</xsl:attribute>
								<xsl:choose>
									<xsl:when test="string((string($var102_resultof_exists) != 'false')) != 'false'">
										<xsl:for-each select="$var97_OriginCountryCode">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="'00'"/>
									</xsl:otherwise>
								</xsl:choose>
							</casdo:CACountryCode>
							<xsl:if test="string((string($var103_resultof_exists) != 'false')) != 'false'">
								<casdo:ShortCountryName>
									<xsl:if test="string((string($var103_resultof_exists) != 'false')) != 'false'">
										<xsl:for-each select="$var96_OriginCountryName">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:if>
								</casdo:ShortCountryName>
							</xsl:if>
							<xsl:if test="string((string($var101_resultof_exists) != 'false')) != 'false'">
								<csdo:TerritoryCode>
									<xsl:if test="string((string($var101_resultof_exists) != 'false')) != 'false'">
										<xsl:for-each select="$var95_RBOriginCountryCode">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:if>
								</csdo:TerritoryCode>
							</xsl:if>
						</cacdo:OriginCountryDetails>
					</xsl:if>
					<xsl:variable name="var406_result">
						<xsl:for-each select="$var100_ESADoutCUMainContractTerms">
							<xsl:choose>
								<xsl:when test="string(boolean(ns0:DealFeatureCode)) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:variable name="var407_result">
						<xsl:for-each select="$var100_ESADoutCUMainContractTerms">
							<xsl:choose>
								<xsl:when test="string(boolean(ns0:DealNatureCode)) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:if test="string((boolean(string($var406_result)) or boolean(string($var407_result)))) != 'false'">
						<cacdo:TransactionNatureDetails>
							<xsl:for-each select="$var100_ESADoutCUMainContractTerms/ns0:DealNatureCode">
								<casdo:TransactionNatureCode>
									<xsl:value-of select="string(.)"/>
								</casdo:TransactionNatureCode>
							</xsl:for-each>
							<xsl:for-each select="$var100_ESADoutCUMainContractTerms/ns0:DealFeatureCode">
								<casdo:TransactionFeatureCode>
									<xsl:value-of select="string(.)"/>
								</casdo:TransactionFeatureCode>
							</xsl:for-each>
						</cacdo:TransactionNatureDetails>
					</xsl:if>
					<xsl:for-each select="$var99_ESADoutCUConsigment">
						<xsl:variable name="var408_ContainerIndicator" select="ns0:ContainerIndicator"/>
						<xsl:variable name="var410_val">
							<xsl:choose>
								<xsl:when test="string(boolean($var408_ContainerIndicator)) != 'false'">
									<xsl:for-each select="$var408_ContainerIndicator">
										<xsl:variable name="var409_resultof_cast" select="string(.)"/>
										<xsl:value-of select="string(((normalize-space($var409_resultof_cast) = 'true') or (normalize-space($var409_resultof_cast) = '1')))"/>
									</xsl:for-each>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="'false'"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:variable>
						<cacdo:DeclarationConsignmentDetails>
							<casdo:ContainerIndicator>
								<xsl:value-of select="string(((normalize-space(string($var410_val)) = 'true') or (normalize-space(string($var410_val)) = '1')))"/>
							</casdo:ContainerIndicator>
							<xsl:for-each select="ns2:ESADout_CUBorderTransport">
								<cacdo:BorderTransportDetails>
									<xsl:for-each select="ns1:TransportModeCode">
										<csdo:UnifiedTransportModeCode>
											<xsl:attribute name="codeListId">2004</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</csdo:UnifiedTransportModeCode>
									</xsl:for-each>
									<xsl:for-each select="ns1:TransportNationalityCode">
										<casdo:RegistrationNationalityCode>
											<xsl:attribute name="codeListId">2021</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</casdo:RegistrationNationalityCode>
									</xsl:for-each>
									<xsl:for-each select="ns2:TransportMeansQuantity">
										<casdo:TransportMeansQuantity>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:TransportMeansQuantity>
									</xsl:for-each>
									<xsl:for-each select="ns2:TransportMeans">
										<xsl:variable name="var411_TransportIdentifier" select="ns1:TransportIdentifier"/>
										<cacdo:TransportMeansRegistrationIdDetails>
											<csdo:TransportMeansRegId>
												<xsl:for-each select="ns1:TransportMeansNationalityCode">
													<xsl:variable name="var412_resultof_cast" select="string(.)"/>
													<xsl:attribute name="countryCode"><xsl:choose><xsl:when test="string(($var412_resultof_cast = '00')) != 'false'"><xsl:value-of select="'AA'"/></xsl:when><xsl:otherwise><xsl:value-of select="$var412_resultof_cast"/></xsl:otherwise></xsl:choose></xsl:attribute>
												</xsl:for-each>
												<xsl:choose>
													<xsl:when test="string(boolean($var411_TransportIdentifier)) != 'false'">
														<xsl:for-each select="$var411_TransportIdentifier">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="'не указано'"/>
													</xsl:otherwise>
												</xsl:choose>
											</csdo:TransportMeansRegId>
											<xsl:for-each select="ns0:FirstTrailerRegId">
												<casdo:FirstTrailerRegId>
													<xsl:value-of select="string(.)"/>
												</casdo:FirstTrailerRegId>
											</xsl:for-each>
											<xsl:for-each select="ns0:SecondTrailerRegId">
												<casdo:SecondTrailerRegId>
													<xsl:value-of select="string(.)"/>
												</casdo:SecondTrailerRegId>
											</xsl:for-each>
											<xsl:for-each select="ns1:TransportRegNumber">
												<csdo:DocId>
													<xsl:value-of select="string(.)"/>
												</csdo:DocId>
											</xsl:for-each>
											<xsl:for-each select="ns1:VIN">
												<csdo:VehicleId>
													<xsl:value-of select="substring(string(.), '1', '17')"/>
												</csdo:VehicleId>
											</xsl:for-each>
											<xsl:for-each select="ns1:TransportKindCode">
												<casdo:TransportTypeCode>
													<xsl:attribute name="codeListId">2024</xsl:attribute>
													<xsl:value-of select="string(.)"/>
												</casdo:TransportTypeCode>
											</xsl:for-each>
											<xsl:for-each select="ns1:TransportMarkCode">
												<csdo:VehicleMakeCode>
													<xsl:attribute name="codeListId">2025</xsl:attribute>
													<xsl:value-of select="string(.)"/>
												</csdo:VehicleMakeCode>
											</xsl:for-each>
										</cacdo:TransportMeansRegistrationIdDetails>
									</xsl:for-each>
									<xsl:for-each select="ns2:MethodTransport">
										<casdo:ConveyanceMethodCode>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:ConveyanceMethodCode>
									</xsl:for-each>
									<xsl:for-each select="ns2:NameObject">
										<xsl:call-template name="splitBy">
											<xsl:with-param name="nodeName" select="'PlaceName'"/>
											<xsl:with-param name="nodeNS" select="'urn:EEC:M:CA:SimpleDataObjects:v1.5.2'"/>
											<xsl:with-param name="nodePrefix" select="'casdo'"/>
											<xsl:with-param name="text" select="."/>
											<xsl:with-param name="chunkSize" select="'120'"/>
										</xsl:call-template>
									</xsl:for-each>
								</cacdo:BorderTransportDetails>
							</xsl:for-each>
							<xsl:for-each select="ns2:ESADout_CUDepartureArrivalTransport">
								<cacdo:ArrivalDepartureTransportDetails>
									<xsl:for-each select="ns1:TransportModeCode">
										<csdo:UnifiedTransportModeCode>
											<xsl:attribute name="codeListId">2004</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</csdo:UnifiedTransportModeCode>
									</xsl:for-each>
									<xsl:for-each select="ns1:TransportNationalityCode">
										<casdo:RegistrationNationalityCode>
											<xsl:attribute name="codeListId">2021</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</casdo:RegistrationNationalityCode>
									</xsl:for-each>
									<xsl:for-each select="ns2:TransportMeansQuantity">
										<casdo:TransportMeansQuantity>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:TransportMeansQuantity>
									</xsl:for-each>
									<xsl:for-each select="ns2:TransportMeans">
										<xsl:variable name="var413_TransportIdentifier" select="ns1:TransportIdentifier"/>
										<cacdo:TransportMeansRegistrationIdDetails>
											<csdo:TransportMeansRegId>
												<xsl:for-each select="ns1:TransportMeansNationalityCode">
													<xsl:variable name="var414_resultof_cast" select="string(.)"/>
													<xsl:attribute name="countryCode"><xsl:choose><xsl:when test="string(($var414_resultof_cast = '00')) != 'false'"><xsl:value-of select="'AA'"/></xsl:when><xsl:otherwise><xsl:value-of select="$var414_resultof_cast"/></xsl:otherwise></xsl:choose></xsl:attribute>
												</xsl:for-each>
												<xsl:choose>
													<xsl:when test="string(boolean($var413_TransportIdentifier)) != 'false'">
														<xsl:for-each select="$var413_TransportIdentifier">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="'не указано'"/>
													</xsl:otherwise>
												</xsl:choose>
											</csdo:TransportMeansRegId>
											<xsl:for-each select="ns0:FirstTrailerRegId">
												<casdo:FirstTrailerRegId>
													<xsl:value-of select="string(.)"/>
												</casdo:FirstTrailerRegId>
											</xsl:for-each>
											<xsl:for-each select="ns0:SecondTrailerRegId">
												<casdo:SecondTrailerRegId>
													<xsl:value-of select="string(.)"/>
												</casdo:SecondTrailerRegId>
											</xsl:for-each>
											<xsl:for-each select="ns1:TransportRegNumber">
												<csdo:DocId>
													<xsl:value-of select="string(.)"/>
												</csdo:DocId>
											</xsl:for-each>
											<xsl:for-each select="ns1:VIN">
												<csdo:VehicleId>
													<xsl:value-of select="substring(string(.), '1', '17')"/>
												</csdo:VehicleId>
											</xsl:for-each>
											<xsl:for-each select="ns1:TransportKindCode">
												<casdo:TransportTypeCode>
													<xsl:attribute name="codeListId">2024</xsl:attribute>
													<xsl:value-of select="string(.)"/>
												</casdo:TransportTypeCode>
											</xsl:for-each>
											<xsl:for-each select="ns1:TransportMarkCode">
												<csdo:VehicleMakeCode>
													<xsl:attribute name="codeListId">2025</xsl:attribute>
													<xsl:value-of select="string(.)"/>
												</csdo:VehicleMakeCode>
											</xsl:for-each>
										</cacdo:TransportMeansRegistrationIdDetails>
									</xsl:for-each>
									<xsl:for-each select="ns2:MethodTransport">
										<casdo:ConveyanceMethodCode>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:ConveyanceMethodCode>
									</xsl:for-each>
									<xsl:for-each select="ns2:NameObject">
										<xsl:call-template name="splitBy">
											<xsl:with-param name="nodeName" select="'PlaceName'"/>
											<xsl:with-param name="nodeNS" select="'urn:EEC:M:CA:SimpleDataObjects:v1.5.2'"/>
											<xsl:with-param name="nodePrefix" select="'casdo'"/>
											<xsl:with-param name="text" select="."/>
											<xsl:with-param name="chunkSize" select="'120'"/>
										</xsl:call-template>
									</xsl:for-each>
								</cacdo:ArrivalDepartureTransportDetails>
							</xsl:for-each>
							<xsl:for-each select="ns2:ESADout_CUReloadingInfo">
								<xsl:variable name="var415_TransportMeansQuantity" select="ns0:TransportMeansQuantity"/>
								<xsl:variable name="var416_TransportNationalityCode" select="ns0:TransportNationalityCode"/>
								<xsl:variable name="var417_ReloadCountryCode" select="ns0:ReloadCountryCode"/>
								<xsl:variable name="var418_TransportModeCode" select="ns0:TransportModeCode"/>
								<xsl:variable name="var419_PlaceName" select="ns0:PlaceName"/>
								<xsl:variable name="var420_ReloadingTransportMeans" select="ns0:ReloadingTransportMeans"/>
								<cacdo:TranshipmentDetails>
									<xsl:for-each select="ns0:ContainerIndicator">
										<xsl:variable name="var421_resultof_cast" select="string(.)"/>
										<casdo:ContainerIndicator>
											<xsl:value-of select="string(((normalize-space($var421_resultof_cast) = 'true') or (normalize-space($var421_resultof_cast) = '1')))"/>
										</casdo:ContainerIndicator>
									</xsl:for-each>
									<casdo:CACountryCode>
										<xsl:attribute name="codeListId">2021</xsl:attribute>
										<xsl:choose>
											<xsl:when test="string(boolean($var417_ReloadCountryCode)) != 'false'">
												<xsl:for-each select="$var417_ReloadCountryCode">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="'00'"/>
											</xsl:otherwise>
										</xsl:choose>
									</casdo:CACountryCode>
									<xsl:for-each select="ns0:ReloadCountryName">
										<casdo:ShortCountryName>
											<xsl:value-of select="string(.)"/>
										</casdo:ShortCountryName>
									</xsl:for-each>
									<casdo:PlaceName>
										<xsl:choose>
											<xsl:when test="string(boolean($var419_PlaceName)) != 'false'">
												<xsl:for-each select="$var419_PlaceName">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="'не указано'"/>
											</xsl:otherwise>
										</xsl:choose>
									</casdo:PlaceName>
									<xsl:for-each select="ns0:ReloadingCustomsOffice">
										<ccdo:CustomsOfficeDetails>
											<csdo:CustomsOfficeCode>
												<xsl:value-of select="string(ns1:Code)"/>
											</csdo:CustomsOfficeCode>
											<xsl:for-each select="ns1:OfficeName">
												<csdo:CustomsOfficeName>
													<xsl:value-of select="string(.)"/>
												</csdo:CustomsOfficeName>
											</xsl:for-each>
											<csdo:UnifiedCountryCode>
												<xsl:attribute name="codeListId">2021</xsl:attribute>
												<xsl:value-of select="string(ns0:CountryCode)"/>
											</csdo:UnifiedCountryCode>
										</ccdo:CustomsOfficeDetails>
									</xsl:for-each>
									<xsl:if test="string((((boolean($var418_TransportModeCode) or boolean($var416_TransportNationalityCode)) or boolean($var420_ReloadingTransportMeans)) or boolean($var415_TransportMeansQuantity))) != 'false'">
										<cacdo:TranshipmentTransportDetails>
											<xsl:for-each select="$var418_TransportModeCode">
												<csdo:UnifiedTransportModeCode>
													<xsl:attribute name="codeListId">2004</xsl:attribute>
													<xsl:value-of select="string(.)"/>
												</csdo:UnifiedTransportModeCode>
											</xsl:for-each>
											<xsl:for-each select="$var416_TransportNationalityCode">
												<casdo:RegistrationNationalityCode>
													<xsl:attribute name="codeListId">2021</xsl:attribute>
													<xsl:value-of select="string(.)"/>
												</casdo:RegistrationNationalityCode>
											</xsl:for-each>
											<xsl:for-each select="$var415_TransportMeansQuantity">
												<casdo:TransportMeansQuantity>
													<xsl:value-of select="string(number(string(.)))"/>
												</casdo:TransportMeansQuantity>
											</xsl:for-each>
											<xsl:for-each select="$var420_ReloadingTransportMeans">
												<xsl:variable name="var422_TransportIdentifier" select="ns1:TransportIdentifier"/>
												<cacdo:TransportMeansRegistrationIdDetails>
													<csdo:TransportMeansRegId>
														<xsl:for-each select="ns1:TransportMeansNationalityCode">
															<xsl:variable name="var423_resultof_cast" select="string(.)"/>
															<xsl:attribute name="countryCode"><xsl:choose><xsl:when test="string(($var423_resultof_cast = '00')) != 'false'"><xsl:value-of select="'AA'"/></xsl:when><xsl:otherwise><xsl:value-of select="$var423_resultof_cast"/></xsl:otherwise></xsl:choose></xsl:attribute>
														</xsl:for-each>
														<xsl:choose>
															<xsl:when test="string(boolean($var422_TransportIdentifier)) != 'false'">
																<xsl:for-each select="$var422_TransportIdentifier">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="'не указано'"/>
															</xsl:otherwise>
														</xsl:choose>
													</csdo:TransportMeansRegId>
													<xsl:for-each select="ns0:FirstTrailerRegId">
														<casdo:FirstTrailerRegId>
															<xsl:value-of select="string(.)"/>
														</casdo:FirstTrailerRegId>
													</xsl:for-each>
													<xsl:for-each select="ns0:SecondTrailerRegId">
														<casdo:SecondTrailerRegId>
															<xsl:value-of select="string(.)"/>
														</casdo:SecondTrailerRegId>
													</xsl:for-each>
													<xsl:for-each select="ns1:TransportRegNumber">
														<csdo:DocId>
															<xsl:value-of select="string(.)"/>
														</csdo:DocId>
													</xsl:for-each>
													<xsl:for-each select="ns1:VIN">
														<csdo:VehicleId>
															<xsl:value-of select="substring(string(.), '1', '17')"/>
														</csdo:VehicleId>
													</xsl:for-each>
													<xsl:for-each select="ns1:TransportKindCode">
														<casdo:TransportTypeCode>
															<xsl:attribute name="codeListId">2024</xsl:attribute>
															<xsl:value-of select="string(.)"/>
														</casdo:TransportTypeCode>
													</xsl:for-each>
													<xsl:for-each select="ns1:TransportMarkCode">
														<csdo:VehicleMakeCode>
															<xsl:attribute name="codeListId">2025</xsl:attribute>
															<xsl:value-of select="string(.)"/>
														</csdo:VehicleMakeCode>
													</xsl:for-each>
												</cacdo:TransportMeansRegistrationIdDetails>
											</xsl:for-each>
										</cacdo:TranshipmentTransportDetails>
									</xsl:if>
									<xsl:for-each select="ns0:ReloadContainer/ns0:ContainerNumber">
										<casdo:ContainerId>
											<xsl:value-of select="string(.)"/>
										</casdo:ContainerId>
									</xsl:for-each>
								</cacdo:TranshipmentDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:BorderCustomsOffice">
								<cacdo:BorderCustomsOfficeDetails>
									<csdo:CustomsOfficeCode>
										<xsl:value-of select="string(ns1:Code)"/>
									</csdo:CustomsOfficeCode>
									<xsl:for-each select="ns1:OfficeName">
										<csdo:CustomsOfficeName>
											<xsl:value-of select="string(.)"/>
										</csdo:CustomsOfficeName>
									</xsl:for-each>
									<xsl:for-each select="ns1:CustomsCountryCode">
										<xsl:variable name="var424_resultof_cast" select="string(.)"/>
										<xsl:variable name="var425_resultof_equal" select="($var424_resultof_cast = '643')"/>
										<xsl:if test="string(((string($var425_resultof_equal) != 'false') or (($var424_resultof_cast = '398') or (($var424_resultof_cast = '112') or (($var424_resultof_cast = '051') or ($var424_resultof_cast = '417')))))) != 'false'">
											<csdo:UnifiedCountryCode>
												<xsl:attribute name="codeListId">2021</xsl:attribute>
												<xsl:choose>
													<xsl:when test="string((string($var425_resultof_equal) != 'false')) != 'false'">
														<xsl:value-of select="'RU'"/>
													</xsl:when>
													<xsl:when test="string(($var424_resultof_cast = '398')) != 'false'">
														<xsl:value-of select="'KZ'"/>
													</xsl:when>
													<xsl:when test="string(($var424_resultof_cast = '112')) != 'false'">
														<xsl:value-of select="'BY'"/>
													</xsl:when>
													<xsl:when test="string(($var424_resultof_cast = '051')) != 'false'">
														<xsl:value-of select="'AM'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:if test="string(($var424_resultof_cast = '417')) != 'false'">
															<xsl:value-of select="'KG'"/>
														</xsl:if>
													</xsl:otherwise>
												</xsl:choose>
											</csdo:UnifiedCountryCode>
										</xsl:if>
									</xsl:for-each>
								</cacdo:BorderCustomsOfficeDetails>
							</xsl:for-each>
							<xsl:for-each select="ns2:TDDeliveryPlace">
								<xsl:variable name="var426_AuthoriziedOperatorDetails" select="ns2:AuthoriziedOperatorDetails"/>
								<xsl:variable name="var427_DeliveryCustomsOffice" select="ns2:DeliveryCustomsOffice"/>
								<cacdo:TransitTerminationDetails>
									<ccdo:CustomsOfficeDetails>
										<csdo:CustomsOfficeCode>
											<xsl:value-of select="string($var427_DeliveryCustomsOffice/ns1:Code)"/>
										</csdo:CustomsOfficeCode>
										<xsl:for-each select="$var427_DeliveryCustomsOffice/ns1:OfficeName">
											<csdo:CustomsOfficeName>
												<xsl:value-of select="string(.)"/>
											</csdo:CustomsOfficeName>
										</xsl:for-each>
										<xsl:for-each select="$var427_DeliveryCustomsOffice/ns1:CustomsCountryCode">
											<xsl:variable name="var428_resultof_cast" select="string(.)"/>
											<xsl:variable name="var429_resultof_equal" select="($var428_resultof_cast = '643')"/>
											<xsl:if test="string(((string($var429_resultof_equal) != 'false') or (($var428_resultof_cast = '398') or (($var428_resultof_cast = '112') or (($var428_resultof_cast = '051') or ($var428_resultof_cast = '417')))))) != 'false'">
												<csdo:UnifiedCountryCode>
													<xsl:attribute name="codeListId">2021</xsl:attribute>
													<xsl:choose>
														<xsl:when test="string((string($var429_resultof_equal) != 'false')) != 'false'">
															<xsl:value-of select="'RU'"/>
														</xsl:when>
														<xsl:when test="string(($var428_resultof_cast = '398')) != 'false'">
															<xsl:value-of select="'KZ'"/>
														</xsl:when>
														<xsl:when test="string(($var428_resultof_cast = '112')) != 'false'">
															<xsl:value-of select="'BY'"/>
														</xsl:when>
														<xsl:when test="string(($var428_resultof_cast = '051')) != 'false'">
															<xsl:value-of select="'AM'"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:if test="string(($var428_resultof_cast = '417')) != 'false'">
																<xsl:value-of select="'KG'"/>
															</xsl:if>
														</xsl:otherwise>
													</xsl:choose>
												</csdo:UnifiedCountryCode>
											</xsl:if>
										</xsl:for-each>
									</ccdo:CustomsOfficeDetails>
									<xsl:for-each select="ns2:NumberCustomsZone">
										<casdo:CustomsControlZoneId>
											<xsl:value-of select="string(.)"/>
										</casdo:CustomsControlZoneId>
									</xsl:for-each>
									<xsl:for-each select="$var426_AuthoriziedOperatorDetails/ns2:OperatorRegistryDoc">
										<cacdo:RegisterDocumentIdDetails>
											<xsl:for-each select="ns0:CountryA2Code">
												<csdo:UnifiedCountryCode>
													<xsl:attribute name="codeListId">2021</xsl:attribute>
													<xsl:value-of select="string(.)"/>
												</csdo:UnifiedCountryCode>
											</xsl:for-each>
											<casdo:RegistrationNumberId>
												<xsl:value-of select="substring(string(ns0:DocId), '1', '25')"/>
											</casdo:RegistrationNumberId>
											<xsl:for-each select="ns0:ReregistrationCode">
												<casdo:ReregistrationCode>
													<xsl:value-of select="string(.)"/>
												</casdo:ReregistrationCode>
											</xsl:for-each>
											<xsl:for-each select="ns0:AEORegistryKindCode">
												<casdo:AEORegistryKindCode>
													<xsl:value-of select="string(.)"/>
												</casdo:AEORegistryKindCode>
											</xsl:for-each>
										</cacdo:RegisterDocumentIdDetails>
									</xsl:for-each>
									<xsl:for-each select="$var426_AuthoriziedOperatorDetails/ns2:OperatorAddress">
										<ccdo:SubjectAddressDetails>
											<xsl:for-each select="ns4:AddressKindCode">
												<csdo:AddressKindCode>
													<xsl:value-of select="string(.)"/>
												</csdo:AddressKindCode>
											</xsl:for-each>
											<xsl:for-each select="ns4:CountryCode">
												<csdo:UnifiedCountryCode>
													<xsl:attribute name="codeListId">2021</xsl:attribute>
													<xsl:value-of select="string(.)"/>
												</csdo:UnifiedCountryCode>
											</xsl:for-each>
											<xsl:for-each select="ns4:TerritoryCode">
												<csdo:TerritoryCode>
													<xsl:value-of select="string(.)"/>
												</csdo:TerritoryCode>
											</xsl:for-each>
											<xsl:for-each select="ns4:Region">
												<csdo:RegionName>
													<xsl:value-of select="string(.)"/>
												</csdo:RegionName>
											</xsl:for-each>
											<xsl:for-each select="ns4:District">
												<csdo:DistrictName>
													<xsl:value-of select="string(.)"/>
												</csdo:DistrictName>
											</xsl:for-each>
											<xsl:for-each select="ns4:Town">
												<csdo:CityName>
													<xsl:value-of select="string(.)"/>
												</csdo:CityName>
											</xsl:for-each>
											<xsl:for-each select="ns4:City">
												<csdo:SettlementName>
													<xsl:value-of select="string(.)"/>
												</csdo:SettlementName>
											</xsl:for-each>
											<xsl:for-each select="ns4:StreetHouse">
												<csdo:StreetName>
													<xsl:value-of select="string(.)"/>
												</csdo:StreetName>
											</xsl:for-each>
											<xsl:for-each select="ns4:House">
												<csdo:BuildingNumberId>
													<xsl:value-of select="string(.)"/>
												</csdo:BuildingNumberId>
											</xsl:for-each>
											<xsl:for-each select="ns4:Room">
												<csdo:RoomNumberId>
													<xsl:value-of select="string(.)"/>
												</csdo:RoomNumberId>
											</xsl:for-each>
											<xsl:for-each select="ns4:PostalCode">
												<xsl:variable name="var430_resultof_cast" select="string(.)"/>
												<csdo:PostCode>
													<xsl:choose>
														<xsl:when test="string(($var430_resultof_cast = '.')) != 'false'">
															<xsl:value-of select="'000'"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="$var430_resultof_cast"/>
														</xsl:otherwise>
													</xsl:choose>
												</csdo:PostCode>
											</xsl:for-each>
											<xsl:for-each select="ns4:PostOfficeBoxId">
												<csdo:PostOfficeBoxId>
													<xsl:value-of select="string(.)"/>
												</csdo:PostOfficeBoxId>
											</xsl:for-each>
										</ccdo:SubjectAddressDetails>
									</xsl:for-each>
								</cacdo:TransitTerminationDetails>
							</xsl:for-each>
						</cacdo:DeclarationConsignmentDetails>
					</xsl:for-each>
					<xsl:for-each select="$var94_ESADoutCUGoodsShipment/ns2:ESADout_CUGoodsLocation[(string(position()) = '1')]">
						<cacdo:GoodsLocationDetails>
							<casdo:GoodsLocationCode>
								<xsl:attribute name="codeListId">2023</xsl:attribute>
								<xsl:value-of select="string(ns2:InformationTypeCode)"/>
							</casdo:GoodsLocationCode>
							<csdo:CustomsOfficeCode>
								<xsl:value-of select="string(ns2:CustomsOffice)"/>
							</csdo:CustomsOfficeCode>
							<xsl:for-each select="ns2:LocationName">
								<casdo:PlaceName>
									<xsl:value-of select="substring(string(.), '1', '120')"/>
								</casdo:PlaceName>
							</xsl:for-each>
							<xsl:for-each select="ns2:GoodsLocationPlace">
								<casdo:CustomsControlZoneId>
									<xsl:value-of select="string(ns0:NumberCustomsZone)"/>
								</casdo:CustomsControlZoneId>
							</xsl:for-each>
							<xsl:for-each select="ns2:RegisterDocumentIdDetails">
								<cacdo:RegisterDocumentIdDetails>
									<xsl:for-each select="ns0:CountryA2Code">
										<csdo:UnifiedCountryCode>
											<xsl:attribute name="codeListId">2021</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</csdo:UnifiedCountryCode>
									</xsl:for-each>
									<casdo:RegistrationNumberId>
										<xsl:value-of select="substring(string(ns0:DocId), '1', '25')"/>
									</casdo:RegistrationNumberId>
									<xsl:for-each select="ns0:ReregistrationCode">
										<casdo:ReregistrationCode>
											<xsl:value-of select="string(.)"/>
										</casdo:ReregistrationCode>
									</xsl:for-each>
									<xsl:for-each select="ns0:AEORegistryKindCode">
										<casdo:AEORegistryKindCode>
											<xsl:value-of select="string(.)"/>
										</casdo:AEORegistryKindCode>
									</xsl:for-each>
								</cacdo:RegisterDocumentIdDetails>
							</xsl:for-each>
							<xsl:for-each select="ns2:Transport">
								<cacdo:GoodLocationTransportMeansDetails>
									<csdo:UnifiedTransportModeCode>
										<xsl:attribute name="codeListId">2004</xsl:attribute>
										<xsl:value-of select="string(ns0:TransporKind)"/>
									</csdo:UnifiedTransportModeCode>
									<xsl:for-each select="ns0:TransporIdentifier">
										<csdo:TransportMeansRegId>
											<xsl:value-of select="string(.)"/>
										</csdo:TransportMeansRegId>
									</xsl:for-each>
								</cacdo:GoodLocationTransportMeansDetails>
							</xsl:for-each>
							<xsl:for-each select="ns2:Address">
								<ccdo:SubjectAddressDetails>
									<xsl:for-each select="ns4:AddressKindCode">
										<csdo:AddressKindCode>
											<xsl:value-of select="string(.)"/>
										</csdo:AddressKindCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:CountryCode">
										<csdo:UnifiedCountryCode>
											<xsl:attribute name="codeListId">2021</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</csdo:UnifiedCountryCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:TerritoryCode">
										<csdo:TerritoryCode>
											<xsl:value-of select="string(.)"/>
										</csdo:TerritoryCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:Region">
										<csdo:RegionName>
											<xsl:value-of select="string(.)"/>
										</csdo:RegionName>
									</xsl:for-each>
									<xsl:for-each select="ns4:District">
										<csdo:DistrictName>
											<xsl:value-of select="string(.)"/>
										</csdo:DistrictName>
									</xsl:for-each>
									<xsl:for-each select="ns4:Town">
										<csdo:CityName>
											<xsl:value-of select="string(.)"/>
										</csdo:CityName>
									</xsl:for-each>
									<xsl:for-each select="ns4:City">
										<csdo:SettlementName>
											<xsl:value-of select="string(.)"/>
										</csdo:SettlementName>
									</xsl:for-each>
									<xsl:for-each select="ns4:StreetHouse">
										<csdo:StreetName>
											<xsl:value-of select="string(.)"/>
										</csdo:StreetName>
									</xsl:for-each>
									<xsl:for-each select="ns4:House">
										<csdo:BuildingNumberId>
											<xsl:value-of select="string(.)"/>
										</csdo:BuildingNumberId>
									</xsl:for-each>
									<xsl:for-each select="ns4:Room">
										<csdo:RoomNumberId>
											<xsl:value-of select="string(.)"/>
										</csdo:RoomNumberId>
									</xsl:for-each>
									<xsl:for-each select="ns4:PostalCode">
										<xsl:variable name="var431_resultof_cast" select="string(.)"/>
										<csdo:PostCode>
											<xsl:choose>
												<xsl:when test="string(($var431_resultof_cast = '.')) != 'false'">
													<xsl:value-of select="'000'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="$var431_resultof_cast"/>
												</xsl:otherwise>
											</xsl:choose>
										</csdo:PostCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:PostOfficeBoxId">
										<csdo:PostOfficeBoxId>
											<xsl:value-of select="string(.)"/>
										</csdo:PostOfficeBoxId>
									</xsl:for-each>
								</ccdo:SubjectAddressDetails>
							</xsl:for-each>
						</cacdo:GoodsLocationDetails>
					</xsl:for-each>
					<xsl:for-each select="$var94_ESADoutCUGoodsShipment/ns2:ESADout_CUGoods">
						<xsl:variable name="var15_cur" select="."/>
						<xsl:variable name="var432_DeliveryTime" select="ns0:DeliveryTime"/>
						<xsl:variable name="var433_GoodsDescription" select="ns0:GoodsDescription"/>
						<xsl:variable name="var434_RBOriginCountryCode" select="ns0:RBOriginCountryCode"/>
						<xsl:variable name="var435_OriginCountryName" select="ns0:OriginCountryName"/>
						<xsl:variable name="var436_OriginCountryCode" select="ns0:OriginCountryCode"/>
						<xsl:variable name="var437_ElectricalEnergGiven" select="ns2:ElectricalEnergGiven"/>
						<xsl:variable name="var438_OilField" select="ns0:OilField"/>
						<xsl:variable name="var439_QuantityFact" select="ns0:QuantityFact"/>
						<xsl:variable name="var440_DeliveryTimeEND" select="ns0:DeliveryTimeEND"/>
						<xsl:variable name="var441_ElectricalEnergReceived" select="ns2:ElectricalEnergReceived"/>
						<xsl:variable name="var442_TNVEDContract" select="ns0:TNVEDContract"/>
						<xsl:variable name="var443_resultof_exists" select="boolean($var440_DeliveryTimeEND)"/>
						<xsl:variable name="var444_resultof_exists" select="boolean($var436_OriginCountryCode)"/>
						<xsl:variable name="var445_resultof_exists" select="boolean($var435_OriginCountryName)"/>
						<xsl:variable name="var446_resultof_exists" select="boolean($var434_RBOriginCountryCode)"/>
						<xsl:variable name="var447_resultof_exists" select="boolean($var432_DeliveryTime)"/>
						<cacdo:DeclarationGoodsItemDetails>
							<casdo:ConsignmentItemOrdinal>
								<xsl:value-of select="string(number(string(ns0:GoodsNumeric)))"/>
							</casdo:ConsignmentItemOrdinal>
							<xsl:for-each select="ns0:GoodsTNVEDCode">
								<csdo:CommodityCode>
									<xsl:value-of select="string(.)"/>
								</csdo:CommodityCode>
							</xsl:for-each>
							<xsl:for-each select="$var433_GoodsDescription">
								<casdo:GoodsDescriptionText>
									<xsl:value-of select="string(.)"/>
								</casdo:GoodsDescriptionText>
							</xsl:for-each>
							<xsl:for-each select="ns0:GrossWeightQuantity">
								<csdo:UnifiedGrossMassMeasure>
									<xsl:attribute name="measurementUnitCode">166</xsl:attribute>
									<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
									<xsl:value-of select="string(number(string(.)))"/>
								</csdo:UnifiedGrossMassMeasure>
							</xsl:for-each>
							<xsl:for-each select="ns0:NetWeightQuantity">
								<csdo:UnifiedNetMassMeasure>
									<xsl:attribute name="measurementUnitCode">166</xsl:attribute>
									<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
									<xsl:value-of select="string(number(string(.)))"/>
								</csdo:UnifiedNetMassMeasure>
							</xsl:for-each>
							<xsl:for-each select="ns2:SupplementaryGoodsQuantity">
								<xsl:variable name="var448_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
								<cacdo:GoodsMeasureDetails>
									<casdo:GoodsMeasure>
										<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var448_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var448_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'000'"/></xsl:otherwise></xsl:choose></xsl:attribute>
										<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
										<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
									</casdo:GoodsMeasure>
									<xsl:for-each select="ns1:MeasureUnitQualifierName">
										<casdo:MeasureUnitAbbreviationCode>
											<xsl:value-of select="string(.)"/>
										</casdo:MeasureUnitAbbreviationCode>
									</xsl:for-each>
								</cacdo:GoodsMeasureDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:AdditionalSheetCount">
								<casdo:PageOrdinal>
									<xsl:value-of select="string(floor(number(substring(string(number(string(.))), '1', '3'))))"/>
								</casdo:PageOrdinal>
							</xsl:for-each>
							<xsl:for-each select="ns0:GoodsClassificationCode">
								<casdo:GoodsClassificationCode>
									<xsl:value-of select="string(.)"/>
								</casdo:GoodsClassificationCode>
							</xsl:for-each>
							<xsl:for-each select="ns0:CIMSign">
								<casdo:CIMSignCode>
									<xsl:value-of select="string(.)"/>
								</casdo:CIMSignCode>
							</xsl:for-each>
							<xsl:for-each select="ns0:AdditionalSign">
								<casdo:GoodsProhibitionFreeCode>
									<xsl:value-of select="string(.)"/>
								</casdo:GoodsProhibitionFreeCode>
							</xsl:for-each>
							<xsl:for-each select="ns0:RestrictionSign">
								<casdo:ProhibitionCode>
									<xsl:value-of select="string(.)"/>
								</casdo:ProhibitionCode>
							</xsl:for-each>
							<xsl:for-each select="ns0:IntellectPropertySign">
								<casdo:IPOSignCode>
									<xsl:value-of select="string(.)"/>
								</casdo:IPOSignCode>
							</xsl:for-each>
							<xsl:for-each select="ns0:GoodsTraceabilityCode">
								<casdo:GoodsTraceabilityCode>
									<xsl:value-of select="string(.)"/>
								</casdo:GoodsTraceabilityCode>
							</xsl:for-each>
							<xsl:for-each select="ns0:GoodFeatures">
								<casdo:GoodsFeatureCode>
									<xsl:value-of select="string(.)"/>
								</casdo:GoodsFeatureCode>
							</xsl:for-each>
							<xsl:for-each select="ns0:GoodsAddTNVEDCode">
								<casdo:CommodityAddCode>
									<xsl:value-of select="string(.)"/>
								</casdo:CommodityAddCode>
							</xsl:for-each>
							<xsl:for-each select="ns0:LicenseGoodsKindCode">
								<casdo:LicenseGoodsKindCode>
									<xsl:value-of select="string(.)"/>
								</casdo:LicenseGoodsKindCode>
							</xsl:for-each>
							<xsl:for-each select="ns2:MilitaryProducts">
								<xsl:variable name="var449_resultof_cast" select="string(.)"/>
								<casdo:GoodsMilitaryIndicator>
									<xsl:value-of select="string(((normalize-space($var449_resultof_cast) = 'true') or (normalize-space($var449_resultof_cast) = '1')))"/>
								</casdo:GoodsMilitaryIndicator>
							</xsl:for-each>
							<xsl:for-each select="ns2:SupplementaryGoodsQuantity1">
								<xsl:variable name="var450_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
								<cacdo:AddGoodsMeasureDetails>
									<casdo:GoodsMeasure>
										<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var450_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var450_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'000'"/></xsl:otherwise></xsl:choose></xsl:attribute>
										<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
										<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
									</casdo:GoodsMeasure>
									<xsl:for-each select="ns1:MeasureUnitQualifierName">
										<casdo:MeasureUnitAbbreviationCode>
											<xsl:value-of select="string(.)"/>
										</casdo:MeasureUnitAbbreviationCode>
									</xsl:for-each>
								</cacdo:AddGoodsMeasureDetails>
							</xsl:for-each>
							<xsl:for-each select="ns2:TotalGrossMassMeasure">
								<xsl:variable name="var8_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
								<casdo:TotalGrossMassMeasure>
									<xsl:attribute name="measurementUnitCode" namespace=""><xsl:choose><xsl:when test="string(boolean($var8_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var8_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'166'"/></xsl:otherwise></xsl:choose></xsl:attribute>
									<xsl:attribute name="measurementUnitCodeListId" namespace="">2016</xsl:attribute>
									<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
								</casdo:TotalGrossMassMeasure>
							</xsl:for-each>
							<xsl:for-each select="ns2:TotalNetMassMeasure">
								<xsl:variable name="var9_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
								<casdo:TotalNetMassMeasure>
									<xsl:attribute name="measurementUnitCode" namespace=""><xsl:choose><xsl:when test="string(boolean($var9_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var9_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'166'"/></xsl:otherwise></xsl:choose></xsl:attribute>
									<xsl:attribute name="measurementUnitCodeListId" namespace="">2016</xsl:attribute>
									<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
								</casdo:TotalNetMassMeasure>
							</xsl:for-each>
							<xsl:for-each select="ns0:GoodsGroupDescription">
								<cacdo:GoodsItemGroupDetails>
									<xsl:for-each select="ns0:GoodsDescription">
										<casdo:GoodsDescriptionText>
											<xsl:value-of select="string(.)"/>
										</casdo:GoodsDescriptionText>
									</xsl:for-each>
									<xsl:for-each select="ns0:ObjectOrdinal">
										<csdo:ObjectOrdinal>
											<xsl:value-of select="string(.)"/>
										</csdo:ObjectOrdinal>
									</xsl:for-each>
									<xsl:for-each select="ns0:GoodsGroupInformation">
										<xsl:variable name="var452_DateIssue" select="ns0:DateIssue"/>
										<xsl:variable name="var453_GoodsModel" select="ns0:GoodsModel"/>
										<xsl:variable name="var455_ProductionPlaceName" select="ns0:ProductionPlaceName"/>
										<xsl:variable name="var456_GoodsMarking" select="ns0:GoodsMarking"/>
										<xsl:variable name="var457_GoodsStandard" select="ns0:GoodsStandard"/>
										<xsl:variable name="var458_WoodDescriptionDetails" select="ns0:WoodDescriptionDetails"/>
										<xsl:variable name="var459_SerialNumber" select="ns0:SerialNumber"/>
										<xsl:variable name="var460_GoodsMark" select="ns0:GoodsMark"/>
										<xsl:variable name="var461_TradeMark" select="ns0:TradeMark"/>
										<xsl:variable name="var462_GoodsSort" select="ns0:GoodsSort"/>
										<xsl:variable name="var463_Dimensions" select="ns0:Dimensions"/>
										<cacdo:CommodityGroupItemDetails>
											<xsl:if test="string(((((((((boolean($var452_DateIssue) or boolean($var453_GoodsModel)) or boolean($var455_ProductionPlaceName)) or boolean($var456_GoodsMarking)) or boolean($var457_GoodsStandard)) or boolean($var458_WoodDescriptionDetails)) or boolean($var459_SerialNumber)) or boolean($var460_GoodsMark)) or boolean($var461_TradeMark))) != 'false'">
												<xsl:for-each select="ns0:RecordId">
													<casdo:LineId>
														<xsl:value-of select="string(.)"/>
													</casdo:LineId>
												</xsl:for-each>
												<cacdo:CommodityDescriptionDetails>
													<xsl:for-each select="$var461_TradeMark">
														<casdo:TradeMarkName>
															<xsl:value-of select="string(.)"/>
														</casdo:TradeMarkName>
													</xsl:for-each>
													<xsl:for-each select="$var455_ProductionPlaceName">
														<casdo:ProductionPlaceName>
															<xsl:value-of select="string(.)"/>
														</casdo:ProductionPlaceName>
													</xsl:for-each>
													<xsl:for-each select="$var460_GoodsMark">
														<csdo:ProductMarkName>
															<xsl:value-of select="string(.)"/>
														</csdo:ProductMarkName>
													</xsl:for-each>
													<xsl:for-each select="$var453_GoodsModel">
														<csdo:ProductModelName>
															<xsl:value-of select="string(.)"/>
														</csdo:ProductModelName>
													</xsl:for-each>
													<xsl:for-each select="$var456_GoodsMarking">
														<csdo:ProductId>
															<xsl:value-of select="string(.)"/>
														</csdo:ProductId>
													</xsl:for-each>
													<xsl:for-each select="$var462_GoodsSort">
														<csdo:ProductSortName>
															<xsl:value-of select="string(.)"/>
														</csdo:ProductSortName>
													</xsl:for-each>
													<xsl:for-each select="$var457_GoodsStandard">
														<casdo:StandardName>
															<xsl:value-of select="substring(string(.), '1', '40')"/>
														</casdo:StandardName>
													</xsl:for-each>
													<xsl:for-each select="$var459_SerialNumber">
														<csdo:ProductInstanceId>
															<xsl:value-of select="string(.)"/>
														</csdo:ProductInstanceId>
													</xsl:for-each>
													<xsl:for-each select="$var452_DateIssue">
														<csdo:ManufactureDate>
															<xsl:value-of select="string(.)"/>
														</csdo:ManufactureDate>
													</xsl:for-each>
												</cacdo:CommodityDescriptionDetails>
												<xsl:if test="ns0:Manufacturer|ns0:ManufacturerINN|ns0:ManufacturerOKATO|ns0:ManufacturerKPP">
													<cacdo:ManufacturerDetails>
														<xsl:for-each select="ns0:Manufacturer">
															<csdo:SubjectName>
																<xsl:value-of select="string(.)"/>
															</csdo:SubjectName>
														</xsl:for-each>
														<xsl:for-each select="ns0:ManufacturerINN">
															<csdo:TaxpayerId>
																<xsl:value-of select="string(.)"/>
															</csdo:TaxpayerId>
														</xsl:for-each>
														<xsl:for-each select="ns0:ManufacturerKPP">
															<csdo:TaxRegistrationReasonCode>
																<xsl:value-of select="string(.)"/>
															</csdo:TaxRegistrationReasonCode>
														</xsl:for-each>
														<xsl:if test="ns0:ManufacturerOKATO">
															<ccdo:SubjectAddressDetails>
																<xsl:for-each select="ns0:ManufacturerOKATO">
																	<csdo:TerritoryCode>
																		<xsl:value-of select="string(.)"/>
																	</csdo:TerritoryCode>
																</xsl:for-each>
															</ccdo:SubjectAddressDetails>
														</xsl:if>
													</cacdo:ManufacturerDetails>
												</xsl:if>
											</xsl:if>
											<xsl:for-each select="ns0:Dimensions">
												<ccdo:UnifiedOverallDimensionDetails>
													<xsl:for-each select="ns0:LengthMeasure">
														<csdo:UnifiedLengthMeasure>
															<xsl:attribute name="measurementUnitCode"><xsl:value-of select="string(ns0:MeasureUnitQualifierCode)"/></xsl:attribute>
															<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
															<xsl:value-of select="string(number(string(ns0:MeasuredAmount)))"/>
														</csdo:UnifiedLengthMeasure>
													</xsl:for-each>
													<xsl:for-each select="ns0:WidthMeasure">
														<csdo:UnifiedWidthMeasure>
															<xsl:attribute name="measurementUnitCode"><xsl:value-of select="string(ns0:MeasureUnitQualifierCode)"/></xsl:attribute>
															<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
															<xsl:value-of select="string(number(string(ns0:MeasuredAmount)))"/>
														</csdo:UnifiedWidthMeasure>
													</xsl:for-each>
													<xsl:for-each select="ns0:HeightMeasure">
														<csdo:UnifiedHeightMeasure>
															<xsl:attribute name="measurementUnitCode"><xsl:value-of select="string(ns0:MeasureUnitQualifierCode)"/></xsl:attribute>
															<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
															<xsl:value-of select="string(number(string(ns0:MeasuredAmount)))"/>
														</csdo:UnifiedHeightMeasure>
													</xsl:for-each>
												</ccdo:UnifiedOverallDimensionDetails>
											</xsl:for-each>
											<xsl:for-each select="ns0:WoodDescriptionDetails">
												<cacdo:WoodDescriptionDetails>
													<xsl:for-each select="ns0:WoodSortiment">
														<casdo:WoodSortimentName>
															<xsl:value-of select="string(.)"/>
														</casdo:WoodSortimentName>
													</xsl:for-each>
													<xsl:for-each select="ns0:WoodKind">
														<casdo:WoodKindName>
															<xsl:value-of select="string(.)"/>
														</casdo:WoodKindName>
													</xsl:for-each>
													<xsl:for-each select="ns0:ProductSortName">
														<csdo:ProductSortName>
															<xsl:value-of select="string(.)"/>
														</csdo:ProductSortName>
													</xsl:for-each>
													<xsl:for-each select="ns0:AllowanceDetails">
														<cacdo:AllowanceDetails>
															<xsl:for-each select="ns0:LengthMeasure">
																<csdo:UnifiedLengthMeasure>
																	<xsl:attribute name="measurementUnitCode"><xsl:value-of select="string(ns0:MeasureUnitQualifierCode)"/></xsl:attribute>
																	<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
																	<xsl:value-of select="string(number(string(ns0:MeasuredAmount)))"/>
																</csdo:UnifiedLengthMeasure>
															</xsl:for-each>
															<xsl:for-each select="ns0:WidthMeasure">
																<csdo:UnifiedWidthMeasure>
																	<xsl:attribute name="measurementUnitCode"><xsl:value-of select="string(ns0:MeasureUnitQualifierCode)"/></xsl:attribute>
																	<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
																	<xsl:value-of select="string(number(string(ns0:MeasuredAmount)))"/>
																</csdo:UnifiedWidthMeasure>
															</xsl:for-each>
															<xsl:for-each select="ns0:HeightMeasure">
																<csdo:UnifiedHeightMeasure>
																	<xsl:attribute name="measurementUnitCode"><xsl:value-of select="string(ns0:MeasureUnitQualifierCode)"/></xsl:attribute>
																	<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
																	<xsl:value-of select="string(number(string(ns0:MeasuredAmount)))"/>
																</csdo:UnifiedHeightMeasure>
															</xsl:for-each>
														</cacdo:AllowanceDetails>
													</xsl:for-each>
													<xsl:for-each select="ns0:DeviationDetails">
														<cacdo:DeviationDetails>
															<xsl:for-each select="ns0:LengthMeasure">
																<csdo:UnifiedLengthMeasure>
																	<xsl:attribute name="measurementUnitCode"><xsl:value-of select="string(ns0:MeasureUnitQualifierCode)"/></xsl:attribute>
																	<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
																	<xsl:value-of select="string(number(string(ns0:MeasuredAmount)))"/>
																</csdo:UnifiedLengthMeasure>
															</xsl:for-each>
															<xsl:for-each select="ns0:WidthMeasure">
																<csdo:UnifiedWidthMeasure>
																	<xsl:attribute name="measurementUnitCode"><xsl:value-of select="string(ns0:MeasureUnitQualifierCode)"/></xsl:attribute>
																	<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
																	<xsl:value-of select="string(number(string(ns0:MeasuredAmount)))"/>
																</csdo:UnifiedWidthMeasure>
															</xsl:for-each>
															<xsl:for-each select="ns0:HeightMeasure">
																<csdo:UnifiedHeightMeasure>
																	<xsl:attribute name="measurementUnitCode"><xsl:value-of select="string(ns0:MeasureUnitQualifierCode)"/></xsl:attribute>
																	<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
																	<xsl:value-of select="string(number(string(ns0:MeasuredAmount)))"/>
																</csdo:UnifiedHeightMeasure>
															</xsl:for-each>
														</cacdo:DeviationDetails>
													</xsl:for-each>
													<xsl:for-each select="ns0:DiameterRangeDetails">
														<cacdo:DiameterRangeDetails>
															<xsl:for-each select="ns0:MinRangeMeasure">
																<xsl:variable name="var11_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
																<casdo:MinRangeMeasure>
																	<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var11_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var11_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'006'"/></xsl:otherwise></xsl:choose></xsl:attribute>
																	<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
																	<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
																</casdo:MinRangeMeasure>
															</xsl:for-each>
															<xsl:for-each select="ns0:MaxRangeMeasure">
																<xsl:variable name="var12_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
																<casdo:MaxRangeMeasure>
																	<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var12_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var12_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'006'"/></xsl:otherwise></xsl:choose></xsl:attribute>
																	<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
																	<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
																</casdo:MaxRangeMeasure>
															</xsl:for-each>
														</cacdo:DiameterRangeDetails>
													</xsl:for-each>
													<xsl:for-each select="ns0:ContractVolumeMeasure">
														<xsl:variable name="var13_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
														<casdo:ContractVolumeMeasure>
															<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var13_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var13_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'113'"/></xsl:otherwise></xsl:choose></xsl:attribute>
															<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
															<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
														</casdo:ContractVolumeMeasure>
													</xsl:for-each>
													<xsl:for-each select="ns0:FactVolumeMeasure">
														<xsl:variable name="var14_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
														<casdo:FactVolumeMeasure>
															<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var14_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var14_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'113'"/></xsl:otherwise></xsl:choose></xsl:attribute>
															<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
															<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
														</casdo:FactVolumeMeasure>
													</xsl:for-each>
												</cacdo:WoodDescriptionDetails>
											</xsl:for-each>
											<xsl:for-each select="ns0:GoodsGroupQuantity">
												<xsl:variable name="var464_MeasureUnitQualifierCode" select="ns0:MeasureUnitQualifierCode"/>
												<cacdo:GoodsMeasureDetails>
													<casdo:GoodsMeasure>
														<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var464_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var464_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'166'"/></xsl:otherwise></xsl:choose></xsl:attribute>
														<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
														<xsl:value-of select="string(number(string(ns0:GoodsQuantity)))"/>
													</casdo:GoodsMeasure>
													<xsl:for-each select="ns0:MeasureUnitQualifierName">
														<casdo:MeasureUnitAbbreviationCode>
															<xsl:value-of select="string(.)"/>
														</casdo:MeasureUnitAbbreviationCode>
													</xsl:for-each>
												</cacdo:GoodsMeasureDetails>
											</xsl:for-each>
										</cacdo:CommodityGroupItemDetails>
									</xsl:for-each>
								</cacdo:GoodsItemGroupDetails>
							</xsl:for-each>
							<xsl:for-each select="ns2:GoodsAutomobile">
								<xsl:variable name="var465_MarkCode" select="ns0:MarkCode"/>
								<xsl:variable name="var466_Model" select="ns0:Model"/>
								<xsl:variable name="var467_Mark" select="ns0:Mark"/>
								<cacdo:DTAutomobileDetails>
									<xsl:for-each select="ns0:VINID">
										<csdo:VehicleId>
											<xsl:value-of select="substring(string(.), '1', '17')"/>
										</csdo:VehicleId>
									</xsl:for-each>
									<xsl:for-each select="ns0:ChassisID">
										<csdo:VehicleChassisId>
											<xsl:value-of select="substring(string(.), '1', '20')"/>
										</csdo:VehicleChassisId>
									</xsl:for-each>
									<xsl:for-each select="ns0:BodyID">
										<csdo:VehicleBodyId>
											<xsl:value-of select="substring(string(.), '1', '20')"/>
										</csdo:VehicleBodyId>
									</xsl:for-each>
									<xsl:if test="string(((boolean($var465_MarkCode) or boolean($var466_Model)) or boolean($var467_Mark))) != 'false'">
										<cacdo:VehicleModelDetails>
											<xsl:for-each select="$var465_MarkCode">
												<csdo:VehicleMakeCode>
													<xsl:attribute name="codeListId">2025</xsl:attribute>
													<xsl:value-of select="string(.)"/>
												</csdo:VehicleMakeCode>
											</xsl:for-each>
											<xsl:for-each select="$var467_Mark">
												<csdo:VehicleMakeName>
													<xsl:value-of select="string(.)"/>
												</csdo:VehicleMakeName>
											</xsl:for-each>
											<xsl:for-each select="$var466_Model">
												<casdo:VehicleModelName>
													<xsl:value-of select="string(.)"/>
												</casdo:VehicleModelName>
											</xsl:for-each>
										</cacdo:VehicleModelDetails>
									</xsl:if>
									<xsl:for-each select="ns0:OfftakeYear">
										<csdo:ManufactureDate>
											<xsl:value-of select="concat(string(.), '-01-01')"/>
										</csdo:ManufactureDate>
									</xsl:for-each>
									<xsl:for-each select="ns0:EngineID">
										<csdo:EngineId>
											<xsl:value-of select="substring(string(.), '1', '20')"/>
										</csdo:EngineId>
									</xsl:for-each>
									<xsl:for-each select="ns0:EngineVolumeQuanity">
										<casdo:EngineVolumeMeasure>
											<xsl:attribute name="measurementUnitCode"><xsl:value-of select="string(ns0:MeasureUnitQualifierCode)"/></xsl:attribute>
											<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
											<xsl:value-of select="string(number(string(ns0:MeasuredAmount)))"/>
										</casdo:EngineVolumeMeasure>
									</xsl:for-each>
									<xsl:for-each select="ns0:EngineMaxPowerMeasure">
										<csdo:EngineMaxPowerMeasure>
											<xsl:attribute name="measurementUnitCode"><xsl:value-of select="string(ns0:MeasureUnitQualifierCode)"/></xsl:attribute>
											<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
											<xsl:value-of select="string(number(string(ns0:MeasuredAmount)))"/>
										</csdo:EngineMaxPowerMeasure>
									</xsl:for-each>
									<xsl:for-each select="ns0:PassedKilometerQuantity">
										<casdo:VehicleMileageMeasure>
											<xsl:for-each select="ns0:MeasureUnitQualifierName"/>
											<xsl:attribute name="measurementUnitCode"><xsl:value-of select="string(ns0:MeasureUnitQualifierCode)"/></xsl:attribute>
											<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
											<xsl:value-of select="string(number(string(ns0:MeasuredAmount)))"/>
										</casdo:VehicleMileageMeasure>
									</xsl:for-each>
									<xsl:for-each select="ns0:CarCostInfo">
										<casdo:CAValueAmount>
											<xsl:attribute name="currencyCode"><xsl:value-of select="string(ns0:CarCostCurrencyCode)"/></xsl:attribute>
											<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
											<xsl:value-of select="string(number(string(ns0:CarCost)))"/>
										</casdo:CAValueAmount>
									</xsl:for-each>
									<xsl:for-each select="ns0:EmergencyDeviceID">
										<casdo:EmergencyDeviceId>
											<xsl:value-of select="string(.)"/>
										</casdo:EmergencyDeviceId>
									</xsl:for-each>
								</cacdo:DTAutomobileDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:IPObjectRegistryNum">
								<cacdo:IPObjectRegistryIdDetails>
									<casdo:RegistryOwnerCode>
										<xsl:value-of select="string(ns0:DocumentModeCode)"/>
									</casdo:RegistryOwnerCode>
									<xsl:for-each select="ns0:CountryCode">
										<csdo:UnifiedCountryCode>
											<xsl:attribute name="codeListId">2021</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</csdo:UnifiedCountryCode>
									</xsl:for-each>
									<casdo:IPObjectId>
										<xsl:value-of select="string(ns0:IPORegistryNumber)"/>
									</casdo:IPObjectId>
								</cacdo:IPObjectRegistryIdDetails>
							</xsl:for-each>
							<xsl:for-each select="ns2:ESADGoodsPackaging">
								<cacdo:CargoPackagePalletDetails>
									<xsl:for-each select="ns0:PakageTypeCode">
										<casdo:PackageAvailabilityCode>
											<xsl:value-of select="string(.)"/>
										</casdo:PackageAvailabilityCode>
									</xsl:for-each>
									<xsl:for-each select="ns0:PakageQuantity">
										<casdo:CargoQuantity>
											<xsl:value-of select="string(floor(number(string(.))))"/>
										</casdo:CargoQuantity>
									</xsl:for-each>
									<xsl:for-each select="ns0:PakagePartQuantity">
										<casdo:CargoPartQuantity>
											<xsl:value-of select="string(floor(number(string(.))))"/>
										</casdo:CargoPartQuantity>
									</xsl:for-each>
									<xsl:for-each select="ns0:PackagePalleteInformation">
										<xsl:variable name="var468_PalleteCode" select="ns0:PalleteCode"/>
										<xsl:variable name="var469_InfoKindCode" select="ns0:InfoKindCode"/>
										<cacdo:PackagePalletDetails>
											<casdo:CargoPackageInfoKindCode>
												<xsl:choose>
													<xsl:when test="string(boolean($var469_InfoKindCode)) != 'false'">
														<xsl:for-each select="$var469_InfoKindCode">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="'9'"/>
													</xsl:otherwise>
												</xsl:choose>
											</casdo:CargoPackageInfoKindCode>
											<csdo:PackageKindCode>
												<xsl:attribute name="codeListId">2013</xsl:attribute>
												<xsl:choose>
													<xsl:when test="string(boolean($var468_PalleteCode)) != 'false'">
														<xsl:for-each select="$var468_PalleteCode">
															<xsl:value-of select="translate(string(.), 'АВСЕНКМОРТХУ', 'ABCEHKMOPTXY')"/>
														</xsl:for-each>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="'00'"/>
													</xsl:otherwise>
												</xsl:choose>
											</csdo:PackageKindCode>
											<xsl:for-each select="ns0:PalleteQuantity">
												<csdo:PackageQuantity>
													<xsl:value-of select="string(number(string(.)))"/>
												</csdo:PackageQuantity>
											</xsl:for-each>
											<xsl:for-each select="ns0:CargoDescriptionText">
												<casdo:CargoDescriptionText>
													<xsl:value-of select="string(.)"/>
												</casdo:CargoDescriptionText>
											</xsl:for-each>
										</cacdo:PackagePalletDetails>
									</xsl:for-each>
								</cacdo:CargoPackagePalletDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:NetWeightQuantity2">
								<casdo:CleanNetMassMeasure>
									<xsl:attribute name="measurementUnitCode">166</xsl:attribute>
									<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
									<xsl:value-of select="string(number(string(.)))"/>
								</casdo:CleanNetMassMeasure>
							</xsl:for-each>
							<xsl:for-each select="ns2:ESADContainer">
								<cacdo:ContainerListDetails>
									<xsl:for-each select="ns0:ContainerKind">
										<csdo:PackageKindCode>
											<xsl:attribute name="codeListId">2013</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</csdo:PackageKindCode>
									</xsl:for-each>
									<xsl:for-each select="ns0:ContainerNumber">
										<cacdo:ContainerDetails>
											<casdo:ContainerId>
												<xsl:value-of select="string(ns0:ContainerIdentificaror)"/>
											</casdo:ContainerId>
											<xsl:for-each select="ns0:FullIndicator">
												<casdo:FullItemCode>
													<xsl:value-of select="string(.)"/>
												</casdo:FullItemCode>
											</xsl:for-each>
										</cacdo:ContainerDetails>
									</xsl:for-each>
									<xsl:for-each select="ns0:ContainerQuantity">
										<casdo:ContainerQuantity>
											<xsl:value-of select="string(floor(number(substring(string(number(string(.))), '1', '6'))))"/>
										</casdo:ContainerQuantity>
									</xsl:for-each>
								</cacdo:ContainerListDetails>
							</xsl:for-each>
							<xsl:for-each select="ns2:ESADExcise">
								<cacdo:ExciseStampDetails>
									<casdo:ExciseStampQuantity>
										<xsl:value-of select="string(number(string(ns0:ExciseQuantity)))"/>
									</casdo:ExciseStampQuantity>
									<xsl:for-each select="ns0:ExciseSerieses">
										<casdo:ExciseStampSeriesId>
											<xsl:value-of select="substring(string(.), '1', '8')"/>
										</casdo:ExciseStampSeriesId>
									</xsl:for-each>
									<xsl:for-each select="ns0:ExciseList">
										<cacdo:ExciseStampIdListDetails>
											<xsl:for-each select="ns0:ExciseNumber">
												<casdo:ExciseStampId>
													<xsl:value-of select="string(number(string(.)))"/>
												</casdo:ExciseStampId>
											</xsl:for-each>
										</cacdo:ExciseStampIdListDetails>
									</xsl:for-each>
									<xsl:for-each select="ns0:ExciseRange">
										<cacdo:ExciseStampRangeDetails>
											<casdo:ExciseFirstStampId>
												<xsl:value-of select="string(number(string(ns0:ExciseFirstNumber)))"/>
											</casdo:ExciseFirstStampId>
											<casdo:ExciseLastStampId>
												<xsl:value-of select="string(number(string(ns0:ExciseLastNumber)))"/>
											</casdo:ExciseLastStampId>
										</cacdo:ExciseStampRangeDetails>
									</xsl:for-each>
								</cacdo:ExciseStampDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:CIMIdDetails">
								<cacdo:CIMDetails>
									<xsl:for-each select="ns0:CIMMarkingFlag">
										<casdo:CIMMarkingCode>
											<xsl:value-of select="string(.)"/>
										</casdo:CIMMarkingCode>
									</xsl:for-each>
									<xsl:for-each select="ns0:CIMQuantity">
										<casdo:CIMQuantity>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:CIMQuantity>
									</xsl:for-each>
									<xsl:for-each select="ns0:CIMList">
										<cacdo:CIMListDetails>
											<xsl:for-each select="ns0:CIMID">
												<casdo:VisualIdentifierCIMId>
													<xsl:value-of select="string(.)"/>
												</casdo:VisualIdentifierCIMId>
											</xsl:for-each>
										</cacdo:CIMListDetails>
									</xsl:for-each>
									<xsl:for-each select="ns0:CIMRange">
										<cacdo:CIMRangeDetails>
											<casdo:FirstVisualIdentifierCIMId>
												<xsl:value-of select="string(ns0:FirstCIMID)"/>
											</casdo:FirstVisualIdentifierCIMId>
											<casdo:LastVisualIdentifierCIMId>
												<xsl:value-of select="string(ns0:LastCIMID)"/>
											</casdo:LastVisualIdentifierCIMId>
										</cacdo:CIMRangeDetails>
									</xsl:for-each>
								</cacdo:CIMDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:DTIdentificationMeansDetails">
								<cacdo:DTIdentificationMeansDetails>
									<casdo:CIMQuantity>
										<xsl:value-of select="string(number(string(ns0:CIMQuantity)))"/>
									</casdo:CIMQuantity>
									<xsl:for-each select="ns0:IdentificationMeansDetails">
										<cacdo:IdentificationMeansDetails>
											<xsl:for-each select="ns0:AggregationKindCode">
												<casdo:AggregationKindCode>
													<xsl:value-of select="string(.)"/>
												</casdo:AggregationKindCode>
											</xsl:for-each>
											<xsl:for-each select="ns0:IdentificationMeansListDetails">
												<cacdo:IdentificationMeansListDetails>
													<xsl:for-each select="ns0:IdentificationMeansItemDetails">
														<cacdo:IdentificationMeansItemDetails>
															<xsl:for-each select="ns0:IdentificationMeansKindCode">
																<casdo:IdentificationMeansKindCode>
																	<xsl:value-of select="string(.)"/>
																</casdo:IdentificationMeansKindCode>
															</xsl:for-each>
															<xsl:for-each select="ns0:IdentificationMeansDataUnitDetails">
																<cacdo:IdentificationMeansDataUnitDetails>
																	<xsl:for-each select="ns0:AIId">
																		<casdo:AIId>
																			<xsl:value-of select="string(.)"/>
																		</casdo:AIId>
																	</xsl:for-each>
																	<casdo:IdentifacationMeansUnitCharacterValueId>
																		<xsl:value-of select="string(ns0:IdentifacationMeansUnitCharacterValueId)"/>
																	</casdo:IdentifacationMeansUnitCharacterValueId>
																</cacdo:IdentificationMeansDataUnitDetails>
															</xsl:for-each>
														</cacdo:IdentificationMeansItemDetails>
													</xsl:for-each>
												</cacdo:IdentificationMeansListDetails>
											</xsl:for-each>
											<xsl:for-each select="ns0:IdentificationMeansRangeDetails">
												<xsl:variable name="var2_LastIdentificationMeansItemDet" select="ns0:LastIdentificationMeansItemDetails"/>
												<xsl:variable name="var3_FirstIdentificationMeansItemDe" select="ns0:FirstIdentificationMeansItemDetails"/>
												<cacdo:IdentificationMeansRangeDetails>
													<cacdo:FirstIdentificationMeansItemDetails>
														<xsl:for-each select="$var3_FirstIdentificationMeansItemDe/ns0:IdentificationMeansKindCode">
															<casdo:IdentificationMeansKindCode>
																<xsl:value-of select="string(.)"/>
															</casdo:IdentificationMeansKindCode>
														</xsl:for-each>
														<xsl:for-each select="$var3_FirstIdentificationMeansItemDe/ns0:IdentificationMeansDataUnitDetails">
															<cacdo:IdentificationMeansDataUnitDetails>
																<xsl:for-each select="ns0:AIId">
																	<casdo:AIId>
																		<xsl:value-of select="string(.)"/>
																	</casdo:AIId>
																</xsl:for-each>
																<casdo:IdentifacationMeansUnitCharacterValueId>
																	<xsl:value-of select="string(ns0:IdentifacationMeansUnitCharacterValueId)"/>
																</casdo:IdentifacationMeansUnitCharacterValueId>
															</cacdo:IdentificationMeansDataUnitDetails>
														</xsl:for-each>
													</cacdo:FirstIdentificationMeansItemDetails>
													<cacdo:LastIdentificationMeansItemDetails>
														<xsl:for-each select="$var2_LastIdentificationMeansItemDet/ns0:IdentificationMeansKindCode">
															<casdo:IdentificationMeansKindCode>
																<xsl:value-of select="string(.)"/>
															</casdo:IdentificationMeansKindCode>
														</xsl:for-each>
														<xsl:for-each select="$var2_LastIdentificationMeansItemDet/ns0:IdentificationMeansDataUnitDetails">
															<cacdo:IdentificationMeansDataUnitDetails>
																<xsl:for-each select="ns0:AIId">
																	<casdo:AIId>
																		<xsl:value-of select="string(.)"/>
																	</casdo:AIId>
																</xsl:for-each>
																<casdo:IdentifacationMeansUnitCharacterValueId>
																	<xsl:value-of select="string(ns0:IdentifacationMeansUnitCharacterValueId)"/>
																</casdo:IdentifacationMeansUnitCharacterValueId>
															</cacdo:IdentificationMeansDataUnitDetails>
														</xsl:for-each>
													</cacdo:LastIdentificationMeansItemDetails>
												</cacdo:IdentificationMeansRangeDetails>
											</xsl:for-each>
											<xsl:for-each select="ns0:IdentifacationMeansCustomsId">
												<casdo:IdentifacationMeansCustomsId>
													<xsl:value-of select="string(.)"/>
												</casdo:IdentifacationMeansCustomsId>
											</xsl:for-each>
										</cacdo:IdentificationMeansDetails>
									</xsl:for-each>
								</cacdo:DTIdentificationMeansDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:GoodsTraceabilityMeasureDetails">
								<xsl:variable name="var420_1_MeasureUnitQualifierCode" select="ns0:MeasureUnitQualifierCode"/>
								<cacdo:GoodsTraceabilityMeasureDetails>
									<casdo:GoodsMeasure>
										<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var420_1_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var420_1_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'166'"/></xsl:otherwise></xsl:choose></xsl:attribute>
										<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
										<xsl:value-of select="string(number(string(ns0:GoodsQuantity)))"/>
									</casdo:GoodsMeasure>
									<xsl:for-each select="ns0:MeasureUnitQualifierName">
										<casdo:MeasureUnitAbbreviationCode>
											<xsl:value-of select="string(.)"/>
										</casdo:MeasureUnitAbbreviationCode>
									</xsl:for-each>
								</cacdo:GoodsTraceabilityMeasureDetails>
							</xsl:for-each>
							<xsl:if test="string(((string($var447_resultof_exists) != 'false') or (string($var443_resultof_exists) != 'false'))) != 'false'">
								<cacdo:PeriodDateDetails>
									<csdo:StartDate>
										<xsl:choose>
											<xsl:when test="string((string($var447_resultof_exists) != 'false')) != 'false'">
												<xsl:for-each select="$var432_DeliveryTime">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="'1900-01-01'"/>
											</xsl:otherwise>
										</xsl:choose>
									</csdo:StartDate>
									<csdo:EndDate>
										<xsl:choose>
											<xsl:when test="string((string($var443_resultof_exists) != 'false')) != 'false'">
												<xsl:for-each select="$var440_DeliveryTimeEND">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="'1900-01-01'"/>
											</xsl:otherwise>
										</xsl:choose>
									</csdo:EndDate>
								</cacdo:PeriodDateDetails>
							</xsl:if>
							<xsl:if test="string(((boolean($var439_QuantityFact) or boolean($var438_OilField)) or boolean($var442_TNVEDContract))) != 'false'">
								<cacdo:PipelineGoodsDetails>
									<xsl:for-each select="$var439_QuantityFact">
										<xsl:variable name="var470_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
										<casdo:OilTransferMeasure>
											<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var470_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var470_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'166'"/></xsl:otherwise></xsl:choose></xsl:attribute>
											<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
											<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
										</casdo:OilTransferMeasure>
									</xsl:for-each>
									<xsl:for-each select="$var438_OilField">
										<xsl:call-template name="splitBy">
											<xsl:with-param name="nodeName" select="'PlaceName'"/>
											<xsl:with-param name="nodeNS" select="'urn:EEC:M:CA:SimpleDataObjects:v1.5.2'"/>
											<xsl:with-param name="nodePrefix" select="'casdo'"/>
											<xsl:with-param name="text" select="."/>
											<xsl:with-param name="chunkSize" select="'120'"/>
										</xsl:call-template>
									</xsl:for-each>
									<xsl:for-each select="$var442_TNVEDContract">
										<csdo:CommodityCode>
											<xsl:value-of select="string(.)"/>
										</csdo:CommodityCode>
									</xsl:for-each>
								</cacdo:PipelineGoodsDetails>
							</xsl:if>
							<xsl:if test="string((boolean($var441_ElectricalEnergReceived) or boolean($var437_ElectricalEnergGiven))) != 'false'">
								<cacdo:ElectricPowerTransferDetails>
									<xsl:for-each select="$var437_ElectricalEnergGiven[(string(position()) = '1')]">
										<xsl:variable name="var471_QualifierCode" select="ns0:QualifierCode"/>
										<casdo:ExportElectricPowerMeasure>
											<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var471_QualifierCode)) != 'false'"><xsl:for-each select="$var471_QualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'246'"/></xsl:otherwise></xsl:choose></xsl:attribute>
											<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
											<xsl:value-of select="string(number(string(ns0:ElectricalEnergyQuantity)))"/>
										</casdo:ExportElectricPowerMeasure>
									</xsl:for-each>
									<xsl:for-each select="$var441_ElectricalEnergReceived[(string(position()) = '1')]">
										<xsl:variable name="var472_QualifierCode" select="ns0:QualifierCode"/>
										<casdo:ImportElectricPowerMeasure>
											<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var472_QualifierCode)) != 'false'"><xsl:for-each select="$var472_QualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'246'"/></xsl:otherwise></xsl:choose></xsl:attribute>
											<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
											<xsl:value-of select="string(number(string(ns0:ElectricalEnergyQuantity)))"/>
										</casdo:ImportElectricPowerMeasure>
									</xsl:for-each>
								</cacdo:ElectricPowerTransferDetails>
							</xsl:if>
							<xsl:for-each select="ns2:InvestmentGoodsIdDetails">
								<cacdo:InvestmentGoodsIdDetails>
									<csdo:UnifiedCountryCode>
										<xsl:attribute name="codeListId" namespace="">2021</xsl:attribute>
										<xsl:value-of select="string(ns0:CountryCode)"/>
									</csdo:UnifiedCountryCode>
									<casdo:InvestmentProjectSeqId>
										<xsl:value-of select="string(ns0:InvestmentProjectSeqId)"/>
									</casdo:InvestmentProjectSeqId>
									<casdo:InvestmentProjectYear>
										<xsl:value-of select="string(ns0:InvestmentProjectYear)"/>
									</casdo:InvestmentProjectYear>
									<casdo:InvestmentGoodsListKindCode>
										<xsl:value-of select="string(ns0:InvestmentGoodsListKindCode)"/>
									</casdo:InvestmentGoodsListKindCode>
									<casdo:InvestmentProjectGoodsSeqId>
										<xsl:value-of select="string(ns0:InvestmentProjectGoodsSeqId)"/>
									</casdo:InvestmentProjectGoodsSeqId>
								</cacdo:InvestmentGoodsIdDetails>
							</xsl:for-each>
							<xsl:for-each select="ns2:DestinationCountryDetails">
								<cacdo:DestinationCountryDetails>
									<casdo:CACountryCode>
										<xsl:attribute name="codeListId" namespace="">2021</xsl:attribute>
										<xsl:value-of select="string(ns0:CountryCode)"/>
									</casdo:CACountryCode>
									<casdo:ShortCountryName>
										<xsl:value-of select="string(ns0:CountryName)"/>
									</casdo:ShortCountryName>
									<csdo:TerritoryCode>
										<xsl:value-of select="string(ns0:RBCountryCode)"/>
									</csdo:TerritoryCode>
								</cacdo:DestinationCountryDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:GoodsSTZ">
								<cacdo:WarehousingGoodsItemDetails>
									<casdo:ReferenceLineId>
										<xsl:value-of select="string(number(string(ns0:LineNumber)))"/>
									</casdo:ReferenceLineId>
									<xsl:for-each select="ns0:GoodsDescription">
										<casdo:GoodsDescriptionText>
											<xsl:value-of select="string(.)"/>
										</casdo:GoodsDescriptionText>
									</xsl:for-each>
									<xsl:for-each select="ns0:SupplementaryQuantity">
										<xsl:variable name="var473_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
										<cacdo:GoodsMeasureDetails>
											<casdo:GoodsMeasure>
												<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var473_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var473_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'000'"/></xsl:otherwise></xsl:choose></xsl:attribute>
												<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
												<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
											</casdo:GoodsMeasure>
											<xsl:for-each select="ns1:MeasureUnitQualifierName">
												<casdo:MeasureUnitAbbreviationCode>
													<xsl:value-of select="string(.)"/>
												</casdo:MeasureUnitAbbreviationCode>
											</xsl:for-each>
										</cacdo:GoodsMeasureDetails>
									</xsl:for-each>
									<xsl:for-each select="ns0:GoodsGroupDescription">
										<cacdo:GoodsItemGroupDetails>
											<xsl:for-each select="ns0:GoodsDescription">
												<casdo:GoodsDescriptionText>
													<xsl:value-of select="string(.)"/>
												</casdo:GoodsDescriptionText>
											</xsl:for-each>
											<xsl:for-each select="ns0:ObjectOrdinal">
												<csdo:ObjectOrdinal>
													<xsl:value-of select="string(.)"/>
												</csdo:ObjectOrdinal>
											</xsl:for-each>
											<xsl:for-each select="ns0:GoodsGroupInformation">
												<xsl:variable name="var452_DateIssue" select="ns0:DateIssue"/>
												<xsl:variable name="var453_GoodsModel" select="ns0:GoodsModel"/>
												<xsl:variable name="var455_ProductionPlaceName" select="ns0:ProductionPlaceName"/>
												<xsl:variable name="var456_GoodsMarking" select="ns0:GoodsMarking"/>
												<xsl:variable name="var457_GoodsStandard" select="ns0:GoodsStandard"/>
												<xsl:variable name="var458_WoodDescriptionDetails" select="ns0:WoodDescriptionDetails"/>
												<xsl:variable name="var459_SerialNumber" select="ns0:SerialNumber"/>
												<xsl:variable name="var460_GoodsMark" select="ns0:GoodsMark"/>
												<xsl:variable name="var461_TradeMark" select="ns0:TradeMark"/>
												<xsl:variable name="var462_GoodsSort" select="ns0:GoodsSort"/>
												<xsl:variable name="var463_Dimensions" select="ns0:Dimensions"/>
												<cacdo:CommodityGroupItemDetails>
													<xsl:if test="string(((((((((boolean($var452_DateIssue) or boolean($var453_GoodsModel)) or boolean($var455_ProductionPlaceName)) or boolean($var456_GoodsMarking)) or boolean($var457_GoodsStandard)) or boolean($var458_WoodDescriptionDetails)) or boolean($var459_SerialNumber)) or boolean($var460_GoodsMark)) or boolean($var461_TradeMark))) != 'false'">
														<xsl:for-each select="ns0:RecordId">
															<casdo:LineId>
																<xsl:value-of select="string(.)"/>
															</casdo:LineId>
														</xsl:for-each>
														<cacdo:CommodityDescriptionDetails>
															<xsl:for-each select="$var461_TradeMark">
																<casdo:TradeMarkName>
																	<xsl:value-of select="string(.)"/>
																</casdo:TradeMarkName>
															</xsl:for-each>
															<xsl:for-each select="$var455_ProductionPlaceName">
																<casdo:ProductionPlaceName>
																	<xsl:value-of select="string(.)"/>
																</casdo:ProductionPlaceName>
															</xsl:for-each>
															<xsl:for-each select="$var460_GoodsMark">
																<csdo:ProductMarkName>
																	<xsl:value-of select="string(.)"/>
																</csdo:ProductMarkName>
															</xsl:for-each>
															<xsl:for-each select="$var453_GoodsModel">
																<csdo:ProductModelName>
																	<xsl:value-of select="string(.)"/>
																</csdo:ProductModelName>
															</xsl:for-each>
															<xsl:for-each select="$var456_GoodsMarking">
																<csdo:ProductId>
																	<xsl:value-of select="string(.)"/>
																</csdo:ProductId>
															</xsl:for-each>
															<xsl:for-each select="$var462_GoodsSort">
																<csdo:ProductSortName>
																	<xsl:value-of select="string(.)"/>
																</csdo:ProductSortName>
															</xsl:for-each>
															<xsl:for-each select="$var457_GoodsStandard">
																<casdo:StandardName>
																	<xsl:value-of select="substring(string(.), '1', '40')"/>
																</casdo:StandardName>
															</xsl:for-each>
															<xsl:for-each select="$var459_SerialNumber">
																<csdo:ProductInstanceId>
																	<xsl:value-of select="string(.)"/>
																</csdo:ProductInstanceId>
															</xsl:for-each>
															<xsl:for-each select="$var452_DateIssue">
																<csdo:ManufactureDate>
																	<xsl:value-of select="string(.)"/>
																</csdo:ManufactureDate>
															</xsl:for-each>
														</cacdo:CommodityDescriptionDetails>
													</xsl:if>
													<xsl:if test="ns0:Manufacturer|ns0:ManufacturerINN|ns0:ManufacturerOKATO|ns0:ManufacturerKPP">
														<cacdo:ManufacturerDetails>
															<xsl:for-each select="ns0:Manufacturer">
																<csdo:SubjectName>
																	<xsl:value-of select="string(.)"/>
																</csdo:SubjectName>
															</xsl:for-each>
															<xsl:for-each select="ns0:ManufacturerINN">
																<csdo:TaxpayerId>
																	<xsl:value-of select="string(.)"/>
																</csdo:TaxpayerId>
															</xsl:for-each>
															<xsl:for-each select="ns0:ManufacturerKPP">
																<csdo:TaxRegistrationReasonCode>
																	<xsl:value-of select="string(.)"/>
																</csdo:TaxRegistrationReasonCode>
															</xsl:for-each>
															<xsl:if test="ns0:ManufacturerOKATO">
																<ccdo:SubjectAddressDetails>
																	<xsl:for-each select="ns0:ManufacturerOKATO">
																		<csdo:TerritoryCode>
																			<xsl:value-of select="string(.)"/>
																		</csdo:TerritoryCode>
																	</xsl:for-each>
																</ccdo:SubjectAddressDetails>
															</xsl:if>
														</cacdo:ManufacturerDetails>
													</xsl:if>
													<xsl:for-each select="ns0:Dimensions">
														<ccdo:UnifiedOverallDimensionDetails>
															<xsl:for-each select="ns0:LengthMeasure">
																<csdo:UnifiedLengthMeasure>
																	<xsl:attribute name="measurementUnitCode"><xsl:value-of select="string(ns0:MeasureUnitQualifierCode)"/></xsl:attribute>
																	<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
																	<xsl:value-of select="string(number(string(ns0:MeasuredAmount)))"/>
																</csdo:UnifiedLengthMeasure>
															</xsl:for-each>
															<xsl:for-each select="ns0:WidthMeasure">
																<csdo:UnifiedWidthMeasure>
																	<xsl:attribute name="measurementUnitCode"><xsl:value-of select="string(ns0:MeasureUnitQualifierCode)"/></xsl:attribute>
																	<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
																	<xsl:value-of select="string(number(string(ns0:MeasuredAmount)))"/>
																</csdo:UnifiedWidthMeasure>
															</xsl:for-each>
															<xsl:for-each select="ns0:HeightMeasure">
																<csdo:UnifiedHeightMeasure>
																	<xsl:attribute name="measurementUnitCode"><xsl:value-of select="string(ns0:MeasureUnitQualifierCode)"/></xsl:attribute>
																	<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
																	<xsl:value-of select="string(number(string(ns0:MeasuredAmount)))"/>
																</csdo:UnifiedHeightMeasure>
															</xsl:for-each>
														</ccdo:UnifiedOverallDimensionDetails>
													</xsl:for-each>
													<xsl:for-each select="ns0:WoodDescriptionDetails">
														<cacdo:WoodDescriptionDetails>
															<xsl:for-each select="ns0:WoodSortiment">
																<casdo:WoodSortimentName>
																	<xsl:value-of select="string(.)"/>
																</casdo:WoodSortimentName>
															</xsl:for-each>
															<xsl:for-each select="ns0:WoodKind">
																<casdo:WoodKindName>
																	<xsl:value-of select="string(.)"/>
																</casdo:WoodKindName>
															</xsl:for-each>
															<xsl:for-each select="ns0:ProductSortName">
																<csdo:ProductSortName>
																	<xsl:value-of select="string(.)"/>
																</csdo:ProductSortName>
															</xsl:for-each>
															<xsl:for-each select="ns0:AllowanceDetails">
																<cacdo:AllowanceDetails>
																	<xsl:for-each select="ns0:LengthMeasure">
																		<csdo:UnifiedLengthMeasure>
																			<xsl:attribute name="measurementUnitCode"><xsl:value-of select="string(ns0:MeasureUnitQualifierCode)"/></xsl:attribute>
																			<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
																			<xsl:value-of select="string(number(string(ns0:MeasuredAmount)))"/>
																		</csdo:UnifiedLengthMeasure>
																	</xsl:for-each>
																	<xsl:for-each select="ns0:WidthMeasure">
																		<csdo:UnifiedWidthMeasure>
																			<xsl:attribute name="measurementUnitCode"><xsl:value-of select="string(ns0:MeasureUnitQualifierCode)"/></xsl:attribute>
																			<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
																			<xsl:value-of select="string(number(string(ns0:MeasuredAmount)))"/>
																		</csdo:UnifiedWidthMeasure>
																	</xsl:for-each>
																	<xsl:for-each select="ns0:HeightMeasure">
																		<csdo:UnifiedHeightMeasure>
																			<xsl:attribute name="measurementUnitCode"><xsl:value-of select="string(ns0:MeasureUnitQualifierCode)"/></xsl:attribute>
																			<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
																			<xsl:value-of select="string(number(string(ns0:MeasuredAmount)))"/>
																		</csdo:UnifiedHeightMeasure>
																	</xsl:for-each>
																</cacdo:AllowanceDetails>
															</xsl:for-each>
															<xsl:for-each select="ns0:DeviationDetails">
																<cacdo:DeviationDetails>
																	<xsl:for-each select="ns0:LengthMeasure">
																		<csdo:UnifiedLengthMeasure>
																			<xsl:attribute name="measurementUnitCode"><xsl:value-of select="string(ns0:MeasureUnitQualifierCode)"/></xsl:attribute>
																			<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
																			<xsl:value-of select="string(number(string(ns0:MeasuredAmount)))"/>
																		</csdo:UnifiedLengthMeasure>
																	</xsl:for-each>
																	<xsl:for-each select="ns0:WidthMeasure">
																		<csdo:UnifiedWidthMeasure>
																			<xsl:attribute name="measurementUnitCode"><xsl:value-of select="string(ns0:MeasureUnitQualifierCode)"/></xsl:attribute>
																			<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
																			<xsl:value-of select="string(number(string(ns0:MeasuredAmount)))"/>
																		</csdo:UnifiedWidthMeasure>
																	</xsl:for-each>
																	<xsl:for-each select="ns0:HeightMeasure">
																		<csdo:UnifiedHeightMeasure>
																			<xsl:attribute name="measurementUnitCode"><xsl:value-of select="string(ns0:MeasureUnitQualifierCode)"/></xsl:attribute>
																			<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
																			<xsl:value-of select="string(number(string(ns0:MeasuredAmount)))"/>
																		</csdo:UnifiedHeightMeasure>
																	</xsl:for-each>
																</cacdo:DeviationDetails>
															</xsl:for-each>
															<xsl:for-each select="ns0:DiameterRangeDetails">
																<cacdo:DiameterRangeDetails>
																	<xsl:for-each select="ns0:MinRangeMeasure">
																		<xsl:variable name="var11_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
																		<casdo:MinRangeMeasure>
																			<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var11_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var11_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'006'"/></xsl:otherwise></xsl:choose></xsl:attribute>
																			<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
																			<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
																		</casdo:MinRangeMeasure>
																	</xsl:for-each>
																	<xsl:for-each select="ns0:MaxRangeMeasure">
																		<xsl:variable name="var12_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
																		<casdo:MaxRangeMeasure>
																			<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var12_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var12_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'006'"/></xsl:otherwise></xsl:choose></xsl:attribute>
																			<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
																			<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
																		</casdo:MaxRangeMeasure>
																	</xsl:for-each>
																</cacdo:DiameterRangeDetails>
															</xsl:for-each>
															<xsl:for-each select="ns0:ContractVolumeMeasure">
																<xsl:variable name="var13_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
																<casdo:ContractVolumeMeasure>
																	<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var13_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var13_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'113'"/></xsl:otherwise></xsl:choose></xsl:attribute>
																	<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
																	<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
																</casdo:ContractVolumeMeasure>
															</xsl:for-each>
															<xsl:for-each select="ns0:FactVolumeMeasure">
																<xsl:variable name="var14_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
																<casdo:FactVolumeMeasure>
																	<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var14_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var14_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'113'"/></xsl:otherwise></xsl:choose></xsl:attribute>
																	<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
																	<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
																</casdo:FactVolumeMeasure>
															</xsl:for-each>
														</cacdo:WoodDescriptionDetails>
													</xsl:for-each>
													<xsl:for-each select="ns0:GoodsGroupQuantity">
														<xsl:variable name="var464_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
														<cacdo:GoodsMeasureDetails>
															<casdo:GoodsMeasure>
																<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var464_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var464_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'166'"/></xsl:otherwise></xsl:choose></xsl:attribute>
																<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
																<xsl:value-of select="string(number(string(ns0:GoodsQuantity)))"/>
															</casdo:GoodsMeasure>
															<xsl:for-each select="ns0:MeasureUnitQualifierName">
																<casdo:MeasureUnitAbbreviationCode>
																	<xsl:value-of select="string(.)"/>
																</casdo:MeasureUnitAbbreviationCode>
															</xsl:for-each>
														</cacdo:GoodsMeasureDetails>
													</xsl:for-each>
												</cacdo:CommodityGroupItemDetails>
											</xsl:for-each>
										</cacdo:GoodsItemGroupDetails>
									</xsl:for-each>
								</cacdo:WarehousingGoodsItemDetails>
							</xsl:for-each>
							<xsl:for-each select="ns2:ESADout_CUCustomsConditions">
								<xsl:variable name="var487_ProcessingProduct" select="ns3:ProcessingProduct"/>
								<cacdo:GoodsItemProcessingDetails>
									<xsl:if test="string(boolean(ns3:RateOutputGoods)) != 'false'">
										<casdo:RateOfYieldText>
											<xsl:call-template name="ConcatBy">
												<xsl:with-param name="nodeParent" select="."/>
												<xsl:with-param name="nodeName" select="'RateOutputGoods'"/>
												<xsl:with-param name="chunkSize" select="'4000'"/>
											</xsl:call-template>
										</casdo:RateOfYieldText>
									</xsl:if>
									<xsl:if test="string(boolean(ns3:GoodsIdentificationMethod)) != 'false'">
										<casdo:GoodsIdentificationMethodText>
											<xsl:call-template name="ConcatBy">
												<xsl:with-param name="nodeParent" select="."/>
												<xsl:with-param name="nodeName" select="'GoodsIdentificationMethod'"/>
												<xsl:with-param name="chunkSize" select="'4000'"/>
											</xsl:call-template>
										</casdo:GoodsIdentificationMethodText>
									</xsl:if>
									<xsl:if test="string(boolean(ns3:Substitute)) != 'false'">
										<casdo:GoodsSubstituteText>
											<xsl:call-template name="ConcatBy">
												<xsl:with-param name="nodeParent" select="."/>
												<xsl:with-param name="nodeName" select="'Substitute'"/>
												<xsl:with-param name="chunkSize" select="'4000'"/>
											</xsl:call-template>
										</casdo:GoodsSubstituteText>
									</xsl:if>
									<xsl:for-each select="ns3:ProcessingDoc">
										<cacdo:ProcessingDocumentDetails>
											<xsl:for-each select="ns0:DocKindCode">
												<csdo:DocKindCode>
													<xsl:attribute name="codeListId">2009</xsl:attribute>
													<xsl:value-of select="string(.)"/>
												</csdo:DocKindCode>
											</xsl:for-each>
											<xsl:for-each select="ns1:PrDocumentName">
												<csdo:DocName>
													<xsl:value-of select="string(.)"/>
												</csdo:DocName>
											</xsl:for-each>
											<xsl:for-each select="ns1:PrDocumentNumber">
												<csdo:DocId>
													<xsl:value-of select="string(.)"/>
												</csdo:DocId>
											</xsl:for-each>
											<xsl:for-each select="ns1:PrDocumentDate">
												<csdo:DocCreationDate>
													<xsl:value-of select="string(.)"/>
												</csdo:DocCreationDate>
											</xsl:for-each>
											<xsl:for-each select="ns0:DocStartDate">
												<csdo:DocStartDate>
													<xsl:value-of select="string(.)"/>
												</csdo:DocStartDate>
											</xsl:for-each>
											<xsl:for-each select="ns0:DocValidityDate">
												<csdo:DocValidityDate>
													<xsl:value-of select="string(.)"/>
												</csdo:DocValidityDate>
											</xsl:for-each>
										</cacdo:ProcessingDocumentDetails>
									</xsl:for-each>
									<xsl:for-each select="ns3:Organization">
										<xsl:variable name="var488_RFOrganizationFeatures" select="ns1:RFOrganizationFeatures"/>
										<xsl:variable name="var489_CommunicationDetails" select="ns4:CommunicationDetails"/>
										<xsl:variable name="var490_result">
											<xsl:for-each select="$var488_RFOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:INN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:variable name="var491_resultof_any" select="boolean(string($var490_result))"/>
										<xsl:variable name="var492_result">
											<xsl:for-each select="$var488_RFOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:KPP)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:variable name="var493_resultof_any" select="boolean(string($var492_result))"/>
										<xsl:variable name="var494_result">
											<xsl:for-each select="$var488_RFOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:OGRN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:variable name="var495_resultof_any" select="boolean(string($var494_result))"/>
										<cacdo:ProcessingSubjectDetails>
											<xsl:for-each select="ns4:CountryA2Code">
												<csdo:UnifiedCountryCode>
													<xsl:attribute name="codeListId">2021</xsl:attribute>
													<xsl:value-of select="string(.)"/>
												</csdo:UnifiedCountryCode>
											</xsl:for-each>
											<xsl:for-each select="ns1:OrganizationName">
												<csdo:SubjectName>
													<xsl:value-of select="string(.)"/>
												</csdo:SubjectName>
											</xsl:for-each>
											<xsl:for-each select="ns1:ShortName">
												<csdo:SubjectBriefName>
													<xsl:value-of select="string(.)"/>
												</csdo:SubjectBriefName>
											</xsl:for-each>
											<xsl:for-each select="ns4:BusinessEntityTypeCode">
												<xsl:variable name="var496_CodeListId" select="ns4:CodeListId"/>
												<csdo:BusinessEntityTypeCode>
													<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var496_CodeListId)) != 'false'"><xsl:for-each select="$var496_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
													<xsl:value-of select="string(ns4:UnifiedCode)"/>
												</csdo:BusinessEntityTypeCode>
											</xsl:for-each>
											<xsl:for-each select="ns4:BusinessEntityTypeName">
												<csdo:BusinessEntityTypeName>
													<xsl:value-of select="string(.)"/>
												</csdo:BusinessEntityTypeName>
											</xsl:for-each>
											<xsl:variable name="var506_result">
												<xsl:choose>
													<xsl:when test="string((string((string($var495_resultof_any) != 'false')) != 'false')) != 'false'">
														<xsl:variable name="var497_result">
															<xsl:for-each select="$var488_RFOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:OGRN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:value-of select="boolean(string($var497_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var498_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
														<xsl:variable name="var499_result">
															<xsl:for-each select="$var498_KGOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:choose>
															<xsl:when test="string(boolean(string($var499_result))) != 'false'">
																<xsl:variable name="var500_result">
																	<xsl:for-each select="$var498_KGOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:value-of select="boolean(string($var500_result))"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="false()"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:variable>
											<xsl:if test="string((string($var506_result) != 'false')) != 'false'">
												<xsl:variable name="var503_val">
													<xsl:choose>
														<xsl:when test="string((string((string($var495_resultof_any) != 'false')) != 'false')) != 'false'">
															<xsl:for-each select="$var488_RFOrganizationFeatures/ns1:OGRN">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var501_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
															<xsl:variable name="var502_result">
																<xsl:for-each select="$var501_KGOrganizationFeatures">
																	<xsl:choose>
																		<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
																			<xsl:value-of select="'1'"/>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:value-of select="''"/>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:for-each>
															</xsl:variable>
															<xsl:if test="string(boolean(string($var502_result))) != 'false'">
																<xsl:for-each select="$var501_KGOrganizationFeatures/ns1:KGOKPO">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:if>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:variable>
												<xsl:variable name="var504_" select="string(string-length(string($var503_val)))"/>
												<xsl:variable name="var505_resultof_equal" select="($var504_ = '13')"/>
												<csdo:BusinessEntityId>
													<xsl:if test="string(((string($var505_resultof_equal) != 'false') or (($var504_ = '15') or ($var504_ = '8')))) != 'false'">
														<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var505_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var504_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var504_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
													</xsl:if>
													<xsl:value-of select="string($var503_val)"/>
												</csdo:BusinessEntityId>
											</xsl:if>
											<xsl:for-each select="ns4:UITN">
												<xsl:variable name="UITN_Country_CountryCode" select="ns4:CountryCode"/>
												<casdo:CAUniqueCustomsNumberId>
													<xsl:for-each select="$UITN_Country_CountryCode">
														<xsl:attribute name="countryCode"><xsl:value-of select="string(.)"/></xsl:attribute>
													</xsl:for-each>
													<xsl:if test="string(boolean($UITN_Country_CountryCode)) != 'false'">
														<xsl:attribute name="countryCodeListId">2021</xsl:attribute>
													</xsl:if>
													<xsl:value-of select="string(ns4:UITNCode)"/>
												</casdo:CAUniqueCustomsNumberId>
											</xsl:for-each>
											<xsl:variable name="var528_result">
												<xsl:choose>
													<xsl:when test="string((string((string($var491_resultof_any) != 'false')) != 'false')) != 'false'">
														<xsl:variable name="var507_result">
															<xsl:for-each select="$var488_RFOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:INN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:value-of select="boolean(string($var507_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var508_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
														<xsl:variable name="var509_result">
															<xsl:for-each select="$var508_RKOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:choose>
															<xsl:when test="string(boolean(string($var509_result))) != 'false'">
																<xsl:variable name="var510_result">
																	<xsl:for-each select="$var508_RKOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns1:BIN)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:value-of select="boolean(string($var510_result))"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:variable name="var511_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
																<xsl:variable name="var512_result">
																	<xsl:for-each select="$var511_RBOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:choose>
																	<xsl:when test="string(boolean(string($var512_result))) != 'false'">
																		<xsl:variable name="var513_result">
																			<xsl:for-each select="$var511_RBOrganizationFeatures">
																				<xsl:choose>
																					<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																						<xsl:value-of select="'1'"/>
																					</xsl:when>
																					<xsl:otherwise>
																						<xsl:value-of select="''"/>
																					</xsl:otherwise>
																				</xsl:choose>
																			</xsl:for-each>
																		</xsl:variable>
																		<xsl:value-of select="boolean(string($var513_result))"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:variable name="var514_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
																		<xsl:variable name="var515_result">
																			<xsl:for-each select="$var514_RAOrganizationFeatures">
																				<xsl:choose>
																					<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																						<xsl:value-of select="'1'"/>
																					</xsl:when>
																					<xsl:otherwise>
																						<xsl:value-of select="''"/>
																					</xsl:otherwise>
																				</xsl:choose>
																			</xsl:for-each>
																		</xsl:variable>
																		<xsl:choose>
																			<xsl:when test="string(boolean(string($var515_result))) != 'false'">
																				<xsl:variable name="var516_result">
																					<xsl:for-each select="$var514_RAOrganizationFeatures">
																						<xsl:choose>
																							<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																								<xsl:value-of select="'1'"/>
																							</xsl:when>
																							<xsl:otherwise>
																								<xsl:value-of select="''"/>
																							</xsl:otherwise>
																						</xsl:choose>
																					</xsl:for-each>
																				</xsl:variable>
																				<xsl:value-of select="boolean(string($var516_result))"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:variable name="var517_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																				<xsl:variable name="var518_result">
																					<xsl:for-each select="$var517_KGOrganizationFeatures">
																						<xsl:choose>
																							<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																								<xsl:value-of select="'1'"/>
																							</xsl:when>
																							<xsl:otherwise>
																								<xsl:value-of select="''"/>
																							</xsl:otherwise>
																						</xsl:choose>
																					</xsl:for-each>
																				</xsl:variable>
																				<xsl:choose>
																					<xsl:when test="string(boolean(string($var518_result))) != 'false'">
																						<xsl:variable name="var519_result">
																							<xsl:for-each select="$var517_KGOrganizationFeatures">
																								<xsl:choose>
																									<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																										<xsl:value-of select="'1'"/>
																									</xsl:when>
																									<xsl:otherwise>
																										<xsl:value-of select="''"/>
																									</xsl:otherwise>
																								</xsl:choose>
																							</xsl:for-each>
																						</xsl:variable>
																						<xsl:value-of select="boolean(string($var519_result))"/>
																					</xsl:when>
																					<xsl:otherwise>
																						<xsl:value-of select="false()"/>
																					</xsl:otherwise>
																				</xsl:choose>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:variable>
											<xsl:if test="string((string($var528_result) != 'false')) != 'false'">
												<csdo:TaxpayerId>
													<xsl:choose>
														<xsl:when test="string((string((string($var491_resultof_any) != 'false')) != 'false')) != 'false'">
															<xsl:for-each select="$var488_RFOrganizationFeatures/ns1:INN">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var520_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
															<xsl:variable name="var521_result">
																<xsl:for-each select="$var520_RKOrganizationFeatures">
																	<xsl:choose>
																		<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
																			<xsl:value-of select="'1'"/>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:value-of select="''"/>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:for-each>
															</xsl:variable>
															<xsl:choose>
																<xsl:when test="string(boolean(string($var521_result))) != 'false'">
																	<xsl:for-each select="$var520_RKOrganizationFeatures/ns1:BIN">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:variable name="var522_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
																	<xsl:variable name="var523_result">
																		<xsl:for-each select="$var522_RBOrganizationFeatures">
																			<xsl:choose>
																				<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																					<xsl:value-of select="'1'"/>
																				</xsl:when>
																				<xsl:otherwise>
																					<xsl:value-of select="''"/>
																				</xsl:otherwise>
																			</xsl:choose>
																		</xsl:for-each>
																	</xsl:variable>
																	<xsl:choose>
																		<xsl:when test="string(boolean(string($var523_result))) != 'false'">
																			<xsl:for-each select="$var522_RBOrganizationFeatures/ns1:UNP">
																				<xsl:value-of select="string(.)"/>
																			</xsl:for-each>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:variable name="var524_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
																			<xsl:variable name="var525_result">
																				<xsl:for-each select="$var524_RAOrganizationFeatures">
																					<xsl:choose>
																						<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																							<xsl:value-of select="'1'"/>
																						</xsl:when>
																						<xsl:otherwise>
																							<xsl:value-of select="''"/>
																						</xsl:otherwise>
																					</xsl:choose>
																				</xsl:for-each>
																			</xsl:variable>
																			<xsl:choose>
																				<xsl:when test="string(boolean(string($var525_result))) != 'false'">
																					<xsl:for-each select="$var524_RAOrganizationFeatures/ns1:UNN">
																						<xsl:value-of select="string(.)"/>
																					</xsl:for-each>
																				</xsl:when>
																				<xsl:otherwise>
																					<xsl:variable name="var526_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
																					<xsl:variable name="var527_result">
																						<xsl:for-each select="$var526_KGOrganizationFeatures">
																							<xsl:choose>
																								<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																									<xsl:value-of select="'1'"/>
																								</xsl:when>
																								<xsl:otherwise>
																									<xsl:value-of select="''"/>
																								</xsl:otherwise>
																							</xsl:choose>
																						</xsl:for-each>
																					</xsl:variable>
																					<xsl:if test="string(boolean(string($var527_result))) != 'false'">
																						<xsl:for-each select="$var526_KGOrganizationFeatures/ns1:KGINN">
																							<xsl:value-of select="string(.)"/>
																						</xsl:for-each>
																					</xsl:if>
																				</xsl:otherwise>
																			</xsl:choose>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:otherwise>
													</xsl:choose>
												</csdo:TaxpayerId>
											</xsl:if>
											<xsl:variable name="var530_result">
												<xsl:choose>
													<xsl:when test="string((string((string($var493_resultof_any) != 'false')) != 'false')) != 'false'">
														<xsl:variable name="var529_result">
															<xsl:for-each select="$var488_RFOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:KPP)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:value-of select="boolean(string($var529_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="false()"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:variable>
											<xsl:if test="string((string($var530_result) != 'false')) != 'false'">
												<csdo:TaxRegistrationReasonCode>
													<xsl:if test="string((string((string($var493_resultof_any) != 'false')) != 'false')) != 'false'">
														<xsl:for-each select="$var488_RFOrganizationFeatures/ns1:KPP">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:if>
												</csdo:TaxRegistrationReasonCode>
											</xsl:if>
											<xsl:for-each select="ns4:PersonId">
												<casdo:PersonId>
													<xsl:value-of select="string(.)"/>
												</casdo:PersonId>
											</xsl:for-each>
											<xsl:for-each select="ns4:IdentityCard">
												<xsl:variable name="var531_CountryCode" select="ns4:CountryCode"/>
												<xsl:variable name="var532_IdentityCardName" select="ns4:IdentityCardName"/>
												<xsl:variable name="var533_resultof_exists" select="boolean($var532_IdentityCardName)"/>
												<ccdo:IdentityDocV3Details>
													<csdo:UnifiedCountryCode>
														<xsl:attribute name="codeListId">2021</xsl:attribute>
														<xsl:choose>
															<xsl:when test="string(boolean($var531_CountryCode)) != 'false'">
																<xsl:for-each select="$var531_CountryCode">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="'AA'"/>
															</xsl:otherwise>
														</xsl:choose>
													</csdo:UnifiedCountryCode>
													<xsl:for-each select="ns4:IdentityCardCode">
														<xsl:variable name="var_lenght_code_identify" select="string(.)"/>
														<csdo:IdentityDocKindCode>
															<xsl:if test="string((string(string-length($var_lenght_code_identify)) = '7')) != 'false'"/>
															<xsl:value-of select="$var_lenght_code_identify"/>
														</csdo:IdentityDocKindCode>
													</xsl:for-each>
													<xsl:if test="string(((string($var533_resultof_exists) != 'false') or boolean(ns4:FullIdentityCardName))) != 'false'">
														<csdo:DocKindName>
															<xsl:choose>
																<xsl:when test="string((string($var533_resultof_exists) != 'false')) != 'false'">
																	<xsl:for-each select="$var532_IdentityCardName">
																		<xsl:value-of select="string(.)"/>
																	</xsl:for-each>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:variable name="var534_FullIdentityCardName" select="ns4:FullIdentityCardName"/>
																	<xsl:if test="string(boolean($var534_FullIdentityCardName)) != 'false'">
																		<xsl:for-each select="$var534_FullIdentityCardName">
																			<xsl:value-of select="string(.)"/>
																		</xsl:for-each>
																	</xsl:if>
																</xsl:otherwise>
															</xsl:choose>
														</csdo:DocKindName>
													</xsl:if>
													<xsl:for-each select="ns4:IdentityCardSeries">
														<csdo:DocSeriesId>
															<xsl:value-of select="string(.)"/>
														</csdo:DocSeriesId>
													</xsl:for-each>
													<xsl:for-each select="ns4:IdentityCardNumber">
														<csdo:DocId>
															<xsl:value-of select="string(.)"/>
														</csdo:DocId>
													</xsl:for-each>
													<xsl:for-each select="ns4:IdentityCardDate">
														<csdo:DocCreationDate>
															<xsl:value-of select="string(.)"/>
														</csdo:DocCreationDate>
													</xsl:for-each>
													<xsl:for-each select="ns4:DocValidityDate">
														<csdo:DocValidityDate>
															<xsl:value-of select="string(.)"/>
														</csdo:DocValidityDate>
													</xsl:for-each>
													<xsl:for-each select="ns4:AuthorityId">
														<csdo:AuthorityId>
															<xsl:value-of select="string(.)"/>
														</csdo:AuthorityId>
													</xsl:for-each>
													<xsl:for-each select="ns4:OrganizationName">
														<csdo:AuthorityName>
															<xsl:value-of select="string(.)"/>
														</csdo:AuthorityName>
													</xsl:for-each>
												</ccdo:IdentityDocV3Details>
											</xsl:for-each>
											<xsl:for-each select="ns4:SubjectAddressDetails">
												<ccdo:SubjectAddressDetails>
													<xsl:for-each select="ns4:AddressKindCode">
														<csdo:AddressKindCode>
															<xsl:value-of select="string(.)"/>
														</csdo:AddressKindCode>
													</xsl:for-each>
													<xsl:for-each select="ns4:CountryCode">
														<csdo:UnifiedCountryCode>
															<xsl:attribute name="codeListId">2021</xsl:attribute>
															<xsl:value-of select="string(.)"/>
														</csdo:UnifiedCountryCode>
													</xsl:for-each>
													<xsl:for-each select="ns4:TerritoryCode">
														<csdo:TerritoryCode>
															<xsl:value-of select="string(.)"/>
														</csdo:TerritoryCode>
													</xsl:for-each>
													<xsl:for-each select="ns4:Region">
														<csdo:RegionName>
															<xsl:value-of select="string(.)"/>
														</csdo:RegionName>
													</xsl:for-each>
													<xsl:for-each select="ns4:District">
														<csdo:DistrictName>
															<xsl:value-of select="string(.)"/>
														</csdo:DistrictName>
													</xsl:for-each>
													<xsl:for-each select="ns4:Town">
														<csdo:CityName>
															<xsl:value-of select="string(.)"/>
														</csdo:CityName>
													</xsl:for-each>
													<xsl:for-each select="ns4:City">
														<csdo:SettlementName>
															<xsl:value-of select="string(.)"/>
														</csdo:SettlementName>
													</xsl:for-each>
													<xsl:for-each select="ns4:StreetHouse">
														<csdo:StreetName>
															<xsl:value-of select="string(.)"/>
														</csdo:StreetName>
													</xsl:for-each>
													<xsl:for-each select="ns4:House">
														<csdo:BuildingNumberId>
															<xsl:value-of select="string(.)"/>
														</csdo:BuildingNumberId>
													</xsl:for-each>
													<xsl:for-each select="ns4:Room">
														<csdo:RoomNumberId>
															<xsl:value-of select="string(.)"/>
														</csdo:RoomNumberId>
													</xsl:for-each>
													<xsl:for-each select="ns4:PostalCode">
														<xsl:variable name="var535_resultof_cast" select="string(.)"/>
														<csdo:PostCode>
															<xsl:choose>
																<xsl:when test="string(($var535_resultof_cast = '.')) != 'false'">
																	<xsl:value-of select="'000'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="$var535_resultof_cast"/>
																</xsl:otherwise>
															</xsl:choose>
														</csdo:PostCode>
													</xsl:for-each>
													<xsl:for-each select="ns4:PostOfficeBoxId">
														<csdo:PostOfficeBoxId>
															<xsl:value-of select="string(.)"/>
														</csdo:PostOfficeBoxId>
													</xsl:for-each>
												</ccdo:SubjectAddressDetails>
											</xsl:for-each>
											<xsl:for-each select="$var489_CommunicationDetails/ns1:Phone">
												<ccdo:CommunicationDetails>
													<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
													<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
													<csdo:CommunicationChannelId>
														<xsl:value-of select="string(.)"/>
													</csdo:CommunicationChannelId>
												</ccdo:CommunicationDetails>
											</xsl:for-each>
											<xsl:for-each select="$var489_CommunicationDetails/ns1:Fax">
												<ccdo:CommunicationDetails>
													<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
													<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
													<csdo:CommunicationChannelId>
														<xsl:value-of select="string(.)"/>
													</csdo:CommunicationChannelId>
												</ccdo:CommunicationDetails>
											</xsl:for-each>
											<xsl:for-each select="$var489_CommunicationDetails/ns1:Telex">
												<ccdo:CommunicationDetails>
													<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
													<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
													<csdo:CommunicationChannelId>
														<xsl:value-of select="string(.)"/>
													</csdo:CommunicationChannelId>
												</ccdo:CommunicationDetails>
											</xsl:for-each>
											<xsl:for-each select="$var489_CommunicationDetails/ns1:E_mail">
												<ccdo:CommunicationDetails>
													<csdo:CommunicationChannelCode>EM</csdo:CommunicationChannelCode>
													<csdo:CommunicationChannelName>e-mail</csdo:CommunicationChannelName>
													<csdo:CommunicationChannelId>
														<xsl:value-of select="string(.)"/>
													</csdo:CommunicationChannelId>
												</ccdo:CommunicationDetails>
											</xsl:for-each>
										</cacdo:ProcessingSubjectDetails>
									</xsl:for-each>
									<xsl:for-each select="ns3:ProcessingPlaceDetails">
										<cacdo:ProcessingPlaceDetails>
											<xsl:for-each select="ns3:PlaceName">
												<casdo:PlaceName>
													<xsl:value-of select="string(.)"/>
												</casdo:PlaceName>
											</xsl:for-each>
											<xsl:for-each select="ns3:AddressDetails">
												<ccdo:SubjectAddressDetails>
													<xsl:for-each select="ns4:AddressKindCode">
														<csdo:AddressKindCode>
															<xsl:value-of select="string(.)"/>
														</csdo:AddressKindCode>
													</xsl:for-each>
													<xsl:for-each select="ns4:CountryCode">
														<csdo:UnifiedCountryCode>
															<xsl:attribute name="codeListId">2021</xsl:attribute>
															<xsl:value-of select="string(.)"/>
														</csdo:UnifiedCountryCode>
													</xsl:for-each>
													<xsl:for-each select="ns4:TerritoryCode">
														<csdo:TerritoryCode>
															<xsl:value-of select="string(.)"/>
														</csdo:TerritoryCode>
													</xsl:for-each>
													<xsl:for-each select="ns4:Region">
														<csdo:RegionName>
															<xsl:value-of select="string(.)"/>
														</csdo:RegionName>
													</xsl:for-each>
													<xsl:for-each select="ns4:District">
														<csdo:DistrictName>
															<xsl:value-of select="string(.)"/>
														</csdo:DistrictName>
													</xsl:for-each>
													<xsl:for-each select="ns4:Town">
														<csdo:CityName>
															<xsl:value-of select="string(.)"/>
														</csdo:CityName>
													</xsl:for-each>
													<xsl:for-each select="ns4:City">
														<csdo:SettlementName>
															<xsl:value-of select="string(.)"/>
														</csdo:SettlementName>
													</xsl:for-each>
													<xsl:for-each select="ns4:StreetHouse">
														<csdo:StreetName>
															<xsl:value-of select="string(.)"/>
														</csdo:StreetName>
													</xsl:for-each>
													<xsl:for-each select="ns4:House">
														<csdo:BuildingNumberId>
															<xsl:value-of select="string(.)"/>
														</csdo:BuildingNumberId>
													</xsl:for-each>
													<xsl:for-each select="ns4:Room">
														<csdo:RoomNumberId>
															<xsl:value-of select="string(.)"/>
														</csdo:RoomNumberId>
													</xsl:for-each>
													<xsl:for-each select="ns4:PostalCode">
														<xsl:variable name="var536_resultof_cast" select="string(.)"/>
														<csdo:PostCode>
															<xsl:choose>
																<xsl:when test="string(($var536_resultof_cast = '.')) != 'false'">
																	<xsl:value-of select="'000'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="$var536_resultof_cast"/>
																</xsl:otherwise>
															</xsl:choose>
														</csdo:PostCode>
													</xsl:for-each>
													<xsl:for-each select="ns4:PostOfficeBoxId">
														<csdo:PostOfficeBoxId>
															<xsl:value-of select="string(.)"/>
														</csdo:PostOfficeBoxId>
													</xsl:for-each>
												</ccdo:SubjectAddressDetails>
											</xsl:for-each>
										</cacdo:ProcessingPlaceDetails>
									</xsl:for-each>
									<cacdo:ProcessingProductDetails>
										<casdo:ProcessingProductKindCode>1</casdo:ProcessingProductKindCode>
										<xsl:for-each select="$var487_ProcessingProduct/ns0:GoodsTNVEDCode">
											<csdo:CommodityCode>
												<xsl:value-of select="string(.)"/>
											</csdo:CommodityCode>
										</xsl:for-each>
										<xsl:for-each select="$var487_ProcessingProduct/ns0:GoodsDescription">
											<casdo:GoodsDescriptionText>
												<xsl:value-of select="string(.)"/>
											</casdo:GoodsDescriptionText>
										</xsl:for-each>
										<xsl:for-each select="$var487_ProcessingProduct/ns0:ProcessingGoodsQuantity">
											<xsl:variable name="var537_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
											<cacdo:GoodsMeasureDetails>
												<casdo:GoodsMeasure>
													<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var537_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var537_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'166'"/></xsl:otherwise></xsl:choose></xsl:attribute>
													<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
													<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
												</casdo:GoodsMeasure>
												<xsl:for-each select="ns1:MeasureUnitQualifierName">
													<casdo:MeasureUnitAbbreviationCode>
														<xsl:value-of select="string(.)"/>
													</casdo:MeasureUnitAbbreviationCode>
												</xsl:for-each>
											</cacdo:GoodsMeasureDetails>
										</xsl:for-each>
									</cacdo:ProcessingProductDetails>
									<xsl:for-each select="ns3:Heels">
										<cacdo:ProcessingProductDetails>
											<casdo:ProcessingProductKindCode>2</casdo:ProcessingProductKindCode>
											<xsl:for-each select="ns0:GoodsTNVEDCode">
												<csdo:CommodityCode>
													<xsl:value-of select="string(.)"/>
												</csdo:CommodityCode>
											</xsl:for-each>
											<xsl:for-each select="ns0:GoodsDescription">
												<casdo:GoodsDescriptionText>
													<xsl:value-of select="string(.)"/>
												</casdo:GoodsDescriptionText>
											</xsl:for-each>
											<xsl:for-each select="ns0:ProcessingGoodsQuantity">
												<xsl:variable name="var538_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
												<cacdo:GoodsMeasureDetails>
													<casdo:GoodsMeasure>
														<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var538_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var538_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'166'"/></xsl:otherwise></xsl:choose></xsl:attribute>
														<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
														<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
													</casdo:GoodsMeasure>
													<xsl:for-each select="ns1:MeasureUnitQualifierName">
														<casdo:MeasureUnitAbbreviationCode>
															<xsl:value-of select="string(.)"/>
														</casdo:MeasureUnitAbbreviationCode>
													</xsl:for-each>
												</cacdo:GoodsMeasureDetails>
											</xsl:for-each>
										</cacdo:ProcessingProductDetails>
									</xsl:for-each>
									<xsl:for-each select="ns3:WasteProducts">
										<cacdo:ProcessingProductDetails>
											<casdo:ProcessingProductKindCode>3</casdo:ProcessingProductKindCode>
											<xsl:for-each select="ns0:GoodsTNVEDCode">
												<csdo:CommodityCode>
													<xsl:value-of select="string(.)"/>
												</csdo:CommodityCode>
											</xsl:for-each>
											<xsl:for-each select="ns0:GoodsDescription">
												<casdo:GoodsDescriptionText>
													<xsl:value-of select="string(.)"/>
												</casdo:GoodsDescriptionText>
											</xsl:for-each>
											<xsl:for-each select="ns0:ProcessingGoodsQuantity">
												<xsl:variable name="var539_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
												<cacdo:GoodsMeasureDetails>
													<casdo:GoodsMeasure>
														<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var539_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var539_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'166'"/></xsl:otherwise></xsl:choose></xsl:attribute>
														<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
														<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
													</casdo:GoodsMeasure>
													<xsl:for-each select="ns1:MeasureUnitQualifierName">
														<casdo:MeasureUnitAbbreviationCode>
															<xsl:value-of select="string(.)"/>
														</casdo:MeasureUnitAbbreviationCode>
													</xsl:for-each>
												</cacdo:GoodsMeasureDetails>
											</xsl:for-each>
										</cacdo:ProcessingProductDetails>
									</xsl:for-each>
								</cacdo:GoodsItemProcessingDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:ForeignTradeContractDetails">
								<xsl:variable name="var540_ForeignTradeConsignee" select="ns0:ForeignTradeConsignee"/>
								<xsl:variable name="var541_DeliveryTerms" select="ns0:DeliveryTerms"/>
								<xsl:variable name="var542_RFOrganizationFeatures" select="$var540_ForeignTradeConsignee/ns1:RFOrganizationFeatures"/>
								<xsl:variable name="var543_result">
									<xsl:for-each select="$var542_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns1:KPP)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:variable name="var544_resultof_any" select="boolean(string($var543_result))"/>
								<xsl:variable name="var545_result">
									<xsl:for-each select="$var542_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns1:OGRN)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:variable name="var546_resultof_any" select="boolean(string($var545_result))"/>
								<xsl:variable name="var547_result">
									<xsl:for-each select="$var542_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns1:INN)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:variable name="var548_resultof_any" select="boolean(string($var547_result))"/>
								<cacdo:ForeignTradeContractDetails>
									<cacdo:ForeignTradeConsigneeDetails>
										<xsl:for-each select="$var540_ForeignTradeConsignee/ns0:CountryA2Code">
											<csdo:UnifiedCountryCode>
												<xsl:attribute name="codeListId">2021</xsl:attribute>
												<xsl:value-of select="string(.)"/>
											</csdo:UnifiedCountryCode>
										</xsl:for-each>
										<xsl:for-each select="$var540_ForeignTradeConsignee/ns1:OrganizationName">
											<csdo:SubjectName>
												<xsl:value-of select="string(.)"/>
											</csdo:SubjectName>
										</xsl:for-each>
										<xsl:for-each select="$var540_ForeignTradeConsignee/ns1:ShortName">
											<csdo:SubjectBriefName>
												<xsl:value-of select="string(.)"/>
											</csdo:SubjectBriefName>
										</xsl:for-each>
										<xsl:for-each select="$var540_ForeignTradeConsignee/ns0:BusinessEntityTypeCode">
											<xsl:variable name="var549_CodeListId" select="ns0:CodeListId"/>
											<csdo:BusinessEntityTypeCode>
												<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var549_CodeListId)) != 'false'"><xsl:for-each select="$var549_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
												<xsl:value-of select="string(ns0:UnifiedCode)"/>
											</csdo:BusinessEntityTypeCode>
										</xsl:for-each>
										<xsl:if test="string(boolean($var540_ForeignTradeConsignee/ns0:BusinessEntityTypeName)) != 'false'">
											<csdo:BusinessEntityTypeName>
												<xsl:call-template name="ConcatBy">
													<xsl:with-param name="nodeParent" select="$var540_ForeignTradeConsignee"/>
													<xsl:with-param name="nodeName" select="'BusinessEntityTypeName'"/>
													<xsl:with-param name="chunkSize" select="'300'"/>
												</xsl:call-template>
											</csdo:BusinessEntityTypeName>
										</xsl:if>
										<xsl:variable name="var559_result">
											<xsl:choose>
												<xsl:when test="string((string((string($var546_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:variable name="var550_result">
														<xsl:for-each select="$var542_RFOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns1:OGRN)) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:value-of select="boolean(string($var550_result))"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var551_KGOrganizationFeatures" select="$var540_ForeignTradeConsignee/ns1:KGOrganizationFeatures"/>
													<xsl:variable name="var552_result">
														<xsl:for-each select="$var551_KGOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:choose>
														<xsl:when test="string(boolean(string($var552_result))) != 'false'">
															<xsl:variable name="var553_result">
																<xsl:for-each select="$var551_KGOrganizationFeatures">
																	<xsl:choose>
																		<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
																			<xsl:value-of select="'1'"/>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:value-of select="''"/>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:for-each>
															</xsl:variable>
															<xsl:value-of select="boolean(string($var553_result))"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="false()"/>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:variable>
										<xsl:if test="string((string($var559_result) != 'false')) != 'false'">
											<xsl:variable name="var556_val">
												<xsl:choose>
													<xsl:when test="string((string((string($var546_resultof_any) != 'false')) != 'false')) != 'false'">
														<xsl:for-each select="$var542_RFOrganizationFeatures/ns1:OGRN">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var554_KGOrganizationFeatures" select="$var540_ForeignTradeConsignee/ns1:KGOrganizationFeatures"/>
														<xsl:variable name="var555_result">
															<xsl:for-each select="$var554_KGOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:if test="string(boolean(string($var555_result))) != 'false'">
															<xsl:for-each select="$var554_KGOrganizationFeatures/ns1:KGOKPO">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:if>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:variable>
											<xsl:variable name="var557_" select="string(string-length(string($var556_val)))"/>
											<xsl:variable name="var558_resultof_equal" select="($var557_ = '13')"/>
											<csdo:BusinessEntityId>
												<xsl:if test="string(((string($var558_resultof_equal) != 'false') or (($var557_ = '15') or ($var557_ = '8')))) != 'false'">
													<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var558_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var557_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var557_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
												</xsl:if>
												<xsl:value-of select="string($var556_val)"/>
											</csdo:BusinessEntityId>
										</xsl:if>
										<xsl:for-each select="$var540_ForeignTradeConsignee/ns0:UITN">
											<casdo:CAUniqueCustomsNumberId>
												<xsl:for-each select="ns0:CountryCode">
													<xsl:attribute name="countryCode"><xsl:value-of select="string(.)"/></xsl:attribute>
												</xsl:for-each>
												<xsl:value-of select="string(ns0:UITNCode)"/>
											</casdo:CAUniqueCustomsNumberId>
										</xsl:for-each>
										<xsl:variable name="var581_result">
											<xsl:choose>
												<xsl:when test="string((string((string($var548_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:variable name="var560_result">
														<xsl:for-each select="$var542_RFOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns1:INN)) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:value-of select="boolean(string($var560_result))"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var561_RKOrganizationFeatures" select="$var540_ForeignTradeConsignee/ns1:RKOrganizationFeatures"/>
													<xsl:variable name="var562_result">
														<xsl:for-each select="$var561_RKOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:choose>
														<xsl:when test="string(boolean(string($var562_result))) != 'false'">
															<xsl:variable name="var563_result">
																<xsl:for-each select="$var561_RKOrganizationFeatures">
																	<xsl:choose>
																		<xsl:when test="string(boolean(ns1:BIN)) != 'false'">
																			<xsl:value-of select="'1'"/>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:value-of select="''"/>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:for-each>
															</xsl:variable>
															<xsl:value-of select="boolean(string($var563_result))"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var564_RBOrganizationFeatures" select="$var540_ForeignTradeConsignee/ns1:RBOrganizationFeatures"/>
															<xsl:variable name="var565_result">
																<xsl:for-each select="$var564_RBOrganizationFeatures">
																	<xsl:choose>
																		<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																			<xsl:value-of select="'1'"/>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:value-of select="''"/>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:for-each>
															</xsl:variable>
															<xsl:choose>
																<xsl:when test="string(boolean(string($var565_result))) != 'false'">
																	<xsl:variable name="var566_result">
																		<xsl:for-each select="$var564_RBOrganizationFeatures">
																			<xsl:choose>
																				<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																					<xsl:value-of select="'1'"/>
																				</xsl:when>
																				<xsl:otherwise>
																					<xsl:value-of select="''"/>
																				</xsl:otherwise>
																			</xsl:choose>
																		</xsl:for-each>
																	</xsl:variable>
																	<xsl:value-of select="boolean(string($var566_result))"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:variable name="var567_RAOrganizationFeatures" select="$var540_ForeignTradeConsignee/ns1:RAOrganizationFeatures"/>
																	<xsl:variable name="var568_result">
																		<xsl:for-each select="$var567_RAOrganizationFeatures">
																			<xsl:choose>
																				<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																					<xsl:value-of select="'1'"/>
																				</xsl:when>
																				<xsl:otherwise>
																					<xsl:value-of select="''"/>
																				</xsl:otherwise>
																			</xsl:choose>
																		</xsl:for-each>
																	</xsl:variable>
																	<xsl:choose>
																		<xsl:when test="string(boolean(string($var568_result))) != 'false'">
																			<xsl:variable name="var569_result">
																				<xsl:for-each select="$var567_RAOrganizationFeatures">
																					<xsl:choose>
																						<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																							<xsl:value-of select="'1'"/>
																						</xsl:when>
																						<xsl:otherwise>
																							<xsl:value-of select="''"/>
																						</xsl:otherwise>
																					</xsl:choose>
																				</xsl:for-each>
																			</xsl:variable>
																			<xsl:value-of select="boolean(string($var569_result))"/>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:variable name="var570_KGOrganizationFeatures" select="$var540_ForeignTradeConsignee/ns1:KGOrganizationFeatures"/>
																			<xsl:variable name="var571_result">
																				<xsl:for-each select="$var570_KGOrganizationFeatures">
																					<xsl:choose>
																						<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																							<xsl:value-of select="'1'"/>
																						</xsl:when>
																						<xsl:otherwise>
																							<xsl:value-of select="''"/>
																						</xsl:otherwise>
																					</xsl:choose>
																				</xsl:for-each>
																			</xsl:variable>
																			<xsl:choose>
																				<xsl:when test="string(boolean(string($var571_result))) != 'false'">
																					<xsl:variable name="var572_result">
																						<xsl:for-each select="$var570_KGOrganizationFeatures">
																							<xsl:choose>
																								<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																									<xsl:value-of select="'1'"/>
																								</xsl:when>
																								<xsl:otherwise>
																									<xsl:value-of select="''"/>
																								</xsl:otherwise>
																							</xsl:choose>
																						</xsl:for-each>
																					</xsl:variable>
																					<xsl:value-of select="boolean(string($var572_result))"/>
																				</xsl:when>
																				<xsl:otherwise>
																					<xsl:value-of select="false()"/>
																				</xsl:otherwise>
																			</xsl:choose>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:variable>
										<xsl:if test="string((string($var581_result) != 'false')) != 'false'">
											<csdo:TaxpayerId>
												<xsl:choose>
													<xsl:when test="string((string((string($var548_resultof_any) != 'false')) != 'false')) != 'false'">
														<xsl:for-each select="$var542_RFOrganizationFeatures/ns1:INN">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var573_RKOrganizationFeatures" select="$var540_ForeignTradeConsignee/ns1:RKOrganizationFeatures"/>
														<xsl:variable name="var574_result">
															<xsl:for-each select="$var573_RKOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:choose>
															<xsl:when test="string(boolean(string($var574_result))) != 'false'">
																<xsl:for-each select="$var573_RKOrganizationFeatures/ns1:BIN">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:when>
															<xsl:otherwise>
																<xsl:variable name="var575_RBOrganizationFeatures" select="$var540_ForeignTradeConsignee/ns1:RBOrganizationFeatures"/>
																<xsl:variable name="var576_result">
																	<xsl:for-each select="$var575_RBOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:choose>
																	<xsl:when test="string(boolean(string($var576_result))) != 'false'">
																		<xsl:for-each select="$var575_RBOrganizationFeatures/ns1:UNP">
																			<xsl:value-of select="string(.)"/>
																		</xsl:for-each>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:variable name="var577_RAOrganizationFeatures" select="$var540_ForeignTradeConsignee/ns1:RAOrganizationFeatures"/>
																		<xsl:variable name="var578_result">
																			<xsl:for-each select="$var577_RAOrganizationFeatures">
																				<xsl:choose>
																					<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																						<xsl:value-of select="'1'"/>
																					</xsl:when>
																					<xsl:otherwise>
																						<xsl:value-of select="''"/>
																					</xsl:otherwise>
																				</xsl:choose>
																			</xsl:for-each>
																		</xsl:variable>
																		<xsl:choose>
																			<xsl:when test="string(boolean(string($var578_result))) != 'false'">
																				<xsl:for-each select="$var577_RAOrganizationFeatures/ns1:UNN">
																					<xsl:value-of select="string(.)"/>
																				</xsl:for-each>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:variable name="var579_KGOrganizationFeatures" select="$var540_ForeignTradeConsignee/ns1:KGOrganizationFeatures"/>
																				<xsl:variable name="var580_result">
																					<xsl:for-each select="$var579_KGOrganizationFeatures">
																						<xsl:choose>
																							<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																								<xsl:value-of select="'1'"/>
																							</xsl:when>
																							<xsl:otherwise>
																								<xsl:value-of select="''"/>
																							</xsl:otherwise>
																						</xsl:choose>
																					</xsl:for-each>
																				</xsl:variable>
																				<xsl:if test="string(boolean(string($var580_result))) != 'false'">
																					<xsl:for-each select="$var579_KGOrganizationFeatures/ns1:KGINN">
																						<xsl:value-of select="string(.)"/>
																					</xsl:for-each>
																				</xsl:if>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:otherwise>
												</xsl:choose>
											</csdo:TaxpayerId>
										</xsl:if>
										<xsl:variable name="var583_result">
											<xsl:choose>
												<xsl:when test="string((string((string($var544_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:variable name="var582_result">
														<xsl:for-each select="$var542_RFOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns1:KPP)) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:value-of select="boolean(string($var582_result))"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="false()"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:variable>
										<xsl:if test="string((string($var583_result) != 'false')) != 'false'">
											<csdo:TaxRegistrationReasonCode>
												<xsl:if test="string((string((string($var544_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:for-each select="$var542_RFOrganizationFeatures/ns1:KPP">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:if>
											</csdo:TaxRegistrationReasonCode>
										</xsl:if>
									</cacdo:ForeignTradeConsigneeDetails>
									<casdo:TransactionPassportId>
										<xsl:value-of select="string(ns0:DealPassportNumber)"/>
									</casdo:TransactionPassportId>
									<xsl:for-each select="ns0:ForeignMainContractDetails">
										<cacdo:ForeignMainContractDetails>
											<xsl:for-each select="ns0:DocKindCode">
												<csdo:DocKindCode>
													<xsl:attribute name="codeListId">2009</xsl:attribute>
													<xsl:value-of select="string(.)"/>
												</csdo:DocKindCode>
											</xsl:for-each>
											<xsl:for-each select="ns1:PrDocumentName">
												<csdo:DocName>
													<xsl:value-of select="string(.)"/>
												</csdo:DocName>
											</xsl:for-each>
											<xsl:for-each select="ns1:PrDocumentNumber">
												<csdo:DocId>
													<xsl:value-of select="string(.)"/>
												</csdo:DocId>
											</xsl:for-each>
											<xsl:for-each select="ns1:PrDocumentDate">
												<csdo:DocCreationDate>
													<xsl:value-of select="string(.)"/>
												</csdo:DocCreationDate>
											</xsl:for-each>
										</cacdo:ForeignMainContractDetails>
									</xsl:for-each>
									<xsl:for-each select="ns0:ForeignAddContractDetails">
										<cacdo:ForeignAddContractDetails>
											<xsl:for-each select="ns0:DocKindCode">
												<csdo:DocKindCode>
													<xsl:attribute name="codeListId">2009</xsl:attribute>
													<xsl:value-of select="string(.)"/>
												</csdo:DocKindCode>
											</xsl:for-each>
											<xsl:for-each select="ns1:PrDocumentName">
												<csdo:DocName>
													<xsl:value-of select="string(.)"/>
												</csdo:DocName>
											</xsl:for-each>
											<xsl:for-each select="ns1:PrDocumentNumber">
												<csdo:DocId>
													<xsl:value-of select="string(.)"/>
												</csdo:DocId>
											</xsl:for-each>
											<xsl:for-each select="ns1:PrDocumentDate">
												<csdo:DocCreationDate>
													<xsl:value-of select="string(.)"/>
												</csdo:DocCreationDate>
											</xsl:for-each>
										</cacdo:ForeignAddContractDetails>
									</xsl:for-each>
									<cacdo:DeliveryTermsDetails>
										<xsl:for-each select="$var541_DeliveryTerms/ns0:DeliveryTermsStringCode">
											<casdo:DeliveryTermsCode>
												<xsl:attribute name="codeListId">2014</xsl:attribute>
												<xsl:value-of select="string(.)"/>
											</casdo:DeliveryTermsCode>
										</xsl:for-each>
										<xsl:for-each select="$var541_DeliveryTerms/ns0:DeliveryPlace">
											<casdo:PlaceName>
												<xsl:value-of select="string(.)"/>
											</casdo:PlaceName>
										</xsl:for-each>
										<xsl:for-each select="$var541_DeliveryTerms/ns0:DeliveryTermsRBCode">
											<casdo:DeliveryKindCode>
												<xsl:value-of select="string(.)"/>
											</casdo:DeliveryKindCode>
										</xsl:for-each>
									</cacdo:DeliveryTermsDetails>
									<xsl:for-each select="ns0:OriginCountryDetails">
										<cacdo:OriginCountryDetails>
											<casdo:CACountryCode>
												<xsl:attribute name="codeListId">2021</xsl:attribute>
												<xsl:value-of select="string(ns0:CountryCode)"/>
											</casdo:CACountryCode>
											<xsl:for-each select="ns0:CountryName">
												<casdo:ShortCountryName>
													<xsl:value-of select="string(.)"/>
												</casdo:ShortCountryName>
											</xsl:for-each>
											<xsl:for-each select="ns0:RBCountryCode">
												<csdo:TerritoryCode>
													<xsl:value-of select="string(.)"/>
												</csdo:TerritoryCode>
											</xsl:for-each>
										</cacdo:OriginCountryDetails>
									</xsl:for-each>
									<xsl:for-each select="ns0:CustomsCost">
										<casdo:CustomsValueAmount>
											<xsl:attribute name="currencyCode">RUB</xsl:attribute>
											<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:CustomsValueAmount>
									</xsl:for-each>
									<xsl:for-each select="ns0:GoodsQuantity">
										<xsl:variable name="var584_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
										<cacdo:GoodsMeasureDetails>
											<casdo:GoodsMeasure>
												<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var584_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var584_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'000'"/></xsl:otherwise></xsl:choose></xsl:attribute>
												<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
												<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
											</casdo:GoodsMeasure>
											<xsl:for-each select="ns1:MeasureUnitQualifierName">
												<casdo:MeasureUnitAbbreviationCode>
													<xsl:value-of select="string(.)"/>
												</casdo:MeasureUnitAbbreviationCode>
											</xsl:for-each>
										</cacdo:GoodsMeasureDetails>
									</xsl:for-each>
								</cacdo:ForeignTradeContractDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:CUESADDeliveryTerms">
								<xsl:variable name="var585_DeliveryPlace" select="ns1:DeliveryPlace"/>
								<xsl:variable name="var586_resultof_exists" select="boolean($var585_DeliveryPlace)"/>
								<cacdo:DeliveryTermsDetails>
									<xsl:for-each select="ns1:DeliveryTermsStringCode">
										<casdo:DeliveryTermsCode>
											<xsl:attribute name="codeListId">2014</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</casdo:DeliveryTermsCode>
									</xsl:for-each>
									<xsl:if test="string(((string($var586_resultof_exists) != 'false') or boolean(ns1:TransferPlace))) != 'false'">
										<xsl:variable name="var588_result">
											<xsl:choose>
												<xsl:when test="string((string($var586_resultof_exists) != 'false')) != 'false'">
													<xsl:for-each select="$var585_DeliveryPlace">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var587_TransferPlace" select="ns1:TransferPlace"/>
													<xsl:if test="string(boolean($var587_TransferPlace)) != 'false'">
														<xsl:for-each select="$var587_TransferPlace">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:if>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:variable>
										<casdo:PlaceName>
											<xsl:value-of select="substring($var588_result, '1', '120')"/>
										</casdo:PlaceName>
									</xsl:if>
									<xsl:for-each select="ns1:DeliveryTermsRBCode">
										<casdo:DeliveryKindCode>
											<xsl:value-of select="string(.)"/>
										</casdo:DeliveryKindCode>
									</xsl:for-each>
								</cacdo:DeliveryTermsDetails>
							</xsl:for-each>
							<xsl:if test="string((((string($var444_resultof_exists) != 'false') or (string($var445_resultof_exists) != 'false')) or (string($var446_resultof_exists) != 'false'))) != 'false'">
								<cacdo:OriginCountryDetails>
									<casdo:CACountryCode>
										<xsl:attribute name="codeListId">2021</xsl:attribute>
										<xsl:choose>
											<xsl:when test="string((string($var444_resultof_exists) != 'false')) != 'false'">
												<xsl:for-each select="$var436_OriginCountryCode">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="'00'"/>
											</xsl:otherwise>
										</xsl:choose>
									</casdo:CACountryCode>
									<xsl:if test="string((string($var445_resultof_exists) != 'false')) != 'false'">
										<casdo:ShortCountryName>
											<xsl:if test="string((string($var445_resultof_exists) != 'false')) != 'false'">
												<xsl:for-each select="$var435_OriginCountryName">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:if>
										</casdo:ShortCountryName>
									</xsl:if>
									<xsl:if test="string((string($var446_resultof_exists) != 'false')) != 'false'">
										<csdo:TerritoryCode>
											<xsl:if test="string((string($var446_resultof_exists) != 'false')) != 'false'">
												<xsl:for-each select="$var434_RBOriginCountryCode">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:if>
										</csdo:TerritoryCode>
									</xsl:if>
								</cacdo:OriginCountryDetails>
							</xsl:if>
							<xsl:for-each select="ns0:PrefOriginCountry">
								<cacdo:PrefOriginCountryDetails>
									<casdo:CACountryCode>
										<xsl:attribute name="codeListId">2021</xsl:attribute>
										<xsl:value-of select="string(ns0:CountryCode)"/>
									</casdo:CACountryCode>
									<xsl:for-each select="ns0:CountryName">
										<casdo:ShortCountryName>
											<xsl:value-of select="string(.)"/>
										</casdo:ShortCountryName>
									</xsl:for-each>
									<xsl:for-each select="ns0:RBCountryCode">
										<csdo:TerritoryCode>
											<xsl:value-of select="string(.)"/>
										</csdo:TerritoryCode>
									</xsl:for-each>
								</cacdo:PrefOriginCountryDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:Preferencii">
								<cacdo:PreferenceDetails>
									<casdo:CustomsClearanceChargesPrefCode>
										<xsl:attribute name="codeListId">2008</xsl:attribute>
										<xsl:value-of select="string(ns0:CustomsTax)"/>
									</casdo:CustomsClearanceChargesPrefCode>
									<casdo:CustomsDutyPrefCode>
										<xsl:attribute name="codeListId">2008</xsl:attribute>
										<xsl:value-of select="string(ns0:CustomsDuty)"/>
									</casdo:CustomsDutyPrefCode>
									<casdo:ExcisePrefCode>
										<xsl:attribute name="codeListId">2008</xsl:attribute>
										<xsl:value-of select="string(ns0:Excise)"/>
									</casdo:ExcisePrefCode>
									<casdo:VATPrefCode>
										<xsl:attribute name="codeListId">2008</xsl:attribute>
										<xsl:value-of select="string(ns0:Rate)"/>
									</casdo:VATPrefCode>
								</cacdo:PreferenceDetails>
							</xsl:for-each>
							<xsl:for-each select="ns2:ESADCustomsProcedure">
								<cacdo:CustomsProcedureDetails>
									<casdo:CustomsProcedureCode>
										<xsl:attribute name="codeListId">2002</xsl:attribute>
										<xsl:value-of select="string(ns0:MainCustomsModeCode)"/>
									</casdo:CustomsProcedureCode>
									<casdo:PreviousCustomsProcedureModeCode>
										<xsl:attribute name="codeListId">2003</xsl:attribute>
										<xsl:value-of select="string(ns0:PrecedingCustomsModeCode)"/>
									</casdo:PreviousCustomsProcedureModeCode>
									<casdo:GoodsMoveFeatureCode>
										<xsl:attribute name="codeListId">2002</xsl:attribute>
										<xsl:value-of select="string(ns0:GoodsTransferFeature)"/>
									</casdo:GoodsMoveFeatureCode>
								</cacdo:CustomsProcedureDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:InvoicedCost">
								<casdo:CAValueAmount>
									<xsl:variable name="var589_result">
										<xsl:for-each select="$var100_ESADoutCUMainContractTerms">
											<xsl:choose>
												<xsl:when test="string(boolean(ns0:ContractCurrencyCode)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:for-each>
									</xsl:variable>
									<xsl:attribute name="currencyCode"><xsl:choose><xsl:when test="string(boolean(string($var589_result))) != 'false'"><xsl:for-each select="$var100_ESADoutCUMainContractTerms/ns0:ContractCurrencyCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'RUB'"/></xsl:otherwise></xsl:choose></xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(.)))"/>
								</casdo:CAValueAmount>
							</xsl:for-each>
							<xsl:for-each select="ns0:InvoicedCurrencyRate">
								<xsl:variable name="var10_InvoicedCurrencyQuantity" select="$var15_cur/ns0:InvoicedCurrencyQuantity"/>
								<xsl:variable name="var11_InvoicedCurrencyCode" select="$var15_cur/ns0:InvoicedCurrencyCode"/>
								<casdo:ExchangeRate>
									<xsl:attribute name="currencyCode"><xsl:choose><xsl:when test="string(boolean($var11_InvoicedCurrencyCode)) != 'false'"><xsl:for-each select="$var11_InvoicedCurrencyCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'AAA'"/></xsl:otherwise></xsl:choose></xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:attribute name="scaleNumber"><xsl:value-of select="string((string-length(string(number(string(.)))) - number('1')))"/></xsl:attribute>
									<xsl:value-of select="string(number(string(.)))"/>
								</casdo:ExchangeRate>
							</xsl:for-each>
							<xsl:for-each select="ns0:CustomsCost">
								<casdo:CustomsValueAmount>
									<xsl:attribute name="currencyCode">RUB</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(.)))"/>
								</casdo:CustomsValueAmount>
							</xsl:for-each>
							<xsl:for-each select="ns0:StatisticalCost">
								<casdo:StatisticValueAmount>
									<xsl:attribute name="currencyCode">USD</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(.)))"/>
								</casdo:StatisticValueAmount>
							</xsl:for-each>
							<xsl:for-each select="ns0:TotalStatisticValueAmount">
								<casdo:TotalStatisticValueAmount>
									<xsl:attribute name="currencyCode" namespace="">USD</xsl:attribute>
									<xsl:attribute name="currencyCodeListId" namespace="">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(.)))"/>
								</casdo:TotalStatisticValueAmount>
							</xsl:for-each>
							<xsl:for-each select="ns0:CustomsCostCorrectMethod">
								<casdo:ValuationMethodCode>
									<xsl:attribute name="codeListId">2005</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</casdo:ValuationMethodCode>
							</xsl:for-each>
							<xsl:for-each select="ns2:ESADGoodsQuota">
								<cacdo:QuotaDetails>
									<xsl:for-each select="ns0:ESADProductQuantityQuota">
										<cacdo:QuotaMeasureReminderDetails>
											<casdo:GoodsMeasure>
												<xsl:attribute name="measurementUnitCode"><xsl:value-of select="string(ns1:MeasureUnitQualifierCode)"/></xsl:attribute>
												<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
												<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
											</casdo:GoodsMeasure>
											<xsl:for-each select="ns1:MeasureUnitQualifierName">
												<casdo:MeasureUnitAbbreviationCode>
													<xsl:value-of select="string(.)"/>
												</casdo:MeasureUnitAbbreviationCode>
											</xsl:for-each>
										</cacdo:QuotaMeasureReminderDetails>
									</xsl:for-each>
									<xsl:for-each select="ns0:ESADCurrencyQuota">
										<casdo:QuotaRemainderAmount>
											<xsl:attribute name="currencyCode"><xsl:value-of select="string(ns0:QuotaCurrencyCode)"/></xsl:attribute>
											<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
											<xsl:value-of select="string(number(string(ns0:QuotaCurrencyQuantity)))"/>
										</casdo:QuotaRemainderAmount>
									</xsl:for-each>
									<xsl:for-each select="ns0:SupplementaryGoodsQuantity">
										<xsl:variable name="var590_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
										<cacdo:QuotaWriteOffMeasureDetails>
											<casdo:GoodsMeasure>
												<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var590_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var590_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'166'"/></xsl:otherwise></xsl:choose></xsl:attribute>
												<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
												<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
											</casdo:GoodsMeasure>
											<xsl:for-each select="ns1:MeasureUnitQualifierName">
												<casdo:MeasureUnitAbbreviationCode>
													<xsl:value-of select="string(.)"/>
												</casdo:MeasureUnitAbbreviationCode>
											</xsl:for-each>
										</cacdo:QuotaWriteOffMeasureDetails>
									</xsl:for-each>
								</cacdo:QuotaDetails>
							</xsl:for-each>
							<xsl:for-each select="ns2:ESADout_CUPrecedingDocument">
								<xsl:variable name="var591_SupplementaryGoodsQuantity" select="ns0:SupplementaryGoodsQuantity"/>
								<xsl:variable name="var592_CustomsCost" select="ns0:CustomsCost"/>
								<xsl:variable name="var593_NetWeightQuantity" select="ns0:NetWeightQuantity"/>
								<xsl:variable name="var594_PrecedingDocumentDate" select="ns0:PrecedingDocumentDate"/>
								<xsl:variable name="var595_PrecedingDocumentNumber" select="ns0:PrecedingDocumentNumber"/>
								<xsl:variable name="var596_NetWeight" select="ns0:NetWeight"/>
								<xsl:variable name="var597_PrcDocGoodsTNVEDCode" select="ns0:PrcDocGoodsTNVEDCode"/>
								<xsl:variable name="var598_PrecedingDocumentOrdinalId" select="ns0:PrecedingDocumentOrdinalId"/>
								<xsl:variable name="var599_PrecedingDocumentCustomsCode" select="ns0:PrecedingDocumentCustomsCode"/>
								<xsl:variable name="var600_resultof_exists" select="boolean($var594_PrecedingDocumentDate)"/>
								<xsl:variable name="var601_resultof_exists" select="boolean($var595_PrecedingDocumentNumber)"/>
								<xsl:variable name="var602_resultof_exists" select="boolean($var599_PrecedingDocumentCustomsCode)"/>
								<cacdo:PrecedingDocDetails>
									<xsl:for-each select="ns0:LineNumber">
										<casdo:LineId>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:LineId>
									</xsl:for-each>
									<xsl:for-each select="ns0:PrecedingDocumentModeCode">
										<csdo:DocKindCode>
											<xsl:attribute name="codeListId">2009</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</csdo:DocKindCode>
									</xsl:for-each>
									<xsl:for-each select="ns0:PrecedingDocumentName">
										<csdo:DocName>
											<xsl:value-of select="string(.)"/>
										</csdo:DocName>
									</xsl:for-each>
									<xsl:if test="string(((((string($var602_resultof_exists) != 'false') or (string($var600_resultof_exists) != 'false')) or (string($var601_resultof_exists) != 'false')) or boolean($var598_PrecedingDocumentOrdinalId))) != 'false'">
										<cacdo:CustomsDocIdDetails>
											<csdo:CustomsOfficeCode>
												<xsl:choose>
													<xsl:when test="string((string($var602_resultof_exists) != 'false')) != 'false'">
														<xsl:for-each select="$var599_PrecedingDocumentCustomsCode">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="'00'"/>
													</xsl:otherwise>
												</xsl:choose>
											</csdo:CustomsOfficeCode>
											<csdo:DocCreationDate>
												<xsl:choose>
													<xsl:when test="string((string($var600_resultof_exists) != 'false')) != 'false'">
														<xsl:for-each select="$var594_PrecedingDocumentDate">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="'1900-01-01'"/>
													</xsl:otherwise>
												</xsl:choose>
											</csdo:DocCreationDate>
											<casdo:CustomsDocumentId>
												<xsl:choose>
													<xsl:when test="string((string($var601_resultof_exists) != 'false')) != 'false'">
														<xsl:for-each select="$var595_PrecedingDocumentNumber">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="'000000'"/>
													</xsl:otherwise>
												</xsl:choose>
											</casdo:CustomsDocumentId>
											<xsl:for-each select="$var598_PrecedingDocumentOrdinalId">
												<casdo:CustomsDocumentOrdinalId>
													<xsl:value-of select="string(.)"/>
												</casdo:CustomsDocumentOrdinalId>
											</xsl:for-each>
										</cacdo:CustomsDocIdDetails>
									</xsl:if>
									<xsl:for-each select="ns0:DTMDocDetails">
										<cacdo:DTMDocDetails>
											<csdo:CustomsOfficeCode>
												<xsl:value-of select="string(ns1:CustomsCode)"/>
											</csdo:CustomsOfficeCode>
											<csdo:DocCreationDate>
												<xsl:value-of select="string(ns1:RegistrationDate)"/>
											</csdo:DocCreationDate>
											<casdo:CustomsDocumentId>
												<xsl:value-of select="string(ns1:GTDNumber)"/>
											</casdo:CustomsDocumentId>
											<csdo:UnifiedTransportModeCode>
												<xsl:attribute name="codeListId">2004</xsl:attribute>
												<xsl:value-of select="string(ns0:TransportModeCode)"/>
											</csdo:UnifiedTransportModeCode>
										</cacdo:DTMDocDetails>
									</xsl:for-each>
									<xsl:for-each select="ns0:PIDocumentNumber">
										<cacdo:PreliminaryInformationIdDetails>
											<csdo:UnifiedCountryCode>
												<xsl:attribute name="codeListId">2021</xsl:attribute>
												<xsl:value-of select="string(ns0:CountryCode)"/>
											</csdo:UnifiedCountryCode>
											<csdo:EventDate>
												<xsl:value-of select="string(ns0:Date)"/>
											</csdo:EventDate>
											<casdo:PreliminaryInformationSeqId>
												<xsl:value-of select="string(ns0:PINumber)"/>
											</casdo:PreliminaryInformationSeqId>
										</cacdo:PreliminaryInformationIdDetails>
									</xsl:for-each>
									<xsl:for-each select="ns0:TIRIdDetails">
										<cacdo:TIRIdDetails>
											<casdo:TIRSeriesId>
												<xsl:value-of select="translate(string(ns0:TIRSeries), 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/>
											</casdo:TIRSeriesId>
											<casdo:TIRId>
												<xsl:value-of select="string(ns0:TIRID)"/>
											</casdo:TIRId>
										</cacdo:TIRIdDetails>
									</xsl:for-each>
									<xsl:for-each select="ns0:OtherPrDocumentNumber">
										<csdo:DocId>
											<xsl:value-of select="string(.)"/>
										</csdo:DocId>
									</xsl:for-each>
									<xsl:for-each select="ns0:OtherPrDocumentDate">
										<csdo:DocCreationDate>
											<xsl:value-of select="string(.)"/>
										</csdo:DocCreationDate>
									</xsl:for-each>
									<xsl:for-each select="ns0:PrecedingDocumentGoodsNumeric">
										<casdo:ConsignmentItemOrdinal>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:ConsignmentItemOrdinal>
									</xsl:for-each>
									<xsl:if test="string(((((boolean($var597_PrcDocGoodsTNVEDCode) or boolean($var593_NetWeightQuantity)) or boolean($var596_NetWeight)) or boolean($var592_CustomsCost)) or boolean($var591_SupplementaryGoodsQuantity))) != 'false'">
										<cacdo:PrecedingGoodsDetails>
											<xsl:for-each select="$var597_PrcDocGoodsTNVEDCode">
												<csdo:CommodityCode>
													<xsl:value-of select="string(.)"/>
												</csdo:CommodityCode>
											</xsl:for-each>
											<xsl:for-each select="$var593_NetWeightQuantity">
												<csdo:UnifiedNetMassMeasure>
													<xsl:attribute name="measurementUnitCode">166</xsl:attribute>
													<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
													<xsl:value-of select="string(number(string(.)))"/>
												</csdo:UnifiedNetMassMeasure>
											</xsl:for-each>
											<xsl:for-each select="$var596_NetWeight">
												<casdo:PreDeclarationNetMassMeasure>
													<xsl:attribute name="measurementUnitCode">166</xsl:attribute>
													<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
													<xsl:value-of select="string(number(string(.)))"/>
												</casdo:PreDeclarationNetMassMeasure>
											</xsl:for-each>
											<xsl:for-each select="$var592_CustomsCost">
												<casdo:CustomsValueAmount>
													<xsl:attribute name="currencyCode">RUB</xsl:attribute>
													<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
													<xsl:value-of select="string(number(string(.)))"/>
												</casdo:CustomsValueAmount>
											</xsl:for-each>
											<xsl:for-each select="$var591_SupplementaryGoodsQuantity">
												<xsl:variable name="var603_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
												<cacdo:GoodsMeasureDetails>
													<casdo:GoodsMeasure>
														<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var603_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var603_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'166'"/></xsl:otherwise></xsl:choose></xsl:attribute>
														<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
														<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
													</casdo:GoodsMeasure>
													<xsl:for-each select="ns1:MeasureUnitQualifierName">
														<casdo:MeasureUnitAbbreviationCode>
															<xsl:value-of select="string(.)"/>
														</casdo:MeasureUnitAbbreviationCode>
													</xsl:for-each>
												</cacdo:GoodsMeasureDetails>
											</xsl:for-each>
										</cacdo:PrecedingGoodsDetails>
									</xsl:if>
								</cacdo:PrecedingDocDetails>
							</xsl:for-each>
							<xsl:for-each select="ns2:ESADout_CUPresentedDocument">
								<xsl:variable name="var604_RFGPresentedDocId" select="ns0:RFG44PresentedDocId"/>
								<cacdo:PresentedDocDetails>
									<csdo:DocKindCode>
										<xsl:attribute name="codeListId">2009</xsl:attribute>
										<xsl:value-of select="string(ns0:PresentedDocumentModeCode)"/>
									</csdo:DocKindCode>
									<xsl:for-each select="ns1:PrDocumentName">
										<csdo:DocName>
											<xsl:value-of select="string(.)"/>
										</csdo:DocName>
									</xsl:for-each>
									<xsl:for-each select="ns1:PrDocumentNumber">
										<csdo:DocId>
											<xsl:value-of select="string(.)"/>
										</csdo:DocId>
									</xsl:for-each>
									<xsl:for-each select="ns1:PrDocumentDate">
										<csdo:DocCreationDate>
											<xsl:value-of select="string(.)"/>
										</csdo:DocCreationDate>
									</xsl:for-each>
									<xsl:for-each select="ns0:DocumentBeginActionsDate">
										<csdo:DocStartDate>
											<xsl:value-of select="string(.)"/>
										</csdo:DocStartDate>
									</xsl:for-each>
									<xsl:for-each select="ns0:DocumentEndActionsDate">
										<csdo:DocValidityDate>
											<xsl:value-of select="string(.)"/>
										</csdo:DocValidityDate>
									</xsl:for-each>
									<xsl:for-each select="ns0:CountryCode">
										<csdo:UnifiedCountryCode>
											<xsl:attribute name="codeListId">2021</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</csdo:UnifiedCountryCode>
									</xsl:for-each>
									<xsl:if test="string(boolean(ns0:ExecutiveName)) != 'false'">
										<csdo:AuthorityName>
											<xsl:call-template name="ConcatBy">
												<xsl:with-param name="nodeParent" select="."/>
												<xsl:with-param name="nodeName" select="'ExecutiveName'"/>
												<xsl:with-param name="chunkSize" select="'300'"/>
											</xsl:call-template>
										</csdo:AuthorityName>
									</xsl:if>
									<xsl:for-each select="ns0:ExecutiveBodyID">
										<csdo:AuthorityId>
											<xsl:value-of select="substring(string(.), '1', '20')"/>
										</csdo:AuthorityId>
									</xsl:for-each>
									<xsl:for-each select="ns3:InformationSourceDetails">
										<cacdo:InformationSourceDetails>
											<xsl:for-each select="ns3:InformationSourceName">
												<casdo:InformationSourceName>
													<xsl:value-of select="string(.)"/>
												</casdo:InformationSourceName>
											</xsl:for-each>
											<csdo:DetailsResourceId>
												<xsl:value-of select="string(ns3:DetailsResourceId)"/>
											</csdo:DetailsResourceId>
											<xsl:for-each select="ns3:EventDate">
												<csdo:EventDate>
													<xsl:value-of select="string(.)"/>
												</csdo:EventDate>
											</xsl:for-each>
										</cacdo:InformationSourceDetails>
									</xsl:for-each>
									<xsl:for-each select="ns0:RecordID">
										<casdo:LineId>
											<xsl:value-of select="string(.)"/>
										</casdo:LineId>
									</xsl:for-each>
									<xsl:for-each select="ns0:CustomsPaymentModeCodeType">
										<casdo:CustomsTaxModeCode>
											<xsl:attribute name="codeListId">2010</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</casdo:CustomsTaxModeCode>
									</xsl:for-each>
									<xsl:for-each select="ns0:TemporaryStorageImportDate">
										<csdo:EventDate>
											<xsl:value-of select="string(.)"/>
										</csdo:EventDate>
									</xsl:for-each>
									<xsl:for-each select="ns0:TemporaryImportCode">
										<casdo:TemporaryImportKindCode>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:TemporaryImportKindCode>
									</xsl:for-each>
									<xsl:for-each select="ns0:PreferenciiDocID">
										<casdo:DocAddInfoCode>
											<xsl:value-of select="string(.)"/>
										</casdo:DocAddInfoCode>
									</xsl:for-each>
									<xsl:for-each select="ns0:CustomsCode">
										<csdo:CustomsOfficeCode>
											<xsl:value-of select="string(.)"/>
										</csdo:CustomsOfficeCode>
									</xsl:for-each>
									<xsl:for-each select="ns0:SupplyStatus">
										<casdo:SupplyStatusIndicator>
											<xsl:value-of select="string(boolean(string(.)))"/>
										</casdo:SupplyStatusIndicator>
									</xsl:for-each>
									<xsl:for-each select="ns0:TotalDocuments">
										<casdo:DocumentQuantity>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:DocumentQuantity>
									</xsl:for-each>
									<xsl:for-each select="ns0:ProcessingGoodsCostInfo">
										<casdo:CAValueAmount>
											<xsl:attribute name="currencyCode"><xsl:value-of select="string(ns0:ProcessingGoodsCostCurrencyCode)"/></xsl:attribute>
											<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
											<xsl:value-of select="string(number(string(ns0:ProcessingGoodsCost)))"/>
										</casdo:CAValueAmount>
									</xsl:for-each>
									<xsl:for-each select="ns3:TIRPageNumber">
										<casdo:TIRPageOrdinal>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:TIRPageOrdinal>
									</xsl:for-each>
									<xsl:for-each select="ns3:TIRHolderID">
										<casdo:TIRHolderId>
											<xsl:value-of select="string(.)"/>
										</casdo:TIRHolderId>
									</xsl:for-each>
									<xsl:for-each select="ns0:LicenseGoods">
										<cacdo:LicensedGoodsDetails>
											<casdo:ConsignmentItemOrdinal>
												<xsl:value-of select="string(floor(number(substring(string(number(string(ns0:GoodsNumericLic))), '1', '3'))))"/>
											</casdo:ConsignmentItemOrdinal>
											<xsl:for-each select="ns0:AppNumber">
												<casdo:LicenseAnnexOrdinal>
													<xsl:value-of select="string(number(string(.)))"/>
												</casdo:LicenseAnnexOrdinal>
											</xsl:for-each>
										</cacdo:LicensedGoodsDetails>
									</xsl:for-each>
									<xsl:for-each select="$var604_RFGPresentedDocId/ns0:DocumentModeID">
										<casdo:EDocCode>
											<xsl:value-of select="substring(string(.), '1', '10')"/>
										</casdo:EDocCode>
									</xsl:for-each>
									<xsl:variable name="var605_result">
										<xsl:for-each select="$var604_RFGPresentedDocId">
											<xsl:choose>
												<xsl:when test="string(boolean(ns0:ElectronicDocumentID)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:for-each>
									</xsl:variable>
									<xsl:variable name="var606_result">
										<xsl:for-each select="$var604_RFGPresentedDocId">
											<xsl:choose>
												<xsl:when test="string(boolean(ns0:ElectronicArchID)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:for-each>
									</xsl:variable>
									<xsl:if test="string((boolean(string($var605_result)) or boolean(string($var606_result)))) != 'false'">
										<cacdo:DocArchIdDetails>
											<xsl:for-each select="$var604_RFGPresentedDocId/ns0:ElectronicArchID">
												<casdo:EArchId>
													<xsl:value-of select="string(.)"/>
												</casdo:EArchId>
											</xsl:for-each>
											<xsl:variable name="var607_result">
												<xsl:for-each select="$var604_RFGPresentedDocId">
													<xsl:choose>
														<xsl:when test="string(boolean(ns0:ElectronicDocumentID)) != 'false'">
															<xsl:value-of select="'1'"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="''"/>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:for-each>
											</xsl:variable>
											<casdo:EDocArchId>
												<xsl:choose>
													<xsl:when test="string(boolean(string($var607_result))) != 'false'">
														<xsl:for-each select="$var604_RFGPresentedDocId/ns0:ElectronicDocumentID">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="'00000000-0000-0000-0000-000000000000'"/>
													</xsl:otherwise>
												</xsl:choose>
											</casdo:EDocArchId>
										</cacdo:DocArchIdDetails>
									</xsl:if>
									<xsl:for-each select="ns3:DocumentPresentingDetails">
										<cacdo:DocumentPresentingDetails>
											<xsl:for-each select="ns3:DocPresentKindCode">
												<casdo:DocPresentKindCode>
													<xsl:value-of select="string(.)"/>
												</casdo:DocPresentKindCode>
											</xsl:for-each>
											<xsl:for-each select="ns3:PresentedDocumentModeCode">
												<csdo:DocKindCode>
													<xsl:attribute name="codeListId">2009</xsl:attribute>
													<xsl:value-of select="string(.)"/>
												</csdo:DocKindCode>
											</xsl:for-each>
											<xsl:for-each select="ns3:DocPresentDate">
												<casdo:DocPresentDate>
													<xsl:value-of select="string(.)"/>
												</casdo:DocPresentDate>
											</xsl:for-each>
											<xsl:for-each select="ns3:CustomsDocIdDetails">
												<cacdo:CustomsDocIdDetails>
													<csdo:CustomsOfficeCode>
														<xsl:value-of select="string(ns1:CustomsCode)"/>
													</csdo:CustomsOfficeCode>
													<csdo:DocCreationDate>
														<xsl:value-of select="string(ns1:RegistrationDate)"/>
													</csdo:DocCreationDate>
													<casdo:CustomsDocumentId>
														<xsl:value-of select="string(ns1:GTDNumber)"/>
													</casdo:CustomsDocumentId>
													<xsl:for-each select="ns3:Code">
														<casdo:CustomsDocumentOrdinalId>
															<xsl:value-of select="string(.)"/>
														</casdo:CustomsDocumentOrdinalId>
													</xsl:for-each>
												</cacdo:CustomsDocIdDetails>
											</xsl:for-each>
											<xsl:for-each select="ns3:DTMDocDetails">
												<cacdo:DTMDocDetails>
													<csdo:CustomsOfficeCode>
														<xsl:value-of select="string(ns1:CustomsCode)"/>
													</csdo:CustomsOfficeCode>
													<csdo:DocCreationDate>
														<xsl:value-of select="string(ns1:RegistrationDate)"/>
													</csdo:DocCreationDate>
													<casdo:CustomsDocumentId>
														<xsl:value-of select="string(ns1:GTDNumber)"/>
													</casdo:CustomsDocumentId>
													<csdo:UnifiedTransportModeCode>
														<xsl:attribute name="codeListId">2004</xsl:attribute>
														<xsl:value-of select="string(ns3:TransportModeCode)"/>
													</csdo:UnifiedTransportModeCode>
												</cacdo:DTMDocDetails>
											</xsl:for-each>
											<xsl:for-each select="ns3:TIRIdDetails">
												<cacdo:TIRIdDetails>
													<casdo:TIRSeriesId>
														<xsl:value-of select="translate(string(ns3:TIRSeries), 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/>
													</casdo:TIRSeriesId>
													<casdo:TIRId>
														<xsl:value-of select="string(ns3:TIRID)"/>
													</casdo:TIRId>
												</cacdo:TIRIdDetails>
											</xsl:for-each>
											<xsl:for-each select="ns3:OtherPrecedingDocId">
												<casdo:PrecedingDocId>
													<xsl:value-of select="string(.)"/>
												</casdo:PrecedingDocId>
											</xsl:for-each>
											<xsl:for-each select="ns3:OtherPrecedingDocDate">
												<csdo:DocCreationDate>
													<xsl:value-of select="string(.)"/>
												</csdo:DocCreationDate>
											</xsl:for-each>
										</cacdo:DocumentPresentingDetails>
									</xsl:for-each>
								</cacdo:PresentedDocDetails>
							</xsl:for-each>
							<xsl:for-each select="ns2:ESADout_CUCustomsPaymentCalculation">
								<xsl:variable name="var611_cur" select="."/>
								<xsl:variable name="var608_Rate" select="ns0:Rate"/>
								<cacdo:CustomsPaymentDetails>
									<casdo:CustomsTaxModeCode>
										<xsl:attribute name="codeListId">2010</xsl:attribute>
										<xsl:value-of select="string(ns0:PaymentModeCode)"/>
									</casdo:CustomsTaxModeCode>
									<xsl:for-each select="ns0:TaxBase">
										<casdo:TaxBaseMeasure>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:TaxBaseMeasure>
									</xsl:for-each>
									<xsl:for-each select="ns0:TaxBaseCurrencyCode">
										<csdo:UnifiedCurrencyN3Code>
											<xsl:attribute name="codeListId">2022</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</csdo:UnifiedCurrencyN3Code>
									</xsl:for-each>
									<xsl:for-each select="ns0:TaxBaseTNVEDQualifierCode">
										<csdo:UnifiedMeasurementUnitCode>
											<xsl:attribute name="codeListId">2016</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</csdo:UnifiedMeasurementUnitCode>
									</xsl:for-each>
									<cacdo:EffectiveCustomsRateDetails>
										<xsl:for-each select="ns0:RateTypeCode">
											<casdo:DutyTaxFeeRateKindCode>
												<xsl:value-of select="string(.)"/>
											</casdo:DutyTaxFeeRateKindCode>
										</xsl:for-each>
										<xsl:variable name="var609_result">
											<xsl:choose>
												<xsl:when test="string(boolean($var608_Rate)) != 'false'">
													<xsl:for-each select="$var608_Rate">
														<xsl:value-of select="string(number(string(.)))"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="'0'"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:variable>
										<casdo:DutyTaxFeeRateValue>
											<xsl:value-of select="string(number($var609_result))"/>
										</casdo:DutyTaxFeeRateValue>
										<xsl:for-each select="ns0:RateTNVEDQualifierCode">
											<csdo:UnifiedMeasurementUnitCode>
												<xsl:attribute name="codeListId">2016</xsl:attribute>
												<xsl:value-of select="string(.)"/>
											</csdo:UnifiedMeasurementUnitCode>
										</xsl:for-each>
										<xsl:for-each select="ns0:RateCurrencyCode">
											<csdo:UnifiedCurrencyN3Code>
												<xsl:attribute name="codeListId">2022</xsl:attribute>
												<xsl:value-of select="string(.)"/>
											</csdo:UnifiedCurrencyN3Code>
										</xsl:for-each>
										<xsl:for-each select="ns0:NumberDays">
											<csdo:DayQuantity>
												<xsl:value-of select="string(number(string(.)))"/>
											</csdo:DayQuantity>
										</xsl:for-each>
										<xsl:for-each select="ns0:NumberStages">
											<casdo:StageQuantity>
												<xsl:value-of select="string(number(string(.)))"/>
											</casdo:StageQuantity>
										</xsl:for-each>
										<xsl:for-each select="ns0:NumberMonths">
											<csdo:MonthQuantity>
												<xsl:value-of select="string(number(string(.)))"/>
											</csdo:MonthQuantity>
										</xsl:for-each>
										<xsl:for-each select="ns0:WeightingFactor">
											<casdo:WeightRatioNumber>
												<xsl:value-of select="string(number(string(.)))"/>
											</casdo:WeightRatioNumber>
										</xsl:for-each>
									</cacdo:EffectiveCustomsRateDetails>
									<xsl:for-each select="ns0:RateUseDate">
										<casdo:DutyTaxFeeRateDate>
											<xsl:value-of select="string(.)"/>
										</casdo:DutyTaxFeeRateDate>
									</xsl:for-each>
									<xsl:for-each select="ns0:PaymentCode">
										<casdo:CustomsTaxPaymentFeatureCode>
											<xsl:attribute name="codeListId">2011</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</casdo:CustomsTaxPaymentFeatureCode>
									</xsl:for-each>
									<xsl:for-each select="ns0:PaymentAmount">
										<xsl:variable name="var610_PaymentCurrencyCode" select="$var611_cur/ns0:PaymentCurrencyCode"/>
										<casdo:CAPaymentNAmount>
											<xsl:attribute name="currencyCode"><xsl:choose><xsl:when test="string(boolean($var610_PaymentCurrencyCode)) != 'false'"><xsl:for-each select="$var610_PaymentCurrencyCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'643'"/></xsl:otherwise></xsl:choose></xsl:attribute>
											<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:CAPaymentNAmount>
									</xsl:for-each>
									<xsl:for-each select="ns0:NumberGroup">
										<csdo:CommodityCode>
											<xsl:value-of select="substring(string(.), '1', '10')"/>
										</csdo:CommodityCode>
									</xsl:for-each>
									<xsl:for-each select="ns0:LineNumber">
										<casdo:ReferenceLineId>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:ReferenceLineId>
									</xsl:for-each>
									<xsl:for-each select="ns0:PrecedingDocumentGoodsNumeric">
										<casdo:ReferenceConsignmentItemOrdinal>
											<xsl:value-of select="string(number(string(.)))"/>
										</casdo:ReferenceConsignmentItemOrdinal>
									</xsl:for-each>
								</cacdo:CustomsPaymentDetails>
							</xsl:for-each>
							<xsl:for-each select="ns2:RBSupplementaryGoodsQuantity">
								<xsl:variable name="var612_MeasureUnitQualifierCode" select="ns1:MeasureUnitQualifierCode"/>
								<cacdo:GoodsControlMeasureDetails>
									<casdo:GoodsMeasure>
										<xsl:attribute name="measurementUnitCode"><xsl:choose><xsl:when test="string(boolean($var612_MeasureUnitQualifierCode)) != 'false'"><xsl:for-each select="$var612_MeasureUnitQualifierCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'166'"/></xsl:otherwise></xsl:choose></xsl:attribute>
										<xsl:attribute name="measurementUnitCodeListId">2016</xsl:attribute>
										<xsl:value-of select="string(number(string(ns1:GoodsQuantity)))"/>
									</casdo:GoodsMeasure>
									<xsl:for-each select="ns1:MeasureUnitQualifierName">
										<casdo:MeasureUnitAbbreviationCode>
											<xsl:value-of select="string(.)"/>
										</casdo:MeasureUnitAbbreviationCode>
									</xsl:for-each>
								</cacdo:GoodsControlMeasureDetails>
							</xsl:for-each>
						</cacdo:DeclarationGoodsItemDetails>
					</xsl:for-each>
					<xsl:for-each select="$var98_ESADoutCUPayments/ns2:ESADout_CUCustomsPayment">
						<xsl:variable name="var642_cur" select="."/>
						<xsl:variable name="var613_PaymentDocument" select="ns2:PaymentDocument"/>
						<xsl:variable name="var614_PaymentCurrencyCode" select="ns0:PaymentCurrencyCode"/>
						<cacdo:FactPaymentDetails>
							<casdo:CustomsTaxModeCode>
								<xsl:attribute name="codeListId">2010</xsl:attribute>
								<xsl:value-of select="string(ns0:PaymentModeCode)"/>
							</casdo:CustomsTaxModeCode>
							<casdo:CAPaymentNAmount>
								<xsl:attribute name="currencyCode"><xsl:choose><xsl:when test="string(boolean($var614_PaymentCurrencyCode)) != 'false'"><xsl:for-each select="$var614_PaymentCurrencyCode"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'643'"/></xsl:otherwise></xsl:choose></xsl:attribute>
								<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
								<xsl:value-of select="string(number(string(ns0:PaymentAmount)))"/>
							</casdo:CAPaymentNAmount>
							<xsl:for-each select="ns0:CurrencyRate">
								<casdo:ExchangeRate>
									<xsl:attribute name="currencyCode">RUB</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(.)))"/>
								</casdo:ExchangeRate>
							</xsl:for-each>
							<xsl:for-each select="ns2:PaymentWayCode">
								<casdo:CustomsTaxPaymentMethodCode>
									<xsl:attribute name="codeListId">2011</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</casdo:CustomsTaxPaymentMethodCode>
							</xsl:for-each>
							<xsl:for-each select="$var613_PaymentDocument">
								<xsl:variable name="var615_RBOrganizationFeatures" select="$var642_cur/ns2:RBOrganizationFeatures"/>
								<xsl:variable name="var616_result">
									<xsl:for-each select="$var615_RBOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns1:RBIdentificationNumber)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:variable name="var617_resultof_any" select="boolean(string($var616_result))"/>
								<xsl:variable name="var618_result">
									<xsl:for-each select="$var615_RBOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:variable name="var619_resultof_any" select="boolean(string($var618_result))"/>
								<cacdo:PaymentDocDetails>
									<xsl:for-each select="ns2:DocumentModeCode">
										<csdo:DocKindCode>
											<xsl:attribute name="codeListId">2009</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</csdo:DocKindCode>
									</xsl:for-each>
									<xsl:for-each select="ns1:PrDocumentName">
										<csdo:DocName>
											<xsl:value-of select="string(.)"/>
										</csdo:DocName>
									</xsl:for-each>
									<xsl:for-each select="ns1:PrDocumentNumber">
										<csdo:DocId>
											<xsl:value-of select="string(.)"/>
										</csdo:DocId>
									</xsl:for-each>
									<xsl:for-each select="ns1:PrDocumentDate">
										<csdo:DocCreationDate>
											<xsl:value-of select="string(.)"/>
										</csdo:DocCreationDate>
									</xsl:for-each>
									<xsl:variable name="var630_result">
										<xsl:choose>
											<xsl:when test="string((string((string($var619_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:variable name="var620_result">
													<xsl:for-each select="$var615_RBOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:choose>
													<xsl:when test="string(boolean(string($var620_result))) != 'false'">
														<xsl:value-of select="true()"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var621_result">
															<xsl:for-each select="$var642_cur/ns2:RKOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:BIN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:value-of select="boolean(string($var621_result))"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var622_RKOrganizationFeatures" select="$var642_cur/ns2:RKOrganizationFeatures"/>
												<xsl:variable name="var623_result">
													<xsl:for-each select="$var622_RKOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:BIN)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:choose>
													<xsl:when test="string(boolean(string($var623_result))) != 'false'">
														<xsl:variable name="var624_result">
															<xsl:for-each select="$var622_RKOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:BIN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:choose>
															<xsl:when test="string(boolean(string($var624_result))) != 'false'">
																<xsl:value-of select="true()"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:variable name="var625_result">
																	<xsl:for-each select="$var615_RBOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:value-of select="boolean(string($var625_result))"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="false()"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:variable>
									<xsl:if test="string((string($var630_result) != 'false')) != 'false'">
										<csdo:TaxpayerId>
											<xsl:choose>
												<xsl:when test="string((string((string($var619_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:variable name="var626_result">
														<xsl:for-each select="$var615_RBOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:choose>
														<xsl:when test="string(boolean(string($var626_result))) != 'false'">
															<xsl:for-each select="$var615_RBOrganizationFeatures/ns1:UNP">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:for-each select="$var642_cur/ns2:RKOrganizationFeatures/ns1:BIN">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var627_RKOrganizationFeatures" select="$var642_cur/ns2:RKOrganizationFeatures"/>
													<xsl:variable name="var628_result">
														<xsl:for-each select="$var627_RKOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns1:BIN)) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:if test="string(boolean(string($var628_result))) != 'false'">
														<xsl:variable name="var629_result">
															<xsl:for-each select="$var627_RKOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:BIN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:choose>
															<xsl:when test="string(boolean(string($var629_result))) != 'false'">
																<xsl:for-each select="$var627_RKOrganizationFeatures/ns1:BIN">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:when>
															<xsl:otherwise>
																<xsl:for-each select="$var615_RBOrganizationFeatures/ns1:UNP">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:if>
												</xsl:otherwise>
											</xsl:choose>
										</csdo:TaxpayerId>
									</xsl:if>
									<xsl:variable name="var641_result">
										<xsl:choose>
											<xsl:when test="string((string((string($var617_resultof_any) != 'false')) != 'false')) != 'false'">
												<xsl:variable name="var631_result">
													<xsl:for-each select="$var615_RBOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:RBIdentificationNumber)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:choose>
													<xsl:when test="string(boolean(string($var631_result))) != 'false'">
														<xsl:value-of select="true()"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var632_result">
															<xsl:for-each select="$var642_cur/ns2:RKOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:value-of select="boolean(string($var632_result))"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var633_RKOrganizationFeatures" select="$var642_cur/ns2:RKOrganizationFeatures"/>
												<xsl:variable name="var634_result">
													<xsl:for-each select="$var633_RKOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:choose>
													<xsl:when test="string(boolean(string($var634_result))) != 'false'">
														<xsl:variable name="var635_result">
															<xsl:for-each select="$var633_RKOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:choose>
															<xsl:when test="string(boolean(string($var635_result))) != 'false'">
																<xsl:value-of select="true()"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:variable name="var636_result">
																	<xsl:for-each select="$var615_RBOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns1:RBIdentificationNumber)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:value-of select="boolean(string($var636_result))"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="false()"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:variable>
									<xsl:if test="string((string($var641_result) != 'false')) != 'false'">
										<casdo:PersonId>
											<xsl:choose>
												<xsl:when test="string((string((string($var617_resultof_any) != 'false')) != 'false')) != 'false'">
													<xsl:variable name="var637_result">
														<xsl:for-each select="$var615_RBOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns1:RBIdentificationNumber)) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:choose>
														<xsl:when test="string(boolean(string($var637_result))) != 'false'">
															<xsl:for-each select="$var615_RBOrganizationFeatures/ns1:RBIdentificationNumber">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:for-each select="$var642_cur/ns2:RKOrganizationFeatures/ns1:IIN">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var638_RKOrganizationFeatures" select="$var642_cur/ns2:RKOrganizationFeatures"/>
													<xsl:variable name="var639_result">
														<xsl:for-each select="$var638_RKOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:if test="string(boolean(string($var639_result))) != 'false'">
														<xsl:variable name="var640_result">
															<xsl:for-each select="$var638_RKOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:choose>
															<xsl:when test="string(boolean(string($var640_result))) != 'false'">
																<xsl:for-each select="$var638_RKOrganizationFeatures/ns1:IIN">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:when>
															<xsl:otherwise>
																<xsl:for-each select="$var615_RBOrganizationFeatures/ns1:RBIdentificationNumber">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:if>
												</xsl:otherwise>
											</xsl:choose>
										</casdo:PersonId>
									</xsl:if>
									<xsl:for-each select="../ns2:UITN">
										<casdo:CAUniqueCustomsNumberId>
											<xsl:for-each select="ns4:CountryCode">
												<xsl:attribute name="countryCode"><xsl:value-of select="string(.)"/></xsl:attribute>
											</xsl:for-each>
											<xsl:value-of select="string(ns4:UITNCode)"/>
										</casdo:CAUniqueCustomsNumberId>
									</xsl:for-each>
									<xsl:for-each select="../ns2:IdentityCard">
										<xsl:variable name="var645_1_CountryCode" select="ns4:CountryCode"/>
										<xsl:variable name="var646_1_IdentityCardName" select="ns4:IdentityCardName"/>
										<xsl:variable name="var647_1_DocArchIdDetails" select="ns3:DocArchIdDetails"/>
										<xsl:variable name="var648_1_resultof_exists" select="boolean($var646_1_IdentityCardName)"/>
										<ccdo:IdentityDocV3Details>
											<csdo:UnifiedCountryCode>
												<xsl:attribute name="codeListId">2021</xsl:attribute>
												<xsl:choose>
													<xsl:when test="string(boolean($var645_1_CountryCode)) != 'false'">
														<xsl:for-each select="$var645_1_CountryCode">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="'RU'"/>
													</xsl:otherwise>
												</xsl:choose>
											</csdo:UnifiedCountryCode>
											<xsl:for-each select="ns4:IdentityCardCode">
												<csdo:IdentityDocKindCode>
													<xsl:value-of select="string(.)"/>
												</csdo:IdentityDocKindCode>
											</xsl:for-each>
											<xsl:if test="string(((string($var648_1_resultof_exists) != 'false') or boolean(ns4:FullIdentityCardName))) != 'false'">
												<csdo:DocKindName>
													<xsl:choose>
														<xsl:when test="string((string($var648_1_resultof_exists) != 'false')) != 'false'">
															<xsl:for-each select="$var646_1_IdentityCardName">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var649_FullIdentityCardName" select="ns4:FullIdentityCardName"/>
															<xsl:if test="string(boolean($var649_FullIdentityCardName)) != 'false'">
																<xsl:for-each select="$var649_FullIdentityCardName">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:if>
														</xsl:otherwise>
													</xsl:choose>
												</csdo:DocKindName>
											</xsl:if>
											<xsl:for-each select="ns4:IdentityCardSeries">
												<csdo:DocSeriesId>
													<xsl:value-of select="string(.)"/>
												</csdo:DocSeriesId>
											</xsl:for-each>
											<xsl:for-each select="ns4:IdentityCardNumber">
												<csdo:DocId>
													<xsl:value-of select="string(.)"/>
												</csdo:DocId>
											</xsl:for-each>
											<xsl:for-each select="ns4:IdentityCardDate">
												<csdo:DocCreationDate>
													<xsl:value-of select="string(.)"/>
												</csdo:DocCreationDate>
											</xsl:for-each>
											<xsl:for-each select="ns4:DocValidityDate">
												<csdo:DocValidityDate>
													<xsl:value-of select="string(.)"/>
												</csdo:DocValidityDate>
											</xsl:for-each>
											<xsl:for-each select="ns4:AuthorityId">
												<csdo:AuthorityId>
													<xsl:value-of select="string(.)"/>
												</csdo:AuthorityId>
											</xsl:for-each>
											<xsl:for-each select="ns4:OrganizationName">
												<csdo:AuthorityName>
													<xsl:value-of select="string(.)"/>
												</csdo:AuthorityName>
											</xsl:for-each>
										</ccdo:IdentityDocV3Details>
									</xsl:for-each>
								</cacdo:PaymentDocDetails>
							</xsl:for-each>
							<xsl:for-each select="$var613_PaymentDocument/ns2:PaymentDate">
								<casdo:PaymentDate>
									<xsl:value-of select="string(.)"/>
								</casdo:PaymentDate>
							</xsl:for-each>
						</cacdo:FactPaymentDetails>
					</xsl:for-each>
					<xsl:for-each select="$var98_ESADoutCUPayments/ns2:CUDelayPayments">
						<cacdo:DefferedPaymentDetails>
							<casdo:CustomsTaxModeCode>
								<xsl:attribute name="codeListId">2010</xsl:attribute>
								<xsl:value-of select="string(ns0:PaymentModeCode)"/>
							</casdo:CustomsTaxModeCode>
							<xsl:for-each select="ns0:EndDate">
								<csdo:EndDate>
									<xsl:value-of select="string(.)"/>
								</csdo:EndDate>
							</xsl:for-each>
							<xsl:for-each select="ns0:PaymentSheduleDetails">
								<cacdo:PaymentSheduleDetails>
									<csdo:ObjectOrdinal>
										<xsl:value-of select="string(number(string(ns0:ObjectOrdinal)))"/>
									</csdo:ObjectOrdinal>
									<csdo:EndDate>
										<xsl:value-of select="string(ns0:EndDate)"/>
									</csdo:EndDate>
								</cacdo:PaymentSheduleDetails>
							</xsl:for-each>
						</cacdo:DefferedPaymentDetails>
					</xsl:for-each>
					<xsl:for-each select="$var94_ESADoutCUGoodsShipment/ns2:Guarantee">
						<cacdo:PaymentGuaranteeDetails>
							<casdo:PaymentGuaranteeMethodCode>
								<xsl:attribute name="codeListId">2018</xsl:attribute>
								<xsl:value-of select="string(ns0:PaymentWayCode)"/>
							</casdo:PaymentGuaranteeMethodCode>
							<casdo:GuaranteeAmount>
								<xsl:attribute name="currencyCode">RUB</xsl:attribute>
								<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
								<xsl:value-of select="string(number(string(ns0:Amount)))"/>
							</casdo:GuaranteeAmount>
							<xsl:for-each select="ns0:GuaranteeDocDetails">
								<cacdo:GuaranteeDocDetails>
									<xsl:for-each select="ns0:DocKindCode">
										<csdo:DocKindCode>
											<xsl:attribute name="codeListId">2009</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</csdo:DocKindCode>
									</xsl:for-each>
									<xsl:for-each select="ns1:PrDocumentName">
										<csdo:DocName>
											<xsl:value-of select="string(.)"/>
										</csdo:DocName>
									</xsl:for-each>
									<xsl:for-each select="ns1:PrDocumentNumber">
										<csdo:DocId>
											<xsl:value-of select="string(.)"/>
										</csdo:DocId>
									</xsl:for-each>
									<xsl:for-each select="ns1:PrDocumentDate">
										<csdo:DocCreationDate>
											<xsl:value-of select="string(.)"/>
										</csdo:DocCreationDate>
									</xsl:for-each>
									<xsl:for-each select="ns0:DocStartDate">
										<csdo:DocStartDate>
											<xsl:value-of select="string(.)"/>
										</csdo:DocStartDate>
									</xsl:for-each>
									<xsl:for-each select="ns0:DocValidityDate">
										<csdo:DocValidityDate>
											<xsl:value-of select="string(.)"/>
										</csdo:DocValidityDate>
									</xsl:for-each>
								</cacdo:GuaranteeDocDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:UNP">
								<csdo:TaxpayerId>
									<xsl:value-of select="string(.)"/>
								</csdo:TaxpayerId>
							</xsl:for-each>
							<xsl:for-each select="ns0:BIC">
								<csdo:BankId>
									<xsl:value-of select="string(.)"/>
								</csdo:BankId>
							</xsl:for-each>
						</cacdo:PaymentGuaranteeDetails>
					</xsl:for-each>
					<xsl:for-each select="$var94_ESADoutCUGoodsShipment/ns2:TDGuarantee">
						<cacdo:TransitGuaranteeDetails>
							<casdo:TransitGuaranteeMeasureCode>
								<xsl:attribute name="codeListId">2017</xsl:attribute>
								<xsl:value-of select="string(ns0:MeasureCode)"/>
							</casdo:TransitGuaranteeMeasureCode>
							<xsl:for-each select="ns0:GuaranteeAmount">
								<casdo:GuaranteeAmount>
									<xsl:attribute name="currencyCode">BYR</xsl:attribute>
									<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
									<xsl:value-of select="string(number(string(.)))"/>
								</casdo:GuaranteeAmount>
							</xsl:for-each>
							<xsl:for-each select="ns0:GuaranteeCertificateIdDetails">
								<cacdo:GuaranteeCertificateIdDetails>
									<csdo:CustomsOfficeCode>
										<xsl:value-of select="string(ns1:CustomsCode)"/>
									</csdo:CustomsOfficeCode>
									<csdo:DocCreationDate>
										<xsl:value-of select="string(ns1:RegistrationDate)"/>
									</csdo:DocCreationDate>
									<casdo:CustomsDocumentId>
										<xsl:value-of select="string(ns1:GTDNumber)"/>
									</casdo:CustomsDocumentId>
								</cacdo:GuaranteeCertificateIdDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:TransitGuaranteeDocDetails">
								<cacdo:TransitGuaranteeDocDetails>
									<xsl:for-each select="ns0:DocKindCode">
										<csdo:DocKindCode>
											<xsl:attribute name="codeListId">2009</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</csdo:DocKindCode>
									</xsl:for-each>
									<xsl:for-each select="ns1:PrDocumentName">
										<csdo:DocName>
											<xsl:value-of select="string(.)"/>
										</csdo:DocName>
									</xsl:for-each>
									<xsl:for-each select="ns1:PrDocumentNumber">
										<csdo:DocId>
											<xsl:value-of select="string(.)"/>
										</csdo:DocId>
									</xsl:for-each>
									<xsl:for-each select="ns1:PrDocumentDate">
										<csdo:DocCreationDate>
											<xsl:value-of select="string(.)"/>
										</csdo:DocCreationDate>
									</xsl:for-each>
									<xsl:for-each select="ns0:DocStartDate">
										<csdo:DocStartDate>
											<xsl:value-of select="string(.)"/>
										</csdo:DocStartDate>
									</xsl:for-each>
									<xsl:for-each select="ns0:DocValidityDate">
										<csdo:DocValidityDate>
											<xsl:value-of select="string(.)"/>
										</csdo:DocValidityDate>
									</xsl:for-each>
								</cacdo:TransitGuaranteeDocDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:NationalGuaranteeCode">
								<casdo:NationalGuaranteeCode>
									<xsl:value-of select="string(.)"/>
								</casdo:NationalGuaranteeCode>
							</xsl:for-each>
							<xsl:for-each select="ns0:NonGuaranteeCountryCode">
								<casdo:NonGuaranteeCountryCode>
									<xsl:attribute name="codeListId">2021</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</casdo:NonGuaranteeCountryCode>
							</xsl:for-each>
							<xsl:for-each select="ns0:RegisterDocumentIdDetails">
								<cacdo:RegisterDocumentIdDetails>
									<xsl:for-each select="ns0:CountryA2Code">
										<csdo:UnifiedCountryCode>
											<xsl:attribute name="codeListId">2021</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</csdo:UnifiedCountryCode>
									</xsl:for-each>
									<casdo:RegistrationNumberId>
										<xsl:value-of select="substring(string(ns0:DocId), '1', '25')"/>
									</casdo:RegistrationNumberId>
									<xsl:for-each select="ns0:ReregistrationCode">
										<casdo:ReregistrationCode>
											<xsl:value-of select="string(.)"/>
										</casdo:ReregistrationCode>
									</xsl:for-each>
									<xsl:for-each select="ns0:AEORegistryKindCode">
										<casdo:AEORegistryKindCode>
											<xsl:value-of select="string(.)"/>
										</casdo:AEORegistryKindCode>
									</xsl:for-each>
								</cacdo:RegisterDocumentIdDetails>
							</xsl:for-each>
							<xsl:for-each select="ns0:GuaranteeName">
								<csdo:SubjectBriefName>
									<xsl:value-of select="substring(string(.), '1', '120')"/>
								</csdo:SubjectBriefName>
							</xsl:for-each>
							<xsl:for-each select="ns0:UNP">
								<csdo:TaxpayerId>
									<xsl:value-of select="string(.)"/>
								</csdo:TaxpayerId>
							</xsl:for-each>
							<xsl:for-each select="ns0:BIC">
								<csdo:BankId>
									<xsl:value-of select="string(.)"/>
								</csdo:BankId>
							</xsl:for-each>
							<xsl:for-each select="ns0:GuaranteeTD">
								<xsl:variable name="var647_AddGuaranteeDate" select="ns0:AddGuaranteeDate"/>
								<xsl:variable name="var648_AddGuaranteeDocName" select="ns0:AddGuaranteeDocName"/>
								<xsl:variable name="var649_GuaranteeDate" select="ns0:GuaranteeDate"/>
								<xsl:variable name="var650_GeneralDocName" select="ns0:GeneralDocName"/>
								<xsl:variable name="var651_GeneralDate" select="ns0:GeneralDate"/>
								<xsl:variable name="var652_GuaranteeDocName" select="ns0:GuaranteeDocName"/>
								<xsl:variable name="var653_AddGuaranteeKindCode" select="ns0:AddGuaranteeKindCode"/>
								<xsl:variable name="var654_AddGuaranteeNumber" select="ns0:AddGuaranteeNumber"/>
								<xsl:variable name="var655_GuaranteeKindCode" select="ns0:GuaranteeKindCode"/>
								<xsl:variable name="var656_GeneralNumber" select="ns0:GeneralNumber"/>
								<xsl:variable name="var657_GeneralKindCode" select="ns0:GeneralKindCode"/>
								<xsl:variable name="var658_GuaranteeNumber" select="ns0:GuaranteeNumber"/>
								<cacdo:SuretyDetails>
									<xsl:if test="string((((boolean($var650_GeneralDocName) or boolean($var656_GeneralNumber)) or boolean($var651_GeneralDate)) or boolean($var657_GeneralKindCode))) != 'false'">
										<cacdo:SuretyMainContractDetails>
											<xsl:for-each select="$var657_GeneralKindCode">
												<csdo:DocKindCode>
													<xsl:attribute name="codeListId">2009</xsl:attribute>
													<xsl:value-of select="string(.)"/>
												</csdo:DocKindCode>
											</xsl:for-each>
											<xsl:for-each select="$var650_GeneralDocName">
												<csdo:DocName>
													<xsl:value-of select="string(.)"/>
												</csdo:DocName>
											</xsl:for-each>
											<xsl:for-each select="$var656_GeneralNumber">
												<csdo:DocId>
													<xsl:value-of select="string(.)"/>
												</csdo:DocId>
											</xsl:for-each>
											<xsl:for-each select="$var651_GeneralDate">
												<csdo:DocCreationDate>
													<xsl:value-of select="string(.)"/>
												</csdo:DocCreationDate>
											</xsl:for-each>
										</cacdo:SuretyMainContractDetails>
									</xsl:if>
									<xsl:if test="string((((boolean($var652_GuaranteeDocName) or boolean($var658_GuaranteeNumber)) or boolean($var649_GuaranteeDate)) or boolean($var655_GuaranteeKindCode))) != 'false'">
										<cacdo:SuretyContractDetails>
											<xsl:for-each select="$var655_GuaranteeKindCode">
												<csdo:DocKindCode>
													<xsl:attribute name="codeListId">2009</xsl:attribute>
													<xsl:value-of select="string(.)"/>
												</csdo:DocKindCode>
											</xsl:for-each>
											<xsl:for-each select="$var652_GuaranteeDocName">
												<csdo:DocName>
													<xsl:value-of select="string(.)"/>
												</csdo:DocName>
											</xsl:for-each>
											<xsl:for-each select="$var658_GuaranteeNumber">
												<csdo:DocId>
													<xsl:value-of select="string(.)"/>
												</csdo:DocId>
											</xsl:for-each>
											<xsl:for-each select="$var649_GuaranteeDate">
												<csdo:DocCreationDate>
													<xsl:value-of select="string(.)"/>
												</csdo:DocCreationDate>
											</xsl:for-each>
										</cacdo:SuretyContractDetails>
									</xsl:if>
									<xsl:if test="string((((boolean($var648_AddGuaranteeDocName) or boolean($var654_AddGuaranteeNumber)) or boolean($var647_AddGuaranteeDate)) or boolean($var653_AddGuaranteeKindCode))) != 'false'">
										<cacdo:AddSuretyContractDetails>
											<xsl:for-each select="$var653_AddGuaranteeKindCode">
												<csdo:DocKindCode>
													<xsl:attribute name="codeListId">2009</xsl:attribute>
													<xsl:value-of select="string(.)"/>
												</csdo:DocKindCode>
											</xsl:for-each>
											<xsl:for-each select="$var648_AddGuaranteeDocName">
												<csdo:DocName>
													<xsl:value-of select="string(.)"/>
												</csdo:DocName>
											</xsl:for-each>
											<xsl:for-each select="$var654_AddGuaranteeNumber">
												<csdo:DocId>
													<xsl:value-of select="string(.)"/>
												</csdo:DocId>
											</xsl:for-each>
											<xsl:for-each select="$var647_AddGuaranteeDate">
												<csdo:DocCreationDate>
													<xsl:value-of select="string(.)"/>
												</csdo:DocCreationDate>
											</xsl:for-each>
										</cacdo:AddSuretyContractDetails>
									</xsl:if>
								</cacdo:SuretyDetails>
							</xsl:for-each>
							<xsl:for-each select="ns3:GuaranteeAddress">
								<ccdo:SubjectAddressDetails>
									<xsl:for-each select="ns4:AddressKindCode">
										<csdo:AddressKindCode>
											<xsl:value-of select="string(.)"/>
										</csdo:AddressKindCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:CountryCode">
										<csdo:UnifiedCountryCode>
											<xsl:attribute name="codeListId">2021</xsl:attribute>
											<xsl:value-of select="string(.)"/>
										</csdo:UnifiedCountryCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:TerritoryCode">
										<csdo:TerritoryCode>
											<xsl:value-of select="string(.)"/>
										</csdo:TerritoryCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:Region">
										<csdo:RegionName>
											<xsl:value-of select="string(.)"/>
										</csdo:RegionName>
									</xsl:for-each>
									<xsl:for-each select="ns4:District">
										<csdo:DistrictName>
											<xsl:value-of select="string(.)"/>
										</csdo:DistrictName>
									</xsl:for-each>
									<xsl:for-each select="ns4:Town">
										<csdo:CityName>
											<xsl:value-of select="string(.)"/>
										</csdo:CityName>
									</xsl:for-each>
									<xsl:for-each select="ns4:City">
										<csdo:SettlementName>
											<xsl:value-of select="string(.)"/>
										</csdo:SettlementName>
									</xsl:for-each>
									<xsl:for-each select="ns4:StreetHouse">
										<csdo:StreetName>
											<xsl:value-of select="string(.)"/>
										</csdo:StreetName>
									</xsl:for-each>
									<xsl:for-each select="ns4:House">
										<csdo:BuildingNumberId>
											<xsl:value-of select="string(.)"/>
										</csdo:BuildingNumberId>
									</xsl:for-each>
									<xsl:for-each select="ns4:Room">
										<csdo:RoomNumberId>
											<xsl:value-of select="string(.)"/>
										</csdo:RoomNumberId>
									</xsl:for-each>
									<xsl:for-each select="ns4:PostalCode">
										<xsl:variable name="var659_resultof_cast" select="string(.)"/>
										<csdo:PostCode>
											<xsl:choose>
												<xsl:when test="string(($var659_resultof_cast = '.')) != 'false'">
													<xsl:value-of select="'000'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="$var659_resultof_cast"/>
												</xsl:otherwise>
											</xsl:choose>
										</csdo:PostCode>
									</xsl:for-each>
									<xsl:for-each select="ns4:PostOfficeBoxId">
										<csdo:PostOfficeBoxId>
											<xsl:value-of select="string(.)"/>
										</csdo:PostOfficeBoxId>
									</xsl:for-each>
								</ccdo:SubjectAddressDetails>
							</xsl:for-each>
						</cacdo:TransitGuaranteeDetails>
					</xsl:for-each>
				</cacdo:GDGoodsShipmentDetails>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU/ns2:ESADout_CUGoodsShipment/ns2:ESADout_CUCarrier">
				<xsl:variable name="var660_RFOrganizationFeatures" select="ns1:RFOrganizationFeatures"/>
				<xsl:variable name="var661_CommunicationDetails" select="ns4:CommunicationDetails"/>
				<xsl:variable name="var662_result">
					<xsl:for-each select="$var660_RFOrganizationFeatures">
						<xsl:choose>
							<xsl:when test="string(boolean(ns1:KPP)) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:variable name="var663_resultof_any" select="boolean(string($var662_result))"/>
				<xsl:variable name="var664_result">
					<xsl:for-each select="$var660_RFOrganizationFeatures">
						<xsl:choose>
							<xsl:when test="string(boolean(ns1:OGRN)) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:variable name="var665_resultof_any" select="boolean(string($var664_result))"/>
				<xsl:variable name="var666_result">
					<xsl:for-each select="$var660_RFOrganizationFeatures">
						<xsl:choose>
							<xsl:when test="string(boolean(ns1:INN)) != 'false'">
								<xsl:value-of select="'1'"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="''"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:for-each>
				</xsl:variable>
				<xsl:variable name="var667_resultof_any" select="boolean(string($var666_result))"/>
				<!--cacdo:CarrierDetails>
					<xsl:for-each select="ns4:CountryA2Code">
						<csdo:UnifiedCountryCode>
							<xsl:attribute name="codeListId">2021</xsl:attribute>
							<xsl:value-of select="string(.)"/>
						</csdo:UnifiedCountryCode>
					</xsl:for-each>
					<xsl:for-each select="ns1:OrganizationName">
						<csdo:SubjectName>
							<xsl:value-of select="string(.)"/>
						</csdo:SubjectName>
					</xsl:for-each>
					<xsl:for-each select="ns1:ShortName">
						<csdo:SubjectBriefName>
							<xsl:value-of select="string(.)"/>
						</csdo:SubjectBriefName>
					</xsl:for-each>
					<xsl:for-each select="ns4:BusinessEntityTypeCode">
						<xsl:variable name="var668_CodeListId" select="ns4:CodeListId"/>
						<csdo:BusinessEntityTypeCode>
							<xsl:attribute name="codeListId"><xsl:choose><xsl:when test="string(boolean($var668_CodeListId)) != 'false'"><xsl:for-each select="$var668_CodeListId"><xsl:value-of select="string(.)"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="'0'"/></xsl:otherwise></xsl:choose></xsl:attribute>
							<xsl:value-of select="string(ns4:UnifiedCode)"/>
						</csdo:BusinessEntityTypeCode>
					</xsl:for-each>
					<xsl:for-each select="ns4:BusinessEntityTypeName">
						<csdo:BusinessEntityTypeName>
							<xsl:value-of select="string(.)"/>
						</csdo:BusinessEntityTypeName>
					</xsl:for-each>
					<xsl:variable name="var678_result">
						<xsl:choose>
							<xsl:when test="string((string((string($var665_resultof_any) != 'false')) != 'false')) != 'false'">
								<xsl:variable name="var669_result">
									<xsl:for-each select="$var660_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns1:OGRN)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:value-of select="boolean(string($var669_result))"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:variable name="var670_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
								<xsl:variable name="var671_result">
									<xsl:for-each select="$var670_KGOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:choose>
									<xsl:when test="string(boolean(string($var671_result))) != 'false'">
										<xsl:variable name="var672_result">
											<xsl:for-each select="$var670_KGOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var672_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="false()"/>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:variable>
					<xsl:if test="string((string($var678_result) != 'false')) != 'false'">
						<xsl:variable name="var675_val">
							<xsl:choose>
								<xsl:when test="string((string((string($var665_resultof_any) != 'false')) != 'false')) != 'false'">
									<xsl:for-each select="$var660_RFOrganizationFeatures/ns1:OGRN">
										<xsl:value-of select="string(.)"/>
									</xsl:for-each>
								</xsl:when>
								<xsl:otherwise>
									<xsl:variable name="var673_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
									<xsl:variable name="var674_result">
										<xsl:for-each select="$var673_KGOrganizationFeatures">
											<xsl:choose>
												<xsl:when test="string(boolean(ns1:KGOKPO)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:for-each>
									</xsl:variable>
									<xsl:if test="string(boolean(string($var674_result))) != 'false'">
										<xsl:for-each select="$var673_KGOrganizationFeatures/ns1:KGOKPO">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:if>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:variable>
						<xsl:variable name="var676_" select="string(string-length(string($var675_val)))"/>
						<xsl:variable name="var677_resultof_equal" select="($var676_ = '13')"/>
						<csdo:BusinessEntityId>
							<xsl:if test="string(((string($var677_resultof_equal) != 'false') or (($var676_ = '15') or ($var676_ = '8')))) != 'false'">
								<xsl:attribute name="kindId"><xsl:choose><xsl:when test="string((string($var677_resultof_equal) != 'false')) != 'false'"><xsl:value-of select="'1'"/></xsl:when><xsl:when test="string(($var676_ = '15')) != 'false'"><xsl:value-of select="'2'"/></xsl:when><xsl:otherwise><xsl:if test="string(($var676_ = '8')) != 'false'"><xsl:value-of select="'6'"/></xsl:if></xsl:otherwise></xsl:choose></xsl:attribute>
							</xsl:if>
							<xsl:value-of select="string($var675_val)"/>
						</csdo:BusinessEntityId>
					</xsl:if>
					<xsl:for-each select="ns4:UITN">
						<casdo:CAUniqueCustomsNumberId>
							<xsl:for-each select="ns4:CountryCode">
								<xsl:attribute name="countryCode"><xsl:value-of select="string(.)"/></xsl:attribute>
							</xsl:for-each>
							<xsl:value-of select="string(ns4:UITNCode)"/>
						</casdo:CAUniqueCustomsNumberId>
					</xsl:for-each>
					<xsl:variable name="var700_result">
						<xsl:choose>
							<xsl:when test="string((string((string($var667_resultof_any) != 'false')) != 'false')) != 'false'">
								<xsl:variable name="var679_result">
									<xsl:for-each select="$var660_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns1:INN)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:value-of select="boolean(string($var679_result))"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:variable name="var680_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
								<xsl:variable name="var681_result">
									<xsl:for-each select="$var680_RKOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:choose>
									<xsl:when test="string(boolean(string($var681_result))) != 'false'">
										<xsl:variable name="var682_result">
											<xsl:for-each select="$var680_RKOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:BIN)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:value-of select="boolean(string($var682_result))"/>
									</xsl:when>
									<xsl:otherwise>
										<xsl:variable name="var683_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
										<xsl:variable name="var684_result">
											<xsl:for-each select="$var683_RBOrganizationFeatures">
												<xsl:choose>
													<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
														<xsl:value-of select="'1'"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:value-of select="''"/>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:for-each>
										</xsl:variable>
										<xsl:choose>
											<xsl:when test="string(boolean(string($var684_result))) != 'false'">
												<xsl:variable name="var685_result">
													<xsl:for-each select="$var683_RBOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:value-of select="boolean(string($var685_result))"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:variable name="var686_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
												<xsl:variable name="var687_result">
													<xsl:for-each select="$var686_RAOrganizationFeatures">
														<xsl:choose>
															<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																<xsl:value-of select="'1'"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="''"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:for-each>
												</xsl:variable>
												<xsl:choose>
													<xsl:when test="string(boolean(string($var687_result))) != 'false'">
														<xsl:variable name="var688_result">
															<xsl:for-each select="$var686_RAOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:value-of select="boolean(string($var688_result))"/>
													</xsl:when>
													<xsl:otherwise>
														<xsl:variable name="var689_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
														<xsl:variable name="var690_result">
															<xsl:for-each select="$var689_KGOrganizationFeatures">
																<xsl:choose>
																	<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																		<xsl:value-of select="'1'"/>
																	</xsl:when>
																	<xsl:otherwise>
																		<xsl:value-of select="''"/>
																	</xsl:otherwise>
																</xsl:choose>
															</xsl:for-each>
														</xsl:variable>
														<xsl:choose>
															<xsl:when test="string(boolean(string($var690_result))) != 'false'">
																<xsl:variable name="var691_result">
																	<xsl:for-each select="$var689_KGOrganizationFeatures">
																		<xsl:choose>
																			<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																				<xsl:value-of select="'1'"/>
																			</xsl:when>
																			<xsl:otherwise>
																				<xsl:value-of select="''"/>
																			</xsl:otherwise>
																		</xsl:choose>
																	</xsl:for-each>
																</xsl:variable>
																<xsl:value-of select="boolean(string($var691_result))"/>
															</xsl:when>
															<xsl:otherwise>
																<xsl:value-of select="false()"/>
															</xsl:otherwise>
														</xsl:choose>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:variable>
					<xsl:if test="string((string($var700_result) != 'false')) != 'false'">
						<csdo:TaxpayerId>
							<xsl:choose>
								<xsl:when test="string((string((string($var667_resultof_any) != 'false')) != 'false')) != 'false'">
									<xsl:for-each select="$var660_RFOrganizationFeatures/ns1:INN">
										<xsl:value-of select="string(.)"/>
									</xsl:for-each>
								</xsl:when>
								<xsl:otherwise>
									<xsl:variable name="var692_RKOrganizationFeatures" select="ns1:RKOrganizationFeatures"/>
									<xsl:variable name="var693_result">
										<xsl:for-each select="$var692_RKOrganizationFeatures">
											<xsl:choose>
												<xsl:when test="string(boolean(ns1:IIN)) != 'false'">
													<xsl:value-of select="'1'"/>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="''"/>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:for-each>
									</xsl:variable>
									<xsl:choose>
										<xsl:when test="string(boolean(string($var693_result))) != 'false'">
											<xsl:for-each select="$var692_RKOrganizationFeatures/ns1:BIN">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var694_RBOrganizationFeatures" select="ns1:RBOrganizationFeatures"/>
											<xsl:variable name="var695_result">
												<xsl:for-each select="$var694_RBOrganizationFeatures">
													<xsl:choose>
														<xsl:when test="string(boolean(ns1:UNP)) != 'false'">
															<xsl:value-of select="'1'"/>
														</xsl:when>
														<xsl:otherwise>
															<xsl:value-of select="''"/>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:for-each>
											</xsl:variable>
											<xsl:choose>
												<xsl:when test="string(boolean(string($var695_result))) != 'false'">
													<xsl:for-each select="$var694_RBOrganizationFeatures/ns1:UNP">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var696_RAOrganizationFeatures" select="ns1:RAOrganizationFeatures"/>
													<xsl:variable name="var697_result">
														<xsl:for-each select="$var696_RAOrganizationFeatures">
															<xsl:choose>
																<xsl:when test="string(boolean(ns1:UNN)) != 'false'">
																	<xsl:value-of select="'1'"/>
																</xsl:when>
																<xsl:otherwise>
																	<xsl:value-of select="''"/>
																</xsl:otherwise>
															</xsl:choose>
														</xsl:for-each>
													</xsl:variable>
													<xsl:choose>
														<xsl:when test="string(boolean(string($var697_result))) != 'false'">
															<xsl:for-each select="$var696_RAOrganizationFeatures/ns1:UNN">
																<xsl:value-of select="string(.)"/>
															</xsl:for-each>
														</xsl:when>
														<xsl:otherwise>
															<xsl:variable name="var698_KGOrganizationFeatures" select="ns1:KGOrganizationFeatures"/>
															<xsl:variable name="var699_result">
																<xsl:for-each select="$var698_KGOrganizationFeatures">
																	<xsl:choose>
																		<xsl:when test="string(boolean(ns1:KGINN)) != 'false'">
																			<xsl:value-of select="'1'"/>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:value-of select="''"/>
																		</xsl:otherwise>
																	</xsl:choose>
																</xsl:for-each>
															</xsl:variable>
															<xsl:if test="string(boolean(string($var699_result))) != 'false'">
																<xsl:for-each select="$var698_KGOrganizationFeatures/ns1:KGINN">
																	<xsl:value-of select="string(.)"/>
																</xsl:for-each>
															</xsl:if>
														</xsl:otherwise>
													</xsl:choose>
												</xsl:otherwise>
											</xsl:choose>
										</xsl:otherwise>
									</xsl:choose>
								</xsl:otherwise>
							</xsl:choose>
						</csdo:TaxpayerId>
					</xsl:if>
					<xsl:variable name="var702_result">
						<xsl:choose>
							<xsl:when test="string((string((string($var663_resultof_any) != 'false')) != 'false')) != 'false'">
								<xsl:variable name="var701_result">
									<xsl:for-each select="$var660_RFOrganizationFeatures">
										<xsl:choose>
											<xsl:when test="string(boolean(ns1:KPP)) != 'false'">
												<xsl:value-of select="'1'"/>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="''"/>
											</xsl:otherwise>
										</xsl:choose>
									</xsl:for-each>
								</xsl:variable>
								<xsl:value-of select="boolean(string($var701_result))"/>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="false()"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:variable>
					<xsl:if test="string((string($var702_result) != 'false')) != 'false'">
						<csdo:TaxRegistrationReasonCode>
							<xsl:if test="string((string((string($var663_resultof_any) != 'false')) != 'false')) != 'false'">
								<xsl:for-each select="$var660_RFOrganizationFeatures/ns1:KPP">
									<xsl:value-of select="string(.)"/>
								</xsl:for-each>
							</xsl:if>
						</csdo:TaxRegistrationReasonCode>
					</xsl:if>
					<xsl:for-each select="ns4:PersonId">
						<casdo:PersonId>
							<xsl:value-of select="string(.)"/>
						</casdo:PersonId>
					</xsl:for-each>
					<xsl:for-each select="ns4:IdentityCard">
						<xsl:variable name="var703_CountryCode" select="ns4:CountryCode"/>
						<xsl:variable name="var704_IdentityCardName" select="ns4:IdentityCardName"/>
						<xsl:variable name="var705_resultof_exists" select="boolean($var704_IdentityCardName)"/>
						<ccdo:IdentityDocV3Details>
							<csdo:UnifiedCountryCode>
								<xsl:attribute name="codeListId">2021</xsl:attribute>
								<xsl:choose>
									<xsl:when test="string(boolean($var703_CountryCode)) != 'false'">
										<xsl:for-each select="$var703_CountryCode">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="'AA'"/>
									</xsl:otherwise>
								</xsl:choose>
							</csdo:UnifiedCountryCode>
							<xsl:for-each select="ns4:IdentityCardCode">
								<xsl:variable name="var_lenght_code_identify" select="string(.)"/>
								<csdo:IdentityDocKindCode>
									<xsl:if test="string((string(string-length($var_lenght_code_identify)) = '7')) != 'false'"/>
									<xsl:value-of select="$var_lenght_code_identify"/>
								</csdo:IdentityDocKindCode>
							</xsl:for-each>
							<xsl:if test="string(((string($var705_resultof_exists) != 'false') or boolean(ns4:FullIdentityCardName))) != 'false'">
								<csdo:DocKindName>
									<xsl:choose>
										<xsl:when test="string((string($var705_resultof_exists) != 'false')) != 'false'">
											<xsl:for-each select="$var704_IdentityCardName">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var706_FullIdentityCardName" select="ns4:FullIdentityCardName"/>
											<xsl:if test="string(boolean($var706_FullIdentityCardName)) != 'false'">
												<xsl:for-each select="$var706_FullIdentityCardName">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:if>
										</xsl:otherwise>
									</xsl:choose>
								</csdo:DocKindName>
							</xsl:if>
							<xsl:for-each select="ns4:IdentityCardSeries">
								<csdo:DocSeriesId>
									<xsl:value-of select="string(.)"/>
								</csdo:DocSeriesId>
							</xsl:for-each>
							<xsl:for-each select="ns4:IdentityCardNumber">
								<csdo:DocId>
									<xsl:value-of select="string(.)"/>
								</csdo:DocId>
							</xsl:for-each>
							<xsl:for-each select="ns4:IdentityCardDate">
								<csdo:DocCreationDate>
									<xsl:value-of select="string(.)"/>
								</csdo:DocCreationDate>
							</xsl:for-each>
							<xsl:for-each select="ns4:DocValidityDate">
								<csdo:DocValidityDate>
									<xsl:value-of select="string(.)"/>
								</csdo:DocValidityDate>
							</xsl:for-each>
							<xsl:for-each select="ns4:AuthorityId">
								<csdo:AuthorityId>
									<xsl:value-of select="string(.)"/>
								</csdo:AuthorityId>
							</xsl:for-each>
							<xsl:for-each select="ns4:OrganizationName">
								<csdo:AuthorityName>
									<xsl:value-of select="string(.)"/>
								</csdo:AuthorityName>
							</xsl:for-each>
						</ccdo:IdentityDocV3Details>
					</xsl:for-each>
					<xsl:for-each select="ns4:SubjectAddressDetails">
						<ccdo:SubjectAddressDetails>
							<xsl:for-each select="ns4:AddressKindCode">
								<csdo:AddressKindCode>
									<xsl:value-of select="string(.)"/>
								</csdo:AddressKindCode>
							</xsl:for-each>
							<xsl:for-each select="ns4:CountryCode">
								<csdo:UnifiedCountryCode>
									<xsl:attribute name="codeListId">2021</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</csdo:UnifiedCountryCode>
							</xsl:for-each>
							<xsl:for-each select="ns4:TerritoryCode">
								<csdo:TerritoryCode>
									<xsl:value-of select="string(.)"/>
								</csdo:TerritoryCode>
							</xsl:for-each>
							<xsl:for-each select="ns4:Region">
								<csdo:RegionName>
									<xsl:value-of select="string(.)"/>
								</csdo:RegionName>
							</xsl:for-each>
							<xsl:for-each select="ns4:District">
								<csdo:DistrictName>
									<xsl:value-of select="string(.)"/>
								</csdo:DistrictName>
							</xsl:for-each>
							<xsl:for-each select="ns4:Town">
								<csdo:CityName>
									<xsl:value-of select="string(.)"/>
								</csdo:CityName>
							</xsl:for-each>
							<xsl:for-each select="ns4:City">
								<csdo:SettlementName>
									<xsl:value-of select="string(.)"/>
								</csdo:SettlementName>
							</xsl:for-each>
							<xsl:for-each select="ns4:StreetHouse">
								<csdo:StreetName>
									<xsl:value-of select="string(.)"/>
								</csdo:StreetName>
							</xsl:for-each>
							<xsl:for-each select="ns4:House">
								<csdo:BuildingNumberId>
									<xsl:value-of select="string(.)"/>
								</csdo:BuildingNumberId>
							</xsl:for-each>
							<xsl:for-each select="ns4:Room">
								<csdo:RoomNumberId>
									<xsl:value-of select="string(.)"/>
								</csdo:RoomNumberId>
							</xsl:for-each>
							<xsl:for-each select="ns4:PostalCode">
								<xsl:variable name="var707_resultof_cast" select="string(.)"/>
								<csdo:PostCode>
									<xsl:choose>
										<xsl:when test="string(($var707_resultof_cast = '.')) != 'false'">
											<xsl:value-of select="'000'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="$var707_resultof_cast"/>
										</xsl:otherwise>
									</xsl:choose>
								</csdo:PostCode>
							</xsl:for-each>
							<xsl:for-each select="ns4:PostOfficeBoxId">
								<csdo:PostOfficeBoxId>
									<xsl:value-of select="string(.)"/>
								</csdo:PostOfficeBoxId>
							</xsl:for-each>
						</ccdo:SubjectAddressDetails>
					</xsl:for-each>
					<xsl:for-each select="$var661_CommunicationDetails/ns1:Phone">
						<ccdo:CommunicationDetails>
							<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
							<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
							<csdo:CommunicationChannelId>
								<xsl:value-of select="string(.)"/>
							</csdo:CommunicationChannelId>
						</ccdo:CommunicationDetails>
					</xsl:for-each>
					<xsl:for-each select="$var661_CommunicationDetails/ns1:Fax">
						<ccdo:CommunicationDetails>
							<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
							<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
							<csdo:CommunicationChannelId>
								<xsl:value-of select="string(.)"/>
							</csdo:CommunicationChannelId>
						</ccdo:CommunicationDetails>
					</xsl:for-each>
					<xsl:for-each select="$var661_CommunicationDetails/ns1:Telex">
						<ccdo:CommunicationDetails>
							<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
							<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
							<csdo:CommunicationChannelId>
								<xsl:value-of select="string(.)"/>
							</csdo:CommunicationChannelId>
						</ccdo:CommunicationDetails>
					</xsl:for-each>
					<xsl:for-each select="$var661_CommunicationDetails/ns1:E_mail">
						<ccdo:CommunicationDetails>
							<csdo:CommunicationChannelCode>EM</csdo:CommunicationChannelCode>
							<csdo:CommunicationChannelName>e-mail</csdo:CommunicationChannelName>
							<csdo:CommunicationChannelId>
								<xsl:value-of select="string(.)"/>
							</csdo:CommunicationChannelId>
						</ccdo:CommunicationDetails>
					</xsl:for-each>
					<xsl:for-each select="ns2:ESADout_CUDriverInformation">
						<xsl:variable name="var708_RoleCode" select="ns4:RoleCode"/>
						<xsl:variable name="var709_CommunicationDetails" select="ns4:CommunicationDetails"/>
						<cacdo:CarrierRepresentativeDetails>
							<ccdo:FullNameDetails>
								<csdo:FirstName>
									<xsl:value-of select="substring(string(ns1:PersonName), '1', '120')"/>
								</csdo:FirstName>
								<xsl:for-each select="ns1:PersonMiddleName">
									<csdo:MiddleName>
										<xsl:value-of select="substring(string(.), '1', '120')"/>
									</csdo:MiddleName>
								</xsl:for-each>
								<csdo:LastName>
									<xsl:value-of select="substring(string(ns1:PersonSurname), '1', '120')"/>
								</csdo:LastName>
							</ccdo:FullNameDetails>
							<xsl:for-each select="ns1:PersonPost">
								<csdo:PositionName>
									<xsl:value-of select="substring(string(.), '1', '120')"/>
								</csdo:PositionName>
							</xsl:for-each>
							<xsl:for-each select="$var709_CommunicationDetails/ns1:Phone">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var709_CommunicationDetails/ns1:Fax">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var709_CommunicationDetails/ns1:Telex">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="$var709_CommunicationDetails/ns1:E_mail">
								<ccdo:CommunicationDetails>
									<csdo:CommunicationChannelCode>EM</csdo:CommunicationChannelCode>
									<csdo:CommunicationChannelName>e-mail</csdo:CommunicationChannelName>
									<csdo:CommunicationChannelId>
										<xsl:value-of select="string(.)"/>
									</csdo:CommunicationChannelId>
								</ccdo:CommunicationDetails>
							</xsl:for-each>
							<xsl:for-each select="ns4:IdentityCard">
								<xsl:variable name="var710_CountryCode" select="ns4:CountryCode"/>
								<xsl:variable name="var711_IdentityCardName" select="ns4:IdentityCardName"/>
								<xsl:variable name="var712_resultof_exists" select="boolean($var711_IdentityCardName)"/>
								<ccdo:IdentityDocV3Details>
									<csdo:UnifiedCountryCode>
										<xsl:attribute name="codeListId">2021</xsl:attribute>
										<xsl:choose>
											<xsl:when test="string(boolean($var710_CountryCode)) != 'false'">
												<xsl:for-each select="$var710_CountryCode">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:when>
											<xsl:otherwise>
												<xsl:value-of select="'AA'"/>
											</xsl:otherwise>
										</xsl:choose>
									</csdo:UnifiedCountryCode>
									<xsl:for-each select="ns4:IdentityCardCode">
										<xsl:variable name="var_lenght_code_identify" select="string(.)"/>
										<csdo:IdentityDocKindCode>
											<xsl:if test="string((string(string-length($var_lenght_code_identify)) = '7')) != 'false'"/>
											<xsl:value-of select="$var_lenght_code_identify"/>
										</csdo:IdentityDocKindCode>
									</xsl:for-each>
									<xsl:if test="string(((string($var712_resultof_exists) != 'false') or boolean(ns4:FullIdentityCardName))) != 'false'">
										<csdo:DocKindName>
											<xsl:choose>
												<xsl:when test="string((string($var712_resultof_exists) != 'false')) != 'false'">
													<xsl:for-each select="$var711_IdentityCardName">
														<xsl:value-of select="string(.)"/>
													</xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:variable name="var713_FullIdentityCardName" select="ns4:FullIdentityCardName"/>
													<xsl:if test="string(boolean($var713_FullIdentityCardName)) != 'false'">
														<xsl:for-each select="$var713_FullIdentityCardName">
															<xsl:value-of select="string(.)"/>
														</xsl:for-each>
													</xsl:if>
												</xsl:otherwise>
											</xsl:choose>
										</csdo:DocKindName>
									</xsl:if>
									<xsl:for-each select="ns4:IdentityCardSeries">
										<csdo:DocSeriesId>
											<xsl:value-of select="string(.)"/>
										</csdo:DocSeriesId>
									</xsl:for-each>
									<xsl:for-each select="ns4:IdentityCardNumber">
										<csdo:DocId>
											<xsl:value-of select="string(.)"/>
										</csdo:DocId>
									</xsl:for-each>
									<xsl:for-each select="ns4:IdentityCardDate">
										<csdo:DocCreationDate>
											<xsl:value-of select="string(.)"/>
										</csdo:DocCreationDate>
									</xsl:for-each>
									<xsl:for-each select="ns4:DocValidityDate">
										<csdo:DocValidityDate>
											<xsl:value-of select="string(.)"/>
										</csdo:DocValidityDate>
									</xsl:for-each>
									<xsl:for-each select="ns4:AuthorityId">
										<csdo:AuthorityId>
											<xsl:value-of select="string(.)"/>
										</csdo:AuthorityId>
									</xsl:for-each>
									<xsl:for-each select="ns4:OrganizationName">
										<csdo:AuthorityName>
											<xsl:value-of select="string(.)"/>
										</csdo:AuthorityName>
									</xsl:for-each>
								</ccdo:IdentityDocV3Details>
							</xsl:for-each>
							<casdo:RoleCode>
								<xsl:choose>
									<xsl:when test="string(boolean($var708_RoleCode)) != 'false'">
										<xsl:for-each select="$var708_RoleCode">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="'не указано'"/>
									</xsl:otherwise>
								</xsl:choose>
							</casdo:RoleCode>
						</cacdo:CarrierRepresentativeDetails>
					</xsl:for-each>
				</cacdo:CarrierDetails-->
			</xsl:for-each>
			<xsl:variable name="var714_result">
				<xsl:for-each select="$var1_ESADoutCU">
					<xsl:choose>
						<xsl:when test="string(boolean(ns2:SealQuantity)) != 'false'">
							<xsl:value-of select="'1'"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="''"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:for-each>
			</xsl:variable>
			<xsl:variable name="var715_result">
				<xsl:for-each select="$var1_ESADoutCU">
					<xsl:choose>
						<xsl:when test="string(boolean(ns2:SealNumber)) != 'false'">
							<xsl:value-of select="'1'"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="''"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:for-each>
			</xsl:variable>
			<xsl:variable name="var716_result">
				<xsl:for-each select="$var1_ESADoutCU">
					<xsl:choose>
						<xsl:when test="string(boolean(ns2:SealId)) != 'false'">
							<xsl:value-of select="'1'"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="''"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:for-each>
			</xsl:variable>
			<xsl:variable name="var717_result">
				<xsl:for-each select="$var1_ESADoutCU">
					<xsl:choose>
						<xsl:when test="string(boolean(ns2:SealDescriptionText)) != 'false'">
							<xsl:value-of select="'1'"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="''"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:for-each>
			</xsl:variable>
			<!--xsl:if test="string((((boolean(string($var714_result)) or boolean(string($var715_result))) or boolean(string($var716_result))) or boolean(string($var717_result)))) != 'false'">
				<cacdo:SealDetails>
					<xsl:variable name="var718_result">
						<xsl:for-each select="$var1_ESADoutCU">
							<xsl:choose>
								<xsl:when test="string(boolean(ns2:SealQuantity)) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:variable name="var719_result">
						<xsl:choose>
							<xsl:when test="string(boolean(string($var718_result))) != 'false'">
								<xsl:for-each select="$var1_ESADoutCU/ns2:SealQuantity">
									<xsl:value-of select="string(number(string(.)))"/>
								</xsl:for-each>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="'0'"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:variable>
					<casdo:SealQuantity>
						<xsl:value-of select="string(floor(number($var719_result)))"/>
					</casdo:SealQuantity>
					<xsl:for-each select="$var1_ESADoutCU/ns2:SealNumber">
						<casdo:SealDeviceId>
							<xsl:value-of select="string(.)"/>
						</casdo:SealDeviceId>
					</xsl:for-each>
					<xsl:for-each select="$var1_ESADoutCU/ns2:SealId">
						<csdo:SealId>
							<xsl:value-of select="string(.)"/>
						</csdo:SealId>
					</xsl:for-each>
					<xsl:for-each select="$var1_ESADoutCU/ns2:SealDescriptionText">
						<csdo:DescriptionText>
							<xsl:value-of select="string(.)"/>
						</csdo:DescriptionText>
					</xsl:for-each>
				</cacdo:SealDetails>
			</xsl:if-->
			<xsl:for-each select="$var1_ESADoutCU/ns2:CUESADCustomsRepresentative">
				<xsl:variable name="var720_RepresentativeContractDetails" select="ns3:RepresentativeContractDetails"/>
				<xsl:variable name="var721_BrokerRegistryDocDetails" select="ns3:BrokerRegistryDocDetails"/>
				<xsl:variable name="var725_RegisterDocumentDetails" select="$var721_BrokerRegistryDocDetails/ns3:RegisterDocumentDetails"/>
				<cacdo:SignatoryRepresentativeDetails>
					<cacdo:RegisterDocumentIdDetails>
						<xsl:for-each select="$var721_BrokerRegistryDocDetails/ns3:DocKindCode">
							<csdo:DocKindCode>
								<xsl:attribute name="codeListId">2009</xsl:attribute>
								<xsl:value-of select="string(.)"/>
							</csdo:DocKindCode>
						</xsl:for-each>
						<xsl:for-each select="$var721_BrokerRegistryDocDetails/ns3:CountryA2Code">
							<csdo:UnifiedCountryCode>
								<xsl:attribute name="codeListId">2021</xsl:attribute>
								<xsl:value-of select="string(.)"/>
							</csdo:UnifiedCountryCode>
						</xsl:for-each>
						<casdo:RegistrationNumberId>
							<xsl:value-of select="substring(string($var721_BrokerRegistryDocDetails/ns3:RegistrationNumberId), '1', '25')"/>
						</casdo:RegistrationNumberId>
						<!--xsl:for-each select="$var725_RegisterDocumentDetails/ns4:ReregistrationCode">
							<casdo:ReregistrationCode>
								<xsl:value-of select="string(.)"/>
							</casdo:ReregistrationCode>
						</xsl:for-each>
						<xsl:for-each select="$var725_RegisterDocumentDetails/ns4:AEORegistryKindCode">
							<casdo:AEORegistryKindCode>
								<xsl:value-of select="string(.)"/>
							</casdo:AEORegistryKindCode>
						</xsl:for-each-->
					</cacdo:RegisterDocumentIdDetails>
					<cacdo:RepresentativeContractDetails>
						<xsl:for-each select="$var720_RepresentativeContractDetails/ns4:DocKindCode">
							<csdo:DocKindCode>
								<xsl:attribute name="codeListId">2009</xsl:attribute>
								<xsl:value-of select="string(.)"/>
							</csdo:DocKindCode>
						</xsl:for-each>
						<xsl:for-each select="$var720_RepresentativeContractDetails/ns1:PrDocumentName">
							<csdo:DocName>
								<xsl:value-of select="string(.)"/>
							</csdo:DocName>
						</xsl:for-each>
						<xsl:for-each select="$var720_RepresentativeContractDetails/ns1:PrDocumentNumber">
							<csdo:DocId>
								<xsl:value-of select="string(.)"/>
							</csdo:DocId>
						</xsl:for-each>
						<xsl:for-each select="$var720_RepresentativeContractDetails/ns1:PrDocumentDate">
							<csdo:DocCreationDate>
								<xsl:value-of select="string(.)"/>
							</csdo:DocCreationDate>
						</xsl:for-each>
						<xsl:for-each select="$var720_RepresentativeContractDetails/ns4:DocStartDate">
							<csdo:DocStartDate>
								<xsl:value-of select="string(.)"/>
							</csdo:DocStartDate>
						</xsl:for-each>
						<xsl:for-each select="$var720_RepresentativeContractDetails/ns4:DocValidityDate">
							<csdo:DocValidityDate>
								<xsl:value-of select="string(.)"/>
							</csdo:DocValidityDate>
						</xsl:for-each>
					</cacdo:RepresentativeContractDetails>
				</cacdo:SignatoryRepresentativeDetails>
			</xsl:for-each>
			<xsl:for-each select="$var1_ESADoutCU/ns2:FilledPerson">
				<xsl:variable name="var744_SigningDetails" select="ns3:SigningDetails"/>
				<xsl:variable name="var745_CommunicationDetails" select="$var744_SigningDetails/ns4:CommunicationDetails"/>
				<cacdo:SignatoryPersonV2Details>
					<cacdo:SigningDetails>
						<ccdo:FullNameDetails>
							<csdo:FirstName>
								<xsl:value-of select="substring(string($var744_SigningDetails/ns1:PersonName), '1', '120')"/>
							</csdo:FirstName>
							<xsl:for-each select="$var744_SigningDetails/ns1:PersonMiddleName">
								<csdo:MiddleName>
									<xsl:value-of select="substring(string(.), '1', '120')"/>
								</csdo:MiddleName>
							</xsl:for-each>
							<csdo:LastName>
								<xsl:value-of select="substring(string($var744_SigningDetails/ns1:PersonSurname), '1', '120')"/>
							</csdo:LastName>
						</ccdo:FullNameDetails>
						<xsl:for-each select="$var744_SigningDetails/ns1:PersonPost">
							<csdo:PositionName>
								<xsl:value-of select="substring(string(.), '1', '120')"/>
							</csdo:PositionName>
						</xsl:for-each>
						<xsl:for-each select="$var745_CommunicationDetails/ns1:Phone">
							<ccdo:CommunicationDetails>
								<csdo:CommunicationChannelCode>TE</csdo:CommunicationChannelCode>
								<csdo:CommunicationChannelName>телефон</csdo:CommunicationChannelName>
								<csdo:CommunicationChannelId>
									<xsl:value-of select="string(.)"/>
								</csdo:CommunicationChannelId>
							</ccdo:CommunicationDetails>
						</xsl:for-each>
						<xsl:for-each select="$var745_CommunicationDetails/ns1:Fax">
							<ccdo:CommunicationDetails>
								<csdo:CommunicationChannelCode>FX</csdo:CommunicationChannelCode>
								<csdo:CommunicationChannelName>факс</csdo:CommunicationChannelName>
								<csdo:CommunicationChannelId>
									<xsl:value-of select="string(.)"/>
								</csdo:CommunicationChannelId>
							</ccdo:CommunicationDetails>
						</xsl:for-each>
						<xsl:for-each select="$var745_CommunicationDetails/ns1:Telex">
							<ccdo:CommunicationDetails>
								<csdo:CommunicationChannelCode>TL</csdo:CommunicationChannelCode>
								<csdo:CommunicationChannelName>телекс</csdo:CommunicationChannelName>
								<csdo:CommunicationChannelId>
									<xsl:value-of select="string(.)"/>
								</csdo:CommunicationChannelId>
							</ccdo:CommunicationDetails>
						</xsl:for-each>
						<xsl:for-each select="$var745_CommunicationDetails/ns1:E_mail">
							<ccdo:CommunicationDetails>
								<csdo:CommunicationChannelCode>EM</csdo:CommunicationChannelCode>
								<csdo:CommunicationChannelName>e-mail</csdo:CommunicationChannelName>
								<csdo:CommunicationChannelId>
									<xsl:value-of select="string(.)"/>
								</csdo:CommunicationChannelId>
							</ccdo:CommunicationDetails>
						</xsl:for-each>
						<casdo:SigningDate>
							<xsl:value-of select="substring(string(string($var744_SigningDetails/ns4:SigningDate)), '1', '10')"/>
						</casdo:SigningDate>
					</cacdo:SigningDetails>
					<xsl:for-each select="ns3:SignatoryPersonIdentityDetails">
						<xsl:variable name="var746_CountryCode" select="ns4:CountryCode"/>
						<xsl:variable name="var747_IdentityCardName" select="ns4:IdentityCardName"/>
						<xsl:variable name="var749_resultof_exists" select="boolean($var747_IdentityCardName)"/>
						<ccdo:IdentityDocV3Details>
							<csdo:UnifiedCountryCode>
								<xsl:attribute name="codeListId">2021</xsl:attribute>
								<xsl:choose>
									<xsl:when test="string(boolean($var746_CountryCode)) != 'false'">
										<xsl:for-each select="$var746_CountryCode">
											<xsl:value-of select="string(.)"/>
										</xsl:for-each>
									</xsl:when>
									<xsl:otherwise>
										<xsl:value-of select="'RU'"/>
									</xsl:otherwise>
								</xsl:choose>
							</csdo:UnifiedCountryCode>
							<xsl:for-each select="ns4:IdentityCardCode">
								<xsl:variable name="var_lenght_code_identify" select="string(.)"/>
								<csdo:IdentityDocKindCode>
									<xsl:if test="string((string(string-length($var_lenght_code_identify)) = '7')) != 'false'"/>
									<xsl:value-of select="$var_lenght_code_identify"/>
								</csdo:IdentityDocKindCode>
							</xsl:for-each>
							<xsl:if test="string(((string($var749_resultof_exists) != 'false') or boolean(ns4:FullIdentityCardName))) != 'false'">
								<csdo:DocKindName>
									<xsl:choose>
										<xsl:when test="string((string($var749_resultof_exists) != 'false')) != 'false'">
											<xsl:for-each select="$var747_IdentityCardName">
												<xsl:value-of select="string(.)"/>
											</xsl:for-each>
										</xsl:when>
										<xsl:otherwise>
											<xsl:variable name="var750_FullIdentityCardName" select="ns4:FullIdentityCardName"/>
											<xsl:if test="string(boolean($var750_FullIdentityCardName)) != 'false'">
												<xsl:for-each select="$var750_FullIdentityCardName">
													<xsl:value-of select="string(.)"/>
												</xsl:for-each>
											</xsl:if>
										</xsl:otherwise>
									</xsl:choose>
								</csdo:DocKindName>
							</xsl:if>
							<xsl:for-each select="ns4:IdentityCardSeries">
								<csdo:DocSeriesId>
									<xsl:value-of select="string(.)"/>
								</csdo:DocSeriesId>
							</xsl:for-each>
							<xsl:for-each select="ns4:IdentityCardNumber">
								<csdo:DocId>
									<xsl:value-of select="string(.)"/>
								</csdo:DocId>
							</xsl:for-each>
							<xsl:for-each select="ns4:IdentityCardDate">
								<csdo:DocCreationDate>
									<xsl:value-of select="string(.)"/>
								</csdo:DocCreationDate>
							</xsl:for-each>
							<xsl:for-each select="ns4:DocValidityDate">
								<csdo:DocValidityDate>
									<xsl:value-of select="string(.)"/>
								</csdo:DocValidityDate>
							</xsl:for-each>
							<xsl:for-each select="ns4:AuthorityId">
								<csdo:AuthorityId>
									<xsl:value-of select="string(.)"/>
								</csdo:AuthorityId>
							</xsl:for-each>
							<xsl:for-each select="ns4:OrganizationName">
								<csdo:AuthorityName>
									<xsl:value-of select="string(.)"/>
								</csdo:AuthorityName>
							</xsl:for-each>
						</ccdo:IdentityDocV3Details>
					</xsl:for-each>
					<xsl:for-each select="ns3:QualificationCertificate">
						<casdo:QualificationCertificateId>
							<xsl:value-of select="string(.)"/>
						</casdo:QualificationCertificateId>
					</xsl:for-each>
					<xsl:for-each select="ns3:PowerOfAttorneyDetails">
						<cacdo:PowerOfAttorneyDetails>
							<xsl:for-each select="ns4:DocKindCode">
								<csdo:DocKindCode>
									<xsl:attribute name="codeListId">2009</xsl:attribute>
									<xsl:value-of select="string(.)"/>
								</csdo:DocKindCode>
							</xsl:for-each>
							<xsl:for-each select="ns1:PrDocumentName">
								<csdo:DocName>
									<xsl:value-of select="string(.)"/>
								</csdo:DocName>
							</xsl:for-each>
							<xsl:for-each select="ns1:PrDocumentNumber">
								<csdo:DocId>
									<xsl:value-of select="string(.)"/>
								</csdo:DocId>
							</xsl:for-each>
							<xsl:for-each select="ns1:PrDocumentDate">
								<csdo:DocCreationDate>
									<xsl:value-of select="string(.)"/>
								</csdo:DocCreationDate>
							</xsl:for-each>
							<xsl:for-each select="ns4:DocStartDate">
								<csdo:DocStartDate>
									<xsl:value-of select="string(.)"/>
								</csdo:DocStartDate>
							</xsl:for-each>
							<xsl:for-each select="ns4:DocValidityDate">
								<csdo:DocValidityDate>
									<xsl:value-of select="string(.)"/>
								</csdo:DocValidityDate>
							</xsl:for-each>
						</cacdo:PowerOfAttorneyDetails>
					</xsl:for-each>
				</cacdo:SignatoryPersonV2Details>
			</xsl:for-each>
			<xsl:variable name="var758_result">
				<xsl:for-each select="$var1_ESADoutCU">
					<xsl:choose>
						<xsl:when test="string(boolean(ns2:RailwayStationCode)) != 'false'">
							<xsl:value-of select="'1'"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="''"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:for-each>
			</xsl:variable>
			<xsl:variable name="var759_result">
				<xsl:for-each select="$var1_ESADoutCU">
					<xsl:choose>
						<xsl:when test="string(boolean(ns2:RailwayStampDate)) != 'false'">
							<xsl:value-of select="'1'"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="''"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:for-each>
			</xsl:variable>
			<!--xsl:if test="string((boolean(string($var758_result)) or boolean(string($var759_result)))) != 'false'">
				<cacdo:RailwayStampDetails>
					<xsl:variable name="var760_result">
						<xsl:for-each select="$var1_ESADoutCU">
							<xsl:choose>
								<xsl:when test="string(boolean(ns2:RailwayStationCode)) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<casdo:RailwayStationCode>
						<xsl:choose>
							<xsl:when test="string(boolean(string($var760_result))) != 'false'">
								<xsl:for-each select="$var1_ESADoutCU/ns2:RailwayStationCode">
									<xsl:value-of select="string(.)"/>
								</xsl:for-each>
							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="'00000'"/>
							</xsl:otherwise>
						</xsl:choose>
					</casdo:RailwayStationCode>
					<xsl:variable name="var761_result">
						<xsl:for-each select="$var1_ESADoutCU">
							<xsl:choose>
								<xsl:when test="string(boolean(ns2:RailwayStampDate)) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:for-each select="$var1_ESADoutCU/ns2:RailwayStampDate">
						<csdo:EventDate>
							<xsl:choose>
								<xsl:when test="string(boolean(string($var761_result))) != 'false'">
									<xsl:for-each select="$var1_ESADoutCU/ns2:RailwayStampDate">
										<xsl:value-of select="string(.)"/>
									</xsl:for-each>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="'1900-01-01'"/>
								</xsl:otherwise>
							</xsl:choose>
						</csdo:EventDate>
					</xsl:for-each>
				</cacdo:RailwayStampDetails>
			</xsl:if-->
			<!--xsl:for-each select="$var1_ESADoutCU/ns2:ExecutionPlace">
				<casdo:PlaceName>
					<xsl:value-of select="string(.)"/>
				</casdo:PlaceName>
			</xsl:for-each-->
			<xsl:variable name="var765_result">
				<xsl:for-each select="$var1_ESADoutCU">
					<xsl:variable name="var763_result">
						<xsl:for-each select="ns2:ESADout_CUGoodsShipment/ns2:ESADout_CUConsigment">
							<xsl:choose>
								<xsl:when test="string(boolean(ns2:TimeExpectedArrival)) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:variable name="var764_result" select="boolean(string($var763_result))"/>
					<xsl:choose>
						<xsl:when test="string((string($var764_result) != 'false')) != 'false'">
							<xsl:value-of select="'1'"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="''"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:for-each>
			</xsl:variable>
			<xsl:variable name="var769_result">
				<xsl:for-each select="$var1_ESADoutCU">
					<xsl:variable name="var767_result">
						<xsl:for-each select="ns2:ESADout_CUGoodsShipment/ns2:ESADout_CUConsigment">
							<xsl:choose>
								<xsl:when test="string(boolean(ns2:TimeExpectedArrival)) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:variable name="var768_result" select="boolean(string($var767_result))"/>
					<xsl:choose>
						<xsl:when test="string((string($var768_result) != 'false')) != 'false'">
							<xsl:value-of select="'1'"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="''"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:for-each>
			</xsl:variable>
			<xsl:variable name="var773_result">
				<xsl:for-each select="$var1_ESADoutCU">
					<xsl:variable name="var771_result">
						<xsl:for-each select="ns2:ESADout_CUGoodsShipment/ns2:ESADout_CUConsigment">
							<xsl:choose>
								<xsl:when test="string(boolean(ns2:PPBorderCustoms)) != 'false'">
									<xsl:value-of select="'1'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="''"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:for-each>
					</xsl:variable>
					<xsl:variable name="var772_result" select="boolean(string($var771_result))"/>
					<xsl:choose>
						<xsl:when test="string((string($var772_result) != 'false')) != 'false'">
							<xsl:value-of select="'1'"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="''"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:for-each>
			</xsl:variable>
			<!--xsl:if test="string(((boolean(string($var765_result)) and boolean(string($var769_result))) or boolean(string($var773_result)))) != 'false'">
				<cacdo:CheckPointEntryDetails>
					<cacdo:BorderCustomsOfficeDetails>
						<xsl:for-each select="$var1_ESADoutCU/ns2:ESADout_CUGoodsShipment/ns2:ESADout_CUConsigment/ns2:PPBorderCustoms">
							<csdo:CustomsOfficeCode>
								<xsl:value-of select="string(ns1:Code)"/>
							</csdo:CustomsOfficeCode>
						</xsl:for-each>
						<xsl:for-each select="$var1_ESADoutCU/ns2:ESADout_CUGoodsShipment/ns2:ESADout_CUConsigment/ns2:PPBorderCustoms/ns1:OfficeName">
							<csdo:CustomsOfficeName>
								<xsl:value-of select="string(.)"/>
							</csdo:CustomsOfficeName>
						</xsl:for-each>
						<xsl:for-each select="$var1_ESADoutCU/ns2:ESADout_CUGoodsShipment/ns2:ESADout_CUConsigment/ns2:PPBorderCustoms/ns1:CustomsCountryCode">
							<xsl:variable name="var774_resultof_cast" select="string(.)"/>
							<xsl:variable name="var775_resultof_equal" select="($var774_resultof_cast = '643')"/>
							<xsl:if test="string(((string($var775_resultof_equal) != 'false') or (($var774_resultof_cast = '398') or (($var774_resultof_cast = '112') or (($var774_resultof_cast = '051') or ($var774_resultof_cast = '417')))))) != 'false'">
								<csdo:UnifiedCountryCode>
									<xsl:attribute name="codeListId">2021</xsl:attribute>
									<xsl:choose>
										<xsl:when test="string((string($var775_resultof_equal) != 'false')) != 'false'">
											<xsl:value-of select="'RU'"/>
										</xsl:when>
										<xsl:when test="string(($var774_resultof_cast = '398')) != 'false'">
											<xsl:value-of select="'KZ'"/>
										</xsl:when>
										<xsl:when test="string(($var774_resultof_cast = '112')) != 'false'">
											<xsl:value-of select="'BY'"/>
										</xsl:when>
										<xsl:when test="string(($var774_resultof_cast = '051')) != 'false'">
											<xsl:value-of select="'AM'"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:if test="string(($var774_resultof_cast = '417')) != 'false'">
												<xsl:value-of select="'KG'"/>
											</xsl:if>
										</xsl:otherwise>
									</xsl:choose>
								</csdo:UnifiedCountryCode>
							</xsl:if>
						</xsl:for-each>
					</cacdo:BorderCustomsOfficeDetails>
					<xsl:for-each select="$var1_ESADoutCU/ns2:ESADout_CUGoodsShipment/ns2:ESADout_CUConsigment">
						<xsl:variable name="var777_cur" select="."/>
						<xsl:for-each select="ns2:DateExpectedArrival">
							<xsl:variable name="var776_cur" select="."/>
							<xsl:for-each select="$var777_cur/ns2:TimeExpectedArrival">
								<csdo:EventDateTime>
									<xsl:value-of select="concat(concat(concat(string($var776_cur), 'T'), string(.)), 'Z')"/>
								</csdo:EventDateTime>
							</xsl:for-each>
						</xsl:for-each>
					</xsl:for-each>
				</cacdo:CheckPointEntryDetails>
			</xsl:if-->
			<xsl:for-each select="$var1_ESADoutCU/ns2:RegNumberDoc">
				<casdo:InternalDocId>
					<xsl:value-of select="string(.)"/>
				</casdo:InternalDocId>
			</xsl:for-each>
			<!--xsl:for-each select="$var1_ESADoutCU/ns2:SecurityLabelCode">
				<casdo:SecurityLabelId>
					<xsl:value-of select="string(.)"/>
				</casdo:SecurityLabelId>
			</xsl:for-each-->
			<xsl:for-each select="$var1_ESADoutCU/ns2:SubsoilSign">
				<casdo:SubsoilUserCode>
					<xsl:value-of select="string(.)"/>
				</casdo:SubsoilUserCode>
			</xsl:for-each>
			<!--xsl:for-each select="$var1_ESADoutCU/ns2:RBTechMarK">
				<cacdo:GoodsDeclarationChangeDetails>
					<xsl:for-each select="ns2:DocumentModeCode">
						<csdo:DocKindCode>
							<xsl:attribute name="codeListId">2009</xsl:attribute>
							<xsl:value-of select="string(.)"/>
						</csdo:DocKindCode>
					</xsl:for-each>
					<xsl:for-each select="ns1:PrDocumentName">
						<csdo:DocName>
							<xsl:value-of select="string(.)"/>
						</csdo:DocName>
					</xsl:for-each>
					<xsl:for-each select="ns1:PrDocumentNumber">
						<csdo:DocId>
							<xsl:value-of select="string(.)"/>
						</csdo:DocId>
					</xsl:for-each>
					<xsl:for-each select="ns1:PrDocumentDate">
						<csdo:DocCreationDate>
							<xsl:value-of select="string(.)"/>
						</csdo:DocCreationDate>
					</xsl:for-each>
					<casdo:DeclarationChangeCode>
						<xsl:value-of select="string(ns2:DelcKind)"/>
					</casdo:DeclarationChangeCode>
					<xsl:for-each select="ns2:SumPayment">
						<casdo:GuaranteeAmount>
							<xsl:attribute name="currencyCode">BYR</xsl:attribute>
							<xsl:attribute name="currencyCodeListId">2022</xsl:attribute>
							<xsl:value-of select="string(number(string(.)))"/>
						</casdo:GuaranteeAmount>
					</xsl:for-each>
				</cacdo:GoodsDeclarationChangeDetails>
			</xsl:for-each-->
		</gd:GoodsDeclaration>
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
